import VerifiedJudgeKr.Basic

/-!
# 1세대1주택 양도소득세 비과세

소득세법 제89조 제1항 제3호, 시행령 제154조(1세대1주택의 범위), 제155조(특례), 제156조(고가주택).
조문 원문은 `data/statutes/소득세법/` 아래 버전별 파일에 있다.

판례로 채운 요건(보정용 2000~2014년 선고 대법원 판결):

1. 양도일은 대금청산일이다. 특례 기간 계산에도 같다(2000두1263). 취득일도 잔금 청산일이다(2009두6537).
2. 주택 해당 여부는 공부상 용도나 사업용 등재가 아니라 사실상 주거용 여부로 정한다.
   놀이방(2004두14960), 종업원 숙소(2005두4304), 철거를 앞둔 재건축 아파트(2008두11310)도 주택이다.
3. 2006. 1. 1. 이후 관리처분계획이 인가된 조합원입주권은 주택 수에 넣는다(법 제89조 제2항, 2009두13702).
4. 주택 수는 양도일 현재로 센다(2006두798, 2009두6537).
5. 일시적 2주택: 종전 주택을 가진 상태에서 다른 주택을 취득해야 한다. 재건축으로 다시 받는 신축 주택은
   종전 주택보다 먼저 가진 주택이므로 '다른 주택 취득'이 아니다(2007두8973).
6. 혼인 합가 특례는 각자 1주택을 가진 경우에만 적용한다. 일시적 2주택자는 포함되지 않는다(2007두26544).
7. 세대를 달리하는 가족의 거주는 납세자의 거주가 아니다(2008두2736).
8. 수용 후 2년이 지나 양도한 잔존 부수토지는 비과세 대상이 아니다. 부득이한 사유가 있어도 같다(2013두12782).
9. 고가주택은 양도시 기준으로 판단하고 비과세에서 제외된다(2000두10465, 2006두16854).
-/

namespace VJK.PIT.OneHouse

/-- 날짜에 연 단위를 더한다(`YYYYMMDD` 표현이므로 10000을 곱해 더한다). -/
def addYears (d : Date) (y : Nat) : Date := d + 10000 * y

/-! ## 조문 버전

부칙 적용례는 양도일 기준("이 영 시행 후 최초로 양도하는 분부터")으로 보고 시행일과 비교한다.
부칙 문언을 조마다 확인하는 일은 남은 과제다(docs/pit_onehouse/README.md). -/

/-- 보유기간 요건(개월). 대통령령 제23887호(2012. 6. 29.)로 3년 → 2년. -/
def holdingRequirement (transfer : Date) : Nat :=
  if transfer ≥ 20120629 then 24 else 36

/-- 거주요건(개월). 대상 지역이면: 대통령령 제17751호(2002. 10. 1.) 1년, 제18127호(2003. 11. 20.) 2년,
제22950호(2011. 6. 3.)로 폐지, 제28293호(2017. 9. 19.)로 조정대상지역 2년 재도입. -/
def residenceRequirement (transfer : Date) : Nat :=
  if transfer < 20021001 then 0
  else if transfer < 20031120 then 12
  else if transfer < 20110603 then 24
  else if transfer < 20170919 then 0
  else 24

/-- 일시적 2주택 기간(년). 제155조 제1항: 1년, 제21138호(2008. 11. 28.) 2년, 제23887호(2012. 6. 29.) 3년. -/
def temporaryWindow (transfer : Date) : Nat :=
  if transfer < 20081128 then 1 else if transfer < 20120629 then 2 else 3

/-- 혼인 합가 기간(년). 제155조 제5항: 1년, 제16664호(1999. 12. 31.) 2년, 제21301호(2009. 2. 4.) 5년. -/
def marriageWindow (transfer : Date) : Nat :=
  if transfer < 19991231 then 1 else if transfer < 20090204 then 2 else 5

/-! ## 사실관계 -/

/-- 양도일 현재 세대가 가진 다른 자산. -/
structure Asset where
  /-- 사실상 주거용 건물인가. 공부상 용도, 사업용 고정자산 등재, 철거 예정 여부와 무관하다. -/
  residential : Bool := true
  /-- 조합원입주권이면 관리처분계획 인가일. -/
  entitlementApproval : Option Date := none
  /-- 취득일(잔금 청산일). -/
  acquired : Option Date := none
  deriving Repr

/-- 특례(시행령 제155조 등). -/
inductive Special
  | none
  /-- 일시적 2주택(제155조 제1항): 다른 주택의 취득일과 그 주택을 처음 가진 날. -/
  | temporaryTwo (otherAcquired : Date) (otherFirstHeld : Date)
  /-- 혼인 합가(제155조 제5항): 혼인일, 혼인 당시 각자 1주택이었는가. -/
  | marriage (marriageDate : Date) (eachHadOne : Bool)
  /-- 귀농주택(제155조 제7항): 귀농 후 최초 양도하는 일반주택인가. -/
  | rural (firstTransfer : Bool)
  /-- 재건축 분양권·조합원입주권 특례(제155조 제16항 등): 요건 충족 여부와 양도일 현재 다른 입주권 수. -/
  | reconstruction (requirementsMet : Bool) (otherEntitlements : Nat)
  deriving Repr

structure Facts where
  /-- 대금청산일(= 양도일). -/
  transfer : Option Date := none
  /-- 1세대 요건. -/
  household : Bool := true
  /-- 양도 자산이 주택인가(겸용주택이면 주택 면적이 더 큰가). -/
  subjectIsHouse : Bool := true
  subjectAcquired : Option Date := none
  others : List Asset := []
  /-- 보유기간(개월). `none`은 판결이 다투지 않은 경우다. -/
  holdingMonths : Option Nat := none
  /-- 보유·거주기간 제한을 받지 않는 사유(질병 요양, 해외이주, 수용 등). -/
  holdingException : Bool := false
  /-- 거주요건 대상 지역의 주택인가. -/
  residenceArea : Bool := false
  /-- 납세자 세대의 거주기간(개월). 세대를 달리하는 가족의 거주는 넣지 않는다. -/
  residenceMonths : Option Nat := none
  highValue : Bool := false
  /-- 수용 후 잔존 부수토지를 양도하기까지 걸린 개월 수. -/
  landAfterExpropriation : Option Nat := none
  special : Special := .none
  deriving Repr

inductive Verdict | exempt | taxable | undetermined
  deriving Repr, DecidableEq

/-- 3값 논리곱. -/
def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

/-- 양도일 현재 주택 수에 들어가는 자산인가. 취득일과 양도일을 비교할 수 없으면 `none`. -/
def Asset.counts (a : Asset) (transfer : Option Date) : Option Bool :=
  let isHouse := match a.entitlementApproval with
    | some ap => decide (ap ≥ 20060101)
    | none => a.residential
  match a.acquired, transfer with
  | none, _ => some isHouse
  | some d, some t => some (decide (d ≤ t) && isHouse)
  | some _, none => if isHouse then none else some false

/-- 양도일 현재 다른 주택 수. 하나라도 판단할 수 없으면 `none`. -/
def otherHouses (others : List Asset) (transfer : Option Date) : Option Nat :=
  others.foldr (fun a acc => match a.counts transfer, acc with
    | some b, some n => some (n + if b then 1 else 0)
    | _, _ => none) (some 0)

/-- 기간 요건 하나. 양도일을 모르면 가능한 모든 버전에서 결론이 같을 때만 판단한다. -/
def periodOk (months : Option Nat) (req : Date → Nat) (lo hi : Nat) (transfer : Option Date) :
    Option Bool :=
  match months, transfer with
  | none, _ => some true
  | some m, some t => some (decide (m ≥ req t))
  | some m, none => if m ≥ hi then some true else if m < lo then some false else none

/-- 보유·거주 요건. -/
def periodsOk (f : Facts) : Option Bool :=
  if f.holdingException then some true
  else and2 (periodOk f.holdingMonths holdingRequirement 24 36 f.transfer)
    (if f.residenceArea then periodOk f.residenceMonths residenceRequirement 0 24 f.transfer
     else some true)

/-- 날짜 조건 `t ≤ addYears base (window t)`. 양도일을 모르면 `none`. -/
def withinWindow (transfer : Option Date) (base : Date) (window : Date → Nat) : Option Bool :=
  transfer.map fun t => decide (t ≤ addYears base (window t))

/-- 특례(또는 특례 없이 다른 주택이 없음) 요건. -/
def specialOk (f : Facts) : Option Bool :=
  let n := otherHouses f.others f.transfer
  match f.special with
  | .none => n.map (· == 0)
  | .temporaryTwo acq firstHeld =>
    and2 (n.map (· == 1)) <| and2
      (some (match f.subjectAcquired with
        | some s => decide (s < firstHeld)
        | none => true))
      (withinWindow f.transfer acq temporaryWindow)
  | .marriage m each =>
    and2 (some each) (and2 (n.map (· ≤ 1)) (withinWindow f.transfer m marriageWindow))
  | .rural first => some first
  | .reconstruction ok others => some (ok && others == 0)

def judge (f : Facts) : Verdict :=
  if !f.household || !f.subjectIsHouse || f.highValue then .taxable
  else if (f.landAfterExpropriation.map (fun m => decide (m > 24))).getD false then .taxable
  else match and2 (specialOk f) (periodsOk f) with
    | some true => .exempt
    | some false => .taxable
    | none => .undetermined

end VJK.PIT.OneHouse

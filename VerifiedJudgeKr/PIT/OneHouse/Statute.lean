import VerifiedJudgeKr.Basic

/-!
# 1세대1주택 양도소득세 비과세

소득세법 제89조 제1항 제3호(2005년 전 제89조 제3호, 1995년 전 구법 제5조 제6호 (자)목),
시행령 제154조(1세대1주택의 범위, 구 시행령 제15조), 제155조(특례), 제156조(고가주택).
제94조는 양도 자산이 과세대상(주택, 부동산을 취득할 수 있는 권리)이라는 전제로만 쓴다.
조문 원문은 `data/statutes/소득세법/` 아래 버전별 파일, 버전과 부칙 대조는 `docs/pit_onehouse/versions.md`.

이 파일은 사실관계(`Facts`)를 받아 결론(`Verdict`)을 내는 규칙 두 개를 정의한다.

* `literal`: 조문 문언만 옮긴 규칙(보정 전).
* `calibrated`: 보정용 판례(2000~2014년 선고 대법원 판결)의 법리로 요건을 채운 규칙.

두 규칙은 `judgeWith`의 `lit` 인자만 다르다. 달라지는 곳은 아래 "판례로 채운 요건" 1~4다.

판례로 채운 요건:

1. 주택인지는 양도일 현재 실제 용도가 아니라 주거용 구조·기능을 갖추었는지로 정한다.
   놀이방으로만 쓴 아파트(2004두14960), 사업용 고정자산으로 올린 종업원 숙소(2005두4304),
   철거를 앞두고 단전·단수된 재건축아파트(2008두11310)도 주택이다.
2. 재건축으로 다시 받는 신축 주택은 '다른 주택의 취득'이 아니다(2007두8973).
3. 조합원이 받은 입주자 지위(분양권)는 인가일·승인일 현재 기존주택이 제154조 제1항 요건을 갖추면
   주택으로 보고, 제155조 제1항(일시적 2주택)도 적용한다(2004두9456, 2007두10501).
   인가일 현재 기간을 못 채웠어도 양도 당시 제154조 제1항 단서 사유가 있으면 된다(2006두16397).
   인가일·승인일 현재 1주택 세대일 필요는 없다(2007두10501).
4. 귀농 후 '최초로 양도하는 일반주택'은 비과세 요건을 갖춘 상태에서의 최초 양도를 말한다(2004두10869).

문언과 같아 두 규칙이 공유하는 것(판례가 확인):

5. 주택 수는 양도일 현재로 센다. 해외이주 예외도 같다(2006두798). 양도일 뒤에 취득한 주택은 세지 않는다(2009두6537).
6. 양도일은 대금청산일이다(2000두1263). `transfer`에는 법원이 양도시기로 본 날을 적는다.
7. 2006. 1. 1. 이후 관리처분계획이 인가된 조합원입주권은 주택 수에 넣는다(법 제89조 제2항, 2009두13702).
8. 혼인 합가 특례는 각자 1주택인 경우에만 적용한다(2007두26544).
9. 거주기간은 그 세대의 거주만 센다(2008두2736). 거주요건은 취득 시기와 무관하게 양도일 기준으로 적용한다(같은 판결).
10. 수용 후 기간이 지나 양도한 잔존 부수토지는 부득이한 사유가 있어도 비과세 대상이 아니다(2013두12782).
11. 고급주택·고가주택은 양도 당시 기준이다(2000두10465). 2003. 1. 1. 전에는 전부 과세,
    그 뒤에는 기준금액 초과분만 과세한다(법 제95조 제3항, 2006두16854).
-/

namespace VJK.PIT.OneHouse

/-- 날짜에 연 단위를 더한다(`YYYYMMDD` 표현이므로 10000을 곱해 더한다). -/
def addYears (d : Date) (y : Nat) : Date := d + 10000 * y

/-! ## 조문 버전

결정(docs/handoff.md, 2026-12-18): 판례에 "구 소득세법(… 제N호로 개정되기 전의 것)" 표기가 있으면
그 공포번호로 버전을 맞추고, 없으면 납세의무 성립 시점과 부칙 적용례로 고른다. 선고일은 쓰지 않는다.
양도소득세는 과세기간이 끝나는 때 성립하지만(국세기본법 제21조), 이 조문들의 부칙 적용례는
거의 모두 "시행 후 (최초로) 양도하는 분부터"이므로 양도일과 부칙의 기준일을 비교한다. -/

/-- 판례의 명시적 버전 표기. `decreeBefore = some n`은 "대통령령 제n호로 개정되기 전의 것"이다. -/
structure Citation where
  lawBefore : Option Nat := none
  decreeBefore : Option Nat := none
  deriving Repr, DecidableEq

/-- 공포번호 `no`인 개정이 `eff`일 이후 양도분부터 적용될 때, 이 사건에 적용되는가.
표기가 있으면 표기가 먼저다: `no ≥ n`인 개정은 양도일과 무관하게 적용하지 않는다.
표기만 있고 양도일을 모르면 법원이 그 버전을 적용했다는 뜻이므로 `no < n`인 개정은 적용된 것으로 본다.
표기도 양도일도 없으면 `none`. -/
def inForce (cite : Option Nat) (t : Option Date) (no : Nat) (eff : Date) : Option Bool :=
  match cite, t with
  | some n, some d => some (decide (no < n) && decide (d ≥ eff))
  | some n, none => some (decide (no < n))
  | none, some d => some (decide (d ≥ eff))
  | none, none => none

/-- 버전 한 단계: 공포번호, 적용 기준일(부칙), 그 개정 뒤의 값. -/
structure Step (α : Type) where
  no : Nat
  eff : Date
  val : α

/-- 이 사건에 적용될 수 있는 값들. 버전이 정해지면 하나, 정해지지 않으면 가능한 값 모두. -/
def candidates {α : Type} (cite : Option Nat) (t : Option Date) (base : α) (steps : List (Step α)) :
    List α :=
  steps.foldl (fun acc s => match inForce cite t s.no s.eff with
    | some true => [s.val]
    | some false => acc
    | none => acc ++ [s.val]) [base]

/-- 가능한 버전 모두에서 판단이 같으면 그 판단, 다르면 `none`. -/
def agree : List (Option Bool) → Option Bool
  | [] => none
  | x :: xs => if xs.all (· == x) then x else none

/-- 3값 논리곱(두 항). 하나라도 `some false`면 거짓, 둘 다 `some true`면 참, 그 밖에는 판단 불가. -/
def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

/-- 3값 논리곱(목록). -/
def and3 : List (Option Bool) → Option Bool
  | [] => some true
  | x :: xs => and2 x (and3 xs)

/-- 거주요건이 걸리는 범위. -/
inductive Scope
  /-- 거주요건 없음. -/
  | none
  /-- 모든 주택(구 시행령 제15조 제1항). -/
  | all
  /-- 서울·과천·5대 신도시(2002~2011). -/
  | area
  /-- 취득 당시 조정대상지역(2017~). 2017. 8. 2. 이전 취득 주택은 제외(영 제28293호 부칙 제2조 제2항). -/
  | adjusted
  deriving Repr, DecidableEq

/-- 제154조 제1항(구 시행령 제15조 제1항)의 기간 요건(개월). -/
structure Req where
  hold : Nat := 0
  res : Nat := 0
  scope : Scope := .none
  /-- 구법: 거주기간을 못 채워도 보유기간이 이 값 이상이면 된다(구 시행령 제15조 제1항 제2호). -/
  altHold : Option Nat := none
  deriving Repr

/-- 1983. 7. 1. 전(영 제10120호): 6개월 거주 또는 2년 보유. 1981. 1. 1. 전은 다루지 않는다. -/
def baseReq : Req := { res := 6, scope := .all, altHold := some 24 }

/-- 기간 요건의 연혁(versions.md A·F·G-1·G-2).
영 제17751호의 거주요건은 부칙 제3조 제1항("시행 후 1년이 되는 날까지" 양도는 종전 규정) 때문에
2003. 10. 2. 양도분부터 적용한다(기간 계산은 초일 불산입).
영 제18127호는 2004. 1. 1. 시행이고 "시행 후 양도하는 분부터" 적용한다. -/
def reqSteps : List (Step Req) := [
  ⟨11156, 19830701, { res := 12, scope := .all, altHold := some 36 }⟩,
  ⟨12509, 19880825, { res := 36, scope := .all, altHold := some 60 }⟩,
  ⟨14860, 19960101, { hold := 36 }⟩,
  ⟨17751, 20031002, { hold := 36, res := 12, scope := .area }⟩,
  ⟨18127, 20040101, { hold := 36, res := 24, scope := .area }⟩,
  ⟨22950, 20110603, { hold := 36 }⟩,
  ⟨23887, 20120629, { hold := 24 }⟩,
  ⟨28293, 20170919, { hold := 24, res := 24, scope := .adjusted }⟩]

/-- 제155조 제1항 일시적 2주택 요건. -/
structure TempRule where
  /-- 다른 주택 취득일부터 종전 주택을 양도해야 하는 기간(년). -/
  years : Nat
  /-- 종전 주택 취득 후 1년 이상 지나 다른 주택을 취득해야 한다(영 제23887호). -/
  gap : Bool := false
  /-- 신규 주택 취득일부터 1년 안에 세대 전원이 이사하고 전입신고를 해야 한다(영 제30395호). -/
  moveIn : Bool := false
  deriving Repr

/-- 일시적 2주택 기간의 연혁(versions.md C-1·G-3). 영 제15747호 전은 1년(구 규칙의 아파트 6월은 다루지 않는다).
영 제17555호 부칙 제3항의 경과조치(시행 당시 이미 2주택인 세대)는 다루지 않는다. -/
def tempSteps : List (Step TempRule) := [
  ⟨15747, 19980401, { years := 2 }⟩,
  ⟨17555, 20020330, { years := 1 }⟩,
  ⟨21138, 20081128, { years := 2 }⟩,
  ⟨23887, 20120629, { years := 3, gap := true }⟩]

/-- 제155조 제5항 혼인 합가 기간(년)의 연혁(versions.md C-3·G-4). -/
def marriageSteps : List (Step Nat) := [⟨16664, 20000101, 2⟩, ⟨21301, 20090204, 5⟩, ⟨34990, 20241112, 10⟩]

/-- 제155조 제4항 동거봉양 합가 기간(년)의 연혁. -/
def parentSteps : List (Step Nat) := [⟨16664, 20000101, 2⟩, ⟨21301, 20090204, 5⟩, ⟨28637, 20180213, 10⟩]

/-- 수용 후 잔존주택·부수토지를 양도할 수 있는 기간(개월)의 연혁(제154조 제1항 제2호 후단). -/
def landSteps : List (Step Nat) := [⟨16664, 20000101, 24⟩, ⟨24356, 20130215, 60⟩]

/-- 표기가 그 개정을 배제하지 않는가. -/
def citeAllows (cite : Option Nat) (no : Nat) : Bool :=
  match cite with
  | some n => decide (no < n)
  | none => true

/-! ## 사실관계 -/

inductive OtherKind
  | house
  /-- 조합원입주권. -/
  | entitlement
  /-- 분양권. -/
  | presale
  deriving Repr, DecidableEq

/-- 세대가 가진 다른 자산 하나. -/
structure Other where
  kind : OtherKind := .house
  /-- 주거용 구조·기능을 갖춘 건물이다(공부상 용도, 장부 등재, 일시적 미사용과 무관). -/
  dwellingStructure : Bool := true
  /-- 양도일 현재 실제로 주거에 쓰고 있다. `literal`만 읽는다. -/
  usedAsDwelling : Bool := true
  /-- 조합원입주권이면 관리처분계획 인가일. -/
  approval : Option Date := none
  /-- 취득일. -/
  acquired : Option Date := none
  /-- 양도일 현재 보유하는가. `none`은 판결이 정하지 않았다는 뜻이다. -/
  held : Option Bool := some true
  deriving Repr

/-- 일시적 2주택(제155조 제1항)의 사실. -/
structure TempTwo where
  /-- 다른(신규) 주택의 취득일. -/
  newAcquired : Date
  /-- 신규 주택이 세대가 이미 가진 주택·대지를 재건축·신축한 것이다. -/
  rebuildOfOwn : Bool := false
  /-- 신규 주택 취득 당시 1주택 세대였다(취득으로 2주택이 되었다). -/
  oneHouseBefore : Bool := true
  /-- 종전·신규 주택이 모두 조정대상지역에 있다(공고일 이전 취득·계약은 `false`). -/
  bothAdjusted : Bool := false
  /-- 신규 주택 매매계약을 맺고 계약금을 낸 날(부칙의 종전 규정 적용 기준). -/
  newContract : Option Date := none
  /-- 전입요건을 갖추었는가(영 제30395호). -/
  movedIn : Option Bool := none
  deriving Repr

/-- 양도 자산이 조합원이 받은 입주자 지위(분양권·조합원입주권)일 때. -/
structure Entitlement where
  /-- 관리처분계획 인가일·사업계획 승인일(그 전 철거일) 현재 기존주택이 제154조 제1항의 기간 요건을 갖추었는가. -/
  baseMet : Option Bool := some true
  deriving Repr

/-- 특례(시행령 제155조). -/
inductive Special
  | none
  | temporaryTwo (x : TempTwo)
  /-- 혼인 합가(제5항): 혼인일, 혼인 당시 각자 1주택이었는가. -/
  | marriage (date : Date) (eachHadOne : Bool)
  /-- 동거봉양 합가(제4항): 합친 날, 합가 당시 각자 1주택이었는가. -/
  | parentSupport (date : Date) (eachHadOne : Bool)
  /-- 귀농주택(제7항·제11항): 귀농 후 앞서 양도한 일반주택이 있는가, 그 양도가 비과세 요건을 갖춘 것이었는가. -/
  | rural (priorSale : Bool) (priorSaleEligible : Bool)
  /-- 형식화하지 않은 특례(상속주택, 공동상속주택, 농어촌주택, 장기임대주택 등): 법원의 적용 판단을 입력으로 받는다. -/
  | other (applies : Bool)
  deriving Repr

/-- 한 쟁점의 사실관계. 필드 기본값은 "판결문에서 문제되지 않음"을 뜻한다. -/
structure Facts where
  citation : Citation := {}
  /-- 법원이 양도시기로 본 날(대금청산일). -/
  transfer : Option Date := none
  /-- 1세대 요건(법원 판단). -/
  household : Bool := true
  /-- 양도 자산(쟁점 부분)이 주택인가. 겸용주택은 면적 비교 결과를 적는다. -/
  subjectIsHouse : Bool := true
  /-- 양도 자산이 입주자 지위이면 그 사실. -/
  entitlement : Option Entitlement := none
  subjectAcquired : Option Date := none
  others : List Other := []
  /-- 보유기간(개월). `none`은 판결이 다투지 않은 경우다. -/
  holdingMonths : Option Nat := none
  /-- 그 세대의 거주기간(개월). 세대를 달리하는 가족의 거주는 넣지 않는다. -/
  residenceMonths : Option Nat := none
  /-- 거주요건 대상 지역의 주택인가(2002~2011: 서울·과천·5대 신도시, 2017~: 취득 당시 조정대상지역). -/
  residenceArea : Bool := false
  /-- 제154조 제1항 단서 사유(수용, 해외이주, 취학·근무·질병 등)에 해당한다(법원 판단). -/
  periodException : Bool := false
  /-- 양도 당시 고급주택·고가주택이다. -/
  highValue : Bool := false
  /-- 수용 후 잔존 부수토지를 양도하기까지 걸린 개월 수. -/
  landAfterExpropriation : Option Nat := none
  special : Special := .none
  deriving Repr

/-- 결론. -/
inductive Verdict
  /-- 비과세. -/
  | exempt
  /-- 과세(비과세 요건 불충족, 또는 고급주택). -/
  | taxable
  /-- 1세대1주택 요건은 갖추었으나 고가주택이라 기준금액 초과분만 과세(법 제95조 제3항). -/
  | excessOnly
  /-- 결론을 유보한다. -/
  | undetermined
  deriving Repr, DecidableEq

/-! ## 규칙 -/

/-- 양도일 현재 주택 수에 들어가는 자산인가.
`lit`: 문언 규칙(실제 용도로 판단). `entAlways`: 입주권·분양권을 시기와 무관하게 센다(양도 자산이 입주권일 때). -/
def Other.counts (o : Other) (lit entAlways : Bool) (lawCite : Option Nat) (t : Option Date) :
    Option Bool :=
  let isHouse : Option Bool := match o.kind with
    | .house => some (if lit then o.usedAsDwelling else o.dwellingStructure)
    | .entitlement =>
      if entAlways then some true
      else o.approval.map fun ap => decide (ap ≥ 20060101) && citeAllows lawCite 7837
    | .presale =>
      if entAlways then some true
      else o.acquired.map fun a => decide (a ≥ 20210101) && citeAllows lawCite 17477
  let after : Bool := match o.acquired, t with
    | some a, some d => decide (a > d)
    | _, _ => false
  if after then some false
  else match o.held, isHouse with
    | some false, _ => some false
    | _, some false => some false
    | some true, ih => ih
    | none, _ => none

/-- 양도일 현재 다른 주택 수. 하나라도 판단할 수 없으면 `none`. -/
def otherHouses (f : Facts) (lit entAlways : Bool) : Option Nat :=
  f.others.foldr (fun o acc => match o.counts lit entAlways f.citation.lawBefore f.transfer, acc with
    | some b, some n => some (n + if b then 1 else 0)
    | _, _ => none) (some 0)

/-- 거주요건이 이 주택에 걸리는가. -/
def residenceApplies (f : Facts) (r : Req) : Option Bool :=
  match r.scope with
  | .none => some false
  | .all => some true
  | .area => some f.residenceArea
  | .adjusted =>
    if !f.residenceArea then some false
    else f.subjectAcquired.map fun a => decide (a > 20170802)

/-- 기간 요건 한 버전에 대한 판단. -/
def checkReq (f : Facts) (r : Req) : Option Bool :=
  if f.periodException then some true
  else
    let hold : Option Bool := match f.holdingMonths with
      | none => some true
      | some h => some (decide (h ≥ r.hold))
    let resMet : Bool :=
      (match f.residenceMonths with
        | none => true
        | some m => decide (m ≥ r.res)) ||
      (match r.altHold, f.holdingMonths with
        | some a, some h => decide (h ≥ a)
        | _, _ => false)
    let res : Option Bool := match residenceApplies f r with
      | some false => some true
      | some true => some resMet
      | none => if resMet then some true else none
    and2 hold res

/-- 보유·거주 요건(제154조 제1항). -/
def periodsOk (f : Facts) : Option Bool :=
  agree ((candidates f.citation.decreeBefore f.transfer baseReq reqSteps).map (checkReq f))

/-- 조정대상지역 안에서 갈아타는 경우의 일시적 2주택 요건(versions.md G-3의 8).
해당하면 일반 연혁 대신 이 요건을 쓴다. 양도일이 있어야 판단한다. -/
def adjustedRule (cite : Option Nat) (d : Date) (x : TempTwo) : Option TempRule :=
  let cut := x.newContract.getD x.newAcquired
  if !x.bothAdjusted then none
  else if decide (d ≥ 20261001) && decide (x.newAcquired ≥ 20260804) && decide (cut ≥ 20260804)
      && citeAllows cite 36737 then some { years := 2, gap := true }
  else if decide (d ≥ 20230112) && citeAllows cite 33267 then none
  else if decide (d ≥ 20220510) && decide (cut > 20180913) && citeAllows cite 32654 then
    some { years := 2, gap := true }
  else if decide (d ≥ 20200211) && decide (cut > 20191216) && citeAllows cite 30395 then
    some { years := 1, gap := true, moveIn := true }
  else if decide (d ≥ 20181023) && decide (cut > 20180913) && citeAllows cite 29242 then
    some { years := 2, gap := true }
  else none

/-- 일시적 2주택 요건 한 버전에 대한 판단. -/
def checkTemp (f : Facts) (x : TempTwo) (r : TempRule) : Option Bool :=
  and3 [f.transfer.map (fun d => decide (d ≤ addYears x.newAcquired r.years)),
    (if r.gap then
      match f.subjectAcquired with
      | some s => some (decide (x.newAcquired ≥ addYears s 1))
      | none => some true
     else some true),
    (if r.moveIn then x.movedIn else some true)]

/-- 일시적 2주택의 기간·취득 간격·전입 요건. -/
def tempWindowOk (f : Facts) (x : TempTwo) : Option Bool :=
  let c := f.citation.decreeBefore
  match f.transfer.bind (fun d => adjustedRule c d x) with
  | some r => checkTemp f x r
  | none => agree ((candidates c f.transfer { years := 1 } tempSteps).map (checkTemp f x))

/-- 날짜 조건 `t ≤ base + 기간`. -/
def withinYears (f : Facts) (base : Date) (steps : List (Step Nat)) : Option Bool :=
  agree ((candidates f.citation.decreeBefore f.transfer 1 steps).map fun y =>
    f.transfer.map fun d => decide (d ≤ addYears base y))

/-- 특례(또는 특례 없이 다른 주택이 없음) 요건. 양도 자산이 주택일 때. -/
def specialOk (lit : Bool) (f : Facts) : Option Bool :=
  let n := otherHouses f lit false
  match f.special with
  | .none => n.map (· == 0)
  | .temporaryTwo x =>
    and3 [n.map (· == 1), some x.oneHouseBefore, some (lit || !x.rebuildOfOwn), tempWindowOk f x]
  | .marriage m each => and3 [some each, n.map (· == 1), withinYears f m marriageSteps]
  | .parentSupport m each => and3 [some each, n.map (· == 1), withinYears f m parentSteps]
  | .rural prior eligible => and2 (n.map (· == 1)) (some (!prior || (!lit && !eligible)))
  | .other applies => some applies

/-- 양도 자산이 입주자 지위일 때의 요건(구 시행령 제155조 제16항, 2006년 이후 제16항·제17항). -/
def entitlementOk (lit : Bool) (f : Facts) (e : Entitlement) : Option Bool :=
  let n := otherHouses f lit true
  let base : Option Bool :=
    if !lit && f.periodException then some true else e.baseMet
  let rest : Option Bool := match f.special with
    | .none => n.map (· == 0)
    | .temporaryTwo x =>
      -- 문언: 영 제19254호(2006. 1. 1.) 전에는 "양도일 현재 다른 주택이 없는 경우"만 있다.
      let textual : Option Bool :=
        if lit then inForce f.citation.decreeBefore f.transfer 19254 20060101 else some true
      and3 [textual, n.map (· == 1), some (lit || !x.rebuildOfOwn), tempWindowOk f x]
    | .other applies => some applies
    | _ => some false
  and2 base rest

/-- 수용 후 잔존 부수토지의 양도 기한을 지켰는가. -/
def landOk (f : Facts) : Option Bool :=
  match f.landAfterExpropriation with
  | none => some true
  | some m => agree ((candidates f.citation.decreeBefore f.transfer 12 landSteps).map fun lim =>
      some (decide (m ≤ lim)))

/-- 고가주택 초과분만 과세하는 체계인가(법률 제6781호, 2003. 1. 1. 이후 양도분). 아니면 고급주택 전부 과세. -/
def excessRegime (f : Facts) : Option Bool :=
  inForce f.citation.lawBefore f.transfer 6781 20030101

def judgeWith (lit : Bool) (f : Facts) : Verdict :=
  if !f.household then .taxable
  else
    let core : Option Bool := match f.entitlement with
      | some e => and2 (entitlementOk lit f e) (landOk f)
      | none =>
        if !f.subjectIsHouse then some false
        else and3 [specialOk lit f, periodsOk f, landOk f]
    match core with
    | some false => .taxable
    | some true =>
      if !f.highValue then .exempt
      else match excessRegime f with
        | some true => .excessOnly
        | some false => .taxable
        | none => .undetermined
    | none =>
      if f.highValue && excessRegime f == some false then .taxable else .undetermined

/-- 규칙 1: 문언 규칙(보정 전). -/
def literal (f : Facts) : Verdict := judgeWith true f

/-- 규칙 2: 판례로 보정한 규칙. -/
def calibrated (f : Facts) : Verdict := judgeWith false f

end VJK.PIT.OneHouse

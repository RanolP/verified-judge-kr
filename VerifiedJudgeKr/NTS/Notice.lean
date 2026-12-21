import VerifiedJudgeKr.Basic

/-!
# 납세고지(납부고지)의 방식과 하자 (구 국세징수법 제9조, 현행 국세징수법 제6조)

조문 원문은 `data/statutes/국세징수법/법률/제9조/`, `제6조/`, 버전표는 `docs/ntc9/versions.md`(무시할 파일 목록 포함).

질문: 납세고지의 절차·형식상 하자 때문에 그 부과처분(또는 징수처분)이 위법한가.
`lawful`은 "납세고지의 방식·하자를 이유로는 처분이 취소되거나 무효로 되지 않는다", `unlawful`은 "그 하자 때문에 처분이 위법(취소 대상 또는 무효)".

조문(구 제9조 제1항, 1975. 1. 1.~2020. 12. 31. / 현행 제6조 제1항, 2021. 1. 1.~): 세무서장은 국세를 징수하려면
과세기간(과세연도)·세목·세액·산출근거·납부기한·납부장소를 적은 고지서를 발급하여야 한다.
- 현행 제6조 제1항은 납부기한을 "납부고지를 하는 날부터 30일 이내의 범위로 정한다"고 한다(계산으로 옮김).
  구법에서는 제11조가 "30일 내로 지정할 수 있다"(재량)였다.
- 2020. 1. 1. 이후 납세의무가 성립한 국세의 납부지연가산세 중 납부기한이 지난 뒤의 가산세는 고지서 없이 징수할 수 있다
  (법률 제16842호 제9조 제1항 단서·부칙 제5조, 현행 제6조 제1항 단서).
- 현행 제6조는 2020. 1. 1. 전에 납세의무가 성립한 국세에는 적용하지 않는다(법률 제17758호 부칙 제20조: 종전 제9조).

판결이 적지 않은 사항(`none`)은 다툼이 없는 것으로 본다.
-/

namespace VJK.NTS.Notice

/-- 하자를 다투는 소송상 지위. -/
inductive Posture
  | revocation  -- 그 고지에 의한 처분의 취소를 구함
  | nullity     -- 무효확인, 또는 하자가 당연무효 사유인지만 문제됨
  | prior       -- 확정되었거나 증액경정에 흡수된 당초 처분의 고지 하자를 들어 다툼
  deriving Repr, DecidableEq

/-- 여러 납세의무자(공동상속인 등)에게 고지할 때 개인별 세액(금액)이 적힌 곳. -/
inductive PerPerson
  | inNotice   -- 고지서 본문
  | attached   -- 고지서에 첨부한 명세서
  | separate   -- 고지서와 같은 무렵 따로 통지한 서면
  | missing    -- 총세액과 지분·비율뿐, 개인별 금액 없음
  deriving Repr, DecidableEq

structure Facts where
  /-- 고지일(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  /-- 납세의무 성립일. -/
  accrual : Option Nat := none
  /-- 고지서에 적힌 납부기한. -/
  dueDate : Option Nat := none
  /-- 서면 고지서 발부. -/
  issued : Option Bool := none
  year : Option Bool := none
  item : Option Bool := none
  amount : Option Bool := none
  /-- 세액의 산출근거 기재. `base`(과세표준), `rate`(세율)는 그 구성 항목. -/
  basis : Option Bool := none
  base : Option Bool := none
  rate : Option Bool := none
  dueStated : Option Bool := none
  place : Option Bool := none
  /-- 개별 세법령이 따로 요구하는 기재·첨부(계산명세서 등) 충족. 판단을 입력으로 받는다. -/
  special : Option Bool := none
  /-- 여러 과세처분을 한 고지서로 고지할 때 처분별 구분 기재. -/
  separate : Option Bool := none
  perPerson : Option PerPerson := none
  /-- 납세의무자 표시로 동일성 식별 가능. 판단을 입력으로 받는다. -/
  identifiable : Option Bool := none
  /-- 처분에 앞서 과세예고통지서 등 서면 교부. -/
  priorGiven : Option Bool := none
  /-- 그 서면에 누락 사항이 제대로 기재. -/
  priorComplete : Option Bool := none
  posture : Option Posture := none
  /-- 국세환급금 환수 고지. -/
  recovery : Option Bool := none
  /-- 환수처분이라는 점과 사유를 고지서 문언으로 알 수 있음. 판단을 입력으로 받는다. -/
  recoveryClear : Option Bool := none
  /-- 납부기한 뒤의 납부지연가산세만을 고지서 없이 징수. -/
  latePenaltyOnly : Option Bool := none
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

/-- 판결이 적지 않은 사항은 다툼 없음. -/
def ok (x : Option Bool) : Bool := x.getD true

/-- `YYYYMMDD`를 날수로(그레고리력 연속 일수, 차이 계산용). -/
def dayNumber (d : Nat) : Nat :=
  let y := d / 10000
  let m := d / 100 % 100
  let dd := d % 100
  let a := (14 - m) / 12
  let y' := y + 4800 - a
  let m' := m + 12 * a - 3
  dd + (153 * m' + 2) / 5 + 365 * y' + y' / 4 - y' / 100 + y' / 400

/-- 납세의무 성립이 2020. 1. 1. 이후인가. 성립일을 모르면 고지일이 2020년 전일 때만 확정된다(성립 ≤ 고지). -/
def newEra (f : Facts) : Option Bool :=
  match f.accrual with
  | some a => some (decide (a ≥ 20200101))
  | none => if f.date < 20200101 then some false else none

/-- 현행 제6조 적용 여부: 고지일 2021. 1. 1. 이후 ∧ 납세의무 성립 2020. 1. 1. 이후(부칙 제20조). -/
def sec6 (f : Facts) : Option Bool :=
  if f.date < 20210101 then some false else newEra f

/-- 고지서 없이 징수할 수 있는 경우(납부기한 뒤 납부지연가산세, 2020. 1. 1. 이후 성립분). -/
def noNoticeNeeded (f : Facts) : Option Bool :=
  if f.latePenaltyOnly == some true then newEra f else some false

/-- 조문이 열거한 기재사항(과세기간·세목·세액·산출근거·납부기한·납부장소). 산출근거는 과세표준·세율 누락도 누락으로 본다. -/
def itemsStated (f : Facts) : Bool :=
  ok f.year && ok f.item && ok f.amount && ok f.basis && ok f.base && ok f.rate && ok f.dueStated && ok f.place

/-- 납부기한이 고지일부터 30일 이내인가(현행 제6조 제1항 괄호). -/
def within30 (f : Facts) (d : Nat) : Bool :=
  decide (f.date ≤ d) && decide (dayNumber d ≤ dayNumber f.date + 30)

/-- 납부기한 날짜 요건. 현행 제6조 적용분은 30일 범위(문언). `calibrated`는 구법에서도 고지일 전 날짜면 위법(2003두14604). -/
def dueOk (calibrated : Bool) (f : Facts) : Option Bool :=
  match f.dueDate with
  | none => some true
  | some d =>
    if calibrated && d < f.date then some false
    else match sec6 f with
      | some false => some true
      | some true => some (within30 f d)
      | none => if within30 f d then some true else none

def toVerdict : Option Bool → Verdict
  | some true => .lawful
  | some false => .unlawful
  | none => .undetermined

def both : Verdict → Verdict → Verdict
  | .unlawful, _ => .unlawful
  | _, .unlawful => .unlawful
  | .lawful, .lawful => .lawful
  | _, _ => .undetermined

/-- 기재사항 판단. -/
def contentVerdict (calibrated : Bool) (f : Facts) : Verdict :=
  if !calibrated then (if itemsStated f then .lawful else .unlawful)
  -- 국세환급금 환수 고지: 환수처분임과 사유를 알 수 있으면 근거규정·계산내역이 없어도 적법 (2013두17305)
  else if f.recovery == some true then (if ok f.recoveryClear then .lawful else .unlawful)
  else
    -- 개별 세법령의 계산명세서 등 (98두19650, 2000두6237, 2001두1543), 과세처분별 구분 기재 (2001두1543, 2010두12347),
    -- 공동상속인별 세액 특정 (98두19650, 2004두13837; 첨부 명세서면 충분 98두892, 같은 날 별도 통지도 무방 2007두16493)
    let extra := ok f.special && ok f.separate && f.perPerson != some .missing
    if itemsStated f && extra then .lawful
    -- 하자의 치유: 처분에 앞서 교부한 과세예고통지서 등에 필요적 기재사항이 제대로 기재 (99두8039, 2005두5505, 2008두5773, 2010두12347)
    else if f.priorComplete == some true && f.priorGiven != some false then .lawful
    else if f.priorGiven == some true && f.priorComplete == none then .undetermined
    else .unlawful

def core (calibrated : Bool) (f : Facts) : Verdict :=
  -- 확정되었거나 증액경정에 흡수된 당초 처분의 고지 하자는 이 사건 처분의 위법사유가 아니다 (2002두9971, 2007두16493)
  if calibrated && f.posture == some .prior then .lawful
  -- 고지서를 발부하지 않았다 (문언)
  else if f.issued == some false then .unlawful
  -- 납세의무자 표시로 동일성을 식별할 수 없으면 납세고지의 효력이 없다 (2007두6632)
  else if calibrated && f.identifiable == some false then .unlawful
  -- 기재사항 누락은 취소사유일 뿐 당연무효 사유가 아니다 (99두3089, 2007두16493)
  else if calibrated && f.posture == some .nullity then .lawful
  else both (contentVerdict calibrated f) (toVerdict (dueOk calibrated f))

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  match noNoticeNeeded f with
  | some true => .lawful
  | some false => core calibrated f
  | none => if core calibrated f = .lawful then .lawful else .undetermined

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.NTS.Notice

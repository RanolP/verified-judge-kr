import VerifiedJudgeKr.Basic

/-!
# 불법행위 손해배상청구권의 소멸시효 (민법 제766조, 국가재정법 제96조·구 예산회계법 제96조)

조문 원문은 `data/statutes/민법/`, `data/statutes/국가재정법/`, 버전표는 `docs/tort766/versions.md`.

- 단기: 손해 및 가해자를 안 날부터 3년(제766조①). 초일 불산입(민법 제157조)이므로 안 날 d에 대해 d의 3년 뒤 같은 날까지 행사하면 된다.
- 장기: 불법행위를 한 날부터 10년(제766조②). 국가·지방자치단체에 대한 금전채권은 5년(국가재정법 제96조②, 구 예산회계법 제96조②, 지방재정법).
- 과거사정리법 제2조①3·4호 사건: 헌법재판소 2018. 8. 30. 2014헌바148 등 위헌결정으로 장기시효(민법 제166조①·제766조②의 적용 부분)가 적용되지 않는다.
  위헌결정은 결정 당시 계속 중인 사건에 미치므로 이 조건에만 선고일(`decided`)을 쓴다.
- 미성년자 성적 침해: 성년이 될 때까지 진행하지 않는다(제766조③, 2020. 10. 20. 신설, 부칙 제2조: 시행 당시 시효가 완성되지 않은 청구권에도 적용).

결론 `lawful` = 시효 완성(청구권 소멸), `unlawful` = 시효 미완성 또는 시효 항변 배척, `undetermined`.
판결이 적지 않은 기산점·행사일(`none`)은 시효 완성의 근거가 없는 것으로 본다(시효 항변은 채무자가 증명).
날짜는 YYYYMMDD 정수이고 'n년 뒤 같은 날'은 `d + n * 10000`으로 계산한다(2월 29일 기산은 하루 차이가 날 수 있다).
-/

namespace VJK.Civil.TortLimitation

structure Facts where
  /-- 기준일(불법행위일, 없으면 선고일). 조문 버전 선택에만 쓴다. -/
  date : Nat
  /-- 장기시효 기산일(불법행위일·손해 현실화일). -/
  act : Option Nat := none
  /-- 손해 및 가해자를 안 날. -/
  know : Option Nat := none
  /-- 법원이 피해자가 아직 알지 못했다고 판단. -/
  knowUnknown : Option Bool := none
  /-- 시효중단 효력이 생긴 가장 이른 날 또는 소 제기일. -/
  claim : Option Nat := none
  stateMoney : Option Bool := none
  pastHistory : Option Bool := none
  minorSexual : Option Bool := none
  majority : Option Nat := none
  /-- 시효 항변이 신의칙 위반·권리남용으로 배척됨. -/
  abuse : Option Bool := none
  /-- 대법원 선고일. 위헌결정의 효력이 미치는 사건(결정 당시 계속 중)인지 가르는 데만 쓴다(조문 버전 선택에는 쓰지 않는다). 0 = 모름(계속 중으로 본다). -/
  decided : Nat := 0
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def or2 : Option Bool → Option Bool → Option Bool
  | some true, _ => some true
  | _, some true => some true
  | some false, some false => some false
  | _, _ => none

def toVerdict : Option Bool → Verdict
  | some true => .lawful
  | some false => .unlawful
  | none => .undetermined

def givenNot (x : Option Bool) : Option Bool := some (!(x.getD false))

def addYears (d n : Nat) : Nat := d + n * 10000

/-- 헌법재판소 2018. 8. 30. 2014헌바148 등 위헌결정일. 이날 이후 선고된(= 결정 당시 계속 중인) 과거사 사건에 장기시효를 적용하지 않는다. -/
def pastHistoryFrom : Nat := 20180830

/-- 제766조③ 시행일(법률 제17503호). -/
def minorSexualFrom : Nat := 20201020

/-- 기간 [start, start+n년] 안에 행사했는가의 반대(= 기간 경과). -/
def lapsed (start : Nat) (years : Nat) (claim : Nat) : Bool := decide (claim > addYears start years)

/-- 장기시효 연수: 국가·지자체 금전채권 5년, 그 밖 10년. -/
def longYears (f : Facts) : Nat := if f.stateMoney = some true then 5 else 10

/-- 성년까지 정지(제766조③): 시행일 당시 종전 규정으로 시효가 완성되지 않았어야 한다(부칙 제2조). -/
def minorDelay (f : Facts) (start : Nat) : Nat :=
  match f.minorSexual, f.majority with
  | some true, some m =>
    let oldShort := match f.know with | some k => lapsed k 3 minorSexualFrom | none => false
    let oldLong := match f.act with | some a => lapsed a (longYears f) minorSexualFrom | none => false
    if !oldShort && !oldLong then max start m else start
  | _, _ => start

/-- 행사일을 알 수 없으면 시효 완성의 근거가 없다(`some false`). 보정에서 `none`(판단 불가)도 시험했으나 보정용 재현이 줄어 버렸다. -/
def noClaim (_calibrated : Bool) : Option Bool := some false

def shortExpired (calibrated : Bool) (f : Facts) : Option Bool :=
  if f.knowUnknown = some true then some false else
  match f.know, f.claim with
  | some k, some c => some (lapsed (minorDelay f k) 3 c)
  | some _, none => noClaim calibrated
  | none, _ => some false

def pastHistoryExempt (f : Facts) : Bool :=
  f.pastHistory = some true && (f.decided == 0 || f.decided ≥ pastHistoryFrom)

def longExpired (calibrated : Bool) (f : Facts) : Option Bool :=
  if pastHistoryExempt f then some false else
  match f.act, f.claim with
  | some a, some c => some (lapsed (minorDelay f a) (longYears f) c)
  | some _, none => noClaim calibrated
  | none, _ => some false

/-- 기간을 계산할 날짜(행사일, 그리고 안 날·기산일 중 하나)가 없는가. -/
def datesMissing (f : Facts) : Bool := f.claim.isNone || (f.know.isNone && f.act.isNone)

/-- `calibrated`: 날짜가 없어 기간을 계산할 수 없는데 법원이 시효 항변의 권리남용을 명시적으로 배척했으면(`abuse = some false`)
시효 완성을 전제로 한 판단으로 본다(권리남용 문제는 시효 완성 뒤에야 생긴다).
`literal`: 조문(과 위헌결정·부칙)만. `calibrated`: 시효 항변의 권리남용 배척(민법 제2조 판례)도 반영. -/
def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  let computed := or2 (shortExpired calibrated f) (longExpired calibrated f)
  let expired := if calibrated && datesMissing f && f.abuse = some false && !pastHistoryExempt f then some true else computed
  toVerdict <| if calibrated then and2 expired (givenNot f.abuse) else expired

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.Civil.TortLimitation

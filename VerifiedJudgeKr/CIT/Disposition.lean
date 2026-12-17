import VerifiedJudgeKr.Basic

/-!
# 소득처분 (법인세법 제67조, 시행령 제106조; 구 법인세법 제32조 제5항, 구 시행령 제94조의2)

조문 원문은 `data/statutes/`, 버전표는 `docs/cit67/versions.md`.

익금산입액이 사외유출되었으면 귀속자에 따라 처분한다.
- 출자자(임원·사용인 아님)이면 배당.
- 임원·사용인(대표자 포함)이면 상여.
- 법인이나 사업자이고 그 소득에 이미 들어 있으면 기타사외유출.
- 그 밖의 자이면 기타소득.
- 귀속이 불분명하거나 추계 결정이면 대표자 상여.
사외유출이 아니면 유보로 처분한다.

결론은 `lawful`(처분 적법), `unlawful`, `undetermined`(심리미진 환송 등).
판결이 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
-/

namespace VJK.CIT.Disposition

inductive Disposition | dividend | bonus | otherOutflow | otherIncome | retained
  deriving Repr, DecidableEq

inductive Recipient | shareholder | officer | employee | business | otherPerson | unclear | representative
  deriving Repr, DecidableEq

structure Facts where
  /-- 사업연도 말(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  /-- 과세관청이 한 처분. -/
  disposition : Disposition
  recipient : Option Recipient := none
  /-- 사외유출 여부. -/
  outflow : Option Bool := none
  /-- 추계 결정 여부. -/
  estimated : Option Bool := none
  /-- 상여 대상자가 실질적 대표자인지. -/
  realRep : Option Bool := none
  /-- 귀속자의 각 사업연도 소득 등에 이미 포함되었는지. -/
  alreadyTaxed : Option Bool := none
  /-- 사외유출 뒤 회수되었는지. -/
  recovered : Option Bool := none
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def toVerdict : Option Bool → Verdict
  | some true => .lawful
  | some false => .unlawful
  | none => .undetermined

def given (x : Option Bool) : Option Bool := some (x.getD true)

/-- 귀속자에 맞는 처분인지. 귀속자를 판결이 적지 않았으면 다툼 없음. -/
def fitsRecipient (f : Facts) : Option Bool :=
  match f.recipient with
  | none => some true
  | some .shareholder => some (f.disposition == .dividend)
  | some .officer | some .employee => some (f.disposition == .bonus)
  | some .representative => if f.disposition == .bonus then given f.realRep else some false
  | some .unclear => if f.disposition == .bonus then given f.realRep else some false
  | some .business =>
      if f.disposition == .otherOutflow then given f.alreadyTaxed
      else some (f.disposition == .otherIncome)
  | some .otherPerson => some (f.disposition == .otherIncome)

/-- `literal`: 판결이 적지 않은 사외유출은 다툼 없음.
`calibrated`: 사외유출은 과세관청이 증명할 요건이라, 판결이 사외유출을 확정하지 않았으면(추계 아님) 처분 종류와 무관하게 판단 유보(사외유출이 먼저).
두 경우 모두 추계 결정이면 대표자 상여가 적법하다(귀속자 불문). -/
def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  if f.disposition == .retained then
    toVerdict (f.outflow.map (! ·) |>.getD true |> some)
  else if f.outflow == some false then .unlawful
  else if f.estimated == some true && f.disposition == .bonus then toVerdict (given f.realRep)
  else
    if calibrated && f.outflow == none then .undetermined
    else toVerdict (and2 (given f.outflow) (fitsRecipient f))

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.CIT.Disposition

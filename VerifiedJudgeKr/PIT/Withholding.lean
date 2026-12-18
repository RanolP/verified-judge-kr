import VerifiedJudgeKr.Basic

/-!
# 원천징수의무 (소득세법 제127조·제128조, 법인세법 제73조·제98조, 구법 대응 조문)

조문 원문은 `data/statutes/소득세법/`, `data/statutes/법인세법/`, 버전표는 `docs/pit127/versions.md`.

원천징수의무자에 대한 징수처분이 적법하려면 세 가지가 필요하다.
- 지급한 소득이 법령상 원천징수 대상이어야 한다(외국법인이면 실질귀속자 기준의 국내원천소득).
- 원고가 그 소득을 지급하는 자여야 한다.
- 실제로 지급했거나 법령상 지급한 것으로 보아야 한다(소득처분 인정소득은 소득금액변동통지 수령 시).

결론은 `lawful`, `unlawful`, `undetermined`. 판결이 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
-/

namespace VJK.PIT.Withholding

inductive Income | interest | dividend | employment | business | otherIncome | retirement | deemed | foreign | other
  deriving Repr, DecidableEq

structure Facts where
  /-- 지급일(또는 지급 의제일), 없으면 선고일. -/
  date : Nat
  income : Option Income := none
  subject : Option Bool := none
  payer : Option Bool := none
  paid : Option Bool := none
  /-- 원천징수의무자가 처음에 실질귀속자·조약 요건대로 원천징수했는지(입력만 받음; false면 과세관청의 재구성이 쟁점). -/
  ownerOk : Option Bool := none
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def andAll (xs : List (Option Bool)) : Option Bool := xs.foldr and2 (some true)

def toVerdict : Option Bool → Verdict
  | some true => .lawful
  | some false => .unlawful
  | none => .undetermined

def given (x : Option Bool) : Option Bool := some (x.getD true)

/-- `literal`: 판결이 적지 않은 요건은 다툼 없음.
`calibrated`: 지급자 여부는 위임·대리 관계에서 사실 확정이 필요한 요건이라, 판결이 지급자를 확정하지 않았으면 판단 유보. -/
def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict <| andAll
    [ given f.subject
    , if calibrated then f.payer else given f.payer
    , given f.paid ]

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.PIT.Withholding

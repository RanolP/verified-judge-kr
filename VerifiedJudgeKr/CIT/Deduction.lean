import VerifiedJudgeKr.Basic

/-!
# 법인세 손금 (법인세법 제19조, 구 법인세법 제9조, 손금불산입 규정)

조문 원문은 `data/statutes/법인세법/`, 버전표는 `docs/cit19/versions.md`.

손금은 법인의 순자산을 감소시키는 거래로 생긴 손실·비용이다. 이 모형은 판결이 다루는 요건을 이렇게 본다.
- 사업 관련성.
- 일반적으로 인정되는 통상적인 것이거나 수익과 직접 관련된 것(통상성).
- 실제 지출 또는 손실 확정(가공·미확정 아님).
- 손금불산입 규정(한도 초과, 업무무관, 벌금 등)에 해당하지 않음.
- 지출 자체가 사회질서에 심히 반하지 않음(판례).

결론은 `deductible`, `notDeductible`, `undetermined`. 판결이 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
-/

namespace VJK.CIT.Deduction

inductive Expense | salary | entertainment | donation | illegal | loss | interest | other
  deriving Repr, DecidableEq

structure Facts where
  /-- 사업연도 말(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  expense : Option Expense := none
  business : Option Bool := none
  ordinary : Option Bool := none
  spent : Option Bool := none
  disallowed : Option Bool := none
  antiSocial : Option Bool := none
  deriving Repr

inductive Verdict | deductible | notDeductible | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def andAll (xs : List (Option Bool)) : Option Bool := xs.foldr and2 (some true)

def toVerdict : Option Bool → Verdict
  | some true => .deductible
  | some false => .notDeductible
  | none => .undetermined

def given (x : Option Bool) : Option Bool := some (x.getD true)
def givenNot (x : Option Bool) : Option Bool := some (!(x.getD false))

/-- 통상성 요건('일반적으로 인정되는 통상적인 것이거나 수익과 직접 관련된 것')을 법률이 명시한 시점.
1998. 12. 28. 전문개정 법인세법(제5581호) 제19조 제2항, 1999. 1. 1. 이후 개시 사업연도부터(버전표 §1).
기준일이 사업연도 말이므로 역년 사업연도의 첫 사업연도 말(1999. 12. 31.)로 근사한다. -/
def ordinaryFrom : Nat := 19991231

/-- `literal`: 통상성은 명문화된 뒤에만 요건.
`calibrated`: 통상성은 손금의 본질적 요건으로 늘 본다(구법 하 판례도 같은 기준). -/
def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict <| andAll
    [ given f.business
    , if calibrated || ordinaryFrom ≤ f.date then given f.ordinary else some true
    , given f.spent
    , givenNot f.disallowed
    , givenNot f.antiSocial ]

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.CIT.Deduction

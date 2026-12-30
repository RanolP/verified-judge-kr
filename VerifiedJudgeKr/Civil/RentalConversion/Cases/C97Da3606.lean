import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 1997-06-13 선고 97다3606 (건물명도)

원문: precedent-kr `민사/대법원/대법원_1997-06-13_97다3606.md` (sha256 `428cec2147d3657a…`).
문장 대장: `docs/rent21/ledger/97다3606.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C97Da3606

namespace I1

/-!
## 쟁점 97다3606-1 — 보정용

법원의 결론: 매각(분양전환) 계약이 무효가 아니다
[s8] 원문: "위 법령에 위반하여 우선매각 대상자가 아닌 제3자에게 이를 매각하였다는 사정만으로는 그 사법상의 효력이 무효로 되는 것은 아니라고 할 것"

이 판결이 스스로 세운 법리로 증명함: breach_valid_1994
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "임대주택법(1993. 12. 27. 법률 제4629호로 구 임대주택건설촉진법이 전문 개정된 것) 제15조" -/
  f1 : w.basis = some (.cited .act1994)
  /-- [s9] 원문: "1995. 1. 26. 원고에게 이전되고, 같은 날 원고가 그 가등기에 기하여 소유권이전등기를 경료한 사실" -/
  f2 : w.titleDate = some 19950126

theorem holding (w : World) (hf : Findings w) : ¬ BreachVoid w := by
  exact not_breachVoid_1994 w (by simp [Governs, basisLaw, hf.f1]) (Or.inr ⟨19950126, hf.f2, by decide⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some (.cited .act1994)
    titleDate := some 19950126 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 97다3606-2 — 보정용

법원의 결론: 매각(분양전환) 계약이 무효가 아니다
[s10] 원문: "위 가등기가 임대주택법상의 임대의무기간 중에 경료된 것이라고 하여 이를 무효로 볼 수는 없는 것이므로"

**미증명** (vocab_gap): 임대의무기간 중에 마친 것은 매각이 아니라 소유권이전등기청구권 보전을 위한 (담보목적) 가등기다. 규칙의 어휘에는 매각만 있고 가등기가 없다. 임대개시일과 임대의무기간의 길이도 적혀 있지 않다.
-/

end I2

end VJK.Civil.RentalConversion.Cases.C97Da3606

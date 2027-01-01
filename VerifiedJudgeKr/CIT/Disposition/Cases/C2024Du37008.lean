import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2026-03-12 선고 2024두37008 (종합소득세부과처분취소[현물출자 과정에서 사외유출된 것인지 여부가 쟁점이 된 사건])

원문: precedent-kr `세무/대법원/대법원_2026-03-12_2024두37008.md` (sha256 `94649089344d1623…`).
문장 대장: `docs/cit67/ledger/2024두37008.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C2024Du37008

namespace I1

/-!
## 쟁점 2024두37008-1 — 검증용(사후 검증)

법원의 결론: 처분(과세)을 위법하다고 보았다
[s32] 원문: "이러한 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: in_kind
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "21억 5,000만 원으로 평가하여 현물출자" -/
  f1 : w.booking = some .inKindContribution

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s35] 원문: "이 사건 지분의 가액이 이 사건 각 토지의 시가와 크게 다르지 않아" -/
  a1 : ¬ w.exchangeGain

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Upheld w := by
  exact fun h => h.2 (Or.inr (Or.inr (Or.inr (Or.inl ⟨hf.f1, ha.a1⟩))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    booking := some .inKindContribution }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C2024Du37008

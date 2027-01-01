import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2007-09-07 선고 2005두5666 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-09-07_2005두5666.md` (sha256 `93d3a40ba9a5cb9e…`).
문장 대장: `docs/cit67/ledger/2005두5666.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C2005Du5666

namespace I2

/-!
## 쟁점 2005두5666-2 — 보정용

법원의 결론: 처분(과세)을 적법하다고 보았다
[s26] 원문: "사실상 취득하였다고 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "소외 주식회사의 임원인 원고에 대하여" -/
  f1 : w.position = some .officer
  /-- [s17] 원문: "상여로 소득처분" -/
  f2 : w.disposed = some .bonus

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "근로의 제공이나 다른 대가 없이 사실상 취득하였다고 판단한 것은 정당하고" -/
  a1 : w.gain = some .freeAsset

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Chargeable w := by
  refine Or.inr ⟨?_, Or.inl ⟨hf.f2, Or.inl ⟨?_, ?_⟩⟩⟩
  · simp [Outflowed, Insider, hf.f1, ha.a1]
  · simp [Insider, hf.f1]
  · simp [Received, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .officer
    gain := some .freeAsset
    disposed := some .bonus }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Disposition.Cases.C2005Du5666

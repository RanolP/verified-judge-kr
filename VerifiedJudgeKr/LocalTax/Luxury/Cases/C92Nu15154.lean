import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1993-05-27 선고 92누15154 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-05-27_92누15154.md` (sha256 `f6793d3ce0f8abf7…`).
문장 대장: `docs/lux13/ledger/92누15154.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C92Nu15154

namespace I2

/-!
## 쟁점 92누15154-2 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s19] 원문: "취득세 중과대상이 되는 사치성재산에 해당된다고 판단한 것은 정당하여 수긍이 가고"

**미증명** (no_facts): 취득일이 판결문에 없고 '개정되기 전의 것' 표기도 없어 복합목욕탕의 호(구 시행규칙 제46조의2 제1항 제3호)가 적용되는 시기인지(OldRule) 정할 수 없다. 영업의 종류(venue)도 허가·신고 업종이나 실제 영업을 사실로 적은 구절이 없고 '복합목욕탕의 실체를 갖추고 있음'이라는 평가만 있어 옮기지 않았다. 처분의 근거(ground)를 직접 말하는 문장도 없다. 그 용도에 사용된다는 것(Used w)과 건축물이라 부속토지 요건이 문제되지 않는다는 것(Attached w)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "취득세 중과대상이 되는 사치성재산에 해당된다고 판단한 것은 정당하여" -/
  f1 : w.tax = .acquisition
  /-- [s19] 원문: "이 사건 건축물 중 목욕장 부분" -/
  f2 : w.object = .building
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.ruleBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "이 사건 건축물 중 목욕장 부분의 현황이 복합목욕탕의 실체를 갖추고 있음을 확정한 다음" -/
  a1 : w.inSubstance

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Used w ∧ Attached w := by
  exact ⟨Or.inr (Or.inr ha.a1), Or.inl (by simp [hf.f2])⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    inSubstance := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Luxury.Cases.C92Nu15154

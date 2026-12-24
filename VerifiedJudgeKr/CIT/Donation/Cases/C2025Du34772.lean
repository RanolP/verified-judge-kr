import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 2026-02-12 선고 2025두34772 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-02-12_2025두34772.md` (sha256 `b8d627c149a67975…`).
문장 대장: `docs/cit25/ledger/2025두34772.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C2025Du34772

namespace I1

/-!
## 쟁점 2025두34772-1 — 검증용(사후 검증)

법원의 결론: 처분이 그르다(쟁점 부분)
[s30] 원문: "원심판단은 정당하다"

**미증명** (rule_gap): '불특정 집단'과 '판매촉진 목적'은 협력업체 직원 등에 대한 할인이 접대인가의 다툼 자체다. 대법원 결론의 다른 근거(당초부터 익금에서 제외되는 매출에누리)와 접대비 엄격해석을 담은 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "공통된 사업상 이해관계로 묶기 어려운 불특정 집단을 대상으로" -/
  f1 : w.toPublicAtLarge = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "판매촉진 등의 목적으로 시행되었다" -/
  a1 : w.aimPromotion

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.toPublicAtLarge = true := by
  exact hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    toPublicAtLarge := true
    aimPromotion := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Donation.Cases.C2025Du34772

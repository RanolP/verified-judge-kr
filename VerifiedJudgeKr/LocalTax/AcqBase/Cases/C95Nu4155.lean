import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 1996-01-26 선고 95누4155 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-01-26_95누4155.md` (sha256 `1d97cf9cab8cf0a5…`).
문장 대장: `docs/acq10/ledger/95누4155.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C95Nu4155

namespace I1

/-!
## 쟁점 95누4155-1 — hold-out(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s16] 원문: "지장물보상금이나 이주비 등 보상금이 이 사건 토지에 대한 취득세의 과세표준인 취득가격에 포함되지 아니한다고 한 결론은 정당하고"

**미증명** (no_facts): 판결문에 처분이 그 비용을 과세표준에 넣었다(costInBase)는 것을 말하는 문장이 없다. 법원은 지장물보상금·이주비가 취득가격에 포함되지 않는다고만 하고 처분의 내용은 적지 않았다. 그 비용이 취득가격에서 빠지고(CostOut) 직접비용 근거가 없다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m7] 원문: "구 지방세법시행령(1993. 12. 31. 대통령령 제14041호로 개정되기 전의 것) 제82조의3 제2항" -/
  f2 : w.decreeBefore = some 14041
  /-- [s15] 원문: "위 지장물보상금 및 이주비 등 보상금" -/
  f3 : w.costKind = some .relocation
  /-- [s14] 원문: "원고 법인이" -/
  f4 : w.acquirerCorp = some true
  /-- [s14] 원문: "이 사건 토지를 협의 또는 수용에 의하여 취득함에 있어서" -/
  f5 : w.cause = some .sale

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "취득의 대상이 아닌 물건이나 권리에 관하여 그 지급원인이 발생 또는 확정된 것이므로" -/
  a1 : w.otherObject
  /-- [s15] 원문: "토지 자체의 가격으로 지급되는 것이 아니라" -/
  a2 : ¬ w.ownPrice

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : CostOut w ∧ ¬ CostGroundMet w .direct := by
  refine ⟨Or.inr (Or.inr (Or.inl ha.a1)), ?_⟩
  simp [CostGroundMet, hf.f3, ha.a2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 14041
    costKind := some .relocation
    acquirerCorp := some true
    cause := some .sale
    otherObject := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C95Nu4155

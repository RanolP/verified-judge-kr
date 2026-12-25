import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1990-04-27 선고 89누596 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-04-27_89누596.md` (sha256 `83c0e84843071625…`).
문장 대장: `docs/vat26/ledger/89누596.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C89Nu596

namespace I1

/-!
## 쟁점 89누596-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s13] 원문: "부가가치세 과세대상거래에 해당한다고 판단하였음은 정당하고"

**미증명** (rule_gap): 무상사용허가가 기부와 별개의 처분이고 법률형식상 대가관계가 없어, '실질적·경제적 대가관계'인지가 곧 다툼이다. 협약·계약이나 사용료 면제액 같은 더 낮은 사실이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "기부채납하면서 같은 달 30.부터 1998.1.29.까지 15년간 위 지하상가의 무상사용허가를 받았는데" -/
  f1 : w.activity = .facilityDonation

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ReturnBenefit w → ¬ GratisToStateExempt w := by
  intro h hg
  exact hg.2.2.1 h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .facilityDonation }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C89Nu596

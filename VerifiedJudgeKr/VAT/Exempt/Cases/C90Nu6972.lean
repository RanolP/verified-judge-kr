import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1991-03-12 선고 90누6972 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-03-12_90누6972.md` (sha256 `01d22bdbeb7a3c9a…`).
문장 대장: `docs/vat26/ledger/90누6972.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C90Nu6972

namespace I1

/-!
## 쟁점 90누6972-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s21] 원문: "원심판단은 정당하고"

**미증명** (rule_gap): 무상사용권 취득이 기부채납의 대가인지가 곧 다툼이다. 원심 인정사실에는 시설투자자 공모에 따른 사업자 선정, 기부채납, 15년 무상사용권 부여가 있지만 기부와 무상사용을 맞바꾸기로 한 협약·계약·허가조건은 없다. 판시사항의 '허가를 받아, 15년간 무상사용권을 취득하기로 하고'라는 요약을 그런 약정의 인정사실로 받을지는 사람이 정해야 한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1989.3. 서울특별시에 기부채납하였고" -/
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

end VJK.VAT.Exempt.Cases.C90Nu6972

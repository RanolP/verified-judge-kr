import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1991-04-26 선고 90누7272 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-04-26_90누7272.md` (sha256 `5cda67878c4ca0f6…`).
문장 대장: `docs/vat26/ledger/90누7272.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C90Nu7272

namespace I2

/-!
## 쟁점 90누7272-2 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s29] 원문: "무상의 공급으로 바뀌는 것이라고 할 수는 없다"

**미증명** (rule_gap): 무상사용권 취득이 기부채납의 대가인지가 곧 다툼이다. 원심 확정 사실에는 '사용료를 면제받는 조건으로 기부채납할 생각'으로 위탁시행을 요청했고 5년 1개월 무상전용사용을 승인받은 뒤 기부채납했다는 것이 있으나, 국가와 그 조건을 약정했거나 붙였다는 사실은 없다. 판시사항의 '사용료를 면제받는 조건으로 이를 국가에 기부채납한 경우'라는 요약을 약정·허가조건의 인정사실로 받을지는 사람이 정해야 한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "위 항만시설의 기부채납 의사를 표시하여" -/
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

end I2

namespace I3

/-!
## 쟁점 90누7272-3 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s33] 원문: "이를 부가가치세가 면제되는 토지의 공급으로 볼 수는 없다는 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "소외 극동건설주식회사에게 위 공사를 도급하여 위 회사가 원고의 부담하에 총공사비 금 2,739,020,000원을 들여 공사를 마친 사실" -/
  f1 : w.activity = .facilityDonation

theorem holding (w : World) (hf : Findings w) : ¬ LandExempt w := by
  simp [LandExempt, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .facilityDonation }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.VAT.Exempt.Cases.C90Nu7272

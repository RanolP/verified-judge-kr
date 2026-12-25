import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1993-12-10 선고 93누12503 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-12-10_93누12503.md` (sha256 `646d8538555a9252…`).
문장 대장: `docs/vat26/ledger/93누12503.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C93Nu12503

namespace I1

/-!
## 쟁점 93누12503-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s10] 원문: "원고가 무상으로 위 가설역사를 건설하여 공급한 것으로는 볼 수 없어 부가가치세 과세거래에 해당하고"

**미증명** (rule_gap): 취득한 것은 점용료를 내는 점용권이라 무상사용권 약정·사용료 면제 사실이 아니다. 점용권이 점용료 이상의 경제적 가치가 있어 대가라는 판단이 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위 협약에 따라 원고가 1987.5.부터 같은 해 7.까지 민자역사건설 기간 동안 철도청이 임시로 사용할 이 사건 가설역사를 건축하여" -/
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

end VJK.VAT.Exempt.Cases.C93Nu12503

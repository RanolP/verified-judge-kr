import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1991-03-22 선고 90누7357 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-03-22_90누7357.md` (sha256 `370986bbd8a085a1…`).
문장 대장: `docs/vat26/ledger/90누7357.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C90Nu7357

namespace I1

/-!
## 쟁점 90누7357-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s12] 원문: "원고의 위 육교공사 보수공사 부분의 기부채납과 그 도로점용료 및 시설사용료의 면제는 서로 경제적 대가관계에 있다고 볼 수밖에 없고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "서울특별시는 원고의 도로점용료 등을 위 공사비 상당액으로 상계되는 기간까지 면제하기로 약정하고" -/
  f1 : w.feeWaivedUpToValue = true

theorem holding (w : World) (hf : Findings w) : ¬ GratisToStateExempt w := by
  simp [GratisToStateExempt, ReturnBenefit, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    feeWaivedUpToValue := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C90Nu7357

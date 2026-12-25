import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1990-04-13 선고 89누3496 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-04-13_89누3496.md` (sha256 `6ce62cb848341c62…`).
문장 대장: `docs/vat26/ledger/89누3496.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C89Nu3496

namespace I1

/-!
## 쟁점 89누3496-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s23] 원문: "용역의 공급에 해당하는 것임이 분명함에도"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고가 교방천을 복개하고 주차장시설을 완공하여 마산시에 기부채납하면 마산시는 원고에게 19년 3개월간 하천복개시설 및 주차장시설물일체(이 뒤에는 "이 사건 주차장시설" 이라고 약칭한다)를 무상으로 점용하도록 하기로 하는 내용의 협약을 체결한 사실" -/
  f1 : w.useRightByAgreement = true

theorem holding (w : World) (hf : Findings w) : ¬ GratisToStateExempt w := by
  simp [GratisToStateExempt, ReturnBenefit, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    useRightByAgreement := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C89Nu3496

import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1990-12-21 선고 90누6842 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-12-21_90누6842.md` (sha256 `46d20762e935eecf…`).
문장 대장: `docs/vat26/ledger/90누6842.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C90Nu6842

namespace I1

/-!
## 쟁점 90누6842-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s10] 원문: "부가가치세가 면제되는 재화 또는 용역의 공급이라 할 수 없을 것이다"

이 판결이 스스로 세운 법리로 증명함: returnBenefit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "남제주군으로부터 위 공원시설물 등에 대한 일정기간 동안의 무상사용권을 부여받기로 하는 내용의 계약을 체결한" -/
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

end VJK.VAT.Exempt.Cases.C90Nu6842

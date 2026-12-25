import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1991-03-12 선고 90누7227 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-03-12_90누7227.md` (sha256 `c8c1e2548ed4deae…`).
문장 대장: `docs/vat26/ledger/90누7227.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C90Nu7227

namespace I1

/-!
## 쟁점 90누7227-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s8] 원문: "부가가치세가 면제되는 재화 또는 용역의 공급이라 할 수 없다고 판단하고 있는 바"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고 등은 위 공사의 준공과 동시에 공사시설물 일체를 부산직할시에 기부하고 부산직할시는 기부자에게 상가시설에 대한 20년간의 무상사용을 허용한다는 조건으로" -/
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

end VJK.VAT.Exempt.Cases.C90Nu7227

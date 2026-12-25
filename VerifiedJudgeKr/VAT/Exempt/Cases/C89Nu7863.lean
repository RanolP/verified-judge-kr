import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1990-04-10 선고 89누7863 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-04-10_89누7863.md` (sha256 `2b626ea9d58aef89…`).
문장 대장: `docs/vat26/ledger/89누7863.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C89Nu7863

namespace I1

/-!
## 쟁점 89누7863-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s11] 원문: "경제적 대가관계에 있다고 보아야 할 것이라고 판단하고 있는 바"

이 판결이 스스로 세운 법리로 증명함: returnBenefit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "그 사용료는 매년 기부재산가액의 5퍼센트 상당액으로 책정하여 합계액이 각 기부재산의 가액에 달할 때까지 사용료를 면제하기로 한 사실" -/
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

end VJK.VAT.Exempt.Cases.C89Nu7863

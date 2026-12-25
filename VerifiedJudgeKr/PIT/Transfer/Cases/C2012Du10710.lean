import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 2014-09-04 선고 2012두10710 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-09-04_2012두10710.md` (sha256 `11c409158dd66339…`).
문장 대장: `docs/pit88/ledger/2012두10710.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C2012Du10710

namespace I1

/-!
## 쟁점 2012두10710-1 — 보정용

법원의 결론: 과세대상인 양도가 아니다
[s13] 원문: "원고들은 양도소득세의 납세의무자가 될 수 없다"

이 판결이 스스로 세운 법리로 증명함: trustee_disposal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "제3자들에게 이 사건 토지 등을 합계 1,780,000,000원에 매도" -/
  f1 : w.form = some .sale
  /-- [s9] 원문: "원고들의 위임이나 승낙 없이 임의로" -/
  f2 : w.disposer = .trusteeUnauthorized
  /-- [s12] 원문: "원고들이 제기한 소송절차에서 상당한 시간이 경과한 후에 조정 성립에 따라" -/
  f3 : w.returnedPromptly = false

theorem holding (w : World) (hf : Findings w) : ¬ Transfer w := by
  simp [Transfer, TransferPre2011, TransferMet, InScope, Onerous, BurdenedDebtPart, Undone, VoidDefeats, TrustDefeats, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := some .sale
    disposer := .trusteeUnauthorized
    returnedPromptly := false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C2012Du10710

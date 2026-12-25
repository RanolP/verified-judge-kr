import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1999-11-26 선고 98두7084 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-11-26_98두7084.md` (sha256 `be0d1f97b5edbe19…`).
문장 대장: `docs/pit88/ledger/98두7084.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C98Du7084

namespace I1

/-!
## 쟁점 98두7084-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s10] 원문: "법리를 오해하여 판결 결과에 영향을 미친 위법"

이 판결이 스스로 세운 법리로 증명함: trustee_disposal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "경락되게 하였고" -/
  f1 : w.form = some .auction
  /-- [s8] 원문: "원고의 동의 없이" -/
  f2 : w.disposer = .trusteeUnauthorized
  /-- [s9] 원문: "수령 즉시 명의신탁의 취지에 따라 원고에게 반환한 것이 아니라" -/
  f3 : w.returnedPromptly = false

theorem holding (w : World) (hf : Findings w) : ¬ Transfer w := by
  simp [Transfer, TransferPre2011, TransferMet, InScope, Onerous, BurdenedDebtPart, Undone, VoidDefeats, TrustDefeats, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := some .auction
    disposer := .trusteeUnauthorized
    returnedPromptly := false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C98Du7084

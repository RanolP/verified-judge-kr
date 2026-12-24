import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 2006-07-27 선고 2004두9944 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-07-27_2004두9944.md` (sha256 `0bce35d0966c149f…`).
문장 대장: `docs/nts22/ledger/2004두9944.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C2004Du9944

namespace I2

/-!
## 쟁점 2004두9944-2 — 보정용

법원의 결론: 납세자의 주장을 배척한다
[s12] 원문: "그러한 소득처분에 기초하여 원고에게 이 사건 종합소득세부과처분을 한 데에 어떠한 잘못이 있다고 할 수 없다는 취지로 판단한 것으로서 결국, 결론에 있어서는 옳고"

이 판결이 스스로 세운 법리로 증명함: recipient_period_end
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "그러한 소득처분에 기초하여 원고에게" -/
  f1 : w.disposedAsIncome = some true
  /-- [s12] 원문: "이 사건 사외유출된 소득금액의 귀속자인 원고" -/
  f2 : w.plaintiffRole = some .recipient

theorem holding (w : World) (hf : Findings w) : RecipientAccruesAtPeriodEnd w := by
  exact ⟨hf.f1, .recipient, hf.f2, rfl, rfl⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disposedAsIncome := some true
    plaintiffRole := some .recipient }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Correction.Cases.C2004Du9944

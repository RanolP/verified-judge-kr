import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 2008-04-24 선고 2006두187 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-04-24_2006두187.md` (sha256 `9e4ad3854b9afcbf…`).
문장 대장: `docs/nts22/ledger/2006두187.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C2006Du187

namespace I2

/-!
## 쟁점 2006두187-2 — 보정용

법원의 결론: 납세자의 주장을 배척한다
[s23] 원문: "원고에 대하여 한 이 사건 종합소득세부과처분이 정당하다고 본 원심의 판단은 정당하므로"

이 판결이 스스로 세운 법리로 증명함: recipient_period_end
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "원고에게 소득금액변동통지서가 적법하게 송달된" -/
  f1 : w.disposedAsIncome = some true
  /-- [s23] 원문: "이 사건 매출누락액 등의 소득금액 귀속자인 원고" -/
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

end VJK.NTS.Correction.Cases.C2006Du187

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
[s10] 원문: "양도소득이 명의신탁자인 원고에게 환원되었다고 하여 원고가 그 양도소득세의 납세의무자라고 판단한 원심판결에는 양도소득세의 납세의무자에 관한 법리를 오해"

이 판결이 스스로 세운 법리로 증명함: late_recovery, trustee_disposal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "경락되게 하였고" -/
  f1 : w.form = some .auction
  /-- [s8] 원문: "원고의 동의 없이 그 담보로 이 사건 토지 지분에 관하여 대금 2억 원의 허위 매매계약서를 작성하여 이 사건 토지 지분에 가처분등기가 경료되도록 하고, 소외 4 등과 사이에 타인 명의의 가공채권을 만들고 이에 의한 법원의 경매절차를 통하여 그 경락대금으로 그들의 채권을 회수하고 나머지 대금은 나누어 갖기로 공모한 사실" -/
  f2 : w.disposer = .trusteeUnauthorized
  /-- [s9] 원문: "원고가 채권가압류, 손해배상청구소송 및 강제집행 등 강제적인 방법을 통하여 이를 추심한 것으로서 경락대금 완납일로부터 2년 이상이 경과한 뒤에야 그 일부를 수령하게 된 것" -/
  f3 : w.proceedsBack = some .lateByLawsuit

theorem holding (w : World) (hf : Findings w) : ¬ w.lateRecoveryExcused → ¬ Transfer w := by
  intro hx h; exact h.2.2.2 ⟨hf.f2, Or.inr ⟨hf.f3, hx⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := some .auction
    disposer := .trusteeUnauthorized
    proceedsBack := some .lateByLawsuit }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C98Du7084

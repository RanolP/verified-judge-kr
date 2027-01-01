import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2024-06-17 선고 2021두35346 (종합소득세부과처분취소[사외유출금을 법인에 반환한 것이 귀속자의 종합소득세에 관한 후발적 경정청구사유가 되는지 여부가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2024-06-17_2021두35346.md` (sha256 `3590358aa8289848…`).
문장 대장: `docs/nts45/ledger/2021두35346.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2021Du35346

namespace I1

/-!
## 쟁점 2021두35346-1 — 검증용(사후 검증)

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s26] 원문: "그 후 원고가 형사재판 계속 중 이 사건 금원을 이 사건 회사들에 지급한 것만으로는 구 국세기본법 제45조의2 제2항 등이 정한 후발적 경정청구사유가 존재한다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: embezzlement
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고는 위 횡령 범행으로 형사재판을 받게 되었고, 그 항소심이 진행 중이던 2015. 5.경 채권양도 및 변제공탁의 방법으로 이 사건 사용료 상당액의 대부분(이하 ‘이 사건 금원’이라고 한다)을 이 사건 회사들에 지급하였다" -/
  f1 : w.event = .embezzlementRepaid
  /-- [s9] 원문: "이 사건 회사들을 실질적으로 지배·경영한 부친 등과 공모하여 이 사건 회사들로부터 상표권 사용료 명목의 돈(이하 ‘이 사건 사용료’라고 한다)을 지급받아 횡령하였다" -/
  f2 : w.controllerInvolved = some true
  /-- [s10] 원문: "그 사용료 상당액이 사외유출된 것으로 보아 2014. 6.~10.경 원고의 기타소득으로 소득처분하였다" -/
  f3 : w.incomeDisposed = some true

theorem holding (w : World) (hf : Findings w) : ¬ w.exceptional → ¬ SubsequentOk w := by
  intro hx
  apply not_subsequent_of_not_ground
  simp only [Ground, hf.f1]
  exact fun h => hx (h.2 ⟨hf.f2, hf.f3⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := .embezzlementRepaid
    controllerInvolved := some true
    incomeDisposed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2021Du35346

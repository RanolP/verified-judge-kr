import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2013-01-16 선고 2011두30687 (직권면직처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2013-01-16_2011두30687.md` (sha256 `54c433a67356b063…`).
문장 대장: `docs/admproc21/ledger/2011두30687.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2011Du30687

namespace I1

/-!
## 쟁점 2011두30687-1 — 검증용(사후 검증)

법원의 결론: 사전통지와 의견제출 기회 부여를 모두 어겼다
[s13] 원문: "원심의 이러한 판단은 앞서 본 법리에 기초한 것으로서, 거기에 상고이유 주장과 같이 행정절차법 적용의 배제 범위와 예외 사유 등에 관한 법리를 오해하거나 판단을 누락하는 등의 위법이 없다"

**미증명** (other): 순환: 공무원 인사 처분이지만 성질상 절차가 곤란·불필요하지 않고 준하는 절차도 없다는 점(제3조 제2항 제9호)과 예외 사유가 없다는 점(제21조 제4항 제3호)이 모두 이 판결에서 다툰 결론이라 unfit·equivalent·natureUseless의 부정을 전제로 받지 않았다. 처분일과 청문을 하지 않았다는 구절도 없다. 사전통지의 본문 위반만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고를 직권면직한 처분" -/
  f1 : w.act = .statusLoss
  /-- [s12] 원문: "대통령기록관장으로 임용된 원고를 직권면직한 처분" -/
  f2 : w.person = .addressee
  /-- [s12] 원문: "별정직 공무원으로 규정한 대통령기록관장으로 임용된 원고를 직권면직한 처분" -/
  f3 : w.subject = .civilService
  /-- [s12] 원문: "원고에게 사전통지를 하지 않고 의견제출의 기회를 주지 아니한 이 사건 처분" -/
  f4 : w.noticed = false
  /-- [s12] 원문: "의견제출의 기회를 주지 아니한 이 사건 처분" -/
  f5 : w.opinionChance = false
  /-- [s12] 원문: "원고가 대통령 기록유출 혐의에 관하여 수사를 받으면서 비위행위에 관하여 해명할 기회를 가졌다" -/
  f6 : .admitted ∈ w.grounds

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NoticeLacking w := by
  exact ⟨by simp [Adverse, hf.f1], Or.inl hf.f2, by simp [NoticeDone, hf.f4]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .statusLoss
    subject := .civilService
    grounds := [.admitted] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2011Du30687

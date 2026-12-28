import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2014-05-16 선고 2012두26180 (직위해제처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2014-05-16_2012두26180.md` (sha256 `f24fa91563696ef6…`).
문장 대장: `docs/admproc21/ledger/2012두26180.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2012Du26180

namespace I1

/-!
## 쟁점 2012두26180-1 — 검증용(사후 검증)

법원의 결론: 행정절차법의 처분 절차가 적용되지 않는다
[s17] 원문: "처분의 사전통지 및 의견청취 등에 관한 행정절차법의 규정이 별도로 적용되지 아니한다고 봄이 상당하다"

이 판결이 스스로 세운 법리로 증명함: service_equivalent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "직위해제처분(이하 ‘이 사건 처분’이라 한다)을 한 사실" -/
  f1 : w.act = .benefitWithdrawal
  /-- [s11] 원문: "국가공무원법 제73조의3 제1항 제2호에 따라 직위해제처분" -/
  f2 : w.subject = .civilService
  /-- [s11] 원문: "피고는 2011. 1. 6. 원고에 대하여" -/
  f3 : w.dispDate = 20110106
  /-- [s15] 원문: "법 제75조 및 제76조 제1항에서 공무원에 대하여 직위해제를 할 때에는 그 처분권자 또는 처분제청권자는 처분사유를 적은 설명서를 교부하도록 하고" -/
  f4 : w.statuteReasonDoc = true
  /-- [s15] 원문: "직위해제처분을 받은 공무원은 사후적으로 소청이나 행정소송을 통하여 충분한 의견진술 및 자료제출의 기회를 보장하고 있다" -/
  f5 : w.statuteReview = true

theorem holding (w : World) (hf : Findings w) : ¬ Covered w := by
  intro c
  exact c.2.2.1 (by simp [ExcludedSubject, hf.f2, hf.f4, hf.f5])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .benefitWithdrawal
    subject := .civilService
    dispDate := 20110106
    statuteReasonDoc := true
    statuteReview := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2012Du26180

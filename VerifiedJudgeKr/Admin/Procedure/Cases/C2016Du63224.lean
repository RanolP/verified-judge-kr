import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2017-04-07 선고 2016두63224 (개인택시운송사업면허취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2017-04-07_2016두63224.md` (sha256 `764be9e9c5abdb2c…`).
문장 대장: `docs/admproc21/ledger/2016두63224.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2016Du63224

namespace I1

/-!
## 쟁점 2016두63224-1 — 검증용(사후 검증)

법원의 결론: 청문(제22조 제1항, 제21조 제2항) 절차를 어겼다
[s22] 원문: "적법한 청문을 실시하였다고 볼 수 없고, 결국 그러한 절차를 결여한 이 사건 처분은 위법하다"

**미증명** (other): 순환: 법원이 살핀 사정에는 의견을 말할 기회(.admitted)뿐 아니라 청문 제의에 응하지 않은 것이 의견진술의 포기인지(.waived)도 있고, 명백한 포기가 아니라는 것은 이 판결에서 다툰 점의 결론이라 전제로 받지 않았다. 그래서 든 사정의 전부가 .admitted 하나라고 적지 못해 HearingExcused를 부정하지 못한다. 위반사실의 시인·사전 진술 기회가 예외가 아니라는 것은 이 판결이 출처인 법리다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고의 개인택시 운송사업면허를 취소" -/
  f1 : w.act = .licenseRevocation
  /-- [s15] 원문: "원고의 개인택시 운송사업면허를 취소" -/
  f2 : w.person = .addressee
  /-- [s15] 원문: "여객자동차 운수사업법 제85조 제1항 제37호에 따라" -/
  f3 : w.subject = .general
  /-- [s15] 원문: "피고는 2015. 12. 9." -/
  f4 : w.dispDate = 20151209
  /-- [s20] 원문: "여객자동차 운수사업법과 행정절차법이 필요적으로 실시하도록 규정하고 있는 청문" -/
  f5 : w.hearingByLaw = true
  /-- [s21] 원문: "그 자리에서 청문절차를 진행하고자 하였음에도 원고가 이에 응하지 않았다" -/
  f6 : w.hearingHeld = false
  /-- [s21] 원문: "원고의 방문 당시 담당공무원이 원고에게 관련 법규와 행정처분 절차에 대하여 설명을 하였다거나 그 자리에서 청문절차를 진행하고자 하였음" -/
  f7 : .admitted ∈ w.grounds

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : (Covered w ∨ HearingByOther w) ∧ HearingLacking w := by
  refine ⟨Or.inr (Or.inl hf.f5), Or.inl hf.f2, Or.inl (Or.inl hf.f5), ?_⟩
  intro h
  simp [HearingDone, hf.f6] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .licenseRevocation
    dispDate := 20151209
    hearingByLaw := true
    grounds := [.admitted] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2016Du63224

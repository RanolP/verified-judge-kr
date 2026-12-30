import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2018-03-13 선고 2016두33339 (퇴교처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2018-03-13_2016두33339.md` (sha256 `eb707ebdf450e3cb…`).
문장 대장: `docs/admproc21/ledger/2016두33339.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2016Du33339

namespace I1

/-!
## 쟁점 2016두33339-1 — hold-out(사후 검증)

법원의 결론: 행정절차법의 처분 절차가 적용된다
[s31] 원문: "이러한 원심판단은 적절하지 않으나"

**미증명** (other): 순환: 제8호(교육·훈련) 쪽은 규칙(expulsion_not_education, 이 판결이 출처)으로 제외되지 않는다. 그러나 법원은 이 처분이 공무원 인사관계 법령에 의한 처분(제3호, s15)에도 든다고 보았고, 제3호 쪽은 성질상 곤란·불필요하지 않고 준하는 절차도 없다는 다툰 결론이 필요하다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "원고에 대한 이 사건 퇴학처분을 하였다" -/
  f1 : w.act = .statusLoss
  /-- [s26] 원문: "원고에 대한 이 사건 퇴학처분을 하였다" -/
  f2 : w.person = .addressee
  /-- [s26] 원문: "2015. 5. 28. 원고에 대한 이 사건 퇴학처분을 하였다" -/
  f3 : w.dispDate = 20150528

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Disposition w ∧ 19980101 ≤ w.dispDate := by
  exact ⟨by simp [Disposition, hf.f1], by simp [hf.f3]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .statusLoss
    subject := .civilService
    dispDate := 20150528 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2016Du33339

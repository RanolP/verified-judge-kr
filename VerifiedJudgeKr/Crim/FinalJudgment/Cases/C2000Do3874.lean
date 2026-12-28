import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2000-10-27 선고 2000도3874 (위계공무집행방해)

원문: precedent-kr `형사/대법원/대법원_2000-10-27_2000도3874.md` (sha256 `b42ea3aadf6e1170…`).
문장 대장: `docs/jeop326/ledger/2000도3874.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2000Do3874

namespace I1

/-!
## 쟁점 2000도3874-1 — 보정용

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s8] 원문: "징벌을 받은 뒤에 형사처벌을 한다고 하여 일사부재리의 원칙에 반하는 것은 아니라고 할 것이므로"

**미증명** (no_facts): 선행 처분이 있었다는 사실을 법원이 인정한 구절이 없다. s8은 "징벌 2월의 처분을 받아 그 집행을 종료하였다고 하더라도"라는 양보절이다. 날짜(1999. 12. 24.)와 기간까지 적었으나 인정했다고 하지는 않았다. 그래서 w.prior = some .discipline를 인정사실로 받지 않고, 그 처분이 있었다고 해도 면소 사유가 아니라는 조건문만 부분 증명했다.
-/

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World)  : w.prior = some .discipline → ¬ FinalBar w := by
  intro h
  exact not_finalBar_of_no_force w (by simp [HasFinalForce, h])

#assert_no_extra_axioms partial_holding

end I1

end VJK.Crim.FinalJudgment.Cases.C2000Do3874

import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 1992-02-11 선고 91도2536 (건축법위반·주차장법위반)

원문: precedent-kr `형사/대법원/대법원_1992-02-11_91도2536.md` (sha256 `89607e1d83a2e25a…`).
문장 대장: `docs/jeop326/ledger/91도2536.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C91Do2536

namespace I1

/-!
## 쟁점 91도2536-1 — 보정용

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s9] 원문: "확정판결과 동일한 효력이 있는 것이라고 볼 수는 없다고 할 것이므로"

**미증명** (no_facts): 선행 처분이 있었다는 사실을 법원이 인정한 구절이 없다. s9는 "소론과 같이 … 확정된 사실이 있다고 하더라도"라는 가정이다. 그래서 w.prior = some .adminFine를 인정사실로 받지 않고, 그 처분이 있었다고 해도 면소 사유가 아니라는 조건문만 부분 증명했다.
-/

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World)  : w.prior = some .adminFine → ¬ FinalBar w := by
  intro h
  exact not_finalBar_of_no_force w (by simp [HasFinalForce, h])

#assert_no_extra_axioms partial_holding

end I1

end VJK.Crim.FinalJudgment.Cases.C91Do2536

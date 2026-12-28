import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 1996-04-12 선고 96도158 (자동차관리법위반)

원문: precedent-kr `형사/대법원/대법원_1996-04-12_96도158.md` (sha256 `62898c4e2cd24e41…`).
문장 대장: `docs/jeop326/ledger/96도158.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C96Do158

namespace I1

/-!
## 쟁점 96도158-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s22] 원문: "따라서 논지는 어느 모로 보나 이유 없다."

**미증명** (no_facts): 선행 처분이 있었다는 사실을 법원이 인정한 구절이 없다. 과태료를 부과받아 납부했다는 것은 상고이유의 요지(s13)에만 있고, s17은 과태료 납부 뒤의 형사처벌에 관한 일반 법리다. 그래서 w.prior = some .adminFine를 인정사실로 받지 않고, 그 처분이 있었다고 해도 면소 사유가 아니라는 조건문만 부분 증명했다.
-/

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World)  : w.prior = some .adminFine → ¬ FinalBar w := by
  intro h
  exact not_finalBar_of_no_force w (by simp [HasFinalForce, h])

#assert_no_extra_axioms partial_holding

end I1

end VJK.Crim.FinalJudgment.Cases.C96Do158

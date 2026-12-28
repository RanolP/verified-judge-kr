import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 1983-12-27 선고 83도2686 (특정범죄가중처벌등에관한법률위반ㆍ보호감호)

원문: precedent-kr `형사/대법원/대법원_1983-12-27_83도2686.md` (sha256 `bc54045e9eb35d95…`).
문장 대장: `docs/jeop326/ledger/83도2686.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C83Do2686

namespace I1

/-!
## 쟁점 83도2686-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s9] 원문: "그것이 일사부재리의 원칙에 반하는 것이라 할 수 없으므로"

**미증명** (no_facts): 선행 처분이 있었다는 사실을 법원이 인정한 구절이 없다. s9는 "일단 기소유예의 처분을 한 것을 그후 다시 재기하여 기소하였다 하여도"라는 양보절이다. 그래서 w.prior = some .noCharge를 인정사실로 받지 않고, 그 처분이 있었다고 해도 면소 사유가 아니라는 조건문만 부분 증명했다.
-/

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World)  : w.prior = some .noCharge → ¬ FinalBar w := by
  intro h
  exact not_finalBar_of_no_force w (by simp [HasFinalForce, h])

#assert_no_extra_axioms partial_holding

end I1

end VJK.Crim.FinalJudgment.Cases.C83Do2686

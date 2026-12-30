import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 2007-03-30 선고 2006다83130 (채무금등)

원문: precedent-kr `민사/대법원/대법원_2007-03-30_2006다83130.md` (sha256 `ac690bf931669e2f…`).
문장 대장: `docs/guar428/ledger/2006다83130.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2006Da83130

namespace I1

/-!
## 쟁점 2006다83130-1 — 검증용(사후 검증)

법원의 결론: 주채무의 감소가 보증채무에 미치지 않는다
[s11] 원문: "정리계획인가의 결정에 의하여 이미 소멸한 신화기공의 주채무 부분에 대하여는 피고들의 연대보증채무가 소멸하지 아니한다는 취지로 판단하였음은 정당하고"

**미증명** (rule_gap): 법원은 정리계획으로 이미 면제된 주채무 부분은 절차 종결 뒤의 조정으로 다시 줄어들 수 없다는 법리로 답했는데 규칙에 이 법리가 없다. 그 부분을 정리계획에 따른 감면(cut)으로 옮기면 다툰 점의 답을 전제로 받게 되어 두지 않았다. 정리계획에 따른 것이면 보증채무에 미치지 않는다는 것까지만 증명한다.
-/

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World)  : w.cut = .reorgPlan → ¬ CutReaches w := by
  exact not_cutReaches_of_reorg w

#assert_no_extra_axioms partial_holding

end I1

end VJK.Civil.Guarantee.Cases.C2006Da83130

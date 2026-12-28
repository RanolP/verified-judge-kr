import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 1989-06-13 선고 88도1983 (사기,향토예비군설치법위반,민방위기본법위반)

원문: precedent-kr `형사/대법원/대법원_1989-06-13_88도1983.md` (sha256 `ae2316880de1e0ae…`).
문장 대장: `docs/jeop326/ledger/88도1983.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C88Do1983

namespace I1

/-!
## 쟁점 88도1983-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s21] 원문: "그후에 형사처벌을 한다고 해서 일사부재리의 원칙에 어긋나는 것이라고 할 수 없다"

**미증명** (no_facts): 선행 처분이 있었다는 사실을 법원이 인정한 구절이 없다. s20·s21은 "납부한 일이 있다 하더라도"라는 가정이고 s22의 "위의 과태료"도 그것을 가리킨다. 그래서 w.prior = some .adminFine를 인정사실로 받지 않고, 그 처분이 있었다고 해도 면소 사유가 아니라는 조건문만 부분 증명했다.
-/

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World)  : w.prior = some .adminFine → ¬ FinalBar w := by
  intro h
  exact not_finalBar_of_no_force w (by simp [HasFinalForce, h])

#assert_no_extra_axioms partial_holding

end I1

end VJK.Crim.FinalJudgment.Cases.C88Do1983

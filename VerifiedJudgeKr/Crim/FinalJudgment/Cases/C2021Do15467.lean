import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2022-04-14 선고 2021도15467 (도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_2022-04-14_2021도15467.md` (sha256 `79b98c9d099d62f9…`).
문장 대장: `docs/jeop326/ledger/2021도15467.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2021Do15467

namespace I1

/-!
## 쟁점 2021도15467-1 — 보정용

법원의 결론: 다툰 공소기각 사유가 없다
[s9] 원문: "원심의 판단에 즉결심판청구 절차 및 공소제기 절차에 관한 법리를 오해한 잘못이 없다"

**미증명** (no_facts): 피고인이 통고처분을 받고 이의를 신청했다는 사실을 인정한 구절이 없다. s10은 피고인이 든 판례가 이의신청이 없었던 사안의 것이고 이의신청이 있는 경우까지 말한 취지가 아니라고 할 뿐이어서, 이 사건의 이의신청은 간접으로만 드러난다. 이의신청이 있었으면 통고처분에 따른 공소제기의 제한이 없다는 조건문만 부분 증명했다.
-/

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World)  : w.noticeObjected = some true → ¬ NoticeBar w := by
  intro h b
  exact b.2.2.2.1 h

#assert_no_extra_axioms partial_holding

end I1

end VJK.Crim.FinalJudgment.Cases.C2021Do15467

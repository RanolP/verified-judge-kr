import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1993-02-26 선고 92다48727 (결의부존재확인)

원문: precedent-kr `민사/대법원/대법원_1993-02-26_92다48727.md` (sha256 `82a52d2069513eee…`).
문장 대장: `docs/shmeet376/ledger/92다48727.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C92Da48727

namespace I1

/-!
## 쟁점 92다48727-1 — hold-out(사후 검증)

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s10] 원문: "이는 다른 특별한 사정이 없는 한 유효한 것이라고 할 것인바, 원심이 같은 취지로 판단한 조치는 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 전원 출석·만장일치를 말하는 구절이 "…이루어졌다면"이라는 가정형이고, 그 사실을 인정한 문장이 판결문에 없다.
-/

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World)  : w.allAgreed = some true → Cured w := by
  exact fun h => Or.inl h

#assert_no_extra_axioms partial_holding

end I1

end VJK.Civil.ShareholderMeeting.Cases.C92Da48727

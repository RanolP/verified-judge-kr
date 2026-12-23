import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1988-05-10 선고 88누803 (특별소비세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-05-10_88누803.md` (sha256 `6a07a9bf5d6eb163…`).
문장 대장: `docs/nts39/ledger/88누803.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C88Nu803

namespace I1

/-!
## 쟁점 88누803-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s11] 원문: "원고를 소외 최인규의 사업양수인으로 보지 아니한 원심의 판단은 옳고"

**미증명** (vocab_gap): 원심이 확정한 사실(s8: 최인규가 원고로부터 나이트클럽 경영권을 건물·기본시설과 함께 임차하여 경영하다가 임차기간 만료로 반환했고, 원고는 경영하지 않고 약간의 시설수리만 한 채 다시 다른 사람에게 임대했다)은 World에 옮길 어휘가 없다(임대차 종료에 따른 반환, 양도인과의 법률행위에 의한 이전이 아님, 양수 후 경영 여부). 법원의 평가로는 '사업양수인이 아니다'라는 결론 문장(s8, s11)만 있고, 포괄 승계가 아니라는 등의 중간 판단 구절이 따로 없다. 그 결론 문장을 ¬ Transferee w 또는 ¬ w.comprehensive 판단 전제로 받으면 곧바로 증명되지만 결론을 전제로 받는 순환이라 넣지 않았다.
-/

end I1

end VJK.NTS.SecondaryLiability.Cases.C88Nu803

import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 1988-02-09 선고 87누1034 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-02-09_87누1034.md` (sha256 `06a6f377aeb28c37…`).
문장 대장: `docs/nts47/ledger/87누1034.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C87Nu1034

namespace I1

/-!
## 쟁점 87누1034-1 — hold-out(사후 검증)

법원의 결론: 위법
[s22] 원문: "과소납부가산세 부과처분을 위법한 것이라고 판단하고 있음은 정당하다"

**미증명** (rule_gap): 영세율 수정세금계산서에 따른 수정신고·추가납부가 의무위반이 아니라는 규칙이 없다(국세기본법 제45조, 부가가치세법 시행령 제59조). "의무위반이 없다"(s21)를 전제로 받으면 순환이다.
-/

end I1

end VJK.NTS.PenaltyKind.Cases.C87Nu1034

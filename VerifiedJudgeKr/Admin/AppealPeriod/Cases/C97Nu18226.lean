import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1998-02-24 선고 97누18226 (택지초과소유부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1998-02-24_97누18226.md` (sha256 `aaa0c8a2e33fbb0a…`).
문장 대장: `docs/admappeal27/ledger/97누18226.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C97Nu18226

namespace I1

/-!
## 쟁점 97누18226-1 — 검증용(사후 검증)

법원의 결론: 심판청구가 청구기간 안에 있었다(또는 기간이 지나지 않았다)
[s10] 원문: "원고가 이 사건 부과처분이 있음을 안 날은 1993. 9. 5.이라 하여 그 때부터 기산하여 행정심판 청구기간이 지나갔는지 여부를 따졌는바, 원심의 조치는 정당하고"

**미증명** (vocab_gap): 다툰 점은 1993. 8. 30. 다른 사람이 고지서를 받은 날이 안 날인가이다. 받은 사람은 원고의 주민등록지에 사는 사람으로, 상대방 본인·사무원등·경비원 어느 값에도 맞지 않는다. 가까운 값을 고르면 그 선택이 곧 결론이 된다. 심판청구일도 판결문에 없다.
-/

end I1

end VJK.Admin.AppealPeriod.Cases.C97Nu18226

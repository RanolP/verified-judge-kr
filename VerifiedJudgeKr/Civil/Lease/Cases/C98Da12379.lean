import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1998-10-13 선고 98다12379 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_1998-10-13_98다12379.md` (sha256 `b7357abb4a5f5304…`).
문장 대장: `docs/lease3/ledger/98다12379.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C98Da12379

namespace I1

/-!
## 쟁점 98다12379-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s9] 원문: "주택임대차보호법에 의하여 우선변제청구권이 인정되는 임대차보증금반환채권은 현행법상 위와 같은 배당요구가 필요한 배당요구채권에 해당하는 것이므로, 같은 취지의 원심 판단은 정당하고"

**미증명** (rule_gap): 법원의 결론은 배당요구를 하지 않은 임차인은 후순위채권자가 배당받은 금액을 부당이득으로 반환청구할 수 없다는 것이다(민사소송법 구 제605조 제1항, 민법 제741조). 배당요구와 부당이득은 규칙에 없다. 판결문에는 이 사건의 임대차·대항요건·확정일자·상대방 권리에 관한 인정사실 문장도 없다.
-/

end I1

end VJK.Civil.Lease.Cases.C98Da12379

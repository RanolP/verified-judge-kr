import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 1982-03-23 선고 81누199 (재산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1982-03-23_81누199.md` (sha256 `e15ffb4bc2debd5b…`).
문장 대장: `docs/prop107/ledger/81누199.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C81Nu199

namespace I2

/-!
## 쟁점 81누199-2 — hold-out(사후 검증)

법원의 결론: 지목된 사람이 납세의무자다(파기환송은 그 방향)
[s9] 원문: "그 건물 및 대지소유자에게 재산세를 중과할 수 있는 것으로 해석함이 상당하다"

**미증명** (no_facts): 원고들이 납기개시일 현재 토지·건축물 과세대장에 소유자로 등재되어 있다는 사실과 납기개시일이 판결문에 없다. 다툼은 임차인의 공장 신설에 소유자를 중과할 수 있는지였다.
-/

end I2

end VJK.LocalTax.PropertyTaxpayer.Cases.C81Nu199

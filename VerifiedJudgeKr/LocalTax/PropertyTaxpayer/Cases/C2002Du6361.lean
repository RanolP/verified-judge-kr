import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 2003-11-28 선고 2002두6361 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-11-28_2002두6361.md` (sha256 `90db5af2f6813327…`).
문장 대장: `docs/prop107/ledger/2002두6361.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C2002Du6361

namespace I1

/-!
## 쟁점 2002두6361-1 — hold-out(사후 검증)

법원의 결론: 지목된 사람은 납세의무자가 아니다(파기환송은 그 방향)
[s8] 원문: "이 사건 체비지의 사실상의 소유자는 원고가 아닌 소외인 등으로 보아야 할 것이라고 판단하였다"

**미증명** (no_facts): 과세기준일(부과연도)이 판결문에 없다. 체비지대장 명의변경(1996. 11. 9.)과 원상회복 판결(1999. 10. 14.) 사이의 과세기준일인지 정할 수 없다.
-/

end I1

end VJK.LocalTax.PropertyTaxpayer.Cases.C2002Du6361

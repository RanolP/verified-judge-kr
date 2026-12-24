import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2001-11-09 선고 2000두1294 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-11-09_2000두1294.md` (sha256 `03ff080d92e8613c…`).
문장 대장: `docs/gift2/ledger/2000두1294.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2000Du1294

namespace I1

/-!
## 쟁점 2000두1294-1 — 보정용

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s8] 원문: "원고의 부모로부터 증여받은 것으로 인정된다고 판단하였다"

**미증명** (rule_gap): [규칙 공백] 자녀의 경락잔대금이 부모가 실제 소유한 부동산의 처분대금 등으로 갚은 대출금에서 나왔다는 사실은 있으나, 이를 증여로 보는 일반 추정 법리가 판결문에 없고 "증여받은 것으로 인정"은 결론 판단 자체다.
-/

end I1

end VJK.Gift.ScopeLedger.Cases.C2000Du1294

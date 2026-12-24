import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2017-04-20 선고 2015두45700 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-04-20_2015두45700.md` (sha256 `7b39d9c80ce058ca…`).
문장 대장: `docs/gift2/ledger/2015두45700.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2015Du45700

namespace I1

/-!
## 쟁점 2015두45700-1 — 검증용(사후 검증)

법원의 결론: 과세할 수 없다
[s25] 원문: "무효인 이 사건 시행령 조항에 근거하여 이루어진 것으로서 위법하다"

**미증명** (rule_gap): [규칙 공백] 시행령 §31⑥이 무효인지가 쟁점 전부다. 무효를 규칙에 넣으면 이 판결의 결론을 법리 모양으로 옮긴 것이 되고, 실제 주식가치 증가가 없었다는 사실은 환송 뒤 판단이라 판결문에 없다.
-/

end I1

end VJK.Gift.ScopeLedger.Cases.C2015Du45700

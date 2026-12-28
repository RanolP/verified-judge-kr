import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2024-02-29 선고 2023다300962 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_2024-02-29_2023다300962.md` (sha256 `36c4c2bec7569e77…`).
문장 대장: `docs/coown265/ledger/2023다300962.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2023Da300962

namespace I1

/-!
## 쟁점 2023다300962-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s11] 원문: "피고 3은 등기의무자가 아니므로, 피고 3에게 말소등기절차 이행을 명할 수 없다"

**미증명** (rule_gap): 공유물분할의 소에서 법원의 재량으로도 등기의무자(등기명의인이나 그 포괄승계인)가 아닌 공유자에게 가등기 말소를 명할 수 없다는 법리가 규칙에 없다. World에는 지분에 마친 가등기와 그 명의인을 적을 필드도 없다. 가등기 말소를 명한 것이 위법한지는 MethodUnlawful이 다루는 분할 방법의 위법과 다른 문제다.
-/

end I1

end VJK.Civil.CoOwnership.Cases.C2023Da300962

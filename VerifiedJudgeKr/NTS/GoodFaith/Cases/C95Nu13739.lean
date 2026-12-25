import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1996-09-10 선고 95누13739 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-09-10_95누13739.md` (sha256 `affb2e15d6bdf74e…`).
문장 대장: `docs/nts15/ledger/95누13739.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C95Nu13739

namespace I1

/-!
## 쟁점 95누13739-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s8] 원문: "신의성실의 원칙에 위반하는 위법한 것이라고 할 수는 없다"

**미증명** (rule_gap): 송달되지 않아 당연 무효인 납부고지 뒤의 새 처분이라는 법리(s8)가 규칙에 없다.
-/

end I1

end VJK.NTS.GoodFaith.Cases.C95Nu13739

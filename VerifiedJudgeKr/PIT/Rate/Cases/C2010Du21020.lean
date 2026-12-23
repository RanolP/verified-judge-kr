import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2012-11-15 선고 2010두21020 (양도소득세 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2012-11-15_2010두21020.md` (sha256 `165bd0dda5fb3007…`).
문장 대장: `docs/pit104/ledger/2010두21020.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2010Du21020

namespace I1

/-!
## 쟁점 2010두21020-1 — 보정용

법원의 결론: 처분이 적용한 세율 구분을 적용할 수 없다(위법)
[s15] 원문: "법리오해 등의 위법이 없다"

**미증명** (no_facts): 판결문은 시행규칙 제83조의5 제1항 제9호의 입법 취지(s12)와 상속인 양도에도 그 규정을 적용한다는 원심의 일반적 판단(s13)만 적고, 이 사건의 사실(처분이 적용한 세율 구분, 토지, 건축물 철거, 상속, 양도일)이나 이 사건 토지에 부득이한 사유가 있고 기간 기준에 못 미친다는 판단을 말하는 구절이 없다. Excepted w에 필요한 w.applied, w.otherExcuse, w.periodShort의 구절이 모두 없다.
-/

end I1

end VJK.PIT.Rate.Cases.C2010Du21020

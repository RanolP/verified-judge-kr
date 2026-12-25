import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2002-09-24 선고 2001두10066 (결손처분취소처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-09-24_2001두10066.md` (sha256 `7935ef2cabbd1f3c…`).
문장 대장: `docs/nts15/ledger/2001두10066.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2001Du10066

namespace I1

/-!
## 쟁점 2001두10066-1 — 보정용

법원의 결론: 원칙 위반이다
[s12] 원문: "구 국세징수법 제86조 제2항의 규정에 반하여 위법하다"

**미증명** (rule_gap): 법원은 결손처분 뒤 불리하게 개정된 징수 규정으로 그 결손처분을 취소할 수 없다고 했다(s11, s12). 규칙의 RetroBreach는 과세요건 완성 시점만 다루고, 징수절차(결손처분과 그 취소)의 경과 법리가 없다. 결손처분일을 과세요건 완성일로 놓지 않았다.
-/

end I1

end VJK.NTS.GoodFaith.Cases.C2001Du10066

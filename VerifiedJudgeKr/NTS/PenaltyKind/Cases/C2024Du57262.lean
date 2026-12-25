import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2025-02-27 선고 2024두57262 (종합소득세부과처분등취소청구의소[구 국세기본법(2013. 6. 7. 법률 제11873호로 개정되기 전의 것, 이하 ‘구 국세기본법’) 제47조의3 제2항 제2호에 따른 가산세의 부과제척기간 도과 여부가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2025-02-27_2024두57262.md` (sha256 `b3682c7869ae650d…`).
문장 대장: `docs/nts47/ledger/2024두57262.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2024Du57262

namespace I1

/-!
## 쟁점 2024두57262-1 — 검증용(사후 검증)

법원의 결론: 위법
[s13] 원문: "5년의 부과제척기간이 경과한 후에 이루어진 것으로서 위법하다고 판단한 것은 정당하다"

**미증명** (rule_gap): 영세율과세표준 부정과소신고가산세의 5년 제척기간 규칙이 없다(Kind에 이 가산세가 없고 기간은 PenaltyPeriodTen뿐이다). 처분일 2018. 8. 1.과 신고기한 다음 날(2012. 7. 26., 2013. 7. 26.)은 원심 2021누54981의 a58에 있다(nts26 대장에 있음). 그 날짜를 넣어도 World에 처분일·기산일 필드가 없어 이 영역에서는 말할 수 없다.
-/

end I1

end VJK.NTS.PenaltyKind.Cases.C2024Du57262

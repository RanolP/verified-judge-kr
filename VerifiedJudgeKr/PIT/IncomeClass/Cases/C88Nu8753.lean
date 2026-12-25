import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 1989-03-28 선고 88누8753 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-03-28_88누8753.md` (sha256 `ec70b1399d0cb39d…`).
문장 대장: `docs/pit20/ledger/88누8753.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C88Nu8753

namespace I2

/-!
## 쟁점 88누8753-2 — hold-out(사후 검증)

법원의 결론: 과세(원천징수)의 소득 구분이 위법하다
[s17] 원문: "같은 취지의 원심판단은 정당하고"

**미증명** (rule_gap): 임대하던 신축건물의 매도는 "주택을 신축하여 판매하는 사업"이 아니라는 판단이다. 임대 후 매도를 사업에서 빼는 조문 규칙이 없고, unlawful 목표에 사업소득 부정 형태도 없다.
-/

end I2

end VJK.PIT.IncomeClass.Cases.C88Nu8753

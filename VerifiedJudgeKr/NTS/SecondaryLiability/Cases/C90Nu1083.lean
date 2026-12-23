import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1990-09-11 선고 90누1083 (제2차납세의무자지정처분등무효확인)

원문: precedent-kr `세무/대법원/대법원_1990-09-11_90누1083.md` (sha256 `cd26366bb6d5fee3…`).
문장 대장: `docs/nts39/ledger/90누1083.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C90Nu1083

namespace I1

/-!
## 쟁점 90누1083-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s9] 원문: "과점주주는 각자 그 주된 납세의무자인 법인의 체납세액 전부에 대하여 제2차 납세의무를 지는 것이라고 판시한 것은 정당하고"

**미증명** (rule_gap): 이 쟁점은 과점주주의 책임이 주식 점유비율로 한정되는지(책임의 범위·액수)다. 규칙에는 책임의 한도가 없다(Rules.lean 머리말: 한도는 액수 문제라 이 파일에 없다). 또 판결문에는 원고의 주주 지위, 지분율, 특수관계인의 보유, 납부고지일(조문 버전), 법인 재산의 부족을 말하는 인정사실 구절이 하나도 없어 Obligor39 w도 증명되지 않는다.
-/

end I1

end VJK.NTS.SecondaryLiability.Cases.C90Nu1083

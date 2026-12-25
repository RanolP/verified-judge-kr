import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2020-01-16 선고 2019두43238 (부가가치세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2020-01-16_2019두43238.md` (sha256 `e912ea7f4e982b07…`).
문장 대장: `docs/vat29/ledger/2019두43238.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2019Du43238

namespace I1

/-!
## 쟁점 2019두43238-1 — 검증용(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함된다
[s28] 원문: "에누리액의 개념과 인정요건 및 실질과세 원칙 등에 관한 법리를 오해한 잘못이 없다"

**미증명** (other): 제휴사에 낸 포인트 적립대금만큼이 통신요금의 에누리인지가 다툼이다. 고객이 요금 전액을 냈다는 것만으로 "약정한 값"(agreedPrice)에 넣으면 다툼이 된 에누리 배제가 항목 선택에 숨어 공허해진다. 적립 약정과 요금 반환의 관계를 가르는 규칙이 없다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C2019Du43238

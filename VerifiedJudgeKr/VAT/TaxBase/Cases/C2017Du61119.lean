import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2019-09-10 선고 2017두61119 (부가가치세경정거부처분취소(이동전화 및 인터넷통신 서비스 의무사용약정 중도 해지시 위약금의 법적 성격))

원문: precedent-kr `세무/대법원/대법원_2019-09-10_2017두61119.md` (sha256 `6b9d7b71b8ba532d…`).
문장 대장: `docs/vat29/ledger/2017두61119.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2017Du61119

namespace I1

/-!
## 쟁점 2017두61119-1 — 검증용(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함된다
[s19] 원문: "원고의 재화 또는 용역의 공급에 대한 대가로 보아야 한다"

**미증명** (other): 중도해지 위약금·할인반환금이 위약금인지 공급대가(깎아 준 요금의 추가 납부)인지가 다툼이다. 일반 법리(s9)는 "실질이 대가관계면 포함"까지만 말하고, 할인반환금이 그 실질이라는 것은 이 판결의 적용 판단이다. 규칙의 discountClawback 갈래가 바로 이 판결의 결론이므로 같은 판결 증명에 쓰면 순환이다. 뒤 판결(2022두49984)에는 선례로 쓴다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C2017Du61119

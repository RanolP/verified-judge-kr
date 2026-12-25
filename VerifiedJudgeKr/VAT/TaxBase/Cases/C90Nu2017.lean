import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1990-05-25 선고 90누2017 (부가가치세처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-05-25_90누2017.md` (sha256 `2791152a5bb9be18…`).
문장 대장: `docs/vat29/ledger/90누2017.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C90Nu2017

namespace I2

/-!
## 쟁점 90누2017-2 — hold-out(사후 검증)

법원의 결론: 그 산정 방법은 적법하다
[s20] 원문: "원심의 판단은 정당하고"

**미증명** (no_facts): 빠진 사실: 과세관청이 재화의 시가를 어떤 금액·방법으로 산정했는지. 판결문은 "과세표준은 재화의 시가"라는 법 해석과 1년분이 아니라는 결론만 말해, basis를 적으면 법원의 결론을 사실로 받게 된다.
-/

end I2

end VJK.VAT.TaxBase.Cases.C90Nu2017

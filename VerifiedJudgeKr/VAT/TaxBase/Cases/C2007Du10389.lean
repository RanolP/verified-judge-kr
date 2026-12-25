import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2009-07-09 선고 2007두10389 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-07-09_2007두10389.md` (sha256 `a521de2e7acbc3c8…`).
문장 대장: `docs/vat29/ledger/2007두10389.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2007Du10389

namespace I7

/-!
## 쟁점 2007두10389-7 — 보정용

법원의 결론: 그 산정 방법은 위법하다
[s31] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 빠진 사실: 협찬품 광고게재 용역을 공급한 날짜. 2012-02-02부터는 공급한 것의 시가가 없으면 받은 것의 가격도 시가여서(영 제50조 제1항 제2호) 날짜나 거래가격의 존재를 알아야 하는데 판결문에 이 쟁점의 과세기간이 없다.
-/

end I7

end VJK.VAT.TaxBase.Cases.C2007Du10389

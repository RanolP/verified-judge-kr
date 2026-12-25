import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2007-09-06 선고 2006두18522 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-09-06_2006두18522.md` (sha256 `31fa16f21daf0aaa…`).
문장 대장: `docs/vat29/ledger/2006두18522.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2006Du18522

namespace I4

/-!
## 쟁점 2006두18522-4 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s21] 원문: "아무런 심리·판단을 하지 아니한 채 이 부분 부과처분이 적법하다고 판단한 데에는"

**미증명** (court_undetermined): 누락 매출(매체사용료)을 더하면서 양립할 수 없는 광고용역 매출을 빼야 하는지(이중 산입)를 원심이 판단하지 않아 파기환송했다. 법원이 그 결론을 내지 않았고, 규칙에도 이중 산입의 감액은 없다.
-/

end I4

end VJK.VAT.TaxBase.Cases.C2006Du18522

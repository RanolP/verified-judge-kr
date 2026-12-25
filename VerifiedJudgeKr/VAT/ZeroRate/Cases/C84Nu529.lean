import VerifiedJudgeKr.VAT.ZeroRate.Rules

/-!
# 대법원 1985-03-26 선고 84누529 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-03-26_84누529.md` (sha256 `10586a9efa9d57dd…`).
문장 대장: `docs/vat21/ledger/84누529.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.ZeroRate.Cases.C84Nu529

namespace I1

/-!
## 쟁점 84누529-1 — hold-out(사후 검증)

법원의 결론: 영세율을 적용한다(과세관행으로 보호하는 경우 포함)
[s10] 원문: "직접거래를 영세율 적용대상이라고 본 조치는 정당하고"

**미증명** (no_facts): 거래 상대방이 외국법인인지와 국내사업장 유무를 적은 사실 구절이 없다. s10은 "판시 직접거래"라고만 한다.
-/

end I1

end VJK.VAT.ZeroRate.Cases.C84Nu529

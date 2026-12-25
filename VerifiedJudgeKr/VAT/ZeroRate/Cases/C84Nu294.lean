import VerifiedJudgeKr.VAT.ZeroRate.Rules

/-!
# 대법원 1987-04-28 선고 84누294 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-04-28_84누294.md` (sha256 `9cdbad35fca92ba0…`).
문장 대장: `docs/vat21/ledger/84누294.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.ZeroRate.Cases.C84Nu294

namespace I3

/-!
## 쟁점 84누294-3 — hold-out(사후 검증)

법원의 결론: 영세율을 적용한다(과세관행으로 보호하는 경우 포함)
[s31] 원문: "영세율이 적용되어야 한다고 판단한 조치는 정당하고"

**미증명** (no_facts): 원심의 인정사실이 옮겨져 있지 않아 내국신용장 개설을 전제로 공급했고 뒤에 개설됐다는 구절과 공급 연도가 없다. s30은 "같은 취지에서" 영세율이라고만 한다.
-/

end I3

end VJK.VAT.ZeroRate.Cases.C84Nu294

import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2001-07-27 선고 99두8169 (부가가치세수정신고거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-07-27_99두8169.md` (sha256 `6c5b67f560aa1580…`).
문장 대장: `docs/vat29/ledger/99두8169.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C99Du8169

namespace I1

/-!
## 쟁점 99두8169-1 — 보정용

법원의 결론: 그 산정 방법은 위법하다
[s9] 원문: "시가를 산정한 조치는 정당하고"

**미증명** (rule_gap): 금전 외 대가를 받은 용역의 시가를 얼마로 잡는지(제작비를 뺀 방송순서전파료)의 문제다. 과세관청도 "공급한 용역의 시가"를 쓴 것이어서 산정 방법 목록으로는 두 값을 가를 수 없다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C99Du8169

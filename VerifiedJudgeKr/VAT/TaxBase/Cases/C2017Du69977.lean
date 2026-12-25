import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2021-07-08 선고 2017두69977 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2021-07-08_2017두69977.md` (sha256 `b2b2ce62f944f273…`).
문장 대장: `docs/vat29/ledger/2017두69977.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2017Du69977

namespace I1

/-!
## 쟁점 2017두69977-1 — 검증용(사후 검증)

법원의 결론: 그 산정 방법은 위법하다
[s23] 원문: "임대용역의 시가라고 단정할 수 없다"

**미증명** (rule_gap): 전대료 상당액을 저가임대의 시가로 본 방법이 문제인데, 산정 방법 목록에 전대료 방식이 없고 "비용·책임 부담이 다른 거래의 가격은 유사한 상황의 가격이 아니다"를 가르는 규칙이 없다. 그 유사성 판단 자체가 결론이어서 평가 전제로도 받지 않는다.
-/

end I1

end VJK.VAT.TaxBase.Cases.C2017Du69977

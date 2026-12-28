import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1992-10-09 선고 92다25656 (소유권이전등기)

원문: precedent-kr `민사/대법원/대법원_1992-10-09_92다25656.md` (sha256 `6d0e403667600fab…`).
문장 대장: `docs/coown265/ledger/92다25656.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C92Da25656

namespace I1

/-!
## 쟁점 92다25656-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s18] 원문: "일부의 매매대금을 제공하였다는 것에 불과하므로 피고의 이 부분 주장은 이유 없다"

**미증명** (rule_gap): 매수청구를 배척한 판결인데 허용된 부정 목표에 ¬ BuyOut w나 그에 해당하는 술어가 없다. 또 일부만 제공했다는 것은 "피고의 주장 자체에 의하여도"라고 한 것이어서(s18) 법원이 인정한 사실이 아니므로 priceTendered = some false로 옮기지 않았다.
-/

end I1

namespace I2

/-!
## 쟁점 92다25656-2 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s13] 원문: "원고에 대하여는 곧바로 구상권을 행사할 실체상의 권원이 있다 할 수 없으므로"

**미증명** (rule_gap): 비용 상환을 이유로 한 항변을 배척한 판결인데 허용된 부정 목표에 ¬ CostShared w에 해당하는 술어가 없다. 배척 이유도 불하대금 채무의 인수(s13)와 상환채무·말소의무 사이에 동시이행 관계가 없다는 것(s14, s15)이어서 규칙에 없는 법리다.
-/

end I2

end VJK.Civil.CoOwnership.Cases.C92Da25656

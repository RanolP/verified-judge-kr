import VerifiedJudgeKr.VAT.ZeroRate.Rules

/-!
# 대법원 2006-09-22 선고 2004두12117 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-09-22_2004두12117.md` (sha256 `5543d5958a6c69c3…`).
문장 대장: `docs/vat21/ledger/2004두12117.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.ZeroRate.Cases.C2004Du12117

namespace I1

/-!
## 쟁점 2004두12117-1 — 보정용

법원의 결론: 영세율을 적용한다(과세관행으로 보호하는 경우 포함)
[s13] 원문: "위 영세율 적용 대상 거래에 해당한다 할 것이다"

**미증명** (no_facts): 대금을 외국환은행에서 원화로 받았다는 구절이 없다("광고대금을 외화로 지급"이라고만 한다). 광고주에게 국내사업장이 없다는 구절도 없다. 법원은 준위탁매매와 직접계약 부존재만 다뤘다.
-/

end I1

end VJK.VAT.ZeroRate.Cases.C2004Du12117

import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2017-12-07 선고 2014두2737 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2017-12-07_2014두2737.md` (sha256 `223d68e2626a609b…`).
문장 대장: `docs/devcharge5/ledger/2014두2737.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2014Du2737

namespace I1

/-!
## 쟁점 2014두2737-1 — 검증용(사후 검증)

법원의 결론: 개발부담금 부과 대상 사업의 요건을 갖추지 못했다
[s12] 원문: "임대주택 건설사업은 개발부담금 부과 대상에서 제외되고"

**미증명** (rule_gap): 순환: 임대주택 건설사업 부분이라는 구절이 "부과 대상에서 제외되고"라는 결론 문장에만 있다. 5년 이상 임대할 목적이고 임대주택법에 따른 것이라는 인정사실은 따로 없다. 실제로 다툰 것은 임대주택용지의 지가를 개발이익 산정에 넣는지인데 그 법리는 규칙에 없다.
-/

end I1

end VJK.Admin.DevCharge.Cases.C2014Du2737

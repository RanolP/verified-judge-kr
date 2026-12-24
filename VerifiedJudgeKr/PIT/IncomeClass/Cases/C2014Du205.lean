import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2016-12-29 선고 2014두205 (소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-12-29_2014두205.md` (sha256 `1cc728bf2122457e…`).
문장 대장: `docs/pit20/ledger/2014두205.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2014Du205

namespace I2

/-!
## 쟁점 2014두205-2 — 검증용(사후 검증)

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s25] 원문: "사업소득의 총수입금액에 해당한다고 본 결론은 앞서 본 법리에 따른 것으로서 정당하고"

**미증명** (no_facts): 마일리지의 실질 제공자가 거래상대방(도매상)이라는 판단은 원심 문장(s24)뿐이고, 대법원은 원심 이유가 일부 부적절하다면서 결론만 유지했다(s25). 대법원이 받아들인 제공자 판단이 없어 전제로 넣지 않았다.
-/

end I2

end VJK.PIT.IncomeClass.Cases.C2014Du205

import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2017-01-25 선고 2016두52606 (부가가치세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-01-25_2016두52606.md` (sha256 `026882fa78c929fa…`).
문장 대장: `docs/vat17/ledger/2016두52606.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2016Du52606

namespace I1

/-!
## 쟁점 2016두52606-1 — 검증용(사후 검증)

법원의 결론: 매입세액을 공제한다
[s10] 원문: "이 사건 매입세액은 과세사업인 물류대행업에 관련된 것으로 보는 것이 옳다"

**미증명** (rule_gap): 다툼은 물류용역비용이 과세사업 전용인지 공통매입세액인지다. 실지귀속을 정하는 요건과 불공제 사유가 없음을 보이는 목표가 규칙에 없다.
-/

end I1

end VJK.VAT.InputTax.Cases.C2016Du52606

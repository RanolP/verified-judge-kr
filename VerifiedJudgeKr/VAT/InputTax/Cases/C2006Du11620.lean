import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2008-12-11 선고 2006두11620 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-12-11_2006두11620.md` (sha256 `8a97153394a939d8…`).
문장 대장: `docs/vat17/ledger/2006두11620.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2006Du11620

namespace I1

/-!
## 쟁점 2006두11620-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s32] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): 무상 양도할 목적의 시설 설치비가 "사업을 위한 매입세액"인지(법 제17조 제1항)는 평가적 판단이고 이를 정하는 원자 요건이 조문·법리에 없다. 원심의 "사업을 위한 매입세액이라고 볼 수 없어"를 전제로 받으면 순환이다.
-/

end I1

end VJK.VAT.InputTax.Cases.C2006Du11620

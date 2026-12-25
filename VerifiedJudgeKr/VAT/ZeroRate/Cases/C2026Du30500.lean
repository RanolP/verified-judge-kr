import VerifiedJudgeKr.VAT.ZeroRate.Rules

/-!
# 대법원 2026-08-12 선고 2026두30500 (경정거부처분취소의소)

원문: precedent-kr `세무/대법원/대법원_2026-08-12_2026두30500.md` (sha256 `91e2a632b0f8a93b…`).
문장 대장: `docs/vat21/ledger/2026두30500.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.ZeroRate.Cases.C2026Du30500

namespace I1

/-!
## 쟁점 2026두30500-1 — 검증용(사후 검증)

법원의 결론: 영세율을 적용한다(과세관행으로 보호하는 경우 포함)
[s30] 원문: "원심의 이러한 판단에 상고이유 주장과 같이 부가가치세 납세의무자의 영세율 선택 가부"

**미증명** (rule_gap): 국외 제공을 말하는 문장은 있다(1심 b47, 2심 a42, 수긍 s30, 대법원 s37). 다툼은 영세율을 합의로 배제할 수 있는지와 수정세금계산서를 발급할 수 있는지(제한 사유 포함)인데 규칙에 둘 다 없다. 국외 제공만으로 영세율 목표를 증명하면 다툼이 된 판단을 지나지 않고 성립해 두지 않았다.
-/

end I1

end VJK.VAT.ZeroRate.Cases.C2026Du30500

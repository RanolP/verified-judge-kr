import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2007-02-22 선고 2006두6604 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-02-22_2006두6604.md` (sha256 `a0c3f7bde6f39bfa…`).
문장 대장: `docs/gift2/ledger/2006두6604.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2006Du6604

namespace I1

/-!
## 쟁점 2006두6604-1 — 보정용

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s10] 원문: "명의개서 절차를 경료하지 않았다 하여 증여세의 과세요건이 충족되지 않은 것으로 볼 수는 없다"

**미증명** (other): [순환] 다툰 점은 명의개서 없이도 과세되는지인데, 명의개서를 하지 않았다는 사실은 판결에 없고(가정형) 쓸 수 있는 전제가 "증여한 것으로 인정"뿐이라 그 하나가 곧 결론이다.
-/

end I1

namespace I2

/-!
## 쟁점 2006두6604-2 — 보정용

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s11] 원문: "이미 충족된 증여세의 과세요건이 소급하여 소멸된다고 볼 수 없다"

**미증명** (no_facts): 반환일과 증여세 과세표준 신고기한이 판결문에 없다. s11은 "신고기한이 지나서 … 반환받았다고 하더라도"라는 가정형이라 사실로 받지 않았다.
-/

end I2

end VJK.Gift.ScopeLedger.Cases.C2006Du6604

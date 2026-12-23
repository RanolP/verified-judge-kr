import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2026-09-02 선고 2026두30772 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-09-02_2026두30772.md` (sha256 `f86a23f35b8e78a8…`).
문장 대장: `docs/nts26/ledger/2026두30772.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2026Du30772

namespace I1

/-!
## 쟁점 2026두30772-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s22] 원문: "각각의 유형별로 부과제척기간 도과 여부를 살펴야 할 뿐만 아니라"

**미증명** (court_undetermined): 대법원은 가산세 부분의 부과제척기간 도과 여부를 정하지 않고, 가산세 유형(본세 확정을 전제로 하는 것과 그렇지 않은 것)을 구분해 유형별로 살피라고 하여 파기환송했다(s21, s22). 인정된 사실은 가산세 합계에 세금계산서위장수취가산세와 다른 유형의 가산세가 섞여 있다는 것뿐인데(s19), 한 세계의 levy는 하나의 가산세만 가리키므로 옮기지 않았다. 과세기간, 기산일, 처분일을 말하는 구절도 없다.
-/

end I1

end VJK.NTS.Limitation.Cases.C2026Du30772

import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 1997-04-25 선고 95다4056 (임금)

원문: precedent-kr `민사/대법원/대법원_1997-04-25_95다4056.md` (sha256 `a2be696bb02e12b0…`).
문장 대장: `docs/cba32/ledger/95다4056.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C95Da4056

namespace I1

/-!
## 쟁점 95다4056-1 — 검증용(사후 검증)

법원의 결론: 단체협약이 그 근로자에게 적용되지 않는다(조합원 범위에서 빠졌거나 일반적 구속력이 미치지 않는다)
[s34] 원문: "위 원고들은 노동조합법 제37조에 의하여 위 각 단체협약의 적용을 받게 되는 동종의 근로자라고 할 수 없다"

**미증명** (other): 순환: s34는 청원경찰이 조합원 자격이 없다는 것과 작업 내용·임금 결정 방식의 차이를 합쳐 협약의 적용이 예상되지 않는다고 판단했다. 조합원 자격이 없다는 말의 근거는 청원경찰운영규정에 의한 단체행동 제한이고(s18), 단체협약이 조합원 범위에서 제외했다는 인정은 없다. eligible = false로 받으면 다툰 결론을 그대로 받는 것이 된다. 작업 내용의 차이로 동종을 부정하는 규칙도 없다.
-/

end I1

end VJK.Labor.CollectiveAgreement.Cases.C95Da4056

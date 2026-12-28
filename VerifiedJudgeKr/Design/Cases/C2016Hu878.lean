import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 2016-08-29 선고 2016후878 (권리범위확인(디))

원문: precedent-kr `특허/대법원/대법원_2016-08-29_2016후878.md` (sha256 `cfdfdb2c2e329c93…`).
문장 대장: `docs/design33/ledger/2016후878.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2016Hu878

namespace I1

/-!
## 쟁점 2016후878-1 — 보정용

법원의 결론: 확인대상디자인이 등록디자인의 권리범위에 속하지 않는다
[s14] 원문: "확인대상디자인은 통상의 디자이너가 비교대상디자인에 의하여 쉽게 실시할 수 있는 디자인이라고 보는 것이 타당하다"

**미증명** (vocab_gap): 순환: 확인대상디자인을 비교대상디자인에서 쉽게 실시할 수 있다는 평가(targetFromPrior)를 받아야 선다. 원심과 대법원의 판단이 갈린 바로 그 점이다. 비교대상디자인의 공지일과 등록디자인의 출원일도 판결문에 없다.
-/

end I1

end VJK.Design.Cases.C2016Hu878

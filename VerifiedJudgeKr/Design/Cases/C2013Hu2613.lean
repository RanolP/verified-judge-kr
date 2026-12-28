import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 2016-03-10 선고 2013후2613 (등록무효(디))

원문: precedent-kr `특허/대법원/대법원_2016-03-10_2013후2613.md` (sha256 `c7140325c8f88a14…`).
문장 대장: `docs/design33/ledger/2013후2613.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2013Hu2613

namespace I1

/-!
## 쟁점 2013후2613-1 — hold-out(사후 검증)

법원의 결론: 등록요건을 갖추지 못했다(거절·무효 사유가 있다)
[s19] 원문: "비교대상디자인 2의 공지형태와 반구 형상의 주지형태를 결합하여 용이하게 창작할 수 있는 디자인에 해당한다"

**미증명** (vocab_gap): 순환: 통상의 디자이너가 비교대상디자인 2의 공지형태와 반구 형상의 주지형태를 결합해 쉽게 창작할 수 있다는 평가(easy)를 받아야만 선다. 그것이 다툰 쟁점이다. 또 바탕이 공지디자인과 널리 알려진 형상의 결합인데 basis는 하나만 고를 수 있어 옮기지 못했다. 출원일과 비교대상디자인 2의 공지 시기도 판결문에 없다.
-/

end I1

end VJK.Design.Cases.C2013Hu2613

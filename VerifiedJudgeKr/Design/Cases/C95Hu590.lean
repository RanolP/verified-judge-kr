import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 1995-12-22 선고 95후590 (권리범위확인)

원문: precedent-kr `특허/대법원/대법원_1995-12-22_95후590.md` (sha256 `ab70590513884fd5…`).
문장 대장: `docs/design33/ledger/95후590.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C95Hu590

namespace I1

/-!
## 쟁점 95후590-1 — 보정용

법원의 결론: 등록디자인의 권리범위가 부정되지 않는다
[s9] 원문: "그 권리범위를 인정할 수 없다는 소론 주장"

**미증명** (vocab_gap): 순환: 등록의장이 선등록·선출원의장과 유사하지 않다는 평가(¬ similar)를 받아야 선다. 피심판청구인들이 유사하다고 다툰 바로 그 점이다. 인용의장들이 언제 공지되었는지도 판결문에 없다.
-/

end I1

namespace I2

/-!
## 쟁점 95후590-2 — 보정용

법원의 결론: 확인대상디자인이 등록디자인의 권리범위에 속한다
[s8] 원문: "(가)호 의장은 이 사건 등록의장의 권리범위에 속한다고 할 것이다"

**미증명** (vocab_gap): 순환: (가)호 의장이 등록의장과 유사하다는 평가(targetSimilar)와, 공지의장에서 쉽게 실시할 수 있는 것이 아니라는 평가를 받아야 선다. 앞의 것은 이 쟁점의 결론 그 자체이고 권리범위 속부가 다투어졌다.
-/

end I2

end VJK.Design.Cases.C95Hu590

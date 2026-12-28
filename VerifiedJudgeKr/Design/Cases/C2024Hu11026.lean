import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 2025-01-23 선고 2024후11026 (권리범위확인(디))

원문: precedent-kr `특허/대법원/대법원_2025-01-23_2024후11026.md` (sha256 `0487faab93edc666…`).
문장 대장: `docs/design33/ledger/2024후11026.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2024Hu11026

namespace I1

/-!
## 쟁점 2024후11026-1 — 보정용

법원의 결론: 확인대상디자인이 등록디자인의 권리범위에 속하지 않는다
[s17] 원문: "확인대상디자인은 이 사건 등록디자인과 동일·유사하지 아니하여 이 사건 등록디자인의 권리범위에 속하지 아니한다"

**미증명** (vocab_gap): 순환: 당사자가 다툰 것은 두 디자인의 유사 여부뿐이다. 유사하지 않다는 법원의 결론(¬ w.targetSimilar, s17)을 받아야만 선다. 공지 부분의 중요도를 낮게 보고 나머지를 대비하는 법리(s7)를 담을 어휘가 없다.
-/

end I1

end VJK.Design.Cases.C2024Hu11026

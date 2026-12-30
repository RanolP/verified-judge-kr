import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 1992-10-09 선고 92후438 (권리범위확인)

원문: precedent-kr `특허/대법원/대법원_1992-10-09_92후438.md` (sha256 `57161973991da649…`).
문장 대장: `docs/design33/ledger/92후438.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C92Hu438

namespace I1

/-!
## 쟁점 92후438-1 — hold-out(사후 검증)

법원의 결론: 확인대상디자인이 등록디자인의 권리범위에 속하지 않는다
[s11] 원문: "원심의 위 사실인정과 판단은 수긍이 가고"

**미증명** (vocab_gap): 순환: 두 의장이 심미감에 차이가 있는 별개의 의장이라는 평가(¬ targetSimilar)를 받아야만 선다. 그 유사 여부가 바로 다툰 쟁점이다. 등록의장이 공지의장과 같다거나 자유실시라는 인정은 없다.
-/

end I1

end VJK.Design.Cases.C92Hu438

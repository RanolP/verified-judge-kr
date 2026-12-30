import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 2012-06-14 선고 2012후603 (거절 결정(디))

원문: precedent-kr `특허/대법원/대법원_2012-06-14_2012후603.md` (sha256 `5b485991be1149c9…`).
문장 대장: `docs/design33/ledger/2012후603.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2012Hu603

namespace I1

/-!
## 쟁점 2012후603-1 — 보정용

법원의 결론: 등록요건을 갖추지 못했다(거절·무효 사유가 있다)
[s26] 원문: "이 사건 출원디자인과 비교대상디자인은 유사하다고 할 것이어서"

**미증명** (vocab_gap): 순환: 출원디자인과 비교대상디자인이 유사하다는 평가(similar)를 받아야 선다. 상고심에서 다툰 것이 유사 여부뿐이다. 비교대상디자인이 언제 어떻게 공지되었는지와 출원일도 판결문에 없다.
-/

end I1

end VJK.Design.Cases.C2012Hu603

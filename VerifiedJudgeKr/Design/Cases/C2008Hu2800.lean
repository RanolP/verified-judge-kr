import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 2010-05-13 선고 2008후2800 (등록무효(디))

원문: precedent-kr `특허/대법원/대법원_2010-05-13_2008후2800.md` (sha256 `4f5818104c2f378f…`).
문장 대장: `docs/design33/ledger/2008후2800.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2008Hu2800

namespace I1

/-!
## 쟁점 2008후2800-1 — 보정용

법원의 결론: 등록요건을 갖추지 못했다(거절·무효 사유가 있다)
[s9] 원문: "용이하게 변경하여 창작할 수 있는 디자인에 해당한다는 이유로, 그 등록이 무효로 되어야 한다고 판단한 것은 정당한 것으로 수긍이 가고"

**미증명** (vocab_gap): 순환: 다툰 쟁점이 비교대상디자인에서 쉽게 창작할 수 있는지이고, 그 판단(w.easy)을 전제로 받아야만 결론이 선다. 또 출원일과 비교대상디자인의 공지일·공지 방식이 판결문에 없어 바탕의 시기 요건(BasisCounts)과 출원 전 공지(PriorArt)도 증명되지 않는다.
-/

end I1

end VJK.Design.Cases.C2008Hu2800

import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2015-08-13 선고 2015다18367 (공유물분할[상속재산 공유물분할청구 사건])

원문: precedent-kr `민사/대법원/대법원_2015-08-13_2015다18367.md` (sha256 `5e4908e71d7eab64…`).
문장 대장: `docs/coown265/ledger/2015다18367.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2015Da18367

namespace I1

/-!
## 쟁점 2015다18367-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s11] 원문: "석명의무를 다하지 아니하여 전속관할에 관한 법리를 오해하거나 필요한 심리를 다하지 아니하여 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 법원은 청구가 상속재산분할청구인지 공유물분할청구인지, 상속재산분할절차가 마쳐졌는지를 석명·심리하라며 파기환송했을 뿐 결론을 내지 않았다(s10, s11). 상속재산에 속하는 개별 재산에는 공유물분할의 소를 낼 수 없다는 법리(s8)는 규칙에 없다. 원고가 채권 보전을 위해 대위했다는 사실(s9)은 있으나 금전채권이라고 적지 않아 byMoneyCreditor로 옮기지 않는다.
-/

end I1

end VJK.Civil.CoOwnership.Cases.C2015Da18367

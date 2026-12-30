import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2003-12-12 선고 2003다44615_44622 (공유물분할·소유권이전등기절차등)

원문: precedent-kr `민사/대법원/대법원_2003-12-12_2003다44615_44622.md` (sha256 `cc58e1b3985c2fed…`).
문장 대장: `docs/coown265/ledger/2003다44615_44622.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2003Da44615_44622

namespace I1

/-!
## 쟁점 2003다44615_44622-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s12] 원문: "항소를 제기한 피고들만을 당사자로 취급하여 심리판단한 원심의 조치는 민사소송법 제67조에 정하여진 필수적 공동소송의 심판에 관한 법령위반의 위법이 있고"

**미증명** (rule_gap): 규칙의 w.allParties = some false는 분할의 소에 공유자가 당사자로 빠진 경우다. 이 판결의 사안은 공동피고 한 사람이 항소하지 않자 항소심이 그를 빼고 심판한 것이고, 소에서 공유자가 빠졌다고 인정하지 않았다. 필수적 공동소송에서 일부의 상소가 전원에게 효력을 미친다는 법리는 규칙에 없다. PartitionBarred로 증명하면 분할청구 자체가 막힌다는 다른 결론이 된다.
-/

end I1

end VJK.Civil.CoOwnership.Cases.C2003Da44615_44622

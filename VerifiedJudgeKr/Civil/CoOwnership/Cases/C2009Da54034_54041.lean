import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2009-11-12 선고 2009다54034_54041 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2009-11-12_2009다54034_54041.md` (sha256 `bb436a40b247d405…`).
문장 대장: `docs/coown265/ledger/2009다54034_54041.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2009Da54034_54041

namespace I1

/-!
## 쟁점 2009다54034_54041-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s12] 원문: "연대하여 위 관리비 등 전액에 관하여 피고에게 그 지급의무를 부담한다"

**미증명** (rule_gap): 순환: OuterLiable은 contractParty = some true와 같은 말인데, 원고 등이 관리계약의 당사자라는 것은 인정사실(s10)이 아니라 s11에서 사실로부터 추론한 법원의 판단이고 이 쟁점의 핵심 판단이다. 그것을 값 필드로 받으면 전제가 곧 결론이 된다. 또 법원의 결론은 상행위로 인한 채무의 연대책임(상법 제57조)에 따른 전액 지급의무인데 규칙에는 연대책임이 없다.
-/

end I1

end VJK.Civil.CoOwnership.Cases.C2009Da54034_54041

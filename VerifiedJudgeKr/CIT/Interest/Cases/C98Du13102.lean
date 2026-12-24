import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2000-01-18 선고 98두13102 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-01-18_98두13102.md` (sha256 `0be54673ac09576b…`).
문장 대장: `docs/cit28/ledger/98두13102.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C98Du13102

namespace I1

/-!
## 쟁점 98두13102-1 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s15] 원문: "타인 명의로 취득하였다 하여 이를 주식의 보유가 아니라고 할 수는 없고"

**미증명** (rule_gap): 명의가 달라도 "실질적으로 취득·보유"했다고 볼 기준이 규칙에 없다(beneficialOwner는 평가적 원시 술어다). 이를 판단 전제로 받아 CountedShare를 내면 쟁점의 결론을 그대로 받는 것이 된다. 주식의 장부가액도 판결문에 없다.
-/

end I1

end VJK.CIT.Interest.Cases.C98Du13102

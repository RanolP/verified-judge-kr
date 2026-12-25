import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 2009-07-09 선고 2007두10389 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-07-09_2007두10389.md` (sha256 `a521de2e7acbc3c8…`).
문장 대장: `docs/cit25/ledger/2007두10389.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C2007Du10389

namespace I3

/-!
## 쟁점 2007두10389-3 — 보정용

법원의 결론: 처분이 그르다(쟁점 부분)
[s16] 원문: "원심의 위와 같은 판단은 옳고"

**미증명** (rule_gap): 다툼은 사은품·답례품(판촉물)이 판매부대비용인가 접대비인가 하나다. 받는 사람이 불특정 다수인이라는 인정도, 친목 목적이 없다는 인정도 적혀 있지 않고, '판매부대비용에 해당'을 받으면 결론을 되풀이한다.
-/

end I3

namespace I4

/-!
## 쟁점 2007두10389-4 — 보정용

법원의 결론: 처분이 옳다(쟁점 부분)
[s16] 원문: "원심의 위와 같은 판단은 옳고"

**미증명** (no_facts): 접대비의 지출 목적(접대로 친목을 두텁게 함)을 말하는 인정 문장이 없다. s15는 대상이 거래처 등 특정인이고 주로 식비·숙박비라는 것까지만 말한다('친목'은 법리 s14에만 있다. 전문 확인).
-/

end I4

end VJK.CIT.Donation.Cases.C2007Du10389

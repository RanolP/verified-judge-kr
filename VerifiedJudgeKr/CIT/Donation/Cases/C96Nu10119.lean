import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 1997-07-25 선고 96누10119 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-07-25_96누10119.md` (sha256 `e40b0055030af820…`).
문장 대장: `docs/cit25/ledger/96누10119.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C96Nu10119

namespace I1

/-!
## 쟁점 96누10119-1 — hold-out(사후 검증)

법원의 결론: 처분이 옳다(쟁점 부분)
[s17] 원문: "지정기부금에 해당하므로 이 중 손금산입 한도를 초과한 금원을 손금불산입하여 한 이 사건 처분은 적법하다고 한 판단은 옳고"

**미증명** (rule_gap): 다툼은 보험계약자 지분에서 생긴 운용수익 출연이 배당·대가인가 업무와 관련 없는 무상 지출인가이고, 지정기부금 대상단체 해당 여부다. '업무와 관련 없이 무상으로'(s11)는 기부금 정의 자체여서 받으면 순환이고, 삼성생명재단이 시행령의 지정기부금 단체라는 인정 문장이 없다.
-/

end I1

end VJK.CIT.Donation.Cases.C96Nu10119

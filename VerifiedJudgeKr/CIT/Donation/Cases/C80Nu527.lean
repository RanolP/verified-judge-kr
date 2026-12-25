import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 1983-04-26 선고 80누527 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-04-26_80누527.md` (sha256 `5e21584572aa7b9d…`).
문장 대장: `docs/cit25/ledger/80누527.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C80Nu527

namespace I2

/-!
## 쟁점 80누527-2 — hold-out(사후 검증)

법원의 결론: 처분이 그르다(쟁점 부분)
[s24] 원문: "위 조치는 모두 수긍이 가고"

**미증명** (rule_gap): 다툼은 6개월 사업연도이면 자본금 한도 50억 원을 절반으로 하는가이다(법문 해석). 판결에 자본금·접대비 금액이 없어 한도를 비교할 수 없고(전문 확인), 해석 자체를 규칙으로 쓰면 사실과 무관하게 성립한다.
-/

end I2

namespace I3

/-!
## 쟁점 80누527-3 — hold-out(사후 검증)

법원의 결론: 처분이 그르다(쟁점 부분)
[s26] 원문: "위 조치 역시 수긍이 가고"

**미증명** (rule_gap): 다툼은 외국영업소의 접대비 성격 지출이 '해외시장 개척비'인가이다. 당시 시행령 제12조②11호는 해외에서 쓰는 접대비를 해외시장개척비에 넣지만 접대비 한도에서 뺀다는 문언은 법 제18조의2와 시행령에서 찾지 못했고, '해외시장 개척비에 해당'을 받으면 결론을 되풀이한다.
-/

end I3

end VJK.CIT.Donation.Cases.C80Nu527

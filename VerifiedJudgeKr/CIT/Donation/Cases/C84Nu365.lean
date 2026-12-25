import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 1984-12-11 선고 84누365 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-12-11_84누365.md` (sha256 `2979dac1eccb512f…`).
문장 대장: `docs/cit25/ledger/84누365.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C84Nu365

namespace I1

/-!
## 쟁점 84누365-1 — hold-out(사후 검증)

법원의 결론: 처분이 그르다(쟁점 부분)
[s24] 원문: "원심판결중 원고 패소부분을 파기하고"

**미증명** (rule_gap): 대법원은 두 가지를 판단했다. 2억 원이 '정상가격보다 현저하게 저렴'하다고 할 수 없다(s18, 과세시가표준액·건물이 있는 토지의 감정가액과 비교), 그리고 정상가격보다 낮게 양도했다 하더라도 '정당한 사유'가 있다(s20·s21). 앞의 것을 받으면 저가양도 요건의 부정을, 뒤의 것을 받으면 정당한 사유 요건의 부정을 그대로 받아 결론을 되풀이한다. 비교 가액에서 저가가 아님을 끌어내는 규칙(당시의 비율 기준)이나 인정 사정을 정당한 사유로 잇는 조문·법리 규칙이 없다.
-/

end I1

end VJK.CIT.Donation.Cases.C84Nu365

import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 2019-12-27 선고 2018두37472 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-12-27_2018두37472.md` (sha256 `c1ec4b4e839da3f7…`).
문장 대장: `docs/cit25/ledger/2018두37472.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C2018Du37472

namespace I2

/-!
## 쟁점 2018두37472-2 — 검증용(사후 검증)

법원의 결론: 처분이 옳다(쟁점 부분)
[s22] 원문: "원심의 이러한 판단에 상고이유 주장과 같이 해당 사업연도의 소득금액의 해석 등에 관한 법리를 오해한 잘못이 있다고 할 수 없다"

**미증명** (rule_gap): 다툼은 법정기부금 손금산입한도액 계산의 '해당 사업연도의 소득금액' 해석 하나다(법문 해석). 사실에 따라 갈리는 것이 없고 한도액 계산은 이 규칙에 담지 않았다.
-/

end I2

end VJK.CIT.Donation.Cases.C2018Du37472

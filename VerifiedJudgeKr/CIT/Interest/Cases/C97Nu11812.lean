import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1998-12-23 선고 97누11812 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-12-23_97누11812.md` (sha256 `7a558092a2c8e89a…`).
문장 대장: `docs/cit28/ledger/97누11812.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C97Nu11812

namespace I2

/-!
## 쟁점 97누11812-2 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s13] 원문: "콜머니 자금은 이러한 수신자금에 해당하지 아니할 뿐만 아니라"

**미증명** (no_facts): 콜머니를 누구에게서 어떻게 조달했는지에 관한 법원의 인정 구절이 없다. "금융기관 상호 간에 이루어지는 초단기 거래자금"은 원심이 소개한 원고 주장 안에 있다(s11). 다툼은 금융기관 간 차입이 불특정 다수인에 대한 채무(수신자금)인지인데, 빌려준 쪽을 금융기관과 불특정 다수인으로 나누는 어휘는 그 답을 뜻풀이에 숨긴다.
-/

end I2

end VJK.CIT.Interest.Cases.C97Nu11812

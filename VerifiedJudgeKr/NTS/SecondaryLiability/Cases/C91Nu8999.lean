import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1991-11-26 선고 91누8999 (제2차납세의무자지정처분등취소)

원문: precedent-kr `세무/대법원/대법원_1991-11-26_91누8999.md` (sha256 `7447888077471775…`).
문장 대장: `docs/nts39/ledger/91누8999.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C91Nu8999

namespace I1

/-!
## 쟁점 91누8999-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s9] 원문: "이와 견해를 같이 한 원심판결에 사업양수인의 제2차 납세의무에 관한 법리를 오해한 위법이 있다는 취지의 논지는 받아들일 것이 못된다"

**미증명** (no_facts): 판결문은 법리(s8: 양도·양수 당시 이미 부과된 국세에 대하여만 책임을 진다)와 원심이 그 견해를 따랐다는 말뿐이다. 이 사건 국세가 양도·양수 뒤에 양도인에게 부과되었다는 인정사실(부과일·양도일 또는 그 선후), 세액의 종류, 납부고지일을 말하는 구절이 없어 ¬ Timing41 w가 증명되지 않는다.
-/

end I1

end VJK.NTS.SecondaryLiability.Cases.C91Nu8999

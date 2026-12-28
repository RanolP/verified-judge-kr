import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 1991-06-25 선고 91도485 (부동산중개업법위반)

원문: precedent-kr `형사/대법원/대법원_1991-06-25_91도485.md` (sha256 `9e05e4f2b9d7461e…`).
문장 대장: `docs/broker33/ledger/91도485.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C91Do485

namespace I1

/-!
## 쟁점 91도485-1 — hold-out(사후 검증)

법원의 결론: 금지행위에 해당한다(죄가 성립한다)
[s15] 원문: "위 법 제2조 제1호에서 말하는 기타 권리 가운데에는 저당권 등 담보물권이 포함된다"

**미증명** (rule_gap): 중개의 대상인 "기타 권리의 득실변경"에 저당권 등 담보물권의 설정이 든다는 법리가 규칙에 없다(규칙은 목적물의 종류만 보고 권리의 종류를 보지 않는다). 피고인들이 한 행위의 인정사실도 판결문에 없다.
-/

end I1

end VJK.Civil.Brokerage.Cases.C91Do485

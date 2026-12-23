import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 1999-07-13 선고 99도2168 (조세범처벌법위반·무고·업무상횡령·사기·근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_1999-07-13_99도2168.md` (sha256 `a46f7eb0741cb728…`).
문장 대장: `docs/wage36/ledger/99도2168.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C99Do2168

namespace I1

/-!
## 쟁점 99도2168-1 — hold-out(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s10] 원문: "피고인의 근로자들에 대한 임금 및 퇴직금 부지급에 따른 근로기준법위반행위를 정당화 할 수 있는 사유가 될 수 없다고 할 것이어서, 이 부분 논지 역시 이유가 없다"

**미증명** (no_facts): 판결문은 반대채권으로 임금채권과 상계할 수 없어 반대채권의 존재가 위반행위를 정당화하지 못한다는 판단만 적었다. 피고인의 지위, 근로자성, 퇴직 사실과 퇴직일, 지급의무, 14일 이내 미지급을 인정한 구절이 없고, 적용 법조도 참조조문에는 구 근로기준법 제36조 제1항(임금지불)만 나온다. 상계 금지에 관한 판단은 World의 어휘(다툴 만한 근거 disputable은 고의에 관한 것)로 옮기지 않았다.
-/

end I1

end VJK.Labor.WageSettlement.Cases.C99Do2168

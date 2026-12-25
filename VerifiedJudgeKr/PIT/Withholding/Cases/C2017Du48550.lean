import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2018-02-08 선고 2017두48550 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-02-08_2017두48550.md` (sha256 `39d1e1a28a5a0692…`).
문장 대장: `docs/pit127/ledger/2017두48550.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2017Du48550

namespace I2

/-!
## 쟁점 2017두48550-2 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s29] 원문: "구 법인세법 제73조 제4항이 정한 원천징수의무의 범위에 관한 법리를 오해한 잘못이 없다"

**미증명** (rule_gap): 쟁점은 당좌예금계약에서 원천징수업무의 묵시적 위임을 추단할 수 있는지다. 법원의 기준('명시적 위임과 동일시할 수 있을 정도의 사정')에 대한 평가가 곧 다툼이어서 규칙을 만들지 않았다.
-/

end I2

end VJK.PIT.Withholding.Cases.C2017Du48550

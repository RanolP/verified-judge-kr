import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2025-11-06 선고 2021두36202 (법인(원천)세징수처분취소[조세조약상 제한세율의 성격이 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2025-11-06_2021두36202.md` (sha256 `ec3f70bc4cb7c34a…`).
문장 대장: `docs/pit127/ledger/2021두36202.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2021Du36202

namespace I1

/-!
## 쟁점 2021두36202-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s15] 원문: "제한세율의 적용방법 등에 관한 법리를 오해한 잘못이 없다"

**미증명** (rule_gap): 다툼은 감면 후 배당에 제한세율을 어떻게 적용하는지(감면 후 과세분에 5%를 곱할지, 총배당액의 5%를 상한으로 볼지)다. 판결은 일반 법리를 따로 적지 않고 원심을 수긍했다. '둘 중 적은 세액'을 규칙 정의로 두면 정의가 곧 답이라 만들지 않았다.
-/

end I1

end VJK.PIT.Withholding.Cases.C2021Du36202

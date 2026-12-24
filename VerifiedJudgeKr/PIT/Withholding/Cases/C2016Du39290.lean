import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2016-09-08 선고 2016두39290 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-09-08_2016두39290.md` (sha256 `29d8a1042271939e…`).
문장 대장: `docs/pit127/ledger/2016두39290.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2016Du39290

namespace I1

/-!
## 쟁점 2016두39290-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s15] 원문: "이 사건 처분이 적법하다고 판단한 것은 정당하고"

**미증명** (no_facts): 단서 조항을 물리치려면 수증소득이 실제로 과세된 바 없다는 사실이 있어야 하는데, 판결문은 "실제 과세된 바가 없다면"이라는 가정형 법리만 적고 이 사건에서 과세되지 않았다는 인정을 적지 않았다. 빠진 사실: 증여 당시 Delphi International의 수증소득이 과세되었는지. 규칙도 두지 않았다(원천징수 요건이 아니라 양도소득 계산 쟁점).
-/

end I1

end VJK.PIT.Withholding.Cases.C2016Du39290

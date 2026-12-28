import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2018-07-24 선고 2016두48416 (수용재결취소등)

원문: precedent-kr `일반행정/대법원/대법원_2018-07-24_2016두48416.md` (sha256 `8855e5af92c3ae86…`).
문장 대장: `docs/plan48/ledger/2016두48416.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2016Du48416

namespace I1

/-!
## 쟁점 2016두48416-1 — 보정용

법원의 결론: 시행자 지정의 소유·동의 요건을 갖췄다
[s32] 원문: "이 사건 사업시행자 지정에 대한 동의가 도시계획시설결정 이전에 이루어졌다는 이유만으로 그 동의가 무효가 됨으로써 이 사건 사업시행자 지정 결정에 하자가 인정된다고 볼 수 없다"

**미증명** (rule_gap): 규칙은 동의자 수만 세고 동의의 유효 요건(목적·시행자·대상 사업의 특정과 정보 제공, 시설결정 전에 받은 동의의 효력: s14·s24·s27)을 담지 않는다. 제공된 정보에 관한 사실(s29-s31)을 옮길 어휘도 없고, 동의자 수와 소유자 총수도 판결문에 없다.
-/

end I1

end VJK.Admin.UrbanPlan.Cases.C2016Du48416

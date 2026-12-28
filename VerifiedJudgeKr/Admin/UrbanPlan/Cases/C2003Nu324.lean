import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 서울고등법원 2003-11-21 선고 2003누324 (도시계획시설실시계획인가처분취소)

원문: precedent-kr `일반행정/하급심/서울고등법원_2003-11-21_2003누324.md` (sha256 `6a1f5bb1dcd51b66…`).
문장 대장: `docs/plan48/ledger/2003누324.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2003Nu324

namespace I1

/-!
## 쟁점 2003누324-1 — 검증용(사후 검증)

법원의 결론: 실시계획 인가가 위법하다
[s103] 원문: "위 도시계획선에 기초한 이 사건 처분은 과잉금지의 원칙 내지 비례의 원칙에 위반하여 피고의 재량권의 범위를 일탈 내지 남용한 것이라고 할 것이다"

**미증명** (rule_gap): 법원은 도로모퉁이 도시계획선이 필요 이상으로 그어져 비례의 원칙에 어긋난다는 형량의 흠으로 인가를 위법하다고 했다. 규칙의 PlanUnlawful은 시설 기준 부적합과 제3자 설치만 담고 비례 위반을 담지 않는다. 법원은 시설기준규칙 제13조 제1항을 이 교차부분에 그대로 적용할 수 없다고 했으므로 ¬ planFits로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "도시계획법 제61조" -/
  f1 : w.law = some .old
  /-- [s13] 원문: "건설부장관은 1977. 2. 4. 건설부고시 제25호로" -/
  f2 : w.decidedOn = some 19770204
  /-- [s20] 원문: "도로(인수로) 개설공사(이하 ‘이 사건 도로개설공사’라 한다)를 직접 시행하기로 하고" -/
  f3 : w.selfExecuting = some true
  /-- [s23] 원문: "도시계획사업(도로) 실시계획을 인가(이하 ‘이 사건 처분’이라 한다), 고시하였다" -/
  f4 : w.planApproved = some true
  /-- [s23] 원문: "실시계획을 인가(이하 ‘이 사건 처분’이라 한다), 고시하였다" -/
  f5 : w.planNoticed = some true
  /-- [s21] 원문: "2002. 3. 15. 성북구 고시 제2002-24호로" -/
  f6 : w.planNoticedOn = some 20020315

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old
    decidedOn := some 19770204
    selfExecuting := some true
    planApproved := some true
    planNoticed := some true
    planNoticedOn := some 20020315 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C2003Nu324

import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2018-11-29 선고 2016두38792 (임대주택건설사업계획승인처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2018-11-29_2016두38792.md` (sha256 `395be67d04d6fc24…`).
문장 대장: `docs/plan48/ledger/2016두38792.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2016Du38792

namespace I1

/-!
## 쟁점 2016두38792-1 — 검증용(사후 검증)

법원의 결론: 시행자 지정의 소유·동의 요건을 갖췄다
[s58] 원문: "도시·군계획시설사업 시행자로 지정하기 위하여 같은 조 제2항이 정한 별도의 소유 및 동의 요건을 갖출 필요가 없다"

**미증명** (rule_gap): 순환: 참가인 등이 무상귀속 공공시설을 설치하는 자(시행령 제96조 제4항 제3호)인지가 다툰 점이고, 이를 applicant로 받으면 바로 결론이 된다. 설치 시설이 도로라는 사실에서 공공시설, 무상귀속(제65조·제99조), 제3호로 이어지는 규칙과 필드가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s56] 원문: "사업의 공동사업시행자로 지정함과 동시에" -/
  f1 : w.designated = some true
  /-- [s56] 원문: "그 실시계획을 인가하여" -/
  f2 : w.planApproved = some true
  /-- [s56] 원문: "이를 고시하였음" -/
  f3 : w.planNoticed = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    designated := some true
    planApproved := some true
    planNoticed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C2016Du38792

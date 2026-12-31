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

법원의 결론: 시행자 지정의 소유·동의 요건을 갖췄다(또는 그 요건을 묻지 않는다)
[s58] 원문: "도시·군계획시설사업 시행자로 지정하기 위하여 같은 조 제2항이 정한 별도의 소유 및 동의 요건을 갖출 필요가 없다"

이 판결이 스스로 세운 법리로 증명함: free_reversion_road
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s58] 원문: "국토계획법 시행령 제96조 제4항 제3호에 해당하므로" -/
  f1 : w.law = some .land
  /-- [s56] 원문: "도시·군계획시설도로(중로 1-12호선, 중로 1-25호선, 소로 1-36호선)를 설치하는 사업" -/
  f2 : w.facility = some .road
  /-- [s56] 원문: "사업의 공동사업시행자로 지정함과 동시에" -/
  f3 : w.designated = some true
  /-- [s56] 원문: "그 실시계획을 인가하여" -/
  f4 : w.planApproved = some true
  /-- [s56] 원문: "이를 고시하였음" -/
  f5 : w.planNoticed = some true

theorem holding (w : World) (hf : Findings w) : RatioNotRequired w := by
  exact ⟨hf.f1, Or.inl hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land
    facility := some .road
    designated := some true
    planApproved := some true
    planNoticed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C2016Du38792

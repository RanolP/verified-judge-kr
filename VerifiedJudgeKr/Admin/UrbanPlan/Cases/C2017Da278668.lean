import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2019-07-25 선고 2017다278668 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2019-07-25_2017다278668.md` (sha256 `e30214478066525e…`).
문장 대장: `docs/plan48/ledger/2017다278668.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2017Da278668

namespace I1

/-!
## 쟁점 2017다278668-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s24] 원문: "포함된다고 볼 여지가 많다"

**미증명** (court_undetermined): 대법원이 "볼 여지가 많다"고만 하고 필요한 심리를 다하지 않았다며 원심을 파기해 돌려보냈다. 실시계획이 인가·고시된 상태라는 것만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "구 국토계획법상 도시계획시설사업으로 추진되었다" -/
  f1 : w.law = some .land
  /-- [s21] 원문: "실시계획이 인가·고시되었다" -/
  f2 : w.planApproved = some true
  /-- [s21] 원문: "실시계획이 인가·고시되었다" -/
  f3 : w.planNoticed = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : PlanInPlace w := by
  exact ⟨Or.inl hf.f2, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land
    planApproved := some true
    planNoticed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C2017Da278668

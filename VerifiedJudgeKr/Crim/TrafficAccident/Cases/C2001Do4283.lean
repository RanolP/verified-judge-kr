import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2001-12-14 선고 2001도4283 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2001-12-14_2001도4283.md` (sha256 `aefce2747f1335a1…`).
문장 대장: `docs/traffic3/ledger/2001도4283.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2001Do4283

namespace I1

/-!
## 쟁점 2001도4283-1 — 보정용

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s7] 원문: "이 사건 공소는 결국 공소제기의 절차가 법률의 규정에 위반하여 무효인 때에 해당한다고 판단하였는바, 기록을 살펴보면 원심의 위와 같은 사실인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: waiver_proxy
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "피고인에게 합의서를 작성·교부한 사실, 피고인이 위 합의서를 수사기관에 제출한 사실" -/
  f1 : ({ who := .proxy, stage := .beforeIndictment } : Waiver) ∈ w.waivers
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.raised = none
  /-- [s7] 원문: "피해자의 치료비 전액을 부담하는 조건으로 더 이상 민·형사상 문제삼지 아니하기로 합의하고 피고인으로부터 일부 합의금 명목으로 150만 원을 수령하면서 피고인에게 합의서를 작성·교부한 사실" -/
  f3 : w.victimUnconscious = false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s7] 원문: "피해자의 처벌불원의사가 수사기관에 적법하게 표시되었다 할 것이며" -/
  a1 : w.explicit ({ who := .proxy, stage := .beforeIndictment } : Waiver)
  /-- [s7] 원문: "피고인에게 자신을 대리하여 자신의 처벌불원의사를 수사기관에 표시할 수 있는 권한을 수여하였다 할 것이고" -/
  a2 : w.authorized ({ who := .proxy, stage := .beforeIndictment } : Waiver)

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Consented w := by
  exact ⟨_, hf.f1, by simp, ha.a1, Or.inr ⟨rfl, ha.a2, by simp [CanDecide, hf.f3]⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    waivers := [{ who := .proxy, stage := .beforeIndictment }]
    explicit := fun _ => True
    authorized := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2001Do4283

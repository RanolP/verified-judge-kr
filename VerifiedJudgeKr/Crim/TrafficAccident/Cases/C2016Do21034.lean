import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2017-05-31 선고 2016도21034 (업무상과실치상)

원문: precedent-kr `형사/대법원/대법원_2017-05-31_2016도21034.md` (sha256 `7125121a3bf07fb7…`).
문장 대장: `docs/traffic3/ledger/2016도21034.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2016Do21034

namespace I1

/-!
## 쟁점 2016도21034-1 — 검증용(사후 검증)

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s13] 원문: "특례법 제4조 제1항을 적용하여 공소를 기각한 제1심판결 및 이를 유지한 원심의 결론은 수긍할 수 있고"

**미증명** (no_facts): 피고인 2에 대한 공소사실의 죄가 치상죄라는 구절이 없다(제1심 소개 문장은 '형법 제268조의 죄'라고만 하고, 업무상과실치상이라는 말은 피고인 1에 관한 s16에만 있다). Covered의 죄명 요건(charge = injury)을 끌어낼 수 없어 Barred를 증명하지 못했다. 운전자, 차의 교통(판단 전제), 보험 가입은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "위 트럭의 운전자인 피고인 2" -/
  f1 : w.accusedDrove = true
  /-- [s11] 원문: "위 트럭이 특례법 제4조 제1항에서 정한 보험에 가입한 사실이 인정되므로" -/
  f2 : ({ kind := .other } : Policy) ∈ w.policies
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.raised = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "이 사건 사고가 특례법 제2조 제2호에서 정한 교통사고에 해당한다고 보아 특례법 제4조 제1항을 적용하여 공소를 기각한 제1심판결 및 이를 유지한 원심의 결론은 수긍할 수 있고" -/
  a1 : ByTraffic w
  /-- [s11] 원문: "특례법 제4조 제1항에서 정한 보험에 가입한 사실이 인정되므로" -/
  a2 : w.art4Policy ({ kind := .other } : Policy)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.accusedDrove = true ∧ ByTraffic w ∧ Insured w := by
  exact ⟨hf.f1, ha.a1, insured_intro w _ hf.f2 rfl ha.a2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    policies := [{ kind := .other }]
    art4Policy := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base, ByTraffic]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2016도21034-2 — 검증용(사후 검증)

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s16] 원문: "피고인 1은 특례법이 적용되는 운전자라 할 수 없고 형법 제268조에서 정한 업무상과실치상의 죄책을 진다"

이 판결이 스스로 세운 법리로 증명함: driver_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "피고인 1은 트럭을 운전하지 아니하였을 뿐 아니라" -/
  f1 : w.accusedDrove = false
  /-- [s16] 원문: "형법 제268조에서 정한 업무상과실치상의 죄책을 진다" -/
  f2 : w.charge = .injury
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.raised = none

theorem holding (w : World) (hf : Findings w) : Prosecutable w := by
  apply prosecutable_of_not_covered
  intro h
  have h1 := h.1
  simp [hf.f1] at h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    accusedDrove := false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.TrafficAccident.Cases.C2016Do21034

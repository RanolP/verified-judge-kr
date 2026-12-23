import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2014-08-28 선고 2014도3235 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2014-08-28_2014도3235.md` (sha256 `1f8db8ae54ca0555…`).
문장 대장: `docs/traffic3/ledger/2014도3235.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2014Do3235

namespace I1

/-!
## 쟁점 2014도3235-1 — 보정용

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s9] 원문: "도로교통법 제62조를 위반하여 유턴한 경우에 해당하지 않는다고 판단한 것은 위 법리에 따른 것으로 정당하고"

**미증명** (rule_gap): 이 쟁점에서 법원이 판단한 것은 단서 제2호 후단(고속도로등에서의 유턴) 불해당 하나다. 그런데 같은 사고에 대해 법원은 단서 제1호(신호위반) 해당을 인정했으므로(쟁점 2, s13), 문제 된 사유가 모두 해당하지 않는다는 RaisedGroundsFail이나 Barred는 이 판결의 결론이 아니고 성립하지도 않는다. 허용 목표 가운데 '문제 된 사유 중 하나가 해당하지 않는다'만 말하는 것이 없다. 제2호 후단 불해당(¬ GroundMet w (.clause .expressway))만 부분 증명했다. 처벌불원·보험에 관한 문장도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "업무상과실치상죄" -/
  f1 : w.charge = .injury
  /-- [s9] 원문: "이 사건 교통사고가 발생한 도로가 고속도로 또는 자동차전용도로라는 점에 관한 증거가 없으므로" -/
  f2 : w.onExpressway = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ GroundMet w (.clause .expressway) := by
  intro hm
  have h := hm.2.1.1
  simp [hf.f2] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014도3235-2 — 보정용

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s13] 원문: "피고인이 신호를 위반하지 아니하였다고 판단하여 공소기각사유에 해당한다고 본 원심판결에는 도로교통법의 신호위반에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "업무상과실치상죄" -/
  f1 : w.charge = .injury

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "피고인이 그 교차로 내에서 유턴하기 위하여 진행한 것은 특별한 사정이 없는 한 신호기가 표시하는 신호에 위반하여 운전한 경우에 해당하고" -/
  a1 : w.signalViolated
  /-- [s12] 원문: "같은 진행방향에서 진행신호에 따라 진행하는 후방차량에 대하여도 신호위반의 책임을 진다" -/
  a2 : w.directCause .signal

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excluded3 w := by
  exact excluded3_of_clause w .signal ⟨hf.f1, Or.inl ha.a1, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    signalViolated := True
    directCause := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.TrafficAccident.Cases.C2014Do3235

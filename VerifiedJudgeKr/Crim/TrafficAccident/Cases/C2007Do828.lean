import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2007-04-12 선고 2007도828 (특정범죄가중처벌등에관한법률위반(도주차량)(인정된죄명:교통사고처리특례법위반))

원문: precedent-kr `형사/대법원/대법원_2007-04-12_2007도828.md` (sha256 `c7c5ece56b503822…`).
원심: 대구지방법원 2007-01-10 선고 2006노757, precedent-kr `형사/하급심/대구지방법원_2007-01-10_2006노757.md` (sha256 `c0c0ebc60c2fa403…`).
문장 대장: `docs/traffic3/ledger/2007도828.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2007Do828

namespace I2

/-!
## 쟁점 2007도828-2 — 보정용

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s15] 원문: "이 사건 공소사실 중 교통사고처리특례법 위반의 점을 유죄로 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "상해를 입게 하였다는 사실을 인정하여 이 사건 공소사실 중 교통사고처리특례법 위반의 점을 유죄로 판단한 것" -/
  f1 : w.charge = .injury
  /-- [s15] 원문: "피고인이 승객추락 등으로 인한 사고발생 방지의무를 위반하여 뒷문이 열린 상태에서 시내버스를 출발시킨" -/
  f2 : w.accusedDrove = true
  /-- [s15] 원문: "뒷문이 열린 상태에서 시내버스를 출발시킨 업무상 과실로 시내버스에서 내리던 피해자로 하여금 몸의 균형을 잃고 땅바닥에 넘어지게 하여" -/
  f3 : w.whileDriving = true
  /-- [s15] 원문: "시내버스에서 내리던 피해자" -/
  f4 : w.victimRole = .passenger
  /-- [s15] 원문: "승객추락 등으로 인한 사고발생 방지의무를 위반하여" -/
  f5 : w.raised = some [.clause .passenger]
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.lawBefore = none
  /-- [원심 대구지방법원 2007-01-10 선고 2006노757 · a63] 원문: "피고인은 2005. 3. 30. 08:50경 업무로 시내버스를 운전하던 중"
  상급심이 수긍함: [s15] "사실을 인정하여 이 사건 공소사실 중 교통사고처리특례법 위반의 점을 유죄로 판단한 것은 정당하고" -/
  f7 : w.accidentDate = some 20050330

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "승객추락 등으로 인한 사고발생 방지의무를 위반하여" -/
  a1 : w.fallDutyViolated
  /-- [s15] 원문: "뒷문이 열린 상태에서 시내버스를 출발시킨 업무상 과실로 시내버스에서 내리던 피해자로 하여금 몸의 균형을 잃고 땅바닥에 넘어지게 하여 상해를 입게 하였다" -/
  a2 : w.directCause .passenger

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excluded3 w := by
  refine excluded3_of_clause w .passenger ⟨hf.f1, ⟨⟨?_, ?_⟩, hf.f4, ha.a1⟩, ha.a2⟩
  · simp [lawHas, hf.f6]
  · simp [AccidentOnOrAfter, hf.f7]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    accidentDate := some 20050330
    raised := some [.clause .passenger]
    victimRole := .passenger
    fallDutyViolated := True
    directCause := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.TrafficAccident.Cases.C2007Do828

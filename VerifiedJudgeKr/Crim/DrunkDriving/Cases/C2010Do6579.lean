import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2010-09-09 선고 2010도6579 (도로교통법위반(음주측정거부))

원문: precedent-kr `형사/대법원/대법원_2010-09-09_2010도6579.md` (sha256 `52cff5271274157e…`).
문장 대장: `docs/dui44/ledger/2010도6579.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2010Do6579

namespace I1

/-!
## 쟁점 2010도6579-1 — 보정용

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s10] 원문: "원심이 위 아파트단지 내 통행로가 도로교통법상의 도로에 해당하지 아니한다고 판단하여 피고인에 대하여 무죄를 선고한 것은 결국 도로교통법상의 도로에 관한 법리를 오해하여 판결에 영향을 미친 잘못을 저질렀다고 할 것이므로"

**미증명** (no_facts): 대법원은 아파트단지 내 통행로가 도로인지만 판단하고 무죄 판결을 파기환송했다. 음주측정 요구와 불응, 술에 취한 상태에 있다고 인정할 만한 상당한 이유, 측정 사유에 관한 인정사실·판단 구절이 판결문에 없다. 운전자 요건(Driver w)까지만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고인이 2009. 9. 29. (차량번호 생략) 갤로퍼 차량을" -/
  f1 : w.actDate = some 20090929
  /-- [s8] 원문: "(차량번호 생략) 갤로퍼 차량" -/
  f2 : w.vehicle = some .automobile
  /-- [s9] 원문: "피고인이 술을 마시고 돌아와 운전한 이 사건 아파트단지 내 통행로" -/
  f3 : w.operation = some .drove
  /-- [s9] 원문: "피고인이 술을 마시고 돌아와 운전한 이 사건 아파트단지 내 통행로" -/
  f4 : w.place = some .premises
  /-- [m1] 원문: "제150조 제2호" -/
  f5 : w.penalty = some .art150

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 아파트단지 내 통행로는 현실적으로 불특정의 사람이나 차량의 통행을 위하여 공개된 장소로서 교통질서유지 등을 목적으로 하는 일반 교통경찰권이 미치는 공공성이 있는 곳이라 할 것이므로" -/
  a1 : OpenPlace w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Driver w := by
  exact ⟨Or.inl hf.f2, Or.inl hf.f3, Or.inr (Or.inr (Or.inr ⟨hf.f4, ha.a1⟩))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20090929
    vehicle := some .automobile
    operation := some .drove
    place := some .premises
    penalty := some .art150
    openToPublic := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, Suspicion, SensorOnly, OpenPlace, ClosedPremises, UnableToBlow, LungShort]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2010Do6579

import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2012-03-15 선고 2010도3436 (성매매알선등행위의처벌에관한법률위반(성매매알선등)·교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2012-03-15_2010도3436.md` (sha256 `1d6b1f387ca229a5…`).
문장 대장: `docs/traffic3/ledger/2010도3436.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2010Do3436

namespace I1

/-!
## 쟁점 2010도3436-1 — 보정용

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s13] 원문: "원심의 위와 같은 판단 및 조치는 위에서 본 법리에 따른 것으로서 정당하고"

이 판결이 스스로 세운 법리로 증명함: expressway_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고인이 일반도로인 이 사건 사고지점 도로에서 후진하다가 교통사고를 낸 것" -/
  f1 : w.accusedDrove = true
  /-- [s12] 원문: "피고인이 일반도로인 이 사건 사고지점 도로에서 후진하다가 교통사고를 낸 것" -/
  f2 : w.whileDriving = true
  /-- [s12] 원문: "피해자가 이 사건 공소제기 전에 피고인에 대한 처벌을 희망하는 의사를 철회하였다" -/
  f4 : ({ who := .victim, stage := .beforeIndictment } : Waiver) ∈ w.waivers
  /-- [s12] 원문: "교특법 제3조 제2항 단서 제2호 후단의 "도로교통법 제62조의 규정에 위반하여 후진한 경우"에 해당하지 아니하고, 같은 호 전단의 중앙선침범 사고에도 해당하지 아니한다" -/
  f5 : w.raised = some [.clause .expressway, .clause .centerline]
  /-- [s12] 원문: "이 사건 교통사고가 발생한 도로는 고속도로 또는 자동차전용도로가 아니므로" -/
  f6 : w.onExpressway = false
  /-- [s12] 원문: "이 사건 사고지점 도로에서 후진하다가" -/
  f7 : w.turnedOrReversed = true
  /-- [s12] 원문: "피해자가 이 사건 공소제기 전에 피고인에 대한 처벌을 희망하는 의사를 철회하였다" -/
  f8 : w.victimUnconscious = false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "피해자가 이 사건 공소제기 전에 피고인에 대한 처벌을 희망하는 의사를 철회하였다는 이유로, 이 부분 공소사실에 대하여 공소기각 판결을 선고한 제1심을 유지하였다" -/
  a1 : w.explicit ({ who := .victim, stage := .beforeIndictment } : Waiver)
  /-- [s12] 원문: "같은 호 전단의 중앙선침범 사고에도 해당하지 아니한다" -/
  a2 : ¬ ClauseMet w .centerline
  /-- [s12] 원문: "이 부분 공소사실은 교특법 제3조 제2항 본문에 의하여 피해자의 명시한 의사에 반하여 공소를 제기할 수 없는 죄라고 판단한 다음" -/
  a3 : w.charge = .injury ∨ w.charge = .property

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Barred w := by
  refine Or.inl ⟨⟨⟨hf.f1, Or.inl hf.f2, ha.a3⟩, ⟨_, hf.f4, by simp, ha.a1, Or.inl ⟨rfl, by simp [CanDecide, hf.f8]⟩⟩⟩, ?_⟩
  simp only [RaisedFail3, hf.f5]
  intro g hg _ hm
  simp at hg
  rcases hg with rfl | rfl
  · have h := hm.2.1
    simp [ClauseAct, hf.f6] at h
  · exact ha.a2 hm

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    waivers := [{ who := .victim, stage := .beforeIndictment }]
    raised := some [.clause .expressway, .clause .centerline]
    turnedOrReversed := true
    explicit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base, ClauseMet, ClauseAct]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2010Do3436

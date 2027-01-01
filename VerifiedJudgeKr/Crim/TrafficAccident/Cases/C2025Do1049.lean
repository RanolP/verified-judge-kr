import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2025-06-12 선고 2025도1049 (교통사고처리특례법위반(치상)[피고인이 톨게이트 하이패스 구간을 과속으로 진행하다가 오토바이를 들이받은 사건])

원문: precedent-kr `형사/대법원/대법원_2025-06-12_2025도1049.md` (sha256 `5d7c69cc91ed6e88…`).
문장 대장: `docs/traffic3/ledger/2025도1049.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2025Do1049

namespace I2

/-!
## 쟁점 2025도1049-2 — 검증용(사후 검증)

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s32] 원문: "이 사건 공소제기는 형사소송법 제327조 제2호가 정한 공소제기 절차가 법률의 규정에 위반하여 무효인 때에 해당한다"

이 판결이 스스로 세운 법리로 증명함: direct_cause_speed, dismiss_not_acquit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피해자에게 약 8주간의 치료가 필요한 삼복사 골절 등의 상해를 입게 하였다" -/
  f1 : w.charge = .injury
  /-- [s10] 원문: "제한속도를 시속 약 32km 초과하여 진행한 과실로" -/
  f2 : w.raised = some [.clause .speeding]
  /-- [s31] 원문: "이 사건 사고 당시 피고인이 운전하던 이 사건 택시" -/
  f3 : w.accusedDrove = true
  /-- [s20] 원문: "당시 피고인은 자동차전용도로에 진입하기 위하여 이 사건 택시를 시속 약 62km로 운전하여 위 요금정산소와 갓길 사이에 있는 하이패스 구간으로 진입하여 진행 중이었다" -/
  f4 : w.whileDriving = true
  /-- [s31] 원문: "이 사건 택시는 교통사고처리법 제4조 제1항 본문의 택시공제에 가입되어 있었음을 알 수 있다" -/
  f5 : ({ kind := .mutualAid } : Policy) ∈ w.policies
  /-- [s18] 원문: "피해자는 2022. 7. 22. 02:10경" -/
  f6 : w.accidentDate = some 20220722
  /-- [s20] 원문: "이 사건 택시를 시속 약 62km로 운전하여" -/
  f7 : w.speed = some 62

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "이 사건 사고는 제한속도 초과라는 운전상의 과실을 직접적인 원인으로 하여 발생한 것으로 보이지 않는다" -/
  a1 : ¬ w.directCause .speeding
  /-- [s31] 원문: "교통사고처리법 제4조 제1항 본문의 택시공제에 가입되어 있었음을 알 수 있다" -/
  a2 : w.art4Policy ({ kind := .mutualAid } : Policy)

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Barred w := by
  refine Or.inr ⟨⟨⟨hf.f3, Or.inl hf.f4, Or.inl hf.f1⟩, insured_intro w _ hf.f5 rfl ha.a2⟩, ?_⟩
  simp only [RaisedFail4, hf.f2]
  intro g hg hm
  simp at hg
  subst hg
  exact ha.a1 hm.2.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .speeding]
    policies := [{ kind := .mutualAid }]
    accidentDate := some 20220722
    speed := some 62
    art4Policy := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.TrafficAccident.Cases.C2025Do1049

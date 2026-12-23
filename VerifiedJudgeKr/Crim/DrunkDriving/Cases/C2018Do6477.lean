import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2019-07-25 선고 2018도6477 (도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2019-07-25_2018도6477.md` (sha256 `c47e39d2c421af79…`).
문장 대장: `docs/dui44/ledger/2018도6477.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2018Do6477

namespace I1

/-!
## 쟁점 2018도6477-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s24] 원문: "운전 당시 혈중알코올농도 수치는 0.05% 이상은 된다고 볼 수 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고인은 2017. 3. 7. 23:38경까지 술을 마셨고, 이후 약 50m가량 자동차를 운전하다가 같은 날 23:45경부터 23:50경 음주운전 단속에 적발되었으며" -/
  f1 : w.actDate = some 20170307
  /-- [s15] 원문: "약 50m가량 자동차를 운전하다가" -/
  f2 : w.vehicle = some .automobile
  /-- [s15] 원문: "약 50m가량 자동차를 운전하다가" -/
  f3 : w.operation = some .drove
  /-- [s24] 원문: "운전 당시 혈중알코올농도 수치는 0.05% 이상은 된다고 볼 수 있다" -/
  f4 : ∃ b, w.bac = some b ∧ 50 ≤ b
  /-- [m1] 원문: "구 도로교통법(2018. 3. 27. 법률 제15530호로 개정되기 전의 것)" -/
  f5 : w.lawBefore = some 15530

theorem holding (w : World) (hf : Findings w) : DrunkDriving w := by
  obtain ⟨b, hb, h50⟩ := hf.f4
  refine ⟨⟨Or.inl hf.f2, Or.inl hf.f3, Or.inl ?_⟩, overLimit_of_std05 w b ?_ hb h50⟩
  · simp [OffRoadIncluded, byVersion, hf.f1]
  · simp [Std05, byVersion, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20170307
    lawBefore := some 15530
    vehicle := some .automobile
    operation := some .drove
    bac := some 50 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ⟨50, ?_, ?_⟩, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2018Do6477

import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2002-03-15 선고 2001도7121 (도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2002-03-15_2001도7121.md` (sha256 `df2d17c7336dd204…`).
문장 대장: `docs/dui44/ledger/2001도7121.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2001Do7121

namespace I1

/-!
## 쟁점 2001도7121-1 — 보정용

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s9] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍되고"

이 판결이 스스로 세운 법리로 증명함: blood_request
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "2000. 7. 6. 00:44경 도로상에서 피고인의 음주운전을 감지하고" -/
  f1 : w.actDate = some 20000706
  /-- [s8] 원문: "도로상에서 피고인의 음주운전을 감지하고" -/
  f2 : w.operation = some .drove ∧ w.place = some .road
  /-- [s8] 원문: "현장에서 호흡측정기에 의한 음주측정을 한 결과 혈중알콜농도 0.175%의 측정수치가 나오자" -/
  f3 : w.bac = some (.objected 175)
  /-- [s8] 원문: "그로부터 약 1시간 상당이 지난 후에서야 비로소 단속경찰관에게 혈액채취에 의한 혈중알콜농도 측정을 요구하는 것" -/
  f4 : ∃ a, w.bloodAsk = some a ∧ 60 ≤ a

theorem holding (w : World) (hf : Findings w) : ¬ w.bacDoubt → OverLimit w := by
  intro hd
  refine Or.inl ⟨by simp [Std05, byVersion, hf.f1], _, hf.f3, ?_, by decide, hd⟩
  obtain ⟨a, ha, h⟩ := hf.f4
  exact ⟨a, ha, by omega⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20000706
    operation := some .drove
    place := some .road
    bac := some (.objected 175)
    bloodAsk := some 60 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2001Do7121

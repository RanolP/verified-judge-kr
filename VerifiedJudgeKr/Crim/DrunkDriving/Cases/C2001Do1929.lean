import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2001-07-13 선고 2001도1929 (교통사고처리특례법위반·도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_2001-07-13_2001도1929.md` (sha256 `de16c55cd58a2490…`).
문장 대장: `docs/dui44/ledger/2001도1929.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2001Do1929

namespace I1

/-!
## 쟁점 2001도1929-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s11] 원문: "피고인의 사고 당시 혈중알코올농도가 0.05%를 넘는다는 점에 대한 증명이 없다는 취지에서 도로교통법위반의 점에 대하여는 무죄를 선고하고, 교통사고처리특례법위반의 점에 대하여는 공소를 기각한 결론에 있어서 정당하므로"

이 판결이 스스로 세운 법리로 증명함: rising_open, slight_excess
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "제107조의2" -/
  f1 : w.penalty = some .art107_2
  /-- [s6] 원문: "피고인이 운전한 승용차가" -/
  f2 : w.vehicle = some .automobile ∧ w.operation = some .drove
  /-- [s6] 원문: "피고인이 1999. 2. 17. 01:30경 혈중알코올농도 0.06%의 주취상태로 승용차를 운전하다가" -/
  f3 : w.actDate = some 19990217
  /-- [s9] 원문: "0.054%{≒ 0.045% + (0.008% x 68/60)}가 되어 도로교통법상 처벌기준인 0.05%를 넘는 결과가 됨" -/
  f4 : w.bac = some (.later 54)
  /-- [s10] 원문: "음주시각(00:00경)과 사고발생 시각과의 시간적 간격(1시간 30분)" -/
  f5 : w.sinceDrink = some 90
  /-- [s6] 원문: "사고발생 후 68분이 경과한 같은 날 02:38경" -/
  f6 : w.sinceDrive = some 68

theorem holding (w : World) (hf : Findings w) : ¬ DrunkDriving w := by
  refine not_drunk_of_std05 w (by simp [Std03, byVersion, hf.f3]) ?_
  exact not_bacAtLeast_of_late w 54 50 hf.f4 ⟨⟨90, hf.f5, by decide⟩, ⟨68, hf.f6, by decide⟩, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    penalty := some .art107_2
    vehicle := some .automobile
    operation := some .drove
    actDate := some 19990217
    bac := some (.later 54)
    sinceDrink := some 90
    sinceDrive := some 68 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2001Do1929

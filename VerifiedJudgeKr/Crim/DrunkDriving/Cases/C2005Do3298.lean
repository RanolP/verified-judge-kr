import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2005-07-14 선고 2005도3298 (교통사고처리특례법위반·도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2005-07-14_2005도3298.md` (sha256 `9ee7388a7205ac3e…`).
문장 대장: `docs/dui44/ledger/2005도3298.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2005Do3298

namespace I1

/-!
## 쟁점 2005도3298-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s15] 원문: "피고인에 대한 도로교통법위반의 점에 대하여 무죄를 선고한 제1심판결을 그대로 유지한 것은 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고인은 2004. 4. 6. 19:55경 음주를 종료하고 이 사건 차량을 운전하여 25분 후인 같은 날 20:20경 이 사건 교통사고를 야기하였으며" -/
  f1 : w.actDate = some 20040406
  /-- [m4] 원문: "제107조의2" -/
  f2 : w.penalty = some .art107_2
  /-- [s13] 원문: "이 사건 차량을 운전하여 25분 후인 같은 날 20:20경 이 사건 교통사고를 야기하였으며" -/
  f3 : w.operation = some .drove
  /-- [s14] 원문: "0.0518%{= 0.047 + (0.008 × 36/60), 36은 음주수치가 최고농도에 이른 21:25경부터 음주측정시간인 22:01경까지의 시간임}가 되어 도로교통법상 처벌기준인 0.05%를 넘는 결과가 되나" -/
  f4 : ∃ r, w.bac = some (.later r) ∧ r ≤ 52
  /-- [s13] 원문: "19:55경 음주를 종료하고 이 사건 차량을 운전하여 25분 후인 같은 날 20:20경 이 사건 교통사고를 야기하였으며" -/
  f5 : w.sinceDrink = some 25
  /-- [s13] 원문: "그로부터 1시간 41분이 경과한 같은 날 22:01경 음주측정기에 의한 음주측정을 하여" -/
  f6 : w.sinceDrive = some 101

theorem holding (w : World) (hf : Findings w) : ¬ DrunkDriving w := by
  obtain ⟨r, hr, h⟩ := hf.f4
  refine not_drunk_of_std05 w (by simp [Std03, byVersion, hf.f1]) ?_
  exact not_bacAtLeast_of_late w r 50 hr ⟨⟨25, hf.f5, by decide⟩, ⟨101, hf.f6, by decide⟩, by omega, by omega⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20040406
    penalty := some .art107_2
    operation := some .drove
    bac := some (.later 52)
    sinceDrink := some 25
    sinceDrive := some 101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2005Do3298

import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2025-07-18 선고 2024도11906 (교통사고처리특례법위반(치상)·도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2025-07-18_2024도11906.md` (sha256 `87f77cd1d1bd9949…`).
문장 대장: `docs/dui44/ledger/2024도11906.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2024Do11906

namespace I1

/-!
## 쟁점 2024도11906-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s39] 원문: "이러한 원심판결에는 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나 사실을 잘못 인정하거나 혈중알코올농도의 증명 등에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "피고인은 1차 음주 이후 2023. 6. 18. 22:30경 공소사실 기재 장소에서 승용차를 운전하다가" -/
  f1 : w.actDate = some 20230618
  /-- [s19] 원문: "승용차를 운전하다가" -/
  f2 : w.vehicle = some .automobile
  /-- [s19] 원문: "승용차를 운전하다가" -/
  f3 : w.operation = some .drove

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "승용차를 운전할 당시 혈중알코올농도 0.03% 이상의 술에 취한 상태였다는 사실이 합리적 의심을 배제할 정도로 증명된다고 보기 어렵다" -/
  a1 : ¬ OverLimit w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ DrunkDriving w := by
  exact not_drunk_of_not_over w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20230618
    vehicle := some .automobile
    operation := some .drove }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, OverLimit]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2024Do11906

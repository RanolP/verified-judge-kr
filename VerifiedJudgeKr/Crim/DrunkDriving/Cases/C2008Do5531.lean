import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2008-08-21 선고 2008도5531 (교통사고처리특례법위반·도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2008-08-21_2008도5531.md` (sha256 `4afe4e829138d839…`).
문장 대장: `docs/dui44/ledger/2008도5531.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2008Do5531

namespace I1

/-!
## 쟁점 2008도5531-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s12] 원문: "원심판결에는 채증법칙을 위반하거나 음주측정방법 내지 위드마크공식의 적용에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고인은 2007. 10. 13. 22:15경 술을 마신 상태에서 소나타 승용차를 운전하다가" -/
  f1 : w.actDate = some 20071013
  /-- [s10] 원문: "소나타 승용차를 운전하다가" -/
  f2 : w.vehicle = some .automobile
  /-- [s10] 원문: "소나타 승용차를 운전하다가" -/
  f3 : w.operation = some .drove
  /-- [m1] 원문: "제150조 제1호" -/
  f4 : w.penalty = some .art150

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "피고인이 이 사건 사고 당시 혈중알코올농도 0.05% 이상의 주취상태에 있었다고 단정할 수 없고" -/
  a1 : ¬ OverLimit w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ DrunkDriving w := by
  exact not_drunk_of_not_over w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20071013
    vehicle := some .automobile
    operation := some .drove
    penalty := some .art150 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, OverLimit]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2008Do5531

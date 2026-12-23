import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 1999-12-28 선고 98도138 (폭력행위등처벌에관한법률위반·도로교통법위반·업무방해·공용물건손상·무고)

원문: precedent-kr `형사/대법원/대법원_1999-12-28_98도138.md` (sha256 `322ee31e7aae0c01…`).
문장 대장: `docs/dui44/ledger/98도138.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C98Do138

namespace I1

/-!
## 쟁점 98도138-1 — hold-out(사후 검증)

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s20] 원문: "이 점에 관하여 피고인에게 무죄를 선고하였는바, 기록에 의하여 관계 증거를 살펴보면 원심의 이러한 판단은 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "제107조의2 제1호" -/
  f1 : w.penalty = some .art107_2

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "피고인이 이 사건 교통사고 당시 혈중알코올농도 0.18%의 주취상태로 운전하였다는 점에 부합하는 증거들은 믿기 어렵고, 달리 범죄의 증명이 없다" -/
  a1 : ¬ OverLimit w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ DrunkDriving w := by
  exact not_drunk_of_not_over w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    penalty := some .art107_2 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩
  · simp [model, World.base]
  · intro ⟨b, hb, _⟩
    simp [model, World.base] at hb

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C98Do138

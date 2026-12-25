import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2023-12-28 선고 2020도6417 (도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2023-12-28_2020도6417.md` (sha256 `10ba9a61d10930ed…`).
문장 대장: `docs/dui44/ledger/2020도6417.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2020Do6417

namespace I1

/-!
## 쟁점 2020도6417-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s28] 원문: "이 사건 공소사실을 무죄로 본 원심의 판단에 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나거나 도로교통법 위반(음주운전)죄의 성립에 관한 법리를 오해한 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고인은 2019. 7. 20. 16:25경 공소사실 기재 장소에서 공소사실 기재의 화물차량을 운전하다가" -/
  f1 : w.actDate = some 20190720

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "이는 도로교통법상 음주운전 처벌기준치인 0.03%에 미치지 아니하므로 이 사건 공소사실은 범죄의 증명이 없는 경우에 해당한다" -/
  a1 : ¬ OverLimit w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ DrunkDriving w := by
  exact not_drunk_of_not_over w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20190720 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, OverLimit]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2020Do6417

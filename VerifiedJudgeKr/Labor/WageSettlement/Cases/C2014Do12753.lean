import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2015-02-12 선고 2014도12753 (근로기준법위반·근로자퇴직급여보장법위반)

원문: precedent-kr `형사/대법원/대법원_2015-02-12_2014도12753.md` (sha256 `59b2d442bbbeb65b…`).
문장 대장: `docs/wage36/ledger/2014도12753.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2014Do12753

namespace I1

/-!
## 쟁점 2014도12753-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s13] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 책임조각(Excused)에는 불가피한 사정(impossible)과 함께 사용자가 지급을 위하여 모든 성의와 노력을 다했다는 판단(bestEfforts)이 있어야 한다. 판결문에는 원심이 든 사정으로 '공소외 1 회사의 경영 및 재정 상황의 정상화를 위해 노력하였던 점'(s12 ②), 회생법원에 지급 허가를 요청한 점(s12 ④)이 있을 뿐, 모든 성의와 노력을 다했다고 판단한 구절은 없다. 그 구절을 bestEfforts로 옮기면 구절보다 더 말하게 되어 넣지 않았다. 불가피한 사정이 있다는 원심 판단(대법원이 s13에서 정당하다고 함)만 판단 전제로 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제36조" -/
  f1 : w.charge = .lsa

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "근로자의 임금이나 퇴직금을 기일 안에 지급할 수 없었던 불가피한 사정이 있다" -/
  a1 : w.impossible

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .lsa
    impossible := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014도12753-2 — 검증용(사후 검증)

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s13] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 책임조각(Excused)에는 불가피한 사정(impossible)과 함께 사용자가 지급을 위하여 모든 성의와 노력을 다했다는 판단(bestEfforts)이 있어야 한다. 판결문에는 원심이 든 사정으로 '공소외 1 회사의 경영 및 재정 상황의 정상화를 위해 노력하였던 점'(s12 ②), 회생법원에 지급 허가를 요청한 점(s12 ④)이 있을 뿐, 모든 성의와 노력을 다했다고 판단한 구절은 없다. 그 구절을 bestEfforts로 옮기면 구절보다 더 말하게 되어 넣지 않았다. 불가피한 사정이 있다는 원심 판단(대법원이 s13에서 정당하다고 함)만 판단 전제로 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로자퇴직급여 보장법 제9조" -/
  f1 : w.charge = .rba

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "근로자의 임금이나 퇴직금을 기일 안에 지급할 수 없었던 불가피한 사정이 있다" -/
  a1 : w.impossible

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .rba
    impossible := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.WageSettlement.Cases.C2014Do12753

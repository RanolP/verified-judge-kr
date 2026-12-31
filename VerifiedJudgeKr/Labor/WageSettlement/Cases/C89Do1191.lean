import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 1989-09-26 선고 89도1191 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_1989-09-26_89도1191.md` (sha256 `c10f612b50a0a8a0…`).
문장 대장: `docs/wage36/ledger/89도1191.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C89Do1191

namespace I1

/-!
## 쟁점 89도1191-1 — hold-out(사후 검증)

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s10] 원문: "이와 같은 취지의 원심판단은 정당하다"

**미증명** (circular): 다툰 점(피고인이 사용자인가)에 대한 판단 ¬ Employer w를 그대로 전제로 받아야만 ¬ Offense w가 나온다. 대리점의 경영자가 따로 있고 피고인은 퇴근 뒤 경리를 도와주다 약 한 달 운영에 관여했다는 인정사실(s7, s8)은 있으나, 업무 보조와 사무관리의 범위를 넘지 않는다는 것은 경위·범위·기간을 종합한 판단이라(s11) 사실에서 끌어내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "제30조" -/
  f1 : w.charge = .lsa

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "근로기준법 제30조 소정의 금품을 지급하여야 할 사용자라고 할 수는 없을 것" -/
  a1 : ¬ Employer w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .lsa }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [Employer, OutwardOwner, BusinessManager, ActualManager, model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C89Do1191

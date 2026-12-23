import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2016-10-13 선고 2016도1060 (근로기준법위반·근로자퇴직급여보장법위반[포괄임금약정에 관한 사건])

원문: precedent-kr `형사/대법원/대법원_2016-10-13_2016도1060.md` (sha256 `ba1fabf33d4dee13…`).
문장 대장: `docs/wage36/ledger/2016도1060.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2016Do1060

namespace I1

/-!
## 쟁점 2016도1060-1 — 검증용(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s9] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 대법원 판결문은 포괄임금약정의 성립과 고의에 관한 원심 판단을 수긍했을 뿐이다. 공소외인이 근로자라는 판단, 피고인의 지위(사용자), 퇴직 사실과 퇴직일, 14일 이내에 지급하지 않았다는 인정은 판결문에 구절이 없다('공소사실 기재'라고만 한다). 그래서 Offense w를 끌어낼 수 없다. 임금 지급의무가 있다는 판단(포괄임금계약 불성립에 따른 미지급 인정)과 고의 인정만 원심 판단을 수긍한 구절(s9)에 기대어 판단 전제로 옮겼다. 고의 인정(¬ NoIntent w)은 그것만으로 결론을 이루면 순환이라 목표로 삼지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제36조" -/
  f1 : w.charge = .lsa

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "피고인과 공소외인 사이에 위 근로계약과 별도로 포괄임금계약이 체결되었다고 보기 어렵고, 따라서 피고인이 공소사실 기재 임금 및 퇴직금을 지급하지 않은 사실" -/
  a1 : w.owed
  /-- [s8] 원문: "임금체불의 고의가 인정된다" -/
  a2 : ¬ NoIntent w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    owed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base, NoIntent]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2016도1060-2 — 검증용(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s9] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 대법원 판결문은 포괄임금약정의 성립과 고의에 관한 원심 판단을 수긍했을 뿐이다. 공소외인이 근로자라는 판단, 피고인의 지위(사용자), 퇴직 사실과 퇴직일, 14일 이내에 지급하지 않았다는 인정은 판결문에 구절이 없다('공소사실 기재'라고만 한다). 그래서 Offense w를 끌어낼 수 없다. 퇴직금 지급의무가 있다는 판단(포괄임금계약 불성립에 따른 미지급 인정)과 고의 인정만 원심 판단을 수긍한 구절(s9)에 기대어 판단 전제로 옮겼다. 고의 인정(¬ NoIntent w)은 그것만으로 결론을 이루면 순환이라 목표로 삼지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로자퇴직급여 보장법 제9조" -/
  f1 : w.charge = .rba

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "피고인과 공소외인 사이에 위 근로계약과 별도로 포괄임금계약이 체결되었다고 보기 어렵고, 따라서 피고인이 공소사실 기재 임금 및 퇴직금을 지급하지 않은 사실" -/
  a1 : w.owed
  /-- [s8] 원문: "임금체불의 고의가 인정된다" -/
  a2 : ¬ NoIntent w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .rba
    owed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base, NoIntent]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.WageSettlement.Cases.C2016Do1060

import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2006-02-09 선고 2005도9230 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2006-02-09_2005도9230.md` (sha256 `e5fe8abad20b6bed…`).
문장 대장: `docs/wage36/ledger/2005도9230.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2005Do9230

namespace I1

/-!
## 쟁점 2005도9230-1 — 보정용

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s13] 원문: "임금 등 체불의 면책에 관한 피고인의 주장을 배척하고 원심 판시 범죄사실을 유죄로 인정한 것은 정당하다"

**미증명** (no_facts): 법원은 책임조각 주장을 배척하고 유죄를 유지했으나, 본문 요건(Offense) 가운데 근로자성, 피고인의 지위(판결문은 '그가 인수받아 운영하던 회사'라고만 하고 대표이사인지 적지 않았다), 지급의무, 14일 이내 미지급을 인정한 구절이 없다('원심 판시 범죄사실'이라고만 했다). 퇴직과 책임조각 불해당만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제36조" -/
  f1 : w.charge = .lsa
  /-- [s12] 원문: "퇴직 근로자들에 대한 임금이나 퇴직금 등의 청산" -/
  f2 : w.endKind = some .retire

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "퇴직 근로자들에 대한 임금이나 퇴직금 등의 청산을 위한 변제노력이 있었다거나 장래의 변제계획이 구체적으로 제시된 바 없고" -/
  a1 : ¬ w.bestEfforts
  /-- [s13] 원문: "불가피한 사정이 있다고 사회통념상 인정할 수 있는 경우에 해당한다고 볼 수 없다는 취지에서" -/
  a2 : ¬ w.impossible

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Terminated w ∧ ¬ Excused w := by
  refine ⟨?_, not_excused_of_avoidable w ha.a2⟩
  simp [Terminated, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    endKind := some .retire }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2005Do9230

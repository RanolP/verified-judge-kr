import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1991-12-27 선고 91누5440 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-12-27_91누5440.md` (sha256 `f64db75ae22a58a0…`).
문장 대장: `docs/cit52/ledger/91누5440.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C91Nu5440

namespace I1

/-!
## 쟁점 91누5440-1 — hold-out(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s8] 원문: "출자자 등에게 법인의 이익을 분여한 것으로서 조세의 부담을 부당히 감소시킨 경우에 해당한다고 판단한 것이나, 위 소외인의 부담부분을 원고와 균등한 것으로 보아 금 4억 3천 5백만원 이라고 한 판단은 수긍되므로"

**미증명** (no_facts): 경제적 합리성이 없다는 판단(¬ w.rational)을 따로 말하는 구절이 없다. '조세의 부담을 부당히 감소시킨 경우에 해당한다'는 결론 문장 자체라 전제로 쓰지 않았다. 특수관계와 유형 해당은 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s7] 원문: "원고 법인의 주주이자 이사인 소외 김종걸" -/
  f3 : Tie.officerOrEmployee ∈ w.tiesFromTaxpayer
  /-- [s7] 원문: "원고가 자신의 부담부분을 넘어 위 소외인의 부담부분인 금 4억 3천 5백만 원까지도 대손금에 포함시킨 행위계산" -/
  f4 : w.form = .other

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "출자자 등에게 법인의 이익을 분여한 것" -/
  a1 : w.benefitConferred

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Related w ∧ TypeMet w := by
  refine ⟨Or.inl ⟨.officerOrEmployee, hf.f3, by simp [TieQualifies]⟩, ?_⟩
  simp only [TypeMet, hf.f4]
  exact Or.inl ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .other
    tiesFromTaxpayer := [.officerOrEmployee]
    benefitConferred := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C91Nu5440

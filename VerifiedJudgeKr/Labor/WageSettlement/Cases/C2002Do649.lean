import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2002-11-26 선고 2002도649 (근로기준법위반·노동조합및노동관계조정법위반·근로자참여및협력증진에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2002-11-26_2002도649.md` (sha256 `09c32f1b999c6900…`).
문장 대장: `docs/wage36/ledger/2002도649.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2002Do649

namespace I1

/-!
## 쟁점 2002도649-1 — 보정용

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s16] 원문: "피고인은 소사장 법인 소속 근로자들에 대한 관계에서도 사용자의 지위에 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제36조" -/
  f1 : w.charge = .lsa
  /-- [s11] 원문: "피고인은 공소외 1 주식회사(이하 ‘공소외 1 회사’라 한다)의 대표이사로서" -/
  f2 : w.role = some .corpRep
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.repExcluded = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "그 소속 근로자는 사실상 공소외 1 회사의 관리·감독 아래 공소외 1 회사에 근로를 제공하고 임금도 공소외 1 회사로부터 지급받는 사용종속관계에 있다" -/
  a1 : w.staffInSubstance
  /-- [s20] 원문: "피고인이 임금 및 퇴직금 등의 지급을 위하여 최선의 노력을 다한 것으로는 인정되지 아니하므로" -/
  a2 : ¬ w.bestEfforts

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Employer w := by
  have _ := hf.f1
  have _ := ha.a2
  exact Or.inr (Or.inl (Or.inl ⟨hf.f2, by simp [hf.f3], Or.inr ha.a1⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .corpRep
    staffInSubstance := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2002Do649

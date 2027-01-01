import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 1997-11-11 선고 97도813 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_1997-11-11_97도813.md` (sha256 `9e5e33b73fdd6cd5…`).
문장 대장: `docs/wage36/ledger/97도813.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C97Do813

namespace I1

/-!
## 쟁점 97도813-1 — hold-out(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s65] 원문: "피고인 4은 이 사건 금품청산의무위반 등에 대하여 책임을 부담하여야 할 사용자에 해당한다 할 것이다"

이 판결이 스스로 세운 법리로 증명함: rep_is_manager
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s44] 원문: "구 근로기준법(1997. 3. 13. 법률 제5305호로 폐지, 이하 같다) 제30조의 금품청산의무위반의 점" -/
  f1 : w.charge = .lsa
  /-- [s61] 원문: "피고인 4은 위 회사의 대표이사로 선임됨으로써" -/
  f2 : w.role = some .corpRep
  /-- [s24] 원문: "위 회사 소속 모든 근로자들" -/
  f3 : w.ownStaff = true
  /-- [s37] 원문: "월급을 받으면서 맡은 바의 소속 임무만을 수행하는" -/
  f4 : w.repExcluded = some false

theorem holding (w : World) (hf : Findings w) : Employer w := by
  have _ := hf.f1
  exact Or.inr (Or.inl (Or.inl ⟨hf.f2, by simp [hf.f4], Or.inl hf.f3⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .corpRep
    ownStaff := true
    repExcluded := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 97도813-2 — hold-out(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s93] 원문: "제36조를 적용하여 유죄로 처단한 것은 정당하고"

**미증명** (no_facts): 근로자들이 퇴직했다는 사실과 퇴직일, 14일 이내에 지급하지 않았다는 사실을 인정한 구절이 없다(판결문은 ‘임금, 상여금 및 퇴직금 등을 지급하지 아니하였다’고만 한다). 지급의무(owed)를 따로 판단한 구절도 없다. 그래서 Terminated w, NonPayment w를 끌어낼 수 없어 Offense w가 증명되지 않는다. 사용자 해당, 근로자, 불가피한 사정 부정은 판단 전제로 옮겼고 책임조각 불해당(¬ Excused w)은 판단 전제 하나를 되풀이하는 것이어서(rules_notes.md) 부분 증명으로 두지 않았다(검토).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s92] 원문: "제30조" -/
  f1 : w.charge = .lsa

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s76] 원문: "구 근로기준법 제15조 소정의 사용자에 해당한" -/
  a1 : Employer w
  /-- [s90] 원문: "피고인 1이 판시와 같이 회사소속의 근로자들에게 임금, 상여금 및 퇴직금 등을 지급하지 아니하였다고 사실을 인정한 다음" -/
  a2 : w.worker
  /-- [s82] 원문: "위 피고인에게 더 이상의 적법행위를 기대할 수 없는 불가피한 사정이 있었다고 보이지 아니한다" -/
  a3 : ¬ w.impossible

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    manages := True
    worker := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base, Employer, OutwardOwner, BusinessManager, ActualManager]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.WageSettlement.Cases.C97Do813

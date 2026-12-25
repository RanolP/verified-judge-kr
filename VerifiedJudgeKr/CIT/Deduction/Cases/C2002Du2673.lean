import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2003-11-27 선고 2002두2673 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-11-27_2002두2673.md` (sha256 `994f8d94edbcaffe…`).
문장 대장: `docs/cit19/ledger/2002두2673.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2002Du2673

namespace I1

/-!
## 쟁점 2002두2673-1 — 보정용

법원의 결론: 손금에 산입하지 않는다
[s10] 원문: "기록상의 증거들과 대조하여 살펴보니, 원심의 인정과 판단은 모두 정당하고, 거기에 채증법칙을 위반하여 사실을 잘못 인정하였다거나 인건비의 손금산입에 관한 법리를 오해하였다는 등의 위법이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고 회사도 ○○○○ 소속 종업원들에게는 개별적으로 임금을 지급하지 아니하고" -/
  f1 : w.paid = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고 회사가 임금 약정 없이 무보수로 근로를 제공한 ○○○○ 소속 종업원들에 대하여 임금지급채무를 부담하고 있다고 볼 수도 없어" -/
  a1 : w.owes = some false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotDeductible w := by
  exact .noOutlay hf.f1 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paid := some false
    owes := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I3

/-!
## 쟁점 2002두2673-3 — 보정용

법원의 결론: 손금에 산입하지 않는다
[s21] 원문: "앞서 본 법리와 기록에 의하니, 원심의 인정과 판단은 정당하고 거기에 필요한 심리를 다하지 아니하였다거나 채증법칙을 위반하였다는 등으로 사실을 오인한 위법이 있다거나 필요경비의 손금산입에 관한 법리를 오해한 위법 등이 없다"

이 판결이 스스로 세운 법리로 증명함: extra_cost_burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "원고가 그의 매출누락액에 상응하는 제조원가와 로얄티 등을 대응경비로서 원고의 수입금액에서 공제하여야 한다고 주장한 데 대하여" -/
  f1 : w.claimsExtraCost = true
  /-- [s20] 원문: "장부 기타 증빙자료를 전혀 제출하지 아니하고 있어 누락된 비용의 존재와 비용액을 인정할 만한 아무런 증거가 없으므로" -/
  f2 : w.noEvidence = true

theorem holding (w : World) (hf : Findings w) : NotDeductible w := by
  exact .unprovedExtra hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimsExtraCost := true
    noEvidence := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT.Deduction.Cases.C2002Du2673

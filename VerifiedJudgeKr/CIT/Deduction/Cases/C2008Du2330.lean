import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2011-02-10 선고 2008두2330 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-02-10_2008두2330.md` (sha256 `66e7407958d83415…`).
문장 대장: `docs/cit19/ledger/2008두2330.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2008Du2330

namespace I1

/-!
## 쟁점 2008두2330-1 — 보정용

법원의 결론: 손금에 산입하지 않는다
[s16] 원문: "이러한 법리에 비추어 보면, 원심이 이 사건 쟁점 차액은 자산의 평가차손에 불과하여 투자자산 특별손실로 손금에 산입할 수 없다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: merger_swap
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "소외 1 주식회사가 소외 2 주식회사에 흡수합병됨에 따라 위 소외 1 주식회사 주식에 갈음하여 소외 2 주식회사의 주식 301,293주" -/
  f1 : w.mergerShareSwap = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "일반적으로 공정·타당하다고 인정되는 기업회계기준을 적용한 것이라고 볼 수 없고" -/
  a1 : ¬ w.accountingAllows

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotDeductible w := by
  exact .mergerLoss hf.f1 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    mergerShareSwap := true
    accountingAllows := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Deduction.Cases.C2008Du2330

import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1987-02-24 선고 86누707 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-02-24_86누707.md` (sha256 `016bd9dbefac4e64…`).
문장 대장: `docs/vat26/ledger/86누707.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C86Nu707

namespace I1

/-!
## 쟁점 86누707-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이다
[s12] 원문: "원심의 위와 같은 사실인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: quasiLoanFinance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "신용(금융)사업도 겸하여 하고 있는데" -/
  f1 : w.runsFinanceBusiness = true
  /-- [s9] 원문: "편의상 준소비대차의 형식에 의한 약정을 위 판매계약과 아울러 하고서 이에 기하여 이자를 받아 온 사실" -/
  f2 : w.activity = .quasiLoanInterest

theorem holding (w : World) (hf : Findings w) : Exempt w := by
  have h : QuasiLoanInterestExempt w := ⟨hf.f2, hf.f1⟩
  simp [Exempt, MainExempt, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    runsFinanceBusiness := true
    activity := .quasiLoanInterest }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C86Nu707

import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2016-01-14 선고 2013두10267 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-01-14_2013두10267.md` (sha256 `45e078961b702b99…`).
문장 대장: `docs/pit127/ledger/2013두10267.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2013Du10267

namespace I1

/-!
## 쟁점 2013두10267-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s12] 원문: "원심의 이러한 판단은 앞서 본 규정과 법리에 따른 것으로서 정당하고"

이 판결이 스스로 세운 법리로 증명함: guarantor_interest
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "내국법인인 원고가" -/
  f1 : w.payerIsDomesticCorp = true
  /-- [s10] 원문: "지급보증을 하였던 원고는" -/
  f2 : w.basis = some .guarantee
  /-- [s10] 원문: "홍콩법에 따라 외국법인인 Jinro(H.K.) International Limited" -/
  f3 : w.borrowerIsSeparateForeignCorp = true
  /-- [s10] 원문: "외국법인인 지급보증채권자에게" -/
  f4 : w.lenderIsForeign = true
  /-- [s10] 원문: "그 원리금(이하 이자 부분을 ‘이 사건 지급금’이라 한다)을 지급하면서" -/
  f5 : w.paidBy = some .plaintiff

theorem holding (w : World) (hf : Findings w) : GuarantorInterestDomestic w ∧ PayerOfIncome98 w := by
  exact ⟨⟨hf.f1, hf.f2, hf.f3, hf.f4⟩, hf.f5, Or.inr hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    payerIsDomesticCorp := true
    basis := some .guarantee
    borrowerIsSeparateForeignCorp := true
    lenderIsForeign := true
    paidBy := some .plaintiff }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Withholding.Cases.C2013Du10267

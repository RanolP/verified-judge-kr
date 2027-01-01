import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2016-01-14 선고 2013두10267 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-01-14_2013두10267.md` (sha256 `45e078961b702b99…`).
문장 대장: `docs/cit93/ledger/2013두10267.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2013Du10267

namespace I1

/-!
## 쟁점 2013두10267-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하다
[s12] 원문: "원심의 이러한 판단은 앞서 본 규정과 법리에 따른 것으로서 정당하고"

이 판결이 스스로 세운 법리로 증명함: subsidiary_not_branch
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "내국법인인 원고" -/
  f1 : w.payerIsKorean = true
  /-- [s10] 원문: "홍콩법에 따라 외국법인인 Jinro(H.K.) International Limited" -/
  f2 : w.borrowerSeparateCorp = true
  /-- [s10] 원문: "지급하면서 이자소득에 대한 법인세를 원천징수하지 아니한" -/
  f3 : w.asserted = .interest

theorem holding (w : World) (hf : Findings w) : ¬ Shielded w → ProperTaxpayer w → Taxable w := by
  intro hs hp
  refine ⟨?_, hs, hp⟩
  simp only [Source, hf.f3, InterestSource]
  exact ⟨hf.f1, Or.inr (Or.inl hf.f2)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    payerIsKorean := true
    borrowerSeparateCorp := true
    asserted := .interest }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2013Du10267

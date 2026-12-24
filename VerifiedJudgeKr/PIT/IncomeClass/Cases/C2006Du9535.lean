import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2008-01-31 선고 2006두9535 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-01-31_2006두9535.md` (sha256 `734abda41ba6856e…`).
문장 대장: `docs/pit20/ledger/2006두9535.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2006Du9535

namespace I1

/-!
## 쟁점 2006두9535-1 — 보정용

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s11] 원문: "이러한 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: closure_compensation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "부동산업의 사업자등록" -/
  f1 : w.industry = some .rental
  /-- [s10] 원문: "양도대가와는 별도로 위 임대사업을 폐지함에 따른 영업손실보상 명목으로 이 사건 보상금을 수령" -/
  f2 : w.payment = some .closureCompensation

theorem holding (w : World) (hf : Findings w) : BusinessIncome w := by
  exact Or.inr (Or.inr (Or.inl ⟨by simp [hf.f1], hf.f2⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    industry := some .rental
    payment := some .closureCompensation }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.IncomeClass.Cases.C2006Du9535

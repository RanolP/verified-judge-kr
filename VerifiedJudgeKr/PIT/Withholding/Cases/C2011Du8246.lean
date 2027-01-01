import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2014-12-11 선고 2011두8246 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-12-11_2011두8246.md` (sha256 `defe4022f615b321…`).
문장 대장: `docs/pit127/ledger/2011두8246.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2011Du8246

namespace I1

/-!
## 쟁점 2011두8246-1 — 보정용

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s13] 원문: "대위변제에 있어서 원천징수의무자에 관한 법리 등을 오해하여 판결에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: own_obligation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "소외 2 회사는 원고의 동의를 얻어 2006. 3. 15. 피공탁자를 소외 1 회사로 하여 원고의 소외 1 회사에 대한 대여원리금 채무 등 합계 16,834,659,269원(이하 위 금액에 포함된 이자 9,409,443,917원을 ‘이 사건 소득금액’이라 한다)을 공탁함으로써 원고의 위 채무를 대위변제하였고" -/
  f1 : w.paidBy = some .subrogator

theorem holding (w : World) (hf : Findings w) : w.special ≠ some true → ¬ PayerOfIncome73 w := by
  intro hs h
  rcases h with ⟨h, _⟩ | h
  · rw [hf.f1] at h; cases h
  · exact hs h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paidBy := some .subrogator }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Withholding.Cases.C2011Du8246

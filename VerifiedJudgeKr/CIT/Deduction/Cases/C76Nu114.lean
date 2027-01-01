import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 1980-09-30 선고 76누114 (부과처분취소(법인세부과처분취소))

원문: precedent-kr `세무/대법원/대법원_1980-09-30_76누114.md` (sha256 `025947cd927fb2ce…`).
문장 대장: `docs/cit19/ledger/76누114.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C76Nu114

namespace I2

/-!
## 쟁점 76누114-2 — hold-out(사후 검증)

법원의 결론: 손금에 산입하지 않는다
[s30] 원문: "그러니 같은 취지에서 원고의 청구를 배척한 원심의 조처는 정당하고 원심판결에 소론과 같이 관계법령의 법리를 오해한 위법이나 이유모순 내지는 세무회계와 기업회계의 차이점을 간과한 위법이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "긴급명령 제18조에 의하여 원심판결설시 채무 금 17,786,695원의 변제의무가 면책되었는데도" -/
  f1 : w.dischargedPrivateLoan = true
  /-- [s10] 원문: "금 5,080,997원을 1972.8.3 후에 사채권자에게 임의로 변제" -/
  f2 : w.repaidAfterDischarge = true

theorem holding (w : World) (hf : Findings w) : DischargedLoanBarred w := by
  exact ⟨hf.f1, hf.f2, .dischargedLoan hf.f1 hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dischargedPrivateLoan := true
    repaidAfterDischarge := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Deduction.Cases.C76Nu114

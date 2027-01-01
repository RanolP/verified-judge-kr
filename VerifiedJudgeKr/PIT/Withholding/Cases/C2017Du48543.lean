import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2018-04-24 선고 2017두48543 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-04-24_2017두48543.md` (sha256 `faea03de9b555b66…`).
문장 대장: `docs/pit127/ledger/2017두48543.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2017Du48543

namespace I1

/-!
## 쟁점 2017두48543-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s24] 원문: "원심의 이러한 판단에 국세기본법 및 법인세법상의 원천징수에 관한 법리를 오해한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: drawee_bank, own_obligation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "원고들은 기업어음 발행기업들과 당좌예금계약을 체결하고, 기업어음 발행기업들에게 기업어음용지를 교부한 지급은행들이다" -/
  f1 : w.basis = some .draweeBank
  /-- [s16] 원문: "지급은행들은 당좌계좌의 잔액을 확인한 후 어음금을 인출하여 어음교환소의 전산 이체로 제시은행에 어음금을 지급한다" -/
  f2 : w.paidBy = some .plaintiff

theorem holding (w : World) (hf : Findings w) : w.special ≠ some true → ¬ PayerOfIncome73 w := by
  intro hs h
  rcases h with ⟨_, h | h⟩ | h
  · rw [hf.f1] at h; cases h
  · rw [hf.f1] at h; cases h
  · exact hs h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paidBy := some .plaintiff
    basis := some .draweeBank }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017두48543-2 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s37] 원문: "제73조 제5항에 따른 원천징수의무를 부담하지 않는다는 원심의 판단은 정당하고"

**미증명** (rule_gap): 쟁점은 어음금 지급업무 수탁이 제73조 제5항의 어음 '대리'에 해당하는지(문언 해석)다. 그 해석이 곧 다툼이고 일반 법리로 따로 적혀 있지 않아 규칙을 만들지 않았다.
-/

end I2

end VJK.PIT.Withholding.Cases.C2017Du48543

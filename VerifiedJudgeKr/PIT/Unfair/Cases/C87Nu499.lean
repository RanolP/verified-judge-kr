import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 1987-09-08 선고 87누499 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-09-08_87누499.md` (sha256 `6d81192f58fa86a6…`).
문장 대장: `docs/pit101/ledger/87누499.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C87Nu499

namespace I1

/-!
## 쟁점 87누499-1 — hold-out(사후 검증)

법원의 결론: 처분이 위법하다(부인 요건 불충족 또는 시가 산정 위법)
[s14] 원문: "이 사건 과세처분이 위법하다고 본 취지에"

이 판결이 스스로 세운 법리로 증명함: formula_rejected
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "소득세법 제55조 제1항" -/
  f1 : w.basis = .art55
  /-- [s14] 원문: "정상적인 거래로 인한 실지거래가격이나 정상거래가격에 의하지 아니하고 막바로 법률적인 구속력이 없고 합리성도 희박한 국세청의 업무지시에 의하여" -/
  f2 : w.usedMethod = some .instructionFormula

theorem holding (w : World) (hf : Findings w) : ValuationDefective w := by
  exact Or.inl hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art55
    usedMethod := some .instructionFormula }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C87Nu499

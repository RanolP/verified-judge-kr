import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 1999-09-07 선고 98다19578 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_1999-09-07_98다19578.md` (sha256 `79cda2762dc92041…`).
문장 대장: `docs/guar428/ledger/98다19578.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C98Da19578

namespace I1

/-!
## 쟁점 98다19578-1 — 검증용(사후 검증)

법원의 결론: 주채무의 변경이 있어도 보증채무가 소멸하지 않았다
[s8] 원문: "물상보증인 겸 연대보증인인 원고의 책임이나 채무가 소멸되는 것은 아니라고 본 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: specific_debt_fixed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "금 1억 원을 1년간 대출받는 채무를 개별적으로 보증하기 위한 것" -/
  f1 : w.debtAmount = some 100000000
  /-- [s7] 원문: "1992. 10. 10. 피고로부터 금 1억 원을 1년간 대출받는 채무" -/
  f2 : w.debtDue = some 19931010

theorem holding (w : World) (hf : Findings w) : w.extensionNeedsConsent = false → ¬ ExtensionDischarges w := by
  intro hc h
  exact h.2.elim (fun a => by rw [hc] at a; cases a) fun a => a.1 (Or.inr ⟨⟨_, hf.f1⟩, _, hf.f2⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtAmount := some 100000000
    debtDue := some 19931010
    maturityExtended := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C98Da19578

import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 1988-01-19 선고 87누102 (이자소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-01-19_87누102.md` (sha256 `0c6dc0c43c9ad0d7…`).
문장 대장: `docs/pit127/ledger/87누102.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C87Nu102

namespace I1

/-!
## 쟁점 87누102-1 — hold-out(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s25] 원문: "채권자가 불분명한 사채이자의 귀속에 대한 법리를 오해하여 판결에 영향을 미친 위법을 저질렀다"

이 판결이 스스로 세운 법리로 증명함: unknown_creditor
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "모두 그 채권자가 불분명한 것으로 인정되어 대표자에 대한 상여로 처분된 사실을 확정하고서도" -/
  f1 : w.unknownCreditorInterestAsRepBonus = true

theorem holding (w : World) (hf : Findings w) : NoSeparateInterestWithholding w := by
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    unknownCreditorInterestAsRepBonus := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Withholding.Cases.C87Nu102

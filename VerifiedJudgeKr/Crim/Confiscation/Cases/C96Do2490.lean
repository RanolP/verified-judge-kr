import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1996-11-29 선고 96도2490 (폭력행위등처벌에관한법률위반·공갈·변호사법위반)

원문: precedent-kr `형사/대법원/대법원_1996-11-29_96도2490.md` (sha256 `17be0b71a926d152…`).
문장 대장: `docs/confisc48/ledger/96도2490.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C96Do2490

namespace I1

/-!
## 쟁점 96도2490-1 — 검증용(사후 검증)

법원의 결론: 명한 추징액이 틀렸다
[s25] 원문: "원심은 피고인으로부터 금 2,600,000원을 추징하였으니 원심판결에는 채증법칙을 위반하여 사실을 잘못 인정하거나 추징에 관한 법리를 오해한 위법이 있고"

이 판결이 스스로 세운 법리로 증명함: share_attorney
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원심은 변호사법 제94조를 적용하여" -/
  f1 : w.basis = .attorney116
  /-- [s28] 원문: "금 2,000,000원을 송금받은 다음 며칠 후 그 중 금 300,000원을 공범인" -/
  f2 : w.split = some (.known 1700000)
  /-- [s25] 원문: "원심은 피고인으로부터 금 2,600,000원을 추징하였으니" -/
  f3 : w.ordered = some 2600000
  /-- [s21] 원문: "송금받은 금액은 금 2,000,000원일 뿐만 아니라" -/
  f4 : w.total = some 2000000

theorem holding (w : World) (hf : Findings w) : ¬ AmountRight w := by
  apply not_right_of_mismatch
  simp [AmountMatches, DueAmount, Discretionary, hf.f1, hf.f2, hf.f3, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .attorney116
    split := some (.known 1700000)
    ordered := some 2600000
    total := some 2000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C96Do2490

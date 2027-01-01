import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1993-12-28 선고 93도1569 (변호사법위반)

원문: precedent-kr `형사/대법원/대법원_1993-12-28_93도1569.md` (sha256 `5db62d6da8b86ead…`).
문장 대장: `docs/confisc48/ledger/93도1569.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C93Do1569

namespace I1

/-!
## 쟁점 93도1569-1 — 검증용(사후 검증)

법원의 결론: 명한 추징액이 틀렸다
[s28] 원문: "소정의 추징에 관한 법리를 오해한 위법이 있다고 할 것이고"

이 판결이 스스로 세운 법리로 증명함: share_attorney
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "구 변호사법 제82조 소정의 추징" -/
  f1 : w.basis = .attorney116
  /-- [s32] 원문: "분배받은 금 10,000,000원을 소비하여 몰수할 수 없으므로" -/
  f2 : w.split = some (.known 10000000)
  /-- [s27] 원문: "금 30,000,000원을 추징한 제1심판결에 대한 피고인의 항소를 기각하였으니" -/
  f3 : w.ordered = some 30000000
  /-- [s22] 원문: "받은 위 금 60,000,000원 중" -/
  f4 : w.total = some 60000000

theorem holding (w : World) (hf : Findings w) : ¬ AmountRight w := by
  apply not_right_of_mismatch
  simp [AmountMatches, DueAmount, Discretionary, hf.f1, hf.f2, hf.f3, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .attorney116
    split := some (.known 10000000)
    ordered := some 30000000
    total := some 60000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C93Do1569

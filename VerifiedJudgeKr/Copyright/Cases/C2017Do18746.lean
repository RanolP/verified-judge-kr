import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2018-01-24 선고 2017도18746 (저작권법위반)

원문: precedent-kr `형사/대법원/대법원_2018-01-24_2017도18746.md` (sha256 `746f49f6317d9850…`).
문장 대장: `docs/copyright/ledger/2017도18746.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2017Do18746

namespace I2

/-!
## 쟁점 2017도18746-2 — 검증용(사후 검증)

법원의 결론: 저작자 허위표시 공표죄 불성립
[s33] 원문: "원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: publication_needs_distribution
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "창고에 입고된 직후 검찰로부터 압수당하여 시중에 출고되기 전 상태" -/
  f1 : w.copiedButNeverReleased

theorem holding (w : World) (hf : Findings w) : NoFalseAttributionPublication w := by
  exact .copyOnly hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    copiedButNeverReleased := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Copyright.Ledger.Cases.C2017Do18746

import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1991-03-12 선고 90누7289 (갑종근로소득세등부가처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-03-12_90누7289.md` (sha256 `4e297247f802ffb0…`).
문장 대장: `docs/cit67/ledger/90누7289.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C90Nu7289

namespace I2

/-!
## 쟁점 90누7289-2 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 위법하다고 보았다
[s12] 원문: "원심의 사실인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: nominal_officer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "임원으로서의 직무수행을 하지 못한 사실" -/
  f1 : w.performed = some false

theorem holding (w : World) (hf : Findings w) : ¬ Upheld w := by
  exact fun h => h.2 (Or.inl (Or.inl hf.f1))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    performed := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Disposition.Cases.C90Nu7289

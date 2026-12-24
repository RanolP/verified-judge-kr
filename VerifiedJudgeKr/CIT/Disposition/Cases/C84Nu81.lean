import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1984-04-24 선고 84누81 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-04-24_84누81.md` (sha256 `f0b8516f07e956c6…`).
문장 대장: `docs/cit67/ledger/84누81.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C84Nu81

namespace I1

/-!
## 쟁점 84누81-1 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 위법하다고 보았다
[s10] 원문: "위와 같은 원심인정에 수긍이 가고 아무런 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: nominal_representative
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "대표이사 직무를 행사하거나 경영에 관여한 바 없고" -/
  f1 : w.performed = some false

theorem holding (w : World) (hf : Findings w) : Excluded w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    performed := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C84Nu81

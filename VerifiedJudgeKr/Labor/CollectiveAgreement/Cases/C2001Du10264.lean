import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2003-12-26 선고 2001두10264 (부당해고및부당노동행위구제재심판정취소)

원문: precedent-kr `일반행정/대법원/대법원_2003-12-26_2001두10264.md` (sha256 `e901f1959135c58c…`).
문장 대장: `docs/cba32/ledger/2001두10264.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2001Du10264

namespace I1

/-!
## 쟁점 2001두10264-1 — 검증용(사후 검증)

법원의 결론: 단체협약이 그 근로자에게 적용되지 않는다(조합원 범위에서 빠졌거나 일반적 구속력이 미치지 않는다)
[s14] 원문: "원고들을 법 제35조에 따라 단체협약의 일반적 구속력을 받는 동종의 근로자라고 할 수도 없다"

이 판결이 스스로 세운 법리로 증명함: same_kind
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "제6조에서는 특별히 조합원의 범위에 관하여 규정함에 있어 회사의 근로자 중 조합원이 될 수 없는 자로서 5급(관리직, 기술직) 이상 직급 사원 등을 열거하고 있었고" -/
  f1 : w.excluded = some (.gradeUp 5)
  /-- [s10] 원문: "이 사건 징계해고 당시 원고들은 관리직 4급 사원 또는 3급 대리로서" -/
  f2 : w.workers = some [.gradeUp 4, .gradeUp 3]

theorem holding (w : World) (hf : Findings w) : NotExtended w := by
  exact Or.inr (Or.inr ⟨_, _, hf.f1, hf.f2, by simp, by simp⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    excluded := some (.gradeUp 5)
    workers := some [.gradeUp 4, .gradeUp 3] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2001Du10264

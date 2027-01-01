import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 1996-09-20 선고 96후665 (권리범위확인(의))

원문: precedent-kr `특허/대법원/대법원_1996-09-20_96후665.md` (sha256 `bfdab2ce61ffafb6…`).
문장 대장: `docs/design33/ledger/96후665.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C96Hu665

namespace I1

/-!
## 쟁점 96후665-1 — hold-out(사후 검증)

법원의 결론: 권리범위확인심판의 확인의 이익이 없다
[s8] 원문: "심판청구인에게 이해관계가 없어 심판의 이익이 없으므로 부적법하여 각하되어야 한다"

이 판결이 스스로 세운 법리로 증명함: scope_practised
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위와 같은 (가)호 의장이 이 사건 등록의장의 권리범위에 속한다는 심결이 확정된다고 하더라도" -/
  f1 : w.scopeKind = some .positive
  /-- [s9] 원문: "피심판청구인이 현재 실시하고 있는 의장은 (가)호 의장과는 동일성이 없는 (나)호 의장인 사실이 인정되고" -/
  f2 : w.practises = some false
  /-- [s9] 원문: "장래에 (가)호 의장을 실시할 가능성이 있다는 점에 대한 아무런 입증이 없는바" -/
  f3 : w.plansToPractise = some false

theorem holding (w : World) (hf : Findings w) : NoScopeInterest w := by
  exact ⟨by simp [hf.f1], Or.inr (Or.inr (Or.inr (Or.inl ⟨hf.f1, hf.f2, by simp [hf.f3]⟩)))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scopeKind := some .positive
    practises := some false
    plansToPractise := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Design.Cases.C96Hu665

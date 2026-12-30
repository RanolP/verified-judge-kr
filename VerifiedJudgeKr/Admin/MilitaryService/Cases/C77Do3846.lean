import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1978-01-31 선고 77도3846 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_1978-01-31_77도3846.md` (sha256 `0ec58d476506120f…`).
문장 대장: `docs/mil88/ledger/77도3846.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C77Do3846

namespace I1

/-!
## 쟁점 77도3846-1 — 보정용

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s10] 원문: "이러한 원심판시는 정당하고"

이 판결이 스스로 세운 법리로 증명함: policy
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "당국의 1976년도 근무연습소집 방침상 전투중대 편성자는 근무연습대상에서 제외되었음을 알 수 있으므로" -/
  f1 : w.policyExcludes = some true
  /-- [s8] 원문: "전투중대 6소대 3분대에 편성되어 있던 자로서" -/
  f2 : w.inExcludedGroup = some true

theorem holding (w : World) (hf : Findings w) : ¬ Evasion w := by
  exact not_evasion_of_cause w (Or.inr (Or.inr (Or.inr (Or.inr ⟨hf.f1, hf.f2⟩))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    policyExcludes := some true
    inExcludedGroup := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C77Do3846

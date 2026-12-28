import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1972-10-10 선고 72도1964 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_1972-10-10_72도1964.md` (sha256 `a461c6f4eac08b90…`).
문장 대장: `docs/mil88/ledger/72도1964.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C72Do1964

namespace I1

/-!
## 쟁점 72도1964-1 — 보정용

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s7] 원문: "그 판시 내용을 논난하는 소론의 논지는 받아들일 수 없어"

이 판결이 스스로 세운 법리로 증명함: clerical
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "그달18일 소관병무청장에게 구비서류를 완비한 연기신청서를 제출하였던 것" -/
  f1 : w.postponeFiled = some true
  /-- [s7] 원문: "연기신청서를 제출만하면 소관병무청장은 아무런 재량권도 없이 연기처분을 하여주어야 하게 되어있었고" -/
  f2 : w.postponeAutomatic = some true
  /-- [s7] 원문: "병무행정 당무자등의 사무착오로 인하여 그 연기처분이 이루어지지 않았던 것" -/
  f3 : w.clericalError = some true

theorem holding (w : World) (hf : Findings w) : ¬ Evasion w := by
  exact not_evasion_of_cause w (Or.inr (Or.inr (Or.inr (Or.inl ⟨hf.f1, hf.f2, hf.f3⟩))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    postponeFiled := some true
    postponeAutomatic := some true
    clericalError := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C72Do1964

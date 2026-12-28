import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1975-11-11 선고 75도1232 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_1975-11-11_75도1232.md` (sha256 `364d2bd2545f217b…`).
문장 대장: `docs/mil88/ledger/75도1232.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C75Do1232

namespace I1

/-!
## 쟁점 75도1232-1 — 보정용

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s9] 원문: "그 사실에 기초한 법률판단은 정당한 것으로 보여진다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "폐결핵으로 인하여 전신쇠약, 해소, 객담등 증세로 (3개월간의)안정과 가료를 요하는 상태에 있어" -/
  f1 : w.illness = some .needsRest
  /-- [s8] 원문: "같은해 11.29 당국에 입영연기원을 제출했었다는 사실" -/
  f2 : w.illnessReported = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.postponeDenied = none

theorem holding (w : World) (hf : Findings w) : ¬ Evasion w := by
  exact not_evasion_of_cause w (Or.inl ⟨Or.inl hf.f1, hf.f2, hf.f3⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    illness := some .needsRest
    illnessReported := some true
    postponeDenied := none }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C75Do1232

import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1972-01-31 선고 71도2379 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_1972-01-31_71도2379.md` (sha256 `5c276541cb79ccf1…`).
문장 대장: `docs/mil88/ledger/71도2379.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C71Do2379

namespace I1

/-!
## 쟁점 71도2379-1 — 보정용

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s7] 원문: "논지를 이유없다하여 관여법관의 일치한 의견에 따라 상고를 기각하기로 하여"

이 판결이 스스로 세운 법리로 증명함: volunteer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "공군병적에 편입되지 못한 사실" -/
  f1 : w.volunteerNotEnrolled = some true
  /-- [s7] 원문: "제2차 시험에 응시하기 위한 1969.9.1 08:00까지 기술교육단에 입교하라는 공군현역 복무채용 통지서를 받았으나" -/
  f2 : w.examCallOnly = some true
  /-- [s7] 원문: "1969.9.1 08:00까지 기술교육단에 입교하라는" -/
  f3 : w.enlistOn = some 19690901

theorem holding (w : World) (hf : Findings w) : ¬ Evasion w := by
  exact not_evasion_of_void w (Or.inr (Or.inl ⟨hf.f1, hf.f2, 19690901, hf.f3, by decide⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    volunteerNotEnrolled := some true
    examCallOnly := some true
    enlistOn := some 19690901 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C71Do2379

import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1973-08-31 선고 73도331 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_1973-08-31_73도331.md` (sha256 `f78bdd6be8cd3c34…`).
문장 대장: `docs/mil88/ledger/73도331.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C73Do331

namespace I1

/-!
## 쟁점 73도331-1 — 보정용

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s7] 원문: "피고인에게 무죄의 선고를 한 제1심판결을 유지한 조처는 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "복무이탈행위가 1970.10.26.부터 1971.9.30. 까지 계속된 사실" -/
  f1 : w.guardAbsentFrom = some 19701026

theorem holding (w : World) (hf : Findings w) : ¬ GuardAbsence w := by
  exact fun g => g.1 (Or.inr ⟨19701026, hf.f1, by decide⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    guardAbsentFrom := some 19701026 }

theorem consistent : Findings model := by
  exact ⟨by simp [model, World.base]⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C73Do331

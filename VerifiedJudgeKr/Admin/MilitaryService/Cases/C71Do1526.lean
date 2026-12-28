import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1971-12-28 선고 71도1526 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_1971-12-28_71도1526.md` (sha256 `d5c138233d994a9c…`).
문장 대장: `docs/mil88/ledger/71도1526.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C71Do1526

namespace I1

/-!
## 쟁점 71도1526-1 — 보정용

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s6] 원문: "그 복무를 이탈한 경우까지 포함하여 처벌할 수 있다는 취지로는 해석되지 아니한다고 판단하였음은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "방위소집을 받고 소집에 응한 후 복무하다가 그 복무를 이탈한 경우" -/
  f1 : w.responded = some true

theorem holding (w : World) (hf : Findings w) : ¬ Evasion w := by
  exact not_evasion_of_responded w hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    responded := some true }

theorem consistent : Findings model := by
  exact ⟨by simp [model, World.base]⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C71Do1526

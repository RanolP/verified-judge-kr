import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1999-12-10 선고 99도3523 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_1999-12-10_99도3523.md` (sha256 `e6f7ce1f5422bcf9…`).
문장 대장: `docs/mil88/ledger/99도3523.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C99Do3523

namespace I1

/-!
## 쟁점 99도3523-1 — 보정용

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s15] 원문: "피고인이 당일의 복무를 이탈한 것이라고 볼 수는 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: day_unit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "1998. 9. 23. 17:00부터 18:00 사이에 군포시장의 명령에 의하여 군포시청에서 실시된 군포시 소속 공익근무요원 전원에 대한 특별정신교육에 참석한 사실" -/
  f1 : w.servedPartOfDay = some true

theorem holding (w : World) (hf : Findings w) : ¬ DayAbsent w := by
  simp [DayAbsent, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    servedPartOfDay := some true }

theorem consistent : Findings model := by
  exact ⟨by simp [model, World.base]⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C99Do3523

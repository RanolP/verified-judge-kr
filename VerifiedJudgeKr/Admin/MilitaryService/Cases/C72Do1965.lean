import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1972-11-14 선고 72도1965 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_1972-11-14_72도1965.md` (sha256 `867176b895509611…`).
문장 대장: `docs/mil88/ledger/72도1965.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C72Do1965

namespace I1

/-!
## 쟁점 72도1965-1 — 보정용

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s7] 원문: "피고인이 방위소집자체에 불응한 증거가 없다는 이유로 무죄를 선고하였음은 정당하고"

이 판결이 스스로 세운 법리로 증명함: responded
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "피고인은 방위소집 자체에는 응소하였으나" -/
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

namespace I2

/-!
## 쟁점 72도1965-2 — 보정용

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s7] 원문: "처벌 규정이 없었으므로 처벌할 수 없다고 설시하였음은 정당하고"

이 판결이 스스로 세운 법리로 증명함: guard_no_penalty
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "1970.3.20. 관할 파출소에 출두하여 출두신고를 하고, 그 파출소장으로 부터 격일제로 매일 오후 10부터 익일 6시까지 ○○파출소 관내 경비근무 명령을 받고 3월달에는 근무명령에 응하였으며 4월달에는 4월 1일 하루만 근무하고 3.5.9.11.13.15.19.일에는 불응한 사실을 인정하고, 피고인은 방위소집 자체에는 응소하였으나, 그 후 근무명령만을 몇 차례 위반하였다는 사실이 인정될 뿐이고" -/
  f1 : w.guardRefusedOn = some [19700403, 19700405, 19700409, 19700411, 19700413, 19700415, 19700419]

theorem holding (w : World) (hf : Findings w) : ¬ GuardAbsence w := by
  exact fun g => g.1 (Or.inl ⟨[19700403, 19700405, 19700409, 19700411, 19700413, 19700415, 19700419], hf.f1, by decide, by decide⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    guardRefusedOn := some [19700403, 19700405, 19700409, 19700411, 19700413, 19700415, 19700419] }

theorem consistent : Findings model := by
  exact ⟨by simp [model, World.base]⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.MilitaryService.Cases.C72Do1965

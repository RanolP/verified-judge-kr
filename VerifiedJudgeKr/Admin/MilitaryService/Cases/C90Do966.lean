import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1990-07-10 선고 90도966 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_1990-07-10_90도966.md` (sha256 `34d647900315a0c7…`).
문장 대장: `docs/mil88/ledger/90도966.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C90Do966

namespace I1

/-!
## 쟁점 90도966-1 — 보정용

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s9] 원문: "피고인에게 무죄의 선고를 한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: dismissal_arrival
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "특례보충역에 편입된 자에 대하여는" -/
  f1 : w.specialReserve = some true
  /-- [s8] 원문: "해고통지가 송달되기 전에 대구지방병무청장이 발행한 입영통지서가 송달되었다면" -/
  f2 : w.noticeBeforeDismissal = some true

theorem holding (w : World) (hf : Findings w) : ¬ Evasion w := by
  exact not_evasion_of_void w (Or.inr (Or.inl ⟨hf.f1, hf.f2⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    specialReserve := some true
    noticeBeforeDismissal := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C90Do966

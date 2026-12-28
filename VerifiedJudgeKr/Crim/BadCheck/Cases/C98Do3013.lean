import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1999-01-26 선고 98도3013 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1999-01-26_98도3013.md` (sha256 `29aa02bc19ae1ddc…`).
문장 대장: `docs/badcheck2/ledger/98도3013.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C98Do3013

namespace I1

/-!
## 쟁점 98도3013-1 — 보정용

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s13] 원문: "피고인을 부정수표단속법 제2조 제2항 위반죄로 처벌할 수는 없다 할 것이다."

이 판결이 스스로 세운 법리로 증명함: date_needed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s13] 원문: "수표발행일을 '97년 1106월 6일'로 기재하여 한 지급제시" -/
  f2 : w.faceDate = some .notADate

theorem holding (w : World) (hf : Findings w) : ¬ Offense w := by
  exact not_offense_of_not_presented w hf.f1 (by simp [PresentedInTime, hf.f2])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .dishonor
    faceDate := some .notADate }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 98도3013-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s19] 원문: "같은 법 제2조 제4항에 관한 법리를 오해하여 심리를 다하지 아니한 위법이 있다 할 것이고"

**미증명** (court_undetermined): 처벌불원서를 낸 사람이 제출 당시의 정당한 소지인인지 심리하라고 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s19] 원문: "같은 법 제2조 제4항에 관한 법리를 오해하여" -/
  f2 : w.barInForceAtRuling = some true
  /-- [s18] 원문: "제1심판결 선고 전인 1998. 6. 11. 공소외 6이" -/
  f3 : w.wishedOn = some 19980611
  /-- [s18] 원문: "제1심판결 선고 전인 1998. 6. 11. 공소외 6이 자신이 소지인이라고 하면서 피고인의 처벌을 원치 아니한다는 내용의 '처벌불원서'를 제1심법원에 제출한 사실" -/
  f4 : w.wishTiming = some .beforeFirstJudgment

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BarApplies w ∧ InTime w w.wishTiming w.wishedOn := by
  exact ⟨⟨Or.inl hf.f1, Or.inl hf.f2⟩, by simp [InTime, hf.f4]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .dishonor
    barInForceAtRuling := some true
    wishedOn := some 19980611
    wishTiming := some .beforeFirstJudgment }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.BadCheck.Cases.C98Do3013

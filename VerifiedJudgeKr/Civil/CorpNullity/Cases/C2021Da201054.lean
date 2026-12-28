import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2022-10-27 선고 2021다201054 (신주발행무효확인)

원문: precedent-kr `민사/대법원/대법원_2022-10-27_2021다201054.md` (sha256 `1f4e26ccbeae5b92…`).
문장 대장: `docs/corpnull429/ledger/2021다201054.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2021Da201054

namespace I1

/-!
## 쟁점 2021다201054-1 — 보정용

법원의 결론: 제소기간을 지켰다
[s30] 원문: "제소기간을 준수하였음이 명백하다"

이 판결이 스스로 세운 법리로 증명함: exercise_period
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "소외인이 2019. 10. 21. 이 사건 신주인수권을 행사하자, 피고는 같은 날 보통주식 100,000주(액면금 500원, 이하 ‘이 사건 신주’라고 한다)를 소외인에게 발행하였다" -/
  f1 : w.act = some .exercise
  /-- [s30] 원문: "이 사건 신주발행무효의 소는" -/
  f2 : w.form = some .nullity
  /-- [s30] 원문: "이 사건 신주의 발행일인 2019. 10. 21." -/
  f3 : w.actOn = some 20191021
  /-- [s30] 원문: "2019. 11. 19.에 제기되었으므로" -/
  f4 : w.filedOn = some 20191119

theorem holding (w : World) (hf : Findings w) : Timely w := by
  exact Or.inl ⟨hf.f2, Or.inl (Or.inr (Or.inr hf.f1)), _, _, hf.f3, hf.f4, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .exercise
    form := some .nullity
    actOn := some 20191021
    filedOn := some 20191119 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2021다201054-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s31] 원문: "이 사건 신주 발행의 무효 여부를 판단하였어야 한다"

**미증명** (court_undetermined): 대법원은 경영상 목적 없이 대표이사에게 신주를 발행한 것과 같은지, 지배권이 현저하게 약화되었는지를 더 심리하라고 파기환송했다. 무효 여부의 결론은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "소외인이 2019. 10. 21. 이 사건 신주인수권을 행사하자, 피고는 같은 날 보통주식 100,000주(액면금 500원, 이하 ‘이 사건 신주’라고 한다)를 소외인에게 발행하였다" -/
  f1 : w.act = some .exercise
  /-- [s30] 원문: "이 사건 신주발행무효의 소는" -/
  f2 : w.form = some .nullity
  /-- [s30] 원문: "이 사건 신주의 발행일인 2019. 10. 21." -/
  f3 : w.actOn = some 20191021
  /-- [s30] 원문: "2019. 11. 19.에 제기되었으므로" -/
  f4 : w.filedOn = some 20191119

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .exercise
    form := some .nullity
    actOn := some 20191021
    filedOn := some 20191119 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C2021Da201054

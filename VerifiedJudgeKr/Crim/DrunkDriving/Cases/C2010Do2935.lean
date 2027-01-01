import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2010-07-15 선고 2010도2935 (도로교통법위반(음주측정거부))

원문: precedent-kr `형사/대법원/대법원_2010-07-15_2010도2935.md` (sha256 `5188bb74ffefac42…`).
문장 대장: `docs/dui44/ledger/2010도2935.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2010Do2935

namespace I1

/-!
## 쟁점 2010도2935-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s20] 원문: "원심의 이와 같은 판단은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: unable_to_blow
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [m2] 원문: "구 도로교통법(2009. 4. 1. 법률 제9580호로 개정되기 전의 것) 제44조 제2항" -/
  f2 : w.lawBefore = some 9580
  /-- [m3] 원문: "제150조 제2호" -/
  f3 : w.penalty = some .art150
  /-- [s17] 원문: "경찰공무원이 피고인에게 제시한 음주측정기" -/
  f4 : w.request = some .breathalyzer
  /-- [s17] 원문: "경찰공무원이 피고인에게 제시한 음주측정기가 작동하기 위하여는 최소 1.251ℓ의 호흡유량이 필요하나" -/
  f5 : w.flowNeeded = some 1251
  /-- [s17] 원문: "피고인의 폐활량은 0.71ℓ에 불과하여" -/
  f6 : w.flowMax = some 710

theorem holding (w : World) (hf : Findings w) : RefusalExcepted w := by
  exact Or.inr (Or.inr ⟨hf.f4, Or.inr ⟨1251, 710, hf.f5, hf.f6, by decide⟩⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9580
    penalty := some .art150
    request := some .breathalyzer
    flowNeeded := some 1251
    flowMax := some 710 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2010Do2935

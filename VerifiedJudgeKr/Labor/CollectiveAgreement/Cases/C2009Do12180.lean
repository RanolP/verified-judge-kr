import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2010-06-10 선고 2009도12180 (노동조합및노동관계조정법위반)

원문: precedent-kr `형사/대법원/대법원_2010-06-10_2009도12180.md` (sha256 `4d5d63fb29c45803…`).
문장 대장: `docs/cba32/ledger/2009도12180.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2009Do12180

namespace I1

/-!
## 쟁점 2009도12180-1 — 보정용

법원의 결론: 직장폐쇄 중에도 노조사무실 출입을 허용해야 한다
[s10] 원문: "노조사무실 출입’을 하도록 제한하는 것은 허용되지 않는다고 할 것이다"

**미증명** (other): 순환: 노조사무실 출입을 제한할 합리적 이유(w.occupationRisk)가 있는지가 바로 다툰 점이고, 법원은 점거 자료가 없고 대체장소를 고려하지 않은 점을 들어 이유가 없다고 평가했다. 쟁의행위 뒤의 직장폐쇄라는 점(StrikeFirst)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "○○지회는 2007. 7. 20.경부터 같은 해 9. 20.경 사이에 ‘고품질운동’ 방식으로 태업 내지 부분파업을 하였고" -/
  f1 : ∃ s, w.actionStart = some s ∧ s < 20070921
  /-- [s9] 원문: "회사는 2007. 9. 21. 06:00경 직장폐쇄를 단행하였고" -/
  f2 : w.lockoutOn = some 20070921
  /-- [s9] 원문: "위와 같은 제한하에 노조사무실 출입이 허용된" -/
  f3 : w.place = some .unionOffice

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : StrikeFirst w := by
  obtain ⟨s, hs, h⟩ := hf.f1
  exact Or.inr ⟨s, _, hs, hf.f2, h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actionStart := some 20070720
    lockoutOn := some 20070921
    place := some .unionOffice }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2009Do12180

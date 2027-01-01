import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대구고등법원 1961-07-27 선고 4293민공561 (친자관계부존재확인청구사건)

원문: precedent-kr `민사/하급심/대구고등법원_1961-07-27_4293민공561.md` (sha256 `b9294e646638a200…`).
문장 대장: `docs/parent847/ledger/4293민공561.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C4293MinGong561

namespace I1

/-!
## 쟁점 4293민공561-1 — hold-out(사후 검증)

법원의 결론: 친생부인의 소를 거치지 않고 다툴 수 있다
[s17] 원문: "동법 제847조 소정의 제소기간의 제한이 적용되지 아니한다고 할 것이므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "원고와 우 소외인간에 출생된 원고의 장남으로서 호적상 기재된 사실" -/
  f2 : w.plaintiff = some .husband
  /-- [s21] 원문: "피고는 원고와 소외 박윤이가 별거절교하고 있었던 기간에 포태출생한 것이니" -/
  f3 : w.defendant = some .livingParty
  /-- [s20] 원문: "원고는 단기 4268.6.29. 소외 박윤이와 혼인하여" -/
  f4 : w.marriedOn = some 19350629
  /-- [s20] 원문: "동 4285.8.1. 협의이혼을 할 때까지 동 혼인관계가 존속된 사실" -/
  f5 : w.marriageEnded = some 19520801
  /-- [s20] 원문: "동 혼인관계가 존속중인 동 4284.2.21. 출생하여" -/
  f6 : w.childBorn = some 19510221 ∧ w.marriedAtBirth = true
  /-- [s20] 원문: "단기 4281년도부터는 박윤이와는 절교하고 내왕조차 하지 아니한 사실" -/
  f7 : w.living = some .apartNoContact
  /-- [s14] 원문: "피고는 원고의 자로서 추정받을 수 없다는 전제하에서 제소된 것이니" -/
  f8 : w.premiseUnpresumed = some true

theorem holding (w : World) (hf : Findings w) : DenialRulesOff w := by
  exact ⟨hf.f2, hf.f3, hf.f8, Or.inr (Or.inr (Or.inl (Or.inr (Or.inr hf.f7))))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    plaintiff := some .husband,
    defendant := some .livingParty,
    marriedOn := some 19350629,
    marriageEnded := some 19520801,
    childBorn := some 19510221,
    marriedAtBirth := true,
    living := some .apartNoContact
    premiseUnpresumed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C4293MinGong561

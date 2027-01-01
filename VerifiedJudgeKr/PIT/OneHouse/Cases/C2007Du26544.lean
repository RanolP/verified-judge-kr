import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2010-01-14 선고 2007두26544 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-01-14_2007두26544.md` (sha256 `133311555f3c1be4…`).
문장 대장: `docs/pit_onehouse/ledger/2007두26544.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2007Du26544

namespace I1

/-!
## 쟁점 2007두26544-1 — 보정용

법원의 결론: 비과세하지 않는다(과세)
[s9] 원문: "이 사건 주택의 양도가 구 시행령 제155조 제1항, 제5항에 의하여 양도소득세의 비과세 대상이 된다고 판단하고 말았으니, 이러한 원심의 판단에는 1세대 1주택의 비과세요건에 관한 법리 등을 오해하여 판결에 영향을 미친 잘못이 있다"

이 판결이 스스로 세운 법리로 증명함: marriage_one_house_text, temp_one_house_text
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2002. 12. 18. 법률 제6781호로 개정되기 전의 것) 제89조 제3호" -/
  f1 : w.lawBefore = some 6781
  /-- [m1] 원문: "구 소득세법 시행령(2002. 10. 1. 대통령령 제17751호로 개정되기 전의 것) 제154조 제1항" -/
  f2 : w.decreeBefore = some 17751
  /-- [s9] 원문: "2002. 11. 27. 이 사건 주택을 양도한 사실" -/
  f3 : w.transfer = some 20021127
  /-- [s9] 원문: "이 사건 주택을 양도한 사실" -/
  f4 : w.subject = .house
  /-- [s9] 원문: "2002. 10. 19. 다른 2주택을 보유한 소외인과 혼인한 후" -/
  f5 : w.marriage = some 20021019
  /-- [s9] 원문: "이 사건 주택을 보유하고 있던 원고가 2002. 8. 22. 다른 1주택을 취득하고, 2002. 10. 19. 다른 2주택을 보유한 소외인과 혼인한 후 2002. 11. 27. 이 사건 주택을 양도한 사실" -/
  f6 : w.others = [{ acquired := some 20020822 }, { owner := .spouse, how := .atMarriage }, { owner := .spouse, how := .atMarriage }]

theorem holding (w : World) (hf : Findings w) : ¬ OneHouse w := by
  apply not_oneHouse_of_not_single
  apply not_single_of_two w { acquired := some 20020822 } { owner := .spouse, how := .atMarriage }
  · simp [hf.f6]
  · simp [hf.f6]
  · simp [Counts, InHousehold, IsHouse, Holding.heldAt, hf.f3]
  · simp [Counts, InHousehold, IsHouse, Holding.heldAt, hf.f3]
  · decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6781
    decreeBefore := some 17751
    transfer := some 20021127
    marriage := some 20021019
    others := [{ acquired := some 20020822 }, { owner := .spouse, how := .atMarriage }, { owner := .spouse, how := .atMarriage }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2007Du26544

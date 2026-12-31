import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1998-03-13 선고 97누19199 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-03-13_97누19199.md` (sha256 `41662aebadc2d7a0…`).
문장 대장: `docs/pit_onehouse/ledger/97누19199.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C97Nu19199

namespace I1

/-!
## 쟁점 97누19199-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s9] 원문: "시행규칙 제6조 제2항의 법리상 그 양도소득은 비과세 대상이 아니라고 판단하였는바, 기록에 의하면 원심의 위와 같은 사실인정과 판단은 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: split_sold_first
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것)" -/
  f2 : w.decreeBefore = some 14467
  /-- [s9] 원문: "원고는 1995. 1. 27. 소외인에게 위 건물을 세로로 반분하여 위 주거로 사용하는 부분 중 117.52㎡(약 35.5평)와 그 주거쪽에 위치한 토지 부분 330.58㎡를 분할하여 양도하였고" -/
  f3 : w.transfer = some 19950127
  /-- [s9] 원문: "위 주거로 사용하는 부분 중 117.52㎡(약 35.5평)와 그 주거쪽에 위치한 토지 부분 330.58㎡를 분할하여 양도하였고" -/
  f4 : w.subject = .house
  /-- [s9] 원문: "원고가 위 토지 및 건물의 일부만을 그 위치를 특정하여 분할양도하였고" -/
  f5 : w.splitSale = true
  /-- [s9] 원문: "양도하지 아니한 부분에 주택 부분이 있어" -/
  f6 : w.dwellingRemains = true
  /-- [s9] 원문: "원고는 1995. 1. 27. 소외인에게 위 건물을 세로로 반분하여 위 주거로 사용하는 부분 중 117.52㎡(약 35.5평)와 그 주거쪽에 위치한 토지 부분 330.58㎡를 분할하여 양도하였고" -/
  f7 : w.expropriated = false

theorem holding (w : World) (hf : Findings w) : SplitSoldFirst w := by
  exact ⟨hf.f4, hf.f5, hf.f6, hf.f7, 19950127, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    transfer := some 19950127
    splitSale := true
    dwellingRemains := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C97Nu19199

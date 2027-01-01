import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1992-03-10 선고 91누9817 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-03-10_91누9817.md` (sha256 `c5251e1884cd1170…`).
문장 대장: `docs/pit_onehouse/ledger/91누9817.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C91Nu9817

namespace I1

/-!
## 쟁점 91누9817-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s12] 원문: "이 사건 주택의 양도로 인하여 발생하는 소득에 대하여는 소득세를 부과할 수 없는 것이라고 보아야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: temp_text_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m1] 원문: "구 소득세법시행령(1989.8.1. 대통령령 12767호로 개정되기 전의 것) 제15조 제1항 제1호, 제2호" -/
  f2 : w.decreeBefore = some 12767
  /-- [s9] 원문: "1989.5.16. 소외인에게 이 사건 주택을 양도하였는데" -/
  f3 : w.transfer = some 19890516
  /-- [s9] 원문: "1984.9.28. 위 양 지상에 단독주택(이 뒤에는 위 각 대지를 포함하여 ‘이 사건 주택’이라고 한다)을 신축하였으나" -/
  f4 : w.subject = .house ∧ w.detached = true ∧ w.selfBuilt = true
  /-- [s9] 원문: "1984.9.28. 위 양 지상에 단독주택(이 뒤에는 위 각 대지를 포함하여 ‘이 사건 주택’이라고 한다)을 신축하였으나" -/
  f5 : w.acquired = some 19840928
  /-- [s9] 원문: "1989.4.1. 서울 영등포구 (주소 3 생략)○○아파트△△동□□□호를 취득하고 그 전인1989.3.30. 주거를 위 아파트로 이전한 후" -/
  f6 : w.others = [{ acquired := some 19890401, movedIn := some 19890330 }]

theorem holding (w : World) (hf : Findings w) : OneHouseExcused w := by
  refine ⟨by simp [SubjectOk, hf.f4.1], Or.inr ⟨{ acquired := some 19890401, movedIn := some 19890330 }, ⟨by simp [hf.f6], ?_, ?_⟩, Or.inl ⟨by simp, 19890401, 19890516, rfl, hf.f3, ⟨19840928, Or.inl hf.f5, by decide⟩, ?_, ?_⟩⟩, ?_⟩
  · simp [Counts, InHousehold, IsHouse, Holding.heldAt, hf.f3]
  · intro o' ho' _
    simpa [hf.f6] using ho'
  · intro o' ho'
    left
    simpa [hf.f6] using ho'
  · right; right; right; left
    refine ⟨by simp [Off, hf.f2, hf.f3], by decide, Or.inl ⟨by decide, 19890330, rfl, by decide⟩⟩
  · left
    refine ⟨by simp [Off, hf.f2, hf.f3], Or.inr (Or.inl ⟨hf.f4.2.2, hf.f4.2.1, by simp [Off, hf.f2, hf.f3]⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 12767
    transfer := some 19890516
    detached := true
    selfBuilt := true
    acquired := some 19840928
    others := [{ acquired := some 19890401, movedIn := some 19890330 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C91Nu9817

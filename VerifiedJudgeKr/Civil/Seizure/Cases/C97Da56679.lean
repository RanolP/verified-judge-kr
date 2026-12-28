import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1998-04-24 선고 97다56679 (건물명도)

원문: precedent-kr `민사/대법원/대법원_1998-04-24_97다56679.md` (sha256 `73aa4501f0d176b6…`).
문장 대장: `docs/seiz246/ledger/97다56679.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C97Da56679

namespace I1

/-!
## 쟁점 97다56679-1 — 검증용(사후 검증)

법원의 결론: 변제의 효과는 제3채무자에게 송달된 때 생긴다
[s9] 원문: "전부명령에 의한 채무변제의 효과는 전부명령이 제3채무자에게 송달된 때에 발생한다고 할 것이므로"

**미증명** (no_facts): 전부명령이 제3채무자에게 송달된 날짜가 판결문에 없다. FromService는 송달일 d를 요구한다. 송달·확정·채권의 상태는 모두 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고는 1994. 10. 8. 위 소송사건의 제1심 가집행선고부 판결에 기하여" -/
  f1 : w.ordered = some 19941008
  /-- [s8] 원문: "위 전부명령이 위 소외인에게 송달되어" -/
  f2 : w.thirdServed = some true
  /-- [s8] 원문: "그 무렵 확정된 사실" -/
  f3 : w.final = some true
  /-- [s8] 원문: "피고의 소외인에 대한 임차보증금 8,500만 원의 반환채권에 대하여" -/
  f4 : w.claim = some .present ∨ w.claim = some .conditional
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.rectified = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ServedThird w ∧ Settled w ∧ ClaimFit w := by
  refine ⟨Or.inr ⟨hf.f5, hf.f2⟩, Or.inl hf.f3, ?_⟩
  rcases hf.f4 with h | h
  · exact Or.inl h
  · exact Or.inr (Or.inl h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ordered := some 19941008
    thirdServed := some true
    final := some true
    claim := some .conditional }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C97Da56679

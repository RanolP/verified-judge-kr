import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2000-11-28 선고 99두5368 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-11-28_99두5368.md` (sha256 `bfcf5de9b143209b…`).
문장 대장: `docs/pit20/ledger/99두5368.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C99Du5368

namespace I1

/-!
## 쟁점 99두5368-1 — 보정용

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s9] 원문: "같은 취지의 원심 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: slot_machine
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "소득세법(1997. 12. 13. 법률 제5424호로 개정되기 전의 것) 제21조 제1항 제3호" -/
  f1 : w.era.isSome = true
  /-- [s9] 원문: "슬롯 머신을 이용한 사행행위에 참가하여 얻은 재산상 이익" -/
  f2 : w.payment = some (.gamblingGain .slotMachine)

theorem holding (w : World) (hf : Findings w) : GamblingGain w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    era := some .y2001
    payment := some (.gamblingGain .slotMachine) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.IncomeClass.Cases.C99Du5368

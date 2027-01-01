import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2026-01-08 선고 2025다211537 (손해배상청구의소·손해배상청구의소[불법행위에 기한 손해배상채권의 장기소멸시효 기산점이 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2026-01-08_2025다211537_211538.md` (sha256 `341df1570eddc65f…`).
문장 대장: `docs/tort766/ledger/2025다211537.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2025Da211537

namespace I1

/-!
## 쟁점 2025다211537-1 — 검증용(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s44] 원문: "앞서 본 원심판단은 수긍할 수 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "피고들은 민법 제756조에 따라 원고들의 손해를 배상해야 한다고 주장하는 이 사건 소송을 제기하였다" -/
  f1 : w.basis = .tort
  /-- [s38] 원문: "원고들은 2021. 10. 13. 피고들을 상대로" -/
  f2 : w.claimDate = some 20211013

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s52] 원문: "원고들의 손해는 이 사건 증권예탁증권 인수대금을 지급한 날인 2011. 1. 17.에 곧바로, 그리고 현실적으로 발생하였다고 봄이 타당하고" -/
  a1 : w.tortOn 20110117
  /-- [s57] 원문: "피고들이 시효 완성 전에 원고들의 권리행사나 시효중단을 불가능 또는 현저히 곤란하게 하였거나 그러한 조치가 불필요하다고 믿게 하는 행동을 하였다고 보기 어렵고" -/
  a2 : ¬ w.obstructed
  /-- [s57] 원문: "객관적으로 원고들이 권리를 행사할 수 없는 장애사유가 있었다고 보이지는 않는다" -/
  a3 : ∀ d, ¬ w.barLiftedOn d
  /-- [s58] 원문: "시효 완성 후에 피고들이 시효를 원용하지 아니할 것 같은 태도를 보여 원고들로 하여금 그와 같이 신뢰하게 하였다는 등의 특별한 사정이 있다고 보기도 어려우므로" -/
  a4 : ∀ d, ¬ w.trustGivenOn d

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lapsed w ∧ ¬ w.obstructed ∧ (∀ d, ¬ w.barLiftedOn d) ∧ ∀ d, ¬ w.trustGivenOn d := by
  refine ⟨lapsed_of_long w (long_lapsed_of_ten w 20110117 20211013 hf.f1 ha.a1 hf.f2 (by decide)), ha.a2, ha.a3, ha.a4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20211013
    tortOn := fun d => d = 20110117 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2025다211537-2 — 검증용(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s59] 원문: "앞서 본 원심판단은 수긍할 수 있고"

**미증명** (rule_gap): 이 쟁점에서 법원이 판단한 것은 시효 항변이 권리남용이 아니라는 것(재항변의 배척)이다. 허용 목표 가운데 재항변 배척을 말하는 것은 LateAfterRelief w뿐인데, 이는 장애 해소·신뢰 부여일이 있고 그로부터 3년을 넘겨 행사한 경우여서 그런 사정 자체가 없다고 본 이 사안과 맞지 않는다. 시효기간의 경과(Lapsed w)는 쟁점 1에서 증명했고 여기서 같은 전제로 되풀이하지 않았다. 권리남용의 네 유형 가운데 '이행 거절이 현저히 부당·불공평'(grosslyUnfair)이 없다는 구절은 따로 없어 ¬ DefenseBarred w 전체도 끌어낼 수 없다(s58의 '권리남용으로서 허용될 수 없다고 할 수 없다'는 결론 자체다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고 △△은행 주식회사" -/
  f1 : w.debtor = .privateParty

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s57] 원문: "피고들이 시효 완성 전에 원고들의 권리행사나 시효중단을 불가능 또는 현저히 곤란하게 하였거나 그러한 조치가 불필요하다고 믿게 하는 행동을 하였다고 보기 어렵고" -/
  a1 : ¬ w.obstructed
  /-- [s57] 원문: "객관적으로 원고들이 권리를 행사할 수 없는 장애사유가 있었다고 보이지는 않는다" -/
  a2 : ∀ d, ¬ w.barLiftedOn d
  /-- [s58] 원문: "시효 완성 후에 피고들이 시효를 원용하지 아니할 것 같은 태도를 보여 원고들로 하여금 그와 같이 신뢰하게 하였다는 등의 특별한 사정이 있다고 보기도 어려우므로" -/
  a3 : ∀ d, ¬ w.trustGivenOn d

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ w.obstructed ∧ ∀ d, ReliefOn w d → w.forcedLabor = true := by
  refine ⟨ha.a1, fun d h => ?_⟩
  rcases h with h | h | ⟨hs, _⟩ | h
  · exact absurd h (ha.a2 d)
  · exact absurd h (ha.a3 d)
  · rw [hf.f1] at hs; cases hs
  · cases h with
    | retrial hd _ _ _ _ => exact absurd hf.f1 hd
    | hansen hs _ => rw [hf.f1] at hs; cases hs
    | forcedLabor h _ => exact h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .privateParty }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2025Da211537

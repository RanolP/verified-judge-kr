import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1981-01-13 선고 80다1713 (손해배상)

원문: precedent-kr `민사/대법원/대법원_1981-01-13_80다1713.md` (sha256 `5e44755695dac4da…`).
문장 대장: `docs/tort766/ledger/80다1713.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C80Da1713

namespace I2

/-!
## 쟁점 80다1713-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s18] 원문: "피고의 소멸시효 항변을 배척한 조치는 정당하다고 수긍되며"

**미증명** (no_facts): 판결문에 소 제기일(권리행사일, claimDate)을 말하는 구절이 없다. 제1심에서 청구했다가 1979. 7. 10. 변론기일에 일실수익 청구를 취하했다는 문장은 있으나 소를 낸 날은 적혀 있지 않다. 법원은 안 날(1976. 6. 22.)만 판단해 피고의 시효 항변을 배척한 원심을 수긍했다. claimDate가 없어 ¬ ShortLapsed w를 끌어낼 수 없다. 안 날이 1976. 6. 22.보다 앞서지 않는다는 판단에서 1979. 6. 22.까지는 단기 기간이 지나지 않았다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 피고의 불법행위를 원인으로 제1심에서 일실수익 손해 금 16,355,077원, 위자료 금 10,000,000원, 합계 금 26,355,077원을 청구하였다가" -/
  f1 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "1976.6.22 대법원 (75다482 판결)에서 원고승소로 확정된 때에 비로소 그 손해를 알았다고 인정하여" -/
  a1 : ∀ k, w.knewOn k → 19760622 ≤ k
  /-- [s18] 원문: "1976.6.22 대법원 (75다482 판결)에서 원고승소로 확정된 때에 비로소 그 손해를 알았다고 인정하여" -/
  a2 : w.knewOn 19760622

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ c, c ≤ 19790622 → ¬ ShortRunOut w c := by
  intro c hc ⟨_, k, hk, hlt⟩
  have h : c ≤ addYears k 3 := le_addYears_of_le (ha.a1 k hk) (show c ≤ addYears 19760622 3 from hc)
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 19760622 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl⟩, ⟨?_, rfl⟩⟩
  intro k hk
  simp [model, World.base] at hk
  subst hk
  decide

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C80Da1713

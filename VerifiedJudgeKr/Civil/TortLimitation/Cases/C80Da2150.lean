import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1981-07-07 선고 80다2150 (위자료등)

원문: precedent-kr `민사/대법원/대법원_1981-07-07_80다2150.md` (sha256 `2c70aed61c72dd87…`).
문장 대장: `docs/tort766/ledger/80다2150.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C80Da2150

namespace I1

/-!
## 쟁점 80다2150-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s11] 원문: "비로소 그 악화된 증상에 따른 손해를 알았다고 판단한 원심의 조치는 수긍할 수 있고"

**미증명** (no_facts): 판결문에 소 제기일(권리행사일, claimDate)을 말하는 구절이 없다. 법원은 확대손해를 안 날(1979. 2. 21.)만 판단했다. 청구원인이 불법행위라는 것을 직접 말하는 인정사실 구절도 없다(법리 문장뿐). claimDate가 없어 ¬ ShortLapsed w를 끌어낼 수 없다. 안 날이 1979. 2. 21.보다 앞서지 않는다는 판단에서 1982. 2. 21.까지는 단기 기간이 지나지 않았다는 것만 부분 증명했다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "고관절 운동제한이 영구적으로 악화된 것으로 판명된 1979.2.21 비로소 그 악화된 증상에 따른 손해를 알았다고 판단한 원심의 조치는 수긍할 수 있고" -/
  a1 : ∀ k, w.knewOn k → 19790221 ≤ k
  /-- [s11] 원문: "고관절 운동제한이 영구적으로 악화된 것으로 판명된 1979.2.21 비로소 그 악화된 증상에 따른 손해를 알았다고 판단한 원심의 조치는 수긍할 수 있고" -/
  a2 : w.knewOn 19790221

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (ha : Assessments w) : ∀ c, c ≤ 19820221 → ¬ ShortRunOut w c := by
  intro c hc ⟨_, k, hk, hlt⟩
  have h : c ≤ addYears k 3 := le_addYears_of_le (ha.a1 k hk) (show c ≤ addYears 19790221 3 from hc)
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 19790221 }

theorem consistent : Assessments model := by
  refine ⟨?_, rfl⟩
  intro k hk
  simp [model, World.base] at hk
  subst hk
  decide

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C80Da2150

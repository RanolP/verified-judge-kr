import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1985-04-09 선고 84다552 (손해배상)

원문: precedent-kr `민사/대법원/대법원_1985-04-09_84다552.md` (sha256 `bf08cd96ae54d552…`).
문장 대장: `docs/tort766/ledger/84다552.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C84Da552

namespace I2

/-!
## 쟁점 84다552-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s22] 원문: "그때부터 시효가 진행된다 할 것이므로 이와 같은 취지의 원심판결은 정당하고"

**미증명** (no_facts): 판결문에 본건 소송을 제기한 날(claimDate)을 말하는 구절이 없다(전 소송이 대법원에 계속 중일 때 제기되었다고만 한다). 법원은 새로운 손해를 안 날(1982. 9. 20.)만 판단했다. 청구원인이 불법행위라는 것을 직접 말하는 인정사실 구절도 없다. claimDate가 없어 ¬ ShortLapsed w를 끌어낼 수 없다. 안 날이 1982. 9. 20.보다 앞서지 않는다는 판단에서 1985. 9. 20.까지는 단기 기간이 지나지 않았다는 것만 부분 증명했다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "예견할 수 없었던 새로운 손해로서 재입원시인 1982.9.20에 비로서 이를 알게 되었다 할 것이고 그때부터 시효가 진행된다 할 것이므로" -/
  a1 : ∀ k, w.knewOn k → 19820920 ≤ k
  /-- [s22] 원문: "예견할 수 없었던 새로운 손해로서 재입원시인 1982.9.20에 비로서 이를 알게 되었다 할 것이고 그때부터 시효가 진행된다 할 것이므로" -/
  a2 : w.knewOn 19820920

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (ha : Assessments w) : ∀ c, c ≤ 19850920 → ¬ ShortRunOut w c := by
  intro c hc ⟨_, k, hk, hlt⟩
  have h : c ≤ addYears k 3 := le_addYears_of_le (ha.a1 k hk) (show c ≤ addYears 19820920 3 from hc)
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 19820920 }

theorem consistent : Assessments model := by
  refine ⟨?_, rfl⟩
  intro k hk
  simp [model, World.base] at hk
  subst hk
  decide

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C84Da552

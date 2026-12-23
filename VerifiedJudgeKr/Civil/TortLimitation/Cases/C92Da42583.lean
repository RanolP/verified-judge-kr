import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1992-12-08 선고 92다42583 (손해배상(자))

원문: precedent-kr `민사/대법원/대법원_1992-12-08_92다42583.md` (sha256 `10a5693bfd6cadb8…`).
문장 대장: `docs/tort766/ledger/92다42583.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C92Da42583

namespace I1

/-!
## 쟁점 92다42583-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s11] 원문: "원심이 같은 취지에서 이 부분에 대한 원고들의 손해배상청구권이 소멸시효에 걸렸다고 판단하였음은 옳고"

**미증명** (no_facts): Lapsed w에는 권리행사일(w.claimDate)이 필요한데 판결문에 소 제기일 등 권리를 행사한 날을 적은 문장이 없다. 이 사건 청구가 불법행위에 기한 것이라는 점(w.basis)도 일반 법리 문장(s10) 말고는 인정사실 구절이 없어 옮기지 않았다. 안 날(1986. 9. 28.)부터 3년의 말일이 1989. 9. 28.이라는 것만 부분 증명했다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "사고 당시인 1986.9.28.에 그 손해와 가해자를 알았다 할 것이므로" -/
  a1 : w.knewOn 19860928

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (ha : Assessments w) : ∃ k, w.knewOn k ∧ addYears k 3 = 19890928 := by
  exact ⟨19860928, ha.a1, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 19860928 }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 92다42583-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s12] 원문: "그 부분에 대한 손해배상청구권의 소멸시효가 그 때부터 진행한다고 한 원심의 판단도 옳고"

**미증명** (no_facts): 판결문에 소 제기일(권리행사일, w.claimDate)을 말하는 구절이 없다. 법원은 비뇨기과적 후유증으로 인한 손해의 기산점(1987. 10. 24.경)만 판단했고 소 제기가 그로부터 3년 안이라는 사실은 적지 않았다. 그래서 ¬ ShortLapsed w를 끌어낼 수 없다. 1990. 10. 1.까지는 단기 기간이 지나지 않았다는 것만 부분 증명했다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "비뇨기과적 후유증이 1987.10.24.경에야 판명되었다면, 원고들은 그로 인한 손해를 그 때에 비로소 알게 되었다고 할 것이므로" -/
  a1 : ∀ k, w.knewOn k → 19871001 ≤ k
  /-- [s12] 원문: "비뇨기과적 후유증이 1987.10.24.경에야 판명되었다면, 원고들은 그로 인한 손해를 그 때에 비로소 알게 되었다고 할 것이므로" -/
  a2 : ∃ k, w.knewOn k ∧ 19871001 ≤ k ∧ k ≤ 19871031

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (ha : Assessments w) : ∀ c, c ≤ 19901001 → ¬ ShortRunOut w c := by
  intro c hc ⟨_, k, hk, hlt⟩
  have h : c ≤ addYears k 3 := Nat.le_trans hc (Nat.add_le_add_right (ha.a1 k hk) 30000)
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 19871024 }

theorem consistent : Assessments model := by
  refine ⟨?_, ⟨19871024, rfl, by decide, by decide⟩⟩
  intro k hk
  simp [model, World.base] at hk
  subst hk
  decide

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C92Da42583

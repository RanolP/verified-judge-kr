import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1981-11-24 선고 81다1071 (손해배상)

원문: precedent-kr `민사/대법원/대법원_1981-11-24_81다1071.md` (sha256 `1c8c3bf0ed44b0ff…`).
문장 대장: `docs/tort766/ledger/81다1071.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C81Da1071

namespace I1

/-!
## 쟁점 81다1071-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s11] 원문: "이와 같은 취지로 판단한 원심 조치는 정당하고"

**미증명** (no_facts): 판결문에 원고가 이 손해배상청구의 소를 제기한 날(claimDate)을 말하는 구절이 없다. 법원은 시효기간의 기산점(말소등기 청구소송의 국가 승소 확정일 1977. 7. 31.)만 판단했다. claimDate가 없어 ¬ Lapsed w를 끌어낼 수 없다. 기산점 판단에서 1980. 7. 31.까지는 단기 기간이, 1982. 7. 31.까지는 5년 기간이 지나지 않았다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고 국이 제기한 위 말소등기 청구소송" -/
  f1 : w.debtor = .state

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "원고의 손해배상청구권에 대한 소멸시효기간은 피고 국이 제기한 위 말소등기 청구소송이 피고 국 승소로 확정된 때로부터 개시된다고 보는 것이 타당하므로" -/
  a1 : ∀ k, w.knewOn k → 19770731 ≤ k
  /-- [s11] 원문: "원고의 손해배상청구권에 대한 소멸시효기간은 피고 국이 제기한 위 말소등기 청구소송이 피고 국 승소로 확정된 때로부터 개시된다고 보는 것이 타당하므로" -/
  a2 : ∀ t, w.tortOn t → 19770731 ≤ t

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : (∀ c, c ≤ 19800731 → ¬ ShortRunOut w c) ∧ (∀ c, c ≤ 19820731 → ¬ LongRunOut w c) := by
  refine ⟨?_, ?_⟩
  · intro c hc ⟨_, k, hk, hlt⟩
    have h : c ≤ addYears k 3 := le_addYears_of_le (ha.a1 k hk) (show c ≤ addYears 19770731 3 from hc)
    exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt h)
  · intro c hc ⟨_, t, ht, hlt⟩
    rw [longYears_of_public_debtor w (by simp [hf.f1])] at hlt
    have h : c ≤ addYears t 5 := le_addYears_of_le (ha.a2 t ht) (show c ≤ addYears 19770731 5 from hc)
    exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    knewOn := fun d => d = 19770731
    tortOn := fun d => d = 19770731 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl⟩, ⟨?_, ?_⟩⟩
  · intro k hk
    simp [model, World.base] at hk
    subst hk
    decide
  · intro t ht
    simp [model, World.base] at ht
    subst ht
    decide

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C81Da1071

import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1994-04-26 선고 93다59304 (손해배상(의))

원문: precedent-kr `민사/대법원/대법원_1994-04-26_93다59304.md` (sha256 `de6b138ff8a5d947…`).
문장 대장: `docs/tort766/ledger/93다59304.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C93Da59304

namespace I2

/-!
## 쟁점 93다59304-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s58] 원문: "피고들의 항변은 이유가 없는 것이라고 판단하였는바, 관계증거 및 기록과 관계법령의 규정내용에 비추어 볼 때, 원심의 위와 같은 인정판단은 정당한 것으로 수긍이 되고"

**미증명** (no_facts): 판결문에 법원이 인정한 소 제기일(w.claimDate)이 없다. '이 사건 소는 그 날로부터 3년이 경과하여 제기되었으니'(s58)는 피고들의 항변 내용이어서 인정사실로 쓸 수 없다. 그래서 ¬ ShortLapsed w를 끌어낼 수 없다. 안 날이 1988. 6. 17.보다 앞서지 않는다는 판단에서 1991. 6. 17.까지는 단기 기간이 지나지 않았다는 것만 부분 증명했다. 청구의 근거(w.basis)는 원심의 불법행위책임 인정(s33)이 과실 부분에서 파기되어 옮기지 않았다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s56] 원문: "인과관계가 있고 또 위 피고에게 과실이 있었음을 알았다고 할 수는 없다고 할 것이므로" -/
  a1 : ∀ k, w.knewOn k → 19880617 ≤ k

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (ha : Assessments w) : ∀ c, c ≤ 19910617 → ¬ ShortRunOut w c := by
  intro c hc ⟨_, k, hk, hlt⟩
  have h : c ≤ addYears k 3 := Nat.le_trans hc (Nat.add_le_add_right (ha.a1 k hk) 30000)
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 19900101 }

theorem consistent : Assessments model := by
  refine ⟨?_⟩
  intro k hk
  simp [model, World.base] at hk
  subst hk
  decide

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C93Da59304

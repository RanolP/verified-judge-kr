import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1989-09-26 선고 88다카32371 (정기예금반환)

원문: precedent-kr `민사/대법원/대법원_1989-09-26_88다카32371.md` (sha256 `51e41d2e53940cc6…`).
문장 대장: `docs/tort766/ledger/88다카32371.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C88DaKa32371

namespace I3

/-!
## 쟁점 88다카32371-3 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s31] 원문: "단기소멸시효가 진행되어야 한다는 피고의 항변을 배척한 것은 옳고"

**미증명** (no_facts): 판결문에 예비적 청구(손해배상청구)를 한 날, 곧 권리행사일(claimDate)을 말하는 구절이 없다. 법원은 안 날이 1987.7.7. 판결 이후라는 기산점만 판단했다. 그래서 ¬ ShortLapsed w를 끌어낼 수 없다. 1990.7.7.까지는 단기 기간이 지나지 않는다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고는 원고들에게 그 피용자인 위 김동겸의 예금계약을 가장한 사무집행상의 위법행위로 원고들이 입은 손해를 배상할 책임이 있다 하여 원고들의 예비적 청구를 인용하고 있는바" -/
  f1 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "1987.7.7. 선고 86다카1004 판결로 예금주들은 위 김동겸의 표시의사가 진의 아닌 것을 알 수 있었다고 하여 예금계약의 성립을 인정한 하급심판결들을 파기하기에 이른 것이므로, 이와 같은 특수한 사정 아래에서는 원고들로서는 별다른 사정이 없는 한 당원의 위 파기환송판결이 있은 때로부터 비로소 위 김동겸의 행위에 대한 위법성 및 그로 인한 손해의 발생사실을 인식하게 되었다고 할 것이다" -/
  a1 : ∀ k, w.knewOn k → 19870707 ≤ k

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ c, c ≤ 19900707 → ¬ ShortRunOut w c := by
  intro c hc ⟨_, k, hk, hlt⟩
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt (Nat.le_trans hc (Nat.add_le_add_right (ha.a1 k hk) 30000)))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 19870707 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.TortLimitation.Cases.C88DaKa32371

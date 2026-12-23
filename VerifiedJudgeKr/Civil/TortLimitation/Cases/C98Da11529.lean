import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1999-11-23 선고 98다11529 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1999-11-23_98다11529.md` (sha256 `af7f0732fbb83d37…`).
문장 대장: `docs/tort766/ledger/98다11529.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C98Da11529

namespace I3

/-!
## 쟁점 98다11529-3 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s29] 원문: "피고의 시효항변을 배척하였는바, 위 원고들로서는 위 물막이공사가 끝날 때까지는 허가어업의 침해로 인한 피해를 통일적으로 인식하기 어려웠다고 할 것이므로 원심의 이와 같은 판단은 정당하고"

**미증명** (no_facts): 판결문에 소 제기일(권리행사일)을 말하는 구절이 없다. 법원은 물막이공사가 끝난 1991. 12. 14.경까지는 손해를 인식하기 어려웠다는 판단만 했고, 그로부터 3년 안에 소가 제기되었다는 문장이 없어 ¬ ShortLapsed w를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "피고의 위와 같은 행위는 불법행위에 해당하는 것이다" -/
  f1 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s29] 원문: "적어도 방조제의 물막이공사가 끝난 1991. 12. 14.경에 이르러서야 피해가 어느 정도 확정되었다고 판단하여" -/
  a1 : ∀ k, w.knewOn k → 19911201 ≤ k

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ShortRunOut w 19941201 := by
  intro ⟨_, k, hk, h⟩
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h (le_addYears_of_le (ha.a1 k hk) (by decide)))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 19911214 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl⟩, ⟨fun k hk => by rw [hk]; decide⟩⟩

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.TortLimitation.Cases.C98Da11529

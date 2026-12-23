import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2008-03-27 선고 2006다70929 (구상금등·손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2008-03-27_2006다70929.md` (sha256 `37ecc6a88e44f78d…`).
문장 대장: `docs/tort766/ledger/2006다70929.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2006Da70929

namespace I1

/-!
## 쟁점 2006다70929-1 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s93] 원문: "원심의 이러한 판단은 옳은 것으로 수긍이 가고"

**미증명** (no_facts): 반소 제기일(권리행사일)을 말하는 문장이 없다. 판결문은 '이 사건 반소제기시로부터 역산하여 5년이 되는 시점 전에 속하는 부분'이라고만 한다(s91). ① 내지 ③ 불법행위의 날짜(1987. 1. 9., 1987. 4. 1., 1998. 12.경)는 있으나 그것을 기산일로 삼는다는 판단 구절과 그로부터 5년이 지난 뒤 반소가 제기되었다는 구절이 없어 LongLapsed의 ∃ c를 채울 수 없다. 또 이 쟁점은 서로 별개인 불법행위 ①~③과 ④의 일부를 묶은 것(s94)이어서 World 하나로 옮기기 어렵다. 5년 기간이 적용된다는 점만 부분 증명했다. 검토에서 고침: 권리남용 주장을 배척한 구절(s97 '권리행사나 시효중단조치가 불가능하거나 현저히 장애를 받았다고 보기 어렵고')을 ¬ w.obstructed로 옮긴 판단 전제를 지웠다. obstructed는 '그런 조치가 불필요하다고 믿게 하는 행동'까지 포함하는 술어여서 그 부정은 구절보다 넓고, 구절이 답한 주장은 감시·통제로 청구가 사실상 불가능했다는 것(객관적 장애에 가까움)인데 '장애가 없었다'를 옮길 어휘(barLiftedOn의 부정 꼴)가 마땅하지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s75] 원문: "원고 산하의 안기부 소속 직원들이" -/
  f1 : w.debtor = .state
  /-- [s91] 원문: "각 불법행위로 인한 손해배상채권" -/
  f2 : w.basis = .tort

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : longYears w = 5 := by
  exact longYears_of_public_debtor w (by simp [hf.f1])

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006다70929-2 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s93] 원문: "원심의 이러한 판단은 옳은 것으로 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s75] 원문: "원고 산하의 안기부 소속 직원들이" -/
  f1 : w.debtor = .state

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s92] 원문: "위 ④의 불법행위 중 이 사건 반소제기시로부터 역산하여 5년이 되는 시점 이후에 속하는 부분에 관한 손해배상청구권" -/
  a1 : ∀ c t, w.claimDate = some c → w.tortOn t → c ≤ addYears t 5

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ LongLapsed w := by
  intro ⟨c, hc, _, t, ht, hlt⟩
  have h5 : longYears w = 5 := longYears_of_public_debtor w (by simp [hf.f1])
  rw [h5] at hlt
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt (ha.a1 c t hc ht))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2006Da70929

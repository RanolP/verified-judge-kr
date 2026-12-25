import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2008-06-12 선고 2007다36445 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2008-06-12_2007다36445.md` (sha256 `42e84343b817472c…`).
문장 대장: `docs/tort766/ledger/2007다36445.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2007Da36445

namespace I1

/-!
## 쟁점 2007다36445-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s94] 원문: "거기에 상고이유의 주장과 같은 손해배상청구권의 소멸시효 기산점에 관한 법리오해 등의 위법이 있다고 할 수 없다"

**미증명** (no_facts): 판결문에 이 사건 손해배상청구의 소 제기일(권리행사일)을 말하는 구절이 없다. ¬ LongLapsed w(또는 ¬ Lapsed w)는 w.claimDate가 있어야 증명된다. 대법원은 기산점(2004. 2. 27.)만 판단했고 시효기간 경과 여부의 계산은 판결문에 없다. 단기시효(안 날)에 관한 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s97] 원문: "이 사건 공동불법행위로 인한 원고의 손해" -/
  f1 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s91] 원문: "원고의 피고들에 대한 손해배상청구권의 소멸시효의 기산점은 위 말소등기청구의 패소 확정 시점인 2004. 2. 27.이라고 할 것이다" -/
  a1 : w.tortOn 20040227
  /-- [s91] 원문: "2004. 2. 27. 패소 확정되었음을 알 수 있는바, 이 때 비로소 원고의 이 사건 임야 소유권 상실이라는 손해의 결과발생이 현실화되었다고 볼 것이므로" -/
  a2 : ∀ t, w.tortOn t → 20040227 ≤ t

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ c, c ≤ addYears 20040227 (longYears w) → ¬ LongRunOut w c := by
  intro c hc ⟨_, t, ht, hlt⟩
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt (le_addYears_of_le (ha.a2 t ht) hc))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tortOn := fun d => d = 20040227 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2007Da36445

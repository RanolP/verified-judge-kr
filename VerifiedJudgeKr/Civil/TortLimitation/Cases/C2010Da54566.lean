import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2012-08-30 선고 2010다54566 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2012-08-30_2010다54566.md` (sha256 `ed1da232c27d2d19…`).
문장 대장: `docs/tort766/ledger/2010다54566.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2010Da54566

namespace I1

/-!
## 쟁점 2010다54566-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s16] 원문: "이와 달리 그 소멸시효의 기산점을 모나코 또는 진도가 에스엔통상 또는 네오코퍼레이션에게 물품을 공급한 때로 본 원심판결에는 민법 제766조 제2항의 소멸시효의 기산점에 관한 법리 등을 오해하여 판결에 영향을 미친 위법이 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고 산하 각 관할 세무서장" -/
  f1 : w.creditor = .state
  /-- [s10] 원문: "이 사건 소를 2006. 8. 31. 제기한 사실" -/
  f2 : w.claimDate = some 20060831

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "손해의 결과 발생이 현실화된 시점은 모나코의 경우에는 2004. 8. 30., 진도의 경우에는 2005. 2. 18.이라고 할 것이므로, 원고의 피고 국민은행 및 피고 우리은행에 대한 각 손해배상청구권의 소멸시효의 기산점 역시 위 각 판결 확정일이라고 보아야 한다" -/
  a1 : w.tortOn 20040830
  /-- [s15] 원문: "손해의 결과 발생이 현실화된 시점은 모나코의 경우에는 2004. 8. 30., 진도의 경우에는 2005. 2. 18.이라고 할 것이므로, 원고의 피고 국민은행 및 피고 우리은행에 대한 각 손해배상청구권의 소멸시효의 기산점 역시 위 각 판결 확정일이라고 보아야 한다" -/
  a2 : ∀ t, w.tortOn t → 20040830 ≤ t

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ LongLapsed w := by
  apply not_long_of_tort w 20060831 hf.f2
  intro t ht
  rw [longYears_of_public_creditor w (by simp [hf.f1])]
  exact Nat.le_trans (by decide) (Nat.add_le_add_right (ha.a2 t ht) 50000)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    creditor := .state
    claimDate := some 20060831
    tortOn := fun d => d = 20040830 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010다54566-2 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s16] 원문: "이와 달리 그 소멸시효의 기산점을 모나코 또는 진도가 에스엔통상 또는 네오코퍼레이션에게 물품을 공급한 때로 본 원심판결에는 민법 제766조 제2항의 소멸시효의 기산점에 관한 법리 등을 오해하여 판결에 영향을 미친 위법이 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고 산하 각 관할 세무서장" -/
  f1 : w.creditor = .state
  /-- [s10] 원문: "이 사건 소를 2006. 8. 31. 제기한 사실" -/
  f2 : w.claimDate = some 20060831

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "손해의 결과 발생이 현실화된 시점은 모나코의 경우에는 2004. 8. 30., 진도의 경우에는 2005. 2. 18.이라고 할 것이므로, 원고의 피고 국민은행 및 피고 우리은행에 대한 각 손해배상청구권의 소멸시효의 기산점 역시 위 각 판결 확정일이라고 보아야 한다" -/
  a1 : w.tortOn 20050218
  /-- [s15] 원문: "손해의 결과 발생이 현실화된 시점은 모나코의 경우에는 2004. 8. 30., 진도의 경우에는 2005. 2. 18.이라고 할 것이므로, 원고의 피고 국민은행 및 피고 우리은행에 대한 각 손해배상청구권의 소멸시효의 기산점 역시 위 각 판결 확정일이라고 보아야 한다" -/
  a2 : ∀ t, w.tortOn t → 20050218 ≤ t

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ LongLapsed w := by
  apply not_long_of_tort w 20060831 hf.f2
  intro t ht
  rw [longYears_of_public_creditor w (by simp [hf.f1])]
  exact Nat.le_trans (by decide) (Nat.add_le_add_right (ha.a2 t ht) 50000)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    creditor := .state
    claimDate := some 20060831
    tortOn := fun d => d = 20050218 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2010Da54566

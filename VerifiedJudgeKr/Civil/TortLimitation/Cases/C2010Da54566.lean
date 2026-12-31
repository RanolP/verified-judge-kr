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

이 판결이 스스로 세운 법리로 증명함: tax_loss_final
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 소를 2006. 8. 31. 제기한 사실" -/
  f2 : w.claimDate = some 20060831
  /-- [s10] 원문: "그에 대한 취소판결이 모나코에 대하여는 2004. 8. 30., 진도에 대하여는 2005. 2. 18. 각 확정되어 원고가 그 부가가치세를 부과 징수할 수 없게 된 사실" -/
  f3 : w.taxLostOn = some 20040830

theorem holding (w : World) (hf : Findings w) : LongInTime w := by
  refine ⟨20060831, hf.f2, not_longDone_of_unrealized (n := 20040830) (fun e he => .taxSuit _ hf.f3 he) ?_⟩
  exact Nat.le_trans (by decide : (20060831 : Nat) ≤ addYears 20040830 5) (Nat.add_le_add_left (Nat.mul_le_mul_right _ (five_le_longYears w)) _)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20060831
    taxLostOn := some 20040830 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010다54566-2 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s16] 원문: "이와 달리 그 소멸시효의 기산점을 모나코 또는 진도가 에스엔통상 또는 네오코퍼레이션에게 물품을 공급한 때로 본 원심판결에는 민법 제766조 제2항의 소멸시효의 기산점에 관한 법리 등을 오해하여 판결에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: tax_loss_final
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 소를 2006. 8. 31. 제기한 사실" -/
  f2 : w.claimDate = some 20060831
  /-- [s10] 원문: "그에 대한 취소판결이 모나코에 대하여는 2004. 8. 30., 진도에 대하여는 2005. 2. 18. 각 확정되어 원고가 그 부가가치세를 부과 징수할 수 없게 된 사실" -/
  f3 : w.taxLostOn = some 20050218

theorem holding (w : World) (hf : Findings w) : LongInTime w := by
  refine ⟨20060831, hf.f2, not_longDone_of_unrealized (n := 20050218) (fun e he => .taxSuit _ hf.f3 he) ?_⟩
  exact Nat.le_trans (by decide : (20060831 : Nat) ≤ addYears 20050218 5) (Nat.add_le_add_left (Nat.mul_le_mul_right _ (five_le_longYears w)) _)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20060831
    taxLostOn := some 20050218 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2010Da54566

import VerifiedJudgeKr.VAT.InputTax

/-! # 매입세액 규칙의 일반 성질 -/

namespace VJK.VAT.InputTax

theorem and2_false_left (x : Option Bool) : and2 (some false) x = some false := by
  cases x with
  | none => rfl
  | some b => cases b <;> rfl

theorem and2_false_right (a : Option Bool) : and2 a (some false) = some false := by
  cases a with
  | none => rfl
  | some b => cases b <;> rfl

theorem andAll_false_of_mem (xs : List (Option Bool)) (h : some false ∈ xs) : andAll xs = some false := by
  induction xs with
  | nil => cases h
  | cons x xs ih =>
    simp only [andAll, List.foldr] at *
    cases h with
    | head => exact and2_false_left _
    | tail _ h' =>
      have := ih h'
      simp only [andAll] at this
      rw [this]; exact and2_false_right x

/-- 가공 세금계산서의 매입세액은 어떤 경우에도 공제하지 않는다. -/
theorem no_supply_never (c : Bool) (f : Facts) (h : f.invoice = some (.defective .noSupply)) :
    judgeWith c f = .notDeductible := by
  simp only [judgeWith]
  rw [andAll_false_of_mem _ (by simp [invoiceOk, h])]; rfl

/-- 사업과 관련 없는 매입세액은 공제하지 않는다. -/
theorem unrelated_never (c : Bool) (f : Facts) (h : f.businessRelated = some false) :
    judgeWith c f = .notDeductible := by
  simp only [judgeWith]
  rw [andAll_false_of_mem _ (by simp [h])]; rfl

/-- 작성일자가 다른 과세기간이면 거래사실이 확인되어도 공제하지 않는다(2002두5771 전원합의체). -/
theorem other_period_never (f : Facts) (h : f.invoice = some (.defective (.falseDate false))) :
    calibrated f = .notDeductible := by
  simp only [calibrated, judgeWith]
  rw [andAll_false_of_mem _ (by simp [invoiceOk, h])]; rfl

/-- 신의칙 제한은 국내 과세거래에 미치지 않는다(2009두22317). -/
theorem domestic_no_chain_limit (c : Bool) (f : Facts) (h : f.zeroRated = false) :
    goodFaithChainOk c f = some true := by
  simp [goodFaithChainOk, h]

end VJK.VAT.InputTax

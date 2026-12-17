import VerifiedJudgeKr.Gift.LowHigh

/-! # 저가양수·고가양도 규칙의 일반 성질 -/

namespace VJK.Gift.LowHigh

/-- 2004년 전 비특수관계 거래는 어느 규칙으로도 과세되지 않는다(법 제7010호 부칙 제4조). -/
theorem unrelated_before_2004 (c : Bool) (f : Facts) (h : f.related = some false) (hd : f.date < 20040101) :
    judgeWith c f = .notTaxable := by
  simp [judgeWith, h, hd, toVerdict]

/-- 시가와 대가가 같으면 차액이 없어 문턱을 넘지 못한다. -/
theorem no_diff (date : Nat) (d : Direction) (x : Nat) : relatedThreshold date d x x = false := by
  cases d <;> simp [relatedThreshold, diff]

theorem no_diff_unrelated (d : Direction) (x : Nat) : unrelatedThreshold d x x = false := by
  cases d <;> simp [unrelatedThreshold, diff]

/-- 같은 1억 차액이라도 2003년에는 특수관계 문턱을 넘고 2004년부터는 시가의 30%에 못 미치면 넘지 못한다. -/
example : relatedThreshold 20031231 .lowPurchase 1000000000 900000000 = true := by decide
example : relatedThreshold 20040101 .lowPurchase 1000000000 900000000 = false := by decide

/-- 1997. 11. 9.까지 고가양도의 30%는 대가 기준: 시가 100, 대가 140이면 차액 40 ≥ 대가×30%(42)가 아니다. -/
example : relatedThreshold 19970601 .highSale 100 140 = false := by decide
example : relatedThreshold 19980101 .highSale 100 140 = true := by decide

end VJK.Gift.LowHigh

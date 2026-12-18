import VerifiedJudgeKr.LocalTax.Luxury

/-! # 사치성 재산 중과 규칙의 일반 성질 -/

namespace VJK.LocalTax.Luxury

/-- 2023. 3. 14. 이후 별장은 어느 규칙으로도 중과되지 않는다. -/
theorem villa_after_2023 (c : Bool) (f : Facts) (h : f.category = some .villa) (hd : 20230314 ≤ f.date)
    (hx : f.changeOfUse ≠ some true) : judgeWith c f = .notHeavy := by
  simp [judgeWith, changeExempt, hx, h, villaOk, hd, toVerdict]

/-- 용도변경 예외가 인정되면 calibrated는 범주와 시기에 관계없이 중과하지 않는다. -/
theorem change_calibrated (f : Facts) (h : f.changeOfUse = some true) : calibrated f = .notHeavy := by
  simp [calibrated, judgeWith, changeExempt, h, toVerdict]

/-- 공동주택은 2008년 전에는 가액과 관계없이 면적만으로 고급주택(2007두3480). -/
example : calibrated { date := 20070101, category := some .luxuryHouse, houseType := some .apartment, buildingArea := some 24600, value := some 1 } = .heavy := by decide
/-- 2021년부터 가액 문턱 9억. -/
example : houseValueLimit 20210101 = 900000000 := rfl

end VJK.LocalTax.Luxury

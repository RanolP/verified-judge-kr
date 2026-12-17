import VerifiedJudgeKr.VAT.ZeroRate

/-! # 영세율 규칙의 일반 성질 -/

namespace VJK.VAT.ZeroRate

/-- 수출 재화는 국외 반출이 요건이다. -/
example : literal { date := 20100101, category := some .exportGoods, leftCountry := some false } = .notZero := by decide
example : literal { date := 20100101, category := some .exportGoods, leftCountry := some true } = .zero := by decide

/-- 첨부서류 미제출: literal은 영세율 배제, calibrated는 영세율 유지. -/
example : literal { date := 20100101, category := some .exportGoods, leftCountry := some true, documents := some false } = .notZero := by decide
example : calibrated { date := 20100101, category := some .exportGoods, leftCountry := some true, documents := some false } = .zero := by decide

/-- 외화 획득 거래는 외화로 받아야 한다. -/
example : calibrated { date := 20100101, category := some .fxEarning, paidInFx := some false } = .notZero := by decide

/-- 업종 열거 요건은 2002년부터. -/
example : literal { date := 20010101, category := some .fxEarning, listed := some false } = .zero := by decide
example : literal { date := 20020101, category := some .fxEarning, listed := some false } = .notZero := by decide

end VJK.VAT.ZeroRate

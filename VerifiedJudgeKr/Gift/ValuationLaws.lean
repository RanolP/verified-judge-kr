import VerifiedJudgeKr.Gift.Valuation

/-! # 재산평가 규칙의 일반 성질 -/

namespace VJK.Gift.Valuation

/-- 시가가 있으면 보충적 평가는 위법하다. -/
example : literal { date := 20050101, method := .supplementary, marketExists := some true } = .unlawful := by decide
example : literal { date := 20050101, method := .supplementary, marketExists := some false } = .lawful := by decide

/-- 특수관계인 간 거래 등 비정상 거래가액은 시가가 아니다. -/
example : literal { date := 20050101, method := .sale, armsLength := some false } = .unlawful := by decide

/-- 평가기간 밖 가액: 1999~2004년 literal은 배제, calibrated는 허용. 2005년부터는 문언도 허용. -/
example : literal { date := 20050101, method := .sale, inPeriod := some false } = .lawful := by decide
example : literal { date := 20020101, method := .sale, inPeriod := some false } = .unlawful := by decide
example : calibrated { date := 20020101, method := .sale, inPeriod := some false } = .lawful := by decide

end VJK.Gift.Valuation

import VerifiedJudgeKr.PIT.CapitalAsset

/-! # 양도소득 과세대상 자산 규칙의 일반 성질 -/

namespace VJK.PIT.CapitalAsset

/-- 열거되지 않은 자산(신주인수권, 2020년 전 이축권 등)은 과세대상이 아니다. -/
example : literal { date := 20080101, asset := some .other } = .unlawful := by decide
/-- 상장주식: 1999년 전 비과세, 2001년부터 소액주주라도 장외 양도면 과세. -/
example : literal { date := 19980101, asset := some .listedShare, major := some true } = .unlawful := by decide
example : literal { date := 20020101, asset := some .listedShare, major := some false, offMarket := some true } = .lawful := by decide
example : literal { date := 20000601, asset := some .listedShare, major := some false, offMarket := some true } = .unlawful := by decide
/-- 비상장주식은 1991년부터, 파생상품은 2016년부터. -/
example : literal { date := 19900101, asset := some .unlistedShare } = .unlawful := by decide
example : literal { date := 20150101, asset := some .derivative } = .unlawful := by decide
example : literal { date := 20160101, asset := some .derivative } = .lawful := by decide
/-- 사업소득으로 보아야 하면 양도소득세 처분은 위법. -/
example : literal { date := 20050101, asset := some .landBuilding, business := some true } = .unlawful := by decide
/-- calibrated는 대주주 여부가 확정되지 않으면 판단 유보. -/
example : calibrated { date := 20050101, asset := some .listedShare } = .undetermined := by decide

end VJK.PIT.CapitalAsset

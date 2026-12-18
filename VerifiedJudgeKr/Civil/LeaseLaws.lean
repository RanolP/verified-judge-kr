import VerifiedJudgeKr.Civil.Lease

/-! # 주택임대차 규칙의 일반 성질 -/

namespace VJK.Civil.Lease

/-- 주민등록이 공시방법으로 유효하지 않으면 대항력이 없다. -/
example : literal { date := 20050101, kind := .opposability, registration := some false } = .unlawful := by decide
/-- 경매로 소멸하는 선순위 근저당보다 늦으면 경락인에게 대항하지 못한다. -/
example : literal { date := 20050101, kind := .opposability, beforeSenior := some false } = .unlawful := by decide
/-- 확정일자 우선변제는 1989. 12. 30. 전에는 없다. -/
example : literal { date := 19890101, kind := .priority, fixedDate := some true } = .unlawful := by decide
example : literal { date := 19900101, kind := .priority, fixedDate := some true } = .lawful := by decide
/-- 소액 기준: 담보물권 설정일 2009년 서울(과밀억제권역) 6천만 원 이하 → 소액. 2007년이면 4천만 원 기준이라 소액 아님. -/
example : literal { date := 20090101, kind := .small, region := some .seoul, deposit := some 60000000 } = .lawful := by decide
example : literal { date := 20070101, kind := .small, region := some .seoul, deposit := some 60000000 } = .unlawful := by decide
/-- 2014년 서울 9,500만 원 기준, 2023. 2. 21.부터 1억 6,500만 원. -/
example : literal { date := 20140101, kind := .small, region := some .seoul, deposit := some 95000000 } = .lawful := by decide
example : literal { date := 20230221, kind := .small, region := some .seoul, deposit := some 165000000 } = .lawful := by decide
example : literal { date := 20230220, kind := .small, region := some .seoul, deposit := some 165000000 } = .unlawful := by decide
/-- 1984. 1. 1. 전 담보물권에는 최우선변제가 없다. -/
example : literal { date := 19831231, kind := .small, region := some .seoul, deposit := some 1000000 } = .unlawful := by decide

end VJK.Civil.Lease

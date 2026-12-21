import VerifiedJudgeKr.CIT.Interest

/-!
# 지급이자 손금불산입 규칙의 성질

`decide`로 확인하는 구체 사례. 규칙이 조문 버전·날짜·금액을 실제로 계산하는지 보인다.
-/

namespace VJK.CIT.Interest

open Verdict

/-- 날짜 덧셈: 2003. 9. 2. + 60개월 = 2008. 9. 2., 연말 넘김. -/
example : addMonths 20030902 60 = 20080902 := by decide
example : addMonths 19991115 2 = 20000115 := by decide

/-- 특수관계인에 대한 업무무관 대여는 이자를 받아도 가지급금이다. -/
example : calibrated { date := 20101231, kind := some .loan, transaction := some .lending, relatedParty := some true, businessRelated := some false, interestCharged := some true } = lawful := by decide

/-- 업무와 관련된 대여는 아니다. -/
example : calibrated { date := 20101231, kind := some .loan, transaction := some .lending, businessRelated := some true } = unlawful := by decide

/-- 회수 지연: 문언은 대여가 아니라고 보고, 보정 규칙은 정당한 사유가 없으면 가지급금으로 본다. -/
example : literal { date := 20101231, kind := some .loan, transaction := some .delayedCollection, delayJustified := some false } = unlawful := by decide
example : calibrated { date := 20101231, kind := some .loan, transaction := some .delayedCollection, delayJustified := some false } = lawful := by decide
example : calibrated { date := 20101231, kind := some .loan, transaction := some .delayedCollection } = undetermined := by decide

/-- 담보 제공은 두 규칙 모두 가지급금이 아니다. -/
example : literal { date := 20101231, kind := some .loan, transaction := some .collateral } = unlawful := by decide
example : calibrated { date := 20101231, kind := some .loan, transaction := some .collateral } = unlawful := by decide

/-- 1991~1993 사업연도의 가지급금은 차입금 과다 법인(차입금 > 자기자본 × 2)에만 적용된다. -/
example : calibrated { date := 19921231, kind := some .loan, transaction := some .lending, businessRelated := some false, borrowings := some 100, equity := some 60 } = unlawful := by decide
example : calibrated { date := 19921231, kind := some .loan, transaction := some .lending, businessRelated := some false, borrowings := some 121, equity := some 60 } = lawful := by decide
example : calibrated { date := 19941231, kind := some .loan, transaction := some .lending, businessRelated := some false, borrowings := some 100, equity := some 60 } = lawful := by decide

/-- 유예기간(현행: 건축물 신축용 토지 5년) 안이면 업무무관 부동산이 아니고, 지나면 해당한다. -/
example : calibrated { date := 20071231, kind := some .realty, ground := some .unused, graceClass := some .buildingSite, acquireDate := some 20030902 } = unlawful := by decide
example : calibrated { date := 20081231, kind := some .realty, ground := some .unused, graceClass := some .buildingSite, acquireDate := some 20030902 } = lawful := by decide

/-- 그 밖의 부동산의 유예기간: 1999·2000 사업연도 1년, 2001 사업연도부터 2년(종전 기간이 이미 지났으면 종전대로). -/
example : calibrated { date := 20001231, kind := some .realty, ground := some .unused, acquireDate := some 19990701 } = lawful := by decide
example : calibrated { date := 20011231, kind := some .realty, ground := some .unused, acquireDate := some 20000701 } = unlawful := by decide
example : calibrated { date := 20011231, kind := some .realty, ground := some .unused, acquireDate := some 19990701 } = lawful := by decide

/-- 유예기간 중 사용하지 않고 양도하면 취득일부터 업무무관 부동산이다(1999 사업연도부터). -/
example : calibrated { date := 20051231, kind := some .realty, ground := some .unused, graceClass := some .buildingSite, acquireDate := some 20030902, disposedDate := some 20050601 } = lawful := by decide

/-- 사용 제한: 1995. 3. 30. 전에는 제한된 날부터 3년, 그 뒤에는 제한 기간에 한한다. -/
example : calibrated { date := 19931231, kind := some .realty, ground := some .unused, restriction := some .statute, restrictStart := some 19910601, restrictEnd := some 19920101 } = unlawful := by decide
example : calibrated { date := 19961231, kind := some .realty, ground := some .unused, restriction := some .statute, restrictStart := some 19910601, restrictEnd := some 19920101 } = lawful := by decide

/-- 행정작용에 의한 제한은 보정 규칙만 인정한다. -/
example : literal { date := 19901231, kind := some .realty, ground := some .unused, restriction := some .administrative } = lawful := by decide
example : calibrated { date := 19901231, kind := some .realty, ground := some .unused, restriction := some .administrative } = unlawful := by decide

/-- 사업연도 종료일까지 취득하지 않은 부동산은 대상이 아니다. -/
example : literal { date := 19911231, kind := some .realty, ground := some .unused, acquireDate := some 19960509 } = unlawful := by decide

/-- 매매용 부동산(1998 사업연도까지): 3개 사업연도 부동산매출액이 총수입의 50%를 넘는 법인은 취득 후 2년까지 제외. -/
example : calibrated { date := 19951231, kind := some .realty, ground := some .trading, realtySales3y := some 60, totalRevenue3y := some 100, acquireDate := some 19940701 } = unlawful := by decide
example : calibrated { date := 19951231, kind := some .realty, ground := some .trading, realtySales3y := some 60, totalRevenue3y := some 100, acquireDate := some 19930701 } = lawful := by decide
example : calibrated { date := 19951231, kind := some .realty, ground := some .trading, realtySales3y := some 50, totalRevenue3y := some 100, acquireDate := some 19940701 } = lawful := by decide

/-- 구 법의 타법인 주식·용도 부동산 규정은 1999 사업연도부터 없다. -/
example : calibrated { date := 19991231, kind := some .share } = unlawful := by decide
example : calibrated { date := 19981231, kind := some .share } = lawful := by decide
example : calibrated { date := 19991231, kind := some .leverageRealty, listedUse := some true } = unlawful := by decide

/-- 금융회사가 불특정 다수인으로부터 조달한 자금은 차입금이 아니다. -/
example : calibrated { date := 20101231, kind := some .borrowing, financialInstitution := some true, fromPublic := some true } = unlawful := by decide

/-- 두 규칙은 가지급금의 '업무 관련' 판단과 담보 제공에서 갈리지 않는다. -/
theorem collateral_same (d : Nat) (r b : Option Bool) :
    literal { date := d, kind := some .loan, transaction := some .collateral, relatedParty := r, businessRelated := b }
    = calibrated { date := d, kind := some .loan, transaction := some .collateral, relatedParty := r, businessRelated := b } := by
  simp [literal, calibrated, judgeWith, judgeLoan]

end VJK.CIT.Interest

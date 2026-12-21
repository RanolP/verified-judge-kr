import VerifiedJudgeKr.NTS.Correction

/-! # 납세의무의 성립·확정과 경정의 효력 규칙의 일반 성질 -/

namespace VJK.NTS.Correction

/-- 쟁점 유형이 없으면 판단 유보. -/
example : calibrated { date := 20100101 } = .undetermined := by decide

/-! ## 성립시기(제21조) -/

/-- 과세기간 종료일에 시행된 법령은 그 과세기간분에 적용된다. 종료 뒤 시행된 법령은 적용되지 않는다. -/
example : literal { date := 20000101, dispute := some .lawApplies, tax := some .corp, periodEnd := some 19961231, ref := some 19961231 } = .lawful := by decide
example : calibrated { date := 20000101, dispute := some .lawApplies, tax := some .corp, periodEnd := some 19961231, ref := some 19970101 } = .unlawful := by decide
/-- 상속세는 상속개시일이 기준이다. -/
example : calibrated { date := 20000101, dispute := some .lawApplies, tax := some .govAssessed, eventDate := some 19970315, ref := some 19970101 } = .lawful := by decide
example : calibrated { date := 20000101, dispute := some .lawApplies, tax := some .govAssessed, eventDate := some 19961215, ref := some 19970101 } = .unlawful := by decide
/-- 원천징수는 지급하는 때 성립한다. 지급이 없으면 성립하지 않는다. -/
example : accrual true { date := 20000101, tax := some .withholding, payDate := some 19970510 } = .at 19970510 := by decide
example : calibrated { date := 20000101, dispute := some .needsAccrual, tax := some .withholding, paid := some false } = .unlawful := by decide
/-- 소득금액변동통지에 의한 원천징수: 통지서를 받은 날 성립·확정. 통지가 없거나 철회되면 징수처분은 위법. -/
example : fixing true { date := 20030602, tax := some .withholding, deemedNotice := some true, noticeDate := some 20010404 } = .at 20010404 := by decide
example : literal { date := 20030602, dispute := some .needsFixing, tax := some .withholding, deemedNotice := some true, noticeDate := some 20010404, noticeValid := some false } = .unlawful := by decide
/-- 소득 귀속자 본인의 소득세는 법인에 대한 통지와 무관하게 과세기간 종료로 성립한다. -/
example : calibrated { date := 20020702, dispute := some .needsAccrual, tax := some .income, noticeValid := some false } = .lawful := by decide
/-- 과세기간이 끝나기 전의 처분이라고 다투어지면 날짜로 가른다. -/
example : calibrated { date := 20020702, dispute := some .needsAccrual, tax := some .income, periodEnd := some 20021231, ref := some 20020702 } = .unlawful := by decide
/-- 정리·회생절차 개시 전에 성립하고 신고되지 않은 조세채권은 실권. 개시 뒤 성립분, 법정납부기한이 개시 뒤인 것, 신고된 것은 유지. -/
example : calibrated { date := 19981215, dispute := some .insolvency, tax := some .withholding, payDate := some 19971231, ref := some 19980218, claimFiled := some false } = .unlawful := by decide
example : calibrated { date := 19981215, dispute := some .insolvency, tax := some .withholding, payDate := some 19980301, ref := some 19980218, claimFiled := some false } = .lawful := by decide
example : calibrated { date := 19981215, dispute := some .insolvency, tax := some .vat, periodEnd := some 19971231, legalDue := some 19980225, ref := some 19980218, claimFiled := some false } = .lawful := by decide
example : calibrated { date := 19981215, dispute := some .insolvency, tax := some .vat, periodEnd := some 19971231, ref := some 19980218, claimFiled := some true } = .lawful := by decide

/-! ## 확정(제22조, 구 시행령 제10조의2) -/

/-- 신고납세 세목의 범위는 시기에 따라 다르다: 법인세는 1980년부터, 소득세는 1996년부터 신고로 확정. -/
example : fixing true { date := 19790401, tax := some .corp, returnDate := some 19790331, assessDate := some 19790601 } = .at 19790601 := by decide
example : fixing true { date := 19810401, tax := some .corp, returnDate := some 19810331 } = .at 19810331 := by decide
example : fixing true { date := 19950601, tax := some .income, returnDate := some 19950531, assessDate := some 19950801 } = .at 19950801 := by decide
example : fixing true { date := 19960601, tax := some .income, returnDate := some 19960531 } = .at 19960531 := by decide
/-- 양도소득세: `calibrated`는 2000. 1. 1. 이후 양도분부터 신고로 확정(2003두8180), `literal`은 '소득세'로 보아 1996년부터. -/
example : fixing true { date := 19990601, tax := some .capitalGains, periodEnd := some 19981231, returnDate := some 19990531, assessDate := some 19990801 } = .at 19990801 := by decide
example : fixing false { date := 19990601, tax := some .capitalGains, periodEnd := some 19981231, returnDate := some 19990531, assessDate := some 19990801 } = .at 19990531 := by decide
/-- 상속세·증여세·가산세는 정부가 결정하는 때 확정된다(신고가 있어도). -/
example : fixing true { date := 20100101, tax := some .govAssessed, returned := some true, returnDate := some 20090101, assessDate := some 20090901 } = .at 20090901 := by decide
/-- 사업양수인의 제2차 납세의무: 양도일 이전에 확정된 세액만. 양도일 당일 확정분은 포함. -/
example : calibrated { date := 20080508, dispute := some .transferee, tax := some .vat, returnDate := some 20071115, ref := some 20071115 } = .lawful := by decide
example : calibrated { date := 20080508, dispute := some .transferee, tax := some .vat, returnDate := some 20071116, ref := some 20071115 } = .unlawful := by decide
example : calibrated { date := 20080508, dispute := some .transferee, tax := some .penalty, assessDate := some 20071205, ref := some 20071115 } = .unlawful := by decide
/-- 가산금의 확정시기는 `calibrated`만 안다. -/
example : literal { date := 20080508, dispute := some .transferee, tax := some .surcharge, eventDate := some 20080101, ref := some 20071115 } = .undetermined := by decide
/-- 확정 전의 징수처분·압류는 위법. -/
example : calibrated { date := 19900301, dispute := some .needsFixing, tax := some .govAssessed, assessDate := some 19900401, ref := some 19900301 } = .unlawful := by decide
example : calibrated { date := 19900501, dispute := some .needsFixing, tax := some .govAssessed, assessDate := some 19900401, ref := some 19900501 } = .lawful := by decide
/-- 신고세액 그대로의 고지는 징수처분. 무신고이거나 신고와 다른 세액의 고지는 과세처분. -/
example : calibrated { date := 20040903, dispute := some .noticeNature, tax := some .capitalGains, returned := some true, sameAsReturn := some true } = .lawful := by decide
example : calibrated { date := 20040903, dispute := some .noticeNature, tax := some .capitalGains, returned := some false } = .unlawful := by decide
example : calibrated { date := 20040903, dispute := some .noticeNature, tax := some .capitalGains, returned := some true, sameAsReturn := some false } = .unlawful := by decide
/-- 부과과세 시기의 양도소득세(1990년)는 신고가 있어도 고지가 과세처분이다. -/
example : calibrated { date := 19900903, dispute := some .noticeNature, tax := some .capitalGains, returned := some true, sameAsReturn := some true } = .unlawful := by decide
/-- 소득금액변동통지가 있는 원천징수: 징수처분 소송에서 납세의무를 다툴 수 없다(통지가 당연무효이면 다툴 수 있다). `literal`은 다툴 수 있다고 본다. -/
example : calibrated { date := 20070301, dispute := some .contestInCollection, tax := some .withholding, deemedNotice := some true } = .lawful := by decide
example : calibrated { date := 20070301, dispute := some .contestInCollection, tax := some .withholding, deemedNotice := some true, priorVoid := some true } = .unlawful := by decide
example : literal { date := 20070301, dispute := some .contestInCollection, tax := some .withholding, deemedNotice := some true } = .unlawful := by decide
/-- 통지 없이 지급으로 자동확정되는 원천징수는 징수처분 소송에서 다툴 수 있다. -/
example : calibrated { date := 20070301, dispute := some .contestInCollection, tax := some .withholding, deemedNotice := some false } = .unlawful := by decide
/-- 소득금액변동통지 취소: 법인이 받은 불이익한 통지만 다툴 수 있다. -/
example : calibrated { date := 20060420, dispute := some .incomeNotice, toCorp := some true } = .unlawful := by decide
example : calibrated { date := 20060420, dispute := some .incomeNotice, toCorp := some false } = .lawful := by decide
example : calibrated { date := 20060420, dispute := some .incomeNotice, toCorp := some true, plaintiffIsCorp := some false } = .lawful := by decide
example : calibrated { date := 20060420, dispute := some .incomeNotice, toCorp := some true, netIncrease := some false } = .lawful := by decide
example : literal { date := 20060420, dispute := some .incomeNotice, toCorp := some true } = .lawful := by decide

/-! ## 경정의 효력(구 제22조의2, 현행 제22조의3) -/

/-- 증액경정이 있으면 당초처분은 흡수되어 대상이 아니고 증액경정처분이 대상이다. 구 제22조의2 전후가 같다. -/
example : calibrated { date := 19950101, dispute := some .corrTarget, corr := some .increase, target := some .original } = .lawful := by decide
example : calibrated { date := 20070201, dispute := some .corrTarget, corr := some .increase, target := some .original } = .lawful := by decide
example : calibrated { date := 20070201, dispute := some .corrTarget, corr := some .increase, target := some .corrected } = .unlawful := by decide
/-- 문언(병존)으로는 당초처분이 남는다. 조문이 없던 때의 `literal`은 판단 유보. -/
example : literal { date := 20070201, dispute := some .corrTarget, corr := some .increase, target := some .original } = .unlawful := by decide
example : literal { date := 20021217, dispute := some .corrTarget, corr := some .increase, target := some .original } = .undetermined := by decide
example : literal { date := 20021218, dispute := some .corrTarget, corr := some .increase, target := some .original } = .unlawful := by decide
/-- 감액경정: 남은 당초분이 대상이고 감액경정처분은 대상이 아니다. -/
example : calibrated { date := 19950101, dispute := some .corrTarget, corr := some .decrease, target := some .corrected } = .lawful := by decide
example : calibrated { date := 19950101, dispute := some .corrTarget, corr := some .decrease, target := some .original } = .unlawful := by decide
/-- 납세의무 단위가 다른 처분은 각각 대상이다. -/
example : calibrated { date := 20080514, dispute := some .corrTarget, corr := some .separate, target := some .original } = .unlawful := by decide
/-- 증액경정처분 소송에서 당초분 위법사유를 주장할 수 있다. -/
example : calibrated { date := 20090514, dispute := some .corrGrounds, corr := some .increase } = .unlawful := by decide
example : literal { date := 20090514, dispute := some .corrGrounds, corr := some .increase } = .lawful := by decide
/-- 취소 범위: 구 제22조의2 전의 경정이면 당초 세액까지, 뒤의 경정이면 당초 세액이 닫혔는지에 따른다. -/
example : calibrated { date := 19990528, dispute := some .corrAmount, corr := some .increase, objectionExpired := some true } = .unlawful := by decide
example : calibrated { date := 20050610, dispute := some .corrAmount, corr := some .increase, objectionExpired := some true } = .lawful := by decide
example : calibrated { date := 20061205, dispute := some .corrAmount, corr := some .increase, claimExpired := some true } = .lawful := by decide
example : calibrated { date := 20061205, dispute := some .corrAmount, corr := some .increase, claimExpired := some false } = .unlawful := by decide
/-- 불복기간이 지났어도 경정청구기간이 남아 있으면 닫히지 않는다. -/
example : calibrated { date := 20090408, dispute := some .corrAmount, corr := some .increase, objectionExpired := some true, claimExpired := some false } = .unlawful := by decide
example : calibrated { date := 20090408, dispute := some .corrAmount, corr := some .increase } = .undetermined := by decide
example : literal { date := 20090408, dispute := some .corrAmount, corr := some .increase, claimExpired := some false } = .lawful := by decide

end VJK.NTS.Correction

import VerifiedJudgeKr.Gift.CapitalDeal

/-!
# 자본거래 등에 따른 이익의 증여: 조문 버전별 점검

`docs/gift38/versions.md`의 버전표가 규칙에 옮겨졌는지 날짜 경계에서 확인한다. 판례와 무관한 조문 단위 점검이다.
-/

namespace VJK.Gift.CapitalDeal.Laws
open Verdict

/-! ## 합병(제38조, 시행령 제28조): 1억원 → 3억원(2000. 1. 1.), 비율 30%, 대주주 1%·액면 3억원 -/
example : literal { date := 19991231, kind := .merger, gain := some 100000000 } = lawful := by decide
example : literal { date := 20000101, kind := .merger, gain := some 100000000 } = unlawful := by decide
example : literal { date := 20000101, kind := .merger, gain := some 300000000 } = lawful := by decide
example : literal { date := 20000101, kind := .merger, gain := some 100000000, ratioBp := some 3000 } = lawful := by decide
example : literal { date := 20000101, kind := .merger, gain := some 100000000, ratioBp := some 2999 } = unlawful := by decide
example : literal { date := 20200101, kind := .merger, holderBp := some 99, holderPar := some 299999999 } = unlawful := by decide
example : literal { date := 20200101, kind := .merger, holderBp := some 100 } = lawful := by decide
example : literal { date := 20200101, kind := .merger, holderBp := some 50, holderPar := some 300000000 } = lawful := by decide
example : literal { date := 20200101, kind := .merger, relation := some false } = unlawful := by decide
example : literal { date := 19961231, kind := .merger } = undetermined := by decide

/-! ## 증자(제39조, 시행령 제29조) -/
-- 실권주 재배정(①1가): 특수관계·기준금액 불요
example : literal { date := 20200101, kind := .capIncrease, sub := some .lowReallot, relation := some false, gain := some 1 } = lawful := by decide
-- 실권주 미배정(①1나): 특수관계 + 30% 또는 1억원(~2003)/3억원(2004~)
example : literal { date := 20031231, kind := .capIncrease, sub := some .lowNoReallot, gain := some 100000000 } = lawful := by decide
example : literal { date := 20040101, kind := .capIncrease, sub := some .lowNoReallot, gain := some 100000000 } = unlawful := by decide
example : literal { date := 20040101, kind := .capIncrease, sub := some .lowNoReallot, relation := some false } = unlawful := by decide
-- 직접배정(①1다): 2000년까지 특수관계 필요(구 시행령 제31조의2), 2001년부터 불요. 1997. 11. 10. 전에는 규정 없음
example : literal { date := 20001231, kind := .capIncrease, sub := some .lowDirect, relation := some false } = unlawful := by decide
example : literal { date := 20010101, kind := .capIncrease, sub := some .lowDirect, relation := some false } = lawful := by decide
example : literal { date := 19971109, kind := .capIncrease, sub := some .lowDirect } = undetermined := by decide
example : literal { date := 19971110, kind := .capIncrease, sub := some .highReallot } = lawful := by decide
-- 유사 이익(①3호): 2001. 1. 1. ~ 2015. 12. 31.
example : literal { date := 20001231, kind := .capIncrease, sub := some .similar } = undetermined := by decide
example : literal { date := 20151231, kind := .capIncrease, sub := some .similar } = lawful := by decide
example : literal { date := 20160101, kind := .capIncrease, sub := some .similar } = unlawful := by decide
-- 모집방법 배정 제외: 일반 모집은 두 규칙 모두, 간주모집은 calibrated만(2016. 2. 5. 전)
example : literal { date := 20050416, kind := .capIncrease, sub := some .lowDirect, issuerListed := some true, publicOffering := some true } = unlawful := by decide
example : literal { date := 20050416, kind := .capIncrease, sub := some .lowDirect, issuerListed := some true, deemed := some .yes } = lawful := by decide
example : calibrated { date := 20050416, kind := .capIncrease, sub := some .lowDirect, issuerListed := some true, deemed := some .yes } = unlawful := by decide
example : calibrated { date := 20160204, kind := .capIncrease, sub := some .lowDirect, issuerListed := some true, deemed := some .yes } = unlawful := by decide
example : calibrated { date := 20160205, kind := .capIncrease, sub := some .lowDirect, issuerListed := some true, deemed := some .yes } = lawful := by decide
example : calibrated { date := 20050416, kind := .capIncrease, sub := some .lowDirect, issuerListed := some false, deemed := some .yes } = lawful := by decide
-- 직접배정의 모집 제외는 2001년부터
example : literal { date := 20001231, kind := .capIncrease, sub := some .lowDirect, publicOffering := some true } = lawful := by decide
-- 전후 모두 영 이하: 문언은 2003. 1. 1.부터
example : literal { date := 20021231, kind := .capIncrease, sub := some .highReallot, before := some .neg, after := some .zero } = lawful := by decide
example : literal { date := 20030101, kind := .capIncrease, sub := some .highReallot, before := some .neg, after := some .zero } = unlawful := by decide
example : calibrated { date := 20021231, kind := .capIncrease, sub := some .highReallot, before := some .neg, after := some .zero } = unlawful := by decide

/-! ## 감자(제39조의2), 현물출자(제39조의3) -/
example : literal { date := 20031231, kind := .capReduction, sub := some .low, gain := some 100000000 } = lawful := by decide
example : literal { date := 20040101, kind := .capReduction, sub := some .low, gain := some 299999999, ratioBp := some 2999 } = unlawful := by decide
example : literal { date := 20031231, kind := .capReduction, sub := some .high } = undetermined := by decide
example : literal { date := 20031231, kind := .inKind, sub := some .low } = undetermined := by decide
example : literal { date := 20040101, kind := .inKind, sub := some .low, relation := some false, gain := some 1 } = lawful := by decide
example : literal { date := 20040101, kind := .inKind, sub := some .high, gain := some 299999999 } = unlawful := by decide
example : literal { date := 20040101, kind := .inKind, sub := some .high, before := some .neg, after := some .neg } = unlawful := by decide

/-! ## 특정법인(구 제41조 → 제45조의5) -/
-- 결손법인: 2002년까지 2년 이상 계속 결손, 2003년부터 결손금이 있으면
example : literal { date := 20021231, kind := .specificCorp, corp := some .loss, lossTwoYears := some false } = unlawful := by decide
example : literal { date := 20030101, kind := .specificCorp, corp := some .loss, lossTwoYears := some false, currentLoss := some true } = lawful := by decide
example : literal { date := 20030101, kind := .specificCorp, corp := some .loss, carryover := some false, currentLoss := some false } = unlawful := by decide
-- 지배주주 법인: 2014년부터 50%, 2020년부터 30%
example : literal { date := 20131231, kind := .specificCorp, corp := some .controlled, controlBp := some 6000 } = unlawful := by decide
example : literal { date := 20140101, kind := .specificCorp, corp := some .controlled, controlBp := some 5000 } = lawful := by decide
example : literal { date := 20191231, kind := .specificCorp, corp := some .controlled, controlBp := some 4000 } = unlawful := by decide
example : literal { date := 20200101, kind := .specificCorp, corp := some .controlled, controlBp := some 3000 } = lawful := by decide
example : literal { date := 20200101, kind := .specificCorp, corp := some .loss, controlBp := some 2999 } = unlawful := by decide
-- 1억원 기준: 2004. 1. 1.부터
example : literal { date := 20031231, kind := .specificCorp, gain := some 99999999 } = lawful := by decide
example : literal { date := 20040101, kind := .specificCorp, gain := some 99999999 } = unlawful := by decide
example : literal { date := 20040101, kind := .specificCorp, gain := some 100000000 } = lawful := by decide
-- 거래가액 × 지분 산정: calibrated는 2010년 전 증여분만 위법
example : calibrated { date := 20091231, kind := .specificCorp, method := some .transactionShare } = unlawful := by decide
example : calibrated { date := 20100101, kind := .specificCorp, method := some .transactionShare } = lawful := by decide
example : literal { date := 20091231, kind := .specificCorp, method := some .transactionShare } = lawful := by decide

/-! ## 상장 이익(제41조의3), 합병 상장 이익(제41조의5) -/
example : literal { date := 19991231, kind := .listing } = undetermined := by decide
example : literal { date := 20031231, kind := .listing, gain := some 300000000 } = unlawful := by decide
example : literal { date := 20040101, kind := .listing, gain := some 300000000 } = lawful := by decide
example : literal { date := 20060101, kind := .listing, acquire := some 20021231, listing := some 20051231 } = lawful := by decide
example : literal { date := 20060101, kind := .listing, acquire := some 20021231, listing := some 20060101 } = unlawful := by decide
example : literal { date := 20080101, kind := .listing, acquire := some 20030101, listing := some 20080101 } = lawful := by decide
example : literal { date := 20080102, kind := .listing, acquire := some 20030101, listing := some 20080102 } = unlawful := by decide
example : literal { date := 20021231, kind := .mergerListing } = undetermined := by decide
example : literal { date := 20070101, kind := .mergerListing, acquire := some 20031231, listing := some 20070101 } = unlawful := by decide
example : literal { date := 20070101, kind := .mergerListing, acquire := some 20040101, listing := some 20070101 } = lawful := by decide

/-! ## 재산사용·용역(제42조), 조직변경 등(제42조의2) -/
example : literal { date := 20031231, kind := .useService, sub := some .free } = undetermined := by decide
example : literal { date := 20151231, kind := .useService, sub := some .free, gain := some 9999999 } = lawful := by decide
example : literal { date := 20160101, kind := .useService, sub := some .free, gain := some 9999999 } = unlawful := by decide
example : literal { date := 20160101, kind := .useService, sub := some .low, ratioBp := some 2999 } = unlawful := by decide
example : literal { date := 20160101, kind := .useService, sub := some .low, ratioBp := some 3000 } = lawful := by decide
-- 특수관계가 없으면 정당한 사유가 없어야 한다
example : literal { date := 20160101, kind := .useService, sub := some .free, relation := some false, justCause := some true } = unlawful := by decide
example : literal { date := 20160101, kind := .useService, sub := some .free, relation := some false, justCause := some false } = lawful := by decide
example : literal { date := 20160101, kind := .reorg, gain := some 299999999, ratioBp := some 2999 } = unlawful := by decide
example : literal { date := 20160101, kind := .reorg, gain := some 300000000 } = lawful := by decide
-- 다른 조문의 산식을 유추한 산정은 두 규칙 모두 위법
example : literal { date := 20091231, kind := .useService, sub := some .free, method := some .otherProvision } = unlawful := by decide

/-! ## 조세회피 목적은 요건이 아니다 -/
example : calibrated { date := 20200101, kind := .merger, avoidance := some false } = lawful := by decide

/-! ## 포괄적 교환: calibrated는 제39조·제35조 적용을 위법으로 본다 -/
example : calibrated { date := 20071231, kind := .capIncrease, sub := some .lowDirect, shareExchange := some true } = unlawful := by decide
example : literal { date := 20071231, kind := .capIncrease, sub := some .lowDirect, shareExchange := some true } = lawful := by decide
example : calibrated { date := 20071231, kind := .reorg, shareExchange := some true } = lawful := by decide

end VJK.Gift.CapitalDeal.Laws

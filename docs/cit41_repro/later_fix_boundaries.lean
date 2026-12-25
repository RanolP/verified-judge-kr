/- 뒤 개정 고침의 경계 시험: 전날·당일·날짜 모름. `lake env lean docs/cit41_repro/later_fix_boundaries.lean` -/
import VerifiedJudgeKr.CIT.AssetCost.Rules
open VJK.CIT.AssetCost

def c (m : Method) (acq fy : Option Nat) : World :=
  { World.base with method := m, acqDate := acq, fiscalYearStart := fy }

-- 채무 출자전환 2006. 2. 9.
theorem swap_before : basis (c .qualifiedDebtSwap (some 20060208) none) = some .marketValue := by simp [basis, c, World.base]
theorem swap_on : basis (c .qualifiedDebtSwap (some 20060209) none) = some .swappedClaimBook := by simp [basis, c, World.base]
theorem swap_unknown : basis (c .qualifiedDebtSwap none none) = some unknownMeasure := by simp [basis, c, World.base]
-- 공익법인 기부자산 2011. 3. 31.
theorem donation_before : basis (c .publicInterestDonation (some 20110330) none) = some .marketValue := by simp [basis, c, World.base]
theorem donation_on : basis (c .publicInterestDonation (some 20110331) none) = some .donorBook := by simp [basis, c, World.base]
theorem donation_unknown : basis (c .publicInterestDonation none none) = some unknownMeasure := by simp [basis, c, World.base]
-- 외국자회사 주식: 인수일 2023. 1. 1. (사업연도 개시일은 보지 않는다)
theorem sub_before : basis (c .foreignSubsidiaryShare (some 20221231) none) = some .price := by simp [basis, c, World.base]
theorem sub_on : basis (c .foreignSubsidiaryShare (some 20230101) (some 20220701)) = some unknownMeasure := by simp [basis, c, World.base]
theorem sub_unknown : basis (c .foreignSubsidiaryShare none (some 20220701)) = some unknownMeasure := by simp [basis, c, World.base]
-- 무상할당 배출권: 날짜와 무관하게 0원
theorem permit_before : basis (c .emissionPermit (some 20141231) none) = some .zeroCost := by simp [basis, c, World.base]
theorem permit_on : basis (c .emissionPermit (some 20150101) none) = some .zeroCost := by simp [basis, c, World.base]
theorem permit_unknown : basis (c .emissionPermit none none) = some .zeroCost := by simp [basis, c, World.base]

/- 뒤 개정 고침의 경계 시험: 전날·당일·날짜 모름. `lake env lean docs/vat26_repro/later_fix_boundaries.lean` -/
import VerifiedJudgeKr.VAT.Exempt.Rules
open VJK.VAT.Exempt

def edu (a : Activity) (start supply : Option Nat) : World :=
  { World.base with activity := a, facilityLawApproval := some true, serviceStartDate := start, supplyDate := supply }
def st (a : Activity) (start supply : Option Nat) : World :=
  { World.base with activity := a, account := some .state, serviceStartDate := start, supplyDate := supply,
                    stateException := False }
def lease (contract : Option Nat) : World :=
  { st .buildingLease none (some 20080301) with contractDate := contract }
def coop (supply : Option Nat) : World :=
  { World.base with orgKind := some .ginsengGrowersCoop, supplyDate := supply }

-- 무도학원 2011. 7. 1. (개시일 기준)
theorem dance_before : EducationExempt (edu .danceSchool (some 20110630) (some 20110801)) := by
  simp [EducationExempt, ServiceStartedBefore, edu, World.base]
theorem dance_on : ¬ EducationExempt (edu .danceSchool (some 20110701) (some 20110801)) := by
  simp [EducationExempt, ServiceStartedBefore, edu, World.base]
theorem dance_unknown : EducationExempt (edu .danceSchool none (some 20110801)) ↔ unknownStartBeforeAt 20110701 := by
  simp [EducationExempt, ServiceStartedBefore, edu, World.base]
-- 자동차운전학원 2012. 7. 1.
theorem driving_before : EducationExempt (edu .drivingSchool (some 20120630) (some 20120801)) := by
  simp [EducationExempt, ServiceStartedBefore, edu, World.base]
theorem driving_on : ¬ EducationExempt (edu .drivingSchool (some 20120701) (some 20120801)) := by
  simp [EducationExempt, ServiceStartedBefore, edu, World.base]
theorem driving_unknown : EducationExempt (edu .drivingSchool none (some 20120801)) ↔ unknownStartBeforeAt 20120701 := by
  simp [EducationExempt, ServiceStartedBefore, edu, World.base]
-- 국가의 미용 성형·동물 진료 2011. 7. 1.
theorem cosmetic_before : GovernmentSupply (st .cosmeticSurgery (some 20110630) (some 20110801)) := by
  simp [GovernmentSupply, ServiceStartedBefore, st, World.base]
theorem cosmetic_on : ¬ GovernmentSupply (st .cosmeticSurgery (some 20110701) (some 20110801)) := by
  simp [GovernmentSupply, ServiceStartedBefore, st, World.base]
theorem cosmetic_unknown : GovernmentSupply (st .cosmeticSurgery none (some 20110801)) ↔ unknownStartBeforeAt 20110701 := by
  simp [GovernmentSupply, ServiceStartedBefore, st, World.base]
theorem animal_before : GovernmentSupply (st .taxableAnimalCare (some 20110630) (some 20110801)) := by
  simp [GovernmentSupply, ServiceStartedBefore, st, World.base]
theorem animal_on : ¬ GovernmentSupply (st .taxableAnimalCare (some 20110701) (some 20110801)) := by
  simp [GovernmentSupply, ServiceStartedBefore, st, World.base]
theorem animal_unknown : GovernmentSupply (st .taxableAnimalCare none (some 20110801)) ↔ unknownStartBeforeAt 20110701 := by
  simp [GovernmentSupply, ServiceStartedBefore, st, World.base]
-- 국가의 부동산임대: 계약 체결일 2007. 1. 1.
theorem lease_before : GovernmentSupply (lease (some 20061231)) := by
  simp [GovernmentSupply, SuppliedBefore, ContractedBefore, lease, st, World.base]
theorem lease_on : ¬ GovernmentSupply (lease (some 20070101)) := by
  simp [GovernmentSupply, SuppliedBefore, ContractedBefore, lease, st, World.base]
theorem lease_unknown : GovernmentSupply (lease none) ↔ unknownContractBefore 20070101 := by
  simp [GovernmentSupply, SuppliedBefore, ContractedBefore, lease, st, World.base]
-- 인삼경작조합 1989. 1. 1.
theorem coop_before : ListedGovAgent (coop (some 19881231)) := by
  simp [ListedGovAgent, SuppliedBefore, coop, World.base]
theorem coop_on : ¬ ListedGovAgent (coop (some 19890101)) := by
  simp [ListedGovAgent, SuppliedBefore, coop, World.base]
theorem coop_unknown : ListedGovAgent (coop none) ↔ ¬ unknownBefore 19790101 ∧ unknownBefore 19890101 := by
  simp [ListedGovAgent, SuppliedBefore, coop, World.base]
-- 인삼경작조합 하한 1979. 1. 1. (대통령령 제9233호 부칙)
theorem coop_floor_before : ¬ ListedGovAgent (coop (some 19781231)) := by
  simp [ListedGovAgent, SuppliedBefore, coop, World.base]
theorem coop_floor_on : ListedGovAgent (coop (some 19790101)) := by
  simp [ListedGovAgent, SuppliedBefore, coop, World.base]

-- 고치기 전(ebc1a4b1): 개시일 미상, 공급일이 기준일 뒤인데 결론이 선다. 고친 뒤에는 컴파일되지 않는다.
import VerifiedJudgeKr.VAT.Exempt.Rules
open VJK VJK.VAT.Exempt

def b : World := { World.base with supplyDate := some 19990301 }
def a : World := { World.base with supplyDate := some 20020301 }
def tech : World := { b with activity := .facilityInspection, highTechApplied := True }
def foreign : World := { b with activity := .technicalService, foreignTechCorporation := true, scienceMinisterApproval := true }
def indiv : World := { b with activity := .engineeringDesign, supplierForm := some .individual, orderedDirectly := true, suppliesMain := false }
def qual : World := { b with activity := .engineeringDesign, technicalQualification := some true }
def core : World := { a with activity := .insuranceInvestigation, providedToInsurer := some true }
def perf : World := { a with supplierForm := some .individual, independentCapacity := True, employsWorkers := some false, payPerResult := true }

theorem n1 : ¬ TechServiceExempt tech := by
  rintro ⟨_, _, d, h, l⟩; cases (Option.some.inj h : (19990301 : Nat) = d); exact absurd l (by decide)
theorem n2 : ¬ ForeignTechExempt foreign := by
  rintro ⟨_, _, _, d, h, l⟩; cases (Option.some.inj h : (19990301 : Nat) = d); exact absurd l (by decide)
theorem n3 : ¬ IndividualTechService indiv := by
  rintro ⟨_, _, _, _, d, h, l⟩; cases (Option.some.inj h : (19990301 : Nat) = d); exact absurd l (by decide)
theorem n4 : ¬ QualifiedTechBusiness qual := by
  rintro ⟨_, _, _, d, h, l⟩; cases (Option.some.inj h : (19990301 : Nat) = d); exact absurd l (by decide)
theorem p5 : CoreFinance core := Or.inr (Or.inr (Or.inr ⟨rfl, rfl, 20020301, rfl, by decide⟩))
theorem p6 : PerformancePayService perf := ⟨rfl, trivial, rfl, rfl, rfl, 20020301, rfl, by decide⟩

#print axioms n1
#print axioms n2
#print axioms n3
#print axioms n4
#print axioms p5
#print axioms p6

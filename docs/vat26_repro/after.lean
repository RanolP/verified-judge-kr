-- 고친 뒤: 개시일 미상, 공급일이 기준일 뒤인 같은 사실에서 평가 술어에 따라 결론이 갈린다.
-- 따라서 그 사실만으로는 규칙도 그 부정도 증명되지 않는다.
import VerifiedJudgeKr.VAT.Exempt.Rules
open VJK VJK.VAT.Exempt

def b (u : Prop) : World := { World.base with supplyDate := some 19990301, unknownStartBefore1999 := u }
def a (u : Prop) : World := { World.base with supplyDate := some 20020301, unknownStartFrom2002 := u }
def tech (u : Prop) : World := { b u with activity := .facilityInspection, highTechApplied := True }
def foreign (u : Prop) : World := { b u with activity := .technicalService, foreignTechCorporation := true, scienceMinisterApproval := true }
def indiv (u : Prop) : World := { b u with activity := .engineeringDesign, supplierForm := some .individual, orderedDirectly := true, suppliesMain := false }
def qual (u : Prop) : World := { b u with activity := .engineeringDesign, technicalQualification := some true }
def core (u : Prop) : World := { a u with activity := .insuranceInvestigation, providedToInsurer := some true }
def perf (u : Prop) : World := { a u with supplierForm := some .individual, independentCapacity := True, employsWorkers := some false, payPerResult := true }

theorem before_yes (u : Prop) (h : u) : StartedBefore1999 (b u) := Or.inr (Or.inr ⟨rfl, h⟩)
theorem before_no : ¬ StartedBefore1999 (b False) := by
  rintro (⟨d, hd, l⟩ | ⟨d, hd, _⟩ | ⟨_, h⟩)
  · cases (Option.some.inj hd : (19990301 : Nat) = d); exact absurd l (by decide)
  · cases hd
  · exact h
theorem from_yes (u : Prop) (h : u) : StartedFrom2002 (a u) :=
  ⟨fun ⟨d, hd, l⟩ => by cases (Option.some.inj hd : (20020301 : Nat) = d); exact absurd l (by decide), Or.inr ⟨rfl, h⟩⟩
theorem from_no : ¬ StartedFrom2002 (a False) := by
  rintro ⟨_, ⟨d, hd, _⟩ | ⟨_, h⟩⟩
  · cases hd
  · exact h

theorem n1 : TechServiceExempt (tech True) ∧ ¬ TechServiceExempt (tech False) :=
  ⟨⟨rfl, trivial, before_yes True trivial⟩, fun h => before_no h.2.2⟩
theorem n2 : ForeignTechExempt (foreign True) ∧ ¬ ForeignTechExempt (foreign False) :=
  ⟨⟨rfl, rfl, rfl, before_yes True trivial⟩, fun h => before_no h.2.2.2⟩
theorem n3 : IndividualTechService (indiv True) ∧ ¬ IndividualTechService (indiv False) :=
  ⟨⟨rfl, rfl, rfl, Or.inl rfl, before_yes True trivial⟩, fun h => before_no h.2.2.2.2⟩
theorem n4 : QualifiedTechBusiness (qual True) ∧ ¬ QualifiedTechBusiness (qual False) :=
  ⟨⟨Or.inl rfl, rfl, by simp [Incidental, qual, b, World.base], before_yes True trivial⟩, fun h => before_no h.2.2.2⟩
theorem p5 : CoreFinance (core True) ∧ ¬ CoreFinance (core False) := by
  refine ⟨Or.inr (Or.inr (Or.inr ⟨rfl, rfl, from_yes True trivial⟩)), ?_⟩
  rintro (h | h | h | ⟨_, _, h⟩)
  · simp [core, a] at h
  · simp [core, a] at h
  · simp [core, a] at h
  · exact from_no h
theorem p6 : PerformancePayService (perf True) ∧ ¬ PerformancePayService (perf False) :=
  ⟨⟨rfl, trivial, rfl, rfl, rfl, from_yes True trivial⟩, fun h => from_no h.2.2.2.2.2⟩

/-- 남긴 방향: 공급일이 1999년 전이면 평가 술어 없이 개시도 그 전이다. -/
theorem kept : StartedBefore1999 { World.base with supplyDate := some 19980301 } := Or.inl ⟨_, rfl, by decide⟩

#print axioms n1
#print axioms n2
#print axioms n3
#print axioms n4
#print axioms p5
#print axioms p6
#print axioms kept

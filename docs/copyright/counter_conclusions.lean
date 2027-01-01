import VerifiedJudgeKr.Copyright.Rules

/-! # copyright 증명·부분 증명의 반대 결론 점검 (`lake env lean docs/copyright/counter_conclusions.lean`)

1부: 쟁점마다 대장의 모델(전제만 참, 나머지는 `World.base`)에서 반대 술어가 거짓임을 보인다.
2부: 판결문에 적힌 사정을 필드로 더한 세계에서 반대 술어가 서는 것. 3부: 시점 조건이 없는 규칙(`time_ram`)과 2027-01에 조건을 더한 규칙. -/

set_option linter.unusedVariables false
open VJK.Copyright.Ledger
namespace CounterConclusions

open Lean Elab Tactic Meta in
/-- 목록의 귀납 술어 가설 하나를 찾아 나눈다. 없으면 실패한다. -/
elab "casesPred" : tactic => withMainContext do
  let names : List Name := [``VJK.Copyright.Ledger.NotInfringes, ``VJK.Copyright.Ledger.Unprotected, ``VJK.Copyright.Ledger.NoRight, ``VJK.Copyright.Ledger.NoReproduction, ``VJK.Copyright.Ledger.NotSimilar, ``VJK.Copyright.Ledger.NoUse, ``VJK.Copyright.Ledger.NoTakedownDuty, ``VJK.Copyright.Ledger.NoOmissionAiding, ``VJK.Copyright.Ledger.LinkedImageNotDirectlyInfringed, ``VJK.Copyright.Ledger.JointAuthors, ``VJK.Copyright.Ledger.LicenseRetained, ``VJK.Copyright.Ledger.Protected, ``VJK.Copyright.Ledger.HasRight, ``VJK.Copyright.Ledger.Uses, ``VJK.Copyright.Ledger.Unpermitted, ``VJK.Copyright.Ledger.NotAidingByLink, ``VJK.Copyright.Ledger.AidingByLink, ``VJK.Copyright.Ledger.FalseAttributionPublication, ``VJK.Copyright.Ledger.NoFalseAttributionPublication, ``VJK.Copyright.Ledger.NotJointWork]
  for d in (← getLCtx) do
    if d.isImplementationDetail then continue
    if let .const n _ := d.type.getAppFn then
      if names.contains n then
        let gs ← (← getMainGoal).cases d.fvarId
        replaceMainGoal (gs.toList.map (·.mvarId))
        return
  throwError "no predicate hypothesis"

/-- 남은 목표마다 거짓인 필드 가설로 닫는다. -/
macro "kill" : tactic => `(tactic| all_goals first | exact False.elim (by assumption) | (simp_all [World.base]; done))
macro "refute" : tactic => `(tactic| (casesPred <;> (try casesPred) <;> (try casesPred) <;> kill; done))

/-! ## 1. 전제만 -/

/- 2001다50586-1 목표 `∀ a, NotInfringes w a` -/
@[simp] def m2001_1_50586_1 : World :=
  { World.base with
    restCommonplace := True
    partsInEarlierWorks := True }
example (a : Act) : ¬ Infringes m2001_1_50586_1 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2001다60682-1 목표 `¬ w.specialGrantRecognized → (Infringes w .reproduction ∧ Infringes w .distribution)` -/
@[simp] def m2001_1_60682_1 : World :=
  { World.base with
    managedByClaimant := True
    copiedAndDistributed := True
    producerLicenseOnly := True
    noDirectLicense := True
    workUndisputed := True }
example (a : Act) : ¬ NotInfringes m2001_1_60682_1 a := by
  intro h
  refute
/- 2001도4100-1 목표 `w.makerLicenseCoversPlay ≠ some true → UnlawfulAct w .performance` -/
@[simp] def m2001_2_4100_1 : World :=
  { World.base with
    noDirectLicense := True
    karaokeRoomPlayed := True
    managedByClaimant := True
    workUndisputed := True }
example (a : Act) : ¬ NotInfringes m2001_2_4100_1 a := by
  intro h
  refute
/- 2001도4100-2 목표 `w.makerLicenseCoversPlay ≠ some true → UnlawfulAct w .performance` -/
@[simp] def m2001_2_4100_2 : World :=
  { World.base with
    noDirectLicense := True
    karaokeRoomPlayed := True
    managedByClaimant := True
    workUndisputed := True }
example (a : Act) : ¬ NotInfringes m2001_2_4100_2 a := by
  intro h
  refute
/- 2002다66946-1 목표 `Infringes w .broadcast` -/
@[simp] def m2002_1_66946_1 : World :=
  { World.base with
    sentByInternetBroadcast := True
    holderLicense := False
    lawBefore6134 := True
    workUndisputed := True
    holderUndisputed := True }
example (a : Act) : ¬ NotInfringes m2002_1_66946_1 a := by
  intro h
  refute
/- 2002도965-1 목표 `NoRight w` -/
@[simp] def m2002_2_965_1 : World :=
  { World.base with
    makerNotEmployee := True
    makerGaveConcreteForm := True }
example (a : Act) : ¬ Infringes m2002_2_965_1 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2002도965-2 목표 `PortionNotInfringed w .sameAsSpecification .reproduction ∧ PortionNotInfringed w .sameAsEarlierDrawing .reproduction` -/
@[simp] def m2002_2_965_2 : World :=
  { World.base with
    identicalToPrior := True
    partsInEarlierWorks := True
    restCommonplace := True }
example (a : Act) : ¬ Infringes m2002_2_965_2 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2002도965-3 목표 `NotInfringes w .reproduction` -/
@[simp] def m2002_2_965_3 : World :=
  { World.base with
    partsInEarlierWorks := True
    stockShapesFromSoftware := True
    restCommonplace := True }
example (a : Act) : ¬ Infringes m2002_2_965_3 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2004다10756-1 목표 `Infringes w .reproduction ∧ Infringes w .distribution` -/
@[simp] def m2004_1_10756_1 : World :=
  { World.base with
    managedByClaimant := True
    copiedAndDistributed := True
    producerLicenseOnly := True
    noDirectLicense := True
    specialGrantRecognized := False
    workUndisputed := True }
example (a : Act) : ¬ NotInfringes m2004_1_10756_1 a := by
  intro h
  refute
/- 2004다10756-2 목표 `(Infringes w .reproduction ∧ CanAssert w .reproduction) ∧ (Infringes w .distribution ∧ CanAssert w .distribution)` -/
@[simp] def m2004_1_10756_2 : World :=
  { World.base with
    managedByClaimant := True
    copiedAndDistributed := True
    producerLicenseOnly := True
    noDirectLicense := True
    specialGrantRecognized := False
    workUndisputed := True }
example (a : Act) : ¬ NotInfringes m2004_1_10756_2 a := by
  intro h
  refute
/- 2004다18736-1 목표 `Unprotected w` -/
@[simp] def m2004_1_18736_1 : World :=
  { World.base with
    partsInEarlierWorks := True
    restCommonplace := True }
example (a : Act) : ¬ Infringes m2004_1_18736_1 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2005다11626-1 목표 `Facilitates w` -/
@[simp] def m2005_1_11626_1 : World :=
  { World.base with
    providedSharingService := True }
example (a : Act) : ¬ NotInfringes m2005_1_11626_1 a := by
  intro h
  refute
/- 2005다44138-1 목표 `ExcludedFromComparison w` -/
@[simp] def m2005_1_44138_1 : World :=
  { World.base with
    claimIsTranslation := True
    similarPartsFromOriginal := True }
example (a : Act) : ¬ Infringes m2005_1_44138_1 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2005다74894-3 목표 `Infringes w .reproduction ∧ Infringes w .distribution` -/
@[simp] def m2005_1_74894_3 : World :=
  { World.base with
    noDirectLicense := True
    producerLicenseOnly := True
    copiedAndDistributed := True
    specialGrantRecognized := False
    holderUndisputed := True
    workUndisputed := True }
example (a : Act) : ¬ NotInfringes m2005_1_74894_3 a := by
  intro h
  refute
/- 2005도7673-2 목표 `Uses w .interactiveTransmission ∧ Unpermitted w .interactiveTransmission` -/
@[simp] def m2005_2_7673_2 : World :=
  { World.base with
    postedOnline := True
    usedWithoutAsking := True
    holderLicense := False }
example (a : Act) : ¬ NotInfringes m2005_2_7673_2 a := by
  intro h
  refute
/- 2005도872-1 목표 `IsReproduction w` -/
@[simp] def m2005_2_872_1 : World :=
  { World.base with
    actDate := some 20000726
    savedDigitalFile := True }
example : ¬ NoReproduction m2005_2_872_1 := by
  intro h
  refute
/- 2005도872-3 목표 `NotDistribution w` -/
@[simp] def m2005_2_872_3 : World :=
  { World.base with
    placedInSharedFolder := True }
/- 2005도872-4 목표 `AidingOffense w` -/
@[simp] def m2005_2_872_4 : World :=
  { World.base with
    providedSharingService := True
    foresawInfringingUse := True
    actDate := some 20000726
    savedDigitalFile := True
    holderLicense := False }
example (a : Act) : ¬ NotInfringes m2005_2_872_4 a := by
  intro h
  refute
/- 2006다21002-4 목표 `CompilationRightNotInfringed w` -/
@[simp] def m2006_1_21002_4 : World :=
  { World.base with
    claimsCompilationRight := True
    economicRightsAssigned := True
    lawBefore8101 := True
    compilationRightTransferred := False }
example (a : Act) : ¬ Infringes m2006_1_21002_4 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2006도4334-2 목표 `NonProfitExemptionInapplicable w` -/
@[simp] def m2006_2_4334_2 : World :=
  { World.base with
    postedOnline := True
    transmissionDefined := True }
/- 2007다354-2 목표 `Uses w .reproduction` -/
@[simp] def m2007_1_354_2 : World :=
  { World.base with
    copiedCoreVerbatim := True }
example (a : Act) : ¬ NotInfringes m2007_1_354_2 a := by
  intro h
  refute
/- 2007다63409-1 목표 `NotInfringes w .reproduction ∧ NotInfringes w .derivativeWork` -/
@[simp] def m2007_1_63409_1 : World :=
  { World.base with
    sharedPartsCommonplace := True
    distinctivePartsDiffer := True }
example (a : Act) : ¬ Infringes m2007_1_63409_1 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2008다77405-1 목표 `NotInfringes w .link` -/
@[simp] def m2008_1_77405_1 : World :=
  { World.base with
    providedLinkOnly := True }
example (a : Act) : ¬ Infringes m2008_1_77405_1 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2008도11985-1 목표 `Uses w .reproduction ∧ Uses w .distribution` -/
@[simp] def m2008_2_11985_1 : World :=
  { World.base with
    copiedAndDistributed := True }
example (a : Act) : ¬ NotInfringes m2008_2_11985_1 a := by
  intro h
  refute
/- 2008도29-1 목표 `NotInfringes w .reproduction ∧ NotInfringes w .interactiveTransmission` -/
@[simp] def m2008_2_29_1 : World :=
  { World.base with
    partsInEarlierWorks := True
    restCommonplace := True }
example (a : Act) : ¬ Infringes m2008_2_29_1 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2009다4343-1 목표 `NotInfringes w .link` -/
@[simp] def m2009_1_4343_1 : World :=
  { World.base with
    providedLinkOnly := True }
example (a : Act) : ¬ Infringes m2009_1_4343_1 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2009다4343-3 목표 `NoAttributionBreach w ∧ NoSourceDutyBreach w` -/
@[simp] def m2009_1_4343_3 : World :=
  { World.base with
    storedThumbAndAddressOnly := True
    serverStorageProven := False }
example (a : Act) : ¬ Infringes m2009_1_4343_3 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2009다4343-4 목표 `NoOmissionAiding w ∧ LinkedImageNotDirectlyInfringed w .reproduction ∧ LinkedImageNotDirectlyInfringed w .interactiveTransmission ∧ LinkedImageNotDirectlyInfringed w .exhibition` -/
@[simp] def m2009_1_4343_4 : World :=
  { World.base with
    onlyHostedMemberPosts := True
    storedThumbAndAddressOnly := True
    serverStorageProven := False
    infringementEasilyKnown := False
    postingAwarenessApparent := False }
example (a : Act) : ¬ Infringes m2009_1_4343_4 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2009다52304-1 목표 `Infringes w .derivativeWork` -/
@[simp] def m2009_1_52304_1 : World :=
  { World.base with
    translatedFromSource := True
    holderLicense := False
    workUndisputed := True
    holderUndisputed := True }
example (a : Act) : ¬ NotInfringes m2009_1_52304_1 a := by
  intro h
  refute
/- 2009다5643-1 목표 `NotInfringes w .link` -/
@[simp] def m2009_1_5643_1 : World :=
  { World.base with
    providedLinkOnly := True }
example (a : Act) : ¬ Infringes m2009_1_5643_1 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2009다5643-2 목표 `NoAttributionBreach w` -/
@[simp] def m2009_1_5643_2 : World :=
  { World.base with
    providedLinkOnly := True }
example (a : Act) : ¬ Infringes m2009_1_5643_2 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2009다5643-3 목표 `NoOmissionAiding w` -/
@[simp] def m2009_1_5643_3 : World :=
  { World.base with
    onlyHostedMemberPosts := True
    infringementEasilyKnown := False
    postingAwarenessApparent := False }
example (a : Act) : ¬ Infringes m2009_1_5643_3 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2009다80637-1 목표 `NotInfringes w .link` -/
@[simp] def m2009_1_80637_1 : World :=
  { World.base with
    providedLinkOnly := True }
example (a : Act) : ¬ Infringes m2009_1_80637_1 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2009다80637-2 목표 `NoAttributionBreach w` -/
@[simp] def m2009_1_80637_2 : World :=
  { World.base with
    providedLinkOnly := True }
example (a : Act) : ¬ Infringes m2009_1_80637_2 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2009다80637-3 목표 `NoOmissionAiding w` -/
@[simp] def m2009_1_80637_3 : World :=
  { World.base with
    onlyHostedMemberPosts := True
    infringementEasilyKnown := False
    postingAwarenessApparent := False }
example (a : Act) : ¬ Infringes m2009_1_80637_3 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2009도291-1 목표 `PortionExcluded w .information ∧ PortionExcluded w .map` -/
@[simp] def m2009_2_291_1 : World :=
  { World.base with
    contentIsObjectiveFacts := True
    mapShowsRealWorld := True
    restCommonplace := True
    mapInCommonManner := True }
example (a : Act) : ¬ Infringes m2009_2_291_1 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2009도291-3 목표 `NotInfringes w .reproduction ∧ NotInfringes w .distribution` -/
@[simp] def m2009_2_291_3 : World :=
  { World.base with
    sharedPartsCommonplace := True
    distinctivePartsDiffer := True }
example (a : Act) : ¬ Infringes m2009_2_291_3 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2009도6256-2 목표 `NotSolePrincipal w` -/
@[simp] def m2009_2_6256_2 : World :=
  { World.base with
    employeesUsedCopy := True
    accusedUsedDirectly := False }
/- 2009도6968-1 목표 `UnlawfulAct w .reproduction` -/
@[simp] def m2009_2_6968_1 : World :=
  { World.base with
    copiedProgramToWorkComputer := True
    holderLicense := False
    workUndisputed := True
    holderUndisputed := True }
example (a : Act) : ¬ NotInfringes m2009_2_6968_1 a := by
  intro h
  refute
/- 2010다57497-1 목표 `Infringes w .interactiveTransmission` -/
@[simp] def m2010_1_57497_1 : World :=
  { World.base with
    continuedServiceToBuyers := True
    serverSendsStoredFile := True
    buyersAreMany := True
    publicDefinitionApplies := True
    trustTerminated := True
    holderLicense := False
    workUndisputed := True }
/- 2010다57497-3 목표 `w.attributionExcused ≠ some true → AttributionBreach w` -/
@[simp] def m2010_1_57497_3 : World :=
  { World.base with
    providesSoundServices := True
    misnamedInLyricsView := True
    authorShownElsewhere := some false }
/- 2010다57497-5 목표 `NotInfringes w .link` -/
@[simp] def m2010_1_57497_5 : World :=
  { World.base with
    onlyTargetOfUserLinks := True }
example (a : Act) : ¬ Infringes m2010_1_57497_5 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2010다66637-1 목표 `∀ a, NotInfringes w a` -/
@[simp] def m2010_1_66637_1 : World :=
  { World.base with
    excerptOfPriorWork := True
    negligibleAddedExpression := True }
example (a : Act) : ¬ Infringes m2010_1_66637_1 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2010다66637-2 목표 `Uses w .derivativeWork ∧ Unpermitted w .derivativeWork` -/
@[simp] def m2010_1_66637_2 : World :=
  { World.base with
    holderLicense := False
    translatedWithoutLicense := True }
example (a : Act) : ¬ NotInfringes m2010_1_66637_2 a := by
  intro h
  refute
/- 2010다87474-1 목표 `LacksStanding w` -/
@[simp] def m2010_1_87474_1 : World :=
  { World.base with
    rightNotTrusted := True
    litigationTrustNeeded := False }
/- 2010다87474-2 목표 `RecordExemptionInapplicable w` -/
@[simp] def m2010_1_87474_2 : World :=
  { World.base with
    suppliedForStoreMusic := True
    playsOnlyOnSupplierDevice := True
    forSaleRecordClause := True }
/- 2010도14475-2 목표 `AidingSharing w` -/
@[simp] def m2010_2_14475_2 : World :=
  { World.base with
    providedSharingService := True
    foresawInfringingUse := True
    usersSharedWithoutLicense := True }
example (a : Act) : ¬ NotInfringes m2010_2_14475_2 a := by
  intro h
  refute
/- 2010도4468-1 목표 `NoExhibitionInfringement w` -/
@[simp] def m2010_2_4468_1 : World :=
  { World.base with
    claimIsTranslation := True }
/- 2010도4468-2 목표 `NoFalseAttributionPublication w` -/
@[simp] def m2010_2_4468_2 : World :=
  { World.base with
    postedOnlyCoverAndIntro := True }
example : ¬ FalseAttributionPublication m2010_2_4468_2 := by
  intro h
  refute
/- 2010도8467-1 목표 `Uses w .reproduction ∧ Uses w .distribution` -/
@[simp] def m2010_2_8467_1 : World :=
  { World.base with
    copiedAndDistributed := True }
example (a : Act) : ¬ NotInfringes m2010_2_8467_1 a := by
  intro h
  refute
/- 2010도8467-3 목표 `Uses w .reproduction ∧ Uses w .distribution` -/
@[simp] def m2010_2_8467_3 : World :=
  { World.base with
    copiedAndDistributed := True }
example (a : Act) : ¬ NotInfringes m2010_2_8467_3 a := by
  intro h
  refute
/- 2010도9498-1 목표 `Uses w .performance ∧ Unpermitted w .performance` -/
@[simp] def m2010_2_9498_1 : World :=
  { World.base with
    playedToCustomersInShop := True
    holderLicense := False }
example (a : Act) : ¬ NotInfringes m2010_2_9498_1 a := by
  intro h
  refute
/- 2011다101148-1 목표 `Unpermitted w .reproduction` -/
@[simp] def m2011_1_101148_1 : World :=
  { World.base with
    licenseOnlyFromTrustee := True
    trustTerminated := True
    madeIntoMediaProducts := True
    trusteeLicenseSucceeded := False }
example (a : Act) : ¬ NotInfringes m2011_1_101148_1 a := by
  intro h
  refute
/- 2011다101148-4 목표 `w.attributionExcused ≠ some true → AttributionBreach w` -/
@[simp] def m2011_1_101148_4 : World :=
  { World.base with
    misnamedAuthorInService := True }
/- 2011다101148-5 목표 `NoIdentityBreach w` -/
@[simp] def m2011_1_101148_5 : World :=
  { World.base with
    usedPartUnchanged := True
    customaryPreviewUse := True
    partRecognizableAsPart := True
    riskOfMisperception := False }
/- 2011도10872-1 목표 `Protected w` -/
@[simp] def m2011_2_10872_1 : World :=
  { World.base with
    obsceneContent := True
    creativityUndisputed := True }
example : ¬ Unprotected m2011_2_10872_1 := by
  intro h
  refute
/- 2011도1957-1 목표 `AidingSharing w` -/
@[simp] def m2011_2_1957_1 : World :=
  { World.base with
    providedSharingService := True
    foresawInfringingUse := True
    usersSharedWithoutLicense := True }
example (a : Act) : ¬ NotInfringes m2011_2_1957_1 a := by
  intro h
  refute
/- 2011도5835-2 목표 `NoGeneralFairUse w` -/
@[simp] def m2011_2_5835_2 : World :=
  { World.base with
    governedByLawBeforeFairUseClause := True }
/- 2011도5835-3 목표 `QuotationInapplicable w` -/
@[simp] def m2011_2_5835_3 : World :=
  { World.base with
    copiedWholeAsAttachment := True }
/- 2011도5835-4 목표 `PrivateCopyInapplicable w` -/
@[simp] def m2011_2_5835_4 : World :=
  { World.base with
    copiedForCorporateBusiness := True }
/- 2012다109798-1 목표 `Infringes w .reproduction` -/
@[simp] def m2012_1_109798_1 : World :=
  { World.base with
    licenseOnlyFromTrustee := True
    trustTerminated := True
    madeIntoMediaProducts := True
    trusteeLicenseSucceeded := False
    workUndisputed := True }
example (a : Act) : ¬ NotInfringes m2012_1_109798_1 a := by
  intro h
  refute
/- 2012도10777-1 목표 `SimilarByPhotographing w` -/
@[simp] def m2012_2_10777_1 : World :=
  { World.base with
    workProminentInPhoto := True
    onlyIncidentalInclusion := False }
example : ¬ NotSimilar m2012_2_10777_1 := by
  intro h
  refute
/- 2012도10786-1 목표 `SimilarByPhotographing w` -/
@[simp] def m2012_2_10786_1 : World :=
  { World.base with
    workProminentInPhoto := True
    onlyIncidentalInclusion := False }
example : ¬ NotSimilar m2012_2_10786_1 := by
  intro h
  refute
/- 2012도13748-1 목표 `NotAidingByLink w` -/
@[simp] def m2012_2_13748_1 : World :=
  { World.base with
    onlyLinksOnOperatedSite := True }
example : ¬ AidingByLink m2012_2_13748_1 := by
  intro h
  refute
/- 2012도16066-1 목표 `∀ a, NotInfringes w a` -/
@[simp] def m2012_2_16066_1 : World :=
  { World.base with
    jointIntentOneWork := True
    bothContributedExpression := True
    contributionsInseparable := True }
example (a : Act) : ¬ Infringes m2012_2_16066_1 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2013다14378-1 목표 `Reliance w` -/
@[simp] def m2013_1_14378_1 : World :=
  { World.base with
    similarityShownForReliance := True
    accessOpportunity := True }
/- 2013다14828-1 목표 `NotInfringes w .reproduction` -/
@[simp] def m2013_1_14828_1 : World :=
  { World.base with
    partsInEarlierWorks := True
    similarityShownForReliance := True
    accessOpportunity := True
    negligibleAddedExpression := True
    restCommonplace := True }
example (a : Act) : ¬ Infringes m2013_1_14828_1 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2013다58460-1 목표 `NotJointWork w` -/
@[simp] def m2013_1_58460_1 : World :=
  { World.base with
    contributionsInseparable := False }
example : ¬ JointAuthors m2013_1_58460_1 := by
  intro h
  refute
/- 2014다14375-1 목표 `NotInfringes w .reproduction ∧ NotInfringes w .derivativeWork` -/
@[simp] def m2014_1_14375_1 : World :=
  { World.base with
    sharedPartsCommonplace := True
    distinctivePartsDiffer := True }
example (a : Act) : ¬ Infringes m2014_1_14375_1 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2014도16517-1 목표 `NotJointWork w` -/
@[simp] def m2014_2_16517_1 : World :=
  { World.base with
    priorAuthorMeantOwnCompleteWork := True }
example : ¬ JointAuthors m2014_2_16517_1 := by
  intro h
  refute
/- 2015다1017-1 목표 `ReproductionRightNotInfringed w` -/
@[simp] def m2015_1_1017_1 : World :=
  { World.base with
    usedBeyondUseTerms := True
    copyMadeWithHolderPermission := True }
example (a : Act) : ¬ Infringes m2015_1_1017_1 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2015다1017-2 목표 `ReproductionRightNotInfringed w` -/
@[simp] def m2015_1_1017_2 : World :=
  { World.base with
    ramCopyInNormalRun := True
    ramCopyHasOwnEconomicValue := False
    copyMadeWithHolderPermission := True }
example (a : Act) : ¬ Infringes m2015_1_1017_2 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2015도11550-1 목표 `Uses w .importation ∧ Unpermitted w .importation` -/
@[simp] def m2015_2_11550_1 : World :=
  { World.base with
    importedToDistribute := True
    holderLicense := False }
example (a : Act) : ¬ NotInfringes m2015_2_11550_1 a := by
  intro h
  refute
/- 2015도16701-1 목표 `NotInfringes w .link` -/
@[simp] def m2015_2_16701_1 : World :=
  { World.base with
    providedLinkOnly := True }
example (a : Act) : ¬ Infringes m2015_2_16701_1 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2015도1877-1 목표 `NotAcquiredCopyUse w` -/
@[simp] def m2015_2_1877_1 : World :=
  { World.base with
    madeInfringingCopyHimself := True }
/- 2015도3352-2 목표 `UnlawfulAct w .performance` -/
@[simp] def m2015_2_3352_2 : World :=
  { World.base with
    usedCircumventionDevice := True
    karaokeRoomPlayed := True
    managedByClaimant := True
    licensePremisedOnProtection := True
    workUndisputed := True }
example (a : Act) : ¬ NotInfringes m2015_2_3352_2 a := by
  intro h
  refute
/- 2016다20916-1 목표 `Infringes w .reproduction ∧ TemporaryCopyExemptionInapplicable w` -/
@[simp] def m2016_1_20916_1 : World :=
  { World.base with
    ramCopyMadeByRunning := True
    copiesExceedLicensedMaximum := True
    licenseSilentOnExcess := True
    ramCopyHasIndependentValueHere := True
    holderUndisputed := True
    workUndisputed := True }
example (a : Act) : ¬ NotInfringes m2016_1_20916_1 a := by
  intro h
  refute
/- 2016다271608-1 목표 `Uses w .interactiveTransmission ∧ Unpermitted w .interactiveTransmission` -/
@[simp] def m2016_1_271608_1 : World :=
  { World.base with
    postedOnline := True
    holderLicense := False }
example (a : Act) : ¬ NotInfringes m2016_1_271608_1 a := by
  intro h
  refute
/- 2016다271608-2 목표 `NoOmissionAiding w` -/
@[simp] def m2016_1_271608_2 : World :=
  { World.base with
    onlyHostedMemberPosts := True
    takedownRequestUnspecific := True
    manageControlFeasible := False }
example (a : Act) : ¬ Infringes m2016_1_271608_2 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2016도15974-1 목표 `UnlawfulAct w .reproduction` -/
@[simp] def m2016_2_15974_1 : World :=
  { World.base with
    madeSculptureFromDrawing := True
    holderLicense := False
    workUndisputed := True
    holderUndisputed := True }
example (a : Act) : ¬ NotInfringes m2016_2_15974_1 a := by
  intro h
  refute
/- 2016도16031-1 목표 `FalseAttributionPublication w` -/
@[simp] def m2016_2_16031_1 : World :=
  { World.base with
    nonAuthorListedAsAuthor := True
    publishedAsBook := True }
example : ¬ NoFalseAttributionPublication m2016_2_16031_1 := by
  intro h
  refute
/- 2016도8040-1 목표 `AidingByLink w` -/
@[simp] def m2016_2_8040_1 : World :=
  { World.base with
    principalInfringementOngoing := True
    knewInfringementWhileLinking := True
    postedInfringingLinksForProfit := True }
example : ¬ NotAidingByLink m2016_2_8040_1 := by
  intro h
  refute
/- 2017다222757-1 목표 `NotInfringes w .link` -/
@[simp] def m2017_1_222757_1 : World :=
  { World.base with
    providedLinkOnly := True }
example (a : Act) : ¬ Infringes m2017_1_222757_1 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2017도18230-1 목표 `NoFalseAttributionPublication w` -/
@[simp] def m2017_2_18230_1 : World :=
  { World.base with
    publishedByOthersWithoutDefendant := True }
example : ¬ FalseAttributionPublication m2017_2_18230_1 := by
  intro h
  refute
/- 2017도18230-2 목표 `NoFalseAttributionPublication w` -/
@[simp] def m2017_2_18230_2 : World :=
  { World.base with
    copiedButNeverReleased := True }
example : ¬ FalseAttributionPublication m2017_2_18230_2 := by
  intro h
  refute
/- 2017도18746-2 목표 `NoFalseAttributionPublication w` -/
@[simp] def m2017_2_18746_2 : World :=
  { World.base with
    copiedButNeverReleased := True }
example : ¬ FalseAttributionPublication m2017_2_18746_2 := by
  intro h
  refute
/- 2017도19025-1 목표 `NotInfringes w .link` -/
@[simp] def m2017_2_19025_1 : World :=
  { World.base with
    providedLinkOnly := True }
example (a : Act) : ¬ Infringes m2017_2_19025_1 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 2017도19025-2 목표 `AidingByLink w` -/
@[simp] def m2017_2_19025_2 : World :=
  { World.base with
    knewInfringementWhileLinking := True
    postedInfringingLinksForProfit := True
    principalInfringementOngoing := True }
example : ¬ NotAidingByLink m2017_2_19025_2 := by
  intro h
  refute
/- 2020다244672-1 목표 `HasRight w .reproduction ∧ Uses w .reproduction` -/
@[simp] def m2020_1_244672_1 : World :=
  { World.base with
    claimantProducedRecording := True
    downloadedRecording := True }
example (a : Act) : ¬ NotInfringes m2020_1_244672_1 a := by
  intro h
  refute
/- 2020도17863-2 목표 `UnlawfulAct w .importation ∧ NotExhausted w` -/
@[simp] def m2020_2_17863_2 : World :=
  { World.base with
    sellerLicensedOnlyAbroad := True
    soldIntoKoreaDirectly := True
    importedToDistribute := True
    holderLicense := False
    holderUndisputed := True
    workUndisputed := True }
example (a : Act) : ¬ NotInfringes m2020_2_17863_2 a := by
  intro h
  refute
/- 2021다216872-1 목표 `NoGeneralFairUse w` -/
@[simp] def m2021_1_216872_1 : World :=
  { World.base with
    governedByLawBeforeFairUseClause := True }
/- 2021다303134-1 목표 `Uses w .reproduction ∧ Facilitates w` -/
@[simp] def m2021_1_303134_1 : World :=
  { World.base with
    usersBoughtOnlyKeys := True
    usersDownloadedProgram := True
    soldProductKeys := True }
example (a : Act) : ¬ NotInfringes m2021_1_303134_1 a := by
  intro h
  refute
/- 2021도10903-1 목표 `AidingByLink w` -/
@[simp] def m2021_2_10903_1 : World :=
  { World.base with
    knewInfringementWhileLinking := True
    postedInfringingLinksForProfit := True
    principalInfringementOngoing := True }
example : ¬ NotAidingByLink m2021_2_10903_1 := by
  intro h
  refute
/- 2023다290386-1 목표 `Infringes w .performance ∧ RecordExemptionInapplicable w` -/
@[simp] def m2023_1_290386_1 : World :=
  { World.base with
    actDate := some 20140401
    managedByClaimant := True
    fixedOnlyForStoreService := True
    playedMusicInStore := True
    holderLicense := False
    workUndisputed := True }
example (a : Act) : ¬ NotInfringes m2023_1_290386_1 a := by
  intro h
  refute
/- 2023다300443-1 목표 `Infringes w .performance ∧ RecordExemptionInapplicable w` -/
@[simp] def m2023_1_300443_1 : World :=
  { World.base with
    actDate := some 20130101
    managedByClaimant := True
    fixedOnlyForStoreService := True
    playedMusicInStore := True
    holderLicense := False
    workUndisputed := True }
example (a : Act) : ¬ NotInfringes m2023_1_300443_1 a := by
  intro h
  refute
/- 99다10813-1 목표 `∀ a, NotInfringes w a` -/
@[simp] def m99_1_10813_1 : World :=
  { World.base with
    sharedPartsCommonplace := True
    distinctivePartsDiffer := True }
example (a : Act) : ¬ Infringes m99_1_10813_1 a := by
  rintro ⟨hp, hr, hu, _⟩
  first
    | (cases hp <;> kill; done)
    | (cases hr <;> kill; done)
    | (cases hu <;> kill; done)
/- 99마7466-2 목표 `ConsentNotRevocable w` -/
@[simp] def m99_3_7466_2 : World :=
  { World.base with
    rightsAssignedBeforePublication := True }

/-! ## 2. 판결문의 사정을 더한 경우 -/

/- 2017도18230-1: nonAuthorListedAsAuthor := True [s22], publishedAsBook := True [s20] -/
@[simp] def m2017_2_18230_1_add : World :=
  { m2017_2_18230_1 with
    nonAuthorListedAsAuthor := True
    publishedAsBook := True }
theorem add_1 : FalseAttributionPublication m2017_2_18230_1_add := by
  exact .listed (by simp) (by simp)
/- 2016도8040-1: onlyLinksOnOperatedSite := True [s12] -/
@[simp] def m2016_2_8040_1_add : World :=
  { m2016_2_8040_1 with
    onlyLinksOnOperatedSite := True }
theorem add_2 : NotAidingByLink m2016_2_8040_1_add := by
  exact .linkOnly (by simp)
/- 2017도19025-2: onlyLinksOnOperatedSite := True [s133] -/
@[simp] def m2017_2_19025_2_add : World :=
  { m2017_2_19025_2 with
    onlyLinksOnOperatedSite := True }
theorem add_3 : NotAidingByLink m2017_2_19025_2_add := by
  exact .linkOnly (by simp)
/- 2021도10903-1: onlyLinksOnOperatedSite := True [s31] -/
@[simp] def m2021_2_10903_1_add : World :=
  { m2021_2_10903_1 with
    onlyLinksOnOperatedSite := True }
theorem add_4 : NotAidingByLink m2021_2_10903_1_add := by
  exact .linkOnly (by simp)
/- 2020도17863-2: copyMadeWithHolderPermission := True [s28], usedBeyondUseTerms := True [s28·s29] -/
@[simp] def m2020_2_17863_2_add : World :=
  { m2020_2_17863_2 with
    copyMadeWithHolderPermission := True
    usedBeyondUseTerms := True }
theorem add_5 : ReproductionRightNotInfringed m2020_2_17863_2_add := by
  exact .termsBreachOnly (by simp) (by simp)
/- 2023다290386-1: copyMadeWithHolderPermission := True [s41], usedBeyondUseTerms := True [s41] -/
@[simp] def m2023_1_290386_1_add : World :=
  { m2023_1_290386_1 with
    copyMadeWithHolderPermission := True
    usedBeyondUseTerms := True }
theorem add_6 : ReproductionRightNotInfringed m2023_1_290386_1_add := by
  exact .termsBreachOnly (by simp) (by simp)
/- 2023다300443-1: copyMadeWithHolderPermission := True [s40], usedBeyondUseTerms := True [s40] -/
@[simp] def m2023_1_300443_1_add : World :=
  { m2023_1_300443_1 with
    copyMadeWithHolderPermission := True
    usedBeyondUseTerms := True }
theorem add_7 : ReproductionRightNotInfringed m2023_1_300443_1_add := by
  exact .termsBreachOnly (by simp) (by simp)
/- 2016다20916-1: copyMadeWithHolderPermission := True [s29], usedBeyondUseTerms := True [s26] -/
@[simp] def m2016_1_20916_1_add : World :=
  { m2016_1_20916_1 with
    copyMadeWithHolderPermission := True
    usedBeyondUseTerms := True }
theorem add_8 : ReproductionRightNotInfringed m2016_1_20916_1_add := by
  exact .termsBreachOnly (by simp) (by simp)
/- 2009다4343-4: copiedAndDistributed := True [s30], workUndisputed := True, holderUndisputed := True [s29] -/
@[simp] def m2009_1_4343_4_add : World :=
  { m2009_1_4343_4 with
    copiedAndDistributed := True
    workUndisputed := True
    holderUndisputed := True }
theorem add_9 : Infringes m2009_1_4343_4_add .reproduction := by
  exact ⟨.undisputed (by simp), .undisputed (by simp), .copied (by simp), .noLicense (by simp [World.base])⟩
/- 2015다1017-1: workUndisputed := True, holderUndisputed := True [s16], ramCopyMadeByRunning := True [s34] -/
@[simp] def m2015_1_1017_1_add : World :=
  { m2015_1_1017_1 with
    workUndisputed := True
    holderUndisputed := True
    ramCopyMadeByRunning := True }
theorem add_10 : Infringes m2015_1_1017_1_add .reproduction := by
  exact ⟨.undisputed (by simp), .undisputed (by simp), .temporaryRam (by simp), .noLicense (by simp [World.base])⟩
/- 2015다1017-2: workUndisputed := True, holderUndisputed := True [s16], ramCopyMadeByRunning := True [s34] -/
@[simp] def m2015_1_1017_2_add : World :=
  { m2015_1_1017_2 with
    workUndisputed := True
    holderUndisputed := True
    ramCopyMadeByRunning := True }
theorem add_11 : Infringes m2015_1_1017_2_add .reproduction := by
  exact ⟨.undisputed (by simp), .undisputed (by simp), .temporaryRam (by simp), .noLicense (by simp [World.base])⟩
/- 2016다271608-2: workUndisputed := True, holderUndisputed := True, postedOnline := True [s9] -/
@[simp] def m2016_1_271608_2_add : World :=
  { m2016_1_271608_2 with
    workUndisputed := True
    holderUndisputed := True
    postedOnline := True }
theorem add_12 : Infringes m2016_1_271608_2_add .interactiveTransmission := by
  exact ⟨.undisputed (by simp), .undisputed (by simp), .posted (by simp), .noLicense (by simp [World.base])⟩

/-! ## 3. 시점 조건이 없던 규칙 -/

/-- 2010년 행위. 일시적 복제가 복제 정의에 들어간 2012. 3. 15. 전. -/
theorem time_ram : Infringes { World.base with
    actDate := some 20100101, workUndisputed := True, holderUndisputed := True,
    ramCopyMadeByRunning := True, copiesExceedLicensedMaximum := True, licenseSilentOnExcess := True } .reproduction :=
  ⟨.undisputed trivial, .undisputed trivial, .temporaryRam trivial, .beyondCount trivial trivial trivial⟩
/-- 2010년. 편집저작물 작성권 유보 추정이 없어진 2007. 6. 29. 뒤. 2027-01에 적용 법률 조건을 더해 서지 않는다. -/
theorem time_compilation : ¬ CompilationRightNotInfringed { World.base with
    actDate := some 20100101, claimsCompilationRight := True, economicRightsAssigned := True } := by
  intro h; cases h <;> simp_all [World.base]
/-- 1999년 온라인 게시. 전송이 방송에 들어 있던 2000. 7. 1. 전. 2027-01에 전송의 정의가 있다는 조건을 더해 서지 않는다. -/
theorem time_transmission : ¬ NonProfitExemptionInapplicable { World.base with actDate := some 19990101, postedOnline := True } := by
  intro h; cases h <;> simp_all [World.base]
/-- 2005년. '공중'에 특정 다수인을 넣은 2007. 6. 29. 전. 2027-01에 정의가 있다는 조건을 더해 서지 않는다. -/
theorem time_buyers : ¬ CommunicationToPublic { World.base with
    actDate := some 20050101, continuedServiceToBuyers := True, serverSendsStoredFile := True, buyersAreMany := True } := by
  intro h; cases h <;> simp_all [World.base]
/-- 2018년. '상업용 음반'으로 바뀐 2016. 9. 23. 뒤. 2027-01에 문언 조건을 더해 `notForMarket`도 서지 않는다. -/
theorem time_record : ¬ RecordExemptionInapplicable { World.base with
    actDate := some 20180101, suppliedForStoreMusic := True, playsOnlyOnSupplierDevice := True } := by
  intro h; cases h <;> simp_all [World.base]

end CounterConclusions

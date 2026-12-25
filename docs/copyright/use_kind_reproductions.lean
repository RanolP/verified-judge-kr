import VerifiedJudgeKr.Copyright.Rules

/-! 이용 종류를 가리지 않던 생성자의 재현(고치기 전). `lake env lean docs/copyright/use_kind_reproductions.lean`.
`store…`는 2023다290386·2023다300443의 대장 모델(매장 재생 = 공연, 법원 결론은 침해)이다. -/

namespace VJK.Copyright.Ledger

@[simp] def store (d : Date) : World :=
  { World.base with
    actDate := some d
    managedByClaimant := True
    fixedOnlyForStoreService := True
    playedMusicInStore := True
    holderLicense := False
    workUndisputed := True }

/-- 2023다290386 + 복제 법리(2015다1017)의 두 전제. -/
theorem terms_290386 : NotInfringes
    { store 20140401 with copyMadeWithHolderPermission := True, usedBeyondUseTerms := True } :=
  .termsBreachOnly trivial trivial

theorem terms_300443 : NotInfringes
    { store 20130101 with copyMadeWithHolderPermission := True, usedBeyondUseTerms := True } :=
  .termsBreachOnly trivial trivial

/-- 일시적 복제의 면책(제35조의2). -/
theorem temporary : NotInfringes
    { store 20140401 with ramCopyInNormalRun := True, ramCopyHasOwnEconomicValue := False,
                          copyMadeWithHolderPermission := True } :=
  .temporaryCopy trivial (fun h => h) trivial

/-- 편집저작물 작성권의 양도 추정 제외(구법 제41조 제2항). -/
theorem compilation : NotInfringes
    { store 20140401 with claimsCompilationRight := True, compilationRightTransferred := False } :=
  .noRight (.compilationNotTransferred trivial (fun h => h))

/-- 공연 허락이 있는데도, 동시사용자 수 초과 복제(2016다20916) 전제만으로 '허락 없음'이 선다. -/
theorem count : Infringes
    { store 20140401 with holderLicense := True, copiesExceedLicensedMaximum := True,
                          licenseSilentOnExcess := True } :=
  ⟨.undisputed trivial, .managed trivial, .storeMusic trivial, .beyondCount trivial trivial⟩

/-- 음반제작자에게는 공연권이 없는데(제78조~제83조의2), 매장 재생 침해가 선다. -/
theorem producer : Infringes
    { store 20140401 with managedByClaimant := False, claimantProducedRecording := True } :=
  ⟨.undisputed trivial, .phonogramProducer trivial, .storeMusic trivial, .noLicense (fun h => h)⟩

end VJK.Copyright.Ledger

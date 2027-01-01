import VerifiedJudgeKr.Copyright.Rules

/-! 이용 종류를 가리지 않던 생성자(고친 뒤). 고치기 전에는 같은 세계에서 결론이 섰다(커밋 e00a5bfb의 이 파일). `lake env lean docs/copyright/use_kind_reproductions.lean`.
`store…`는 2023다290386·2023다300443의 대장 모델(매장 재생 = 공연, 법원 결론은 침해)이다. -/

namespace VJK.Copyright.Ledger

@[simp] def store (d : Date) : World :=
  { World.base with
    actDate := some d
    managedByClaimant := True
    savedForStoreMusicService := True
    encryptedForStoreDevices := True
    forSaleRecordClause := True
    playedMusicInStore := True
    holderLicense := False
    workUndisputed := True }

/-- 반대 결론의 모든 생성자를 지운다. 남는 가지는 그 생성자의 전제가 이 세계에서 거짓이라 닫힌다. -/
macro "no_path" : tactic => `(tactic| (
  intro h
  cases h with
  | noWork h => cases h <;> simp_all [World.base]
  | noRight h => cases h <;> simp_all [World.base]
  | noReproduction h => cases h
  | notSimilar h => cases h <;> simp_all [World.base]
  | noUse h => cases h <;> simp_all [World.base]
  | noUseNoDuty h _ => cases h <;> simp_all [World.base]
  | jointAuthor h => cases h; simp_all [World.base]
  | expiredAbroad d h _ _ => simp_all [World.base]))

/-- 2023다290386 + 복제 법리(2015다1017)의 두 전제. -/
theorem terms_290386 (a : Act) : ¬ NotInfringes
    { store 20140401 with copyMadeWithHolderPermission := True, usedBeyondUseTerms := True } a := by no_path

theorem terms_300443 (a : Act) : ¬ NotInfringes
    { store 20130101 with copyMadeWithHolderPermission := True, usedBeyondUseTerms := True } a := by no_path

/-- 일시적 복제의 면책(제35조의2). -/
theorem temporary (a : Act) : ¬ NotInfringes
    { store 20140401 with ramCopyInNormalRun := True, ramCopyHasOwnEconomicValue := False,
                          copyMadeWithHolderPermission := True } a := by no_path

/-- 편집저작물 작성권의 양도 추정 제외(구법 제41조 제2항). -/
theorem compilation (a : Act) : ¬ NotInfringes
    { store 20140401 with claimsCompilationRight := True, compilationRightTransferred := False } a := by no_path

/-- 공연 허락이 있으면, 동시사용자 수 초과 복제 전제를 더해도 '허락 없음'이 서지 않는다. -/
theorem count (a : Act) : ¬ Infringes
    { store 20140401 with holderLicense := True, copiesExceedLicensedMaximum := True,
                          licenseSilentOnExcess := True } a := by
  intro h
  have h4 := h.2.2.2
  cases h4 <;> simp_all [World.base]

/-- 음반제작자라는 사정만으로는 매장 재생 침해가 서지 않는다. -/
theorem producer (a : Act) : ¬ Infringes
    { store 20140401 with managedByClaimant := False, claimantProducedRecording := True } a := by
  intro h
  have h2 := h.2.1
  have h3 := h.2.2.1
  cases h2 <;> cases h3 <;> simp_all [World.base]

end VJK.Copyright.Ledger

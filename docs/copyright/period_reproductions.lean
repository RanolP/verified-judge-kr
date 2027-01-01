import VerifiedJudgeKr.Copyright.Rules

/-! 시기 조건이 없는 규칙: 조문이 그 요건을 두기 전의 행위일을 가진 세계에서도 결론이 선다(L1).
L2, L4, L5는 2027-01에 적용 법률 조건을 더해 이제 서지 않는다.
`lake env lean docs/copyright/period_reproductions.lean`. 설명은 `docs/statute_version_copyright_ltx106.md`. -/

namespace VJK.Copyright.Ledger

/-- L1: '일시적 복제'가 복제에 든 것은 2012. 3. 15.부터다. -/
example : Infringes { World.base with actDate := some 20100101, workUndisputed := True, holderUndisputed := True, ramCopyMadeByRunning := True } .reproduction :=
  ⟨.undisputed (by simp [World.base]), .undisputed (by simp [World.base]),
    .temporaryRam (by simp [World.base]), .noLicense (by simp [World.base])⟩

/-- L2: 편집저작물작성권의 양도 추정 제외는 2007. 6. 29. 뒤에는 없다. -/
example : ¬ CompilationRightNotInfringed { World.base with
    actDate := some 20100101, claimsCompilationRight := True, economicRightsAssigned := True } := by
  intro h; cases h <;> simp_all [World.base]

/-- L4: 2000. 7. 1. 전에는 전송이 방송에 들었다. -/
example : ¬ NonProfitExemptionInapplicable { World.base with actDate := some 19990101, postedOnline := True } := by
  intro h; cases h <;> simp_all [World.base]

/-- L5: '특정 다수인'을 공중에 넣은 정의는 2007. 6. 29.부터다. -/
example : ¬ CommunicationToPublic { World.base with
    actDate := some 20050101, continuedServiceToBuyers := True, serverSendsStoredFile := True, buyersAreMany := True } := by
  intro h; cases h <;> simp_all [World.base]

end VJK.Copyright.Ledger

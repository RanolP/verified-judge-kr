import VerifiedJudgeKr.Copyright.Rules

/-! 이용 종류 추가 확인. 고치기 전 상태는 이 파일의 이전 커밋들. 링크의 비침해는 그 행위에만 서고 같은 세계의 복제 침해와는 다른 행위의
결론이다. 게시공간 사업자의 방조책임 부정은 삭제·차단의무가 없다는 판단이 있어야 선다. `lake env lean docs/copyright/use_kind_extra_reproductions.lean`. -/

namespace VJK.Copyright.Ledger

@[simp] def work : World :=
  { World.base with
    workUndisputed := True
    holderUndisputed := True }

/-- 복제·배포만 있는 세계에서는 공연 허락의 전제로 침해가 서지 않는다. -/
theorem circumvented_copy (a : Act) : ¬ Infringes
    { work with copiedAndDistributed := True, holderLicense := True,
                licensePremisedOnProtection := True, usedCircumventionDevice := True } a := by
  intro h
  have h3 := h.2.2.1
  have h4 := h.2.2.2
  cases h4 <;> cases h3 <;> simp_all [World.base]

/-- 링크 말고 허락 없는 복제·배포도 있는 세계: 링크는 침해 아님, 복제는 침해. -/
theorem link_and_copy :
    let w : World := { work with providedLinkOnly := True, copiedAndDistributed := True }
    NotInfringes w .link ∧ Infringes w .reproduction :=
  ⟨.noUse (.link trivial), .undisputed trivial, .undisputed trivial, .copied trivial, .noLicense (fun h => h)⟩

theorem notShownStored_and_copy :
    let w : World := { work with storedThumbAndAddressOnly := True, copiedAndDistributed := True }
    NotInfringes w .link ∧ Infringes w .reproduction :=
  ⟨.noUse (.notShownStored trivial (fun h => h)),
    .undisputed trivial, .undisputed trivial, .copied trivial, .noLicense (fun h => h)⟩

theorem linkTarget_and_copy :
    let w : World := { work with onlyTargetOfUserLinks := True, copiedAndDistributed := True }
    NotInfringes w .link ∧ Infringes w .reproduction :=
  ⟨.noUse (.linkTarget trivial), .undisputed trivial, .undisputed trivial, .copied trivial, .noLicense (fun h => h)⟩

/-- 게시공간을 제공했다는 것만으로는 방조책임 부정이 서지 않는다: 불법성을 쉽게 알 수 있었고 관리·통제가 가능했던 세계. -/
theorem hosted_alone_not_noOmissionAiding :
    ¬ NoOmissionAiding { work with onlyHostedMemberPosts := True, infringementEasilyKnown := True,
                                   manageControlFeasible := True } := by
  rintro ⟨_, hd⟩
  cases hd <;> simp_all [World.base]

/-- 설계도서 이용권은 남지만, 그것만으로 '침해 아님'은 서지 않는다. -/
theorem retained_store :
    let w : World := { work with designsDelivered := True, designFeeLargelyPaid := True, constructionAdvanced := True,
                                 stoppingCausesGreatLoss := True, completedPartBenefitsOwner := True,
                                 playedMusicInStore := True }
    LicenseRetained w ∧ (∀ a, ¬ NotInfringes w a) ∧ Infringes w .performance := by
  intro w
  refine ⟨.buildingDesign trivial trivial trivial trivial trivial, ?_,
    .undisputed trivial, .undisputed trivial, .storeMusic trivial, .noLicense (fun h => h)⟩
  intro a h
  cases h with
  | noWork h => cases h <;> simp_all [w, World.base]
  | noRight h => cases h <;> simp_all [w, World.base]
  | noReproduction h => cases h
  | notSimilar h => cases h <;> simp_all [w, World.base]
  | noUse h => cases h <;> simp_all [w, World.base]
  | noUseNoDuty h _ => cases h <;> simp_all [w, World.base]
  | jointAuthor h => cases h; simp_all [w, World.base]
  | expiredAbroad d h _ _ => simp_all [w, World.base]

end VJK.Copyright.Ledger

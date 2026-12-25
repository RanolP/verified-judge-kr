import VerifiedJudgeKr.Copyright.Rules

/-! 이용 종류 추가 확인(고치기 전). `lake env lean docs/copyright/use_kind_extra_reproductions.lean`. -/

namespace VJK.Copyright.Ledger

@[simp] def work : World :=
  { World.base with
    workUndisputed := True
    holderUndisputed := True }

/-- 복제·배포는 허락받았고 공연은 없는데, 공연 허락의 전제(2015도3352 s19)만으로 침해가 선다. -/
theorem circumvented_copy : Infringes
    { work with copiedAndDistributed := True, holderLicense := True,
                licensePremisedOnProtection := True, usedCircumventionDevice := True } :=
  ⟨.undisputed trivial, .undisputed trivial, .copyDistribute trivial, .circumvented trivial trivial⟩

/-- 링크 말고 허락 없는 복제·배포도 있는 세계에서 '침해 아님'과 '침해'가 함께 선다. -/
theorem link_and_copy :
    let w : World := { work with providedLinkOnly := True, copiedAndDistributed := True }
    NotInfringes w ∧ Infringes w :=
  ⟨.noUse (.link trivial), .undisputed trivial, .undisputed trivial, .copyDistribute trivial, .noLicense (fun h => h)⟩

theorem notShownStored_and_copy :
    let w : World := { work with storedThumbAndAddressOnly := True, copiedAndDistributed := True }
    NotInfringes w ∧ Infringes w :=
  ⟨.noUse (.notShownStored trivial (fun h => h)),
    .undisputed trivial, .undisputed trivial, .copyDistribute trivial, .noLicense (fun h => h)⟩

theorem linkTarget_and_copy :
    let w : World := { work with onlyTargetOfUserLinks := True, copiedAndDistributed := True }
    NotInfringes w ∧ Infringes w :=
  ⟨.noUse (.linkTarget trivial), .undisputed trivial, .undisputed trivial, .copyDistribute trivial, .noLicense (fun h => h)⟩

/-- 회원 게시물의 공간 제공과 별개로 피고가 직접 게시한 것이 있는 세계. -/
theorem hostOnly_and_posted :
    let w : World := { work with onlyHostedMemberPosts := True, postedOnline := True }
    NotInfringes w ∧ Infringes w :=
  ⟨.noUse (.hostOnly trivial), .undisputed trivial, .undisputed trivial, .posted trivial, .noLicense (fun h => h)⟩

/-- 설계도서 이용권(99마7466, 건축공사)만으로 매장에서 음악을 튼 것까지 '침해 아님'이 된다. -/
theorem retained_store :
    let w : World := { work with designsDelivered := True, designFeeLargelyPaid := True, constructionAdvanced := True,
                                 stoppingCausesGreatLoss := True, completedPartBenefitsOwner := True,
                                 playedMusicInStore := True }
    LicenseRetained w ∧ NotInfringes w ∧ Infringes w := by
  intro w
  have h : LicenseRetained w := .buildingDesign trivial trivial trivial trivial trivial
  exact ⟨h, .retainedLicense h,
    .undisputed trivial, .undisputed trivial, .storeMusic trivial, .noLicense (fun h => h)⟩

end VJK.Copyright.Ledger

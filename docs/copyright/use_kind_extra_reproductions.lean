import VerifiedJudgeKr.Copyright.Rules

/-! 이용 종류 추가 확인(`circumvented`·`retainedLicense`는 고친 뒤, `NoUse`는 고치지 않음). 고치기 전 상태는 이 파일을 처음 넣은 커밋. `lake env lean docs/copyright/use_kind_extra_reproductions.lean`. -/

namespace VJK.Copyright.Ledger

@[simp] def work : World :=
  { World.base with
    workUndisputed := True
    holderUndisputed := True }

/-- 복제·배포만 있는 세계에서는 공연 허락의 전제로 침해가 서지 않는다. -/
theorem circumvented_copy : ¬ Infringes
    { work with copiedAndDistributed := True, holderLicense := True,
                licensePremisedOnProtection := True, usedCircumventionDevice := True } := by
  intro h
  have h4 := h.2.2.2
  cases h4 <;> simp_all [World.base]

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

/-- 설계도서 이용권은 남지만, 그것만으로 '침해 아님'은 서지 않는다. -/
theorem retained_store :
    let w : World := { work with designsDelivered := True, designFeeLargelyPaid := True, constructionAdvanced := True,
                                 stoppingCausesGreatLoss := True, completedPartBenefitsOwner := True,
                                 playedMusicInStore := True }
    LicenseRetained w ∧ ¬ NotInfringes w ∧ Infringes w := by
  intro w
  refine ⟨.buildingDesign trivial trivial trivial trivial trivial, ?_,
    .undisputed trivial, .undisputed trivial, .storeMusic trivial, .noLicense (fun h => h)⟩
  intro h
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

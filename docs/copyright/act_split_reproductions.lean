import VerifiedJudgeKr.Copyright.Rules

/-! 이용 행위를 가리지 않아, 한 행위에 관한 사실로 다른 행위의 결론이 서는 세계(고치기 전: 셋 다 선다).
`lake env lean docs/copyright/act_split_reproductions.lean`. -/

namespace VJK.Copyright.Ledger

@[simp] def work : World :=
  { World.base with workUndisputed := True, holderUndisputed := True }

/-- 복제·배포 사실만 있고 공연 사실이 없는데, 공연 쟁점(2023다290386 등)의 목표 `Infringes w`가 선다. -/
theorem performance_from_copy :
    let w : World := { work with copiedAndDistributed := True }
    ¬ w.playedMusicInStore ∧ Infringes w :=
  ⟨fun h => h, .undisputed trivial, .undisputed trivial, .copyDistribute trivial, .noLicense (fun h => h)⟩

/-- 링크 사실로 `NotInfringes w`가 선다. 같은 세계에 허락 없는 복제·배포가 있어 `Infringes w`도 선다. -/
theorem notInfringes_from_link :
    let w : World := { work with providedLinkOnly := True, copiedAndDistributed := True }
    NotInfringes w ∧ Infringes w :=
  ⟨.noUse (.link trivial), .undisputed trivial, .undisputed trivial, .copyDistribute trivial, .noLicense (fun h => h)⟩

/-- 음반제작자의 권리(복제·배포·전송 등, 공연권 없음)를 내려받기 사실에서 얻어, 매장 재생(공연)과 합쳐 침해가 선다. -/
theorem performance_right_from_download :
    let w : World := { World.base with workUndisputed := True, claimantProducedRecording := True,
                                       downloadedRecording := True, playedMusicInStore := True }
    Infringes w :=
  ⟨.undisputed trivial, .phonogramProducer trivial (Or.inl trivial), .storeMusic trivial, .noLicense (fun h => h)⟩

#print axioms performance_from_copy
#print axioms notInfringes_from_link
#print axioms performance_right_from_download

end VJK.Copyright.Ledger

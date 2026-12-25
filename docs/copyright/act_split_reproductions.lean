import VerifiedJudgeKr.Copyright.Rules

/-! 이용 행위를 나눈 뒤: 한 행위에 관한 사실로는 다른 행위의 결론이 서지 않는다.
고치기 전(이 파일을 처음 넣은 커밋)에는 같은 세계에서 결론이 섰다.
`lake env lean docs/copyright/act_split_reproductions.lean`. -/

namespace VJK.Copyright.Ledger

@[simp] def work : World :=
  { World.base with workUndisputed := True, holderUndisputed := True }

/-- 복제·배포 사실만으로는 공연 침해가 서지 않는다. 복제 침해는 선다. -/
theorem performance_from_copy :
    let w : World := { work with copiedAndDistributed := True }
    ¬ Infringes w .performance ∧ Infringes w .reproduction := by
  intro w
  refine ⟨?_, .undisputed trivial, .undisputed trivial, .copied trivial, .noLicense (fun h => h)⟩
  intro h
  have hu := h.2.2.1
  cases hu <;> simp_all [w, World.base]

/-- 링크 사실은 링크가 침해 아님만 말한다. 같은 세계의 복제에 대해서는 비침해가 서지 않는다. -/
theorem notInfringes_from_link :
    let w : World := { work with providedLinkOnly := True, copiedAndDistributed := True }
    NotInfringes w .link ∧ Infringes w .reproduction ∧ ¬ NotInfringes w .reproduction := by
  intro w
  refine ⟨.noUse (.link trivial),
    ⟨.undisputed trivial, .undisputed trivial, .copied trivial, .noLicense (fun h => h)⟩, ?_⟩
  intro h
  cases h with
  | noWork h => cases h <;> simp_all [w, World.base]
  | noRight h => cases h <;> simp_all [w, World.base]
  | noReproduction h => cases h
  | notSimilar h => cases h <;> simp_all [w, World.base]
  | noUse h => cases h
  | noUseNoDuty h _ => cases h
  | jointAuthor h => cases h; simp_all [w, World.base]
  | expiredAbroad d h _ _ => simp_all [w, World.base]

/-- 내려받기 사실과 음반제작자라는 사정으로는 공연 침해가 서지 않는다. -/
theorem performance_right_from_download :
    let w : World := { World.base with workUndisputed := True, claimantProducedRecording := True,
                                       downloadedRecording := True, playedMusicInStore := True }
    ¬ Infringes w .performance := by
  intro w h
  have hr := h.2.1
  cases hr <;> simp_all [w, World.base]

#print axioms performance_from_copy
#print axioms notInfringes_from_link
#print axioms performance_right_from_download

end VJK.Copyright.Ledger

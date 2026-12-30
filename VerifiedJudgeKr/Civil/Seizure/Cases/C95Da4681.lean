import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1995-09-26 선고 95다4681 (추심금)

원문: precedent-kr `민사/대법원/대법원_1995-09-26_95다4681.md` (sha256 `24ce6b9a4ccacd80…`).
문장 대장: `docs/seiz246/ledger/95다4681.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C95Da4681

namespace I1

/-!
## 쟁점 95다4681-1 — 보정용

법원의 결론: 압류 경합으로 무효가 되지 않는다
[s9] 원문: "위 소외 1의 전부명령이 유효하다고 본 원심판결은 정당하고"

이 판결이 스스로 세운 법리로 증명함: overlap_at_service
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1993.3.6. 소외 회사에 대한 금 20,287,803원의 채권의 보전을 위하여 소외 회사의 피고에 대한 위 공사대금 채권 중 같은 금액의 채권에 대하여 가압류결정을 받았고( 같은 달 9. 소외 회사에 송달됨), 소외 1도 같은 달 15. 위 공사도급 계약상의 공사대금 채권 금 2,960,418,000원 중 금 1,300,000,000원에 대하여 채권압류 및 전부명령을 받았는데 그 결정은 같은 달 16. 피고에게 송달된 사실, 위 전부명령의 송달후에도 소외 희만건설주식회사와 국가 등 다수의 채권자들이 위 공사대금 채권 중 도합 금 502,061,203원의 채권을 압류한 사실" -/
  f1 : w.rivals = [{ kind := .provisional, whole := some false, amount := some 20287803, timing := some .before }, { kind := .attachment, amount := some 502061203, timing := some .after }]
  /-- [s8] 원문: "공사대금을 금 2,960,418,000원으로 하되 이를 기성고에 따라 분할지급받기로 하는 공사도급계약을 체결하고 공사를 진행하던 중, 1993.9.27.경 부득이한 사정으로 공사를 중단하게 됨으로써 위 공사도급계약은 1993.12.11.경 적법하게 해제된 사실, 피고가 위 공사중단시까지의 기성고에 따라 소외 회사에게 지급하여야 할 공사대금채무는 금 2,631,065,593원으로 확정되었는데, 피고는 1992.10.15.부터 1993.2.25.까지 사이에 4차례에 걸쳐 합계 금 1,356,873,100원을 소외 회사에 지급" -/
  f2 : w.claimAmount = some 1603544900
  /-- [s8] 원문: "공사대금 채권 금 2,960,418,000원 중 금 1,300,000,000원에 대하여 채권압류 및 전부명령을 받았는데" -/
  f3 : w.seized = some 1300000000
  /-- [s8] 원문: "공사대금 채권 금 2,960,418,000원 중 금 1,300,000,000원에 대하여 채권압류 및 전부명령을 받았는데" -/
  f4 : w.seizedWhole = some false
  /-- [s8] 원문: "같은 달 15. 위 공사도급 계약상의 공사대금 채권 금 2,960,418,000원 중 금 1,300,000,000원에 대하여 채권압류 및 전부명령을 받았는데 그 결정은 같은 달 16. 피고에게 송달된 사실" -/
  f5 : w.servedOn = some 19930316
  /-- [s8] 원문: "채권압류 및 전부명령을 받았는데" -/
  f6 : w.order = some .transfer
  /-- [s8] 원문: "위 1993.3.16.을 기준으로 하여 볼 때, 원고의 가압류 금액과 위 소외 1의 압류 및 전부 금액을 합한 금액" -/
  f7 : ∀ r, r ∈ w.rivals → r.kind = .provisional → r.timing = some .before

theorem holding (w : World) (hf : Findings w) : NoOverlap w := by
  have _ := hf.f5
  have _ := hf.f6
  have _ := hf.f7
  refine ⟨by simp [hf.f1], Or.inr (Or.inr ⟨?_, by simp [hf.f4], by simp [hf.f1], 1603544900, 1300000000, hf.f2, hf.f3, ?_⟩)⟩
  · intro r hr
    rw [hf.f1] at hr
    simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl
    · exact Or.inr ⟨by simp [Rival.live, Rival.arrived, Rival.lapsed], rfl, by simp, 20287803, rfl⟩
    · exact Or.inl (by simp [Rival.live, Rival.arrived, Rival.lapsed])
  · simp [hf.f1, liveSum, Rival.live, Rival.arrived, Rival.lapsed]
    try decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    rivals := [{ kind := .provisional, whole := some false, amount := some 20287803, timing := some .before }, { kind := .attachment, amount := some 502061203, timing := some .after }]
    claimAmount := some 1603544900
    seized := some 1300000000
    seizedWhole := some false
    servedOn := some 19930316 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C95Da4681

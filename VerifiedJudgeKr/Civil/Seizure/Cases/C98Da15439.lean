import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1998-08-21 선고 98다15439 (전부금)

원문: precedent-kr `민사/대법원/대법원_1998-08-21_98다15439.md` (sha256 `9f499fd4c1948e9c…`).
문장 대장: `docs/seiz246/ledger/98다15439.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C98Da15439

namespace I1

/-!
## 쟁점 98다15439-1 — 보정용

법원의 결론: 전부명령은 효력이 있다(판결이 판단한 무효 사유가 서지 않는다)
[s20] 원문: "원고의 전부명령이 압류가 경합된 상태에서 이루어진 것으로서 무효라는 논지는 이유 없다"

이 판결이 스스로 세운 법리로 증명함: overlap_at_service
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "소외 2는 위 소외 1에 대한 금 20,000,000원의 채권의 집행보전을 위하여 1994. 12. 15. 위 임대차보증금반환채권 중 금 20,000,000원에 대하여 채권가압류결정을 받아 위 결정이 같은 달 16. 피고에게 송달되고" -/
  f1 : w.rivals = [{ kind := .provisional, whole := some false, amount := some 20000000, date := some 19941216 }]
  /-- [s8] 원문: "이 사건 여관을 임대차보증금 60,000,000원" -/
  f2 : w.claimAmount = some 60000000
  /-- [s8] 원문: "위 가압류채권액 중 금 27,554,794원에 대하여 가압류로부터 본압류로 전이하는 채권압류 및 전부명령을 받아" -/
  f3 : w.seized = some 27554794
  /-- [s8] 원문: "위 임대차보증금반환채권 중 금 32,000,000원에 대하여 채권가압류결정을 받아 위 결정이 같은 달 7. 피고에게 송달되고, 그 후 1995. 6. 22. 위 가압류채권액 중 금 27,554,794원에 대하여 가압류로부터 본압류로 전이하는 채권압류 및 전부명령을 받아" -/
  f4 : w.seizedWhole = some false
  /-- [s8] 원문: "1995. 6. 22. 위 가압류채권액 중 금 27,554,794원에 대하여 가압류로부터 본압류로 전이하는 채권압류 및 전부명령을 받아 위 결정이 같은 달 26. 피고에게 송달되어" -/
  f5 : w.servedOn = some 19950626
  /-- [s8] 원문: "같은 달 26. 피고에게 송달되어 그 무렵 확정된 사실" -/
  f6 : w.final = some true
  /-- [s8] 원문: "가압류로부터 본압류로 전이하는 채권압류 및 전부명령을 받아" -/
  f10 : w.order = some .transfer
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.rectified = none
  /-- [s8] 원문: "임대차보증금반환채권 중 위 대출금 상당인 금 50,000,000원에 대하여는 위 상환기간 내에 위 소외 1이 위 대출금을 변제하고 위 근저당권을 말소하여 주는 것을 정지조건(원심판결의 "해제조건"은 오기임이 분명하다)으로 하여 이를 반환하여 주기로 한 것" -/
  f8 : w.claim = some .conditional
  /-- [s20] 원문: "원고의 전부명령이 압류가 경합된 상태에서 이루어진 것으로서 무효라는 논지는 이유 없다" -/
  f9 : w.objections = [.overlap]

theorem holding (w : World) (hf : Findings w) : Stands w := by
  have hs : serviceDate w = some 19950626 := by simp [serviceDate, hf.f7, hf.f5]
  refine ⟨⟨hf.f10, Or.inl ⟨_, hs⟩, Or.inl hf.f6, Or.inr (Or.inl hf.f8)⟩, by simp [hf.f9], ?_⟩
  intro o ho
  rw [hf.f9] at ho
  simp only [List.mem_singleton] at ho
  subst ho
  show NoOverlap w
  have hl : Rival.live w { kind := .provisional, whole := some false, amount := some 20000000, date := some 19941216 } = some true := by
    simp [Rival.live, Rival.arrived, Rival.lapsed, hs, precedes]
    try decide
  refine ⟨by simp [hf.f1], Or.inr (Or.inr ⟨?_, by simp [hf.f4], 60000000, 27554794, hf.f2, hf.f3, ?_⟩)⟩
  · intro r hr
    rw [hf.f1] at hr
    simp only [List.mem_singleton] at hr
    subst hr
    exact Or.inr ⟨hl, rfl, by simp, 20000000, rfl⟩
  · simp [hf.f1, liveSum, hl]
    try decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    rivals := [{ kind := .provisional, whole := some false, amount := some 20000000, date := some 19941216 }]
    claimAmount := some 60000000
    seized := some 27554794
    seizedWhole := some false
    servedOn := some 19950626
    final := some true
    claim := some .conditional
    objections := [.overlap] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C98Da15439

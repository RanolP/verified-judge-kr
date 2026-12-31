import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1995-07-14 선고 94누15530 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-07-14_94누15530.md` (sha256 `4fe3a26c9f355124…`).
문장 대장: `docs/pit_onehouse/ledger/94누15530.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C94Nu15530

namespace I1

/-!
## 쟁점 94누15530-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s8] 원문: "이 사건 부동산은 원고를 구성원으로 하는 1세대가 국내에 1개의 주택을 소유하고 있는 경우로서 1세대 1주택에 해당되어 비과세대상이라고 판단하였는바, 이를 기록과 대조하여 살펴보면, 원심의 사실인정과 판단은 옳다고 여겨지고"

이 판결이 스스로 세운 법리로 증명함: household_unit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s8] 원문: "이를 계속 소유하여 오다가 1989.11.10. 위 부동산을 소외 2에게 매도하여 1990.1.5.자로 위 소외 2 명의의 소유권이전등기가 마쳐진 사실" -/
  f3 : ∃ t, w.transfer = some t ∧ 19891110 ≤ t ∧ t ≤ 19900105
  /-- [s8] 원문: "소외 1이 이 사건 부동산 외에 따로 1981.7.18. 부산 부산진구 (주소 1 생략) 지상 공동주택을 취득하였다가 1983.12.30.에 다시 제3자 앞으로 양도한 적은 있으나, 원고가 이 사건 부동산을 양도할 때에는 위 소외 1이나 원고 및 그 밖의 다른 세대원들도 이 사건 부동산 외에 다른 주택을 소유한 바는 없는 사실" -/
  f4 : w.others = [{ owner := .family, acquired := some 19810718, disposed := some 19831230 }]
  /-- [s8] 원문: "위 지상에 이 사건 주택을 건립하여" -/
  f5 : w.subject = .house
  /-- [s8] 원문: "1976.6.3. 위 지상에 이 사건 주택을 건립하여 자기 앞으로 소유권보존등기를 마친 후, 그 때부터 그의 아들인 원고와 함께 1세대를 이루어 오면서 원고가 이 사건 부동산을 타에 양도할 때까지 계속 거주하여 온 사실, 원고는 1987.8.13. 위 소외 1로부터 이 사건 토지 및 건물을 증여받아" -/
  f6 : w.memberAcquired = some 19760603

theorem holding (w : World) (hf : Findings w) : OneHouseByHousehold w := by
  obtain ⟨t, ht, h1, h2⟩ := hf.f3
  have hd := hf.f2
  refine ⟨by simp [Off, hd, ht]; exact Nat.lt_of_le_of_lt h2 (by decide), 19760603, hf.f6, by simp [SubjectOk, hf.f5], Or.inl ?_, t, Or.inl ⟨ht, Or.inl (by simp [hf.f5])⟩, ?_⟩
  · intro o ho
    simp [hf.f4] at ho
    subst ho
    intro ⟨_, _, h⟩
    have h3 := h t ht
    simp [Holding.heldAt] at h3
    exact absurd (Nat.lt_of_le_of_lt h1 h3.2) (by decide)
  · refine Or.inr (Or.inr (Or.inl ⟨?_, ?_, Or.inr (Or.inl ⟨19760603, Or.inl rfl, Nat.le_trans (by decide) h1⟩)⟩))
    · simp [On, hd, ht]; exact Nat.le_trans (by decide) h1
    · simp [Off, hd, ht]; exact Nat.lt_of_le_of_lt h2 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 19891110
    memberAcquired := some 19760603
    others := [{ owner := .family, acquired := some 19810718, disposed := some 19831230 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C94Nu15530

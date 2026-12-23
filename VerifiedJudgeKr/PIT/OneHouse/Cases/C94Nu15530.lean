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

**미증명** (rule_gap): 법원은 '1세대 1주택의 소유 및 거주요건은 1세대를 단위로 보아야 하고, 세대원 간에 증여 등으로 소유권자가 달라져도 소유권자별로 따로 볼 것은 아니다'는 법리로, 어머니가 1976. 6. 3. 건립해 소유하고 세대가 계속 거주한 기간을 원고(1987. 8. 13. 증여로 취득)의 기간으로 보아 비과세로 판단했다. 규칙의 보유기간(HoldBy)은 양도 주택의 취득일(w.acquired) 하나로만 계산하고, 같은 세대원이 먼저 소유한 기간을 통산하는 법리가 없다(rules.json의 doctrines에도 없음). 원고 자신의 취득일(1987. 8. 13.)을 w.acquired로 적으면 양도 때까지 3년에 못 미쳐 법원과 반대 결론이 되고, 1976. 6. 3.을 적는 것은 규칙에 없는 법리를 전제에 숨기는 것이라 어느 쪽도 적지 않았다. 양도일 현재 다른 주택이 없다는 부분(Alone)만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s8] 원문: "이를 계속 소유하여 오다가 1989.11.10. 위 부동산을 소외 2에게 매도하여 1990.1.5.자로 위 소외 2 명의의 소유권이전등기가 마쳐진 사실" -/
  f3 : ∃ t, w.transfer = some t ∧ 19891110 ≤ t
  /-- [s8] 원문: "소외 1이 이 사건 부동산 외에 따로 1981.7.18. 부산 부산진구 (주소 1 생략) 지상 공동주택을 취득하였다가 1983.12.30.에 다시 제3자 앞으로 양도한 적은 있으나, 원고가 이 사건 부동산을 양도할 때에는 위 소외 1이나 원고 및 그 밖의 다른 세대원들도 이 사건 부동산 외에 다른 주택을 소유한 바는 없는 사실" -/
  f4 : w.others = [{ owner := .family, acquired := some 19810718, disposed := some 19831230 }]
  /-- [s8] 원문: "위 지상에 이 사건 주택을 건립하여" -/
  f5 : w.subject = .house

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Alone w := by
  intro o ho
  simp [hf.f4] at ho
  subst ho
  intro ⟨_, _, h⟩
  obtain ⟨t, ht, hle⟩ := hf.f3
  have h2 := h t ht
  simp [Holding.heldAt] at h2
  exact absurd (Nat.lt_of_le_of_lt hle h2.2) (by decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 19891110
    others := [{ owner := .family, acquired := some 19810718, disposed := some 19831230 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · simp [model, World.base]
  · simp [model, World.base]
  · exact ⟨19891110, rfl, by decide⟩
  · simp [model, World.base]
  · simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C94Nu15530

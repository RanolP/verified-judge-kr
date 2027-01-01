import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2002-10-11 선고 2002다20957 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2002-10-11_2002다20957.md` (sha256 `517826ce77fb3da9…`).
문장 대장: `docs/lease3/ledger/2002다20957.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2002Da20957

namespace I1

/-!
## 쟁점 2002다20957-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s10] 원문: "원심의 위와 같은 사실인정 및 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: unit_part_registration
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 임차한 상층 부분인 502호" -/
  f1 : w.leased = true
  /-- [s12] 원문: "이 사건 임차주택 내에 가재도구의 일부를 남겨둔 채" -/
  f2 : w.premises = .dwelling
  /-- [s12] 원문: "이 사건 임차주택 내에 가재도구의 일부를 남겨둔 채 문을 잠그고, 1999. 3. 8. 어머니가 거주하는 곳으로 이사를 하였는데" -/
  f3 : ∃ x : Nat, w.delivered = some x
  /-- [s9] 원문: "원고가 402호로 주민등록 전입신고를 한 것" -/
  f4 : ∃ y : Nat, w.registered = some y
  /-- [s14] 원문: "피고는 직권말소 이전에 이 사건 건물 중 하층 부분에 대하여 임차권을 취득한 후순위 임차인으로서 재등록 후 이 사건 건물을 낙찰받은 사실" -/
  f5 : w.rival = .auctionBuyer
  /-- [s9] 원문: "원고가 402호로 주민등록 전입신고를 한 것" -/
  f6 : w.labelAsRegistry = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고가 임차한 상층 부분인 502호는 피고가 임차한 하층 부분과 함께 이 사건 건물인 402호의 일부를 이루고 있다 할 것이므로" -/
  a1 : w.partOfUnit

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Perfected w ∧ LabelNotice w := by
  obtain ⟨x, hx⟩ := hf.f3
  obtain ⟨y, hy⟩ := hf.f4
  exact ⟨⟨max x y, x, y, hx, hy, Nat.le_max_left _ _, Nat.le_max_right _ _⟩, ⟨y, hy⟩, Or.inr ⟨hf.f6, ha.a1⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivered := some 19990101
    registered := some 19990101
    rival := .auctionBuyer
    labelAsRegistry := true
    partOfUnit := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2002다20957-2 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s14] 원문: "피고에 대한 관계에서 원고의 대항력은 계속 유지되었다고 보아야 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: cancel_restored
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 임차한 상층 부분인 502호" -/
  f1 : w.leased = true
  /-- [s12] 원문: "이 사건 임차주택 내에 가재도구의 일부를 남겨둔 채" -/
  f2 : w.premises = .dwelling
  /-- [s12] 원문: "이 사건 임차주택 내에 가재도구의 일부를 남겨둔 채 문을 잠그고, 1999. 3. 8. 어머니가 거주하는 곳으로 이사를 하였는데" -/
  f3 : ∃ x : Nat, w.delivered = some x
  /-- [s9] 원문: "원고가 402호로 주민등록 전입신고를 한 것" -/
  f4 : ∃ y : Nat, w.registered = some y
  /-- [s14] 원문: "피고는 직권말소 이전에 이 사건 건물 중 하층 부분에 대하여 임차권을 취득한 후순위 임차인으로서 재등록 후 이 사건 건물을 낙찰받은 사실" -/
  f5 : w.rival = .auctionBuyer
  /-- [s12] 원문: "1999. 4. 17. 원고의 주민등록을 직권 말소한 사실" -/
  f6 : w.cancelledOn = some 19990417
  /-- [s12] 원문: "1999. 7. 9. 이 사건 건물로 재등록이 이루어진 사실" -/
  f7 : w.restoredOn = some 19990709
  /-- [s14] 원문: "원고가 주민등록이 직권말소된 후 이의를 제기하여 이 사건 건물에 재등록이 이루어졌고" -/
  f8 : w.restoredOnObjection = true
  /-- [s14] 원문: "피고는 직권말소 이전에 이 사건 건물 중 하층 부분에 대하여 임차권을 취득한 후순위 임차인으로서 재등록 후 이 사건 건물을 낙찰받은 사실" -/
  f9 : ∃ i j : Nat, w.rivalInterests = [i, j] ∧ i < 19990417 ∧ 19990709 ≤ j

theorem holding (w : World) (hf : Findings w) : Perfected w ∧ CancelCured w := by
  obtain ⟨x, hx⟩ := hf.f3
  obtain ⟨y, hy⟩ := hf.f4
  obtain ⟨i, j, hl, hi, hj⟩ := hf.f9
  refine ⟨⟨max x y, x, y, hx, hy, Nat.le_max_left _ _, Nat.le_max_right _ _⟩, 19990417, 19990709, hf.f6, hf.f7, hf.f8, ?_, ?_⟩
  · rw [hl]; simp
  · intro k hk
    rw [hl] at hk
    simp at hk
    rcases hk with rfl | rfl
    · exact Or.inl hi
    · exact Or.inr hj

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivered := some 19970101
    registered := some 19970101
    rival := .auctionBuyer
    cancelledOn := some 19990417
    restoredOn := some 19990709
    restoredOnObjection := true
    rivalInterests := [19980101, 20000101] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, ⟨_, rfl⟩, ⟨_, rfl⟩, rfl, rfl, rfl, rfl, ⟨19980101, 20000101, rfl, by decide, by decide⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Lease.Cases.C2002Da20957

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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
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

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고가 402호로 주민등록 전입신고를 한 것은 임차주택에 관한 임대차의 공시방법으로서 유효하다고 판단하였다" -/
  a1 : ∀ y : Nat, w.registered = some y → w.regPublic y

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Perfected w ∧ RegNotice w := by
  obtain ⟨x, hx⟩ := hf.f3
  obtain ⟨y, hy⟩ := hf.f4
  exact ⟨⟨max x y, x, y, hx, hy, Nat.le_max_left _ _, Nat.le_max_right _ _⟩, y, hy, ha.a1 y hy⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivered := some 19990101
    registered := some 19990101
    rival := .auctionBuyer }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2002다20957-2 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s14] 원문: "피고에 대한 관계에서 원고의 대항력은 계속 유지되었다고 보아야 할 것이므로"

**미증명** (rule_gap): 쟁점은 주민등록이 직권말소(1999. 4. 17.)되었다가 이의로 재등록(1999. 7. 9.)된 경우 대항력이 소급하여 유지되는가다. 규칙에는 직권말소와 재등록의 소급효가 없다(lostDate는 임차인이 스스로 옮긴 경우만 담고, rules_notes가 이 법리를 규칙 밖으로 적었다). 또 OppRequisites w에 필요한 인도일·전입신고일·소멸하는 최선순위 권리의 등기일이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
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

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : LeaseCovered w ∧ Perfected w := by
  obtain ⟨x, hx⟩ := hf.f3
  obtain ⟨y, hy⟩ := hf.f4
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, max x y, x, y, hx, hy, Nat.le_max_left _ _, Nat.le_max_right _ _⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivered := some 19990101
    registered := some 19990101
    rival := .auctionBuyer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Lease.Cases.C2002Da20957

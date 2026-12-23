import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2008-05-15 선고 2007다23203 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2008-05-15_2007다23203.md` (sha256 `6c8e0ec17ab856b2…`).
문장 대장: `docs/lease3/ledger/2007다23203.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2007Da23203

namespace I1

/-!
## 쟁점 2007다23203-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s8] 원문: "원고가 주택임대차보호법상 소액임차인으로 보호받을 수 없다고 볼 수는 없다고 할 것이다"

**미증명** (no_facts): SmallTenant는 상대방 담보물권의 취득일(시행령 구간)과 주택 소재지(지역 구분)가 있어야 보증금 상한과 견줄 수 있는데, 판결문에 피고 근저당권의 설정일과 주택 소재지를 말하는 구절이 없다. 법원도 소액임차인으로 보호받을 수 없다고 볼 수 없다고만 하고 파기환송했다. 이 법이 적용되는 임대차라는 점, 경매신청 등기 전에 대항요건을 갖췄다는 점, 제도 악용이 아니라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "그 후 원고는 2004. 6.경 소외인과 사이에 이 사건 주택에 관하여 임대차보증금은 40,000,000원으로 하는 임대차계약서를 다시 작성하고" -/
  f1 : w.leased = true
  /-- [s8] 원문: "이 사건 주택에 관하여 임대차보증금은 40,000,000원으로 하는 임대차계약서를 다시 작성하고" -/
  f2 : w.premises = .dwelling
  /-- [s8] 원문: "임대차보증금은 40,000,000원으로 하는 임대차계약서를 다시 작성하고" -/
  f3 : w.deposit = some 40000000
  /-- [s8] 원문: "원고가 2004. 5. 15.경 이 사건 주택을 인도받아 같은 달 17. 전입신고를 마친 사실" -/
  f4 : ∃ x : Nat, w.delivered = some x ∧ x ≤ 20040517
  /-- [s8] 원문: "원고가 2004. 5. 15.경 이 사건 주택을 인도받아 같은 달 17. 전입신고를 마친 사실" -/
  f5 : w.registered = some 20040517
  /-- [s8] 원문: "2004. 6. 11. 위 임대차계약서에 확정일자를 받았는데" -/
  f6 : w.fixedDate = some 20040611
  /-- [s8] 원문: "피고의 신청에 의하여 2004. 7. 8. 이 사건 주택에 관한 부동산임의경매개시결정이 내려져, 같은 달 15. 임의경매개시결정등기가 경료된 사실" -/
  f7 : w.auctionReg = some 20040715
  /-- [s8] 원문: "이 사건 임차부분에 설정된 피고의 근저당권" -/
  f8 : w.rival = .secured

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "보증금만 감액한 이 사건 임대차계약의 주된 목적 역시 주택의 사용·수익에 있다고 볼 것이고" -/
  a1 : ¬ w.abusive

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : LeaseCovered w ∧ AuctionTimely w ∧ ¬ Abuse w := by
  obtain ⟨x, hx, hle⟩ := hf.f4
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, ⟨20040715, 20040517, hf.f7, by decide, x, 20040517, hx, hf.f5, hle, Nat.le_refl _⟩, fun h => ha.a1 h.2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 40000000
    delivered := some 20040515
    registered := some 20040517
    fixedDate := some 20040611
    auctionReg := some 20040715
    rival := .secured }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2007Da23203

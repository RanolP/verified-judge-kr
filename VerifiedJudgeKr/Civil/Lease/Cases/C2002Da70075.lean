import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2003-04-25 선고 2002다70075 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2003-04-25_2002다70075.md` (sha256 `e8014164afdb6428…`).
문장 대장: `docs/lease3/ledger/2002다70075.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2002Da70075

namespace I1

/-!
## 쟁점 2002다70075-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s11] 원문: "이 사건 아파트에 소외 4의 대항력 있는 임차권의 존속이라는 부담이 발생하게 된 사정"

**미증명** (no_facts): OppRequisites w는 경매로 소멸하는 최선순위 권리의 등기일(seniorDate)이 있어야 한다. 판결문은 1998. 5. 29. 근저당권이 대금지급기일 전인 2001. 1. 6. 말소되었다고만 하고, 그 뒤 남은 권리 가운데 무엇이 낙찰로 소멸하는 최선순위 권리인지(1999. 10. 18. 근저당권인지, 강제경매 신청채권자의 가압류 등 다른 권리가 있는지) 말하는 구절이 없다. 인도일도 ‘1999. 6.경’으로만 적혀 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "소외 3은 1999. 6.경 피고로부터 이 사건 아파트를 임차보증금 7,000만 원에 임차하여" -/
  f1 : w.leased = true
  /-- [s7] 원문: "이 사건 아파트를 임차보증금 7,000만 원에 임차하여" -/
  f2 : w.premises = .dwelling
  /-- [s7] 원문: "임차보증금 7,000만 원" -/
  f3 : w.deposit = some 70000000
  /-- [s7] 원문: "처인 소외 4를 비롯한 가족들과 함께 입주하였고" -/
  f4 : ∃ x : Nat, w.delivered = some x
  /-- [s7] 원문: "1999. 6.경 피고로부터 이 사건 아파트를 임차보증금 7,000만 원에 임차하여 처인 소외 4를 비롯한 가족들과 함께 입주하였고, 같은 해 6. 29. 소외 4가 이 사건 아파트로 전입신고를 마쳤는데" -/
  f5 : w.registered = some 19990629
  /-- [s7] 원문: "원고가 2000. 12. 13. 실시된 입찰기일에 최고가로 입찰하여 같은 달 20. 낙찰허가결정이 고지되었고" -/
  f6 : w.rival = .auctionBuyer
  /-- [s7] 원문: "2001. 1. 5.경 선순위 근저당권자인 수산업협동조합중앙회에 피담보채무를 변제하고 같은 달 6. 근저당권설정등기를 말소시켰고, 원고는 대금지급기일인 같은 달 10. 대금을 지급하고 이 사건 아파트의 소유권을 취득한 사실" -/
  f7 : w.rivalDate = some 20010110
  /-- [s7] 원문: "이 사건 아파트가 원래 피고의 소유로서" -/
  f8 : w.lessor = .owner

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : LeaseCovered w ∧ Perfected w := by
  obtain ⟨x, hx⟩ := hf.f4
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, 19990629 + x, x, 19990629, hx, hf.f5, by omega, by omega⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 70000000
    delivered := some 19990601
    registered := some 19990629
    rival := .auctionBuyer
    rivalDate := some 20010110 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2002Da70075

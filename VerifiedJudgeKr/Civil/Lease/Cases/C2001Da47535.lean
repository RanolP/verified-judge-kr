import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2002-01-08 선고 2001다47535 (건물명도)

원문: precedent-kr `민사/대법원/대법원_2002-01-08_2001다47535.md` (sha256 `ed99d538d6f34eb4…`).
문장 대장: `docs/lease3/ledger/2001다47535.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2001Da47535

namespace I1

/-!
## 쟁점 2001다47535-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s16] 원문: "원심은 이와 다른 견해에서 피고는 법상의 보호대상인 임차인이 아니라고 판단하였으므로 이에는 분명 법 제3조 제1항 소정의 대항력에 관한 법리를 오해한 위법이 있다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: debt_deposit_lease
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1997. 11. 6. 소외인으로부터 이 사건 아파트를 임차하기로 하여 소외인과 임대차보증금 1억 1,500만 원, 임대차기간 1997. 11. 22.부터 24개월로 하는 임대차계약을 체결하고" -/
  f1 : w.leased = true
  /-- [s9] 원문: "이 사건 아파트를 임차하기로 하여" -/
  f2 : w.premises = .dwelling
  /-- [s9] 원문: "임대차보증금 1억 1,500만 원" -/
  f3 : w.deposit = some 115000000
  /-- [s9] 원문: "1997. 11. 19. 주민등록 전입신고를 마쳤다" -/
  f4 : w.registered = some 19971119
  /-- [s11] 원문: "원고는 1999. 9. 20. 국세채권에 기한 공매절차에서 이 사건 아파트를 매수하여" -/
  f5 : w.rival = .auctionBuyer
  /-- [s9] 원문: "피고는 1996년경 소외인에게 1억 5,000만 원을 대여하였다가 이를 변제 받지 못하자, 1997. 11. 6. 소외인으로부터 이 사건 아파트를 임차하기로 하여" -/
  f6 : w.debtLease = true

theorem holding (w : World) (hf : Findings w) : DebtLeaseCovered w := by
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, hf.f6⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 115000000
    registered := some 19971119
    rival := .auctionBuyer
    debtLease := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2001Da47535

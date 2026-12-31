import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1994-06-24 선고 94다3155 (전세보증금)

원문: precedent-kr `민사/대법원/대법원_1994-06-24_94다3155.md` (sha256 `a2c34908688b0e1f…`).
문장 대장: `docs/lease3/ledger/94다3155.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C94Da3155

namespace I1

/-!
## 쟁점 94다3155-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s10] 원문: "원고는 제3자에 대하여 대항력을 취득하였다고 보아야 할 것"

이 판결이 스스로 세운 법리로 증명함: sublessee_registration
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "원고는 1990.10.1. 소외 1로부터 그의 소유인 이 사건 주택을 임차보증금 15,000,000원, 임차기간은 1990.10.15.부터 1년간으로 정하여 임차하기로 하는 임대차계약을 체결한 사실" -/
  f1 : w.leased = true
  /-- [s7] 원문: "그의 소유인 이 사건 주택을 임차보증금 15,000,000원" -/
  f2 : w.premises = .dwelling
  /-- [s7] 원문: "소외 1로부터 그의 소유인 이 사건 주택을" -/
  f3 : w.lessor = .owner
  /-- [s7] 원문: "임차보증금 15,000,000원" -/
  f4 : w.deposit = some 15000000
  /-- [s7] 원문: "피고는 1991.6.25.경 위 소외 1로부터 이 사건 주택을 매수하고 같은 해 7.29. 그의 명의로 소유권이전등기를 경료한 사실" -/
  f5 : w.rival = .transferee
  /-- [s7] 원문: "피고는 1991.6.25.경 위 소외 1로부터 이 사건 주택을 매수하고 같은 해 7.29. 그의 명의로 소유권이전등기를 경료한 사실" -/
  f6 : w.rivalDate = some 19910729
  /-- [s10] 원문: "위 소외 2에게 이 사건 주택을 전대하고" -/
  f7 : w.viaOther = true
  /-- [s7] 원문: "그로부터 위 소외 2가 이 사건 주택에 거주하는 데에 동의를 받은 사실" -/
  f8 : w.viaConsent = true
  /-- [s7] 원문: "위 소외 2는 1990.10.26.경 이 사건 주택으로 그의 주민등록을 이전하고" -/
  f9 : ∃ y : Nat, w.viaRegistered = some y ∧ y < 19910729
  /-- [s7] 원문: "1990.10.26.경 이 사건 주택으로 그의 주민등록을 이전하고 이 사건 주택에 거주하다가" -/
  f10 : ∃ x : Nat, w.viaDelivered = some x ∧ x < 19910729

theorem holding (w : World) (hf : Findings w) : ViaRequisites w := by
  obtain ⟨y, hy, hyr⟩ := hf.f9
  obtain ⟨x, hx, hxr⟩ := hf.f10
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, hf.f7, hf.f8, 19910729, x, y, by simp [refDate, hf.f5, hf.f6], hx, hy, hxr, hyr, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 15000000
    rivalDate := some 19910729
    viaOther := true
    viaConsent := true
    viaDelivered := some 19901026
    viaRegistered := some 19901026 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C94Da3155

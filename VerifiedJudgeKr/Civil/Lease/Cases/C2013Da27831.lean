import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2013-11-14 선고 2013다27831 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2013-11-14_2013다27831.md` (sha256 `ee5abedb9cd3e6ab…`).
문장 대장: `docs/lease3/ledger/2013다27831.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2013Da27831

namespace I1

/-!
## 쟁점 2013다27831-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s10] 원문: "경매법원으로서는 원고에게 일반채권자인 피고들보다 우선하여 배당을 실시하였어야 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고는 2008. 9. 10. 소외인으로부터 이 사건 주택을 보증금 8,000만 원, 임대차기간 2008. 9. 10.부터 2010. 9. 10.까지로 정하여 임차하고" -/
  f1 : w.leased = true
  /-- [s9] 원문: "소외인으로부터 이 사건 주택을 보증금 8,000만 원, 임대차기간 2008. 9. 10.부터 2010. 9. 10.까지로 정하여 임차하고" -/
  f2 : w.premises = .dwelling
  /-- [s9] 원문: "원고는 2008. 9. 10. 소외인으로부터 이 사건 주택을 보증금 8,000만 원, 임대차기간 2008. 9. 10.부터 2010. 9. 10.까지로 정하여 임차하고, 같은 날 이 사건 주택의 인도와 주민등록을 마치고" -/
  f3 : w.delivered = some 20080910
  /-- [s9] 원문: "원고는 2008. 9. 10. 소외인으로부터 이 사건 주택을 보증금 8,000만 원, 임대차기간 2008. 9. 10.부터 2010. 9. 10.까지로 정하여 임차하고, 같은 날 이 사건 주택의 인도와 주민등록을 마치고" -/
  f4 : w.registered = some 20080910
  /-- [s9] 원문: "원고는 2008. 9. 10. 소외인으로부터 이 사건 주택을 보증금 8,000만 원, 임대차기간 2008. 9. 10.부터 2010. 9. 10.까지로 정하여 임차하고, 같은 날 이 사건 주택의 인도와 주민등록을 마치고 임대차계약서에 확정일자를 받은 사실" -/
  f5 : w.fixedDate = some 20080910
  /-- [s9] 원문: "일반채권자인 피고들과 경매신청채권자인 원고에게 채권액의 비율대로 안분배당을 하여" -/
  f6 : w.rival = .unsecured
  /-- [s9] 원문: "이 사건 주택을 보증금 8,000만 원" -/
  f7 : w.deposit = some 80000000

theorem holding (w : World) (hf : Findings w) : PriRequisites w := by
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, Or.inl ⟨hf.f6, ⟨20080910, 20080910, 20080910, hf.f3, hf.f4, Nat.le_refl _, Nat.le_refl _⟩, 20080910, hf.f5⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivered := some 20080910
    registered := some 20080910
    fixedDate := some 20080910
    rival := .unsecured
    deposit := some 80000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2013Da27831

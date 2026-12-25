import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2000-02-11 선고 99다59306 (전부금)

원문: precedent-kr `민사/대법원/대법원_2000-02-11_99다59306.md` (sha256 `e80238662164e604…`).
문장 대장: `docs/lease3/ledger/99다59306.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C99Da59306

namespace I1

/-!
## 쟁점 99다59306-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s11] 원문: "임차인은 임차주택의 낙찰자인 피고에 대해 그 임차권의 효력을 주장할 수는 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: auction_senior, registration_notice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1996. 5. 2. 임차인은 소외 1의 처인 소외 2로 하는 임대차계약을 체결하였으며" -/
  f1 : w.leased = true
  /-- [s10] 원문: "이 사건 아파트는 피고에게 낙찰되어 피고는 1997. 11. 19. 낙찰대금을 완납하였다" -/
  f2 : w.rival = .auctionBuyer
  /-- [s11] 원문: "1996. 5. 7. 설정된 근저당권이 낙찰로 인하여 소멸" -/
  f3 : w.seniorDate = some 19960507
  /-- [s10] 원문: "피고는 1997. 11. 19. 낙찰대금을 완납하였다" -/
  f4 : w.rivalDate = some 19971119
  /-- [s10] 원문: "이 사건 아파트를 소외 3에게 매도하는 매매계약" -/
  f5 : w.premises = .dwelling

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "소외 2의 주민등록은 이 사건 아파트에 관하여 소외 3 명의의 소유권이전등기가 경료된 1996. 5. 7. 이전에는 주택임대차의 대항력 인정의 요건이 되는 적법한 공시방법으로서의 효력이 없고" -/
  a1 : ∀ d : Nat, d < 19960507 → ¬ w.regPublic d
  /-- [s14] 원문: "낙찰자가 임대차계약의 대항력을 부인하고 임대보증금 지급을 거절한다고 하여 이를 신의성실의 원칙에 위배된다고 할 수는 없고" -/
  a2 : ¬ w.denialBarred

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : OppDefeated w ∧ ¬ w.denialBarred := by
  exact ⟨Or.inr (Or.inr (Or.inl ⟨19960507, by simp [refDate, hf.f2, hf.f3], ha.a1⟩)), ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .auctionBuyer
    seniorDate := some 19960507
    rivalDate := some 19971119
    regPublic := fun d => 19960507 ≤ d }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C99Da59306

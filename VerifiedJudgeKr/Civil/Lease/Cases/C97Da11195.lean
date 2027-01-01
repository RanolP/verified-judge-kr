import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1997-08-29 선고 97다11195 (건물명도등)

원문: precedent-kr `민사/대법원/대법원_1997-08-29_97다11195.md` (sha256 `1faf338d20e4fa69…`).
문장 대장: `docs/lease3/ledger/97다11195.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C97Da11195

namespace I1

/-!
## 쟁점 97다11195-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s15] 원문: "피고로서는 경락인인 원고에게 대항하여 위 보증금을 반환받을 때까지 그 임대차관계의 존속을 주장할 수는 없다고 하더라도 다른 특별한 사정이 없는 이 사건에 있어서 위 배당이의소송이 종료하여 피고에 대한 배당표가 확정될 때까지는 원고에 대하여 이 사건 건물의 명도를 거절할 수 있다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: full_payment_no_residual, hold_until_settled
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고가 1994. 6. 2. 이 사건 건물의 명의수탁자인 소외 1로부터 이 사건 건물을 임대차보증금은 금 80,000,000원, 임차기간은 1994. 6. 16.부터 12개월로 정하여 임차한 다음" -/
  f1 : w.leased = true
  /-- [s8] 원문: "임대차보증금은 금 80,000,000원" -/
  f2 : w.deposit = some 80000000
  /-- [s8] 원문: "피고가 1994. 6. 2. 이 사건 건물의 명의수탁자인 소외 1로부터 이 사건 건물을 임대차보증금은 금 80,000,000원, 임차기간은 1994. 6. 16.부터 12개월로 정하여 임차한 다음, 같은 달 16.까지 위 임대차보증금 전액을 지급하고 입주하여 같은 해 7. 11. 주민등록을 마쳤다" -/
  f3 : w.registered = some 19940711
  /-- [s8] 원문: "1994. 6. 16.부터 12개월로 정하여 임차한 다음, 같은 달 16.까지 위 임대차보증금 전액을 지급하고 입주하여 같은 해 7. 11. 주민등록을 마쳤다" -/
  f4 : ∃ x : Nat, w.delivered = some x ∧ x ≤ 19940711
  /-- [s15] 원문: "경락인인 원고에게" -/
  f5 : w.rival = .auctionBuyer
  /-- [s11] 원문: "위 임대차보증금 80,000,000원에 대하여 배당요구를 하였고" -/
  f6 : w.demandedAll = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "그 순위에 따른 배당이 실시될 경우 보증금 80,000,000원 전액을 배당받을 수 있음을 알 수 있으므로" -/
  a1 : w.payable = some 80000000
  /-- [s15] 원문: "피고는 주택임대차보호법 제3조 제1항, 제3조의2 제1항 규정의 요건을 갖춤으로써 위 두 가지 권리를 겸유하고 있던 임차인으로서" -/
  a2 : OppRequisites w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : HoldUntilSettled w := by
  exact ⟨ha.a2, hf.f5, hf.f6, 80000000, 80000000, hf.f2, ha.a1, Nat.le_refl _⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 80000000
    registered := some 19940711
    delivered := some 19940616
    rival := .auctionBuyer
    demandedAll := true
    payable := some 80000000
    seniorDate := some 19950101 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨19940616, rfl, by decide⟩, rfl, rfl⟩, ⟨rfl, ?_⟩⟩
  exact ⟨⟨rfl, Or.inl rfl⟩, 19950101, rfl, ⟨19940711, by decide, 19940616, 19940711, rfl, rfl, by decide, by decide⟩, Or.inr (Or.inr (by decide)), notPreAct_of_auctionBuyer _ rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C97Da11195

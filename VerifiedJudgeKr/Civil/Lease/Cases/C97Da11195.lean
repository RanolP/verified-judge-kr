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
[s15] 원문: "피고로서는 경락인인 원고에게 대항하여 위 보증금을 반환받을 때까지 그 임대차관계의 존속을 주장할 수는 없다고 하더라도"

**미증명** (rule_gap): 법원은 피고가 대항요건과 확정일자를 갖춘 임차인이라고 보면서도, 우선변제권을 선택해 배당요구를 했고 순위에 따른 배당으로 보증금 전액을 배당받을 수 있으므로 경락인에게 보증금 반환 때까지 임대차의 존속을 주장할 수 없다고 했다(다만 배당표가 확정될 때까지는 명도를 거절할 수 있다고 하여 파기환송). 배당요구와 우선변제권 선택에 따른 대항의 제한은 규칙에 없다(OppDefeated의 네 사유 어디에도 들지 않는다). ¬ Opposable로 보더라도 소멸한 최선순위 권리의 등기일이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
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

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.leased = true ∧ Perfected w := by
  obtain ⟨x, hx, hle⟩ := hf.f4
  exact ⟨hf.f1, 19940711, x, 19940711, hx, hf.f3, hle, Nat.le_refl _⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 80000000
    registered := some 19940711
    delivered := some 19940616
    rival := .auctionBuyer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rfl
  · rfl
  · rfl
  · exact ⟨19940616, rfl, by decide⟩
  · rfl

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C97Da11195

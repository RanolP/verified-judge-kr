import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2003-07-25 선고 2003다25461 (건물명도등)

원문: precedent-kr `민사/대법원/대법원_2003-07-25_2003다25461.md` (sha256 `5b4ec7cfeb14bac4…`).
문장 대장: `docs/lease3/ledger/2003다25461.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2003Da25461

namespace I1

/-!
## 쟁점 2003다25461-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s8] 원문: "원고는 피고에게 대항할 수 없어 이 사건 주택의 임대인인 소외인의 지위를 승계한다고 보았는바, 위와 같은 원심의 판단은 앞서 본 법리에 따른 것으로서 정당하고"

**미증명** (no_facts): OppRequisites w에는 인도일(w.delivered)이 근저당권설정등기일(1997. 7. 28.) 전이어야 하는데, 판결문에 주택의 인도(입주)나 그 날짜를 말하는 구절이 없다(주민등록 전입신고일만 있다). 또 이 판결의 쟁점인 직권말소(1999. 2. 26.) 뒤 재등록(2000. 5. 31.)의 소급효는 규칙에 없다(직권말소는 lostDate에 넣지 않게 되어 있을 뿐이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 주택의 임차인인 피고" -/
  f1 : w.leased = true
  /-- [s8] 원문: "이 사건 주택의 임차인인 피고" -/
  f2 : w.premises = .dwelling
  /-- [s8] 원문: "피고가 1996. 4. 8. 이 사건 주택으로 주민등록 전입신고를 마쳤는데" -/
  f3 : w.registered = some 19960408
  /-- [s8] 원문: "이 사건 주택의 임의경매절차에서 2001. 4. 3. 이 사건 주택을 낙찰받아 같은 해 5. 10. 그 낙찰대금을 완납한 원고" -/
  f4 : w.rival = .auctionBuyer
  /-- [s8] 원문: "2001. 4. 3. 이 사건 주택을 낙찰받아 같은 해 5. 10. 그 낙찰대금을 완납한 원고" -/
  f5 : w.rivalDate = some 20010510
  /-- [s8] 원문: "1997. 7. 28. 경료된 근저당권에 기한 이 사건 주택의 임의경매절차" -/
  f6 : w.seniorDate = some 19970728

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : LeaseCovered w ∧ refDate w = some 19970728 ∧ ∃ y : Nat, w.registered = some y ∧ y < 19970728 := by
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, by simp [refDate, hf.f4, hf.f6], 19960408, hf.f3, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    registered := some 19960408
    rival := .auctionBuyer
    rivalDate := some 20010510
    seniorDate := some 19970728 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2003Da25461

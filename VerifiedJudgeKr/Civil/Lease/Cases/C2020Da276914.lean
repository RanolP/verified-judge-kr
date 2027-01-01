import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2023-06-29 선고 2020다276914 (임대차보증금)

원문: precedent-kr `민사/대법원/대법원_2023-06-29_2020다276914.md` (sha256 `215b255042c165ed…`).
문장 대장: `docs/lease3/ledger/2020다276914.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2020Da276914

namespace I1

/-!
## 쟁점 2020다276914-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s21] 원문: "소외인이 이 사건 주택의 소유권을 취득하기 전에 원고가 전출함으로써 대항력을 상실한 이상 임대인의 지위는 소외인에게 승계되지 아니하므로 피고가 잔여 임차보증금 반환의무를 부담한다"

이 판결이 스스로 세운 법리로 증명함: no_succession_without_opposability, tenant_may_decline
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고는 2016. 4. 4. 이 사건 주택의 소유자인 피고로부터 이 사건 주택을 보증금 185,000,000원, 임대차기간 2016. 4. 14.부터 2018. 4. 13.까지로 정하여 임차하면서" -/
  f1 : w.leased = true
  /-- [s9] 원문: "이 사건 주택의 소유자인 피고로부터 이 사건 주택을" -/
  f2 : w.premises = .dwelling
  /-- [s9] 원문: "이 사건 주택의 소유자인 피고로부터" -/
  f3 : w.lessor = .owner
  /-- [s9] 원문: "보증금 185,000,000원" -/
  f4 : w.deposit = some 185000000
  /-- [s10] 원문: "원고는 2016. 4. 14. 피고에게 보증금을 모두 지급한 후 확정일자를 받고 주민등록법상 전입신고를 마쳤으며" -/
  f5 : w.registered = some 20160414
  /-- [s10] 원문: "원고는 2016. 4. 14. 피고에게 보증금을 모두 지급한 후 확정일자를 받고" -/
  f6 : w.fixedDate = some 20160414
  /-- [s15] 원문: "원고는 2018. 8. 20. 다른 주택에 전입신고를 마침으로써 이 사건 주택에서 전출하였고" -/
  f7 : w.lostDate = some 20180820
  /-- [s13] 원문: "소외인은 이 사건 경매절차에서 최고가매수신고인이 되어 매각허가결정을 받은 다음" -/
  f8 : w.rival = .auctionBuyer
  /-- [s13] 원문: "2019. 5. 24. 매각대금을 완납하고 이 사건 주택에 관하여 소유권이전등기를 마쳤다" -/
  f9 : w.rivalDate = some 20190524

theorem holding (w : World) (hf : Findings w) : OppDefeated w ∧ PriorLessorLiable w := by
  have h : OppLost w := ⟨20180820, 20190524, hf.f7, hf.f9, by decide⟩
  exact ⟨Or.inr (Or.inr (Or.inr (Or.inl h))), Or.inr hf.f8, h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 185000000
    registered := some 20160414
    fixedDate := some 20160414
    lostDate := some 20180820
    rival := .auctionBuyer
    rivalDate := some 20190524 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2020Da276914

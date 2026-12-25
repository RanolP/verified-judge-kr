import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2000-09-29 선고 2000다37012 (건물명도)

원문: precedent-kr `민사/대법원/대법원_2000-09-29_2000다37012.md` (sha256 `ed507df0a25e2149…`).
문장 대장: `docs/lease3/ledger/2000다37012.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2000Da37012

namespace I1

/-!
## 쟁점 2000다37012-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s10] 원문: "주택임차인이 이미 취득한 대항력은 주민등록의 이전에도 불구하고 그대로 유지된다고 해석함이 상당하다"

**미증명** (no_facts): 후보 규칙의 Opposable은 경매 매수인에 대해 금반언이 아닐 것(¬DemandEstoppel, 곧 ¬buyerReliedOnDemand)을 요구한다. 판결문 전문에 매수인(원고)이 임차인의 배당요구를 믿었는지 말하는 구절이 없고 배당요구를 언급하는 문장도 없다. s10·s11의 대항력 유지는 결론이어서 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고는 1992. 9. 30. 소외 1로부터 그 소유인 이 사건 건물 일부를 보증금 20,000,000원, 기간 1992. 10. 30.부터 36개월간으로 정하여 임차하면서" -/
  f1 : w.leased = true
  /-- [s8] 원문: "피고는 1992. 9. 30. 소외 1로부터 그 소유인 이 사건 건물 일부를 보증금 20,000,000원, 기간 1992. 10. 30.부터 36개월간으로 정하여 임차하면서 같은 날 소외 1에게 위 보증금을 지급하고 위 건물에 입주하였으며" -/
  f2 : w.delivered = some 19920930
  /-- [s8] 원문: "1992. 11. 23. 이 사건 건물 소재지인 '서울 은평구 응암동 242의 108 14통 5반'으로 전입신고를 마쳤고" -/
  f3 : w.registered = some 19921123
  /-- [s8] 원문: "위 경매절차에서 원고가 1997. 11. 28. 낙찰허가결정을 선고받고 낙찰대금을 완납하여" -/
  f4 : w.rival = .auctionBuyer
  /-- [s8] 원문: "원고는 1995. 6. 24. 이 사건 건물에 관하여 1995. 6. 23. 근저당권설정계약을 원인으로 한 채권최고액 180,000,000원, 채무자 소외 2로 된 제1번 근저당권설정등기를 경료한 사실" -/
  f5 : w.seniorDate = some 19950624
  /-- [s8] 원문: "소외 1로부터 그 소유인 이 사건 건물 일부를" -/
  f6 : w.lessor = .owner
  /-- [s8] 원문: "보증금 20,000,000원" -/
  f7 : w.deposit = some 20000000
  /-- [s8] 원문: "이 사건 건물 소재지인 '서울 은평구 응암동 242의 108 14통 5반'" -/
  f8 : w.site = some .seoul
  /-- [s8] 원문: "피고의 동의를 받지 아니한 채 임의로 1995. 7. 18." -/
  f9 : w.movedDate = some 19950718

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원심이 확정한 바와 같이 주민등록이 주택임차인의 의사에 의하지 않고 제3자에 의하여 임의로 이전되었고" -/
  a1 : Housing w
  /-- [s10] 원문: "주민등록이 주택임차인의 의사에 의하지 않고 제3자에 의하여 임의로 이전되었고, 또 기록에 의하면 그와 같이 주민등록이 잘못 이전된 데 대하여 주택임차인에게 책임을 물을 만한 사유도 없다고 인정되므로" -/
  a2 : w.againstWill

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : LeaseCovered w ∧ EffectiveBefore w 19950624 ∧ MovedAgainstWill w := by
  exact ⟨⟨hf.f1, ha.a1⟩, effective_intro w 19950624 19920930 19921123 hf.f2 hf.f3 (by decide) (by decide),
    ⟨19950718, hf.f9⟩, ha.a2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivered := some 19920930
    registered := some 19921123
    rival := .auctionBuyer
    seniorDate := some 19950624
    deposit := some 20000000
    site := some .seoul
    movedDate := some 19950718
    againstWill := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base, Housing]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2000Da37012

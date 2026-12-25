import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2001-09-25 선고 2000다24078 (건물명도)

원문: precedent-kr `민사/대법원/대법원_2001-09-25_2000다24078.md` (sha256 `d9799cc736238f42…`).
문장 대장: `docs/lease3/ledger/2000다24078.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2000Da24078

namespace I1

/-!
## 쟁점 2000다24078-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s14] 원문: "2년 미만의 임대차기간이 만료되어 임대차가 종료되었음을 이유로 그 임차보증금에 관하여 우선변제를 청구할수 있다 할 것이고"

**미증명** (no_facts): 확정일자를 받은 날이 '그 무렵'으로만 적혀 있어 근저당권 설정등기일(1995. 8. 17.)보다 앞인지 말하는 구절이 없다(PriorityBefore의 f < r). 또 대법원은 이 임차인에게 우선변제권이 있다는 것을 일반론(s14, s15)과 전제(s16 '낙찰대금으로부터 우선변제를 받는 대신')로만 말했고, 구 법 제3조의2 제1항 단서의 임대차 종료 여부와 약정기간 만료 주장의 효과(구 법 제4조 제1항)는 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고는 1995. 7. 29. 이 사건 주택을 당시 소유자인 소외 1로부터 임차보증금 40,000,000원, 임차기간은 1995. 7. 31.부터 1996. 7. 30.까지로 정하여 임차한 다음" -/
  f1 : w.leased = true
  /-- [s8] 원문: "이 사건 주택을 당시 소유자인 소외 1로부터" -/
  f2 : w.premises = .dwelling
  /-- [s8] 원문: "피고는 1995. 7. 29. 이 사건 주택을 당시 소유자인 소외 1로부터 임차보증금 40,000,000원, 임차기간은 1995. 7. 31.부터 1996. 7. 30.까지로 정하여 임차한 다음, 같은 해 8월 3일까지 그 인도와 주민등록을 모두 마침" -/
  f3 : ∃ x y : Nat, w.delivered = some x ∧ w.registered = some y ∧ x ≤ 19950803 ∧ y ≤ 19950803
  /-- [s8] 원문: "당시 소유자인 소외 1로부터" -/
  f4 : w.lessor = .owner
  /-- [s8] 원문: "임차보증금 40,000,000원" -/
  f5 : w.deposit = some 40000000
  /-- [s8] 원문: "그 무렵 임대차계약서상 확정일자를 갖추었는데" -/
  f6 : ∃ f : Nat, w.fixedDate = some f
  /-- [s8] 원문: "주식회사 한국상호신용금고가 이 사건 주택에 대하여 1995. 8. 17. 자로 설정등기를 경료한 제1순위 근저당권자로서" -/
  f7 : w.rival = .secured
  /-- [s8] 원문: "1995. 8. 17. 자로 설정등기를 경료한 제1순위 근저당권자" -/
  f8 : w.rivalDate = some 19950817

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : LeaseCovered w ∧ EffectiveBefore w 19950817 := by
  obtain ⟨x, y, hx, hy, hxd, hyd⟩ := hf.f3
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, 19950803, by decide, x, y, hx, hy, hxd, hyd⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivered := some 19950803
    registered := some 19950803
    fixedDate := some 19950803
    deposit := some 40000000
    rival := .secured
    rivalDate := some 19950817 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2000다24078-2 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s16] 원문: "낙찰대금으로부터 우선변제를 받는 대신 낙찰자인 원고에 대하여 임차인으로서의 대항력을 행사하겠다는 것이므로, 이는 위의 법리에 따라 신의칙 위반으로 허용될 수 없다고 할 것이다"

**미증명** (no_facts): DemandEstoppel에는 매수인이 임차인의 배당요구를 믿었다는 것(buyerReliedOnDemand)이 필요한데, 이 매수인이 믿었다고 말하는 사실이나 판단 구절이 없다. s14·s15의 매수희망자의 신뢰는 일반론이고, s16은 피고의 배당요구와 뒤의 주장을 적은 뒤 '위의 법리에 따라 신의칙 위반'이라는 결론을 낸다. 가장 가까운 사실은 입찰명령에 첨부된 부동산목록에 임대차기간이 1996. 7. 30.까지로 표시되었다는 것(s9)이나 매수인이 이를 믿었다고 적지는 않았다. 원심(인천지법 99나1932)은 precedent-kr에 없다. 대항요건을 갖추었고 상대방이 경매 매수인이라는 것만 부분 증명했다. 같은 전제에서 요건 충족(OppRequisites w)은 서지만 Opposable w는 서지 않는다(Opposable은 금반언이 아닐 것을 요구한다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고는 1995. 7. 29. 이 사건 주택을 당시 소유자인 소외 1로부터 임차보증금 40,000,000원, 임차기간은 1995. 7. 31.부터 1996. 7. 30.까지로 정하여 임차한 다음" -/
  f1 : w.leased = true
  /-- [s8] 원문: "이 사건 주택을 당시 소유자인 소외 1로부터" -/
  f2 : w.premises = .dwelling
  /-- [s8] 원문: "피고는 1995. 7. 29. 이 사건 주택을 당시 소유자인 소외 1로부터 임차보증금 40,000,000원, 임차기간은 1995. 7. 31.부터 1996. 7. 30.까지로 정하여 임차한 다음, 같은 해 8월 3일까지 그 인도와 주민등록을 모두 마침" -/
  f3 : ∃ x y : Nat, w.delivered = some x ∧ w.registered = some y ∧ x ≤ 19950803 ∧ y ≤ 19950803
  /-- [s8] 원문: "당시 소유자인 소외 1로부터" -/
  f4 : w.lessor = .owner
  /-- [s8] 원문: "임차보증금 40,000,000원" -/
  f5 : w.deposit = some 40000000
  /-- [s8] 원문: "그 무렵 임대차계약서상 확정일자를 갖추었는데" -/
  f6 : ∃ f : Nat, w.fixedDate = some f
  /-- [s16] 원문: "낙찰자인 원고에 대하여" -/
  f7 : w.rival = .auctionBuyer
  /-- [s8] 원문: "1995. 8. 17. 자로 설정등기를 경료한 제1순위 근저당권자로서 1996. 8. 17. 인천지방법원 96타경61331호로 임의경매를 신청하여 이 사건 주택에 대한 경매절차가 개시되었다" -/
  f8 : w.seniorDate = some 19950817

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : LeaseCovered w ∧ Perfected w ∧ w.rival = .auctionBuyer := by
  obtain ⟨x, y, hx, hy, hxd, hyd⟩ := hf.f3
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, ⟨19950803, x, y, hx, hy, hxd, hyd⟩, hf.f7⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivered := some 19950803
    registered := some 19950803
    fixedDate := some 19950803
    deposit := some 40000000
    rival := .auctionBuyer
    seniorDate := some 19950817 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Lease.Cases.C2000Da24078

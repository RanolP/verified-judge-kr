import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2002-11-08 선고 2002다38361 (전세보증금·건물명도등)

원문: precedent-kr `민사/대법원/대법원_2002-11-08_2002다38361_38378.md` (sha256 `be1c12f12d050e7e…`).
문장 대장: `docs/lease3/ledger/2002다38361.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2002Da38361

namespace I1

/-!
## 쟁점 2002다38361-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s21] 원문: "원고는 위 임차권으로서 위 경매절차에서의 낙찰인 및 그 승계인에게 대항할 수 있다 할 것이다"

**미증명** (no_facts): 후보 규칙의 Opposable은 경매 매수인에 대해 금반언이 아닐 것(¬DemandEstoppel, 곧 ¬buyerReliedOnDemand)을 요구한다. 판결문 전문에 낙찰인(소외 3)이 임차인의 배당요구를 믿었는지 말하는 구절이 없다. s26의 배당은 가압류 해방공탁금에 대한 것이고 낙찰인의 신뢰와 무관하다. s23의 대항 가능은 결론이어서 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고와 소외 2 사이에 원고가 이 사건 주택 부분에 계속 거주하고 소외 2가 소외 1의 위 임대차보증금을 인수하여 대신 지급하기로 하는 묵시적 합의가 성립되어 있었다고 봄이 상당하고, 이는 실질적으로 원고와 소외 2가 새로운 임대차계약을 체결한 경우와 같다고 판단하였는바" -/
  f1 : w.leased = true
  /-- [s9] 원문: "이 사건 주택 부분을 임대차보증금 3,500만 원을 지급하고 임차하여 현재까지 이 사건 주택 부분에 거주하면서" -/
  f2 : w.premises = .dwelling
  /-- [s9] 원문: "임대차보증금 3,500만 원" -/
  f3 : w.deposit = some 35000000
  /-- [s9] 원문: "임차하여 현재까지 이 사건 주택 부분에 거주하면서 이를 점유하고 있으나, 임대차계약서상의 확정일자는 1994. 10. 10. 마쳤고, 전입신고는 위 근저당권설정 이후인 1996. 7. 3. 비로소 마쳤다" -/
  f4 : ∃ x : Nat, w.delivered = some x ∧ x ≤ 19960703
  /-- [s9] 원문: "전입신고는 위 근저당권설정 이후인 1996. 7. 3. 비로소 마쳤다" -/
  f5 : w.registered = some 19960703
  /-- [s12] 원문: "소외 3은 위 2차 경매절차에서 이 사건 부동산을 낙찰받아" -/
  f6 : w.rival = .auctionBuyer
  /-- [s10] 원문: "1997. 10. 10. 그 명의로 소유권이전등기를 마친 후 같은 날 이 사건 부동산에 대해 채무자 소외 2, 채권최고액 금 156,000,000원, 근저당권자 주식회사 한신상호신용금고(이하 '한신금고'라 한다)로 하는 근저당권설정등기(이하 '이 사건 근저당권설정등기'라 한다)를 마쳤다" -/
  f7 : w.seniorDate = some 19971010
  /-- [s12] 원문: "2000. 5. 18. 대금을 완납하고" -/
  f8 : w.rivalDate = some 20000518
  /-- [s9] 원문: "임대차계약서상의 확정일자는 1994. 10. 10. 마쳤고" -/
  f9 : w.fixedDate = some 19941010

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "위 주민등록은 소외 2의 소유권취득 이전부터 소외 2와 원고 사이의 임대차 관계를 공시하는 기능을 수행하고 있었다고 할 것이고" -/
  a1 : w.regPublic 19971009

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : LeaseCovered w ∧ EffectiveBefore w 19971010 ∧ Noticed w := by
  obtain ⟨x, hx, hle⟩ := hf.f4
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, effective_intro w 19971010 x 19960703 hx hf.f5 (by omega) (by decide),
    19971010, by simp [refDate, hf.f6, hf.f7], 19971009, by decide, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 35000000
    delivered := some 19940319
    registered := some 19960703
    fixedDate := some 19941010
    rival := .auctionBuyer
    rivalDate := some 20000518
    seniorDate := some 19971010 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2002Da38361

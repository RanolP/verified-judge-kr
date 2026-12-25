import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2021-11-11 선고 2021다251929 (임대차보증금)

원문: precedent-kr `민사/대법원/대법원_2021-11-11_2021다251929.md` (sha256 `e74ad35da74fad1b…`).
문장 대장: `docs/lease3/ledger/2021다251929.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2021Da251929

namespace I1

/-!
## 쟁점 2021다251929-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s24] 원문: "원고가 대항력을 행사하여 임대인의 지위를 승계하게 되는 최고가매수인에게 임대차관계의 존속을 주장하기 위한 것이라고 볼 수밖에 없고"

**미증명** (no_facts): 경매 매수인에 대한 대항력(OppRequisites w)의 기준일은 그 매각으로 소멸하는 최선순위 권리의 등기일(seniorDate)인데, 판결문에는 그런 권리와 그 등기일을 말하는 구절이 없다(강제경매절차가 2017. 9. 5. 개시되었다는 것뿐이고, 그것이 최선순위인지, 등기일이 언제인지 없다). 법원은 '대항력과 우선변제권을 갖춘 원고'(s23)라고만 하는데 이는 결론 자체여서 전제로 받지 않았다. 목적물도 '이 사건 부동산'으로만 적혀 있어 주택이라는 구절이 없다. 이 판결의 실제 쟁점(임대인 지위 승계에 대한 임차인의 이의, 배당요구를 하지 않은 것의 의미)은 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고는 2015. 2. 24. 주위적 피고로부터 임대차보증금 1억 8,000만 원, 임대차기간 2015. 4. 30.부터 2017. 4. 30.까지로 정하여 이 사건 부동산을 임차하였고" -/
  f1 : w.leased = true
  /-- [s13] 원문: "임대차보증금 1억 8,000만 원" -/
  f2 : w.deposit = some 180000000
  /-- [s14] 원문: "원고는 2015. 4. 30. 이 사건 부동산을 인도받아" -/
  f3 : w.delivered = some 20150430
  /-- [s14] 원문: "원고는 2015. 4. 30. 이 사건 부동산을 인도받아 그 주소지에 전입신고를 마치고" -/
  f4 : w.registered = some 20150430
  /-- [s14] 원문: "원고는 2015. 4. 30. 이 사건 부동산을 인도받아 그 주소지에 전입신고를 마치고 임대차계약서에 확정일자를 받았고" -/
  f5 : w.fixedDate = some 20150430
  /-- [s17] 원문: "예비적 피고는 2019. 11. 6. 이 사건 부동산을 낙찰받았다" -/
  f6 : w.rival = .auctionBuyer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.leased = true ∧ RequisitesBy w 20150430 := by
  exact ⟨hf.f1, 20150430, 20150430, hf.f3, hf.f4, Nat.le_refl _, Nat.le_refl _⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 180000000
    delivered := some 20150430
    registered := some 20150430
    fixedDate := some 20150430
    rival := .auctionBuyer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2021Da251929

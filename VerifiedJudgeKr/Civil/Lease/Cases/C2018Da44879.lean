import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2019-03-28 선고 2018다44879 (임차보증금반환·건물인도)

원문: precedent-kr `민사/대법원/대법원_2019-03-28_2018다44879_44886.md` (sha256 `d6a154df7d2f078e…`).
문장 대장: `docs/lease3/ledger/2018다44879.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2018Da44879

namespace I1

/-!
## 쟁점 2018다44879-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s28] 원문: "원고는 임차권으로 이 사건 주택의 매수인인 피고에게 대항할 수 있다"

**미증명** (no_facts): 후보 규칙의 Opposable은 경매 매수인에 대해 금반언이 아닐 것(¬DemandEstoppel, 곧 ¬buyerReliedOnDemand)을 요구한다. 판결문 전문에 매수인(피고)이 임차인의 배당요구를 믿었는지 말하는 구절이 없고 배당요구를 언급하는 문장도 없다. s28의 대항 가능은 결론이어서 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "2014. 1. 27. 대운산업개발과 이 사건 주택에 관하여 이 사건 임대차계약을 체결하였고" -/
  f1 : w.leased = true
  /-- [s20] 원문: "이 사건 주택에 관하여 이 사건 임대차계약을 체결하였고" -/
  f2 : w.premises = .dwelling
  /-- [s26] 원문: "원고는 2014. 1. 27. 이 사건 주택을 인도받고" -/
  f3 : w.delivered = some 20140127
  /-- [s26] 원문: "원고는 2014. 1. 27. 이 사건 주택을 인도받고 전입신고를 마쳤다" -/
  f4 : w.registered = some 20140127
  /-- [s23] 원문: "위 경매절차에서 이 사건 주택을 매수하여 대금을 내고" -/
  f5 : w.rival = .auctionBuyer
  /-- [s22] 원문: "2014. 4. 8. 이 사건 주택에 관하여 신탁재산의 귀속을 원인으로 한 소유권이전등기를 마쳤고(접수번호 1 생략), 포항서부신협은 같은 날 이 사건 주택에 관하여 근저당권설정등기를 마쳤다" -/
  f6 : w.seniorDate = some 20140408
  /-- [s23] 원문: "2017. 2. 17. 위 경매절차에서 이 사건 주택을 매수하여 대금을 내고" -/
  f7 : w.rivalDate = some 20170217
  /-- [s25] 원문: "대운산업개발은 이 사건 임대차계약 체결 당시 수탁자인 케이비부동산신탁의 승낙이 없이는 이 사건 주택을 임대할 수 없었지만" -/
  f8 : w.lessor = .nonOwner

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "2014. 4. 8. 이 사건 주택에 관하여 신탁재산의 귀속을 원인으로 한 소유권이전등기를 마침으로써 적법한 임대권한을 취득하였다" -/
  a1 : w.lessorAuthorized
  /-- [s27] 원문: "원고의 주민등록은 원고가 전입신고를 마친 2014. 1. 27.부터 임대차를 공시하는 기능을 수행하고 있었다" -/
  a2 : ∀ d : Nat, 20140127 ≤ d → w.regPublic d

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : LeaseCovered w ∧ EffectiveBefore w 20140408 ∧ w.lessorAuthorized ∧ Noticed w := by
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, effective_intro w 20140408 20140127 20140127 hf.f3 hf.f4 (by decide) (by decide), ha.a1,
    20140408, by simp [refDate, hf.f5, hf.f6], 20140127, by decide, ha.a2 20140127 (by decide)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lessor := .nonOwner
    delivered := some 20140127
    registered := some 20140127
    rival := .auctionBuyer
    seniorDate := some 20140408
    rivalDate := some 20170217 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2018Da44879

import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2017-04-07 선고 2016다248431 (건물명도)

원문: precedent-kr `민사/대법원/대법원_2017-04-07_2016다248431.md` (sha256 `4fe36446dcf1c82a…`).
문장 대장: `docs/lease3/ledger/2016다248431.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2016Da248431

namespace I1

/-!
## 쟁점 2016다248431-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s26] 원문: "원고들에 대하여 주택임대차보호법에 의한 대항력을 주장하여 주택의 인도를 거부하는 것은 신의칙에 위반된다"

**미증명** (rule_gap): 법원은 임차인이 대항력(과 선순위 우선변제권)을 가지고 있었다고 보면서도(s24), 매각물건명세서의 공시를 신뢰하고 매수한 경매 매수인에게 무상거주확인서 때문에 배당받지 못했다는 사정을 들어 대항력을 주장하는 것이 신의칙에 위반된다는 이유로 권리 주장을 막았다(s26). 신의칙·금반언은 규칙(OppDefeated의 사유)에 없다. 인정사실에 규칙을 적용하면 본문 요건(1순위 근저당권 등기일 2012. 6. 1. 전의 대항력)은 충족되고, 그 부분만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "임차보증금 240,000,000원으로 정한 임대차계약(이하 ‘이 사건 임대차계약’이라고 한다)을 체결하고" -/
  f1 : w.leased = true
  /-- [s13] 원문: "원심 판시 별지 목록 기재 부동산(이하 ‘이 사건 주택’이라고 한다)에 관하여" -/
  f2 : w.premises = .dwelling
  /-- [s13] 원문: "임차보증금 240,000,000원" -/
  f3 : w.deposit = some 240000000
  /-- [s13] 원문: "2008. 8. 8. 동거인인 피고 2와 함께 이 사건 주택에 입주하여" -/
  f4 : w.delivered = some 20080808
  /-- [s13] 원문: "2008. 8. 8. 동거인인 피고 2와 함께 이 사건 주택에 입주하여 전입신고를 하고" -/
  f5 : w.registered = some 20080808
  /-- [s13] 원문: "2008. 8. 8. 동거인인 피고 2와 함께 이 사건 주택에 입주하여 전입신고를 하고 임대차계약서에 확정일자를 받았다" -/
  f6 : w.fixedDate = some 20080808
  /-- [s19] 원문: "원고들은 2014. 3. 27. 매각허가결정을 받았고 그 무렵 그 결정이 확정됨에 따라 2014. 5. 8. 매각대금을 지급하고 소유권이전등기를 마쳤다" -/
  f7 : w.rival = .auctionBuyer
  /-- [s19] 원문: "2014. 5. 8. 매각대금을 지급하고 소유권이전등기를 마쳤다" -/
  f8 : w.rivalDate = some 20140508
  /-- [s14] 원문: "2012. 6. 1. 소외 1의 남편 소외 2에 대한 대출금채무를 담보하기 위해 소외 1 소유인 이 사건 주택에 관하여 채권최고액 480,000,000원으로 정한 1순위 근저당권설정등기를 마쳤고" -/
  f9 : w.seniorDate = some 20120601
  /-- [s15] 원문: "배당요구종기를 2013. 12. 11.로 정하였다" -/
  f10 : w.demandCutoff = some 20131211

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : LeaseCovered w ∧ EffectiveBefore w 20120601 := by
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, effective_intro w 20120601 20080808 20080808 hf.f4 hf.f5 (by decide) (by decide)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 240000000
    delivered := some 20080808
    registered := some 20080808
    fixedDate := some 20080808
    rival := .auctionBuyer
    rivalDate := some 20140508
    seniorDate := some 20120601
    demandCutoff := some 20131211 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2016Da248431

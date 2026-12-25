import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2005-06-09 선고 2005다4529 (구상금)

원문: precedent-kr `민사/대법원/대법원_2005-06-09_2005다4529.md` (sha256 `a02231644a065b35…`).
문장 대장: `docs/lease3/ledger/2005다4529.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2005Da4529

namespace I1

/-!
## 쟁점 2005다4529-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s9] 원문: "주택임대차보호법 제3조의3 제5항, 제3조의5 단서 규정에 의한 대항력을 유지하고 있는 임차인 소외인의 권리를 대위하여 취득한 원고에게 미지급 임대차보증금을 지급할 의무가 있다고 판단하고"

**미증명** (no_facts): OppRequisites는 경매 매수인에 대하여 '인도일·주민등록일 < 그 경매로 소멸하는 최선순위 권리의 등기일'을 요구한다. 판결문에는 주민등록일(1994. 11. 16.)만 있고 주택을 인도받은 날과 임의경매로 소멸한 최선순위 권리의 등기일이 없다. 또 법원이 대항력 유지의 근거로 든 임차권등기(법 제3조의3 제5항)는 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "소외인이 이 사건 건물을 보증금 2,800만 원에 임차하여" -/
  f1 : w.leased = true
  /-- [s9] 원문: "이 사건 주택의 소유자가" -/
  f2 : w.premises = .dwelling
  /-- [s9] 원문: "보증금 2,800만 원에 임차하여" -/
  f3 : w.deposit = some 28000000
  /-- [s9] 원문: "1994. 11. 16. 주민등록 전입신고를 한 사실" -/
  f4 : w.registered = some 19941116
  /-- [s9] 원문: "이 사건 건물에 대한 임의경매가 진행되었는데 피고가 이를 낙찰받았고" -/
  f5 : w.rival = .auctionBuyer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : LeaseCovered w ∧ w.registered = some 19941116 := by
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 28000000
    registered := some 19941116
    rival := .auctionBuyer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2005Da4529

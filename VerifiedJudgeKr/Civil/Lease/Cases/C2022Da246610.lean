import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2023-09-27 선고 2022다246610 (부당이득금·보증금반환)

원문: precedent-kr `민사/대법원/대법원_2023-09-27_2022다246610_246627.md` (sha256 `ada9130fb7a6045c…`).
문장 대장: `docs/lease3/ledger/2022다246610.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2022Da246610

namespace I1

/-!
## 쟁점 2022다246610-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s10] 원문: "위와 같은 원심의 판단에 상고이유 주장과 같이 주택임대차보호법상 대항력에 관한 법리오해 등의 잘못이 없다"

**미증명** (no_facts): 판결문에는 임차인(피고)이 주택을 인도받은 날, 주민등록을 마친 날, 경매로 소멸하는 최선순위 권리의 등기일을 말하는 구절이 하나도 없다. 원심의 '대항력과 우선변제권을 겸유하고 있는 임차인'(s8)이라는 판단은 결론 자체여서 전제로 받지 않았다. 이 판결의 실제 쟁점(임차권등기가 끝난 주택을 그 뒤에 임차한 임차인의 대항력·우선변제권: 법 제3조의3 제6항, 배당요구 후 배당받지 못한 임차인의 임대차 존속 주장)은 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 임대차계약은 기간 만료로 종료되었지만 임차인인 피고" -/
  f1 : w.leased = true
  /-- [s8] 원문: "피고와 임대인 사이에 이 사건 주택에 관한 임대차관계" -/
  f2 : w.premises = .dwelling
  /-- [s8] 원문: "경매절차에서 이 사건 주택을 매수한 원고(반소피고)" -/
  f3 : w.rival = .auctionBuyer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : LeaseCovered w ∧ w.rival = .auctionBuyer := by
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .auctionBuyer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2022Da246610

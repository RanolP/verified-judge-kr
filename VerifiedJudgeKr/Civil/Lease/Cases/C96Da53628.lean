import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1997-08-22 선고 96다53628 (건물명도등)

원문: precedent-kr `민사/대법원/대법원_1997-08-22_96다53628.md` (sha256 `9a7dca9ad6305444…`).
문장 대장: `docs/lease3/ledger/96다53628.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C96Da53628

namespace I1

/-!
## 쟁점 96다53628-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s9] 원문: "위와 같은 사정만으로 이 사건 경락으로 인하여 소멸한다고 볼 수는 없다고 할 것이다"

**미증명** (no_facts): 판결문에 피고의 입주일·주민등록일도, 경락으로 소멸한 최선순위 권리의 등기일도 없다(OppRequisites의 refDate와 EffectiveBefore를 채울 구절이 없다). 2층 부분 전세권이 대항력 취득 전에 설정되었다는 것은 '가사 … 하더라도'의 가정이고 날짜도 없다. 또 이 쟁점의 법리(건물 일부를 목적으로 하는 전세권은 다른 부분의 임차권에 대한 관계에서 소멸 기준이 되는 선순위 권리가 아니다)는 규칙에 없다(seniorDate가 목적 부분을 가리지 않는다). 이 법이 적용되는 임대차이고 대항요건을 갖췄다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "임차인인 피고가 이 사건 건물에 대하여 진행되고 있던 경매절차에서" -/
  f1 : w.leased = true
  /-- [s9] 원문: "피고의 임차권이 위 이춘진의 전세권의 목적물로 되어 있지 아니한 주택 부분(1층의 일부)을 그 목적물로 하고 있었던 이상" -/
  f2 : w.premises = .dwelling
  /-- [s15] 원문: "경락인인 원고는" -/
  f3 : w.rival = .auctionBuyer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "법 제3조 제1항, 제3조의2 제1항, 제8조 제1항 규정의 요건을 갖춤으로써" -/
  a1 : Perfected w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : LeaseCovered w ∧ Perfected w := by
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .auctionBuyer
    delivered := some 19900101
    registered := some 19900101 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩
  · rfl
  · rfl
  · rfl
  · exact ⟨19900101, 19900101, 19900101, rfl, rfl, Nat.le_refl _, Nat.le_refl _⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 96다53628-2 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s15] 원문: "경락인인 원고는 위 보증금 중 위 경매절차에서 배당받을 수 있었던 금액을 공제한 잔액인 금 10,000,000원을 반환할 임대인의 지위를 승계하였다고 할 것이다"

**미증명** (rule_gap): 쟁점은 대항력과 우선변제권을 겸유한 임차인이 우선변제권을 선택해 보증금 전액을 배당요구했으나 일부(500만 원)만 배당받을 수 있었던 경우 잔액(1,000만 원)에 관해 경락인에게 임대차의 존속을 주장할 수 있는가이다. 배당요구와 그 뒤의 잔액에 관한 대항은 규칙에 없다. 본문 요건(OppRequisites)로 보더라도 판결문에 입주일·주민등록일·소멸한 최선순위 권리의 등기일이 없어 증명할 수 없다. 이 법이 적용되는 임대차이고 대항요건을 갖췄다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "임차인인 피고가 이 사건 건물에 대하여 진행되고 있던 경매절차에서" -/
  f1 : w.leased = true
  /-- [s9] 원문: "피고의 임차권이 위 이춘진의 전세권의 목적물로 되어 있지 아니한 주택 부분(1층의 일부)을 그 목적물로 하고 있었던 이상" -/
  f2 : w.premises = .dwelling
  /-- [s15] 원문: "경락인인 원고는" -/
  f3 : w.rival = .auctionBuyer
  /-- [s15] 원문: "그 보증금 15,000,000원 전액에 대하여 배당요구를 하였으나" -/
  f4 : w.deposit = some 15000000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "법 제3조 제1항, 제3조의2 제1항, 제8조 제1항 규정의 요건을 갖춤으로써" -/
  a1 : Perfected w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : LeaseCovered w ∧ Perfected w := by
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .auctionBuyer
    delivered := some 19900101
    registered := some 19900101
    deposit := some 15000000 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩
  · rfl
  · rfl
  · rfl
  · rfl
  · exact ⟨19900101, 19900101, 19900101, rfl, rfl, Nat.le_refl _, Nat.le_refl _⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Lease.Cases.C96Da53628

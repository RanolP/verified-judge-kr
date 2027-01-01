import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1999-11-26 선고 98두19841 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-11-26_98두19841.md` (sha256 `ed065f676d9d20bd…`).
문장 대장: `docs/pit96/ledger/98두19841.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C98Du19841

namespace I1

/-!
## 쟁점 98두19841-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s11] 원문: "이들 주장을 배척한 결론은 정당하고"

이 판결이 스스로 세운 법리로 증명함: plain_exchange, valued_exchange
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "기준시가에 의하여 양도소득세를 부과한 것으로서" -/
  f2 : w.assessed = .standard
  /-- [s10] 원문: "원고 소유의 이 사건 토지" -/
  f3 : w.asset = .realty
  /-- [m1] 원문: "구 소득세법(1993. 12. 31. 법률 제4661호로 개정되기 전의 것) 제23조 제4항 제1호" -/
  f4 : w.lawBefore = some 4661
  /-- [s10] 원문: "원고와 소외인은 원고 소유의 이 사건 토지와 소외인이 신축한 다세대주택 5세대를 교환하되" -/
  f5 : w.exchange = true
  /-- [s10] 원문: "기록상 이 사건 토지나 다세대주택의 가액을 평가하면서 시가감정을 하였다는 자료를 찾아볼 수 없으므로" -/
  f6 : w.exchangeAppraised = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.lawAsOf = none

theorem holding (w : World) (hf : Findings w) : Lawful w ∧ ¬ CeilingDue w := by
  have hE : PlainExchange w := ⟨hf.f5, hf.f6⟩
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f7, hf.f4, hf.f8], by simp [LawLacks, Lacks, hf.f7, hf.f4, hf.f8], Or.inl hf.f3⟩
  have hD : ¬ EraD w := fun h => by have h2 := h.2; simp [LawHas, Has, hf.f7, hf.f4, hf.f8] at h2
  constructor
  · simp only [Lawful, hf.f2]
    exact Or.inl ⟨hS, not_filing_of_unprovable w hD (.plainExchange hE), not_binds w hD (Or.inr (by simp [LawLacks, Lacks, hf.f7, hf.f4, hf.f8]))⟩
  · rintro (⟨_, h⟩ | ⟨_, h, _⟩) <;> exact h hE

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4661
    exchange := true
    exchangeAppraised := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 98두19841-2 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s15] 원문: "기준시가에 의하여 양도소득세를 부과한 것으로서 거기에 원고 주장과 같은 위법이 있다고 할 수는 없으므로"

**미증명** (rule_gap): 이 쟁점은 실지거래가액으로 한 당초 처분이 취소된 뒤 기준시가로 다시 부과하는 것이 실질과세원칙·금반언의 원칙에 반하는가이고, 법원은 구 소득세법 제127조(결정 후의 경정)에 따라 위법하지 않다고 했다(s15). 규칙에는 재처분·경정의 허용 여부나 금반언에 관한 법리가 없다. 기준(Lawful w)으로 보더라도 신고 내용, 양도일, 취득 상대방·실지취득가액이 판결문에 없어 ¬ FilingGround w와 ¬ PublicGround w를 세울 수 없다('달리 실지거래가액 적용요건에 해당되지 아니한다 하여'는 과세관청이 본 내용이라 전제가 될 수 없다). 기준시가 원칙 시기라는 점만 부분 증명했다(양도일이 없어 '법률 제4661호로 개정되기 전의 것' 표기에 기댄 근사다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "기준시가에 의하여 양도소득세를 부과한 것으로서" -/
  f1 : w.assessed = .standard
  /-- [s14] 원문: "이 사건 토지의 양도" -/
  f2 : w.asset = .realty
  /-- [m1] 원문: "구 소득세법(1993. 12. 31. 법률 제4661호로 개정되기 전의 것) 제23조 제4항 제1호" -/
  f3 : w.lawBefore = some 4661
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.transferDate = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이 사건 토지의 양도는 그 실지양도가액을 파악할 수 없는 경우에 해당한다고 보아야 할 것이다" -/
  a1 : w.transferPrice = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : StdEra w := by
  exact ⟨by simp [LawHas, Has, hf.f5, hf.f3], by simp [LawLacks, Lacks, hf.f5, hf.f3], Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4661 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C98Du19841

import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2026-04-02 선고 2025두35499 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-04-02_2025두35499.md` (sha256 `b06d101233c50963…`).
문장 대장: `docs/inh60/ledger/2025두35499.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2025Du35499

namespace I1

/-!
## 쟁점 2025두35499-1 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s22] 원문: "위와 같은 원심의 판단은 정당하고 거기에 상고이유에서 주장하는 바와 같이 위임입법의 한계에 관한 법리 등을 오해하거나 판단을 누락한 잘못이 없다"

**미증명** (no_facts): 판결문에는 평가기준일(증여일), 감정의 가격산정기준일·평가서 작성일, 감정기관 수, 평가심의위원회 심의를 거친 사실, 가격변동의 특별한 사정이 없다는 판단, 감정가액이 객관적 교환가치를 반영한다는 판단을 말하는 구절이 없다. '단서에 따라 이루어진 이 사건 각 처분은 적법하다'(s21)는 결론 구절만 있어 과세관청이 쓴 감정가액이 MarketValue라는 것을 끌어낼 수 없다. 시가 평가였다는 것, 상장주식이 아니라는 것, 쓴 가액이 있다는 것만 부분 증명했다. 이 쟁점의 실질인 시행령 제49조 제1항 단서의 효력(위임입법의 한계)은 규칙이 다루는 대상이 아니다(규칙은 단서가 유효함을 전제로 한다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2023. 7. 18. 법률 제19563호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s25] 원문: "이 사건 각 처분은 애초에 이 사건 유사 주택의 거래가액이 이 사건 주택의 가액임을 전제로 한 것이 아니라 이 사건 감정가액 자체를 토대로 한 것이고" -/
  f2 : w.method = .market
  /-- [s25] 원문: "이 사건 감정가액 자체를 토대로 한 것이고" -/
  f3 : ∃ e, e ∈ w.used ∧ e.kind = .appraisal
  /-- [s25] 원문: "이 사건 주택의 가액" -/
  f4 : w.asset = .building ∨ w.asset = .apartment

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.method = .market ∧ ¬ DeemedMarket w ∧ w.used ≠ [] := by
  refine ⟨hf.f2, ?_, ?_⟩
  · intro hd
    have h2 := hd.2
    cases hf.f4 with
    | inl h => rw [h] at h2; cases h2
    | inr h => rw [h] at h2; cases h2
  · obtain ⟨e, he, _⟩ := hf.f3
    intro h
    rw [h] at he
    cases he

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    method := .market
    asset := .building
    used := [{ kind := .appraisal, amount := 0, date := none, own := true }] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl⟩, Or.inl rfl⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2025두35499-2 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s25] 원문: "이와 전제를 달리하는 이 부분 상고이유 주장 역시 받아들일 수 없다"

**미증명** (no_facts): 판결문에는 평가기준일(증여일), 감정의 가격산정기준일·평가서 작성일, 감정기관 수, 평가심의위원회 심의를 거친 사실, 가격변동의 특별한 사정이 없다는 판단, 감정가액이 객관적 교환가치를 반영한다는 판단을 말하는 구절이 없다. '단서에 따라 이루어진 이 사건 각 처분은 적법하다'(s21)는 결론 구절만 있어 과세관청이 쓴 감정가액이 MarketValue라는 것을 끌어낼 수 없다. 시가 평가였다는 것, 상장주식이 아니라는 것, 쓴 가액이 있다는 것만 부분 증명했다. 법원은 처분이 유사 주택의 거래가액이 아니라 감정가액을 토대로 했다는 점만으로 상고이유를 배척했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2023. 7. 18. 법률 제19563호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s25] 원문: "이 사건 각 처분은 애초에 이 사건 유사 주택의 거래가액이 이 사건 주택의 가액임을 전제로 한 것이 아니라 이 사건 감정가액 자체를 토대로 한 것이고" -/
  f2 : w.method = .market
  /-- [s25] 원문: "이 사건 감정가액 자체를 토대로 한 것이고" -/
  f3 : ∃ e, e ∈ w.used ∧ e.kind = .appraisal
  /-- [s25] 원문: "이 사건 주택의 가액" -/
  f4 : w.asset = .building ∨ w.asset = .apartment

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.method = .market ∧ ¬ DeemedMarket w ∧ w.used ≠ [] := by
  refine ⟨hf.f2, ?_, ?_⟩
  · intro hd
    have h2 := hd.2
    cases hf.f4 with
    | inl h => rw [h] at h2; cases h2
    | inr h => rw [h] at h2; cases h2
  · obtain ⟨e, he, _⟩ := hf.f3
    intro h
    rw [h] at he
    cases he

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    method := .market
    asset := .building
    used := [{ kind := .appraisal, amount := 0, date := none, own := true }] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl⟩, Or.inl rfl⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2025Du35499

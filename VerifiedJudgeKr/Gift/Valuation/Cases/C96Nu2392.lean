import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1997-02-11 선고 96누2392 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-02-11_96누2392.md` (sha256 `1b274207c0f4203f…`).
문장 대장: `docs/inh60/ledger/96누2392.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C96Nu2392

namespace I1

/-!
## 쟁점 96누2392-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s9] 원문: "이러한 원심의 판단은 옳고, 거기에 상고이유로 주장하는 바와 같은 법리오해의 위법이 없다"

**미증명** (no_facts): 거래가격과 감정가액이 시가가 아니라는 판단 구절은 있으나, 달리 시가로 볼 자료가 없다는 구절이 없어 HardToAssess w(시가 후보 전부가 시가 아님)를 끌어낼 수 없다. 과세관청이 보충적 평가방법으로 평가했다는 사실 구절과 그것을 법령대로 적용했다는 판단 구절도 없다(s17~s19는 원심의 산정을 파기한 것이다). 비상장주식이라는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1993. 12. 31. 법률 제4662호로 개정되기 전의 것) 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s11] 원문: "증여당시의 시가" -/
  f2 : w.cause = .gift
  /-- [s9] 원문: "주식에 대한 소외 1과 소외 2와의 사이의 거래가격" -/
  f3 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale
  /-- [s9] 원문: "소외 한신증권 주식회사와 대신증권 주식회사의 감정가액" -/
  f4 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "특수한 상황에서 이루어진 거래에 의한 것이므로 소외 회사의 주식의 시가를 적절하게 반영한 가액이라 할 수 없고" -/
  a1 : ∀ e, e ∈ w.evidence → e.kind = .sale → ¬ w.sound e
  /-- [s9] 원문: "감정가액은 객관적으로 합리적인 방법으로 평가한 가액으로 보기 어렵다" -/
  a2 : ∀ e, e ∈ w.evidence → e.kind = .appraisal → ¬ w.sound e

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ e, e ∈ w.evidence → (e.kind = .sale ∨ e.kind = .appraisal) → ¬ MarketValue w e := by
  intro e he h
  cases h with
  | inl h => exact not_market_of_not_sound (ha.a1 e he h)
  | inr h => exact not_market_of_not_sound (ha.a2 e he h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift
    evidence := [{ kind := .sale, amount := 0, date := none, own := true }, { kind := .appraisal, amount := 0, date := none, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, ⟨_, List.mem_cons_self _ _, rfl⟩, ⟨_, List.mem_cons_of_mem _ (List.mem_singleton.mpr rfl), rfl⟩⟩, ⟨?_, ?_⟩⟩
  · intro e _ _ h
    exact h
  · intro e _ _ h
    exact h

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C96Nu2392

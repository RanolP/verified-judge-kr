import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2004-10-15 선고 2003두5723 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-10-15_2003두5723.md` (sha256 `0e78647541c0ad6f…`).
문장 대장: `docs/inh60/ledger/2003두5723.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2003Du5723

namespace I2

/-!
## 쟁점 2003두5723-2 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s16] 원문: "원심의 위와 같은 판단은 정당하고, 거기에 상고이유에서 주장하는 바와 같은 비상장주식의 시가인정에 관한 법리오해 등의 위법이 있다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: objective_value
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세및증여세법 제60조" -/
  f1 : w.act = some .ietga
  /-- [s15] 원문: "이 사건 부과처분의 평가기준일인 1999. 12. 26." -/
  f2 : w.baseDate = 19991226
  /-- [s12] 원문: "상속세및증여세법상 증여의제에 해당한다" -/
  f3 : w.cause = .gift
  /-- [s9] 원문: "비상장주식인 소외 회사의 주식" -/
  f4 : w.asset = .unlistedShare
  /-- [s15] 원문: "법 제63조 제1항 제1호 (다)목에 규정된 보충적 평가방법에 따라 그 가액을 산정한 이 사건 처분" -/
  f5 : w.method = .supplementary
  /-- [s9] 원문: "소외 1이 1999. 12. 18.경 소외 2 등으로부터 비상장주식인 소외 회사의 주식 123,423주를 대금 50억 원(주당 40,511원)에 매수한" -/
  f6 : { kind := .sale, amount := 40511, date := some 19991218, own := true } ∈ w.evidence
  /-- [s15] 원문: "위 기간 내의 매매사실로는 1999. 12. 5. 자 매매(주당 19,000원)와 같은 달 21. 자 매매(주당 26,000원)가 있으나" -/
  f7 : { kind := .sale, amount := 19000, date := some 19991205, own := true } ∈ w.evidence ∧ { kind := .sale, amount := 26000, date := some 19991221, own := true } ∈ w.evidence

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "원심판결이 인정한 매매사례들은 모두 실제에 있어서는 소외 1이 당사자가 되어 제3자를 내세우는 등의 방법으로 소외 회사의 경영권을 확보하기 위하여 체결한 매매계약에서 형성된 가격들이어서 이를 소외 회사 주식의 객관적 교환가치를 적정하게 반영하는 정상적인 거래로 인하여 형성된 가격이라고 하기는 어렵고" -/
  a1 : ∀ e, e ∈ w.evidence → (e.date = some 19991218 ∨ e.date = some 19991205 ∨ e.date = some 19991221) → ¬ w.sound e
  /-- [s15] 원문: "달리 이 사건 주식의 시가를 인정할 자료도 없으므로" -/
  a2 : ∀ e, e ∈ w.evidence → ¬ (e.date = some 19991218 ∨ e.date = some 19991205 ∨ e.date = some 19991221) → ¬ MarketValue w e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : HardToAssess w := by
  intro e he
  cases Classical.em (e.date = some 19991218 ∨ e.date = some 19991205 ∨ e.date = some 19991221) with
  | inl h => exact not_market_of_not_sound (ha.a1 e he h)
  | inr h => exact ha.a2 e he h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    baseDate := 19991226
    cause := .gift
    asset := .unlistedShare
    method := .supplementary
    evidence := [{ kind := .sale, amount := 40511, date := some 19991218, own := true }, { kind := .sale, amount := 19000, date := some 19991205, own := true }, { kind := .sale, amount := 26000, date := some 19991221, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, by simp [model, World.base], by simp [model, World.base]⟩, ⟨?_, ?_⟩⟩
  · intro e _ _ h
    exact h
  · intro e he hn hm
    exact not_market_of_not_sound (fun h => h) hm

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2003Du5723

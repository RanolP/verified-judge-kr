import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2011-05-13 선고 2008두1849 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-05-13_2008두1849.md` (sha256 `90154e9c8c9eb575…`).
문장 대장: `docs/inh60/ledger/2008두1849.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2008Du1849

namespace I1

/-!
## 쟁점 2008두1849-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s15] 원문: "원심의 이러한 판단은 정당한 것으로 수긍할 수 있고, 거기에 상고이유의 주장과 같이 상증세법상 비상장주식의 시가 및 그에 관한 보충적 평가방법의 적용에 관한 법리를 오해하는 등의 위법이 있다고 할 수 없다"

**미증명** (vocab_gap): 납세자가 시가라고 내세운 네 가지 가운데 감정가액과 특수관계자 사이 거래가액은 옮겼으나, 유찰된 경쟁입찰에서 공표된 액면가액과 유사 상장주식의 평균주가(s14)는 Kind(매매·감정·수용·경매·공매)의 어느 것도 아니어서 가액 자료로 옮길 수 없다. 또 '달리 시가로 볼 자료가 없다'는 판단 구절이 따로 없고 '시가를 산정하기 어렵다고 보아'(s13)는 결론 자체여서 전제로 받을 수 없다. 그래서 HardToAssess w 전체는 증명하지 못했고, 보충적 평가방법을 법령대로 적용했다는 판단 구절도 이 쟁점에는 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2003. 12. 20. 법률 제7010호로 개정되기 전의 것) 제60조 제2항" -/
  f1 : w.act = some .ietga
  /-- [s13] 원문: "이 사건 비상장주식" -/
  f2 : w.asset = .unlistedShare
  /-- [s13] 원문: "상증세법 시행령이 정하는 보충적 평가방법에 의하여 그 가액을 산정한 이 사건 처분" -/
  f3 : w.method = .supplementary
  /-- [s13] 원문: "원고들이 들고 있는 이 사건 비상장주식에 대한 주식회사 글로벌감정평가법인의 감정가액" -/
  f4 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.own = true
  /-- [s14] 원문: "원고 2와 소외인 등은 특수관계에 있어서 그들 사이의 거래사실" -/
  f5 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "위 감정가액이 이 사건 비상장주식의 객관적이고 구체적인 교환가격이라고 인정할 증거도 부족하므로" -/
  a1 : ∀ e, e ∈ w.evidence → e.kind = .appraisal → ¬ w.sound e
  /-- [s14] 원문: "원고 2와 소외인 등은 특수관계에 있어서 그들 사이의 거래사실만으로 그 가액을 객관적인 교환가격으로 볼 수 없으며" -/
  a2 : ∀ e, e ∈ w.evidence → e.kind = .sale → ¬ w.sound e

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ e, e ∈ w.evidence → (e.kind = .appraisal ∨ e.kind = .sale) → ¬ MarketValue w e := by
  intro e he h
  cases h with
  | inl h => exact not_market_of_not_sound (ha.a1 e he h)
  | inr h => exact not_market_of_not_sound (ha.a2 e he h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    asset := .unlistedShare
    method := .supplementary
    evidence := [{ kind := .appraisal, amount := 0, date := none, own := true }, { kind := .sale, amount := 0, date := none, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨_, List.mem_cons_self _ _, rfl, rfl⟩, ⟨_, List.mem_cons_of_mem _ (List.mem_singleton.mpr rfl), rfl⟩⟩, ⟨?_, ?_⟩⟩
  · intro e _ _ h
    exact h
  · intro e _ _ h
    exact h

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008두1849-2 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s19] 원문: "같은 취지의 원심판결은 정당하고, 거기에 상고이유의 주장과 같은 부당행위계산부인의 기준시기에 관한 법리오해 등의 위법이 없다"

**미증명** (rule_gap): 쟁점은 거래 뒤 세무조사에서 드러난 발행회사의 소득금액 탈루를 비상장주식 평가에 반영할 수 있는지(부당행위계산부인의 기준시기)다. 규칙은 보충적 평가방법의 산식(법 제63조, 시행령 제54조·제56조)을 옮기지 않고 suppApplied 하나로만 받는다. 법원의 판단(s18: 과소 계상된 소득금액을 사후에 정정한 것일 뿐 거래 이후 새로 발생한 사정을 반영한 것이 아니다)은 한 가지 다툼을 물리친 것이어서 '법령대로 적용했다'(suppApplied) 전체로 옮기면 구절보다 넓다. 시가를 산정하기 어렵다는 요건도 쟁점 1에서 증명하지 못했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2003. 12. 20. 법률 제7010호로 개정되기 전의 것) 제60조 제2항" -/
  f1 : w.act = some .ietga
  /-- [s13] 원문: "이 사건 비상장주식" -/
  f2 : w.asset = .unlistedShare
  /-- [s13] 원문: "상증세법 시행령이 정하는 보충적 평가방법에 의하여 그 가액을 산정한 이 사건 처분" -/
  f3 : w.method = .supplementary

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    asset := .unlistedShare
    method := .supplementary }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2008Du1849

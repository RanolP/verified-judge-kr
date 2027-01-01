import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1999-04-27 선고 99두1595 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-04-27_99두1595.md` (sha256 `f0bf2bac164e84d4…`).
문장 대장: `docs/inh60/ledger/99두1595.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C99Du1595

namespace I2

/-!
## 쟁점 99두1595-2 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s14] 원문: "위 개별공시지가에 의하여 상속세액을 산출한 것은 상속재산의 평가방법에 관한 법리를 오해함으로써 판결에 영향을 미친 위법을 저지른 것"

이 판결이 스스로 세운 법리로 증명함: market_proved_in_suit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호 상속세및증여세법으로 전문 개정되기 전의 것) 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s12] 원문: "피고는 원고들에 대한 상속세를 부과함에 있어서" -/
  f2 : w.cause = .inheritance
  /-- [s12] 원문: "위 제2토지를 금 11,000,000원으로 각 평가하여" -/
  f3 : w.asset = .land
  /-- [s12] 원문: "개별공시지가에 의하여 위 제1토지를 금 3,884,400,000원, 위 제2토지를 금 11,000,000원으로 각 평가하여" -/
  f4 : w.method = .supplementary
  /-- [s12] 원문: "위 제2토지의 가액은 한국감정원의 평가액 금 13,200,000원이" -/
  f5 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.own = true ∧ e.amount = 13200000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "한국감정원의 평가액이 객관적이고 합리적인 시가라고 인정한 이상" -/
  a1 : ∀ e, e ∈ w.evidence → e.kind = .appraisal → e.amount = 13200000 → MarketValue w e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  obtain ⟨e, he, hk, _, hamt⟩ := hf.f5
  refine not_lawful_supp_of_market hf.f4 (not_hard_of_market he (ha.a1 e he hk hamt)) ?_
  intro hd
  have hn := hd.1
  simp [NewLaw, hf.f1] at hn

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    asset := .land
    method := .supplementary
    evidence := [{ kind := .appraisal, amount := 13200000, date := none, own := true }]
    sound := fun _ => True
    stable := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e he _ _
  rw [List.mem_singleton.mp he]
  exact .general _ rfl trivial (Or.inr trivial)

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C99Du1595

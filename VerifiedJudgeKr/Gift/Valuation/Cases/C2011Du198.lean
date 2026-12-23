import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2014-02-27 선고 2011두198 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-02-27_2011두198.md` (sha256 `8adc77d6daeea8e0…`).
문장 대장: `docs/inh60/ledger/2011두198.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2011Du198

namespace I3

/-!
## 쟁점 2011두198-3 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s30] 원문: "원심의 이러한 판단은 정당하고, 거기에 상고이유 주장과 같이 비상장주식의 시가인정에 관한 법리를 오해하는 등의 위법이 없다"

**미증명** (no_facts): 판결문에는 과세관청이 처분에서 이 매매가액(1주당 78,815원)으로 주식을 평가했다고 말하는 구절이 없다(피고들의 상고이유에 대한 판단이라는 제목과 '이를 이 사건 주식의 시가로 인정할 수 없다'는 원심 판단만 있다). 그래서 w.method와 w.used를 전제로 두지 못해 ¬ Lawful w를 증명하지 못했다. 그 매매가액이 시가가 아니라는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법 제60조 제1항, 제2항" -/
  f1 : w.act = some .ietga
  /-- [s29] 원문: "비상장법인인 소외 4 회사 발행의 이 사건 주식" -/
  f2 : w.asset = .unlistedShare
  /-- [s29] 원문: "2006. 1. 2. 소외 5 회사가 소외 2에게 소외 4 회사 발행주식 10,000주를 1주당 78,815원에 매도한 사실" -/
  f3 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.own = true ∧ e.date = some 20060102 ∧ e.amount = 78815

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s29] 원문: "소외 5 회사와 소외 2 사이의 위 거래가액은 객관적인 교환가치를 적정하게 반영한 매매사례가액으로 볼 수 없으므로" -/
  a1 : ∀ e, e ∈ w.evidence → e.date = some 20060102 → ¬ w.sound e

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.amount = 78815 ∧ ¬ MarketValue w e := by
  obtain ⟨e, he, hk, ho, hd, hamt⟩ := hf.f3
  exact ⟨e, he, hk, hamt, not_market_of_not_sound (ha.a1 e he hd)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    asset := .unlistedShare
    evidence := [{ kind := .sale, amount := 78815, date := some 20060102, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ h
  exact h

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.Valuation.Cases.C2011Du198

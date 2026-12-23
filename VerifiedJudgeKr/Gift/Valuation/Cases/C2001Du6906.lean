import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2003-02-11 선고 2001두6906 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-02-11_2001두6906.md` (sha256 `0620573b519d44f7…`).
문장 대장: `docs/inh60/ledger/2001두6906.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2001Du6906

namespace I1

/-!
## 쟁점 2001두6906-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s9] 원문: "이를 기준으로 구 상속세법 제34조의2 제1항에서 말하는 현저히 저렴한 가액의 대가인지 여부를 가려야 한다고 판단한 것은 정당하고"

**미증명** (no_facts): Lawful w(시가 평가)에는 과세관청이 쓴 감정가액이 평가기준일(양도일) 현재의 가액이라는 요건(Stable: 가격시점이 평가기준일이거나 가격변동이 없음)이 필요한데, 판결문에는 감정의 가격시점이나 양도일, 그 사이의 가격변동을 말하는 구절이 없다. 과세관청이 시가로 삼은 가액이 그 감정가액 하나뿐이라는 것도 닫힌 사실로는 적혀 있지 않다. 감정가액이 객관적·합리적으로 평가되었다는 판단(a1)과 구법 사건이라는 점만으로 증명되는 부분을 partial로 두었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호 상속세및증여세법으로 전문 개정되기 전의 것) 제34조의2 제1항" -/
  f1 : w.act = some .old
  /-- [s9] 원문: "피고들이 시가로 삼은 이 사건 부동산에 대한 감정가액" -/
  f2 : w.method = .market
  /-- [s9] 원문: "피고들이 시가로 삼은 이 사건 부동산에 대한 감정가액" -/
  f3 : ∃ e, e ∈ w.used ∧ e.kind = .appraisal ∧ e.own = true
  /-- [s9] 원문: "원고 2가 특수관계에 있는 원고 1에게 이 사건 부동산을 양도하면서 감정가액의 68%에 지나지 않는 가액으로 거래한 것" -/
  f4 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.own = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "공신력 있는 감정기관이 정상적이고 합리적인 방법으로 평가한 것에 해당하므로" -/
  a1 : ∀ e, e ∈ w.used → e.kind = .appraisal → w.sound e
  /-- [s9] 원문: "일반적이고 정상적인 거래에 의하여 형성된 객관적 교환가격에 해당하지 아니하여 시가로 볼 수 없고" -/
  a2 : ∀ e, e ∈ w.evidence → e.kind = .sale → ¬ w.sound e

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ DeemedMarket w ∧ (∃ e, e ∈ w.used ∧ e.own = true ∧ w.sound e) ∧ (∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ ¬ MarketValue w e) := by
  refine ⟨fun h => ?_, ?_, ?_⟩
  · have h1 := h.1
    simp [NewLaw, hf.f1] at h1
  · obtain ⟨e, hu, hk, ho⟩ := hf.f3
    exact ⟨e, hu, ho, ha.a1 e hu hk⟩
  · obtain ⟨e, he, hk, ho⟩ := hf.f4
    exact ⟨e, he, hk, not_market_of_not_sound (ha.a2 e he hk)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    method := .market
    used := [{ kind := .appraisal, amount := 0, date := none, own := true }]
    evidence := [{ kind := .sale, amount := 0, date := none, own := true }]
    sound := fun e => e.kind = .appraisal }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl⟩, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl⟩⟩, ⟨?_, ?_⟩⟩
  · intro e _ hk
    exact hk
  · intro e he hk hs
    simp [model, World.base] at hs
    rw [hk] at hs
    cases hs

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2001Du6906

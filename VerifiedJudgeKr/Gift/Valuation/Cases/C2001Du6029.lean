import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2003-05-30 선고 2001두6029 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-05-30_2001두6029.md` (sha256 `68b88bfa7ef16d9a…`).
문장 대장: `docs/inh60/ledger/2001두6029.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2001Du6029

namespace I3

/-!
## 쟁점 2001두6029-3 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s16] 원문: "원심의 위와 같은 인정과 판단은 정당하고, 거기에 상고이유로 주장하는 바와 같은 상속재산의 평가에 대한 법리오해 등의 위법이 있다고 할 수 없다"

**미증명** (no_facts): 판결문은 한국감정원 감정가격이 시가가 아니라는 판단만 적었다. 과세관청이 어떤 방법으로 평가했는지는 원고들의 주장 속("개별공시지가가 아니라")에만 나오고 인정사실 구절이 없으며, 달리 시가로 볼 자료가 없다는 구절(HardToAssess w의 나머지 부분)과 보충적 평가방법을 법령대로 적용했다는 구절(w.suppApplied)도 없다. 상속개시일도 "약 7개월 20일" 전이라고만 되어 있어 날짜를 옮기지 못했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호로 전문 개정되기 전의 것) 제9조 제2항" -/
  f1 : w.act = some .old
  /-- [s8] 원문: "원고들의 피상속인인 망인이 상속개시 전" -/
  f2 : w.cause = .inheritance
  /-- [s15] 원문: "위 감정평가의 가격시점은 망인의 사망일로부터 약 7개월 20일이 경과한 1995. 8. 20.을 기준으로 하였을" -/
  f3 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.own = true ∧ e.asOf = some 19950820
  /-- [s15] 원문: "감정평가의 목적도 금융기관에 대한 담보제공을 위하여 이루어진 점" -/
  f4 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.forFiling = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "위 감정평가에 의한 감정가격을 ○○동 부동산에 대한 적정한 교환가치를 반영한 시가라고 할 수 없다" -/
  a1 : ∀ e, e ∈ w.evidence → e.asOf = some 19950820 → ¬ w.sound e

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ e, e ∈ w.evidence → e.asOf = some 19950820 → ¬ MarketValue w e := by
  intro e he h
  exact not_market_of_not_sound (ha.a1 e he h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    evidence := [{ kind := .appraisal, amount := 0, date := none, own := true, asOf := some 19950820, forFiling := some false }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ h
  exact h

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.Valuation.Cases.C2001Du6029

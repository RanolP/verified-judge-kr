import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1982-03-23 선고 81누82 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1982-03-23_81누82.md` (sha256 `3aea24c4bb4d83c8…`).
문장 대장: `docs/inh60/ledger/81누82.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C81Nu82

namespace I1

/-!
## 쟁점 81누82-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s8] 원문: "거기에 소론과 같은 상속재산의 가격평가에 관한법리를 오해하였거나 이유불비의 위법은 없다"

**미증명** (no_facts): 판결문에는 과세관청(피고)이 어떤 방법으로 어떤 가액을 써서 평가했는지 말하는 구절이 없다(w.method, w.used의 근거 없음). 원심이 매매가격 250,000,000원을 평가액으로 인정한 것과 그것이 정당하다는 판단만 있다. 그래서 매매가격이 시가라는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s8] 원문: "위 부동산의 상속 개시 당시의 현황에 의한 평가액" -/
  f2 : w.cause = .inheritance
  /-- [s8] 원문: "별표 1 기재 (1), (2) 목록 부동산은 피 상속인이 사망하기 이전인 1977.9.22 소외 김동휘에게 이를 금 234,600,000원에 매매계약을 맺고 계약금으로 금 20,000,000원을 받은 후 다시 사망 당일 그 대금을 금 250,000,000원으로 증액 결정하되" -/
  f3 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.own = true ∧ e.amount = 250000000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "위 부동산의 상속 개시 당시의 현황에 의한 평가액은 그 당시의 실지매매성립 가격인 위 금 250,000,000원으로 봄이 상당하다고 인정한 조치는 정당하고" -/
  a1 : ∀ e, e ∈ w.evidence → e.amount = 250000000 → MarketValue w e

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ e, e ∈ w.evidence ∧ e.own = true ∧ MarketValue w e := by
  obtain ⟨e, he, hk, ho, hamt⟩ := hf.f3
  exact ⟨e, he, ho, ha.a1 e he hamt⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    evidence := [{ kind := .sale, amount := 250000000, date := none, own := true }]
    sound := fun _ => True
    stable := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e he _
  rw [List.mem_singleton.mp he]
  exact .general _ rfl True.intro (Or.inr True.intro)

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C81Nu82

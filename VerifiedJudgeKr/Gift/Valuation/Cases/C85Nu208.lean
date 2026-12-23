import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1985-09-24 선고 85누208 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-09-24_85누208.md` (sha256 `4f196b039404c5f6…`).
문장 대장: `docs/inh60/ledger/85누208.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C85Nu208

namespace I1

/-!
## 쟁점 85누208-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s10] 원문: "객관적인 교환가치를 반영하는 일반적인 시가로 볼 수 없다고 한 점 또한 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제9조, 상속세법시행령 제5조 제1항" -/
  f1 : w.act = some .old
  /-- [s8] 원문: "위 각 거래당시 소외 동해생명의 주식은 증권거래소에 상장되지 아니한 소위 비상장주식이었던 사실" -/
  f2 : w.asset = .unlistedShare
  /-- [s8] 원문: "위 주식의 정상가격으로 볼 수 있는 위 소외 공영토건과의 거래시의 주당가액인 금 10,300원 보다 낮은 가격으로 자산을 양도한 것으로 간주하고" -/
  f3 : w.method = .market
  /-- [s8] 원문: "위 주식의 정상가격으로 볼 수 있는 위 소외 공영토건과의 거래시의 주당가액인 금 10,300원 보다 낮은 가격으로 자산을 양도한 것으로 간주하고" -/
  f4 : ∃ e, e ∈ w.used ∧ e.kind = .sale ∧ e.own = true ∧ e.amount = 10300

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이례에 속하는 회사의 경영권을 합쳐서 그 회사 총발행주식을 양도하는 거래가격은 주식만을 양도하는 정상적인 주식양도에 있어서의 객관적인 교환가치를 반영하는 일반적인 시가로 볼 수 없다고 한 점 또한 정당하다" -/
  a1 : ∀ e, e ∈ w.used → e.kind = .sale → e.amount = 10300 → ¬ w.sound e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  obtain ⟨e, he, hk, ho, hamt⟩ := hf.f4
  exact not_lawful_market_of_not_market hf.f3 he (not_market_of_not_sound (ha.a1 e he hk hamt))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    asset := .unlistedShare
    method := .market
    used := [{ kind := .sale, amount := 10300, date := none, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ _ h
  exact h

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C85Nu208

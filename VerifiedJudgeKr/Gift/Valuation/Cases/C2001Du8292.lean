import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2003-02-11 선고 2001두8292 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-02-11_2001두8292.md` (sha256 `cb44b6729b43ed13…`).
문장 대장: `docs/inh60/ledger/2001두8292.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2001Du8292

namespace I1

/-!
## 쟁점 2001두8292-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s8] 원문: "같은 취지의 원심판결은 정당하고, 거기에 상고이유로 든 주장과 같은 잘못이 없다"

**미증명** (rule_gap): 쟁점은 구 상속세법 시행령 제5조 제6항 제1호 (사)목의 지배주주 주식 10% 가산이 경영권 이전 여부와 무관하게 적용되는지다. 규칙은 보충적 평가방법의 산식을 옮기지 않고 suppApplied(판단 전제)로만 받는데, 판결문은 (사)목의 해석만 말하고 보충적 평가방법 전체를 법령대로 적용했다는 판단 구절이 없다. 과세관청이 보충적 평가방법으로 평가했다는 사실 문장, 평가기준일, 시가 후보가 모두 시가가 아니라는 구절도 이 쟁점 부분에는 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호로 전문 개정되기 전의 것) 제9조" -/
  f1 : w.act = some .old

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2001두8292-2 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s9] 원문: "이를 이 사건 주식거래의 시가로 볼 수 없다고 판단한 것은 옳고, 거기에 상고이유로 든 주장과 같은 잘못이 없다"

**미증명** (no_facts): 법원은 1994. 12. 29. 자 매매가액 하나가 시가가 아니라고만 판단했다. 그 밖에 시가로 볼 자료가 없다는 구절이 없어 '시가 후보 가운데 시가인 것이 없다'(HardToAssess w)를 끌어낼 수 없다. 과세관청이 보충적 평가방법으로 평가했다는 사실 문장, 평가기준일(이 사건 주식의 거래일)의 날짜도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호로 전문 개정되기 전의 것) 제9조" -/
  f1 : w.act = some .old
  /-- [s9] 원문: "소외 1이 1994. 12. 29. 그와 특수관계에 있지 아니한 소외 2로부터 이 사건 주식 1,700주를 주당 250,000원에 매수하였으나" -/
  f2 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.date = some 19941229 ∧ e.amount = 250000 ∧ e.own = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "위 거래 가격은 이 사건 주식의 거래일로부터 2년 전에 이루어진 단 1회의 거래에 불과할 뿐인 점 등을 고려하면 이를 이 사건 주식거래의 시가로 볼 수 없다" -/
  a1 : ∀ e, e ∈ w.evidence → e.date = some 19941229 → ¬ MarketValue w e

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    evidence := [{ kind := .sale, amount := 250000, date := some 19941229, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ hm
  exact not_market_of_not_sound (fun h => h) hm

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2001Du8292

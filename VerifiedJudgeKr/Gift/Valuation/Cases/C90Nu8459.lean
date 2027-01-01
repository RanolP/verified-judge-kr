import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1991-04-12 선고 90누8459 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-04-12_90누8459.md` (sha256 `3a401ff9b2de2917…`).
문장 대장: `docs/inh60/ledger/90누8459.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C90Nu8459

namespace I1

/-!
## 쟁점 90누8459-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s9] 원문: "위 감정가격을 이 사건 증여토지의 시가로 보고한 이 사건 과세처분은 위법하다고 판단하고 있는바, 이와 같은 원심판단은 정당한 것으로 수긍이 되고"

이 판결이 스스로 세운 법리로 증명함: price_stable
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s9] 원문: "이 사건 증여 당시의 시가" -/
  f2 : w.cause = .gift
  /-- [s9] 원문: "수증일로부터 4개월 20일 가량 지난 시점의 1988.12.19.자 감정가격" -/
  f3 : w.baseDate < 19881219
  /-- [s9] 원문: "이 사건 증여토지" -/
  f4 : w.asset = .land
  /-- [s9] 원문: "위 감정가격을 이 사건 증여토지의 시가로 보고한 이 사건 과세처분" -/
  f5 : w.method = .market
  /-- [s9] 원문: "이 사건 증여토지에 관하여 수증일로부터 4개월 20일 가량 지난 시점의 1988.12.19.자 감정가격" -/
  f6 : ∃ e, e ∈ w.used ∧ e.kind = .appraisal ∧ e.own = true ∧ e.asOf = some 19881219

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "그 가격을 이 사건 증여 당시의 시가로 보려면 그 사이에 가격상승이 없었다는 점에 관하여 입증이 있어야 할 것인데, 이에 관한 을 제9호증의1 내지 7의 기재로는 그 사이에 오히려 가격상승이 된 사실이 인정될 뿐 달리 이를 인정할 증거가 없다" -/
  a1 : ∀ e, e ∈ w.used → e.asOf = some 19881219 → ¬ w.stable e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  obtain ⟨e, hu, hk, ho, hd⟩ := hf.f6
  refine not_lawful_market_of_not_market hf.f5 hu (not_market_old_of_unstable ?_ ?_)
  · simp [OldLaw, hf.f1]
  · intro h
    cases h with
    | inl h =>
      have h2 := h.2
      rw [hd] at h2
      have h3 : 19881219 = w.baseDate := Option.some.inj h2
      have h4 : w.baseDate < 19881219 := hf.f3
      rw [← h3] at h4
      exact absurd h4 (by decide)
    | inr h => exact ha.a1 e hu hd h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift
    baseDate := 19880730
    asset := .land
    method := .market
    used := [{ kind := .appraisal, amount := 0, date := none, own := true, asOf := some 19881219 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, by decide, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ h
  exact h

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 90누8459-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "을 제9호증의 1 내지 7을 단지 소급감정이라는 사유만으로 이를 배척하고 이 사건 증여재산에 부과될 정당한 세액이 얼마인지 가려보지 아니한 채 이 사건 과세처분 전부를 취소하였음은 증여재산평가에 관하여 심리미진 내지는 채증법칙을 위반한 위법이 있거나"

**미증명** (court_undetermined): 대법원은 소급감정이어도 시가로 볼 수 있다는 법리만 밝히고, 증여일을 기준시점으로 한 한국감정원의 감정가격(을 제9호증)으로 증여 당시 시가를 인정하지 못할 다른 사유가 있는지를 원심이 심리하지 않았다는 이유로 파기환송했다. 그 감정가격이 시가인지, 그에 따른 정당한 세액이 얼마인지에 관한 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s13] 원문: "이 사건 증여재산" -/
  f2 : w.cause = .gift
  /-- [s10] 원문: "이 사건 토지인 서울 종로구 (주소 1 생략) 대지 214.9평방미터" -/
  f3 : w.asset = .land
  /-- [s10] 원문: "한국감정원이 이 사건 증여 당시를 기준시점으로 이 사건 토지인 서울 종로구 (주소 1 생략) 대지 214.9평방미터의 가액을 평가한 을 제9호증의 1 내지 7" -/
  f4 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.own = true ∧ e.asOf = some w.baseDate

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift
    asset := .land
    evidence := [{ kind := .appraisal, amount := 0, date := none, own := true, asOf := some 20000101 }] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C90Nu8459

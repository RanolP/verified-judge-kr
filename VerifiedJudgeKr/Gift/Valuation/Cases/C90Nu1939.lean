import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1990-07-27 선고 90누1939 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-07-27_90누1939.md` (sha256 `3a6fc534dd0452b0…`).
문장 대장: `docs/inh60/ledger/90누1939.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C90Nu1939

namespace I1

/-!
## 쟁점 90누1939-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s9] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 되고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s8] 원문: "이 사건 상속개시일(1985.10.17.)" -/
  f2 : w.cause = .inheritance ∧ w.baseDate = 19851017
  /-- [s8] 원문: "이 사건 상속재산 중 수원시 (주소 1 생략) 대지와 (주소 2 생략) 대지" -/
  f3 : w.asset = .land
  /-- [s8] 원문: "피고가 상속세법 기본통칙 39...9 제1항 제2호에 따라 위 매매대금을 상속재산의 가액으로 평가하여" -/
  f4 : w.method = .market
  /-- [s8] 원문: "1986.4.17. 원고 2 및 원고 3이 서울체신청에 매도하고 그 대금으로 금 345,000,000원을 받은 사실" -/
  f5 : ∃ e, e ∈ w.used ∧ e.kind = .sale ∧ e.own = true ∧ e.date = some 19860417 ∧ e.amount = 345000000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "이 사건상속개시 당시와 위 매매시점 사이에 시가의 변동이 없었다고 단정할 아무런 자료가 없는" -/
  a1 : ∀ e, e ∈ w.used → e.kind = .sale → e.date = some 19860417 → ¬ w.stable e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  obtain ⟨e, hu, hk, ho, hd, hamt⟩ := hf.f5
  refine not_lawful_market_of_not_market hf.f4 hu (not_market_old_of_unstable ?_ ?_)
  · simp [OldLaw, hf.f1]
  · intro h
    cases h with
    | inl h => rw [hk] at h; exact absurd h.1 (by decide)
    | inr h => exact ha.a1 e hu hk hd h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    baseDate := 19851017
    asset := .land
    method := .market
    used := [{ kind := .sale, amount := 345000000, date := some 19860417, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, ⟨rfl, rfl⟩, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ _ h
  exact h

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C90Nu1939

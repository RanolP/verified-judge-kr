import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1993-04-13 선고 92누14113 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-04-13_92누14113.md` (sha256 `b31aec36b274a651…`).
문장 대장: `docs/inh60/ledger/92누14113.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C92Nu14113

namespace I1

/-!
## 쟁점 92누14113-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s8] 원문: "원심의 위와 같은 인정판단은 정당한 것으로 수긍이 되고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제9조 제1항, 구 상속세법시행령(1990.12.31.대통령령 제13196호로 개정되기 전의 것) 제5조 제1항" -/
  f1 : w.act = some .old
  /-- [s8] 원문: "원고들이 1990.2.12. 상속한 이 사건 토지들" -/
  f2 : w.cause = .inheritance
  /-- [s8] 원문: "원고들이 1990.2.12. 상속한 이 사건 토지들" -/
  f3 : w.baseDate = 19900212
  /-- [s8] 원문: "원고들이 1990.2.12. 상속한 이 사건 토지들" -/
  f4 : w.asset = .land
  /-- [s8] 원문: "피고가 위 수용보상예정가액을 이 사건 토지들의 상속개시 당시의 시가로 본 것" -/
  f5 : w.method = .market
  /-- [s8] 원문: "피고가 위 수용보상예정가액을 이 사건 토지들의 상속개시 당시의 시가로 본 것" -/
  f6 : ∃ e, e ∈ w.used
  /-- [s8] 원문: "피고가 위 수용보상예정가액을 이 사건 토지들의 상속개시 당시의 시가로 본 것" -/
  f7 : ∀ e, e ∈ w.used → e.own = true
  /-- [s8] 원문: "두 감정기관의 감정평가액을 산술평균한 금 1,492,526,000원을 위 토지들의 수용보상가액으로 결정하고" -/
  f8 : ∀ e, e ∈ w.used → e.amount = 1492526000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "위와 같은 짧은 기간 동안에라도 급격한 지가상승을 초래할 만한 특별한 사정이 존재하였다고 볼 만한 아무런 자료가 없는 이 사건에서는" -/
  a1 : ∀ e, e ∈ w.used → w.stable e
  /-- [s8] 원문: "위 수용보상예정가액은 상속개시 당시의 위 토지들의 시가도 적정하게 반영하고 있다고 봄이 상당하므로" -/
  a2 : ∀ e, e ∈ w.used → w.sound e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lawful w := by
  simp only [Lawful, hf.f5]
  refine ⟨?_, ?_, ?_⟩
  · intro h
    have h1 := h.1
    simp [NewLaw, hf.f1] at h1
  · intro h
    obtain ⟨e, he⟩ := hf.f6
    rw [h] at he
    cases he
  · intro e he
    exact .general e (hf.f7 e he) (ha.a2 e he) (Or.inr (ha.a1 e he))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    baseDate := 19900212
    asset := .land
    method := .market
    used := [{ kind := .expropriation, amount := 1492526000, date := none, own := true }]
    sound := fun _ => True
    stable := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl⟩, ?_, ?_⟩, ⟨?_, ?_⟩⟩
  · intro e he
    rw [List.mem_singleton.mp he]
  · intro e he
    rw [List.mem_singleton.mp he]
  · intro e _
    trivial
  · intro e _
    trivial

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C92Nu14113

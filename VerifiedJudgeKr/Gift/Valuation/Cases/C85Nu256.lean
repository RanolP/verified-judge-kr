import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1985-07-23 선고 85누256 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-07-23_85누256.md` (sha256 `55e09f03998d9449…`).
문장 대장: `docs/inh60/ledger/85누256.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C85Nu256

namespace I1

/-!
## 쟁점 85누256-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s10] 원문: "위 감정가액을 2년이 경과한 상속개시당시의 시가라고 단정할 수 없다고 할 것이며 타에 상속개시당시의 시가를 인정할 자료를 기록상 찾아 볼 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1979.12.28 법률 제3197호로써 개정 되기 전의 것) 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s7] 원문: "상속재산중 서울 영등포구 (주소 생략) 대 270평 1홉" -/
  f2 : w.cause = .inheritance ∧ w.asset = .land
  /-- [s7] 원문: "상속개시당시인 1979.12.31." -/
  f3 : w.baseDate = 19791231
  /-- [s7] 원문: "상속개시 2년전인 1977.11.21. 감정한 가액인 금 40,515,000원(평당 금150,000원)으로 과세표준으로 하였음" -/
  f4 : w.method = .market
  /-- [s7] 원문: "상속개시 2년전인 1977.11.21. 감정한 가액인 금 40,515,000원(평당 금150,000원)으로 과세표준으로 하였음" -/
  f5 : ∃ e, e ∈ w.used ∧ e.kind = .appraisal ∧ e.own = true ∧ e.amount = 40515000 ∧ e.date = some 19771121
  /-- [s7] 원문: "위 평가액이 상속개시당시의 것이 아니라 하더라도" -/
  f6 : ∀ e, e ∈ w.used → e.amount = 40515000 → e.asOf ≠ some w.baseDate

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "물가변동이 심하였던 우리 사회의 실정으로 볼 때 그것이 2년후의 상속개시당시의 시가라고 볼 수 없을 뿐 아니라 원심에서도 인정하고 있는 바와 같이 그후 물가가 상승하고 있는 바에야 더욱 그러하며" -/
  a1 : ∀ e, e ∈ w.used → e.kind = .appraisal → e.amount = 40515000 → ¬ w.stable e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  obtain ⟨e, he, hk, ho, hamt, hd⟩ := hf.f5
  refine not_lawful_market_of_not_market hf.f4 he (not_market_old_of_unstable ?_ ?_)
  · simp [OldLaw, hf.f1]
  · intro hs
    cases hs with
    | inl h => exact hf.f6 e he hamt h.2
    | inr h => exact ha.a1 e he hk hamt h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    baseDate := 19791231
    asset := .land
    method := .market
    used := [{ kind := .appraisal, amount := 40515000, date := some 19771121, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, ⟨rfl, rfl⟩, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl, rfl⟩, ?_⟩, ⟨?_⟩⟩
  · intro e he _
    have h := List.mem_singleton.mp he
    subst h
    simp
  · intro e _ _ _ h
    exact h

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C85Nu256

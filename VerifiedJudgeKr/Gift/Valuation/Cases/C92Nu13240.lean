import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1993-05-14 선고 92누13240 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-05-14_92누13240.md` (sha256 `8f76c5a2c407e878…`).
문장 대장: `docs/inh60/ledger/92누13240.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C92Nu13240

namespace I3

/-!
## 쟁점 92누13240-3 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s15] 원문: "위 대차대조표상의 가액을 상속개시 당시의 위 시설장치등의 평가액으로 본 원심의 판단은 결과적으로 정당하고"

**미증명** (vocab_gap): 과세관청은 피상속인이 소득세 신고 때 낸 대차대조표의 가액(1987.12.31. 기준, 감가상각 후 가액)을 시설장치 등의 상속재산 가액으로 삼았다. 장부가액은 가액 자료의 종류(매매·감정·수용·경매·공매)에 없고, 판결문은 이것이 시가로 본 것인지 보충적 평가방법(참조조문의 구 시행령 제5조 제2항 제3호·제7호)인지 말하지 않아 w.method도 정할 수 없다. 상속개시일을 적은 구절도 없다. '시가를 산정하기 어렵다'거나 산식을 법령대로 적용했다는 판단 구절도 따로 없다(결론 문장뿐이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "구 상속세법(1990.12.31. 법률 제4283호로 개정되기 전의 것)" -/
  f1 : w.act = some .old
  /-- [s14] 원문: "이는 △△예식장과는 별도로 상속재산에 포함된다고 할 것이며" -/
  f2 : w.cause = .inheritance
  /-- [s14] 원문: "△△예식장의 전화가입권, 차량운반구, 시설장치 및 비품" -/
  f3 : w.asset = .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    asset := .other }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I6

/-!
## 쟁점 92누13240-6 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s21] 원문: "그 매매가격은 상속개시 당시의 위 부동산의 시가라고 볼 수 있다고 할 것이니 이 점에 관한 원심의 판단은 정당하고"

**미증명** (no_facts): Lawful w에는 과세관청이 그 매매가격을 시가로 보아 평가했다는 사실(w.method, w.used)과 그 매매가격이 정상적인 거래로 형성되어 객관적 교환가치를 반영한다는 판단(sound)이 필요한데, 판결문에는 둘 다 구절이 없다. '그 매매가격은 시가라고 볼 수 있다'는 결론 문장이어서 전제로 받지 않았다. 상속개시일도 '매도시기가 상속개시일로부터 10일 정도'라고만 되어 있어 날짜를 적지 못했다. 매매가격이 평가기준일 현재의 가액이라는 부분(Stable)만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "구 상속세법(1990.12.31. 법률 제4283호로 개정되기 전의 것)" -/
  f1 : w.act = some .old
  /-- [s21] 원문: "상속재산인 원심판시 별지목록 1, 2부동산" -/
  f2 : w.cause = .inheritance
  /-- [s21] 원문: "상속재산인 원심판시 별지목록 1, 2부동산이 1988.4.3. 및 같은 해 4.21. 각 매도되었다는 원심의 사실인정은 옳고" -/
  f3 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.own = true ∧ e.date = some 19880403
  /-- [s21] 원문: "상속재산인 원심판시 별지목록 1, 2부동산이 1988.4.3. 및 같은 해 4.21. 각 매도되었다는 원심의 사실인정은 옳고" -/
  f4 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.own = true ∧ e.date = some 19880421

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "상속개시일과 위 각 매매시점과의 사이에 가격변동이 있었음을 추인할 만한 특별한 사정이 엿보이지 아니하므로" -/
  a1 : ∀ e, e ∈ w.evidence → e.kind = .sale → (e.date = some 19880403 ∨ e.date = some 19880421) → w.stable e

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.own = true ∧ Stable w e := by
  obtain ⟨e, he, hk, ho, hd⟩ := hf.f3
  exact ⟨e, he, hk, ho, Or.inr (ha.a1 e he hk (Or.inl hd))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    evidence := [{ kind := .sale, amount := 0, date := some 19880403, own := true }, { kind := .sale, amount := 0, date := some 19880421, own := true }]
    stable := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, ⟨_, List.mem_cons_self _ _, rfl, rfl, rfl⟩, ⟨_, List.mem_cons_of_mem _ (List.mem_singleton.mpr rfl), rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ _
  trivial

#assert_no_extra_axioms consistent

end I6

end VJK.Gift.Valuation.Cases.C92Nu13240

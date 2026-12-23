import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1993-12-10 선고 93누18891 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-12-10_93누18891.md` (sha256 `2475a1cdb6c62755…`).
문장 대장: `docs/inh60/ledger/93누18891.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C93Nu18891

namespace I1

/-!
## 쟁점 93누18891-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s11] 원문: "그 시가를 산정하기 어려운 때에 해당하므로 이 사건 주식의 가액은 구 상속세법시행령 제5조 제5항 제1호 나목 소정의 보충적 평가방법에 의하여 산정하여야 할 것"

**미증명** (no_facts): 법원은 거래실례가액과 감정가액이 시가가 아니라는 판단에서 곧바로 '시가를 산정하기 어려운 때'라고 결론지었다. HardToAssess w(시가 후보 가운데 시가인 것이 없다)를 끌어내려면 그 둘 말고는 시가로 볼 자료가 없다는 판단 구절이 있어야 하는데 판결문에 없다(결론 문장뿐이다). 거래실례가액과 감정가액이 시가가 아니라는 부분만 증명했다. 대법원은 원심을 파기환송했으나 이 쟁점(시가 산정이 어려운 때에 해당하여 보충적 평가방법에 의하여야 한다)에 대해서는 스스로 결론을 냈다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법 (1990.12.31. 법률 제4283호로 개정되기 전의 것) 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s8] 원문: "원고가 1989.10.30. 아버지인 소외 1로부터 비상장법인인 소외 제일화섬주식회사(이하 소외회사라고 한다)의 주식 8,280주(이하 이 사건 주식이라고 한다)를 증여받았는데" -/
  f2 : w.cause = .gift
  /-- [s8] 원문: "원고가 1989.10.30. 아버지인 소외 1로부터" -/
  f3 : w.baseDate = 19891030
  /-- [s8] 원문: "비상장법인인 소외 제일화섬주식회사(이하 소외회사라고 한다)의 주식 8,280주" -/
  f4 : w.asset = .unlistedShare
  /-- [s8] 원문: "제5조 제5항 제1호 나목 소정의 보충적 평가방법에 의하여 증여재산의 가액을 산정하여 이 사건 과세처분을 한 사실" -/
  f5 : w.method = .supplementary
  /-- [s8] 원문: "소외 2가 이 사건 증여가 있기 전인 1989.6.10. 소외 회사의 대표이사인 소외 3에게 자신의 주식 9,300주 전부를 액면가인 1주당 금 10,000원에 양도한 사실" -/
  f6 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.date = some 19890610 ∧ e.amount = 10000
  /-- [s10] 원문: "이 사건 주식의 가액을 1주당 금 37,594원으로 평가한다고 하였으니, 위 감정평가는" -/
  f7 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.amount = 37594

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "위 소외 2와 소외 3간의 거래실례가액이나 위 감정평가에 의한 가액이 이 사건 주식의 객관적인 교환가치를 적정하게 반영하고 있는 시가에 해당한다고 볼 수 없는 이상" -/
  a1 : ∀ e, e ∈ w.evidence → ((e.kind = .sale ∧ e.date = some 19890610) ∨ (e.kind = .appraisal ∧ e.amount = 37594)) → ¬ w.sound e

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ e, e ∈ w.evidence → ((e.kind = .sale ∧ e.date = some 19890610) ∨ (e.kind = .appraisal ∧ e.amount = 37594)) → ¬ MarketValue w e := by
  intro e he h
  exact not_market_of_not_sound (ha.a1 e he h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift
    baseDate := 19891030
    asset := .unlistedShare
    method := .supplementary
    evidence := [{ kind := .sale, amount := 10000, date := some 19890610, own := true }, { kind := .appraisal, amount := 37594, date := none, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, ⟨_, List.mem_cons_self _ _, rfl, rfl, rfl⟩, ⟨_, List.mem_cons_of_mem _ (List.mem_singleton.mpr rfl), rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ h
  exact h

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C93Nu18891

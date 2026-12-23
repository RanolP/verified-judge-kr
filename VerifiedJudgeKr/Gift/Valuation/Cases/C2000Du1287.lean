import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2000-07-28 선고 2000두1287 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-07-28_2000두1287.md` (sha256 `6d16be3bcb53051c…`).
문장 대장: `docs/inh60/ledger/2000두1287.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2000Du1287

namespace I2

/-!
## 쟁점 2000두1287-2 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s15] 원문: "이를 이 사건 상속재산 중 고려서적 주식 98,395주의 시가로 볼 수 있다고 판단한 조치는 수긍이 가고"

**미증명** (no_facts): 상속개시일(1989. 12. 25.경)과 매매일(1990. 6. 21.) 사이에 가격변동이 없다는 판단 구절이 없다. 규칙은 평가기준일과 다른 날의 매매가액을 시가로 보려면 Stable(가격변동 없음)을 요구하는데, 법원은 거래의 시기와 상속개시일에 근접한 평가가액(27,704원)과의 근접성 '등에 비추어' 정상적인 거래가격이라고만 했다. 그래서 MarketValue, 나아가 ¬ HardToAssess w를 끌어내지 못한다. '시가로 볼 수 있다'는 구절은 결론 자체여서 판단 전제로 받지 않았다. 과세관청이 보충적 평가방법을 썼다는 사실 문장도 없다(s14는 일반 법리).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1994. 12. 22. 법률 제4805호로 개정되기 전의 것) 제9조" -/
  f1 : w.act = some .old
  /-- [s15] 원문: "이 사건 상속재산 중 고려서적 주식 98,395주" -/
  f2 : w.cause = .inheritance
  /-- [s10] 원문: "이 사건 상속개시 당시인 1989. 12. 25.경" -/
  f3 : w.baseDate = 19891225
  /-- [s15] 원문: "고려서적 주식회사(이하 '고려서적'이라 한다)의 비상장주식" -/
  f4 : w.asset = .unlistedShare
  /-- [s15] 원문: "이 사건 상속개시 이후 1990. 6. 21. 소외 3과 소외 4 사이에 이루어진 고려서적 주식회사(이하 '고려서적'이라 한다)의 비상장주식 6,200주의 매매에서 정해진 거래가격인 1주당 25,000원" -/
  f5 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.own = true ∧ e.date = some 19900621 ∧ e.amount = 25000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "객관적 교환가치가 적정하게 반영된 정상적인 거래의 실례가 있는 경우의 거래가격으로 인정되므로" -/
  a1 : ∀ e, e ∈ w.evidence → e.kind = .sale → e.date = some 19900621 → w.sound e

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ e, e ∈ w.evidence ∧ e.own = true ∧ w.sound e := by
  obtain ⟨e, he, hk, ho, hd, _⟩ := hf.f5
  exact ⟨e, he, ho, ha.a1 e he hk hd⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    baseDate := 19891225
    asset := .unlistedShare
    evidence := [{ kind := .sale, amount := 25000, date := some 19900621, own := true }]
    sound := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ _
  trivial

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2000Du1287

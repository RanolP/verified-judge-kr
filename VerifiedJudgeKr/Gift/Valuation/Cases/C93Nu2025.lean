import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1993-07-27 선고 93누2025 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-07-27_93누2025.md` (sha256 `9f2a8de78f63cdf3…`).
문장 대장: `docs/inh60/ledger/93누2025.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C93Nu2025

namespace I1

/-!
## 쟁점 93누2025-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s8] 원문: "원고가 증여받은 토지의 시가로 보고 한 이 사건 처분이 적법하다고 판단한 조치는 정당한 것으로 수긍이 된다"

**미증명** (no_facts): 과세관청이 시가로 본 매매가액이 시가(MarketValue)이려면 구법 체계에서는 평가기준일(증여일)과 매매계약일 사이에 가격변동이 없다는 것(Stable)이 필요한데, 판결문에는 매매가 증여일로부터 5일 후라는 사실만 있고 그 사이 가격변동이 없다는 판단 구절이 없다. 증여일(평가기준일)과 매매계약일의 날짜도 없다. 또 과세관청이 쓴 가액이 이 매매에서 나온 것뿐이라는 것은 문맥으로 알 수 있으나 w.used의 모든 원소에 관한 사실로 옮길 구절은 없다. 매매대금이 정상적인 거래에 의한 가격이라는 판단(sound)까지만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s8] 원문: "원고가 증여받은 이 사건 토지" -/
  f2 : w.cause = .gift
  /-- [s8] 원문: "원고가 증여받은 이 사건 토지" -/
  f3 : w.asset = .land
  /-- [s8] 원문: "산정한 금액을 원고가 증여받은 토지의 시가로 보고 한 이 사건 처분" -/
  f4 : w.method = .market
  /-- [s8] 원문: "원고가 증여받은 이 사건 토지를 포함한 그 인접한 4필지의 토지를 그 증여일로부터 5일 후에 계약금 20억원은 계약당일에, 중도금 60억원은 2년 후에 지급하고, 잔대금 42억원은 2년 6개월 후에 준공될 오피스텔의 소유권이전으로 그 지급에 갈음하기로 하여 그 총대금을 122억원으로 약정하여 소외 공영토건 주식회사에 매매한 사실" -/
  f5 : ∃ e, e ∈ w.used ∧ e.kind = .sale ∧ e.own = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "위 매매계약상의 대금이 정상적인 거래에 의한 가격이 아닌 특별사정에 따른 가격이라고는 볼 수 없으므로" -/
  a1 : ∀ e, e ∈ w.used → e.kind = .sale → w.sound e

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ DeemedMarket w ∧ ∃ e, e ∈ w.used ∧ e.own = true ∧ w.sound e := by
  obtain ⟨e, hu, hk, ho⟩ := hf.f5
  refine ⟨?_, e, hu, ho, ha.a1 e hu hk⟩
  intro hd
  have hn := hd.1
  simp [NewLaw, hf.f1] at hn

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift
    asset := .land
    method := .market
    used := [{ kind := .sale, amount := 0, date := none, own := true }]
    sound := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _
  trivial

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C93Nu2025

import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2007-08-23 선고 2005두5574 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-08-23_2005두5574.md` (sha256 `b536e849da7cd30c…`).
원심: 서울고등법원 2005-05-18 선고 2003누19359, precedent-kr `세무/하급심/서울고등법원_2005-05-18_2003누19359.md` (sha256 `9cca1aacfaeffb03…`).
문장 대장: `docs/inh60/ledger/2005두5574.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2005Du5574

namespace I1

/-!
## 쟁점 2005두5574-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s11] 원문: "원심이 같은 취지에서 증여세 부과 대상인 소외 회사 주식에 관하여 그 시가를 산정하기 어려운 경우에 해당한다고 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세 및 증여세법 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s11] 원문: "증여세 부과 대상인 소외 회사 주식" -/
  f2 : w.cause = .gift
  /-- [s11] 원문: "증여세 부과 대상인 소외 회사 주식에 관하여 그 시가를 산정하기 어려운 경우에 해당한다고 판단한 것은 정당하고, 비상장주식 평가기준으로서의 시가에 관한 법리오해의 위법이 없다" -/
  f3 : w.asset = .unlistedShare
  /-- [s10] 원문: "소외 회사의 전체 주식을 4억 원으로 정하여 소외 회사를 양도한 사실" -/
  f4 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.amount = 400000000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "그 거래가액은 이를 증여일 당시 소외 회사 주식에 대한 객관적 교환가격으로서의 시가라고 볼 수 없을 뿐만 아니라" -/
  a1 : ∀ e, e ∈ w.evidence → e.kind = .sale → e.amount = 400000000 → ¬ w.sound e
  /-- [원심 서울고등법원 2005-05-18 선고 2003누19359 · a152] 원문: "달리 시가에 의하여 평가할 수 있는 방법이 없으므로"
  상급심이 수긍함: [s11] "원심이 같은 취지에서 증여세 부과 대상인 소외 회사 주식에 관하여 그 시가를 산정하기 어려운 경우에 해당한다고 판단한 것은 정당하고" -/
  a2 : ∀ e, e ∈ w.evidence → ¬ (e.kind = .sale ∧ e.amount = 400000000) → ¬ MarketValue w e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : HardToAssess w := by
  intro e he
  cases Classical.em (e.kind = .sale ∧ e.amount = 400000000) with
  | inl h => exact not_market_of_not_sound (ha.a1 e he h.1 h.2)
  | inr h => exact ha.a2 e he h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    asset := .unlistedShare
    evidence := [{ kind := .sale, amount := 400000000, date := none, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl⟩⟩, ⟨?_, ?_⟩⟩
  · intro e _ _ _ h
    exact h
  · intro e he hn
    have h : e = { kind := .sale, amount := 400000000, date := none, own := true } := List.mem_singleton.mp he
    exact absurd (by rw [h]; exact ⟨rfl, rfl⟩) hn

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005두5574-2 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s13] 원문: "소외 회사의 원고 보조참가인에 대한 대여금채권이나 체당납입금반환채권은 소외 회사의 순자산가액에 포함된다고 봄이 상당하므로, 같은 취지의 원심 판단은 정당하고"

**미증명** (rule_gap): 하급심(a152)으로 과세관청의 평가방법은 채웠다. 남는 요건 suppApplied(보충적 평가방법을 법령대로 적용)는 이 쟁점에서 다투는 것(가장납입 관련 채권이 순자산가액에 들어가는지) 자체를 담고 있어 판단 전제로 받으면 순환이다. 규칙에 순자산가액의 구성요소를 말하는 어휘가 없다(ledger_gaps).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세 및 증여세법 제60조 제3항, 제63조 제1항 제1호 (다)목" -/
  f1 : w.act = some .ietga
  /-- [s13] 원문: "명의신탁에 의한 증여추정 당시" -/
  f2 : w.cause = .gift
  /-- [s13] 원문: "같은 취지의 원심 판단은 정당하고, 비상장주식의 보충적 평가방법에 관한 법리를 오해하거나" -/
  f3 : w.asset = .unlistedShare
  /-- [원심 서울고등법원 2005-05-18 선고 2003누19359 · a152] 원문: "보충적 평가방법에 의하여 과세대상 주식의 가액을 평가한 이 사건 부과처분의 조치"
  상급심이 수긍함: [s13] "같은 취지의 원심 판단은 정당하고" -/
  f4 : w.method = .supplementary

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "소외 회사 주식에 관하여 그 시가를 산정하기 어려운 경우에 해당한다고 판단한 것은 정당하고" -/
  a1 : HardToAssess w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.suppApplied → Lawful w := by
  intro h
  simp only [Lawful, hf.f4]
  exact ⟨Or.inl ha.a1, h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    asset := .unlistedShare
    method := .supplementary }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨?_⟩⟩
  intro e he
  cases he

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2005Du5574

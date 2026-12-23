import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2007-08-23 선고 2005두5574 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-08-23_2005두5574.md` (sha256 `b536e849da7cd30c…`).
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

**미증명** (no_facts): HardToAssess w는 시가 후보 전부가 시가가 아니라는 것이다. 판결문은 소외 회사 양도계약의 거래가액(4억 원) 하나가 시가가 아니라고만 판단했고(s10), '달리 시가로 볼 자료가 없다'는 구절이 없다. s11의 '시가를 산정하기 어려운 경우에 해당한다'는 결론 자체여서 전제로 받을 수 없다. 그 거래가액이 시가가 아니라는 부분만 부분 증명했다. 증여일의 날짜를 적은 구절도 없다.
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

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "그 거래가액은 이를 증여일 당시 소외 회사 주식에 대한 객관적 교환가격으로서의 시가라고 볼 수 없을 뿐만 아니라" -/
  a1 : ∀ e, e ∈ w.evidence → e.kind = .sale → e.amount = 400000000 → ¬ w.sound e

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.amount = 400000000 ∧ ¬ MarketValue w e := by
  obtain ⟨e, he, hk, hamt⟩ := hf.f4
  exact ⟨e, he, hk, hamt, not_market_of_not_sound (ha.a1 e he hk hamt)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    asset := .unlistedShare
    evidence := [{ kind := .sale, amount := 400000000, date := none, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ _ h
  exact h

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005두5574-2 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s13] 원문: "소외 회사의 원고 보조참가인에 대한 대여금채권이나 체당납입금반환채권은 소외 회사의 순자산가액에 포함된다고 봄이 상당하므로, 같은 취지의 원심 판단은 정당하고"

**미증명** (no_facts): Lawful w에는 과세관청이 보충적 평가방법으로 평가했다는 사실(w.method = .supplementary)과 그 방법을 법령대로 적용했다는 판단(suppApplied)이 필요하다. 판결문에는 과세관청의 평가방법을 말하는 사실 구절이 없고(s12는 일반 법리), 법원의 판단(s13)은 가장납입 관련 채권이 순자산가액에 포함된다는 산정요소 하나에 관한 것이어서 suppApplied 전체를 말하지 않는다. 순자산가액의 구성요소(채권의 포함 여부, 회수불능)를 말하는 어휘도 World에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세 및 증여세법 제60조 제3항, 제63조 제1항 제1호 (다)목" -/
  f1 : w.act = some .ietga
  /-- [s13] 원문: "명의신탁에 의한 증여추정 당시" -/
  f2 : w.cause = .gift
  /-- [s13] 원문: "같은 취지의 원심 판단은 정당하고, 비상장주식의 보충적 평가방법에 관한 법리를 오해하거나" -/
  f3 : w.asset = .unlistedShare

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "소외 회사 주식에 관하여 그 시가를 산정하기 어려운 경우에 해당한다고 판단한 것은 정당하고" -/
  a1 : HardToAssess w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    asset := .unlistedShare }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨?_⟩⟩
  intro e he
  cases he

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2005Du5574

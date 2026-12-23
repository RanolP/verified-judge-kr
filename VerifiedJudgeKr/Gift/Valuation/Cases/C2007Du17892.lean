import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2010-02-11 선고 2007두17892 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-02-11_2007두17892.md` (sha256 `d245ad6bbf212bb3…`).
문장 대장: `docs/inh60/ledger/2007두17892.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2007Du17892

namespace I1

/-!
## 쟁점 2007두17892-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s31] 원문: "시가에 해당한다고 봄이 상당하다"

**미증명** (vocab_gap): 법인세 부당행위계산 사건에서 비상장주식의 순자산가액을 이루는 토지사용권을 고시가격으로 평가한 것이다. 고시가격은 가액 자료의 종류(Kind)에 없고, 주식 양도일(2000. 2. 25.)은 상속개시일·증여일이 아니어서 baseDate·cause로 옮기지 못했으며, 과세관청이 '매매등의 가액을 시가로 보아 평가했다'(w.method = .market)는 구절도 없다. 시가(MarketValue)의 나머지 요건인 평가기준일 현재의 가액(Stable)을 말하는 판단 구절도 없다. 객관적 교환가치를 반영한다는 판단(sound)만 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 상속세 및 증여세법(2003. 12. 30. 법률 제7010호로 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s27] 원문: "피고는 이 사건 토지사용권에 대하여는 홍콩과학기술원(Hong Kong Science and Technology Parks Corporation)의 고시가격인 1,600 홍콩달러/㎡에 기초하여 62,752,000 홍콩달러(= 39,220㎡ × 1,600 홍콩달러, 원화로 환산하면 9,184,382,720원)로 산정하고" -/
  f2 : ∃ e, e ∈ w.used ∧ e.amount = 9184382720

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "홍콩과학기술원의 고시가격은 이 사건 토지사용권에 대한 일반적이고 정상적인 거래에 의하여 형성된 객관적 교환가격이거나 그렇지 않더라도 이는 객관적이고 합리적인 방법으로 평가된 가액" -/
  a1 : ∀ e, e ∈ w.used → e.amount = 9184382720 → w.sound e

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ e, e ∈ w.used ∧ w.sound e := by
  obtain ⟨e, he, hamt⟩ := hf.f2
  exact ⟨e, he, ha.a1 e he hamt⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    used := [{ kind := .sale, amount := 9184382720, date := none, own := true }]
    sound := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, ⟨_, List.mem_singleton.mpr rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _
  trivial

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007두17892-2 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s43] 원문: "이 사건 기계장비를 장부가액에 따라 산정하여 이루어진 이 사건 처분은 위법하다고 할 것이다"

**미증명** (no_facts): 과세관청이 기계장비(또는 이 사건 주식)를 보충적 평가방법으로 평가했다(w.method = .supplementary)고 말하는 사실 구절이 없다. 판결문은 과세관청이 회계법인의 평가(장부가액)를 그대로 인정했다고만 한다(s27, s28, s39, s40). 장부가액이 시가가 아니라는 판단 구절도 따로 없어 시가 평가 쪽으로도 증명하지 못한다. 보충적 평가방법으로 평가한 것이라면 위법하다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m14] 원문: "구 상속세 및 증여세법(2003. 12. 30. 법률 제7010호로 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s39] 원문: "이 사건 기계장비에 대한 보충적 평가방법은 이를 처분할 때에 취득할 수 있다고 예상되는 가액에 의하여 평가하는 것이 원칙임에도 피고는 막연히 그 장부가액에 의하여 이 사건 기계장비의 가액을 산정한 점" -/
  a1 : ¬ w.suppApplied

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.method = .supplementary → ¬ Lawful w := by
  intro hm
  exact not_lawful_supp_of_misapplied hm ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl⟩, ⟨?_⟩⟩
  intro h
  exact h

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2007Du17892

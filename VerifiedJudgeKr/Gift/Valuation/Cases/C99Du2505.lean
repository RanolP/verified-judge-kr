import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2000-02-11 선고 99두2505 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-02-11_99두2505.md` (sha256 `5f585d11f2aa37ef…`).
문장 대장: `docs/inh60/ledger/99두2505.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C99Du2505

namespace I2

/-!
## 쟁점 99두2505-2 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s17] 원문: "원심의 위와 같은 판단은 정당하고, 거기에 비상장주식의 시가에 관한 법리오해의 위법은 없다"

**미증명** (no_facts): 법원은 원고가 시가라고 내세운 두 가지(1991. 2. 1. 자 매매계약의 가격, 신주 발행가액인 액면금액)를 배척했을 뿐 '달리 시가로 볼 자료가 없다'거나 '시가를 산정하기 어렵다'고 말한 구절이 없다. 그래서 모든 시가 후보에 관한 명제 HardToAssess w를 끌어낼 수 없다. 신주 발행가액(액면금액)은 가액 자료의 종류(Kind)로 옮길 수 없다(vocab_gap). 평가기준일도 '1993. 6.'로만 적혀 있어 날짜로 옮기지 못했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1993. 12. 31. 법률 제4662호로 개정되기 전의 것) 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s10] 원문: "그로 인하여 얻은 이익은 위의 규정에 의하여 증여세 과세대상이 되는 것이고" -/
  f2 : w.cause = .gift
  /-- [s17] 원문: "비상장주식의 시가에 관한 법리오해의 위법은 없다" -/
  f3 : w.asset = .unlistedShare

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "위 주식매매계약에서 정한 가격을 가지고 그로부터 2년 이상 경과하였을 뿐만 아니라 당해 법인의 수입금액 등 그 영업실적이 크게 달라진 후에 있어서의 주식의 시가와 동일하다고 평가할 수는 없고" -/
  a1 : ∀ e, e ∈ w.evidence → e.kind = .sale → e.date = some 19910201 → ¬ w.stable e

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ e, e ∈ w.evidence → e.kind = .sale → e.date = some 19910201 → ¬ MarketValue w e := by
  intro e he hk hd
  refine not_market_old_of_unstable (by simp [OldLaw, hf.f1]) ?_
  intro h
  cases h with
  | inl h => rw [hk] at h; exact absurd h.1 (by decide)
  | inr h => exact ha.a1 e he hk hd h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift
    asset := .unlistedShare }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨?_⟩⟩
  intro e _ _ _ h
  exact h

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 99두2505-3 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s21] 원문: "삼보산업의 순손익액을 산정함에 있어서 고려할 사정이 아니라고 본 원심의 판단은 위의 시행령 규정에 따른 것으로 정당하고, 거기에는 비상장주식의 평가에 관한 법리오해나 심리미진의 위법이 없다"

**미증명** (no_facts): Lawful w에는 과세관청이 보충적 평가방법으로 평가했다는 사실(w.method = .supplementary)과 시가를 산정하기 어려운 경우(HardToAssess w)가 필요하다. 과세관청의 평가방법을 말하는 사실 문장이 없고(s20은 법령, s21은 원심 판단의 당부), 쟁점 2와 같이 '달리 시가로 볼 자료가 없다'는 구절이 없어 HardToAssess w를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1993. 12. 31. 법률 제4662호로 개정되기 전의 것) 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s10] 원문: "그로 인하여 얻은 이익은 위의 규정에 의하여 증여세 과세대상이 되는 것이고" -/
  f2 : w.cause = .gift
  /-- [s17] 원문: "비상장주식의 시가에 관한 법리오해의 위법은 없다" -/
  f3 : w.asset = .unlistedShare

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "삼보산업의 순손익액을 산정함에 있어서 고려할 사정이 아니라고 본 원심의 판단은 위의 시행령 규정에 따른 것으로 정당하고" -/
  a1 : w.suppApplied

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift
    asset := .unlistedShare
    suppApplied := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl⟩, ⟨True.intro⟩⟩

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.Valuation.Cases.C99Du2505

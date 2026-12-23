import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2013-12-12 선고 2013두13723 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-12-12_2013두13723.md` (sha256 `e9eb061316a05149…`).
문장 대장: `docs/inh60/ledger/2013두13723.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2013Du13723

namespace I1

/-!
## 쟁점 2013두13723-1 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s16] 원문: "원심의 이러한 사실인정 및 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: illustrative
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제13조 제1항 제2호, 제35조 제1항 제1호, 제60조 제1항, 제2항" -/
  f1 : w.act = some .ietga
  /-- [s13] 원문: "망 소외 1이 2009. 5. 19. 그와 특수관계에 있는 소외 2 회사에 비상장법인인 소외 3 회사 주식 18,000주 및 소외 4 회사 주식 3,630주 합계 21,630주(이하 ‘이 사건 비상장주식’이라 한다)를 주당 7,500원에 양도하고" -/
  f2 : w.baseDate = 20090519
  /-- [s13] 원문: "비상장법인인 소외 3 회사 주식" -/
  f3 : w.asset = .unlistedShare
  /-- [s13] 원문: "피고는 상증세법의 보충적 평가방법에 따라 소외 3 회사 주식의 시가를 주당 186,244원, 소외 4 회사 주식의 시가를 주당 384,846원으로 산정한 후" -/
  f4 : w.method = .supplementary
  /-- [s14] 원문: "이 사건 비상장주식의 양도 직전 매매사례가액(소외 3 회사 주식 20,000원, 소외 4 회사 주식 15,000원)" -/
  f5 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.own = true ∧ e.amount = 20000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "이 사건 비상장주식의 양도 직전 매매사례가액(소외 3 회사 주식 20,000원, 소외 4 회사 주식 15,000원)이 이 사건 비상장주식의 객관적인 교환가치를 적정하게 반영한" -/
  a1 : ∀ e, e ∈ w.evidence → e.kind = .sale → e.amount = 20000 → w.sound e
  /-- [s14] 원문: "2005년 이후 여러 차례 거래된 소외 3 회사 주식의 주당 거래가액은 15,625원 내지 20,000원으로 큰 변동이 없었을 뿐만 아니라 2007. 5. 10. 이후에는 20,000원으로 일정하였고, 2005년 이후 여러 차례 거래된 소외 4 회사 주식의 주당 거래가액도 1회를 제외하고는 15,000원으로 일정하였던 점, ② 소외 3 회사와 소외 4 회사는 2006년 이후 성장성과 수익성 지표인 매출액이나 영업이익에 큰 변동이 없었으며 향후 주가 상승에 영향을 미칠 만한 특별한 요인도 찾아볼 수 없는 점" -/
  a2 : ∀ e, e ∈ w.evidence → e.kind = .sale → e.amount = 20000 → w.stable e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  obtain ⟨e, he, hk, ho, hamt⟩ := hf.f5
  refine not_lawful_supp_of_market hf.f4 (not_hard_of_market he (.general e ho (ha.a1 e he hk hamt) (Or.inr (ha.a2 e he hk hamt)))) ?_
  intro hd
  have h := hd.2
  rw [hf.f3] at h
  cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    baseDate := 20090519
    asset := .unlistedShare
    method := .supplementary
    evidence := [{ kind := .sale, amount := 20000, date := none, own := true }]
    sound := fun _ => True
    stable := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩⟩, ⟨?_, ?_⟩⟩
  · intro e _ _ _
    trivial
  · intro e _ _ _
    trivial

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013두13723-2 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s22] 원문: "이 사건 처분 중 그에 관한 부분이 적법하다고 판단한 것은 정당하다"

**미증명** (no_facts): 과세관청이 이 사건 상장주식을 어떤 방법으로 평가해 처분했는지(w.method)를 말하는 구절이 없다. s22는 시가가 법 제63조 제1항 제1호 (가)목에 따라 산정된 340,150,000원이어야 한다는 것과 처분이 적법하다는 결론만 말한다. 원고들이 내세운 양도가액이 객관적 교환가치를 반영하지 않는다는 판단도 없어(법 제60조 제1항 후문으로 배척) HardToAssess w도 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제13조 제1항 제2호, 제35조 제1항 제1호, 제60조 제1항, 제2항" -/
  f1 : w.act = some .ietga
  /-- [s22] 원문: "원고들이 망 소외 1로부터 상속한 소외 5 회사의 주식 5,000주" -/
  f2 : w.cause = .inheritance
  /-- [s13] 원문: "원고들은 2009. 6. 21. 사망한 소외 1의 상속인들인 사실" -/
  f3 : w.baseDate = 20090621
  /-- [s22] 원문: "소외 5 회사는 그 주식이 유가증권시장에서 거래되고 있으므로" -/
  f4 : w.asset = .listedShare
  /-- [s22] 원문: "원고들이 2009. 11. 11. 및 같은 달 12.에 걸쳐 양도한 이 사건 상장주식의 양도가액 229,380,034원" -/
  f5 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.own = true ∧ e.amount = 229380034

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "상증세법 제60조 제1항 후문, 제63조 제1항 제1호 (가)목에 따라 산정된 340,150,000원" -/
  a1 : w.suppApplied

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : DeemedMarket w ∧ w.suppApplied := by
  exact ⟨⟨by simp [NewLaw, hf.f1], hf.f4⟩, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    baseDate := 20090621
    asset := .listedShare
    evidence := [{ kind := .sale, amount := 229380034, date := none, own := true }]
    suppApplied := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2013Du13723

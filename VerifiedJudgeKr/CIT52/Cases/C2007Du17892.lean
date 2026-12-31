import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2010-02-11 선고 2007두17892 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-02-11_2007두17892.md` (sha256 `d245ad6bbf212bb3…`).
문장 대장: `docs/cit52/ledger/2007두17892.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2007Du17892

namespace I1

/-!
## 쟁점 2007두17892-1 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s43] 원문: "이 사건 처분은 위법하다고 할 것이다"

**미증명** (no_facts): ¬ Denied w를 보이려면 어떤 방법으로도 거래가액보다 높은 시가가 정해지지 않아야 한다. 판결문에는 (1) 비교할 매매사례가액이 없다는 구절(comparables = [])이 없고, (2) 이 사건 주식이 비상장주식이라고 사실로 말한 구절도 없다(비상장주식 언급은 법령 문장 s13·s17뿐이고, '100% 출자 자회사'에서 미루어 짐작하지 않았다). 법원의 이유는 과세관청이 보충적 평가방법으로 산정한 시가가 위법하여 시가 증명이 없다는 것(증명책임)인데, 규칙의 ¬ Denied w는 시가가 실제로 없음을 요구한다. 보충적 평가가 위법하다는 판단(a2)에서 '시가가 보충적 평가액으로는 정해지지 않는다'는 부분만 증명했다. 피고가 산정한 1주당 243원은 과세관청의 평가라 전제로 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m5] 원문: "구 법인세법 시행령(2002. 12. 30. 대통령령 제17826호로 개정되기 전의 것) 제88조 제1항 제3호" -/
  f2 : w.decreeBefore = some 17826
  /-- [s25] 원문: "7,750,000주를 1주당 1 홍콩달러(원화로 환산하면 146.36원)에 양도하였는데" -/
  f3 : w.form = .transfer
  /-- [s25] 원문: "1주당 1 홍콩달러" -/
  f4 : w.price = 1
  /-- [s25] 원문: "7,750,000주를" -/
  f5 : w.qty = 7750000
  /-- [s39] 원문: "소외 1 등에게 양도한 2000. 2. 25. 당시" -/
  f6 : w.actDate = 20000225

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "원고는 2000. 2. 25. 특수관계자인" -/
  a1 : Related w
  /-- [s39] 원문: "보충적 평가방법은 이를 처분할 때에 취득할 수 있다고 예상되는 가액에 의하여 평가하는 것이 원칙임에도 피고는 막연히 그 장부가액에 의하여 이 사건 기계장비의 가액을 산정한 점" -/
  a2 : ¬ w.supplementaryLawful

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ m, Market w m → (∃ c, ComparableOk w c) ∨ w.asset = .listedShare ∨ AppraisalAllowed w := by
  intro m hm
  cases hm with
  | comparable c hc => exact Or.inl ⟨c, hc⟩
  | listedClose v h1 _ _ => exact Or.inr (Or.inl h1)
  | listedCloseControl v h1 _ _ _ _ _ => exact Or.inr (Or.inl h1)
  | appraisal v _ h _ => exact Or.inr (Or.inr h)
  | appraisalAvg v1 v2 _ h _ _ _ _ => exact Or.inr (Or.inr h)
  | supplementary v _ _ _ h => exact absurd h ha.a2
  | rate r h _ => simp [hf.f3] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 17826
    form := .transfer
    price := 1
    qty := 7750000
    actDate := 20000225
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩, ?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2007Du17892

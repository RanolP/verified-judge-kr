import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2007-05-31 선고 2005두2841 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-05-31_2005두2841.md` (sha256 `1317e2db0fc76965…`).
문장 대장: `docs/inh60/ledger/2005두2841.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2005Du2841

namespace I1

/-!
## 쟁점 2005두2841-1 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s14] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 판결문은 공모희망가액·공모가액을 '피고가 시가에 해당한다고 주장하는' 가액으로만 적는다(s13). 과세관청이 처분에서 그 가액을 시가로 보아 평가했다는 사실(w.method = .market, e ∈ w.used)을 말하는 구절이 없어 ¬ Lawful w를 끌어낼 수 없다. 증여일(양도일), 재산의 종류를 적은 구절도 없다. 공모가액이라는 가액 자료의 종류도 Kind에 없다. 두 가액이 시가가 아니라는 부분만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 상속세 및 증여세법(1999. 12. 28. 법률 제6048호로 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s13] 원문: "피고가 이 사건 양도주식의 시가에 해당한다고 주장하는 삼지전자 주식회사(이하 ‘삼지전자’라 한다)의 공모희망가액 주당 11,000원" -/
  f2 : ∃ e, e ∈ w.evidence ∧ e.amount = 11000
  /-- [s13] 원문: "신주공모가액 주당 17,000원 또한 주식공모시점에서의 위와 같은 삼지전자의 본질가치 및 수요예측조사결과 등이 고려되어 등록주간사와 삼지전자와의 협의에 의하여 결정된 가액" -/
  f3 : ∃ e, e ∈ w.evidence ∧ e.amount = 17000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "위 공모주식 가액 및 공모주식 희망가액을 이 사건 주식의 양도 당시의 시가로 볼 수는 없다" -/
  a1 : ∀ e, e ∈ w.evidence → (e.amount = 11000 ∨ e.amount = 17000) → ¬ MarketValue w e

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : (∃ e, e ∈ w.evidence ∧ e.amount = 11000 ∧ ¬ MarketValue w e) ∧ (∃ e, e ∈ w.evidence ∧ e.amount = 17000 ∧ ¬ MarketValue w e) := by
  obtain ⟨e1, h1, m1⟩ := hf.f2
  obtain ⟨e2, h2, m2⟩ := hf.f3
  exact ⟨⟨e1, h1, m1, ha.a1 e1 h1 (Or.inl m1)⟩, ⟨e2, h2, m2, ha.a1 e2 h2 (Or.inr m2)⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    evidence := [{ kind := .sale, amount := 11000, date := none, own := true }, { kind := .sale, amount := 17000, date := none, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, ⟨_, List.mem_cons_self _ _, rfl⟩, ⟨_, List.mem_cons_of_mem _ (List.mem_singleton.mpr rfl), rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ hm
  exact not_market_of_not_sound (fun h => h) hm

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2005Du2841

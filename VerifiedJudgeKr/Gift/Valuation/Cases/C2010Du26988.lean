import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2012-04-26 선고 2010두26988 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-04-26_2010두26988.md` (sha256 `72d1befcc5c3b404…`).
문장 대장: `docs/inh60/ledger/2010두26988.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2010Du26988

namespace I1

/-!
## 쟁점 2010두26988-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s13] 원문: "이러한 원심의 판단은 정당하고, 거기에 상고이유에서 주장하는 바와 같은 상증세법 시행령 제49조 제1항 제1호에 관한 법리오해 등의 위법이 없다"

**미증명** (no_facts): 법원은 주당 50,000원(주식 매수·실권주 취득 가격)과 주당 10,000원(소외 3·소외 4 사이 거래) 두 가액이 객관적 교환가치를 반영하지 않는다고 판단했으나, 그 밖에 시가로 볼 자료가 없다는 판단 구절이 없다. '시가를 산정하기 어려운 경우에 해당하여'(s12)는 결론 자체여서 전제로 받을 수 없다. 그래서 HardToAssess w(모든 시가 후보가 시가가 아님)는 증명하지 못하고 두 가액이 시가가 아니라는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s11] 원문: "증여세 147,596,410원, 2008. 10. 1. 원고 1에게 증여세 104,480,590원의 각 부과처분을 한 사실" -/
  f2 : w.cause = .gift
  /-- [s20] 원문: "평가기준일인 2004. 3. 9. 및 2004. 4. 7." -/
  f3 : w.baseDate = 20040309
  /-- [s11] 원문: "비상장법인인 주식회사 쎈스테크(이하 ‘소외 회사’라 한다)의 총 주식 10,000주 중 합계 4,600주" -/
  f4 : w.asset = .unlistedShare
  /-- [s11] 원문: "상증세법 제60조, 제63조 등에 따라 1주당 순손익가치와 순자산가치의 가중평균액을 기초로 산정한 1주당 가액 376,646원(제1심판결 3면 3행의 ‘376,464원’은 ‘376,646원’의 오기로 보인다)을 바탕으로 증여재산가액을 계산하여" -/
  f5 : w.method = .supplementary
  /-- [s11] 원문: "원고 1, 원고 2가 2004. 3. 9. 최대주주인 소외 1로부터 비상장법인인 주식회사 쎈스테크(이하 ‘소외 회사’라 한다)의 총 주식 10,000주 중 합계 4,600주(원고 1 2,100주, 원고 2 2,500주)를 1주당 50,000원에 매수하자" -/
  f6 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.own = true ∧ e.date = some 20040309 ∧ e.amount = 50000
  /-- [s11] 원문: "소외 3은 2004. 4. 30. 소외 회사의 미등기이사 소외 4에게 4,386주를 1주당 10,000원에 매도한 사실" -/
  f7 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.date = some 20040430 ∧ e.amount = 10000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "원고들의 이 사건 주식 및 실권주 취득 가격인 1주당 50,000원은 불특정 다수인 사이에 일반적이고 정상적인 거래에 의하여 형성된 객관적 교환가치가 반영된 것으로 볼 수 없으며" -/
  a1 : ∀ e, e ∈ w.evidence → e.amount = 50000 → ¬ w.sound e
  /-- [s12] 원문: "소외 3과 소외 4 간의 거래가격인 1주당 10,000원도 객관적 교환가치를 적정하게 반영하는 매매사례가액으로 보기 어려우므로" -/
  a2 : ∀ e, e ∈ w.evidence → e.amount = 10000 → ¬ w.sound e

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ e, e ∈ w.evidence → (e.amount = 50000 ∨ e.amount = 10000) → ¬ MarketValue w e := by
  intro e he h
  cases h with
  | inl h => exact not_market_of_not_sound (ha.a1 e he h)
  | inr h => exact not_market_of_not_sound (ha.a2 e he h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    baseDate := 20040309
    asset := .unlistedShare
    method := .supplementary
    evidence := [{ kind := .sale, amount := 50000, date := some 20040309, own := true }, { kind := .sale, amount := 10000, date := some 20040430, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, ⟨_, List.mem_cons_self _ _, rfl, rfl, rfl, rfl⟩, ⟨_, List.mem_cons_of_mem _ (List.mem_singleton.mpr rfl), rfl, rfl, rfl⟩⟩, ⟨?_, ?_⟩⟩
  · intro e _ _ h
    exact h
  · intro e _ _ h
    exact h

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010두26988-2 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s22] 원문: "이러한 원심의 판단에는 비상장주식의 보충적 평가방법에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: atypical_profit_barred, short_period_profit_barred
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s11] 원문: "증여세 147,596,410원, 2008. 10. 1. 원고 1에게 증여세 104,480,590원의 각 부과처분을 한 사실" -/
  f2 : w.cause = .gift
  /-- [s20] 원문: "평가기준일인 2004. 3. 9. 및 2004. 4. 7." -/
  f3 : w.baseDate = 20040309
  /-- [s11] 원문: "비상장법인인 주식회사 쎈스테크(이하 ‘소외 회사’라 한다)의 총 주식 10,000주 중 합계 4,600주" -/
  f4 : w.asset = .unlistedShare
  /-- [s11] 원문: "상증세법 제60조, 제63조 등에 따라 1주당 순손익가치와 순자산가치의 가중평균액을 기초로 산정한 1주당 가액 376,646원(제1심판결 3면 3행의 ‘376,464원’은 ‘376,646원’의 오기로 보인다)을 바탕으로 증여재산가액을 계산하여" -/
  f5 : w.method = .supplementary
  /-- [s20] 원문: "소외 회사는 2002. 4. 29. 사업을 개시한 법인으로서" -/
  f6 : w.businessStart = some 20020429
  /-- [s20] 원문: "피고들이 이 사건 각 증여세 부과처분에 관한 증여재산가액을 계산하는 데에 기초로 사용한 1주당 가액 376,646원 및 177,133원은 모두 1주당 최근 2년간의 순손익액의 가중평균액을 토대로 산정된 사실" -/
  f7 : w.profitBasis = some .underThreeYears

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "‘1주당 최근 2년간의 순손익액의 가중평균액’을 기초로 1주당 순손익가치를 산정하는 것이 객관적이고 합리적이라고 볼 특별한 사정이 있다고 볼 수도 없으므로" -/
  a1 : w.special ≠ some true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ProfitBasisMisused w := by
  have hb := hf.f3
  refine ⟨by simp [NewLaw, hf.f1], by rw [hb]; decide, by rw [hb]; decide, hf.f4, Or.inl ⟨by rw [hb]; decide, _, hf.f6, by rw [hb]; decide⟩, Or.inr hf.f7, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    baseDate := 20040309
    asset := .unlistedShare
    method := .supplementary
    businessStart := some 20020429
    profitBasis := some .underThreeYears }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2010Du26988

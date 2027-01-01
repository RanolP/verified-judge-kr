import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2015-02-12 선고 2012두7905 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-02-12_2012두7905.md` (sha256 `8e3de210a0797434…`).
문장 대장: `docs/inh60/ledger/2012두7905.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2012Du7905

namespace I2

/-!
## 쟁점 2012두7905-2 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s15] 원문: "원심의 이러한 판단은 정당하고, 거기에 상고이유로 주장하는 바와 같이 구 상증세법상 시가의 의미와 보충적 평가방법 적용요건의 증명책임에 관한 법리를 오해하는 등의 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: objective_value
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2005. 7. 13. 법률 제7580호로 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s8] 원문: "상속개시일인 2005. 5. 20." -/
  f2 : w.cause = .inheritance
  /-- [s8] 원문: "상속개시일인 2005. 5. 20." -/
  f3 : w.baseDate = 20050520
  /-- [s13] 원문: "이 사건 토지의 개별공시지가" -/
  f4 : w.asset = .land
  /-- [s13] 원문: "피고가 구 상증세법 제60조 제3항, 제61조 제1항 제1호가 정한 보충적 평가방법에 따라 개별공시지가로 산정한" -/
  f5 : w.method = .supplementary
  /-- [s13] 원문: "이 사건 매매계약에 따른 매매대금 30억 원" -/
  f6 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.own = true ∧ e.amount = 3000000000
  /-- [s13] 원문: "보충적 평가방법에 따라 개별공시지가로 산정한 10,303,349,998원" -/
  f7 : w.publicPriceUsed = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "이 사건 매매계약에 따른 매매대금 30억 원은 불특정 다수인 사이에 자유로이 거래가 이루어지는 경우에 통상 성립된다고 인정되는 가액으로 볼 수 없고" -/
  a1 : ∀ e, e ∈ w.evidence → e.kind = .sale → e.amount = 3000000000 → ¬ w.sound e
  /-- [s13] 원문: "달리 이 사건 토지의 시가를 산정하기 어려워서" -/
  a2 : ∀ e, e ∈ w.evidence → ¬ (e.kind = .sale ∧ e.amount = 3000000000) → ¬ MarketValue w e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : LandPriceRight w := by
  refine ⟨by simp [NewLaw, hf.f1], hf.f4, hf.f5, hf.f7, ?_⟩
  intro e he
  cases Classical.em (e.kind = .sale ∧ e.amount = 3000000000) with
  | inl h => exact not_market_of_not_sound (ha.a1 e he h.1 h.2)
  | inr h => exact ha.a2 e he h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    baseDate := 20050520
    asset := .land
    method := .supplementary
    evidence := [{ kind := .sale, amount := 3000000000, date := none, own := true }]
    publicPriceUsed := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩, rfl⟩, ⟨?_, ?_⟩⟩
  · intro e _ _ _ h
    exact h
  · intro e _ _ hm
    exact not_market_of_not_sound (fun h => h) hm

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2012Du7905

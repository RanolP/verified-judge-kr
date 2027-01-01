import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2017-07-18 선고 2014두7565 (상속세부과처분취소(상속재산의 가액산정에 관한 구 상속세 및 증여세법 제60조 제1, 3항의 위헌 여부가 문제된 사건))

원문: precedent-kr `세무/대법원/대법원_2017-07-18_2014두7565.md` (sha256 `6bfb323e3f43d15a…`).
문장 대장: `docs/inh60/ledger/2014두7565.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2014Du7565

namespace I1

/-!
## 쟁점 2014두7565-1 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s15] 원문: "원심의 이러한 판단에 상고이유 주장과 같이 필요한 심리를 다하지 아니한 채 논리와 경험의 법칙을 위반하여 사실을 오인하거나, 헌법상 재산권보장 원칙과 사유재산제도, 시가에 포함되는 매매사례가액에 관한 법리 등을 오해한 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제60조 제1항, 제2항, 제3항" -/
  f1 : w.act = some .ietga
  /-- [s13] 원문: "망인의 사망에 따른 상속개시 당시" -/
  f2 : w.cause = .inheritance
  /-- [s13] 원문: "이 사건 각 토지의 소유자였던 망 소외 1" -/
  f3 : w.asset = .land
  /-- [s13] 원문: "피고가 이 사건 각 토지의 가액을 상증세법 제61조 제1항 제1호 본문에 따라 개별공시지가로 평가하여 원고들에게 상속세를 부과한 이 사건 처분" -/
  f4 : w.method = .supplementary
  /-- [s13] 원문: "매매가액을 2005. 8. 9. 소외 2와 47억 원으로, 2008. 4. 26. 소외 3 등과 32억 원으로 각 약정한 적은 있으나" -/
  f5 : (∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.date = some 20050809 ∧ e.amount = 4700000000) ∧ (∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.date = some 20080426 ∧ e.amount = 3200000000)
  /-- [s13] 원문: "피고가 이 사건 각 토지의 가액을 상증세법 제61조 제1항 제1호 본문에 따라 개별공시지가로 평가하여" -/
  f6 : w.publicPriceUsed = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고들이 주장하는 매매가액은 이 사건 각 토지의 객관적 가치를 적정하게 반영한 것으로 볼 수 없고" -/
  a1 : ∀ e, e ∈ w.evidence → (e.date = some 20050809 ∨ e.date = some 20080426) → ¬ w.sound e
  /-- [s13] 원문: "달리 이 사건 각 토지의 시가를 인정할 자료도 없으므로" -/
  a2 : ∀ e, e ∈ w.evidence → ¬ (e.date = some 20050809 ∨ e.date = some 20080426) → ¬ MarketValue w e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : LandPriceRight w := by
  refine ⟨by simp [NewLaw, hf.f1], hf.f3, hf.f4, hf.f6, ?_⟩
  intro e he
  cases Classical.em (e.date = some 20050809 ∨ e.date = some 20080426) with
  | inl h => exact not_market_of_not_sound (ha.a1 e he h)
  | inr h => exact ha.a2 e he h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    asset := .land
    method := .supplementary
    evidence := [{ kind := .sale, amount := 4700000000, date := some 20050809, own := true }, { kind := .sale, amount := 3200000000, date := some 20080426, own := true }]
    publicPriceUsed := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨⟨_, List.mem_cons_self _ _, rfl, rfl, rfl⟩, ⟨_, List.mem_cons_of_mem _ (List.mem_singleton.mpr rfl), rfl, rfl, rfl⟩⟩, rfl⟩, ⟨?_, ?_⟩⟩
  · intro e _ _ h
    exact h
  · intro e he hn hm
    exact not_market_of_not_sound (fun h => h) hm

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2014Du7565

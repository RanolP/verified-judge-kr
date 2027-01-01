import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2000-03-24 선고 98두13942 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-03-24_98두13942.md` (sha256 `d8181d99a28eb75c…`).
문장 대장: `docs/inh60/ledger/98두13942.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C98Du13942

namespace I1

/-!
## 쟁점 98두13942-1 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s10] 원문: "이 사건 제1토지에 근저당권을 설정할 당시에 평가한 태평양 감정평가법인의 감정가액을 기초로 위 토지의 가액을 산정하고 이에 터잡아 이 사건 주식의 1주당 가액을 평가한 것은 위법하다고 판단하면서"

이 판결이 스스로 세운 법리로 증명함: net_asset_market_appraisal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1993. 12. 31. 법률 제4662호로 개정되기 전의 것) 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s9] 원문: "이 사건 비상장주식의 인수로 인한 이익의 증여의제" -/
  f2 : w.cause = .gift
  /-- [s9] 원문: "이 사건 비상장주식의 인수" -/
  f3 : w.asset = .unlistedShare
  /-- [s10] 원문: "위 토지의 가액을 산정하고 이에 터잡아 이 사건 주식의 1주당 가액을 평가한 것" -/
  f4 : w.method = .supplementary
  /-- [s10] 원문: "이 사건 주식 자체에 저당권 또는 질권이 설정된 바 없음이 들어 구 상속세법(1993. 12. 31. 법률 제4662호로 개정되기 전의 것) 제9조 제4항에 의하여 소외 대일산업 주식회사의 이 사건 제1토지에 근저당권을 설정할 당시에 평가한 태평양 감정평가법인의 감정가액을 기초로 위 토지의 가액을 산정하고" -/
  f5 : w.netAssetPledgeRule = true
  /-- [s9] 원문: "피고가 이 사건 과세처분의 기초로 삼은 태평양 감정평가법인의 감정평가서" -/
  f6 : ∃ e, e ∈ w.netAssetUsed ∧ e.kind = .appraisal

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "관련 법령이 정한 감정평가의 기준에 따르지 아니한 것으로서 합리성과 적성성을 갖추었다고 보기 어려운" -/
  a1 : ∀ e, e ∈ w.netAssetUsed → e.kind = .appraisal → ¬ w.sound e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Misapplied w := by
  obtain ⟨e, he, hk⟩ := hf.f6
  exact ⟨hf.f4, Or.inr ⟨by simp [OldLaw, hf.f1], hf.f5, e, he, not_market_of_not_sound (ha.a1 e he hk)⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift
    asset := .unlistedShare
    method := .supplementary
    netAssetPledgeRule := true
    netAssetUsed := [{ kind := .appraisal, amount := 0, date := none, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ h
  exact h

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C98Du13942

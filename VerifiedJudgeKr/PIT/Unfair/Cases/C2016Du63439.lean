import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2021-05-07 선고 2016두63439 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2021-05-07_2016두63439.md` (sha256 `39f9a4792d0aa5f0…`).
문장 대장: `docs/pit101/ledger/2016두63439.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C2016Du63439

namespace I1

/-!
## 쟁점 2016두63439-1 — 검증용(사후 검증)

법원의 결론: 부당행위계산 부인 처분이 적법하다
[s28] 원문: "이 사건 처분이 적법하다고 판단한 것은 앞서 본 규정과 법리에 따른 것으로 정당"

이 판결이 스스로 세운 법리로 증명함: listed_market
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "소득세법 제101조 제1항" -/
  f1 : w.basis = .art101
  /-- [s9] 원문: "2012. 5. 24." -/
  f2 : w.actDate = some 20120524
  /-- [s9] 원문: "시간외대량매매 방식으로 양도하였는데" -/
  f3 : w.deal = .sale
  /-- [s9] 원문: "1주당 8,800원" -/
  f4 : w.price = 8800
  /-- [s9] 원문: "코스닥시장상장법인" -/
  f5 : w.asset = .listedShare
  /-- [s10] 원문: "양도소득세" -/
  f6 : w.income = .transfer
  /-- [s26] 원문: "‘양도일 이전ㆍ이후 각 2개월 동안 공표된 매일의 종가 평균액 9,565원에 최대주주 등 할증률 20%를 가산한 금액’인 1주당 11,478원" -/
  f7 : w.listedValuation = some 11478
  /-- [s9] 원문: "종가’라 한다)은 1주당 9,200원" -/
  f8 : w.corpMarketPrice = some 9200

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "특수관계에 있는 에스디와이 주식회사" -/
  a1 : w.relatedFound

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DeniedType w ∧ ¬ CorpPriceExempt w := by
  refine ⟨⟨by simp [IncomeCovered, hf.f1, hf.f6], Or.inr (Or.inr (Or.inr ha.a1)), ?_⟩, ?_⟩
  · simp only [TypeMet, hf.f1, hf.f3]
    exact ⟨11478, .listed 11478 hf.f5 hf.f7, by rw [hf.f4]; decide, Or.inr (Or.inr (by rw [hf.f4]; decide))⟩
  · intro ⟨c, hc, hp⟩
    rw [hf.f8] at hc
    rw [hf.f4, ← Option.some.inj hc] at hp
    exact absurd hp (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art101
    actDate := some 20120524
    deal := .sale
    price := 8800
    asset := .listedShare
    income := .transfer
    listedValuation := some 11478
    corpMarketPrice := some 9200
    relatedFound := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C2016Du63439

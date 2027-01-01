import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2021-05-07 선고 2016두63439 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2021-05-07_2016두63439.md` (sha256 `39f9a4792d0aa5f0…`).
문장 대장: `docs/inh60/ledger/2016두63439.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2016Du63439

namespace I1

/-!
## 쟁점 2016두63439-1 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s28] 원문: "원심이, 이 사건 주식의 시가를 1주당 11,478원으로 보고 이 사건 처분이 적법하다고 판단한 것은 앞서 본 규정과 법리에 따른 것으로 정당하고"

이 판결이 스스로 세운 법리로 증명함: corp_price_only, listed_deemed_market
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2013. 5. 28. 법률 제11845호로 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s9] 원문: "코스닥시장상장법인으로서 원고가 최대주주인 동양이엔피 주식회사의 발행주식 680,000주" -/
  f2 : w.asset = .listedShare
  /-- [s12] 원문: "제63조 제1항 제1호 (가)목, (나)목 및 제3항에 따라 이 사건 주식의 시가를 평가기준일인 2012. 5. 24. 이전ㆍ이후 각 2개월 동안 공표된 매일의 종가 평균액 9,565원에 최대주주 등 할증률 20%를 가산한 1주당 11,478원(= 9,565원 × 120/100)으로 산정한 다음" -/
  f3 : w.method = .supplementary
  /-- [s9] 원문: "원고는 2012. 5. 24. 특수관계에 있는 에스디와이 주식회사에" -/
  f4 : w.baseDate = 20120524
  /-- [s9] 원문: "2012. 5. 24. 특수관계에 있는 에스디와이 주식회사에 코스닥시장상장법인으로서 원고가 최대주주인 동양이엔피 주식회사의 발행주식 680,000주(이하 ‘이 사건 주식’이라 한다)를 1주당 8,800원 합계 5,984,000,000원에 시간외대량매매 방식으로 양도하였는데" -/
  f5 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.own = true ∧ e.date = some 20120524 ∧ e.amount = 5984000000
  /-- [s9] 원문: "원고는 2012. 5. 24. 특수관계에 있는 에스디와이 주식회사에" -/
  f6 : w.toCorporation = true
  /-- [s9] 원문: "1주당 8,800원" -/
  f7 : w.unitPrice = some 8800
  /-- [s9] 원문: "당일 이 사건 주식의 한국거래소 최종 시세가액(이하 ‘종가’라 한다)은 1주당 9,200원이었다" -/
  f8 : w.closingPrice = some 9200

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "‘양도일 이전ㆍ이후 각 2개월 동안 공표된 매일의 종가 평균액 9,565원에 최대주주 등 할증률 20%를 가산한 금액’인 1주당 11,478원을 이 사건 주식의 시가로 보아" -/
  a1 : w.suppApplied

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lawful w ∧ ¬ CorpPriceExempt w := by
  refine ⟨?_, ?_⟩
  · simp only [Lawful, hf.f3]
    refine ⟨Or.inr ⟨?_, hf.f2⟩, ha.a1⟩
    simp [NewLaw, hf.f1]
  · simp [CorpPriceExempt, hf.f6, hf.f7, hf.f8]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    asset := .listedShare
    method := .supplementary
    baseDate := 20120524
    evidence := [{ kind := .sale, amount := 5984000000, date := some 20120524, own := true }]
    suppApplied := True
    toCorporation := true
    unitPrice := some 8800
    closingPrice := some 9200 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl, rfl⟩, rfl, rfl, rfl⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2016Du63439

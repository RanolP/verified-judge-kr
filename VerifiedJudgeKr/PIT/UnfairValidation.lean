import VerifiedJudgeKr.PIT.Unfair

/-!
# 소득세법 부당행위계산 부인 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/pit101/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.Unfair.Validation

open Verdict

/-- 2016두50686-1 (선고 20170125). 원심은 분양대행계약이 조세부담을 면하거나 낮추려는 수단이고 양도차익의 94.8%를 수수료로 지급하여 양도소득세를 부당하게 감소시켰다고 보아 처분이 적법하다고 하였다. 대법원은 회사가 자금 융통을 위해 매입가격에 양도하면서 분양대행을 조건으로 한 경위, 수수료가 회사의 노력으로 생긴 차익을 반영한 점, 조세경감 효과가 없는 점 등을 들어 경제적 합리성이 없는 -/
def «2016두50686-1» : Facts := { date := 20111111, income := some .transfer, deal := some .other, relation := some .other, relatedFound := some true, listed := some false, rational := some true, price := some 66000000 }

/-- 2014두44847-1 (선고 20171222). 대법원은 양자의 경우 생가 기준으로도 특수관계를 판단하므로 양수인들이 특수관계 있는 자라는 원심 결론, 양도가액이 시가라거나 경제적 합리성이 있다는 원고들 주장을 배척한 원심 판단을 모두 정당하다고 하였다(부인 요건은 충족). 주식 평가에서는 순손익액 대상 사업연도·신계약비 손금 안분·휴면보험금에 관한 원고들 주장을 배척한 원심을 지지하는 한편, 순자산가액 -/
def «2014두44847-1» : Facts := { date := 20050331, lawBefore := some 20091231, income := some .transfer, deal := some .lowTransfer, relation := some .relative, market := some .proven, relatedFound := some true, unfavorable := some true, listed := some false, assessedExceeds := some true, rational := some false, price := some 10, assessedValue := some 2898, unitOnly := true }

/-- 2016두43411-2 (선고 20200618). 원심은 지배권과 결부된 상장주식을 시가평가액 1주당 83,396원보다 현저히 낮은 1주당 65,500원에 양도한 것은 경제적 합리성을 무시한 비정상적 거래라고 보아 경정청구 거부처분이 적법하다고 하였고, 대법원은 이를 정당하다고 하였다. 원고가 수정신고에서 적용한 1주당 83,396원이 타당한 시가로 인정되었다(국세청 안내 가액은 1주당 83,431원).  -/
def «2016두43411-2» : Facts := { date := 20111018, lawBefore := some 20120101, income := some .transfer, deal := some .lowTransfer, relation := some .relative, market := some .proven, relatedFound := some true, unfavorable := some true, listed := some true, assessedExceeds := some false, rational := some false, price := some 7599441000, marketValue := some 9675770712, assessedValue := some 9675770712 }

/-- 2016두63439-1 (선고 20210507). 대법원은 구 소득세법 시행령 제167조 제6항은 대가가 법인세법 시행령 제89조의 시가(거래일 종가)에 해당함을 전제로 하는 규정이므로, 종가 9,200원이 아닌 8,800원에 양도한 이 사건에는 적용될 수 없다고 하였다. 따라서 종가 평균액 9,565원에 최대주주 할증 20%를 가산한 1주당 11,478원을 시가로 보아 처분이 적법하다고 한 원심을 정당하 -/
def «2016두63439-1» : Facts := { date := 20120524, lawBefore := some 20170203, income := some .transfer, deal := some .lowTransfer, relation := some .other, market := some .proven, relatedFound := some true, unfavorable := some true, listed := some true, assessedExceeds := some false, corpCleared := some false, price := some 5984000000, marketValue := some 7805040000, assessedValue := some 7805040000 }

/-- 2017두69977-2 (선고 20210708). 원심은 임대용역의 시가를 법인이 받은 전대료 상당액으로 보아 처분이 적법하다고 하였다. 대법원은 임차 법인이 시설보수·유지, 세금·공과금, 세입자 분쟁 책임을 부담하기로 약정하였으므로 이러한 비용과 책임에 대한 고려 없이 전대료 상당액을 바로 시가라고 단정할 수 없다고 하여 임대료 시가에 관한 법리오해로 파기환송하였다. 금액은 월 임대료 단위(보증금 59억 -/
def «2017두69977-2» : Facts := { date := 20121231, income := some .rental, deal := some .lowProvision, relation := some .corpShare, market := some .remanded, ownHolds := some true, free := some false, listed := some false, price := some 50000000, assessedValue := some 77190000, unitOnly := true }

/-- 2022두63386-1 (선고 20240725). 대법원은 하나의 감정기관 감정가액으로 시가를 산정할 수 있다는 원심 판단은 정당하다고 하였다. 그러나 친족관계자가 법인 발행주식의 30% 이상을 출자하였다는 사유만으로 곧바로 본인의 특수관계인이 된다고 본 원심은 잘못이고, 본인이 직접 또는 친족관계자를 통하여 법인 경영에 지배적인 영향력을 행사한다는 점은 과세관청이 별도로 증명하여야 하며 원심이 든 사정만 -/
def «2022두63386-1» : Facts := { date := 20190329, lawBefore := some 20191231, income := some .transfer, deal := some .lowTransfer, relation := some .corpShare, market := some .proven, ownHolds := some false, relatedFound := some false, unfavorable := some true, listed := some false, assessedExceeds := some false, price := some 490000000, marketValue := some 628071250, assessedValue := some 628071250, groupShareBp := some 10000 }

theorem «2016두50686-1_ok» : calibrated «2016두50686-1» = unlawful := by decide
theorem «2014두44847-1_ok» : calibrated «2014두44847-1» = unlawful := by decide
theorem «2016두43411-2_ok» : calibrated «2016두43411-2» = lawful := by decide
theorem «2016두63439-1_ok» : calibrated «2016두63439-1» = lawful := by decide
theorem «2017두69977-2_ok» : calibrated «2017두69977-2» = undetermined := by decide
theorem «2022두63386-1_fail» : calibrated «2022두63386-1» ≠ unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2016두50686-1_literal_fails» : literal «2016두50686-1» ≠ unlawful := by decide
theorem «2014두44847-1_literal» : literal «2014두44847-1» = unlawful := by decide
theorem «2016두43411-2_literal» : literal «2016두43411-2» = lawful := by decide
theorem «2016두63439-1_literal» : literal «2016두63439-1» = lawful := by decide
theorem «2017두69977-2_literal» : literal «2017두69977-2» = undetermined := by decide
theorem «2022두63386-1_literal_fails» : literal «2022두63386-1» ≠ unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2016두50686-1", «2016두50686-1», unlawful),
  ("2014두44847-1", «2014두44847-1», unlawful),
  ("2016두43411-2", «2016두43411-2», lawful),
  ("2016두63439-1", «2016두63439-1», lawful),
  ("2017두69977-2", «2017두69977-2», undetermined),
  ("2022두63386-1", «2022두63386-1», unlawful)
]

end VJK.PIT.Unfair.Validation

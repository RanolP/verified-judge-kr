import VerifiedJudgeKr.CIT.Interest

/-!
# 지급이자 손금불산입(업무무관 자산·가지급금) 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/cit28/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.CIT.Interest.Validation

open Verdict

/-- 2016두51672-1 (선고 20170125). 원심은 시민휴식공간 조성·수목 식재만으로는 토지가 유원지시설의 일부라거나 업무에 직접 사용되었다고 볼 수 없고, 1998. 7.경 도시기본계획 일부 변경은 일반 국민에 대한 직접적 구속력이 없어 사용 금지·제한에 해당하지 않으며, 업무에 사용하지 못한 주된 이유는 사업부진으로 개발비용을 조달하지 못한 채 무리하게 사업을 추진한 데 있어 '도시계획의 변경 등 -/
def «2016두51672-1» : Facts := { date := 20101231, kind := some .realty, ground := some .unused, restriction := some .notRestricted, acquisitionValid := some true, directlyUsed := some false, restrictBlocks := some false, justified := some false }

/-- 2014두43301-2 (선고 20170829). 피고는 이 사건 부동산이 비업무용 부동산이라는 이유로 2007~2010 사업연도 감가상각비·유지관리비·재산세 등 합계 104,794,066원과 2009 사업연도 지급이자 중 7,506,157원을 손금불산입하였고 원심은 이 당초 처분사유가 적법하다고 하였다. 대법원은 주주인 임원에게 거주용 주택을 무상 또는 유상으로 사용하게 한 것은 사택 제공으로서 업무무관 -/
def «2014두43301-2» : Facts := { date := 20071231, kind := some .realty, ground := some .unused, acquisitionValid := some true }

/-- 2017두56827-2 (선고 20171228). 원심은 이 사건 부동산이 비업무용 부동산이라는 이유로 2011~2013 사업연도 감가상각비·유지관리비를 손금불산입한 피고들의 당초 처분사유가 적법하다고 하였다. 대법원은 주주인 임원에게 거주용 주택을 무상 또는 유상으로 사용하게 한 것은 사택 제공으로서 업무무관지출 규정이 적용되는 것은 별론으로 하고 비업무용 부동산에 관한 법인세법 제27조 제1호는 적용될 -/
def «2017두56827-2» : Facts := { date := 20111231, kind := some .realty, ground := some .unused, acquisitionValid := some true }

/-- 2014두44342-1 (선고 20180511). 원고는 1997년부터 2004년까지 순차 취득한 매매용 토지를 2009. 12. 30. 물적분할로 설립한 부영주택에 회사분할을 원인으로 이전하였고, 유예기간 경과 후부터 이전 전까지만 업무무관자산으로 신고하였다. 피고는 '취득 후 계속하여 업무에 사용하지 아니하고 양도'한 경우로 보아 단서를 적용해 유예기간에 대해서도 지급이자를 손금불산입하였고 원심은 이를 -/
def «2014두44342-1» : Facts := { date := 20091231, kind := some .realty, ground := some .trading, graceClass := some .trading, acquisitionValid := some true, directlyUsed := some true, mainBusiness := some true, graceMonths := some 60 }

/-- 2017두36045-1 (선고 20220127). 원심은 원고가 국가에 대하여 건설비 상당의 채권을 가지고 있으나 회수지연에 정당한 사유 내지 경제적 합리성이 결여되었다고 단정하기 어렵다는 이유로 이 부분 처분이 위법하다고 하였다. 대법원은 원고가 공항공사법 부칙 제8조 제1항 단서 후문에 따라 철도역사의 소유권을 취득하여 계속 보유하고 있고 국가와 소유권 이전 합의가 확정적으로 이루어지지도 않았으므로 국 -/
def «2017두36045-1» : Facts := { date := 20071231, kind := some .loan, transaction := some .delayedCollection, relatedParty := some true }

theorem «2016두51672-1_ok» : calibrated «2016두51672-1» = lawful := by decide
theorem «2014두43301-2_fail» : calibrated «2014두43301-2» ≠ unlawful := by decide
theorem «2017두56827-2_fail» : calibrated «2017두56827-2» ≠ unlawful := by decide
theorem «2014두44342-1_fail» : calibrated «2014두44342-1» ≠ unlawful := by decide
theorem «2017두36045-1_fail» : calibrated «2017두36045-1» ≠ unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2016두51672-1_literal» : literal «2016두51672-1» = lawful := by decide
theorem «2014두43301-2_literal_fails» : literal «2014두43301-2» ≠ unlawful := by decide
theorem «2017두56827-2_literal_fails» : literal «2017두56827-2» ≠ unlawful := by decide
theorem «2014두44342-1_literal_fails» : literal «2014두44342-1» ≠ unlawful := by decide
theorem «2017두36045-1_literal» : literal «2017두36045-1» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2016두51672-1", «2016두51672-1», lawful),
  ("2014두43301-2", «2014두43301-2», unlawful),
  ("2017두56827-2", «2017두56827-2», unlawful),
  ("2014두44342-1", «2014두44342-1», unlawful),
  ("2017두36045-1", «2017두36045-1», unlawful)
]

end VJK.CIT.Interest.Validation

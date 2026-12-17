import VerifiedJudgeKr.CIT.Deduction

/-!
# 손금 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/cit19/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.CIT.Deduction.Holdout

open Verdict

/-- 66누100-1 (선고 19661129). 법 부칙 제3항상 1962. 1. 1. 이후 종료 사업연도부터 신법이 적용되고 법 제9조 제5항은 개시일 전 2년 내 개시 사업연도의 이월결손금을 손금에 산입하도록 하므로, 이월결손금 8,755,031원을 1963 사업연도 손금에 산입해야 하며 이에 저촉되는 시행령 부칙 제6항 단서는 적용할 수 없다고 하여, 이유는 다르나 결론이 같은 원심을 유지하였다. -/
def «66누100-1» : Facts := { date := 19640930, expense := some .loss, disallowed := some false }

/-- 71누13-1 (선고 19710622). 원심은 매립하지 않으면 순자산 감소 손실이 있다는 입증이 없고, 설령 그렇더라도 매립비는 미확정금액이어서 손금 처리할 수 없다고 판단하였고, 대법원은 이를 정당하다고 보아 원고 상고를 기각하였다. -/
def «71누13-1» : Facts := { date := 19710622, expense := some .other, spent := some false }

/-- 76누114-2 (선고 19800930). 긴급명령 제25조 제7항 후단은 면책된 사채의 변제액을 손금으로 보지 않는다고 규정하므로, 원고가 이를 실질상 영업외비용으로 처리한 이상 손금을 부인하고 익금에 가산한 처분은 정당하며, 이는 이월익금이나 잉여금 처분에도 해당하지 않는다고 하여 원심을 유지하였다(사업연도 1971. 9. 1.~1972. 8. 31.). -/
def «76누114-2» : Facts := { date := 19720831, expense := some .other, spent := some true, disallowed := some true }

/-- 83누4-1 (선고 19830426). 금원은 원고 자신이 주최한 대회의 경비로 지급되고 지급사무만 교육청·학교에 위임한 것이어서 무상 증여가 아니므로 구 법인세법 제18조 제1항 제3호의 지정기부금에 해당하지 않는다는 원심을 수긍하였다(지정기부금으로서의 손금 산입 주장 배척). -/
def «83누4-1» : Facts := { date := 19830426, expense := some .donation, spent := some true }

/-- 83누4-2 (선고 19830426). 독서평가비는 고유목적사업인 대회 개최 경비로 지급된 것이어서 수익사업인 고전·양서 출판·판매를 위한 광고선전비 내지 영업비용이 아니라는 원심 판단을 정당하다고 보았다. -/
def «83누4-2» : Facts := { date := 19830426, expense := some .other, business := some false, spent := some true }

/-- 83누84-3 (선고 19840410). 할인수수료를 초과하여 비용을 지출하였다고 볼 자료가 없다고 한 원심의 사실인정을 수긍하였다(초과 비용 주장 배척). -/
def «83누84-3» : Facts := { date := 19840410, expense := some .interest, spent := some false }

/-- 84누27-2 (선고 19840612). 손금은 순자산을 감소시키는 거래로 인한 손비이고 인건비는 이에 해당하므로, 운전기사 일당 합계 83,979,150원을 운송수익으로 보아 바로 소득표준율을 적용해 과세한 처분은 잘못이라는 원심을 정당하다고 보아 피고 상고를 기각하였다. -/
def «84누27-2» : Facts := { date := 19840612, expense := some .other, business := some true }

/-- 84누34-1 (선고 19840724). 원고는 1977 사업연도 기부금 손금부인 처분이 위법하므로 그에 따라 납부한 세액 33,130,845원을 1981 사업연도 손금으로 처리해야 한다고 주장하였으나, 대법원은 과세처분이 위법했더라도 납부세액을 손금계산할 이유가 되지 않고, 위 처분은 이미 확정판결로 적법하다고 판단되었다며 원심을 유지하였다. -/
def «84누34-1» : Facts := { date := 19840724, expense := some .other, spent := some true }

/-- 85누937-1 (선고 19870428). 원심은 약정이자가 자본적 지출로서 주식 취득원가를 구성한다며 손금부인 처분을 정당하다고 보았으나, 대법원은 매입자의 자금사정 때문에 지출된 간접비용인 금융비용이므로 특별한 제한규정이 없는 한 당해 연도 영업외비용으로 손금경리할 수 있고 이는 기업회계의 안전성 원칙에도 합치한다며 파기환송하였다. -/
def «85누937-1» : Facts := { date := 19870428, expense := some .interest, business := some true, spent := some true }

/-- 86누292-1 (선고 19870707). 원심은 약정이자가 주식 취득원가를 구성한다며 손금산입 부인을 정당하다고 보았으나, 대법원은 85누937 판결을 인용하여 매입자의 자금사정 때문에 지출된 금융비용으로서 특별한 제한규정이 없는 한 당해 연도 비용으로 손금경리할 수 있다며 파기환송하였다. -/
def «86누292-1» : Facts := { date := 19870707, expense := some .interest, business := some true, spent := some true }

/-- 85누821-1 (선고 19870908). 제2차 납세의무 이행만으로는 구상권을 취득하므로 곧바로 손비가 생기지 않지만, 주된 납세의무자(잔여재산 없이 청산 중)에 대한 구상권을 행사할 수 없는 상태였으므로 구상채권은 회수불능 채권으로 손금 산입된다. 피고의 손금부인·익금산입 처분이 위법하다는 원심을 지지했다. -/
def «85누821-1» : Facts := { date := 19870908, expense := some .loss, spent := some true, disallowed := some false }

/-- 85누821-2 (선고 19870908). 제16조 제3호의 법인세는 당해 법인 자체의 법인세를 뜻하므로 제2차 납세의무 이행으로 납부한 다른 법인의 법인세는 이에 해당하지 않는다. 이를 손금불산입하도록 한 기본통칙은 법규가 아니어서 구속력이 없다며 피고 주장을 배척했다. -/
def «85누821-2» : Facts := { date := 19870908, expense := some .loss, disallowed := some false }

/-- 87누737-1 (선고 19880322). 주채무자와 다른 연대보증인들이 도산·행방불명·무자력이어서 구상권을 행사할 수 없었으므로 구상채권은 회수불능 채권으로 손금 산입된다. 보증은 영업상 상호보증의 일환이어서 업무무관이라는 주장과, 무자력을 알고 이행했다는 주장을 모두 배척하고 원심을 지지했다. -/
def «87누737-1» : Facts := { date := 19880322, expense := some .loss, business := some true, spent := some true }

/-- 86누121-2 (선고 19880524). 대표자 급료는 특별한 사정이 없는 한 손금이지만, 노력에도 지급을 인정할 증거자료를 발견할 수 없었고 납세자가 사실심까지 입증하지 않았으므로 부존재가 추정된다. 대표자 급료를 공제하지 않은 처분을 정당하다고 본 원심을 지지했다. -/
def «86누121-2» : Facts := { date := 19791231, expense := some .salary, spent := some false }

/-- 86누499-2 (선고 19881227). 원고가 장부·증빙을 제시하지 못했고 현금출납부 등의 경비는 이미 공식장부에 기장되어 손금 신고되었다는 원심 인정을 수긍하여 상고이유 제2점을 배척했다. -/
def «86누499-2» : Facts := { date := 19881227, expense := some .other, spent := some false }

/-- 88누6320-2 (선고 19890711). 광고는 건축허가 전이지만 구체적 계획과 준비작업이 진행 중이던 때의 것이고, 명성그룹이라는 기업상 창출과 콘도 사업 전체에 대한 것으로서 명성관광의 사업과도 직접 관련이 있다. 직접 관련이 없다며 손금부인을 정당하다고 본 원심을 광고선전비 법리오해로 파기했다. -/
def «88누6320-2» : Facts := { date := 19890711, expense := some .other, business := some true }

/-- 88누6412-1 (선고 19891114). 지연이자는 특단의 사정이 없는 한 수입상이 부담할 것을 대신 지급한 것이어서 지급과 동시에 동액의 구상권이 생긴다. 구상권 대손은 대손금 회계처리 시의 문제일 뿐이므로 비용지출만으로 손금이라 본 원심을 파기했다. -/
def «88누6412-1» : Facts := { date := 19891114, expense := some .interest, spent := some true }

/-- 88누3123-2 (선고 19900313). 승소판결 후 강제집행이 채무자 사업폐지·무재산으로 불능이 되었고, 어음은 1985년에 시효가 완성되어 1985 사업연도에 회수불능이 확정되었다. 시행령 제21조 각 호 요건은 중첩 충족이 필요 없고 강제집행불능조서 등 서류도 요건이 아니라며 손금 인정한 원심을 지지했다. -/
def «88누3123-2» : Facts := { date := 19900313, expense := some .loss, spent := some true }

/-- 90누2680-1 (선고 19900626). 건축허가 전이지만 구체적 계획과 준비작업이 진행 중인 상태에서 그룹 계열사들과 공동명의 또는 그룹 이름으로 낸 광고는 기업상 창출과 콘도 사업 전체에 대한 것으로 명성관광 사업과 직접 관련이 있으므로 손금부인 처분은 위법하다는 원심을 지지했다. -/
def «90누2680-1» : Facts := { date := 19900626, expense := some .other, business := some true }

/-- 90누10179-1 (선고 19910712). 누락수입에 대응하는 별도 비용지출의 증거가 없는 한 수입 전액이 소득에 가산되고 대응비용의 신고누락은 공제를 구하는 납세의무자가 입증해야 하며, 실지조사가 가능하면 추계할 수 없다. 증빙이 없어도 비용공제가 되어야 함을 전제로 추계사유를 인정한 원심을 손금산입·추계과세 법리오해로 파기했다. -/
def «90누10179-1» : Facts := { date := 19910712, expense := some .other }

theorem «66누100-1_ok» : calibrated «66누100-1» = deductible := by decide
theorem «71누13-1_ok» : calibrated «71누13-1» = notDeductible := by decide
theorem «76누114-2_ok» : calibrated «76누114-2» = notDeductible := by decide
theorem «83누4-1_fail» : calibrated «83누4-1» ≠ notDeductible := by decide
theorem «83누4-2_ok» : calibrated «83누4-2» = notDeductible := by decide
theorem «83누84-3_ok» : calibrated «83누84-3» = notDeductible := by decide
theorem «84누27-2_ok» : calibrated «84누27-2» = deductible := by decide
theorem «84누34-1_fail» : calibrated «84누34-1» ≠ notDeductible := by decide
theorem «85누937-1_ok» : calibrated «85누937-1» = deductible := by decide
theorem «86누292-1_ok» : calibrated «86누292-1» = deductible := by decide
theorem «85누821-1_ok» : calibrated «85누821-1» = deductible := by decide
theorem «85누821-2_ok» : calibrated «85누821-2» = deductible := by decide
theorem «87누737-1_ok» : calibrated «87누737-1» = deductible := by decide
theorem «86누121-2_ok» : calibrated «86누121-2» = notDeductible := by decide
theorem «86누499-2_ok» : calibrated «86누499-2» = notDeductible := by decide
theorem «88누6320-2_ok» : calibrated «88누6320-2» = deductible := by decide
theorem «88누6412-1_fail» : calibrated «88누6412-1» ≠ notDeductible := by decide
theorem «88누3123-2_ok» : calibrated «88누3123-2» = deductible := by decide
theorem «90누2680-1_ok» : calibrated «90누2680-1» = deductible := by decide
theorem «90누10179-1_fail» : calibrated «90누10179-1» ≠ undetermined := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «66누100-1_literal» : literal «66누100-1» = deductible := by decide
theorem «71누13-1_literal» : literal «71누13-1» = notDeductible := by decide
theorem «76누114-2_literal» : literal «76누114-2» = notDeductible := by decide
theorem «83누4-1_literal_fails» : literal «83누4-1» ≠ notDeductible := by decide
theorem «83누4-2_literal» : literal «83누4-2» = notDeductible := by decide
theorem «83누84-3_literal» : literal «83누84-3» = notDeductible := by decide
theorem «84누27-2_literal» : literal «84누27-2» = deductible := by decide
theorem «84누34-1_literal_fails» : literal «84누34-1» ≠ notDeductible := by decide
theorem «85누937-1_literal» : literal «85누937-1» = deductible := by decide
theorem «86누292-1_literal» : literal «86누292-1» = deductible := by decide
theorem «85누821-1_literal» : literal «85누821-1» = deductible := by decide
theorem «85누821-2_literal» : literal «85누821-2» = deductible := by decide
theorem «87누737-1_literal» : literal «87누737-1» = deductible := by decide
theorem «86누121-2_literal» : literal «86누121-2» = notDeductible := by decide
theorem «86누499-2_literal» : literal «86누499-2» = notDeductible := by decide
theorem «88누6320-2_literal» : literal «88누6320-2» = deductible := by decide
theorem «88누6412-1_literal_fails» : literal «88누6412-1» ≠ notDeductible := by decide
theorem «88누3123-2_literal» : literal «88누3123-2» = deductible := by decide
theorem «90누2680-1_literal» : literal «90누2680-1» = deductible := by decide
theorem «90누10179-1_literal_fails» : literal «90누10179-1» ≠ undetermined := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("66누100-1", «66누100-1», deductible),
  ("71누13-1", «71누13-1», notDeductible),
  ("76누114-2", «76누114-2», notDeductible),
  ("83누4-1", «83누4-1», notDeductible),
  ("83누4-2", «83누4-2», notDeductible),
  ("83누84-3", «83누84-3», notDeductible),
  ("84누27-2", «84누27-2», deductible),
  ("84누34-1", «84누34-1», notDeductible),
  ("85누937-1", «85누937-1», deductible),
  ("86누292-1", «86누292-1», deductible),
  ("85누821-1", «85누821-1», deductible),
  ("85누821-2", «85누821-2», deductible),
  ("87누737-1", «87누737-1», deductible),
  ("86누121-2", «86누121-2», notDeductible),
  ("86누499-2", «86누499-2», notDeductible),
  ("88누6320-2", «88누6320-2», deductible),
  ("88누6412-1", «88누6412-1», notDeductible),
  ("88누3123-2", «88누3123-2», deductible),
  ("90누2680-1", «90누2680-1», deductible),
  ("90누10179-1", «90누10179-1», undetermined)
]

end VJK.CIT.Deduction.Holdout

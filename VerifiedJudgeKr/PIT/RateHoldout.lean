import VerifiedJudgeKr.PIT.Rate

/-!
# 양도소득세 세율 구분 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/pit104/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.Rate.Holdout

open Verdict

/-- 85누310-2 (선고 19851022). 원고가 1978. 12. 30. 매수한 토지에 관하여 계약명의와 소유권이전등기명의를 아들로 하였다가(명의신탁) 1979. 4. 4. 양도하였다. 대법원은 명의신탁에 의한 등기도 부동산등기여서 미등기라 할 수 없고 탈세 우려는 실질과세·증여의제 등으로 대비되어 있다고 하여, 미등기양도자산이 아니라는 원심을 지지하고 피고(과세관청)의 상고를 기각하였다. acq -/
def «85누310-2» : Facts := { date := some 19790404, applied := some .unregistered, asset := some .realEstate, registered := some false }

/-- 85누163-1 (선고 19860923). 피고는 원고들이 1979. 11. 22. 정정헌 등으로부터 토지 일부를 매수하여 미등기 상태에서 1983. 3. 25. 매도하였다고 보아 75/100 세율을 적용하였다. 대법원은 원고들이 정정헌 등과 동업계약을 맺고 토지대금 등을 분담하였다가 정정헌 등 명의(1981. 4. 9. 소유권이전등기)로 등기된 토지를 처분하여 이익을 분배받은 것일 뿐 매수 후 전 -/
def «85누163-1» : Facts := { date := some 19830325, applied := some .unregistered, asset := some .realEstate, registered := some false, appliedRate := some 75 }

/-- 86누232-1 (선고 19870210). 원고들은 1979. 4. 17. 상속받은 부동산에 관하여 상속등기를 하지 않고 1979. 5. 28. 제3자 앞으로 매매를 원인으로 한 소유권이전등기(명의신탁)를 해 두었다가 1984. 7. 20. 주택건설업자에게 양도하였다. 원심은 이를 미등기양도자산이라 하여 원고들 주장을 배척하였으나, 대법원은 명의신탁 등기도 부동산등기이므로 미등기양도자산에 해당하지  -/
def «86누232-1» : Facts := { date := some 19840720, applied := some .unregistered, asset := some .realEstate, registered := some false }

/-- 86누914-1 (선고 19870324). 원고는 1975. 6. 18. 자신의 돈으로 임야를 매수하여 소유권이전등기 명의만 아들과 사위로 하였다가 1984. 1. 9. 그중 2분의 1 지분을 매도하였다. 대법원은 명의신탁에 의하여 등기를 경료하였다가 매도한 것은 미등기양도자산에 해당하지 않는다고 하여, 피고가 미등기양도자산으로 취급하여 한 부과처분이 위법하다는 원심을 지지하였다. acq_regis -/
def «86누914-1» : Facts := { date := some 19840109, applied := some .unregistered, asset := some .realEstate, registered := some false }

/-- 89누8057-1 (선고 19901023). 피고는 대 259평을 미등기양도자산으로 보아 75% 세율을 적용하고 양도소득특별공제·양도소득공제를 배제하였고, 원심은 명의신탁 주장을 믿지 않고 또 원인무효를 주장해 등기를 말소한 뒤 명의신탁을 주장함은 신의칙에 반한다고 하여 처분을 적법하다고 보았다. 대법원은 명의신탁 등기도 부동산등기여서 취득에 관한 등기를 하지 아니한 경우라 할 수 없다는 판례를 전제 -/
def «89누8057-1» : Facts := { date := some 19810830, applied := some .unregistered, asset := some .realEstate, registered := some false, appliedRate := some 75 }

/-- 91누8548-2 (선고 19920310). 원심은 민법의 초일불산입에 따라 취득일 다음날인 1987. 5. 28.을 기산일로 삼아 양도일 1989. 5. 26.까지 2년에 미달한다고 보고, 보유기간 2년 미만을 전제로 한 경정처분을 적법하다고 하였다. 대법원은 제70조 제6항이 국세기본법 제4조의 '특별한 규정'이어서 초일불산입이 배제되고 취득일을 기산일로 보유기간을 판정하여야 한다고 하여 원심을  -/
def «91누8548-2» : Facts := { date := some 19890526, applied := some .shortTerm, asset := some .realEstate, appliedHold := some .y1to2, acqDate := some 19870527 }

/-- 94누8020-1 (선고 19950411). 원고는 소외인들과 함께 지가 상승과 전매를 기대하고 토지를 매수하여 대금을 완불하였으나 이 사건 토지는 농지여서 소유권이전등기를 못 하고 가등기만 해 두었고, 매도인 상대 이전등기청구소송 확정 전인 1990. 11. 30. 수용되었다. 대법원은 미등기양도자산의 '양도'에는 수용 등 강제양도도 포함되고, 비농민의 농지취득 제한 같은 상대적 불능은 시행령 제1 -/
def «94누8020-1» : Facts := { date := some 19901130, applied := some .unregistered, asset := some .realEstate, registered := some false, regFeasible := some true, unavoidable := some false }

theorem «85누310-2_fail» : calibrated «85누310-2» ≠ unlawful := by decide
theorem «85누163-1_fail» : calibrated «85누163-1» ≠ unlawful := by decide
theorem «86누232-1_fail» : calibrated «86누232-1» ≠ unlawful := by decide
theorem «86누914-1_fail» : calibrated «86누914-1» ≠ unlawful := by decide
theorem «89누8057-1_fail» : calibrated «89누8057-1» ≠ unlawful := by decide
theorem «91누8548-2_fail» : calibrated «91누8548-2» ≠ unlawful := by decide
theorem «94누8020-1_ok» : calibrated «94누8020-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «85누310-2_literal_fails» : literal «85누310-2» ≠ unlawful := by decide
theorem «85누163-1_literal_fails» : literal «85누163-1» ≠ unlawful := by decide
theorem «86누232-1_literal_fails» : literal «86누232-1» ≠ unlawful := by decide
theorem «86누914-1_literal_fails» : literal «86누914-1» ≠ unlawful := by decide
theorem «89누8057-1_literal_fails» : literal «89누8057-1» ≠ unlawful := by decide
theorem «91누8548-2_literal_fails» : literal «91누8548-2» ≠ unlawful := by decide
theorem «94누8020-1_literal» : literal «94누8020-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("85누310-2", «85누310-2», unlawful),
  ("85누163-1", «85누163-1», unlawful),
  ("86누232-1", «86누232-1», unlawful),
  ("86누914-1", «86누914-1», unlawful),
  ("89누8057-1", «89누8057-1», unlawful),
  ("91누8548-2", «91누8548-2», unlawful),
  ("94누8020-1", «94누8020-1», lawful)
]

end VJK.PIT.Rate.Holdout

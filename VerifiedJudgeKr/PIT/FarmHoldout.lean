import VerifiedJudgeKr.PIT.Farm

/-!
# 자경농지 감면 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/farm69/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.Farm.Holdout

open Verdict

/-- 83누691-1 (선고 19840626). 원고가 1972. 8. 3.경 취득·인도받아 밭벼·채소를 경작하며 농지세를 납부하다가 1980. 9. 17. 농지인 상태로 양도한 사실을 인정한 원심을 수긍하여 비과세소득으로 보고 과세처분을 취소한 원심을 유지하였다. -/
def «83누691-1» : Facts := { date := 19800917, regime := some .exemption, yearsX10 := some 81, selfCultivation := some true, farmland := some true }

/-- 84누423-1 (선고 19850213). 원고는 1967. 1. 1. 취득하여 1979. 12. 30. 양도할 때까지 계속 자경하였으므로 실질과세 원칙상 등기일자에 불구하고 비과세 대상이고, 부과처분에는 중대한 하자가 있다고 판단하였다. -/
def «84누423-1» : Facts := { date := 19791230, regime := some .exemption, yearsX10 := some 130, selfCultivation := some true }

/-- 86누204-1 (선고 19860708). 원고가 1974. 12. 19. 매수한 이래 1983. 6.경까지 채소 등을 자경하였고, 1983. 10. 25. 환지처분 후 같은 해 12. 27. 양도하여 환지처분 공고일부터 1년 내 양도한 토지로서 양도일 현재 농지로 보는 토지에 해당한다고 본 원심을 유지하였다. farmland_at_transfer는 시행령상 환지 후 1년 내 양도 의제에 따른 것. -/
def «86누204-1» : Facts := { date := 19831227, regime := some .exemption, yearsX10 := some 85, selfCultivation := some true, farmland := some true }

/-- 85누722-1 (선고 19861014). 토지가 취득 시부터 양도 시까지 화초·채소 경작 농지로 이용된 사실은 인정되나 원고 스스로 자경하였다고 볼 수 없다는 원심을 유지하였다. 농지 이용사실만으로 자경이 추정되지 않고 양도자가 입증하여야 한다. -/
def «85누722-1» : Facts := { date := 19801217, regime := some .exemption, selfCultivation := some false, farmland := some true }

/-- 87누402-1 (선고 19871013). 원고는 토지와 멀리 떨어져 살며 양조장을 경영하였고, 오동나무를 심고 철망을 친 후 소외인에게 관리 대가로 밭작물을 간작하게 한 것에 불과하여 자경하였거나 자기 책임과 계산 아래 고용 경작한 것으로 볼 수 없다는 원심을 유지하였다. 양도일은 1979. 9. 30., 12. 20., 12. 30. 세 차례로 나뉘어 event_date는 null. reside -/
def «87누402-1» : Facts := { date := 19871013, regime := some .exemption, resident := some false, selfCultivation := some false }

/-- 87누777-1 (선고 19871110). 원고가 임야를 매수·개간하여 1973. 4.경부터 양도 당시인 1981. 5.경까지 포도밭으로 8년 이상 계속 경작한 사실을 서면 외 자료로 인정한 원심을 유지하였다. 양도일은 1981. 5.경(일자 미상)이라 event_date null. -/
def «87누777-1» : Facts := { date := 19871110, regime := some .exemption, yearsX10 := some 81, selfCultivation := some true, farmland := some true }

/-- 88누6252-1 (선고 19890214). 1979. 1. 1.부터 지하철 건설본부가 자재를 쌓아 두어 원고가 경작을 포기하고 있다가 1982. 12. 매각하였으므로 양도일 현재 실제 경작에 사용된 토지가 아니어서 비과세 대상이 아니라는 원심을 유지하였다. 양도일은 1982. 12.(일자 미상)로 event_date null. -/
def «88누6252-1» : Facts := { date := 19890214, regime := some .exemption, farmland := some false }

/-- 90누1168-1 (선고 19900508). '자기가 경작'에는 자기의 책임과 계산하에 타인을 고용하여 경작하는 경우도 포함되므로 원고의 토지 양도소득을 비과세소득으로 본 원심이 정당하다고 하여 이 부분 피고 상고를 기각하였다. 구체적 경작 기간·양도일은 판결에 기재 없음. -/
def «90누1168-1» : Facts := { date := 19900508, regime := some .exemption, selfCultivation := some true }

/-- 90누639-1 (선고 19900522). 원고는 주민등록은 농지 소재지(양산)에 있으나 실제로는 부산에서 가족과 생활하며 여러 사업을 경영하였고, 공업지역 고시 후 묶음 매각을 위해 (1)~(8) 농지를 취득했다가 단기간에 매각하였으므로 경작상 필요에 의한 대토가 아니라 단기 양도차익 목적의 일시 취득·매각이라고 본 원심을 유지하였다. 자경사실은 양도자가 입증하여야 한다. self_cultivat -/
def «90누639-1» : Facts := { date := 19900522, regime := some .replacement, resident := some false, selfCultivation := some false }

/-- 89누2110-1 (선고 19900612). 원고가 1967. 7. 13. 답을 취득하여 경작하던 중 1977. 12. 27. 환지로 지목이 대지로 변경되었으나 1987. 2. 27. 양도할 때까지 밭농사를 계속하였고 1984년까지 농지세가 부과되었으므로 지목에 상관없이 비과세 대상이라는 원심을 유지하였다. -/
def «89누2110-1» : Facts := { date := 19870227, regime := some .exemption, yearsX10 := some 196, selfCultivation := some true, farmland := some true }

/-- 90누6064-1 (선고 19900928). 원고는 1975. 12. 취득 후 관리인을 고용해 벼농사를 직영하고, 지목이 대지로 변경되고 성토로 벼농사가 불가능해진 뒤에는 향나무를 식재·경작하다가 1986. 12. 매각하였다. 소재지 외 거주 은행원이라도 자기 책임과 계산 아래 타인을 고용해 경작했다면 자경농지라는 원심을 유지하였다(방위세 부과처분 취소). 양도일은 1986. 12.(일자 미상)로 e -/
def «90누6064-1» : Facts := { date := 19900928, regime := some .exemption, yearsX10 := some 110, resident := some false, selfCultivation := some true, farmland := some true }

/-- 90누4082-1 (선고 19901030). 원고가 1975년 봄경 부친으로부터 증여받아 경작하다가 1980. 4. 2. 등기를 마치고 농지인 상태로 1987. 11. 초경 매도, 1988. 3. 2. 이전등기를 넘겨주었으므로 그 사이 8년 이상 자경하였다고 본 원심을 유지하였다. 시행규칙상 서면은 예시에 불과하다. event_date는 판결이 자경기간 종기로 든 이전등기일. -/
def «90누4082-1» : Facts := { date := 19880302, regime := some .exemption, yearsX10 := some 129, selfCultivation := some true, farmland := some true }

/-- 90누4662-1 (선고 19901226). 원고가 1973. 4. 17.경 취득하여 매매계약 체결일인 1987. 11. 13.까지 벼농사를 지어 왔고, 매수인이 잔금 지급 전 1987. 12. 10.경부터 대지 조성 공사를 하였더라도 계약 체결 당시 농지였으므로 비과세라는 원심을 유지하였다. farmland_at_transfer=true는 판례가 판단 기준으로 삼은 계약 체결 시점 기준이며, 양도일 -/
def «90누4662-1» : Facts := { date := 19901226, regime := some .exemption, yearsX10 := some 146, selfCultivation := some true, farmland := some true }

/-- 90누6293-1 (선고 19910423). 원고 1이 1986. 11. 17. 취득해 1987. 8. 18. 양도한 부동산에 대해, 농지로 자경하였음을 인정할 증거가 없어 대토 비과세 주장을 배척한 원심을 유지하였다. 농지로 경작된 사실만으로 양도자의 자경이 추정되지 않는다. -/
def «90누6293-1» : Facts := { date := 19870818, regime := some .replacement, selfCultivation := some false }

/-- 91누1806-1 (선고 19910524). 원고가 1986. 8. 1. 취득한 답을 자경하던 중 경작상 필요로 1988. 5. 17. 더 넓은 답을 취득·자경하면서 1년 내인 1988. 6. 30. 종전 토지를 양도하였으므로 대토 비과세 대상이라는 원심을 유지하였다. 조감법 시행령 제55조의5의 소재지 거주요건은 소득세법상 대토에는 적용되지 않는다고 하여 resident는 쟁점이 아니므로 null. -/
def «91누1806-1» : Facts := { date := 19880630, regime := some .replacement, yearsX10 := some 19, selfCultivation := some true, farmland := some true }

/-- 92누18849-2 (선고 19930223). 원고 사찰이 1927. 7. 4. 증여받은 후 1985. 7. 26. 매매계약 체결 시까지 직접 경작하여 수확물을 사찰 운영에 사용했으므로, 계약 후 대지화되었더라도 농지세 실제 부과 여부와 무관하게 특별부가세를 부과할 수 없다는 원심을 유지하였다. 개인 양도소득세가 아닌 구 법인세법 제59조의3 제1항 제4호(법인 8년 경작 농지 특별부가세 비과세) 사안 -/
def «92누18849-2» : Facts := { date := 19930223, regime := some .exemption, yearsX10 := some 580, selfCultivation := some true, farmland := some true }

/-- 92누16775-1 (선고 19930608). 원고가 1973. 9. 13.경 부친으로부터 증여받아 과수원으로 개간·경작하다가 1980. 12. 22. 등기하고 1988. 7. 26. 수용으로 양도할 때까지 계속 경작하였으므로 비과세이고 방위세도 부과할 수 없다는 원심을 유지하였다. -/
def «92누16775-1» : Facts := { date := 19880726, regime := some .exemption, yearsX10 := some 149, selfCultivation := some true, farmland := some true }

/-- 92누11893-1 (선고 19930713). 원고가 1974. 6. 26.부터 1989. 6. 9. 양도 시까지 소유하고 1986년부터 양도 시까지 약 4년간 농지로 경작한 사실은 인정되나 8년 이상 자경하였음을 인정할 증거가 없다는 원심을 유지하였다. 농지로 경작된 사실만으로 소유자의 자경이 추정되지 않는다. -/
def «92누11893-1» : Facts := { date := 19890609, regime := some .exemption, yearsX10 := some 40, farmland := some true }

/-- 94누996-1 (선고 19941021). 원심이 시행규칙상 서류 미제출 등을 배척 근거로 든 것은 잘못이나, 원고는 취득 이후 수용 시까지 서울에 거주하며 농지 소재지에 거주한 바 없고 고용 경작의 객관적 증빙도 없어 자경사실이 입증되지 않았으므로 결론에 영향이 없다며 상고를 기각하였다. 양도(수용)는 1989. 11.경으로 event_date null. -/
def «94누996-1» : Facts := { date := 19941021, regime := some .exemption, resident := some false, selfCultivation := some false }

/-- 94누11859-1 (선고 19950203). 원고는 출생 후 1979. 6. 26. 서울로 이주할 때까지 농지 인근에서 조부·형과 함께 거주하며 가족으로서 농사를 지었고, 그와 생계·세대를 같이하던 조부나 형이 원고 소유 토지(1964. 12. 22. 원고 명의 등기)를 경작하였다면 자경하지 않았다고 할 수 없다. 이를 배척한 원심을 채증법칙 위반·법리오해로 파기하였다(파기환송, qualifies는  -/
def «94누11859-1» : Facts := { date := 19920711, regime := some .exemption, yearsX10 := some 145, selfCultivation := some true, resident := some true }

/-- 94누13213-1 (선고 19950629). 종중 위토를 종중원 일부가 경작했다면 종중의 자경에 해당하므로, 1979. 2. 이후 양도 시까지 종중원(소외 7과 그 아들)이 경작했다는 증언과 이에 부합하는 공문서 등을 가볍게 배척한 원심은 채증법칙 위배라며 파기환송하였다. 원심은 양도 당시 자연녹지지역의 농지로 8년 이상 농작물을 경작해 온 토지임은 인정하였다. 종중원의 경작 여부는 환송심에서 재심리 -/
def «94누13213-1» : Facts := { date := 19901122, regime := some .exemption, farmland := some true, urban := some false }

/-- 95누9709-1 (선고 19951114). 원고는 3필지를 건물 대지로 편입해 건축허가를 받고 대지로 조성하여 1990. 1. 20. 건물을 준공한 후 건물 사용에 방해되지 않는 일부에만 농작물을 경작하다가 건물을 철거하고 1991. 3. 16. 양도하였다. 토지의 주된 용도는 대지이고 일부 경작은 잠정적 이용에 불과하여 자경농지가 아니라는 원심 결론을 유지하였다. -/
def «95누9709-1» : Facts := { date := 19910316, regime := some .exemption, farmland := some false }

/-- 95누9822-1 (선고 19970708). 도시계획구역 내 농지를 비과세에서 제외한 시행령 조항은 투기수요 억제 등 합리적 이유가 있어 평등원칙·자경농지 비과세 취지에 반하지 않는다며 원고의 무효 주장을 배척하였다. 판결은 토지의 편입 사실을 구체적으로 적지 않았으나 원고가 위 조항의 무효를 다툰 것은 그 적용을 전제로 하므로 urban_excluded=true로 기록. -/
def «95누9822-1» : Facts := { date := 19970708, regime := some .exemption, urban := some true }

/-- 96누18434-1 (선고 19971212). 주거지역 편입일은 도시계획결정에 갈음하는 건설부장관의 실시계획 승인·고시일(1992. 3. 11.)이지 지적고시 승인일이 아니라는 원심을 유지하여, 편입 후 1년이 지난 농지로서 감면 제외된다는 결론을 지지하였다. 1995. 12. 30. 개정(1년→3년) 시행령 부칙의 위헌 여부는 개정 전 양도한 원고에게 결과에 영향이 없다고 하였다. 양도일은 판결에 기 -/
def «96누18434-1» : Facts := { date := 19971212, regime := some .reduction, urban := some true }

/-- 97누706-1 (선고 19980922). 원고가 8년 이상 경작해 오다가 일시적 관리소홀로 택지개발 입주권을 노린 이주민들에게 불법점거당해 양도 당시 일부가 경작되지 못하였으나, 원고 의사에 기하지 않은 일시적 휴경상태로서 토지 전부를 농지로 인정한 원심을 유지하였다. years_farmed 8은 '8년 이상' 표현에 따른 하한값; 양도일은 판결에 기재 없음. -/
def «97누706-1» : Facts := { date := 19980922, regime := some .exemption, yearsX10 := some 80, selfCultivation := some true, farmland := some true }

theorem «83누691-1_ok» : calibrated «83누691-1» = qualifies := by decide
theorem «84누423-1_ok» : calibrated «84누423-1» = qualifies := by decide
theorem «86누204-1_ok» : calibrated «86누204-1» = qualifies := by decide
theorem «85누722-1_ok» : calibrated «85누722-1» = notQualifies := by decide
theorem «87누402-1_ok» : calibrated «87누402-1» = notQualifies := by decide
theorem «87누777-1_ok» : calibrated «87누777-1» = qualifies := by decide
theorem «88누6252-1_ok» : calibrated «88누6252-1» = notQualifies := by decide
theorem «90누1168-1_ok» : calibrated «90누1168-1» = qualifies := by decide
theorem «90누639-1_ok» : calibrated «90누639-1» = notQualifies := by decide
theorem «89누2110-1_ok» : calibrated «89누2110-1» = qualifies := by decide
theorem «90누6064-1_ok» : calibrated «90누6064-1» = qualifies := by decide
theorem «90누4082-1_ok» : calibrated «90누4082-1» = qualifies := by decide
theorem «90누4662-1_ok» : calibrated «90누4662-1» = qualifies := by decide
theorem «90누6293-1_ok» : calibrated «90누6293-1» = notQualifies := by decide
theorem «91누1806-1_fail» : calibrated «91누1806-1» ≠ qualifies := by decide
theorem «92누18849-2_ok» : calibrated «92누18849-2» = qualifies := by decide
theorem «92누16775-1_ok» : calibrated «92누16775-1» = qualifies := by decide
theorem «92누11893-1_ok» : calibrated «92누11893-1» = notQualifies := by decide
theorem «94누996-1_ok» : calibrated «94누996-1» = notQualifies := by decide
theorem «94누11859-1_ok» : calibrated «94누11859-1» = qualifies := by decide
theorem «94누13213-1_fail» : calibrated «94누13213-1» ≠ undetermined := by decide
theorem «95누9709-1_ok» : calibrated «95누9709-1» = notQualifies := by decide
theorem «95누9822-1_ok» : calibrated «95누9822-1» = notQualifies := by decide
theorem «96누18434-1_ok» : calibrated «96누18434-1» = notQualifies := by decide
theorem «97누706-1_ok» : calibrated «97누706-1» = qualifies := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «83누691-1_literal» : literal «83누691-1» = qualifies := by decide
theorem «84누423-1_literal» : literal «84누423-1» = qualifies := by decide
theorem «86누204-1_literal» : literal «86누204-1» = qualifies := by decide
theorem «85누722-1_literal» : literal «85누722-1» = notQualifies := by decide
theorem «87누402-1_literal» : literal «87누402-1» = notQualifies := by decide
theorem «87누777-1_literal» : literal «87누777-1» = qualifies := by decide
theorem «88누6252-1_literal» : literal «88누6252-1» = notQualifies := by decide
theorem «90누1168-1_literal» : literal «90누1168-1» = qualifies := by decide
theorem «90누639-1_literal» : literal «90누639-1» = notQualifies := by decide
theorem «89누2110-1_literal» : literal «89누2110-1» = qualifies := by decide
theorem «90누6064-1_literal» : literal «90누6064-1» = qualifies := by decide
theorem «90누4082-1_literal» : literal «90누4082-1» = qualifies := by decide
theorem «90누4662-1_literal» : literal «90누4662-1» = qualifies := by decide
theorem «90누6293-1_literal» : literal «90누6293-1» = notQualifies := by decide
theorem «91누1806-1_literal_fails» : literal «91누1806-1» ≠ qualifies := by decide
theorem «92누18849-2_literal» : literal «92누18849-2» = qualifies := by decide
theorem «92누16775-1_literal» : literal «92누16775-1» = qualifies := by decide
theorem «92누11893-1_literal» : literal «92누11893-1» = notQualifies := by decide
theorem «94누996-1_literal» : literal «94누996-1» = notQualifies := by decide
theorem «94누11859-1_literal» : literal «94누11859-1» = qualifies := by decide
theorem «94누13213-1_literal_fails» : literal «94누13213-1» ≠ undetermined := by decide
theorem «95누9709-1_literal» : literal «95누9709-1» = notQualifies := by decide
theorem «95누9822-1_literal» : literal «95누9822-1» = notQualifies := by decide
theorem «96누18434-1_literal» : literal «96누18434-1» = notQualifies := by decide
theorem «97누706-1_literal» : literal «97누706-1» = qualifies := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("83누691-1", «83누691-1», qualifies),
  ("84누423-1", «84누423-1», qualifies),
  ("86누204-1", «86누204-1», qualifies),
  ("85누722-1", «85누722-1», notQualifies),
  ("87누402-1", «87누402-1», notQualifies),
  ("87누777-1", «87누777-1», qualifies),
  ("88누6252-1", «88누6252-1», notQualifies),
  ("90누1168-1", «90누1168-1», qualifies),
  ("90누639-1", «90누639-1», notQualifies),
  ("89누2110-1", «89누2110-1», qualifies),
  ("90누6064-1", «90누6064-1», qualifies),
  ("90누4082-1", «90누4082-1», qualifies),
  ("90누4662-1", «90누4662-1», qualifies),
  ("90누6293-1", «90누6293-1», notQualifies),
  ("91누1806-1", «91누1806-1», qualifies),
  ("92누18849-2", «92누18849-2», qualifies),
  ("92누16775-1", «92누16775-1», qualifies),
  ("92누11893-1", «92누11893-1», notQualifies),
  ("94누996-1", «94누996-1», notQualifies),
  ("94누11859-1", «94누11859-1», qualifies),
  ("94누13213-1", «94누13213-1», undetermined),
  ("95누9709-1", «95누9709-1», notQualifies),
  ("95누9822-1", «95누9822-1», notQualifies),
  ("96누18434-1", «96누18434-1», notQualifies),
  ("97누706-1", «97누706-1», qualifies)
]

end VJK.PIT.Farm.Holdout

import VerifiedJudgeKr.PIT.TransferDate

/-!
# 양도·취득의 시기 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/pit98/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.TransferDate.Holdout

open Verdict

/-- 80누303-1 (선고 19810310). 파기환송(심리미진). 피고는 '등기부상 양도일로 되어 있는' 1978. 2. 25.을 양도시기로 보아 과세했고 원심은 신고가 없었던 이상 정당하다고 했으나, 대법원은 양도시기는 법 제27조에 따라 증거로 인정해야 하고 등기부상 양도일자가 곧 양도시기라는 법리는 없다며 파기. 실제 양도시기는 미정. 판결문 표현은 '등기부상 양도일'이며 등기원인일인지 접수일인 -/
def «80누303-1» : Facts := { date := 19810310, regCause := some 19780225, taxDate := some 19780225, taxBasis := some .regCause }

/-- 83누78-1 (선고 19830712). 피고(상고인)는 계약금 이외 대가의 지급시기가 명시되지 않았으므로 법 제27조 제3항에 따라 계약일부터 30일이 되는 날을 양도시기로 보아야 한다고 주장(tax_basis 'other'는 이 주장을 옮긴 것, 날짜는 판결문에 없음). 대법원은 중도금 약정 자체가 없는 경우 제27조 제3항을 적용할 수 없고 잔금 지급일이 양도시기라는 원심을 지지하여 피고 상 -/
def «83누78-1» : Facts := { date := 19830712, txn := some .sale, nInst := some 1, taxBasis := some .other }

/-- 83누729-2 (선고 19840424). 피고(상고인)는 계약금 이외 대가를 영수할 날이 계약서에 명시되지 않았다고 주장(=계약일부터 30일 되는 날; 날짜는 판결문에 없음). 대법원은 '가등기 말소하는 날'이라는 불확정일도 계약서에 명시된 날이므로 양도는 잔대금 3,000만 원이 수수된 1981. 7. 11.에 이루어졌다고 한 원심을 지지하여 피고 상고 기각. 계약금은 계약 당일(1980. 2. -/
def «83누729-2» : Facts := { date := 19810711, txn := some .sale, contract := some 19800218, firstPart := some 19810711, paid := some 19810711, reg := some 19800220, nInst := some 1, payUnclear := some false, regBeforePay := some true, dueFixed := some false, taxBasis := some .other }

/-- 83누447-1 (선고 19840911). 원심은 원고가 1973. 12. 10. 취득한 부동산을 1974. 12. 28. 양도했고 당시 구 소득세법(1973. 12. 20. 법률 제2636호)상 부동산 양도소득은 과세소득이 아니라고 판단. 피고(상고인)는 신고가 없었으므로 등기부상 이전등기일 또는 등기원인일이 양도시기라고 주장(날짜는 판결문에 없음; tax_basis는 그 주장을 옮긴 것으로 등기 -/
def «83누447-1» : Facts := { date := 19741228, firstPart := some 19741228, taxBasis := some .registration }

/-- 84누182-1 (선고 19841211). 원심은 법 제27조(계약금 이외의 대가의 일부를 영수한 날 또는 영수할 날)에 따라 안양 주택의 양도시기를 약정 중도금 지급일인 1980. 4. 10.로 확정하고, 그때는 서산 주택(1980. 5. 4. 소유권 환원)을 함께 소유하고 있었으므로 1세대 1주택이 아니라고 하여 처분을 적법하다고 보았고 대법원이 지지. first_part_date는 계약서상 중 -/
def «84누182-1» : Facts := { date := 19800410, txn := some .sale, contract := some 19800327, firstPart := some 19800410, balanceDue := some 19800506, lastDue := some 19800506, taxDate := some 19800410, cutoff := some 19800505, nInst := some 2, dueFixed := some true, taxBasis := some .firstPart, taxSide := some .before }

/-- 85누855-1 (선고 19860211). 원심은 1977. 4. 22. 매도, 중도금 1억 원 1977. 5. 10. 수령, 잔금 1978. 12. 30. 수령, 1978. 12. 15.자 매매를 원인으로 소유권이전등기된 사실을 인정하고 중도금 지급시기를 기준으로 조세채권이 시효소멸했다고 판단. 피고(상고인)는 중도금·잔금 간격이 장기간이라며 매매계약 조건을 부인했으나 대법원은 그 사정만으로 부인 -/
def «85누855-1» : Facts := { date := 19770510, txn := some .sale, contract := some 19770422, firstPart := some 19770510, paid := some 19781230, regCause := some 19781215, nInst := some 2, payUnclear := some false }

/-- 87누711-1 (선고 19871013). 원고(상고인)는 양도시기를 계약일부터 30일이 되는 날로 보아야 한다는 취지로 다투었으나, 대법원은 불확정일이라도 계약서에 명시되어 있으면 '정하여진 날'이므로 30일이 되는 날로 볼 수 없다는 원심을 지지하여 원고 상고 기각(처분 유지 방향). 계약 당일 계약금 수령, 나머지는 매수인이 아파트를 신축하여 분양시마다 3회에 나누어 받기로 약정. 처분이 본  -/
def «87누711-1» : Facts := { date := 19871013, txn := some .sale, nInst := some 3, dueFixed := some false }

/-- 89누4130-1 (선고 19891114). 피고는 대금을 청산한 날이 분명하지 않다고 보아 영 제53조 제1항 제1호에 따라 등기접수일 1985. 6. 14.을 양도일로 과세(1988. 1. 20. 처분). 대법원은 1973. 5. 1. 보수금 약정이 기본통칙상 조건부 매매에 해당하지 않고 대금청산일이 분명하지 않은 경우이므로 양도시기는 등기접수일이며 5년의 소멸시효가 완성되지 않았다는 원심을 지지 -/
def «89누4130-1» : Facts := { date := 19850614, txn := some .other, contract := some 19730501, regCause := some 19730501, reg := some 19850614, taxDate := some 19850614, payUnclear := some true, taxBasis := some .registration }

/-- 89누4710-1 (선고 19900213). 피고(상고인)는 영 제53조 제1항 제1호에 따라 등기원인일 또는 등기접수일이 취득시기라고 주장(구체적 날짜는 판결문에 없음; tax_basis는 그 주장을 옮긴 것). 대법원은 등기 전에 대금을 청산했고 청산일(1975. 1. 10.)이 분명하므로 위 조항 적용이 없고, 대금청산 후 매립준공인가(1975. 9. 26.)가 되어 분양인도받은 날이 취득시기라 -/
def «89누4710-1» : Facts := { date := 19900213, acquisition := some true, txn := some .sale, contract := some 19741231, firstPart := some 19750110, paid := some 19750110, regCause := some 19780506, delivery := some 19750926, completion := some 19750926, nInst := some 1, payUnclear := some false, regBeforePay := some false, taxBasis := some .registration }

/-- 90누2109-1 (선고 19900710). 피고는 이 거래를 취득 후 1년 내 양도한 투기거래로 보아 실지거래가액으로 과세(처분이 본 취득일·양도일은 판결문에 없음). 대법원은 거래사실확인서에 거래일 기재가 있으나 실지 대금청산일이 분명하지 않고 등기원인일부터 접수일까지 1월을 넘지 않으므로 등기원인일(1986. 12. 10.)을 취득시기로 확정한 원심이 적법하고 1년 내 양도에 해당하지 않는다며  -/
def «90누2109-1» : Facts := { date := 19871221, acquisition := some true, txn := some .sale, regCause := some 19861210, cutoff := some 19861221, payUnclear := some true, taxSide := some .onOrAfter }

/-- 90누2109-2 (선고 19900710). 매매계약서에 잔금지급 약정일 기재가 있으나(날짜는 판결문에 없음) '대금을 청산한 날'은 실지 잔금 지급일이고 그 날이 분명하지 않으며 등기원인일부터 접수일까지 1월을 넘지 않으므로 등기원인일(1987. 12. 21.)을 양도시기로 확정한 원심이 적법. 취득(1986. 12. 10.) 후 1년 내 양도가 아니어서 투기거래로 본 처분은 위법하다는 원심 지지. -/
def «90누2109-2» : Facts := { date := 19871221, txn := some .sale, regCause := some 19871221, cutoff := some 19871210, payUnclear := some true, taxSide := some .before }

/-- 91누7439-2 (선고 19920310). 원고는 1987. 10.경 전후 15인에게 토지를 가분할하여 매도하고 대금 전액을 받지 않은 상태에서 1987. 11. 6. 지분소유권이전등기를 경료, 잔금은 형질변경·대지조성 후 목적물 범위를 확정·재분할하여 정산 지급하기로 했으나 형질변경이 불가능해져 잔금 미수령. 대법원은 권리의 범위가 확정되지 않은 자산도 '확정되지 아니한 자산'에 포함되고 양도소득 -/
def «91누7439-2» : Facts := { date := 19920310, txn := some .sale, reg := some 19871106, payUnclear := some false, regBeforePay := some true, dueFixed := some false, unfinished := some true }

/-- 92누8194-1 (선고 19920914). 원심은 1975. 4. 4. 매도, 1975. 5. 5. 잔대금 전부 수령을 인정. 대법원은 구 법 제27조 제1항(계약금 이외 대가의 일부를 영수한 날 또는 영수할 날)에 비추어 양도시기는 '늦어도 1975. 5. 5.'이고, 확정신고기간 만료 다음날인 1976. 3. 1.부터 소멸시효가 진행하여 5년 경과로 시효소멸했으므로 그 뒤의 과세처분은 당연무효라 -/
def «92누8194-1» : Facts := { date := 19750505, txn := some .sale, contract := some 19750404, paid := some 19750505, payUnclear := some false }

/-- 92누19651-1 (선고 19930914). 파기환송. 피고는 취득일을 환지보장계약일 1973. 8. 12.(또는 공사준공일 1974. 4. 20.)로 보고 의제취득일 1977. 1. 1. 기준으로 과세. 원심은 취득원인이 서울시의 공사비 지급에 갈음한 양도이고, 가정적으로도 1974. 4. 20.에는 위치·지목·지적이 확정되지 않은 자산(영 제53조 제2항)이어서 취득일은 등기일 1989. 12.  -/
def «92누19651-1» : Facts := { date := 19891218, acquisition := some true, txn := some .other, contract := some 19730812, regCause := some 19891130, reg := some 19891206, completion := some 19721021, taxDate := some 19730812, cutoff := some 19770101, unfinished := some false, taxBasis := some .contract, taxSide := some .before }

/-- 94누14827-1 (선고 19950509). 처분은 잔여재산분배결의서에 적힌 1980. 12. 30.(등기원인일과 같은 날)을 취득일로 보았다. 원심은 분배결의가 실제 성립한 날은 원고가 관련 서류를 작성·공증한 1990. 12. 22.이고, 그렇지 않더라도 실제 성립일이 불분명한 경우이므로 등기접수일 1990. 12. 28.이 취득시기라고 하여 처분을 위법하다고 보았고, 대법원은 이를 수긍하여 피고 -/
def «94누14827-1» : Facts := { date := 19950509, acquisition := some true, txn := some .noConsideration, regCause := some 19801230, reg := some 19901228, taxDate := some 19801230, taxBasis := some .other }

/-- 95누3527-1 (선고 19950915). 대금의 반 이상이 지급된 뒤 매수인의 자금사정 때문에 남은 잔대금의 지급방법을 재약정한 것은 잔금지급방법의 일부변경에 불과하고, 지급기일이 연장되었다고 당초 약정이 연불조건 매매로 바뀌는 것이 아니라는 원심 판단을 지지하여 원고의 상고이유를 배척했다. 처분이 어느 날을 양도시기로 보았는지와 계약·지급 날짜는 대법원 판결문에 적혀 있지 않다. -/
def «95누3527-1» : Facts := { date := 19950915, txn := some .sale }

/-- 95누3527-2 (선고 19950915). 원심은 대금청산 전에 지분이전등기가 된 부분은 그 이전등기가 된 때, 나머지 부분은 대금청산시인 담보부동산 소유권이전등기가 있었던 때가 양도시기이고 감면 여부도 그때를 기준으로 각각 판단해야 한다고 하여, 양도시기와 감면 기준시기를 최초 지분이전등기일로 해야 한다는 원고 주장을 배척했다. 대법원은 이를 정당하다고 했다. 구체적 날짜와 처분이 전제한 날짜는  -/
def «95누3527-2» : Facts := { date := 19950915, txn := some .sale, regBeforePay := some true }

/-- 95누7475-1 (선고 19960123). 처분은 교환대상물의 소유권이전등기 접수일 1991. 8. 2.을 양도시기로 보고 그때의 기준시가로 양도차익을 산정했고, 원심은 대금청산일이 분명하지 않은 경우라 하여 이를 적법하다고 했다. 대법원은 교회가 1990. 7. 1.경부터 월 100만 원을 지급하며 토지를 인도받아 사용했고 1990. 8. 21. 주무관청 인가가 나 언제든지 이전등기를 해 줄 수  -/
def «95누7475-1» : Facts := { date := 19900821, txn := some .exchange, contract := some 19900208, paid := some 19900821, reg := some 19910802, delivery := some 19900701, effect := some 19900821, taxDate := some 19910802, payUnclear := some false, taxBasis := some .registration }

/-- 96누16377-1 (선고 19970228). 대법원은 구 소득세법 제27조가 포괄위임이 아니고, 연불조건부 매매에 대해 첫회 부불금 지급일을 취득·양도시기로 정한 시행령 제53조 제1항 제3호 및 제108조 제1·2항이 위헌·위법이 아니라고 한 원심 판단을 지지했으며, 연불조건부 매매의 취득시기 기준이 명백히 규정된 이상 사안에 따라 달리 해석할 수 없다고 했다. 구체적 거래 날짜와 처분이 전제한 날 -/
def «96누16377-1» : Facts := { date := 19970228, acquisition := some true, txn := some .sale }

/-- 96누525-1 (선고 19970507). 처분은 원고가 점유를 개시한 1966. 12. 24.을 취득시기로 보아 양도차익을 산정했고 원심은 민법 제247조 제1항(소급효)을 들어 이를 적법하다고 했다. 대법원은 취득시효 완성시가 취득시기이고 소급효 조항을 이유로 달리 볼 것이 아니라며 원심을 파기환송했다. 원고는 1966. 12. 24.부터 점유하여 20년이 경과했고 승소판결 확정 후 1990.  -/
def «96누525-1» : Facts := { date := 19970507, acquisition := some true, txn := some .adversePossession, reg := some 19901203, effect := some 19661224, taxDate := some 19661224, taxBasis := some .effect }

/-- 97누12754-1 (선고 19980227). 원심은 원고가 1990. 7. 29. 매매계약을 맺고 같은 날 계약금, 1990. 8. 29. 잔금을 수령했으므로 양도시기는 대금청산일 1990. 8. 29.이라고 판단했고, 대법원은 허가를 받으면 계약이 소급하여 유효가 되므로 양도시기는 대금청산일이라며 이를 지지하고 피고(세무서장)의 상고를 기각했다. 처분이 어느 날을 양도시기로 보았는지, 허가일·등기일 -/
def «97누12754-1» : Facts := { date := 19900829, txn := some .sale, contract := some 19900729, paid := some 19900829, nInst := some 1, payUnclear := some false }

/-- 97누13863-1 (선고 19990528). 원심은 조합이 취득한 토지의 가치상승 소득은 실질 귀속자인 조합원(원고)에게 과세해야 하므로 조합아파트 양도차익 계산에서 대지권 목적 토지의 취득가액은 주택조합이 그 토지를 조합 명의로 취득한 시기(1990. 11. 30. 취득·조합 명의 등기)를 기준으로 산정해야 한다고 판단했고, 대법원은 이를 옳다고 하여 원고 상고를 기각했다. 처분이 취득시기를 어느  -/
def «97누13863-1» : Facts := { date := 19950117, acquisition := some true, txn := some .other, contract := some 19900628, paid := some 19921116, reg := some 19911016, completion := some 19921120 }

/-- 99두165-1 (선고 19990622). 처분(1996. 8. 16.)은 소유권이전등기 접수일 1991. 12. 28.을 양도일로 보아 1991년 귀속 양도소득세를 부과했고, 원심은 매수인이 부담하기로 한 양도소득세 상당액도 대가여서 대금청산일이 불분명하거나 청산 전 등기한 경우라며 등기접수일을 양도시기로 보아 제척기간 내 처분이라고 했다. 대법원은 양도시기는 매수인이 지급하기로 한 매매대금을 청 -/
def «99두165-1» : Facts := { date := 19850531, txn := some .sale, contract := some 19850501, paid := some 19850531, balanceDue := some 19850531, reg := some 19911228, lastDue := some 19850531, taxDate := some 19911228, cutoff := some 19910101, nInst := some 1, payUnclear := some false, dueFixed := some true, taxBasis := some .registration, taxSide := some .onOrAfter }

theorem «80누303-1_fail» : calibrated «80누303-1» ≠ undetermined := by decide
theorem «83누78-1_ok» : calibrated «83누78-1» = unlawful := by decide
theorem «83누729-2_ok» : calibrated «83누729-2» = unlawful := by decide
theorem «83누447-1_ok» : calibrated «83누447-1» = unlawful := by decide
theorem «84누182-1_ok» : calibrated «84누182-1» = lawful := by decide
theorem «85누855-1_fail» : calibrated «85누855-1» ≠ unlawful := by decide
theorem «87누711-1_fail» : calibrated «87누711-1» ≠ lawful := by decide
theorem «89누4130-1_ok» : calibrated «89누4130-1» = lawful := by decide
theorem «89누4710-1_ok» : calibrated «89누4710-1» = unlawful := by decide
theorem «90누2109-1_ok» : calibrated «90누2109-1» = unlawful := by decide
theorem «90누2109-2_ok» : calibrated «90누2109-2» = unlawful := by decide
theorem «91누7439-2_fail» : calibrated «91누7439-2» ≠ unlawful := by decide
theorem «92누8194-1_fail» : calibrated «92누8194-1» ≠ unlawful := by decide
theorem «92누19651-1_fail» : calibrated «92누19651-1» ≠ lawful := by decide
theorem «94누14827-1_ok» : calibrated «94누14827-1» = unlawful := by decide
theorem «95누3527-1_fail» : calibrated «95누3527-1» ≠ lawful := by decide
theorem «95누3527-2_fail» : calibrated «95누3527-2» ≠ lawful := by decide
theorem «95누7475-1_ok» : calibrated «95누7475-1» = unlawful := by decide
theorem «96누16377-1_fail» : calibrated «96누16377-1» ≠ lawful := by decide
theorem «96누525-1_fail» : calibrated «96누525-1» ≠ unlawful := by decide
theorem «97누12754-1_fail» : calibrated «97누12754-1» ≠ unlawful := by decide
theorem «97누13863-1_fail» : calibrated «97누13863-1» ≠ lawful := by decide
theorem «99두165-1_ok» : calibrated «99두165-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «80누303-1_literal_fails» : literal «80누303-1» ≠ undetermined := by decide
theorem «83누78-1_literal» : literal «83누78-1» = unlawful := by decide
theorem «83누729-2_literal» : literal «83누729-2» = unlawful := by decide
theorem «83누447-1_literal» : literal «83누447-1» = unlawful := by decide
theorem «84누182-1_literal» : literal «84누182-1» = lawful := by decide
theorem «85누855-1_literal_fails» : literal «85누855-1» ≠ unlawful := by decide
theorem «87누711-1_literal_fails» : literal «87누711-1» ≠ lawful := by decide
theorem «89누4130-1_literal» : literal «89누4130-1» = lawful := by decide
theorem «89누4710-1_literal» : literal «89누4710-1» = unlawful := by decide
theorem «90누2109-1_literal» : literal «90누2109-1» = unlawful := by decide
theorem «90누2109-2_literal» : literal «90누2109-2» = unlawful := by decide
theorem «91누7439-2_literal_fails» : literal «91누7439-2» ≠ unlawful := by decide
theorem «92누8194-1_literal_fails» : literal «92누8194-1» ≠ unlawful := by decide
theorem «92누19651-1_literal_fails» : literal «92누19651-1» ≠ lawful := by decide
theorem «94누14827-1_literal» : literal «94누14827-1» = unlawful := by decide
theorem «95누3527-1_literal_fails» : literal «95누3527-1» ≠ lawful := by decide
theorem «95누3527-2_literal_fails» : literal «95누3527-2» ≠ lawful := by decide
theorem «95누7475-1_literal» : literal «95누7475-1» = unlawful := by decide
theorem «96누16377-1_literal_fails» : literal «96누16377-1» ≠ lawful := by decide
theorem «96누525-1_literal_fails» : literal «96누525-1» ≠ unlawful := by decide
theorem «97누12754-1_literal_fails» : literal «97누12754-1» ≠ unlawful := by decide
theorem «97누13863-1_literal_fails» : literal «97누13863-1» ≠ lawful := by decide
theorem «99두165-1_literal» : literal «99두165-1» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("80누303-1", «80누303-1», undetermined),
  ("83누78-1", «83누78-1», unlawful),
  ("83누729-2", «83누729-2», unlawful),
  ("83누447-1", «83누447-1», unlawful),
  ("84누182-1", «84누182-1», lawful),
  ("85누855-1", «85누855-1», unlawful),
  ("87누711-1", «87누711-1», lawful),
  ("89누4130-1", «89누4130-1», lawful),
  ("89누4710-1", «89누4710-1», unlawful),
  ("90누2109-1", «90누2109-1», unlawful),
  ("90누2109-2", «90누2109-2», unlawful),
  ("91누7439-2", «91누7439-2», unlawful),
  ("92누8194-1", «92누8194-1», unlawful),
  ("92누19651-1", «92누19651-1», lawful),
  ("94누14827-1", «94누14827-1», unlawful),
  ("95누3527-1", «95누3527-1», lawful),
  ("95누3527-2", «95누3527-2», lawful),
  ("95누7475-1", «95누7475-1», unlawful),
  ("96누16377-1", «96누16377-1», lawful),
  ("96누525-1", «96누525-1», unlawful),
  ("97누12754-1", «97누12754-1», unlawful),
  ("97누13863-1", «97누13863-1», lawful),
  ("99두165-1", «99두165-1», unlawful)
]

end VJK.PIT.TransferDate.Holdout

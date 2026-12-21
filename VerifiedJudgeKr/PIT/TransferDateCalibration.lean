import VerifiedJudgeKr.PIT.TransferDate

/-!
# 양도·취득의 시기 보정용 판례 (2000~2014년 선고)

`scripts/pit98/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.TransferDate.Calibration

open Verdict

/-- 98두9639-2 (선고 20000208). 계약금 외 대금을 3회 이상 나누어 받기로 했고, 계약일부터 매수인이 사용권을 가져 그 날 인도가 가능했으며, 그 다음날부터 약정 최종 부불금 지급일(1996. 4. 2.)까지 2년 이상이므로 연불조건부 양도라는 원심을 지지하였다. 1995년 매도인 사정으로 잔금 지급을 앞당긴 것은 지급방법의 변경일 뿐이다. 처분이 시기로 본 날짜는 판결문에 없고 연불조건 -/
def «98두9639-2» : Facts := { date := 19930803, txn := some .sale, contract := some 19930802, firstPart := some 19930803, paid := some 19950620, reg := some 19950602, delivery := some 19930802, lastDue := some 19960402, nInst := some 3, dueFixed := some true, taxBasis := some .firstPart }

/-- 98두7558-1 (선고 20000623). 발기설립 현물출자의 양도시기는 대금청산일에 상응하는 설립등기일(1990. 11. 7.)이다. 원심이 주식인수인 지위 취득일(1990. 10. 31.)로 본 것은 잘못이나, 피고가 적용한 개별공시지가는 1990. 9. 1. 이후 양도분부터 적용되므로 어느 날로 보아도 결론에 영향이 없어 상고를 기각하였다. -/
def «98두7558-1» : Facts := { date := 19901107, txn := some .corpContribution, contract := some 19900811, effect := some 19901107, cutoff := some 19900901, taxSide := some .onOrAfter }

/-- 98두5279-1 (선고 20001208). 정관에 따라 잔여재산을 귀속권리자인 원고에게 이전한 것은 채무의 이행이어서 청산인회 의결이 필요 없고 쌍방대리금지에도 반하지 않으므로, 토지의 취득시기를 원고 앞 소유권이전등기일로 보아 양도차익을 계산한 처분이 적법하다는 원심을 지지하였다. 날짜는 판결문에 없다. -/
def «98두5279-1» : Facts := { date := 20001208, acquisition := some true, txn := some .noConsideration, taxBasis := some .registration }

/-- 99두2550-1 (선고 20010327). 이미 위치와 경계가 특정된 토지를 일정 금액에 매수해 대금을 청산했다면 지번·지적이 확정되지 않아 사후 정산을 약정했어도 미확정 자산이 아니므로 취득시기는 대금청산일(1988. 11. 16.)이다. 지번·지적 확정일(1990. 6. 21.)로 본 원심을 파기환송하였다. 피고는 대금청산일을 취득시기로 보아 처분하였다. -/
def «99두2550-1» : Facts := { date := 19960813, acquisition := some true, txn := some .sale, contract := some 19861203, paid := some 19881116, reg := some 19910628, completion := some 19900621, taxDate := some 19881116, unfinished := some false, taxBasis := some .payment }

/-- 99두1731-4 (선고 20010615). 부당행위 해당 여부는 매매계약일을 기준으로 보지만 양도차익 계산의 기준시기는 취득·양도시기의 일반원칙에 따르므로, 잔금청산에 앞서 소유권이전등기를 마친 이 사건에서는 등기접수일(1989. 6. 28.)이 양도시기라는 원심을 지지하였다. 피고도 등기일 당시의 가액으로 과세하였다. -/
def «99두1731-4» : Facts := { date := 19890628, txn := some .sale, contract := some 19890422, balanceDue := some 19890630, reg := some 19890628, taxDate := some 19890628, regBeforePay := some true, taxBasis := some .registration }

/-- 2000두1263-1 (선고 20010713). 혼인일(1996. 5. 20.)부터 1년 이내 양도인지를 가리는 양도일에도 법 제98조·영 제162조가 그대로 적용되어 대금청산일(1997. 8. 2.)이 양도일이고, 재건축을 위해 주택이 철거된 날(1997. 1. 21.)을 양도일로 볼 수 없다. 철거일을 양도일로 보아 비과세라고 한 원심을 파기환송하였다. -/
def «2000두1263-1» : Facts := { date := 19970802, txn := some .sale, contract := some 19941224, paid := some 19970802, cutoff := some 19970521, taxSide := some .onOrAfter }

/-- 99두8268-2 (선고 20010727). 감면배제 해당 여부는 특별부가세에 준용되는 소득세법시행령 제162조의 양도시기(대금청산일 1995. 4. 6.)를 기준으로 일률적으로 판정한다. 취득(1993. 12. 27.) 후 1년 안에 매매예약과 대금 33.7% 수령이 있었다는 사정으로 1994. 12. 23.에 양도했다고 본 원심을 파기환송하였다. -/
def «99두8268-2» : Facts := { date := 19950406, txn := some .sale, firstPart := some 19941223, paid := some 19950406, cutoff := some 19941227, taxSide := some .onOrAfter }

/-- 99두4310-4 (선고 20011030). 법인세법에 취득시기 규정이 없어 소득세법 규정을 그대로 적용할 수는 없으나 유상승계취득의 취득시기는 원칙적으로 대금청산일이다. 대금 완납일이 1996. 5. 9.이므로 1991·1992 사업연도에는 비업무용 부동산이 아니라는 원심 결론을 지지하여 피고 상고를 기각하였다. 처분은 그 사업연도에 이미 취득한 것을 전제로 하였다. -/
def «99두4310-4» : Facts := { date := 20011030, acquisition := some true, txn := some .sale, paid := some 19960509, cutoff := some 19930101, taxSide := some .before }

/-- 2000두6282-1 (선고 20020412). 법률의 규정에 의한 소유권이전에도 법 제98조·영 제162조 제1항이 적용된다. 수용시기(1996. 11. 30.)에 소유권이 이전되었어도 양도시기는 영 제162조 제1항 제2호에 따라 등기접수일(1997. 1. 7.)이라는 원심을 지지하였다. 보상금은 1996. 11. 29. 공탁되었다가 이의재결로 증액되어 1997. 6. 2. 추가 공탁되었다. -/
def «2000두6282-1» : Facts := { date := 19970107, txn := some .expropriation, paid := some 19970602, regCause := some 19961130, reg := some 19970107, expStart := some 19961130, taxDate := some 19970107, taxBasis := some .registration }

/-- 2000두5852-2 (선고 20020423). 조합에 대한 현물출자는 양도이고 그 양도시기는 조합에 현물출자를 이행한 때이다. 양도시기를 동업계약 체결일(1991. 3. 9.)로 보아 부과제척기간이 지났다고 한 원심을 지지하여 피고 상고를 기각하였다. 처분이 어느 날을 양도시기로 보았는지는 판결문에 없다. -/
def «2000두5852-2» : Facts := { date := 19910309, txn := some .partnershipContribution, contract := some 19910309, effect := some 19910309 }

/-- 2001두2133-3 (선고 20021224). 유휴토지의 취득에는 사실상의 소유권 취득도 포함되므로 매매계약 후 대금이 모두 지급된 이상 농지매매증명을 받지 못해 등기를 못 했어도 대금청산일(1989. 4. 3.)에 취득했다는 원심을 지지하였다. 처분도 대금청산일을 취득일로 전제하였다. -/
def «2001두2133-3» : Facts := { date := 20021224, acquisition := some true, txn := some .sale, paid := some 19890403, taxDate := some 19890403, taxBasis := some .payment }

/-- 2001두4511-3 (선고 20030711). 1994년 중 분양대금이 청산되고 사용승낙까지 한 토지는 대금청산 당시 미완성 자산이 아니고, 원고가 도시기반시설 공사를 진행 중이라 하여 양도대상이 확정되지 않은 자산도 아니므로 양도시기는 대금청산이 이루어진 때이다. 기반시설 완공 후로 본 원심을 파기환송하였다. 처분은 대금이 청산된 1994 사업연도 귀속으로 과세하였다. -/
def «2001두4511-3» : Facts := { date := 20030711, txn := some .sale, unfinished := some false, taxBasis := some .payment }

/-- 2001두11144-1 (선고 20030722). 1993. 12. 31. 개정령 부칙 제3조에 따라 양도시기가 1994. 1. 1. 이후면 취득시기도 개정령으로 정하므로, 취득거래가 장기할부조건인지는 개정령 제108조(1년 이상)로 가려야 한다. 부칙 제5조를 들어 개정령 제108조를 적용하지 않고 취득시기를 대금청산일(1994. 8. 30.)로 단정한 원심을 파기환송하였다. 장기할부조건 해당 여부 자체 -/
def «2001두11144-1» : Facts := { date := 19950420, acquisition := some true, txn := some .sale, contract := some 19921214, firstPart := some 19930613, paid := some 19940830, lastDue := some 19940613, taxDate := some 19940830, cutoff := some 19940421, nInst := some 3, dueFixed := some true, taxBasis := some .payment, taxSide := some .onOrAfter }

/-- 2002두6422-1 (선고 20031114). 재산분할은 실질적으로 공유물분할이어서 유상양도가 아니고, 재산분할로 이전받은 부동산을 양도할 때 취득가액은 최초의 취득시를 기준으로 정하며 재산분할을 원인으로 한 소유권이전시를 기준으로 하지 않는다는 원심을 지지하였다. 날짜는 판결문에 없다. -/
def «2002두6422-1» : Facts := { date := 20031114, acquisition := some true, txn := some .propertyDivision, taxBasis := some .priorAcq }

/-- 2003두6924-1 (선고 20040409). 위치를 측량으로 특정하고 평수 증감에 따라 대금을 증감하기로 한 매매는 목적물이 확정되지 않은 경우이고 영 제162조는 취득시기에도 같이 적용된다(피고 상고 기각). 다만 목적물이 확정된 때(1995. 2. 13.)까지 대금이 청산되지 않았으면 대금청산일이 취득일인데, 일부 기각 판결이 확정된 1996. 2. 9.에야 기지급액 범위로 대금이 청산되었으므로  -/
def «2003두6924-1» : Facts := { date := 20040409, acquisition := some true, txn := some .sale, contract := some 19831117, firstPart := some 19831117, paid := some 19960209, completion := some 19950213, taxDate := some 19831117, unfinished := some true, taxBasis := some .contract }

/-- 2004두1520-2 (선고 20050513). 10% 세율 적용 요건인 중소기업 해당사업 영위 여부는 당해 주식의 대금청산일을 기준으로 판정하고, 양도시기(잔금청산일)인 1998. 6.경에는 건설업을 주된 사업으로 하는 중소기업이었다는 원심을 지지하여 피고 상고를 기각하였다. 대금청산일의 날짜와 처분이 본 기준일은 판결문에 없다. -/
def «2004두1520-2» : Facts := { date := 20050513, txn := some .sale, contract := some 19970324 }

/-- 2004두6914-1 (선고 20050513). 수용으로 인한 양도에도 영 제162조 제1항이 적용되어 양도시기는 대금청산일인 수용재결 보상금 공탁일(1998. 9. 28.)이고, 건물 보상금만 증액한 판결의 확정일(2004. 3. 26.)이 아니다. 처분이 정한 귀속연도가 실제와 달라 처분 전부를 취소한 원심을 지지하였다. 처분의 귀속연도는 판결문에 적혀 있지 않고 실제(1998년)와 다르다는 것만 나 -/
def «2004두6914-1» : Facts := { date := 19980928, txn := some .expropriation, paid := some 19980928, reg := some 19990211, expStart := some 19980930, cutoff := some 19990101, taxSide := some .onOrAfter }

/-- 2005두13148-1 (선고 20070615). 소득세법의 양도·취득시기 규정은 상속재산의 귀속을 정할 때에도 준용된다. 60개월 확정장기할부판매계약은 규칙 제78조 제3항의 장기할부조건에 해당하고 영 제162조 제1항 제3호에 따라 첫 회 할부금을 지급한 1996. 4. 9.에 취득했으므로 상속개시일(1997. 3. 9.) 현재 상속재산이라는 원심을 지지하였다. 최종 지급기일은 60개월을 계약일에 더해 -/
def «2005두13148-1» : Facts := { date := 19970309, acquisition := some true, txn := some .sale, contract := some 19960409, firstPart := some 19960409, lastDue := some 20010409, taxDate := some 19960409, cutoff := some 19970310, nInst := some 61, dueFixed := some true, taxBasis := some .firstPart, taxSide := some .before }

/-- 2007두146-2 (선고 20080529). 조합원공급분 주택은 자기가 건설하는 건축물과 실질적으로 같으므로 그 취득일은 사용승인 등을 받은 날이다. 원고는 2003. 11. 사용승인을 받은 뒤 2004. 4. 양도했으므로 감면대상인데, 양도 당시 소유권을 취득하지 못했다는 이유로 감면을 부정한 원심을 파기환송하였다. 사용승인일의 날짜(日)는 판결문에 없다. -/
def «2007두146-2» : Facts := { date := 20080529, acquisition := some true, txn := some .memberHousing }

/-- 2009두2733-1 (선고 20090528). 법률의 규정에 의하여 소유권을 취득하는 경매는 경락대금 완납일이 양도·취득시기이다. 재경매명령 취소결정으로 경락허가결정이 유효하게 되어 명의수탁자가 경락대금을 완납한 1991. 2. 8.경에 취득했다는 원심을 지지하였다. -/
def «2009두2733-1» : Facts := { date := 20090528, acquisition := some true, txn := some .auction, paid := some 19910208 }

/-- 2007두14107-1 (선고 20100211). 중도금 5회와 잔금을 1994. 10. 25.부터 1997. 4. 25.까지 나누어 받기로 한 매매이고, 매수인들의 1994. 6. 30.경부터의 사용·수익은 매매계약에 따른 것이어서 장기할부조건부 매매에 해당한다. 제1회 중도금 지급일(1994. 10. 25.)을 양도시기로 본 처분이 적법하다는 원심을 지지하였다. -/
def «2007두14107-1» : Facts := { date := 19941025, txn := some .sale, contract := some 19940425, firstPart := some 19941025, paid := some 19960905, balanceDue := some 19970425, delivery := some 19940630, lastDue := some 19970425, taxDate := some 19941025, nInst := some 6, dueFixed := some true, taxBasis := some .firstPart }

/-- 2010두15452-2 (선고 20101209). 유보금을 포함한 총 보상금(영업이익 보상 제외)이 건물 철거의 반대급부인 대금이고, 유보금을 수령해 총 보상금을 모두 받은 날 대금청산이 이루어졌으므로 양도시기는 유보금 수령일(원고 1은 2007. 9. 7., 원고 2는 2007. 8. 24.)이라는 원심을 지지하였다. 날짜는 원고 1 기준으로 적었다. -/
def «2010두15452-2» : Facts := { date := 20070907, txn := some .sale, paid := some 20070907 }

/-- 2008두5650-1 (선고 20110728). 법인세법에 교환 취득 자산의 취득시기 규정이 없어 소득세법 규정을 그대로 적용할 수는 없으나, 교환으로 취득하는 자산의 취득시기는 그 자산에 대한 실질적인 처분권을 취득한 때이다. 양도대가인 현금과 주권을 교부받은 2000. 7. 26.의 시가로 양도금액을 산정해야 하고 감액 합의일인 2000. 7. 25.이 아니라는 원심 결론을 지지하여 법인세 부분 피고 -/
def «2008두5650-1» : Facts := { date := 20000726, acquisition := some true, txn := some .exchange, contract := some 20000615, paid := some 20000726, delivery := some 20000726, effect := some 20000726, taxDate := some 20000725 }

/-- 2009두6537-1 (선고 20110908). 재건축조합원의 분양받을 권리는 주택 소유권을 취득할 때까지 부동산을 취득할 수 있는 권리이고, 소유권 취득에는 대가적 급부가 거의 전부 이행된 사실상 취득도 포함된다. 원고는 분양대금 잔금을 낸 2006. 11. 15.에 비로소 재건축아파트를 사실상 취득했으므로 2006. 9. 18. 다른 아파트 양도는 1세대 1주택 비과세 대상이다. 사용검사필증 교부일( -/
def «2009두6537-1» : Facts := { date := 20060918, acquisition := some true, txn := some .memberHousing, contract := some 20041028, paid := some 20061115, reg := some 20070112, completion := some 20060919, succession := some 20051129, cutoff := some 20060919, taxSide := some .before }

/-- 2010두22597-1 (선고 20120509). 법 제98조·영 제162조 제1항의 양도시기는 예외 없는 일반원칙이 아니고 소득의 실현 가능성이 상당히 높은 정도로 성숙·확정되었는지로 귀속시기를 판단한다. 보상금 채권의 귀속 다툼으로 공탁된 보상금에 관한 원고의 권리는 상대방 청구를 각하한 판결이 확정된 2010. 5. 13.에 성숙·확정되었으므로 양도시기는 공탁일(2004. 12. 2.)이 아니라 판결 -/
def «2010두22597-1» : Facts := { date := 20100513, txn := some .expropriation, paid := some 20041202, reg := some 20041216, suitFinal := some 20100513, taxDate := some 20041202, ownershipDispute := some true, taxBasis := some .payment }

/-- 2010두12033-1 (선고 20121213). 조합원 수분양권을 양수한 사람이 완공된 신축주택의 소유권을 취득해 양도하면 양도 자산은 신축주택이므로 보유기간은 신축주택의 취득일부터 양도일까지이다. 환지·조합원 특칙(영 제162조 제3항, 제166조 제5항)은 기존건물 소유자였던 원조합원에 관한 것이어서 양수인에게 미치지 않는다. 수분양권 양수일부터 기산해 달라는 경정청구를 거부한 처분이 적법하다는 원심 -/
def «2010두12033-1» : Facts := { date := 20121213, acquisition := some true, txn := some .sale, unfinished := some true, taxBasis := some .completion }

/-- 2013두2037-1 (선고 20140612). 장기할부조건은 계약 당시 사용수익일 등의 다음날부터 최종 할부금 지급기일까지 1년 이상임이 확정되어 있어야 하고, 지급이 늦어져 결과적으로 1년이 지났다고 해당하지 않는다. 잔금을 "사업승인 후 15일 내"로 정한 이 사건은 장기할부가 아니다. 또 미지급 잔금 2,000만 원은 대금이 모두 지급된 것으로 볼 만큼 적지 않아 양도시기는 잔금 지급일(2006. -/
def «2013두2037-1» : Facts := { date := 20061222, txn := some .sale, contract := some 19991210, firstPart := some 20000411, paid := some 20061222, delivery := some 20000427, taxDate := some 20061222, nInst := some 2, dueFixed := some false, taxBasis := some .payment }

theorem «98두9639-2_ok» : calibrated «98두9639-2» = lawful := by decide
theorem «98두7558-1_ok» : calibrated «98두7558-1» = lawful := by decide
theorem «98두5279-1_ok» : calibrated «98두5279-1» = lawful := by decide
theorem «99두2550-1_ok» : calibrated «99두2550-1» = lawful := by decide
theorem «99두1731-4_ok» : calibrated «99두1731-4» = lawful := by decide
theorem «2000두1263-1_ok» : calibrated «2000두1263-1» = lawful := by decide
theorem «99두8268-2_ok» : calibrated «99두8268-2» = lawful := by decide
theorem «99두4310-4_ok» : calibrated «99두4310-4» = unlawful := by decide
theorem «2000두6282-1_ok» : calibrated «2000두6282-1» = lawful := by decide
theorem «2000두5852-2_fail» : calibrated «2000두5852-2» ≠ unlawful := by decide
theorem «2001두2133-3_ok» : calibrated «2001두2133-3» = lawful := by decide
theorem «2001두4511-3_ok» : calibrated «2001두4511-3» = lawful := by decide
theorem «2001두11144-1_ok» : calibrated «2001두11144-1» = unlawful := by decide
theorem «2002두6422-1_ok» : calibrated «2002두6422-1» = lawful := by decide
theorem «2003두6924-1_ok» : calibrated «2003두6924-1» = unlawful := by decide
theorem «2004두1520-2_fail» : calibrated «2004두1520-2» ≠ unlawful := by decide
theorem «2004두6914-1_ok» : calibrated «2004두6914-1» = unlawful := by decide
theorem «2005두13148-1_ok» : calibrated «2005두13148-1» = lawful := by decide
theorem «2007두146-2_fail» : calibrated «2007두146-2» ≠ unlawful := by decide
theorem «2009두2733-1_fail» : calibrated «2009두2733-1» ≠ lawful := by decide
theorem «2007두14107-1_ok» : calibrated «2007두14107-1» = lawful := by decide
theorem «2010두15452-2_fail» : calibrated «2010두15452-2» ≠ lawful := by decide
theorem «2008두5650-1_ok» : calibrated «2008두5650-1» = unlawful := by decide
theorem «2009두6537-1_ok» : calibrated «2009두6537-1» = unlawful := by decide
theorem «2010두22597-1_ok» : calibrated «2010두22597-1» = unlawful := by decide
theorem «2010두12033-1_ok» : calibrated «2010두12033-1» = lawful := by decide
theorem «2013두2037-1_ok» : calibrated «2013두2037-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «98두9639-2_literal» : literal «98두9639-2» = lawful := by decide
theorem «98두7558-1_literal_fails» : literal «98두7558-1» ≠ lawful := by decide
theorem «98두5279-1_literal» : literal «98두5279-1» = lawful := by decide
theorem «99두2550-1_literal» : literal «99두2550-1» = lawful := by decide
theorem «99두1731-4_literal» : literal «99두1731-4» = lawful := by decide
theorem «2000두1263-1_literal» : literal «2000두1263-1» = lawful := by decide
theorem «99두8268-2_literal» : literal «99두8268-2» = lawful := by decide
theorem «99두4310-4_literal» : literal «99두4310-4» = unlawful := by decide
theorem «2000두6282-1_literal» : literal «2000두6282-1» = lawful := by decide
theorem «2000두5852-2_literal_fails» : literal «2000두5852-2» ≠ unlawful := by decide
theorem «2001두2133-3_literal» : literal «2001두2133-3» = lawful := by decide
theorem «2001두4511-3_literal» : literal «2001두4511-3» = lawful := by decide
theorem «2001두11144-1_literal» : literal «2001두11144-1» = unlawful := by decide
theorem «2002두6422-1_literal_fails» : literal «2002두6422-1» ≠ lawful := by decide
theorem «2003두6924-1_literal» : literal «2003두6924-1» = unlawful := by decide
theorem «2004두1520-2_literal_fails» : literal «2004두1520-2» ≠ unlawful := by decide
theorem «2004두6914-1_literal» : literal «2004두6914-1» = unlawful := by decide
theorem «2005두13148-1_literal» : literal «2005두13148-1» = lawful := by decide
theorem «2007두146-2_literal_fails» : literal «2007두146-2» ≠ unlawful := by decide
theorem «2009두2733-1_literal_fails» : literal «2009두2733-1» ≠ lawful := by decide
theorem «2007두14107-1_literal» : literal «2007두14107-1» = lawful := by decide
theorem «2010두15452-2_literal_fails» : literal «2010두15452-2» ≠ lawful := by decide
theorem «2008두5650-1_literal» : literal «2008두5650-1» = unlawful := by decide
theorem «2009두6537-1_literal» : literal «2009두6537-1» = unlawful := by decide
theorem «2010두22597-1_literal_fails» : literal «2010두22597-1» ≠ unlawful := by decide
theorem «2010두12033-1_literal» : literal «2010두12033-1» = lawful := by decide
theorem «2013두2037-1_literal_fails» : literal «2013두2037-1» ≠ lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("98두9639-2", «98두9639-2», lawful),
  ("98두7558-1", «98두7558-1», lawful),
  ("98두5279-1", «98두5279-1», lawful),
  ("99두2550-1", «99두2550-1», lawful),
  ("99두1731-4", «99두1731-4», lawful),
  ("2000두1263-1", «2000두1263-1», lawful),
  ("99두8268-2", «99두8268-2», lawful),
  ("99두4310-4", «99두4310-4», unlawful),
  ("2000두6282-1", «2000두6282-1», lawful),
  ("2000두5852-2", «2000두5852-2», unlawful),
  ("2001두2133-3", «2001두2133-3», lawful),
  ("2001두4511-3", «2001두4511-3», lawful),
  ("2001두11144-1", «2001두11144-1», unlawful),
  ("2002두6422-1", «2002두6422-1», lawful),
  ("2003두6924-1", «2003두6924-1», unlawful),
  ("2004두1520-2", «2004두1520-2», unlawful),
  ("2004두6914-1", «2004두6914-1», unlawful),
  ("2005두13148-1", «2005두13148-1», lawful),
  ("2007두146-2", «2007두146-2», unlawful),
  ("2009두2733-1", «2009두2733-1», lawful),
  ("2007두14107-1", «2007두14107-1», lawful),
  ("2010두15452-2", «2010두15452-2», lawful),
  ("2008두5650-1", «2008두5650-1», unlawful),
  ("2009두6537-1", «2009두6537-1», unlawful),
  ("2010두22597-1", «2010두22597-1», unlawful),
  ("2010두12033-1", «2010두12033-1», lawful),
  ("2013두2037-1", «2013두2037-1», lawful)
]

end VJK.PIT.TransferDate.Calibration

import VerifiedJudgeKr.Gift.Valuation

/-!
# 재산평가 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/inh60/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Gift.Valuation.Validation

open Verdict

/-- 2012두7905-2 (선고 20150212). 개별공시지가가 약 103억 원이고 감정가액도 이를 훨씬 웃돌며, 앞서 약 65억 원 매수 제의를 거절했고, 매수인이 망인의 채무를 부담하는 특약이 있었던 점에 비추어 30억 원은 정상 거래가액이 아니라고 보았다. 피고가 보충적 평가방법(개별공시지가 10,303,349,998원)으로 평가한 것을 적법하다고 본 원심을 지지했다. -/
def «2012두7905-2» : Facts := { date := 20050520, method := .supplementary, asset := some .land, armsLength := some false, marketExists := some false, supplementaryOk := some true }

/-- 2015두49986-1 (선고 20160923). 보험계약상 지위는 시가를 곧바로 산정할 수 없으므로 양립 불가능한 권리 중 가장 높은 가액(청약철회기간 내면 납입보험료, 경과 후면 해지환급금)으로 평가해야 한다. 납입보험료 전액으로 보아 처분 전부가 적법하다고 한 원심 판단에는 법리오해가 있으나, 1심이 이 기준으로 일부 취소했고 원심이 불이익변경금지로 항소를 기각했으므로 결과는 정당하다고 보았다. 피고 -/
def «2015두49986-1» : Facts := { date := 20120618, method := .other, asset := some .other, marketExists := some false }

/-- 2015두53046-1 (선고 20160928). 증여일은 2012. 7. 3.과 2012. 7. 19.(두 건)이며 모두 청약철회기간 경과 후다. 증여재산가액은 해지환급금 상당액(각 832,536,017원)으로 보아야 하는데, 납입보험료를 기준으로 처분이 전부 적법하다고 본 원심을 법리오해로 파기했다. -/
def «2015두53046-1» : Facts := { date := 20120703, method := .other, asset := some .other, marketExists := some false }

/-- 2015두51613-1 (선고 20161013). 증여 당시 청약철회기간이 지나지 않아 보험료 환급권의 가액은 납입보험료 전액이고, 정기금 수급권 평가액이 이보다 낮으므로 납입보험료로 평가한 처분이 적법하다고 본 원심을 지지했다. 상증세법 제34조 제1항은 적용되지 않는다고 보았다. -/
def «2015두51613-1» : Facts := { date := 20110110, method := .other, asset := some .other, marketExists := some false }

/-- 2015두59303-2 (선고 20161013). 증여재산가액은 약관상 해지환급금 상당액으로 보아야 하는데, 납입보험료 5억 원을 기준으로 처분이 적법하다고 본 원심을 파기했다. 환송 후 직권취소되고 남은 부분이 정당세액 범위 안인지 심리하라고 지적했다. -/
def «2015두59303-2» : Facts := { date := 20121025, method := .other, asset := some .other, marketExists := some false }

/-- 2016두39726-3 (선고 20161027). 구 상증세법 제41조의3 제1항 적용 시 제63조 제3항 괄호의 할증률 적용 제외 여부 판정 기준시점은 제60조 제1항 전단에도 불구하고 정산기준일(상장일부터 3월이 되는 2010. 9. 30.)이다. 이를 기준으로 할증률을 적용한 피고 처분을 적법하다고 본 원심을 지지했다(원고 상고 기각). -/
def «2016두39726-3» : Facts := { date := 20100930, method := .supplementary, asset := some .listedStock, supplementaryOk := some true }

/-- 2014두14228-1 (선고 20170203). 법인세 부당행위계산 부인 사건으로, 상증세법 보충적 평가방법을 준용한 주식 평가가 쟁점이다. VI가 유상감자 직전 완전자회사 CT를 청산하여 자산·부채를 승계했으므로 순손익가치(1주당 미화 83.51달러)로 평가할 수 없다. 외국 비상장주식에 보충적 평가방법을 적용하는 것이 부적당하지 않다는 증명도 피고가 하지 않아 처분이 위법하다. 원심 이유 설시는 다소 -/
def «2014두14228-1» : Facts := { date := 20030703, method := .supplementary, asset := some .unlistedStock, supplementaryOk := some false }

/-- 2014두7565-1 (선고 20170718). 망인이 이 사건 토지와 인접 임야를 2005. 8. 9. 47억 원, 2008. 4. 26. 32억 원에 매매하기로 약정한 적은 있다. 그러나 개별공시지가 기준 가액이 약 256억 원으로 훨씬 높고, 인접 임야의 수용보상금도 개별공시지가보다 높았다. 원심은 매매가액이 객관적 가치를 반영하지 않고 달리 시가 자료도 없다며 개별공시지가 평가를 적법하다고 보았고 -/
def «2014두7565-1» : Facts := { date := 20170718, method := .supplementary, asset := some .land, armsLength := some false, marketExists := some false, supplementaryOk := some true }

/-- 2016두46380-2 (선고 20190711). 발행가액 1주당 24,940원은 평가기준일 당시 객관적 교환가치를 반영했다고 볼 사정이 없어 시가가 아니다. 시행령 제54조 제4항에 따라 순자산가치만으로 평가할 근거도 없으므로, 제54조 제1항에 따라 순손익가치와 순자산가치로 평가(1주당 105,773원)한 처분이 적법하다는 원심을 수긍했다. -/
def «2016두46380-2» : Facts := { date := 20051228, method := .supplementary, asset := some .unlistedStock, marketExists := some false, supplementaryOk := some true }

/-- 2014두2331-3 (선고 20200429). 코스닥상장주식은 평가기준일 전후 각 2월간 증권업협회 기준가격의 평균액을 시가로 본다. 이 사건 주식은 불특정 다수인 사이에 자유로이 거래되어 당시 시가를 객관적 교환가격으로 볼 수 있다며, 시세조종으로 형성된 시가 기준은 위법하다는 원고 주장을 배척한 원심을 수긍했다. -/
def «2014두2331-3» : Facts := { date := 20200429, method := .supplementary, asset := some .listedStock, armsLength := some true, marketExists := some true, supplementaryOk := some true }

/-- 2016두43411-1 (선고 20200618). 양도소득세 부당행위계산 사건으로, 원고가 형에게 거래일 종가 65,500원에 상장주식을 양도했다. 전원합의체 다수의견(7:6)은 시행령 조항이 위임 범위 안에 있고 재산권·평등원칙을 침해하지 않는다고 보았다. 따라서 시가는 전후 2개월 종가 평균(64,178원)에 30% 할증한 금액이고, 이를 타당하다고 본 원심을 지지했다. 반대의견(6인)은 시행령 조항이 -/
def «2016두43411-1» : Facts := { date := 20111018, method := .supplementary, asset := some .listedStock, armsLength := some false, marketExists := some false, supplementaryOk := some true }

/-- 2016두63439-1 (선고 20210507). 양도소득세 부당행위계산 사건이다. 원고가 특수관계 법인에 코스닥 주식을 당일 종가 9,200원보다 낮은 8,800원에 양도했으므로 구 소득세법 시행령 제167조 제6항(법인세법상 시가 거래 시 적용 배제)이 적용되지 않는다. 따라서 전후 2개월 종가 평균 9,565원에 20%를 할증한 11,478원을 시가로 본 처분이 적법하다는 원심을 지지했다. -/
def «2016두63439-1» : Facts := { date := 20120524, method := .supplementary, asset := some .listedStock, armsLength := some false, marketExists := some false, supplementaryOk := some true }

/-- 2020두54265-1 (선고 20240412). 불공정합병에 따른 법인세 부당행위계산 사건이다. 입회보증금은 관련 규정에 따라 현재가치로 할인한 가액만 순자산가액 계산 시 부채로 차감할 수 있고 전액을 차감할 수는 없다고 본 원심을 수긍했다(이유 설시는 일부 부적절하다고 지적). -/
def «2020두54265-1» : Facts := { date := 20130630, method := .supplementary, asset := some .unlistedStock, supplementaryOk := some true }

/-- 2020두54265-2 (선고 20240412). 원감정가액 평균이 기준금액을 넘었는데, 과세관청은 평가기간 이후(2015. 11., 2018. 3.) 재감정을 의뢰하고 그 소급감정가액을 시가로 보았다. 원심은 평가심의위원회 자문을 거쳤다는 이유만으로 재감정 사유가 있다고 보았으나, 대법원은 감정목적·통모·조세회피 의사 등을 종합해 재감정 사유 존부를 심리해야 한다며 파기했다. -/
def «2020두54265-2» : Facts := { date := 20130630, method := .appraisal, asset := some .land, inPeriod := some false }

/-- 2021두36080-2 (선고 20240509). 소외 2 명의 주식은 소송 중인 권리이지만 관련 확인소송 판결로 피상속인 귀속이 확정되었으므로 상속개시 당시 시가를 기초로 평가할 수 있다. 비상장주식으로 시가 산정이 어려워 보충적 평가방법(1주당 631,970원)으로 평가한 것이 타당하다는 원심을 수긍했다. 원고들은 0원으로 신고했다. -/
def «2021두36080-2» : Facts := { date := 20150323, method := .supplementary, asset := some .unlistedStock, marketExists := some false, supplementaryOk := some true }

/-- 2021두36080-3 (선고 20240509). △△△ 주식 평가 시 □□□의 차입금 채무에 대한 연대보증채무를 부채로 반영해 순자산가액에서 차감할 수 없다고 본 원심을 수긍했다. 피고는 1주당 1,360원으로 평가했고 원고들은 0원으로 신고했다. -/
def «2021두36080-3» : Facts := { date := 20150323, method := .supplementary, asset := some .unlistedStock, supplementaryOk := some true }

/-- 2022두55606-1 (선고 20250213). '새로운 공동주택가격이 고시되기 전에는 직전의 공동주택가격'은 증여일 당시 이미 고시된 공동주택가격을 뜻한다. 증여일 후 새로 고시된 당해 연도 가격으로 유사 재산 요건((다)목 5% 차이)을 판단해야 한다는 원고 주장을 배척한 원심을 지지했다. -/
def «2022두55606-1» : Facts := { date := 20250213, method := .sale, asset := some .building, comparable := some true, marketExists := some true }

/-- 2025두34823-2 (선고 20260115). 2019. 5. 17. 제1차 담보신탁이 해지되고 토지·건물에 대한 제2차 담보신탁이 체결되었다. 그러나 제1차 계약의 수익권증서 발행금액 324억 원이 토지 가치를 반영한 것이므로, 구 상증세법 제66조 제4호 등에 따라 324억 원에 임대보증금 1억 원을 더한 325억 원을 시가로 보았다. 이에 따라 200억 원 양도를 저가양도로 본 원심을 지지했다.  -/
def «2025두34823-2» : Facts := { date := 20190517, method := .other, asset := some .land, armsLength := some false }

/-- 2025두35499-1 (선고 20260402). 시행령 제49조 제1항 각호는 시가의 예시이고, 단서는 평가기간 밖의 매매 등 가액을 시가로 볼 요건을 구체화·명확화한 것이어서 모법의 위임범위를 벗어나지 않는다. 증여 합의해제의 자유를 침해한다는 주장도 배척하고, 단서에 따른 처분이 적법하다는 원심을 지지했다. -/
def «2025두35499-1» : Facts := { date := 20260402, method := .appraisal, asset := some .building, inPeriod := some false, marketExists := some true }

/-- 2025두35499-2 (선고 20260402). 처분은 유사 주택 거래가액이 아니라 이 사건 감정가액 자체를 토대로 한 것이어서, 이와 전제를 달리하는 상고이유를 배척했다. -/
def «2025두35499-2» : Facts := { date := 20260402, method := .appraisal, asset := some .building }

/-- 2024두61780-1 (선고 20260430). 부과과세 세목에서 과세관청은 신고와 별도로 정당세액을 조사·결정해야 한다. 시행령 제49조 제1항 단서는 과세관청이 의뢰한 감정도 규율하므로, 그 요건을 갖춘 감정가액을 시가로 보아도 조세법률주의·조세평등주의에 위배되지 않는다. 이렇게 본 원심을 지지하고 원고 상고를 배척했다. -/
def «2024두61780-1» : Facts := { date := 20190409, method := .appraisal, asset := some .land, inPeriod := some false }

/-- 2024두61780-2 (선고 20260430). 개별공시지가 상승률과 지역 지가변동률의 변동폭에 비추어 가격변동의 특별한 사정이 없다고 볼 수 없으므로, 4개 감정가액 평균(11,549,988,450원)은 시가로 인정할 수 없다. 원심이 이 요건을 가격산정기준일까지만 따진 것은 잘못이지만 결론은 정당하다며 피고 상고를 배척했다. -/
def «2024두61780-2» : Facts := { date := 20190409, method := .appraisal, asset := some .land, inPeriod := some false, marketExists := some false }

/-- 2024두61780-3 (선고 20260430). 법원 감정은 시행령 제49조 제1항 요건에 구속되지 않는 증거조사이다. 원심이 피고 신청 감정 결과로 시가를 인정하고 정당세액을 산출해 처분 중 초과 부분만 위법하다고 본 판단을 수긍했다(원고 상고 기각). 원고는 보충적 평가액 7,434,058,500원으로 신고했다. -/
def «2024두61780-3» : Facts := { date := 20190409, method := .appraisal, asset := some .land, marketExists := some true }

/-- 2024두54348-1 (선고 20260508). 과세관청은 부과과세 세목의 정당세액을 조사·결정하기 위해 시행령 제49조 제1항 단서에 따라 감정을 의뢰할 수 있고, 이는 조세법률주의·조세평등주의에 위배되지 않는다는 원심을 지지했다(원고 상고 배척). 대상은 토지 지분과 지상 건물 지분이다. -/
def «2024두54348-1» : Facts := { date := 20190422, method := .appraisal, asset := some .other, inPeriod := some false }

/-- 2024두54348-3 (선고 20260508). 상속개시일과 가격산정기준일 사이에 가격변동의 특별한 사정이 없었다는 과세관청의 증명이 없으므로, 감정가액 평균 18,236,387,650원은 상속개시일 현재 객관적 교환가치를 반영하지 않아 처분이 위법하다는 원심을 수긍했다(피고 상고 배척). -/
def «2024두54348-3» : Facts := { date := 20190422, method := .appraisal, asset := some .other, inPeriod := some false, marketExists := some false }

/-- 2024두54348-4 (선고 20260508). 원심이 피고 신청 감정을 채택해 상속개시일(2019. 4. 22.) 기준 감정 결과로 시가를 인정하고, 처분 중 정당세액 초과 부분만 위법하다고 본 판단을 수긍했다. 원고들은 보충적 평가액 10,804,123,620원으로 신고했다. -/
def «2024두54348-4» : Facts := { date := 20190422, method := .appraisal, asset := some .other, marketExists := some true }

/-- 2024두31963-1 (선고 20260514). 개별공시지가 상승률, 증여일과 가격산정기준일 사이의 기간, 사실조회 결과 등에 비추어 가격변동의 특별한 사정이 없다고 볼 수 없으므로, 감정가액 평균 6,191,081,776원은 시가로 인정할 수 없다. 원심이 요건을 가격산정기준일까지만 따진 것은 잘못이지만 결론은 정당하다. 대상은 토지와 지상 7층 건물이고, 원고들은 보충적 평가액 3,951,882,41 -/
def «2024두31963-1» : Facts := { date := 20190729, method := .appraisal, asset := some .other, inPeriod := some false, marketExists := some false }

/-- 2025두30615-1 (선고 20260520). 평가심의위원회는 가격변동의 특별한 사정이 없다고 보아 매매가액 29.4억 원을 시가로 결정했다. 그러나 피고 제출 증거만으로는 상속개시일과 매매계약일 사이에 가격변동의 특별한 사정이 없었다고 인정할 수 없고, 매매가액이 상속개시일의 객관적 교환가치를 반영한다고 볼 수 없다. 따라서 처분이 위법하다는 원심을 수긍했다. 원고는 개별공시지가로 15.15억 원을  -/
def «2025두30615-1» : Facts := { date := 20191013, method := .sale, asset := some .land, inPeriod := some false, marketExists := some false }

/-- 2024두62509-1 (선고 20260625). 원심은 시행령 제49조 제4항의 유사재산 매매가액에는 같은 조 제1항 단서가 적용될 여지가 없다고 보았다. 대법원은 신고 후 기간에 해당하지 않더라도 평가기준일 전 2년 이내의 유사재산 매매가액은 평가심의위원회 심의를 거쳐 시가에 포함할 수 있다고 보아 원심의 법리오해를 인정했다. 처분이 적법한지는 환송심에서 판단하도록 남겨졌다. -/
def «2024두62509-1» : Facts := { date := 20211231, method := .sale, asset := some .building, inPeriod := some false }

/-- 2024두62509-2 (선고 20260625). 원심은 송파구 지가변동률 9.75%와 기준시가 약 9.66% 상승만을 근거로 가격변동의 특별한 사정이 없을 것이라는 요건이 충족되지 않았다고 보았다. 대법원은 일반적 가격변동을 고려하는 것 자체는 정당하다고 했다. 다만 공시가격 변동과 실제 가치 변동의 부합성 등 제반 사정을 종합해 심리해야 한다며 심리미진을 이유로 파기환송했다. -/
def «2024두62509-2» : Facts := { date := 20211231, method := .sale, asset := some .building, inPeriod := some false }

/-- 2022두67357-1 (선고 20260812). 부산진세무서장은 상속세 결정 때 보충적 평가방법으로 부동산(토지 지분, 토지, 주택)을 216,048,000원으로 정했다. 피고는 이 가액이 양도소득세 취득가액으로 의제된다며 원고의 소급감정가액 반영 경정청구를 거부했다. 대법원은 결정 가액이 객관성과 합리성을 갖춘 시가로 인정되는 경우에만 위 규정이 적용된다고 보았다. 216,048,000원은 제1심 감정 -/
def «2022두67357-1» : Facts := { date := 20190103, method := .supplementary, asset := some .other, marketExists := some true, supplementaryOk := some false }

/-- 2025두32147-1 (선고 20260812). 원고가 상속세를 신고하지 않자 피고는 토지(답 1,064㎡)를 보충적 평가방법으로 71,075,200원으로 평가하고 세액 0원으로 결정했다. 이후 피고는 이 가액이 양도소득세 취득가액으로 의제된다며 경정청구를 거부했다. 대법원은 위 규정이 결정 가액이 객관성과 합리성을 갖춘 경우에만 적용된다고 보았다. 따라서 원고는 그에 우선하는 상속개시 당시 시가를 주장 -/
def «2025두32147-1» : Facts := { date := 20141203, method := .supplementary, asset := some .land, marketExists := some true }

/-- 2025두32147-2 (선고 20260812). 원심은 정상적인 거래가액이 있으면 시가 산정이 어려운 경우가 아니어서 보충적 평가를 할 수 없다고 전제했다. 비교 대상 토지와 면적이 다소 달라도 면적이 가액 산정의 중요한 요인이 아니므로, 그 거래가액을 기준으로 한 가액을 취득가액으로 보아 처분 전부를 취소했다. 대법원은 유사재산 법리에 비추어 이를 수긍했다. -/
def «2025두32147-2» : Facts := { date := 20141203, method := .supplementary, asset := some .land, comparable := some true, marketExists := some true, supplementaryOk := some false }

theorem «2012두7905-2_ok» : calibrated «2012두7905-2» = lawful := by decide
theorem «2015두49986-1_ok» : calibrated «2015두49986-1» = unlawful := by decide
theorem «2015두53046-1_ok» : calibrated «2015두53046-1» = unlawful := by decide
theorem «2015두51613-1_fail» : calibrated «2015두51613-1» ≠ lawful := by decide
theorem «2015두59303-2_ok» : calibrated «2015두59303-2» = unlawful := by decide
theorem «2016두39726-3_ok» : calibrated «2016두39726-3» = lawful := by decide
theorem «2014두14228-1_ok» : calibrated «2014두14228-1» = unlawful := by decide
theorem «2014두7565-1_ok» : calibrated «2014두7565-1» = lawful := by decide
theorem «2016두46380-2_ok» : calibrated «2016두46380-2» = lawful := by decide
theorem «2014두2331-3_fail» : calibrated «2014두2331-3» ≠ lawful := by decide
theorem «2016두43411-1_ok» : calibrated «2016두43411-1» = lawful := by decide
theorem «2016두63439-1_ok» : calibrated «2016두63439-1» = lawful := by decide
theorem «2020두54265-1_ok» : calibrated «2020두54265-1» = lawful := by decide
theorem «2020두54265-2_fail» : calibrated «2020두54265-2» ≠ undetermined := by decide
theorem «2021두36080-2_ok» : calibrated «2021두36080-2» = lawful := by decide
theorem «2021두36080-3_ok» : calibrated «2021두36080-3» = lawful := by decide
theorem «2022두55606-1_ok» : calibrated «2022두55606-1» = lawful := by decide
theorem «2025두34823-2_ok» : calibrated «2025두34823-2» = lawful := by decide
theorem «2025두35499-1_ok» : calibrated «2025두35499-1» = lawful := by decide
theorem «2025두35499-2_ok» : calibrated «2025두35499-2» = lawful := by decide
theorem «2024두61780-1_ok» : calibrated «2024두61780-1» = lawful := by decide
theorem «2024두61780-2_ok» : calibrated «2024두61780-2» = unlawful := by decide
theorem «2024두61780-3_fail» : calibrated «2024두61780-3» ≠ unlawful := by decide
theorem «2024두54348-1_ok» : calibrated «2024두54348-1» = lawful := by decide
theorem «2024두54348-3_ok» : calibrated «2024두54348-3» = unlawful := by decide
theorem «2024두54348-4_fail» : calibrated «2024두54348-4» ≠ unlawful := by decide
theorem «2024두31963-1_ok» : calibrated «2024두31963-1» = unlawful := by decide
theorem «2025두30615-1_ok» : calibrated «2025두30615-1» = unlawful := by decide
theorem «2024두62509-1_fail» : calibrated «2024두62509-1» ≠ undetermined := by decide
theorem «2024두62509-2_fail» : calibrated «2024두62509-2» ≠ undetermined := by decide
theorem «2022두67357-1_ok» : calibrated «2022두67357-1» = unlawful := by decide
theorem «2025두32147-1_ok» : calibrated «2025두32147-1» = unlawful := by decide
theorem «2025두32147-2_ok» : calibrated «2025두32147-2» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2012두7905-2_literal» : literal «2012두7905-2» = lawful := by decide
theorem «2015두49986-1_literal» : literal «2015두49986-1» = unlawful := by decide
theorem «2015두53046-1_literal» : literal «2015두53046-1» = unlawful := by decide
theorem «2015두51613-1_literal_fails» : literal «2015두51613-1» ≠ lawful := by decide
theorem «2015두59303-2_literal» : literal «2015두59303-2» = unlawful := by decide
theorem «2016두39726-3_literal» : literal «2016두39726-3» = lawful := by decide
theorem «2014두14228-1_literal» : literal «2014두14228-1» = unlawful := by decide
theorem «2014두7565-1_literal» : literal «2014두7565-1» = lawful := by decide
theorem «2016두46380-2_literal» : literal «2016두46380-2» = lawful := by decide
theorem «2014두2331-3_literal_fails» : literal «2014두2331-3» ≠ lawful := by decide
theorem «2016두43411-1_literal» : literal «2016두43411-1» = lawful := by decide
theorem «2016두63439-1_literal» : literal «2016두63439-1» = lawful := by decide
theorem «2020두54265-1_literal» : literal «2020두54265-1» = lawful := by decide
theorem «2020두54265-2_literal_fails» : literal «2020두54265-2» ≠ undetermined := by decide
theorem «2021두36080-2_literal» : literal «2021두36080-2» = lawful := by decide
theorem «2021두36080-3_literal» : literal «2021두36080-3» = lawful := by decide
theorem «2022두55606-1_literal» : literal «2022두55606-1» = lawful := by decide
theorem «2025두34823-2_literal» : literal «2025두34823-2» = lawful := by decide
theorem «2025두35499-1_literal» : literal «2025두35499-1» = lawful := by decide
theorem «2025두35499-2_literal» : literal «2025두35499-2» = lawful := by decide
theorem «2024두61780-1_literal» : literal «2024두61780-1» = lawful := by decide
theorem «2024두61780-2_literal» : literal «2024두61780-2» = unlawful := by decide
theorem «2024두61780-3_literal_fails» : literal «2024두61780-3» ≠ unlawful := by decide
theorem «2024두54348-1_literal» : literal «2024두54348-1» = lawful := by decide
theorem «2024두54348-3_literal» : literal «2024두54348-3» = unlawful := by decide
theorem «2024두54348-4_literal_fails» : literal «2024두54348-4» ≠ unlawful := by decide
theorem «2024두31963-1_literal» : literal «2024두31963-1» = unlawful := by decide
theorem «2025두30615-1_literal» : literal «2025두30615-1» = unlawful := by decide
theorem «2024두62509-1_literal_fails» : literal «2024두62509-1» ≠ undetermined := by decide
theorem «2024두62509-2_literal_fails» : literal «2024두62509-2» ≠ undetermined := by decide
theorem «2022두67357-1_literal» : literal «2022두67357-1» = unlawful := by decide
theorem «2025두32147-1_literal» : literal «2025두32147-1» = unlawful := by decide
theorem «2025두32147-2_literal» : literal «2025두32147-2» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2012두7905-2", «2012두7905-2», lawful),
  ("2015두49986-1", «2015두49986-1», unlawful),
  ("2015두53046-1", «2015두53046-1», unlawful),
  ("2015두51613-1", «2015두51613-1», lawful),
  ("2015두59303-2", «2015두59303-2», unlawful),
  ("2016두39726-3", «2016두39726-3», lawful),
  ("2014두14228-1", «2014두14228-1», unlawful),
  ("2014두7565-1", «2014두7565-1», lawful),
  ("2016두46380-2", «2016두46380-2», lawful),
  ("2014두2331-3", «2014두2331-3», lawful),
  ("2016두43411-1", «2016두43411-1», lawful),
  ("2016두63439-1", «2016두63439-1», lawful),
  ("2020두54265-1", «2020두54265-1», lawful),
  ("2020두54265-2", «2020두54265-2», undetermined),
  ("2021두36080-2", «2021두36080-2», lawful),
  ("2021두36080-3", «2021두36080-3», lawful),
  ("2022두55606-1", «2022두55606-1», lawful),
  ("2025두34823-2", «2025두34823-2», lawful),
  ("2025두35499-1", «2025두35499-1», lawful),
  ("2025두35499-2", «2025두35499-2», lawful),
  ("2024두61780-1", «2024두61780-1», lawful),
  ("2024두61780-2", «2024두61780-2», unlawful),
  ("2024두61780-3", «2024두61780-3», unlawful),
  ("2024두54348-1", «2024두54348-1», lawful),
  ("2024두54348-3", «2024두54348-3», unlawful),
  ("2024두54348-4", «2024두54348-4», unlawful),
  ("2024두31963-1", «2024두31963-1», unlawful),
  ("2025두30615-1", «2025두30615-1», unlawful),
  ("2024두62509-1", «2024두62509-1», undetermined),
  ("2024두62509-2", «2024두62509-2», undetermined),
  ("2022두67357-1", «2022두67357-1», unlawful),
  ("2025두32147-1", «2025두32147-1», unlawful),
  ("2025두32147-2", «2025두32147-2», unlawful)
]

end VJK.Gift.Valuation.Validation

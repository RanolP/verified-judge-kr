import VerifiedJudgeKr.Gift.Valuation

/-!
# 재산평가 보정용 판례 (2000~2014년 선고)

`scripts/inh60/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Gift.Valuation.Calibration

open Verdict

/-- 98두16774-1 (선고 20000211). 과세관청이 원용한 감정가액(㎡당 333,000원)은 철거할 군용건물·입목·송전철탑 등이 있는데도 아파트 신축용 나지로 상정해 평가한 것이어서 객관적·합리적 평가로 볼 수 없고, 철거비 일부 가감으로 보완되지도 않는다. 달리 시가로 볼 자료가 없어 시가 산정이 어려운 경우이므로 구 법인세법시행규칙 제16조의2 유추로 구 상속세법시행령 제5조 제2항 제1호 ( -/
def «98두16774-1» : Facts := { date := 20000211, method := .appraisal, asset := some .land, marketExists := some false }

/-- 98두16774-2 (선고 20000211). 보충적 평가 시 증여 후 고시된 당해 연도(1995년, ㎡당 400,000원) 개별공시지가를 기준으로 해야 하는데, 원심은 1994년도 개별공시지가에 의해야 함을 전제로 처분을 위법하다고 했다. 정당한 평가액이 처분의 기초가 된 감정가액(㎡당 333,000원)을 상회하여 처분 세액이 정당세액을 넘지 않을 개연성이 있으므로 원심을 파기환송했다(방향상 처분 적 -/
def «98두16774-2» : Facts := { date := 20000211, method := .appraisal, asset := some .land, marketExists := some false }

/-- 99두2505-2 (선고 20000211). 원고는 1991. 2. 1. 주식매매계약 가격(주당 6,041원)과 액면 5,000원의 신주 인수가액을 시가라고 주장했으나, 원심은 매매계약 후 2년 이상 지나고 회사 수입금액이 크게 증가하여 증여 당시(1993. 6. 증자) 시가와 같다고 볼 수 없고 액면 발행가액을 시가로 삼을 수 없다고 했으며 대법원이 이를 지지했다. -/
def «99두2505-2» : Facts := { date := 20000211, method := .supplementary, asset := some .unlistedStock, marketExists := some false }

/-- 99두2505-3 (선고 20000211). 순손익액은 법인세법상 각 사업연도 소득금액을 기준으로 산출할 뿐 소득 발생경위(모회사와의 내부거래)나 배당 여부는 고려하지 않는다는 원심 판단을 지지했다. -/
def «99두2505-3» : Facts := { date := 20000211, method := .supplementary, asset := some .unlistedStock, marketExists := some false, supplementaryOk := some true }

/-- 98두13942-1 (선고 20000324). 과세관청이 기초로 삼은 근저당 설정 당시 감정평가(태평양 감정평가법인)는 토지를 공장용지로 보아 용도지역이 다른 표준지를 선정하고 표준지를 특정하지도 않아 관계 법령의 감정평가 기준에 따르지 않은 것으로 합리성·적정성이 없다. 반면 원심 감정(경일 감정평가법인)은 용도지역·지목이 동일한 표준지를 선정하고 형질변경허가를 개별요인으로 참작한 적정한 감정이므로, -/
def «98두13942-1» : Facts := { date := 20000324, method := .appraisal, asset := some .unlistedStock, marketExists := some true }

/-- 97누1679-1 (선고 20000623). 상속인들이 이자부담·가압류 등으로 1993. 12. 27. 부동산(토지·건물)을 12억 원에 긴급 매도했으나, 이는 공시지가·과세시가표준액 기준 가액(16억여 원)과 매도 직후 감정가액(24억여 원)에도 훨씬 못 미쳐 정상적 거래에 의한 객관적 교환가격이 아니다. 따라서 구 상속세법 제9조 제4항, 시행령 제5조의2 제3호의 보충적 평가방법에 따라 근저당권 -/
def «97누1679-1» : Facts := { date := 19931108, method := .supplementary, asset := some .other, armsLength := some false, marketExists := some false }

/-- 2000두1287-2 (선고 20000728). 상속개시 후 1990. 6. 21. 제3자 간 고려서적 주식 6,200주 매매가격(1주당 25,000원)은 당사자 관계, 거래 시기·경위, 상속개시일에 근접한 금융기관 평가가액(27,704원)과의 근접성 등에 비추어 정상적 거래의 실례이므로 이를 시가로 본 원심을 지지했다. 과세관청이 보충적 평가방법을 썼다는 점은 판시 법리와 피고 상고로부터 추단되며 판결 -/
def «2000두1287-2» : Facts := { date := 19891225, method := .supplementary, asset := some .unlistedStock, armsLength := some true, marketExists := some true }

/-- 99두2277-1 (선고 20010119). 원심은 시행령 제5조 제8항이 모법의 시가주의 위임 한계를 넘어 무효라 보고 1995년도 개별공시지가로 평가한 처분 중 1996년도 개별공시지가 기준 정당세액 초과 부분을 취소했다. 대법원은 위 규정이 법적 안정성과 예측가능성을 위한 것으로 시가주의에 반하지 않고, 납세자는 시가를 입증하여 시가에 따른 세액을 낼 수 있으므로 유효하다며 원심을 파기환송했다( -/
def «99두2277-1» : Facts := { date := 19960515, method := .supplementary, asset := some .land, supplementaryOk := some true }

/-- 2000두5098-1 (선고 20010821). 원고들은 상속세 신고 목적으로 1997. 10. 9. 대화감정법인에서 받은 감정가액을 시가로 신고했고 피고는 보충적 평가방법으로 과세했다. 원심은 시행령 제49조 제1항 제2호의 요건(2 이상 감정기관, 상속세 납부 외 목적)에 맞지 않는다는 이유만으로 감정가액을 배척했으나, 대법원은 위 각 호는 예시에 불과하고 공신력 있는 감정기관의 감정가액도 시가가 될 -/
def «2000두5098-1» : Facts := { date := 20010821, method := .supplementary, asset := some .land }

/-- 2000두5098-2 (선고 20010821). 건물 4층 부분이 문화시설이 아닌 점포시설이라고 본 원심 판단을 지지하여 용도지수 적용에 관한 법리오해 주장을 배척했다. -/
def «2000두5098-2» : Facts := { date := 20010821, method := .supplementary, asset := some .building, supplementaryOk := some true }

/-- 99두8459-1 (선고 20010821). 원심은 주식 자체에 질권 등이 설정되지 않았으므로 담보제공재산 평가방법을 적용해 토지를 한국감정원 감정가액(1994. 1. 17. 대출용 감정)으로 평가한 것이 위법하다고 했다. 대법원은 구 시행령 제5조 제6항 제1호 (다)목상 순자산가액 평가는 공신력 있는 감정기관의 시가감정에 의할 수 있으므로, 그 감정이 객관적·합리적 시가감정에 해당하는지 심리했어야 -/
def «99두8459-1» : Facts := { date := 20010821, method := .supplementary, asset := some .unlistedStock }

/-- 99두8459-2 (선고 20010821). 1993년 토지 처분이익(353억여 원)으로 순손익이 급증했으나 영 소정의 추정이익 자료가 없으므로 최근 3년간 순손익 가중평균액으로 1주당 수익가치를 산정하고 영 제5조 제5항 산식으로 영업권을 평가한 피고 처분은 적법하다. 단순평균 시절 판례(85누590)를 원용해 위법하다고 본 원심을 배척했다. -/
def «99두8459-2» : Facts := { date := 20010821, method := .supplementary, asset := some .unlistedStock, supplementaryOk := some true }

/-- 2000두406-1 (선고 20010914). 부동산은 1990. 10. 24. 취득 후 5년여 매도된 바 없고 1996년 일부 협의수용되었을 뿐 증여 직전·직후의 거래가액이나 공신력 있는 감정가액, 개별요인 차이 없는 인근토지 매매실례도 없어 시가를 산정하기 어려운 때에 해당하므로, 증여 당시 개별공시지가로 평가한 처분이 적법하다는 원심을 지지했다. -/
def «2000두406-1» : Facts := { date := 20010914, method := .supplementary, asset := some .land, marketExists := some false, supplementaryOk := some true }

/-- 99두4860-1 (선고 20011030). 위 규정들은 시가주의를 보충하여 시가에 근접한 가액을 산정하려는 것이고 납세자가 감정가액이 시가보다 크다는 것을 입증하면 시가가 적용되므로 위헌이거나 모법 위임한계를 벗어난 것이 아니며, 상속세기본통칙 39…9, 60…9는 근저당 감정가액 평가에 유추적용되지 않는다는 원심을 지지했다. 감정인이 지가공시법상 감정평가업자라는 원심 사실인정도 지지했다. -/
def «99두4860-1» : Facts := { date := 20011030, method := .appraisal, asset := some .other }

/-- 99두4860-2 (선고 20011030). ○○동·□□동·안양 소재 근저당 부동산(토지·건물)의 근저당 설정 시 감정가액이 상속개시 당시 시가보다 크게 평가되었다고 볼 수 없으므로 보충적 평가액보다 큰 위 감정가액에 의해야 한다는 원심 결론을 지지했다. □□동 부동산은 1993. 9. 14.자 감정가액에서 망인 소유 아닌 토지 9㎡ 가액을 뺀 금액으로 본 원심도 지지했다. -/
def «99두4860-2» : Facts := { date := 20011030, method := .appraisal, asset := some .other }

/-- 99두4860-3 (선고 20011030). 고양시 소재 각 도로는 특정인만 이용하여 불특정 다수인의 통행에 공용된 것이 아니라는 원심 판단은 지지했다. 그러나 피고가 소송 중 동아감정평가법인의 소급감정가액을 시가로 보아 1998. 8. 5. 처분했으므로 원심은 먼저 그 감정가액이 시가에 해당하는지 판단했어야 하는데, 이를 판단하지 않고 바로 보충적 평가방법을 적용한 것은 법리오해라며 파기했다. -/
def «99두4860-3» : Facts := { date := 20011030, method := .appraisal, asset := some .land }

/-- 2000두10489-1 (선고 20020125). 제66조는 법문상 상속재산에 관한 규정이고 증여재산에 준용하는 규정이 없으므로 이를 증여재산에 적용하는 것은 허용되지 않는 확장·유추해석이라는 원심을 지지하여 피고의 상고를 기각했다. 과세관청이 제66조 방식으로 증여재산을 평가했다는 점은 쟁점 구조에서 추단된다. -/
def «2000두10489-1» : Facts := { date := 20020125, method := .other, supplementaryOk := some false }

/-- 2000두7766-1 (선고 20020412). 상속된 개인업체 중 협성기계의 영업권(정수)만 상속재산에 포함하고 노원주유소의 부수 영업권은 없는 것으로 본 처분이 정당하다는 원심을 지지했다. 부수 영업권은 채무와 같은 개념이 아니어서 공제·통산할 수 없다. -/
def «2000두7766-1» : Facts := { date := 20020412, method := .supplementary, asset := some .other, supplementaryOk := some true }

/-- 2000두5180-1 (선고 20020514). 공제할 '법인세 등 세액'은 상속개시일까지 이미 부과되었거나 부과될 것이 확정적인 법인세 등을 의미하는데, 자산 평가차익에 대한 장래 법인세나 청산소득 법인세는 확정적이지 않으므로 부채로 공제할 수 없다는 원심을 지지했다. -/
def «2000두5180-1» : Facts := { date := 20020514, method := .supplementary, asset := some .unlistedStock, supplementaryOk := some true }

/-- 2000두6244-1 (선고 20020628). 상속토지(답 520㎡, 1992. 12. 30. 환지예정지 230㎡ 지정)는 시가 산정이 어렵고 개별공시지가도 없으므로 구 시행규칙 제5조 제11항에 따라 인근 토지 개별공시지가 기준 ㎡당 110,000원에 환지예정지 면적이 아닌 종전 토지 면적 520㎡를 곱한 57,200,000원이 평가가액이라는 원심을 지지했다. 피고가 시가라고 주장한 원심 감정은 같은 -/
def «2000두6244-1» : Facts := { date := 19930910, method := .supplementary, asset := some .land, marketExists := some false, supplementaryOk := some true }

/-- 2000두2976-3 (선고 20021206). 피고는 1990. 12. 13. 피상속인과 소외 4 간 매매가격(㎡당 73,126원)을 시가로 주장했다. 이후 1993. 4. 28. 전매(㎡당 78,653원), 1997. 8. 12. 합의(㎡당 77,040원) 단가가 큰 차이 없고, 개별공시지가 평가액은 매매가격의 41%에 불과하며 시가 하락이나 토지상황 변화의 특별한 사정이 없어 가격 변동이 없었다고  -/
def «2000두2976-3» : Facts := { date := 19940815, method := .sale, asset := some .land, armsLength := some true, marketExists := some true }

/-- 2001두6906-1 (선고 20030211). 원고 2가 특수관계인 원고 1에게 감정가액의 68%로 부동산을 양도한 거래가액은 정상적 거래에 의한 객관적 교환가격이 아니어서 시가가 아니고, 피고들이 시가로 삼은 감정가액은 공신력 있는 감정기관이 합리적으로 평가한 것이므로 이를 기준으로 현저히 저렴한지 가려야 한다는 원심을 지지했다. 시행령 제41조 제1항의 보충적 평가액 70% 기준은 시가를 산정할 수 -/
def «2001두6906-1» : Facts := { date := 20030211, method := .appraisal, asset := some .other, marketExists := some true }

/-- 2001두8292-1 (선고 20030211). 구 시행령 제5조 제6항 제1호 (사)목의 10% 가산은 지배주주 주식이 거래현실상 높게 평가되는 점을 반영한 것으로 실제 경영권 이전 여부에 따라 달라지지 않는다는 원심을 지지했다. -/
def «2001두8292-1» : Facts := { date := 20030211, method := .supplementary, asset := some .unlistedStock, supplementaryOk := some true }

/-- 2001두8292-2 (선고 20030211). 소외 1이 1994. 12. 29. 특수관계 없는 소외 2로부터 주식 1,700주를 주당 250,000원에 매수했으나, 이는 이 사건 주식거래일로부터 2년 전의 단 1회 거래에 불과하여 시가로 볼 수 없다는 원심을 지지했다. -/
def «2001두8292-2» : Facts := { date := 20030211, method := .supplementary, asset := some .unlistedStock, marketExists := some false }

/-- 2001두6029-3 (선고 20030530). 원고들은 ○○동 부동산의 한국감정원 감정가격을 시가로 주장했으나, 가격시점이 사망일로부터 약 7개월 20일 경과한 1995. 8. 20.이고, 비교한 인근 유사표준지의 특정·유사성 기재가 없으며, 금융기관 담보제공 목적의 감정이어서 적정한 교환가치를 반영한 시가로 볼 수 없다는 원심을 지지했다(개별공시지가 평가 유지). -/
def «2001두6029-3» : Facts := { date := 20030530, method := .supplementary, asset := some .land, marketExists := some false }

/-- 2001두10110-1 (선고 20030819). 원심은 임대보증금 없는 임대료는 '담보하는 채권액'이 아니고 정기예금이자율 기준 월세전환율(10%)이 근거 없다는 등의 이유로 위 규정을 무효라 했다. 대법원은 구 상속세법 제9조 제4항 제4호가 임대보증금과 임대료를 기준으로 평가하도록 위임한 것이고, 정기예금이자율 외 객관적 기준을 상정하기 어려우며, 평가액이 시가를 초과함을 납세자가 입증하면 실제 시가 -/
def «2001두10110-1» : Facts := { date := 20030819, method := .other, asset := some .other }

/-- 2001두10677-1 (선고 20030902). 원심은 위 조항이 법률상 위임 없이 '개별공시지가'를 한정하고, 시행령 제49조 제1항 요건을 못 갖춘 소급감정은 시가가 아니어서 시가주의에 위배될 소지가 크다며 무효라 했다. 대법원은 위 조항이 법적 안정성·예측가능성을 위한 것으로 모법 범위 내에서 산정방법을 구체화한 것이고, 시행령 제49조 제1항은 예시에 불과해 납세자가 시가를 소급 입증할 수 있으므 -/
def «2001두10677-1» : Facts := { date := 20030902, method := .supplementary, asset := some .land, supplementaryOk := some true }

/-- 2002두9667-1 (선고 20031010). 피고들은 명의신탁 주식의 1997. 7. 8. 증자분에 대해 시가 산정이 어렵다며 시행령 제54조 제1항 산식으로 1주당 가액을 산정했다. 원심은 제56조 제2항이 유상증자 주식수를 반영하지 않아 무효이고 평가기준일 현재 발행주식총수를 써야 한다고 했으나, 대법원은 순손익 실현에 기여하지 않은 신주를 제외해도 실질과세·시가주의에 위배되지 않고 평가기준일 주 -/
def «2002두9667-1» : Facts := { date := 19970708, method := .supplementary, asset := some .unlistedStock, marketExists := some false, supplementaryOk := some true }

/-- 2003두4249-1 (선고 20031128). 소외 3이 1998. 12. 31.경 결손법인 소외 1 회사·소외 2 회사에 대한 채권을 포기하자 피고들은 채무면제액을 총발행주식수로 나누어 원고들 주식수를 곱하는 방법으로 의제이익을 산정했다. 대법원은 '증가된 1주당 가액'은 거래 전후 주식가액을 시가 또는 비상장주식 보충적 평가방법으로 비교하여 산정해야 하고 전후 모두 부수이면 증가된 가액이 없다고 보 -/
def «2003두4249-1» : Facts := { date := 19981231, method := .other, asset := some .unlistedStock, supplementaryOk := some false }

/-- 2002두10377-1 (선고 20040312). 원고가 신고한 2개 감정평가법인 감정평균액은 객관적·합리적 평가가 아니라고 보았으나, 중앙감정평가법인이 2001. 10. 25. 1998. 12. 30. 기준으로 한 소급감정은 적정한 비교표준지 선정과 시세 하락 반영 등으로 시가로 볼 수 있다. 따라서 보충적 평가방법에 의한 제1부과처분 중 그 감정결과에 따른 정당세액 초과 부분을 취소한 원심을 지지하고  -/
def «2002두10377-1» : Facts := { date := 19981228, method := .supplementary, asset := some .land, marketExists := some true }

/-- 2002두9322-2 (선고 20040722). 상속재산인 펜타컴퓨터 비상장주식을 평가하면서 펜타컴퓨터가 전액 출자한 펜타시스템의 주식을 (다)목에 따라 평가할 때 펜타시스템의 영업권을 포함해 순자산가액을 계산한 것이 정당하다는 원심을 지지했다. 다른 법인 주식 10% 초과 보유 시에는 (아)목의 반대해석상 (다)목 보충적 평가가 적용된다. -/
def «2002두9322-2» : Facts := { date := 20040722, method := .supplementary, asset := some .unlistedStock, supplementaryOk := some true }

/-- 2003두1073-1 (선고 20041015). 피고가 흥농종묘 비상장주식 298,801주의 시가로 본 양도가액에는 경영권 이전 대가가 포함되어 있어 시가로 볼 수 없으므로, 시행령 제54조 제1항 보충적 평가방법으로 정당세액을 산출해 초과 부분을 위법하다고 한 원심을 지지했다. -/
def «2003두1073-1» : Facts := { date := 19980326, method := .sale, asset := some .unlistedStock, armsLength := some false, marketExists := some false }

/-- 2003두1073-2 (선고 20041015). 피고는 회사 부동산의 한국감정원 감정가액으로 순자산가액을 산정해야 한다고 주장했으나, 그 감정은 상속개시일(1998. 3. 26.)보다 3년 이상 전인 1995. 3. 3.과 1년 8개월 이상 전인 1996. 7. 2. 기준이고, 외환위기로 부동산 가격이 폭락한 시기이며, 은행 담보제공용으로 높게 평가될 가능성이 있어 객관적·합리적 시가감정으로 보기 어렵다 -/
def «2003두1073-2» : Facts := { date := 19980326, method := .appraisal, asset := some .unlistedStock, marketExists := some false }

/-- 2003두5723-2 (선고 20041015). 평가기준일 전 3월 내 매매인 1999. 12. 18. 거래(주당 40,511원)는 경영권을 수반한 거래이고, 1999. 12. 5.(19,000원)·12. 21.(26,000원) 거래는 짧은 기간 큰 변동을 보이고 1998. 1. 10. 주당 168,634원 거래례도 있어 정상적 거래가격으로 보기 어렵다. 모두 소외 1이 경영권 확보를 위해 체결한 거래로 -/
def «2003두5723-2» : Facts := { date := 19991226, method := .supplementary, asset := some .unlistedStock, inPeriod := some true, armsLength := some false, marketExists := some false }

/-- 2003두4447-1 (선고 20041126). 피고는 1994. 2. 7. 특수관계자 간 매매가(주당 7,000원)를 근거로 조흥증권 주식의 시가를 7,000원으로 보고 원고의 1994. 12. 6. 주당 9,000원 양도를 고가양도로 과세했다. 대법원은 근접한 1995. 3. 20. 특수관계 없는 자 간 주당 7,500원 거래 등에 비추어 시가가 적어도 약 6,923원 이상이므로 '현저히 높은 가액' -/
def «2003두4447-1» : Facts := { date := 19941206, method := .sale, asset := some .unlistedStock, armsLength := some false, marketExists := some true }

/-- 2003두6153-1 (선고 20050526). 상속개시 당시 소외 회사가 취득세부과처분취소소송 중이었고 상속세 부과처분 전에 취소판결이 확정되어 취득세를 환급받았으므로, 순자산가액 평가 시 확정된 취득세환급금을 포함해야 한다는 원심을 지지했다. -/
def «2003두6153-1» : Facts := { date := 20050526, method := .supplementary, asset := some .unlistedStock, supplementaryOk := some true }

/-- 2003두13298-1 (선고 20050527). 회수불가능 채권은 재산적 가치가 없어 과세대상이 될 수 없으므로 위 단서는 당연한 이치를 명문화한 것이고, 회수불능 범위를 구체적으로 정하지 않았다고 무효가 아니라는 원심을 지지했다. -/
def «2003두13298-1» : Facts := { date := 20050527, method := .supplementary, asset := some .other, supplementaryOk := some true }

/-- 2003두13298-2 (선고 20050527). 원심은 회수불능 입증이 부족하다며 상속채권을 상속재산가액에 포함했다. 대법원은 어음발행인의 무실적·부도(1998. 7. 31.), 채무자들의 구속·금융거래정지·국세 결손처분, 재산의 선순위 담보·가등기 등에 비추어 채권 전부 또는 상당 부분이 상속개시 당시 회수불가능했던 것으로 보이므로, 그 범위를 구체적으로 심리하여 회수불능 부분을 제외했어야 한다며 파기 -/
def «2003두13298-2» : Facts := { date := 20050527, method := .supplementary, asset := some .other, supplementaryOk := some false }

/-- 2003두8838-2 (선고 20050623). 장외등록법인 주식이 1996. 1.~1997. 1. 매월 1회 100주 정도만 규칙적으로 거래되었고, 순자산·순손익가치 기초 1주당 가액(119,545원)에 비해 거래가격(15,000~20,000원)이 현저히 낮아 정상적 거래로 볼 수 없어 시가로 인정하기 어렵다는 원심을 지지했다. 과세관청은 보충적 방법(순자산가치·순손익가치)으로 평가한 것으로 판결 취지 -/
def «2003두8838-2» : Facts := { date := 19961202, method := .supplementary, asset := some .listedStock, armsLength := some false, marketExists := some false }

/-- 2003두8838-3 (선고 20050623). 증권업협회가 매매거래 정지나 투자유의종목으로 지정·고시한 주식은 기준가격이 없거나 정상가격으로 보기 어려워 기준가격 적용 배제가 합리적이므로 위 시행규칙은 유효하다. 소외 회사 주식이 증여의제일 직전 달인 1996. 11. 거래실적이 없어 투자유의종목으로 지정·고시되었으므로 증권업협회기준가격으로 평가할 수 없다는 원심을 지지했다. -/
def «2003두8838-3» : Facts := { date := 19961202, method := .supplementary, asset := some .listedStock, marketExists := some false, supplementaryOk := some true }

/-- 2003두8838-4 (선고 20050623). 공신력 있는 감정기관의 감정가액은 평가시점이 1997. 1. 1.로 평가기준일(합병등기일 1996. 12. 2.)보다 1개월 정도 뒤이나 간격이 짧고 자산재평가 목적이었으며 급격한 지가상승 사정이 없어 평가기준일 당시 가액을 적정하게 반영하므로, 피고가 이를 기초로 순자산가액을 산정한 것은 정당하다는 원심을 지지했다. -/
def «2003두8838-4» : Facts := { date := 19961202, method := .appraisal, asset := some .listedStock, marketExists := some true, supplementaryOk := some true }

/-- 2004두2356-1 (선고 20050930). 원고들이 신고 근거로 삼은 한국감정원 감정은 가격시점이 상속개시일이 아닌 1999. 6. 9.이고 개별요인 격차율(70/100)을 추상적으로 적용했으나, 제1심 촉탁 대한감정평가법인 감정은 상속개시일(1999. 2. 7.) 기준으로 개별요인을 세분하여 비교했으므로 이를 시가로 본 원심 판단을 지지했다. 그 시가에 의한 정당한 본세액보다 처분의 본세 결정세액 -/
def «2004두2356-1» : Facts := { date := 19990207, method := .supplementary, asset := some .land, marketExists := some true }

/-- 2004두2356-2 (선고 20050930). 주차시설의 철판난간은 외벽이 아니라 추락방지 보호장치이고 큰 기술적 어려움 없이 분리·해체가 가능하여 토지 정착물로 보기 어려우므로 구축물로 보아 보충적 평가방법으로 평가한 것이 적법하다는 원심을 지지했다. -/
def «2004두2356-2» : Facts := { date := 19990207, method := .supplementary, asset := some .other, supplementaryOk := some true }

/-- 2005두15144-1 (선고 20060323). 양도소득세 취득가액 산정 사건이다. 피고는 상속 취득주식에 실지거래가액이 없다고 보아 기준시가 환산가액(1주당 3,954원)을 취득가액으로 하였고 원심은 이를 적법하다고 보았다. 대법원은 협회등록주식은 상증법 제63조 제1항 제1호 (가)목 평가액을 취득 당시 시가로 볼 수 있으므로 원고들의 신고가 정당하고 원심은 법리오해라며 파기환송하였다. -/
def «2005두15144-1» : Facts := { date := 20060323, method := .supplementary, asset := some .listedStock, marketExists := some true }

/-- 2004두14373-1 (선고 20060706). 피고는 망인이 소외회사에 증여한 토지의 증여 당시 가액을 상속세 과세가액에 가산하면서, 상속재산인 비상장주식은 그 토지를 포함한 순자산가액 기준으로 보충적 평가하였다. 대법원은 순자산가액은 평가기준일 현재 법인 보유 자산 기준이고 이중과세 방지장치(제60조 제4항, 제28조 제1항)가 있으므로 중복과세금지·실질과세 원칙에 반하지 않는다며 원심을 지지하였다. -/
def «2004두14373-1» : Facts := { date := 20000928, method := .supplementary, asset := some .unlistedStock, supplementaryOk := some true }

/-- 2004두4727-2 (선고 20060922). 원심은 비상장주식을 보충적 평가방법으로 평가하면서 순자산가액 산정을 위한 부동산·기계장치 가액을 한국감정원이 채무면제 당시로 소급하여 감정한 가액으로 산정하였다. 대법원은 시행령 제55조 제1항의 공신력 있는 감정기관의 객관적·합리적 시가감정가액이면 소급감정이라도 무방하다며 원고의 상고를 배척하였다. -/
def «2004두4727-2» : Facts := { date := 20060922, method := .supplementary, asset := some .unlistedStock, supplementaryOk := some true }

/-- 2004두4734-2 (선고 20060922). 원심은 비상장주식을 보충적 평가방법으로 평가하면서 순자산가액 산정을 위한 부동산·기계장치 가액을 한국감정원이 채무면제 당시로 소급하여 감정한 가액으로 산정하였다. 대법원은 공신력 있는 감정기관의 객관적·합리적 시가감정가액이면 소급감정이라도 무방하다며 원고의 상고를 배척하였다. -/
def «2004두4734-2» : Facts := { date := 20060922, method := .supplementary, asset := some .unlistedStock, supplementaryOk := some true }

/-- 2005두3714-1 (선고 20061026). 피고는 상속개시일 무렵인 1999. 3. 12. 소외 1이 소외 2에게 신한생명 주식 30,000주를 1주당 3,000원에 매도한 가액을 시가로 보았다. 매매 경위·대금 결정과정·주식 소유 경위를 알 수 없고 신한생명이 자본완전잠식 상태였으므로 객관적 교환가치를 반영한다고 보기 어렵다며, 처분을 위법하다고 본 원심을 지지하고 피고 상고를 기각하였다. -/
def «2005두3714-1» : Facts := { date := 20061026, method := .sale, asset := some .unlistedStock, armsLength := some false, marketExists := some false }

/-- 2005두3714-3 (선고 20061026). 구 시행령 제50조 제6항은 구 법 제61조 제1항 제1호 본문에 근거하여 토지가액 산정방법을 구체화한 것으로 모법 위임이 없거나 시가주의 원칙에 위배되어 무효라 할 수 없다고 보아 원심을 지지하였다. 원고들이 상속개시일 이후 고시된 개별공시지가를 적용한 것은 받아들여지지 않았다. -/
def «2005두3714-3» : Facts := { date := 20061026, method := .supplementary, asset := some .land, supplementaryOk := some true }

/-- 2005두2063-1 (선고 20070125). 원고들은 증자 신주를 반영한 평가기준일 현재 발행주식총수를 적용해야 한다고 주장하였다. 대법원은 사업연도 종료일 현재 발행주식총수 기준 규정이 실질과세원칙이나 현황평가·시가주의원칙에 위배되지 않고 평가기준일 주식수를 적용할 근거가 없다며 원심을 지지하였다. -/
def «2005두2063-1» : Facts := { date := 20070125, method := .supplementary, asset := some .unlistedStock, supplementaryOk := some true }

/-- 2005두2063-2 (선고 20070125). '증자 전의 1주당 평가가액'은 증자 직전 시점을 기준으로 시행령 제54조 내지 제56조에 의하여 산정한 금액이라고 보았다. 1997. 6. 26.자 증자 전 1주당 가액에 1997. 5. 30.자 증자 후 신주가액을 적용해야 한다는 원고들 주장을 배척한 원심을 지지하였다. -/
def «2005두2063-2» : Facts := { date := 19970626, method := .supplementary, asset := some .unlistedStock, supplementaryOk := some true }

/-- 2005두2841-1 (선고 20070531). 피고는 삼지전자의 공모희망가액 주당 11,000원 또는 신주공모가액 주당 17,000원이 이 사건 양도주식의 시가라고 주장하였다. 원심은 그 가액이 등록주간사가 미래수익 할인가치 등 본질가치와 수요예측으로 결정한 가액이고 양도시점과 기준시점이 달라 양도 당시 시가로 볼 수 없다고 판단하였고, 대법원은 이를 정당하다며 피고들의 상고를 기각하였다. -/
def «2005두2841-1» : Facts := { date := 20070531, method := .other, asset := some .unlistedStock, marketExists := some false }

/-- 2005두13148-2 (선고 20070615). 시설물은 상속개시 당시까지 처분된 일이 없고 감정가격도 없으므로 상증법 제61조 제6항, 구 시행령 제51조 제4항에 따라 재취득가액(총할부대금의 1996. 4. 9.자 현가)에서 감가상각비를 차감한 보충적 평가가 정당하다고 보았고, 건물 감정평가액과의 이중평가도 없다고 하였다. 피고는 미상환할부금채무를 공제하여 시설물 가액을 '0'으로 평가하여 산정방법에 -/
def «2005두13148-2» : Facts := { date := 19970309, method := .supplementary, asset := some .other, marketExists := some false, supplementaryOk := some false }

/-- 2005두10071-1 (선고 20070823). 증권거래세 사건이다. 사업개시 후 2년 미만 법인의 주식을 1999. 12. 30. 양도하였고, 원고 1이 1998. 11. 유상증자 주금을 가장납입하였으므로 회사의 원고 1에 대한 대여금·체당납입금반환채권을 포함한 순자산가액으로 순자산가치를 평가한 원심을 지지하였다. 원고 1의 무자력 입증도 없었다. -/
def «2005두10071-1» : Facts := { date := 19991230, method := .supplementary, asset := some .unlistedStock, supplementaryOk := some true }

/-- 2005두5574-1 (선고 20070823). 원고 보조참가인이 원고 명의로 주식을 인수하고 29억 원을 가장납입한 뒤 경영권·면허를 포함한 회사 전체 주식을 4억 원에 양도하였다. 대법원은 경영권과 함께 양도한 가액은 주식 자체의 시가가 아니고 가장납입 채권을 포함한 자산에 비해 현저한 저가이므로 시가도 평가액 당부의 기준도 될 수 없다며, 시가 산정이 어려운 경우라고 본 원심을 지지하였다. -/
def «2005두5574-1» : Facts := { date := 20070823, method := .supplementary, asset := some .unlistedStock, armsLength := some false, marketExists := some false }

/-- 2005두5574-2 (선고 20070823). 가장납입의 경우 회사는 주주에게 대여하거나 주금을 체당 납입한 것으로 볼 수 있고, 명의차용자의 무자력으로 회수불능이라는 원고의 입증이 없으므로 그 채권을 순자산가액에 포함한 원심 판단을 정당하다고 하였다. -/
def «2005두5574-2» : Facts := { date := 20070823, method := .supplementary, asset := some .unlistedStock, marketExists := some false, supplementaryOk := some true }

/-- 2004두1834-2 (선고 20080201). 원고들이 1998. 12. 30. 증여받은 토지에 대해 피고는 보충적 평가방법으로 과세하였다. 원고들이 신고 시 제출한 2개 감정평가법인 감정은 객관적·합리적이지 않으나, 제1심 감정촉탁에 의한 증여일 기준 감정가격은 적정하여 시가로 보고 이에 따른 정당세액 초과 부분을 취소한 원심을 대법원이 지지하였다(피고 상고 기각). -/
def «2004두1834-2» : Facts := { date := 19981230, method := .supplementary, asset := some .land, marketExists := some true }

/-- 2006두8372-2 (선고 20081224). 부가가치세 사건이다. 피고는 원고의 1998 사업연도 대차대조표상 미완성공사 장부가액 5,769,755,777원을 2001. 6. 30. 폐업 당시 건물 시가로 보고 과세하였고 원심은 이를 정당하다고 하였다. 대법원은 구 부가세법 시행령 제50조 제1항, 법인세법 시행령 제89조 제2항(감정가액, 상증법 제61조 준용가액)을 순차 적용하고 그래도 어려우면  -/
def «2006두8372-2» : Facts := { date := 20010630, method := .other, asset := some .building, marketExists := some false, supplementaryOk := some false }

/-- 2006두14049-1 (선고 20090130). 원고들이 1996~1997년 증여받은 비상장주식의 순자산가액 산정 시 피고는 임대주택 토지를 개별공시지가로 평가하였다. 대법원은 순자산가액은 증여일 현재 기준이고, 증여 당시 임대주택법령의 직접 제한은 없었으나 건설교통부 지침의 매각가격 산정기준상 최고 거래한도인 택지비를 초과할 수 없으므로 그보다 높은 개별공시지가로 평가할 수 없다며, 원심 이유 일부는  -/
def «2006두14049-1» : Facts := { date := 20090130, method := .supplementary, asset := some .unlistedStock, marketExists := some true, supplementaryOk := some false }

/-- 2007두10884-1 (선고 20090423). 피고는 상증법 제61조 제7항의 임대료 환산가액을 기본통칙 61-50…5 제3호의 안분규정에 따라 토지와 건물의 기준시가 비율로 안분하여 토지 증여재산가액을 산정하였다. 원심은 개별공시지가와 건물기준시가의 시가반영률이 달라 안분규정이 불합리하고 토지가액을 과대평가한다며 위법하다고 보았고, 대법원은 제61조 제7항은 엄격히 해석해야 하며 기본통칙은 처분의 근 -/
def «2007두10884-1» : Facts := { date := 20090423, method := .supplementary, asset := some .land, supplementaryOk := some false }

/-- 2007두23200-1 (선고 20100114). 피고는 시행령 제49조 제5항(유사매매사례가액)에 따라 증여재산가액을 평가하였다. 대법원은 상증법 제60조 제2항이 당해 재산의 거래가액만으로 시가를 한정하지 않고, 시행령 조항은 비교대상을 면적·위치·용도 등으로 한정하여 시가의 범위를 구체화한 것이므로 재산권보장 원칙이나 위임입법 한계에 반하지 않는다며 처분을 적법하다고 본 원심을 지지하였다. -/
def «2007두23200-1» : Facts := { date := 20100114, method := .sale, marketExists := some true }

/-- 2007두5646-2 (선고 20100114). 피고는 미국 비상장법인 미국 다림 주식의 증자 전 1주당 평가가액을 구 시행령 제54조의 순손익가치(기준환율 환산)로 평가하였고 원심은 적법하다고 하였다. 대법원은 순손익가치는 국내 회사채 유통수익률을 반영한 것이어서 원칙적으로 국내 비상장법인용이므로, 외국 비상장주식은 보충적 평가방법 적용이 부적당하지 않은 때에 한하여 적용할 수 있고 그 증명책임은 과세 -/
def «2007두5646-2» : Facts := { date := 20100114, method := .supplementary, asset := some .unlistedStock }

/-- 2007두17892-1 (선고 20100211). 법인세 부당행위계산부인 사건으로, 비상장주식을 상증법에 따라 평가한다. 피고는 토지사용권을 홍콩과학기술원 고시가격(㎡당 1,600 홍콩달러)으로 평가하였는데 원심은 이를 시가로 단정하기 어렵다고 보았다. 대법원은 고시가격이 불특정 다수인을 상대로 고시되어 그에 따라 임대차계약이 체결되는 가격으로서 객관적 교환가격이거나 객관적·합리적 평가가액이어서 시가에 해 -/
def «2007두17892-1» : Facts := { date := 20000225, method := .other, asset := some .unlistedStock, armsLength := some true, marketExists := some true }

/-- 2007두17892-2 (선고 20100211). 피고는 기계장비를 소외 2 회계법인 평가 자료에 따라 장부가액으로 산정하였다. 대법원은 기계장비는 구 시행령 제52조 제2항에 따라 처분 시 취득할 수 있다고 예상되는 가액으로 평가해야 하고 막연히 장부가액으로 평가할 수 없으며, 토지사용권만 고시가격으로 올리고 기계장비는 장부가액으로 두면 순자산가액이 과대평가된다며 처분이 위법하다고 보아 원심 결론을 유지 -/
def «2007두17892-2» : Facts := { date := 20000225, method := .other, asset := some .unlistedStock, supplementaryOk := some false }

/-- 2010두8751-1 (선고 20100930). 양도소득세 사건으로 상속재산 취득가액은 상속개시일 현재 상증법 제60조 내지 제66조 평가액이다. 피고는 개별공시지가로 취득가액을 평가하였으나, 원심 촉탁 감정(삼창감정평가법인)에 의한 상속개시일 2004. 3. 1. 기준 가액 982,559,000원이 객관적·합리적 시가이고 공동저당 안분 채권액보다 크므로 그 시가를 취득가액으로 보아야 한다며 처분을 위법 -/
def «2010두8751-1» : Facts := { date := 20040301, method := .supplementary, asset := some .land, marketExists := some true }

/-- 2008두4770-1 (선고 20110113). 양도소득세 부당행위계산부인 사건이다. 최대주주(21%)인 원고가 2002. 5. 13. 동생에게 주식 508,000주를 신고대량매매로 당일 시가(始價) 3,450원에 양도하였다. 원심은 시가를 양도일 전후 각 2월 최종시세 평균 3,892원에 20% 할증한 4,760원으로 보고 이보다 낮은 양도는 비정상적 거래라며 처분을 적법하다고 하였고 대법원은 이를 지 -/
def «2008두4770-1» : Facts := { date := 20020513, method := .supplementary, asset := some .listedStock, inPeriod := some true, armsLength := some false, supplementaryOk := some true }

/-- 2008두9140-1 (선고 20110113). 양도소득세 부당행위계산부인 사건이다. 원고는 2001. 7. 31. 특수관계자 로커스에 최대주주로서 보유한 로커스홀딩스 주식을 장외에서 직전일 종가 9,900원에 양도하였고, 피고는 양도일 전후 각 2월 증권업협회 기준가격 평균 9,949원에 20% 할증한 11,938원을 시가로 보아 과세하였다. 원심은 보충적 평가는 시가 산정이 어려운 경우에 한정되고 할 -/
def «2008두9140-1» : Facts := { date := 20010731, method := .supplementary, asset := some .listedStock, inPeriod := some true, armsLength := some false, supplementaryOk := some true }

/-- 2010두4421-1 (선고 20110127). 양도소득세 사건이다. 원고는 2001. 6. 12. 대성산업 주식 489,710주를 1주당 27,600원에, 2001. 6. 27. 대구도시가스 주식 20,000주를 1주당 17,300원에 형제에게 시간외 대량매매로 당일 종가에 양도하였다. 상증법 제60조 제1항 후문·제63조 제1항 제1호 (가)목·제3항에 따른 시가는 각 34,803원, 22,570원으 -/
def «2010두4421-1» : Facts := { date := 20010612, method := .supplementary, asset := some .listedStock, inPeriod := some true, armsLength := some false, supplementaryOk := some true }

/-- 2008두17882-2 (선고 20110428). 원심은 우선매수청구권의 시가 산정이 어렵고 별도 평가규정도 없으므로 신주인수권증권·증서 평가규정(제63조 제1항 제2호, 시행령 제58조의2)을 준용하여 취득 주식가액(평가기준일 전후 각 2월 최종시세 평균)에서 취득비용을 차감하였다. 우호적 투자자 영입으로 주가가 급등한 이후 기간을 평균 산정기간에서 제외해야 한다는 원고 주장은 '증자·합병 등' 사유가  -/
def «2008두17882-2» : Facts := { date := 20110428, method := .supplementary, asset := some .other, marketExists := some false, supplementaryOk := some true }

/-- 2008두1849-1 (선고 20110513). 양도소득세·증여세 사건이다. 원고들은 글로벌감정평가법인 감정가액, 유찰된 경쟁입찰의 공표 액면가액, 원고 2와 특수관계인 소외인 사이 거래가액, 유사 상장주식 평균주가를 시가로 주장하였다. 원심은 시행령 제49조 제1항 제2호가 비상장주식 감정가액을 명시적으로 제외하고 감정가액이 객관적 교환가격이라는 증거도 없으며, 나머지도 시가로 볼 수 없다며 보충적 평 -/
def «2008두1849-1» : Facts := { date := 20110513, method := .supplementary, asset := some .unlistedStock, armsLength := some false, comparable := some false, marketExists := some false, supplementaryOk := some true }

/-- 2008두1849-2 (선고 20110513). 피고들은 거래 후 세무조사에서 밝혀진 동광주택 등의 탈루 소득을 반영하여 비상장주식을 평가하였다. 대법원은 이는 평가에 반영되어야 할 소득금액의 과소계상을 사후에 정정한 것일 뿐 거래 이후 새로 발생한 사정을 반영한 것이 아니라는 원심을 지지하였다. -/
def «2008두1849-2» : Facts := { date := 20110513, method := .supplementary, asset := some .unlistedStock, marketExists := some false, supplementaryOk := some true }

/-- 2008두4275-2 (선고 20110714). 원고들은 2002. 9. 14. 상속한 부관훼리 비상장주식 618,917주의 평가에 상속개시 사업연도 순손익도 반영해야 한다고 주장하였다. 원심은 제1호 산식이 합리적이고, 평가기준일 사업연도를 포함하면 이후 손익을 고려하게 되며, 매출 추이와 손실 원인(선박 감가상각) 및 시행규칙 제17조의3 사유 부존재 등을 들어 피고의 평가를 적법하다고 보았고 대법원 -/
def «2008두4275-2» : Facts := { date := 20020914, method := .supplementary, asset := some .unlistedStock, supplementaryOk := some true }

/-- 2008두4275-3 (선고 20110714). 피고는 최근 3년간 순손익액 산정 시 회장이던 망인에 관한 퇴직급여충당금 과소계상액을 차감하지 않았고 원심은 시행령에 차감 규정이 없다며 적법하다고 보았다. 대법원은 순손익액 산정 시 사업연도 말 퇴직급여추계액 기준 퇴직급여충당금 과소계상액을 차감해야 한다며 원심을 파기환송하였다. -/
def «2008두4275-3» : Facts := { date := 20020914, method := .supplementary, asset := some .unlistedStock, supplementaryOk := some false }

/-- 2010두26988-1 (선고 20120426). 원고들은 2004. 3. 9. 최대주주로부터 주식을 1주당 50,000원에 매수하고 2004. 4. 7. 유상증자 실권주를 같은 가격에 인수하였으며, 2004. 4. 30. 직원 간 1주당 10,000원 거래도 있었다. 원심은 50,000원은 경영권 변동 관련 일련의 과정에서 정해진 가격이고 10,000원 거래는 이해관계인 사이 거래로서 모두 객관적 교환가 -/
def «2010두26988-1» : Facts := { date := 20040309, method := .supplementary, asset := some .unlistedStock, armsLength := some false, marketExists := some false }

/-- 2010두26988-2 (선고 20120426). 소외 회사는 2002. 4. 29. 사업을 개시하여 평가기준일(2004. 3. 9., 2004. 4. 7.) 당시 3년 미만 법인인데, 피고들은 최근 2년간 순손익액 가중평균으로 1주당 가액 376,646원 및 177,133원을 산정하였다. 원심은 이를 적법하다고 하였으나, 대법원은 시행규칙 제17조의3 제1항 사유가 있으면 제1호 가액이나 그와 유사한 2 -/
def «2010두26988-2» : Facts := { date := 20040309, method := .supplementary, asset := some .unlistedStock, marketExists := some false, supplementaryOk := some false }

/-- 2011두9140-1 (선고 20120524). 원고들은 2004. 10. 4. 특수관계인으로부터 비상장주식을 1주당 3,500원에 취득하거나 증여받았고, 피고들은 시행령 제56조 제1항 제1호 보충적 평가로 1주당 14,495원을 산정하였다. 회사는 1999. 5. 14.경 금융업에서 주택건설업으로 주요 업종을 바꾼 뒤 1999~2001년 매출이 없고 2002·2003년에만 매출이 있었다. 대법원은 이 -/
def «2011두9140-1» : Facts := { date := 20041004, method := .supplementary, asset := some .unlistedStock, supplementaryOk := some false }

/-- 2010두28328-1 (선고 20120614). 양도소득세 사건이다. 원고는 2006. 9. 8. 대표이사인 명동건설에 토지를 개별공시지가 기준 5,150,000,000원에 양도하였고, 피고는 재조사결정에 따라 한국감정원·중앙감정이 양도일 기준으로 소급산정한 감정가액 평균 7,570,827,000원을 시가로 보아 과세하였다. 원심은 소급감정은 시가에 포함되지 않고 건축 저해 사정을 반영하지 않았다며 위법 -/
def «2010두28328-1» : Facts := { date := 20060908, method := .appraisal, asset := some .land }

/-- 2012두3200-1 (선고 20120614). 원고들은 특수관계 없는 폴리비전에 비상장주식을 1주당 750,000원에 양도하였고, 피고들은 제63조 제1항 제1호 (다)목에 따른 1주당 14,676원을 시가로 보아 고가양도 증여세를 부과하였다. 원심은 보충적 평가액은 재산가액 산정 규정일 뿐 고가양도 판단 기준이 될 수 없다며 처분을 위법하다고 하였으나, 대법원은 제60조 제3항에 따른 보충적 평가액은 -/
def «2012두3200-1» : Facts := { date := 20120614, method := .supplementary, asset := some .unlistedStock, supplementaryOk := some true }

/-- 2013두1850-1 (선고 20130613). 원고가 증여받은 부동산 2분의 1 지분에 2008. 4. 3. 증여 등기와 같은 날 소외 1 명의 공동근저당권(채권최고액 45억 5,000만 원)이 설정되었고, 피고는 그 담보채권액을 기준으로 평가하였다. 원심은 증여 후 제3자가 설정한 근저당은 같은 날이라도 해당하지 않는다며 처분을 위법하다고 보았으나, 대법원은 증여일 당일 설정된 근저당권도 특별한 사정 -/
def «2013두1850-1» : Facts := { date := 20080403, method := .other, asset := some .other }

/-- 2011두22280-1 (선고 20131114). 법인세 부당행위계산부인(저가양도) 사건이다. 피고는 오덱 주식회사가 설정했다가 균등 환입한 조특법상 준비금 환입액을 가산하여 1주당 순손익가치를 산정하고 이를 기준으로 원고의 주식 양도를 저가양도로 보았다. 대법원은 그 환입액은 조세 유예를 위한 가공의 익금에 불과하여 주식가치에 영향이 없으므로 순손익액에 가산할 수 없다며 처분을 위법하다고 한 원심을 지지 -/
def «2011두22280-1» : Facts := { date := 20131114, method := .supplementary, asset := some .unlistedStock, supplementaryOk := some false }

/-- 2013두13723-1 (선고 20131212). 망인이 2009. 5. 19. 특수관계 법인에 비상장주식을 주당 7,500원에 양도하였고, 피고는 보충적 평가방법으로 주당 186,244원·384,846원을 시가로 보아 양도소득세·증권거래세·상속세를 증액하였다. 원심은 2005년 이후 거래가액이 안정적이고 기업지표에 변동이 없는 점 등을 들어 양도 직전 매매사례가액(2007. 10. 16.자 20,000원 -/
def «2013두13723-1» : Facts := { date := 20090519, method := .supplementary, asset := some .unlistedStock, inPeriod := some false, armsLength := some true, marketExists := some true }

/-- 2013두13723-2 (선고 20131212). 원고들은 2009. 6. 21. 상속한 상장주식 5,000주를 2009. 11. 11.~12. 양도한 가액 229,380,034원을 매매사례가액인 시가로 보아야 한다고 주장하였다. 대법원은 상장주식은 특별한 사정이 없는 한 제63조 제1항 제1호 (가)목에 따른 전후 각 2개월 최종시세가액 평균액(340,150,000원)만이 시가로 간주된다며 원고들 주장을 -/
def «2013두13723-2» : Facts := { date := 20090621, method := .supplementary, asset := some .listedStock, supplementaryOk := some true, marketExists := some false }

/-- 2011두198-3 (선고 20140227). 피고들은 2006. 1. 2. 소외 5 회사가 대표이사의 어머니인 소외 2에게 매도한 1주당 78,815원을 이 사건 비상장주식의 시가라고 주장하였다. 원심은 거래당사자가 특수관계이고 그 가액이 경영권과 함께 양수한 합병 목적 거래가와 동일하며 소외 2가 같은 가격에 되팔아 차익이 없었던 점 등에서 객관적 교환가치를 반영한 매매사례가액이 아니라고 보았고,  -/
def «2011두198-3» : Facts := { date := 20140227, method := .sale, asset := some .unlistedStock, armsLength := some false, marketExists := some false }

/-- 2013두26989-1 (선고 20140828). 피고는 망인이 2008. 7. 27. 사망 당시 가진 임야 매매잔금채권 5,372,200,000원을 액면금액으로 평가하여 상속세를 부과하였고, 원심은 회수가 객관적으로 불가능했다고 단정하기 어렵다며 적법하다고 하였다. 대법원은 회수불능 판단 부분은 수긍하면서도, 채무자의 계속 적자·채무초과, 연대보증인의 무자력 등으로 회수 가능성을 의심할 중대한 사유가 있 -/
def «2013두26989-1» : Facts := { date := 20080727, method := .supplementary, asset := some .other, supplementaryOk := some false }

theorem «98두16774-1_ok» : calibrated «98두16774-1» = unlawful := by decide
theorem «98두16774-2_fail» : calibrated «98두16774-2» ≠ lawful := by decide
theorem «99두2505-2_ok» : calibrated «99두2505-2» = lawful := by decide
theorem «99두2505-3_ok» : calibrated «99두2505-3» = lawful := by decide
theorem «98두13942-1_fail» : calibrated «98두13942-1» ≠ unlawful := by decide
theorem «97누1679-1_ok» : calibrated «97누1679-1» = lawful := by decide
theorem «2000두1287-2_ok» : calibrated «2000두1287-2» = unlawful := by decide
theorem «99두2277-1_ok» : calibrated «99두2277-1» = lawful := by decide
theorem «2000두5098-1_fail» : calibrated «2000두5098-1» ≠ undetermined := by decide
theorem «2000두5098-2_ok» : calibrated «2000두5098-2» = lawful := by decide
theorem «99두8459-1_fail» : calibrated «99두8459-1» ≠ undetermined := by decide
theorem «99두8459-2_ok» : calibrated «99두8459-2» = lawful := by decide
theorem «2000두406-1_ok» : calibrated «2000두406-1» = lawful := by decide
theorem «99두4860-1_ok» : calibrated «99두4860-1» = lawful := by decide
theorem «99두4860-2_ok» : calibrated «99두4860-2» = lawful := by decide
theorem «99두4860-3_fail» : calibrated «99두4860-3» ≠ undetermined := by decide
theorem «2000두10489-1_ok» : calibrated «2000두10489-1» = unlawful := by decide
theorem «2000두7766-1_ok» : calibrated «2000두7766-1» = lawful := by decide
theorem «2000두5180-1_ok» : calibrated «2000두5180-1» = lawful := by decide
theorem «2000두6244-1_ok» : calibrated «2000두6244-1» = lawful := by decide
theorem «2000두2976-3_ok» : calibrated «2000두2976-3» = lawful := by decide
theorem «2001두6906-1_ok» : calibrated «2001두6906-1» = lawful := by decide
theorem «2001두8292-1_ok» : calibrated «2001두8292-1» = lawful := by decide
theorem «2001두8292-2_ok» : calibrated «2001두8292-2» = lawful := by decide
theorem «2001두6029-3_ok» : calibrated «2001두6029-3» = lawful := by decide
theorem «2001두10110-1_ok» : calibrated «2001두10110-1» = lawful := by decide
theorem «2001두10677-1_ok» : calibrated «2001두10677-1» = lawful := by decide
theorem «2002두9667-1_ok» : calibrated «2002두9667-1» = lawful := by decide
theorem «2003두4249-1_ok» : calibrated «2003두4249-1» = unlawful := by decide
theorem «2002두10377-1_ok» : calibrated «2002두10377-1» = unlawful := by decide
theorem «2002두9322-2_ok» : calibrated «2002두9322-2» = lawful := by decide
theorem «2003두1073-1_ok» : calibrated «2003두1073-1» = unlawful := by decide
theorem «2003두1073-2_ok» : calibrated «2003두1073-2» = unlawful := by decide
theorem «2003두5723-2_ok» : calibrated «2003두5723-2» = lawful := by decide
theorem «2003두4447-1_ok» : calibrated «2003두4447-1» = unlawful := by decide
theorem «2003두6153-1_ok» : calibrated «2003두6153-1» = lawful := by decide
theorem «2003두13298-1_ok» : calibrated «2003두13298-1» = lawful := by decide
theorem «2003두13298-2_fail» : calibrated «2003두13298-2» ≠ undetermined := by decide
theorem «2003두8838-2_ok» : calibrated «2003두8838-2» = lawful := by decide
theorem «2003두8838-3_ok» : calibrated «2003두8838-3» = lawful := by decide
theorem «2003두8838-4_ok» : calibrated «2003두8838-4» = lawful := by decide
theorem «2004두2356-1_ok» : calibrated «2004두2356-1» = unlawful := by decide
theorem «2004두2356-2_ok» : calibrated «2004두2356-2» = lawful := by decide
theorem «2005두15144-1_ok» : calibrated «2005두15144-1» = unlawful := by decide
theorem «2004두14373-1_ok» : calibrated «2004두14373-1» = lawful := by decide
theorem «2004두4727-2_ok» : calibrated «2004두4727-2» = lawful := by decide
theorem «2004두4734-2_ok» : calibrated «2004두4734-2» = lawful := by decide
theorem «2005두3714-1_ok» : calibrated «2005두3714-1» = unlawful := by decide
theorem «2005두3714-3_ok» : calibrated «2005두3714-3» = lawful := by decide
theorem «2005두2063-1_ok» : calibrated «2005두2063-1» = lawful := by decide
theorem «2005두2063-2_ok» : calibrated «2005두2063-2» = lawful := by decide
theorem «2005두2841-1_ok» : calibrated «2005두2841-1» = unlawful := by decide
theorem «2005두13148-2_fail» : calibrated «2005두13148-2» ≠ lawful := by decide
theorem «2005두10071-1_ok» : calibrated «2005두10071-1» = lawful := by decide
theorem «2005두5574-1_ok» : calibrated «2005두5574-1» = lawful := by decide
theorem «2005두5574-2_ok» : calibrated «2005두5574-2» = lawful := by decide
theorem «2004두1834-2_ok» : calibrated «2004두1834-2» = unlawful := by decide
theorem «2006두8372-2_ok» : calibrated «2006두8372-2» = unlawful := by decide
theorem «2006두14049-1_ok» : calibrated «2006두14049-1» = unlawful := by decide
theorem «2007두10884-1_ok» : calibrated «2007두10884-1» = unlawful := by decide
theorem «2007두23200-1_ok» : calibrated «2007두23200-1» = lawful := by decide
theorem «2007두5646-2_fail» : calibrated «2007두5646-2» ≠ undetermined := by decide
theorem «2007두17892-1_ok» : calibrated «2007두17892-1» = lawful := by decide
theorem «2007두17892-2_ok» : calibrated «2007두17892-2» = unlawful := by decide
theorem «2010두8751-1_ok» : calibrated «2010두8751-1» = unlawful := by decide
theorem «2008두4770-1_ok» : calibrated «2008두4770-1» = lawful := by decide
theorem «2008두9140-1_ok» : calibrated «2008두9140-1» = lawful := by decide
theorem «2010두4421-1_ok» : calibrated «2010두4421-1» = lawful := by decide
theorem «2008두17882-2_ok» : calibrated «2008두17882-2» = lawful := by decide
theorem «2008두1849-1_ok» : calibrated «2008두1849-1» = lawful := by decide
theorem «2008두1849-2_ok» : calibrated «2008두1849-2» = lawful := by decide
theorem «2008두4275-2_ok» : calibrated «2008두4275-2» = lawful := by decide
theorem «2008두4275-3_ok» : calibrated «2008두4275-3» = unlawful := by decide
theorem «2010두26988-1_ok» : calibrated «2010두26988-1» = lawful := by decide
theorem «2010두26988-2_ok» : calibrated «2010두26988-2» = unlawful := by decide
theorem «2011두9140-1_ok» : calibrated «2011두9140-1» = unlawful := by decide
theorem «2010두28328-1_fail» : calibrated «2010두28328-1» ≠ undetermined := by decide
theorem «2012두3200-1_ok» : calibrated «2012두3200-1» = lawful := by decide
theorem «2013두1850-1_ok» : calibrated «2013두1850-1» = lawful := by decide
theorem «2011두22280-1_ok» : calibrated «2011두22280-1» = unlawful := by decide
theorem «2013두13723-1_ok» : calibrated «2013두13723-1» = unlawful := by decide
theorem «2013두13723-2_ok» : calibrated «2013두13723-2» = lawful := by decide
theorem «2011두198-3_ok» : calibrated «2011두198-3» = unlawful := by decide
theorem «2013두26989-1_fail» : calibrated «2013두26989-1» ≠ undetermined := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «98두16774-1_literal» : literal «98두16774-1» = unlawful := by decide
theorem «98두16774-2_literal_fails» : literal «98두16774-2» ≠ lawful := by decide
theorem «99두2505-2_literal» : literal «99두2505-2» = lawful := by decide
theorem «99두2505-3_literal» : literal «99두2505-3» = lawful := by decide
theorem «98두13942-1_literal_fails» : literal «98두13942-1» ≠ unlawful := by decide
theorem «97누1679-1_literal» : literal «97누1679-1» = lawful := by decide
theorem «2000두1287-2_literal» : literal «2000두1287-2» = unlawful := by decide
theorem «99두2277-1_literal» : literal «99두2277-1» = lawful := by decide
theorem «2000두5098-1_literal_fails» : literal «2000두5098-1» ≠ undetermined := by decide
theorem «2000두5098-2_literal» : literal «2000두5098-2» = lawful := by decide
theorem «99두8459-1_literal_fails» : literal «99두8459-1» ≠ undetermined := by decide
theorem «99두8459-2_literal» : literal «99두8459-2» = lawful := by decide
theorem «2000두406-1_literal» : literal «2000두406-1» = lawful := by decide
theorem «99두4860-1_literal» : literal «99두4860-1» = lawful := by decide
theorem «99두4860-2_literal» : literal «99두4860-2» = lawful := by decide
theorem «99두4860-3_literal_fails» : literal «99두4860-3» ≠ undetermined := by decide
theorem «2000두10489-1_literal» : literal «2000두10489-1» = unlawful := by decide
theorem «2000두7766-1_literal» : literal «2000두7766-1» = lawful := by decide
theorem «2000두5180-1_literal» : literal «2000두5180-1» = lawful := by decide
theorem «2000두6244-1_literal» : literal «2000두6244-1» = lawful := by decide
theorem «2000두2976-3_literal» : literal «2000두2976-3» = lawful := by decide
theorem «2001두6906-1_literal» : literal «2001두6906-1» = lawful := by decide
theorem «2001두8292-1_literal» : literal «2001두8292-1» = lawful := by decide
theorem «2001두8292-2_literal» : literal «2001두8292-2» = lawful := by decide
theorem «2001두6029-3_literal» : literal «2001두6029-3» = lawful := by decide
theorem «2001두10110-1_literal» : literal «2001두10110-1» = lawful := by decide
theorem «2001두10677-1_literal» : literal «2001두10677-1» = lawful := by decide
theorem «2002두9667-1_literal» : literal «2002두9667-1» = lawful := by decide
theorem «2003두4249-1_literal» : literal «2003두4249-1» = unlawful := by decide
theorem «2002두10377-1_literal» : literal «2002두10377-1» = unlawful := by decide
theorem «2002두9322-2_literal» : literal «2002두9322-2» = lawful := by decide
theorem «2003두1073-1_literal» : literal «2003두1073-1» = unlawful := by decide
theorem «2003두1073-2_literal» : literal «2003두1073-2» = unlawful := by decide
theorem «2003두5723-2_literal» : literal «2003두5723-2» = lawful := by decide
theorem «2003두4447-1_literal» : literal «2003두4447-1» = unlawful := by decide
theorem «2003두6153-1_literal» : literal «2003두6153-1» = lawful := by decide
theorem «2003두13298-1_literal» : literal «2003두13298-1» = lawful := by decide
theorem «2003두13298-2_literal_fails» : literal «2003두13298-2» ≠ undetermined := by decide
theorem «2003두8838-2_literal» : literal «2003두8838-2» = lawful := by decide
theorem «2003두8838-3_literal» : literal «2003두8838-3» = lawful := by decide
theorem «2003두8838-4_literal» : literal «2003두8838-4» = lawful := by decide
theorem «2004두2356-1_literal» : literal «2004두2356-1» = unlawful := by decide
theorem «2004두2356-2_literal» : literal «2004두2356-2» = lawful := by decide
theorem «2005두15144-1_literal» : literal «2005두15144-1» = unlawful := by decide
theorem «2004두14373-1_literal» : literal «2004두14373-1» = lawful := by decide
theorem «2004두4727-2_literal» : literal «2004두4727-2» = lawful := by decide
theorem «2004두4734-2_literal» : literal «2004두4734-2» = lawful := by decide
theorem «2005두3714-1_literal» : literal «2005두3714-1» = unlawful := by decide
theorem «2005두3714-3_literal» : literal «2005두3714-3» = lawful := by decide
theorem «2005두2063-1_literal» : literal «2005두2063-1» = lawful := by decide
theorem «2005두2063-2_literal» : literal «2005두2063-2» = lawful := by decide
theorem «2005두2841-1_literal» : literal «2005두2841-1» = unlawful := by decide
theorem «2005두13148-2_literal_fails» : literal «2005두13148-2» ≠ lawful := by decide
theorem «2005두10071-1_literal» : literal «2005두10071-1» = lawful := by decide
theorem «2005두5574-1_literal» : literal «2005두5574-1» = lawful := by decide
theorem «2005두5574-2_literal» : literal «2005두5574-2» = lawful := by decide
theorem «2004두1834-2_literal» : literal «2004두1834-2» = unlawful := by decide
theorem «2006두8372-2_literal» : literal «2006두8372-2» = unlawful := by decide
theorem «2006두14049-1_literal» : literal «2006두14049-1» = unlawful := by decide
theorem «2007두10884-1_literal» : literal «2007두10884-1» = unlawful := by decide
theorem «2007두23200-1_literal» : literal «2007두23200-1» = lawful := by decide
theorem «2007두5646-2_literal_fails» : literal «2007두5646-2» ≠ undetermined := by decide
theorem «2007두17892-1_literal» : literal «2007두17892-1» = lawful := by decide
theorem «2007두17892-2_literal» : literal «2007두17892-2» = unlawful := by decide
theorem «2010두8751-1_literal» : literal «2010두8751-1» = unlawful := by decide
theorem «2008두4770-1_literal» : literal «2008두4770-1» = lawful := by decide
theorem «2008두9140-1_literal» : literal «2008두9140-1» = lawful := by decide
theorem «2010두4421-1_literal» : literal «2010두4421-1» = lawful := by decide
theorem «2008두17882-2_literal» : literal «2008두17882-2» = lawful := by decide
theorem «2008두1849-1_literal» : literal «2008두1849-1» = lawful := by decide
theorem «2008두1849-2_literal» : literal «2008두1849-2» = lawful := by decide
theorem «2008두4275-2_literal» : literal «2008두4275-2» = lawful := by decide
theorem «2008두4275-3_literal» : literal «2008두4275-3» = unlawful := by decide
theorem «2010두26988-1_literal» : literal «2010두26988-1» = lawful := by decide
theorem «2010두26988-2_literal» : literal «2010두26988-2» = unlawful := by decide
theorem «2011두9140-1_literal» : literal «2011두9140-1» = unlawful := by decide
theorem «2010두28328-1_literal_fails» : literal «2010두28328-1» ≠ undetermined := by decide
theorem «2012두3200-1_literal» : literal «2012두3200-1» = lawful := by decide
theorem «2013두1850-1_literal» : literal «2013두1850-1» = lawful := by decide
theorem «2011두22280-1_literal» : literal «2011두22280-1» = unlawful := by decide
theorem «2013두13723-1_literal» : literal «2013두13723-1» = unlawful := by decide
theorem «2013두13723-2_literal» : literal «2013두13723-2» = lawful := by decide
theorem «2011두198-3_literal» : literal «2011두198-3» = unlawful := by decide
theorem «2013두26989-1_literal_fails» : literal «2013두26989-1» ≠ undetermined := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("98두16774-1", «98두16774-1», unlawful),
  ("98두16774-2", «98두16774-2», lawful),
  ("99두2505-2", «99두2505-2», lawful),
  ("99두2505-3", «99두2505-3», lawful),
  ("98두13942-1", «98두13942-1», unlawful),
  ("97누1679-1", «97누1679-1», lawful),
  ("2000두1287-2", «2000두1287-2», unlawful),
  ("99두2277-1", «99두2277-1», lawful),
  ("2000두5098-1", «2000두5098-1», undetermined),
  ("2000두5098-2", «2000두5098-2», lawful),
  ("99두8459-1", «99두8459-1», undetermined),
  ("99두8459-2", «99두8459-2», lawful),
  ("2000두406-1", «2000두406-1», lawful),
  ("99두4860-1", «99두4860-1», lawful),
  ("99두4860-2", «99두4860-2», lawful),
  ("99두4860-3", «99두4860-3», undetermined),
  ("2000두10489-1", «2000두10489-1», unlawful),
  ("2000두7766-1", «2000두7766-1», lawful),
  ("2000두5180-1", «2000두5180-1», lawful),
  ("2000두6244-1", «2000두6244-1», lawful),
  ("2000두2976-3", «2000두2976-3», lawful),
  ("2001두6906-1", «2001두6906-1», lawful),
  ("2001두8292-1", «2001두8292-1», lawful),
  ("2001두8292-2", «2001두8292-2», lawful),
  ("2001두6029-3", «2001두6029-3», lawful),
  ("2001두10110-1", «2001두10110-1», lawful),
  ("2001두10677-1", «2001두10677-1», lawful),
  ("2002두9667-1", «2002두9667-1», lawful),
  ("2003두4249-1", «2003두4249-1», unlawful),
  ("2002두10377-1", «2002두10377-1», unlawful),
  ("2002두9322-2", «2002두9322-2», lawful),
  ("2003두1073-1", «2003두1073-1», unlawful),
  ("2003두1073-2", «2003두1073-2», unlawful),
  ("2003두5723-2", «2003두5723-2», lawful),
  ("2003두4447-1", «2003두4447-1», unlawful),
  ("2003두6153-1", «2003두6153-1», lawful),
  ("2003두13298-1", «2003두13298-1», lawful),
  ("2003두13298-2", «2003두13298-2», undetermined),
  ("2003두8838-2", «2003두8838-2», lawful),
  ("2003두8838-3", «2003두8838-3», lawful),
  ("2003두8838-4", «2003두8838-4», lawful),
  ("2004두2356-1", «2004두2356-1», unlawful),
  ("2004두2356-2", «2004두2356-2», lawful),
  ("2005두15144-1", «2005두15144-1», unlawful),
  ("2004두14373-1", «2004두14373-1», lawful),
  ("2004두4727-2", «2004두4727-2», lawful),
  ("2004두4734-2", «2004두4734-2», lawful),
  ("2005두3714-1", «2005두3714-1», unlawful),
  ("2005두3714-3", «2005두3714-3», lawful),
  ("2005두2063-1", «2005두2063-1», lawful),
  ("2005두2063-2", «2005두2063-2», lawful),
  ("2005두2841-1", «2005두2841-1», unlawful),
  ("2005두13148-2", «2005두13148-2», lawful),
  ("2005두10071-1", «2005두10071-1», lawful),
  ("2005두5574-1", «2005두5574-1», lawful),
  ("2005두5574-2", «2005두5574-2», lawful),
  ("2004두1834-2", «2004두1834-2», unlawful),
  ("2006두8372-2", «2006두8372-2», unlawful),
  ("2006두14049-1", «2006두14049-1», unlawful),
  ("2007두10884-1", «2007두10884-1», unlawful),
  ("2007두23200-1", «2007두23200-1», lawful),
  ("2007두5646-2", «2007두5646-2», undetermined),
  ("2007두17892-1", «2007두17892-1», lawful),
  ("2007두17892-2", «2007두17892-2», unlawful),
  ("2010두8751-1", «2010두8751-1», unlawful),
  ("2008두4770-1", «2008두4770-1», lawful),
  ("2008두9140-1", «2008두9140-1», lawful),
  ("2010두4421-1", «2010두4421-1», lawful),
  ("2008두17882-2", «2008두17882-2», lawful),
  ("2008두1849-1", «2008두1849-1», lawful),
  ("2008두1849-2", «2008두1849-2», lawful),
  ("2008두4275-2", «2008두4275-2», lawful),
  ("2008두4275-3", «2008두4275-3», unlawful),
  ("2010두26988-1", «2010두26988-1», lawful),
  ("2010두26988-2", «2010두26988-2», unlawful),
  ("2011두9140-1", «2011두9140-1», unlawful),
  ("2010두28328-1", «2010두28328-1», undetermined),
  ("2012두3200-1", «2012두3200-1», lawful),
  ("2013두1850-1", «2013두1850-1», lawful),
  ("2011두22280-1", «2011두22280-1», unlawful),
  ("2013두13723-1", «2013두13723-1», unlawful),
  ("2013두13723-2", «2013두13723-2», lawful),
  ("2011두198-3", «2011두198-3», unlawful),
  ("2013두26989-1", «2013두26989-1», undetermined)
]

end VJK.Gift.Valuation.Calibration

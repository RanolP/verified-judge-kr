import VerifiedJudgeKr.Gift.Valuation

/-!
# 재산평가 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/inh60/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Gift.Valuation.Holdout

open Verdict

/-- 79누312-1 (선고 19801111). 원심은 상속세법시행령 제5조 제5항 제1호에 따라 퇴직금충당금 전액을 부채로 공제해 1주당 3,970원29전으로 평가하고, 3,000원 양수는 현저히 저렴한 대가가 아니라고 판단했다. 대법원은 퇴직급여충당금이 부채에 포함된다는 판례에 따라 원심을 지지하고 피고의 상고를 기각했다(피고의 평가·과세는 위법). -/
def «79누312-1» : Facts := { date := 19751110, method := .supplementary, asset := some .unlistedStock, supplementaryOk := some false }

/-- 80누522-2 (선고 19820209). 피고는 상속세법 시행령 제5조 제5항 나호의 보충적 방법으로 주식을 평가했다. 원심은 상속개시일에 근접한 실제 거래가격을 시가로 보아야 한다고 판단했고, 대법원은 비상장주식이라도 정상거래 가격이 객관적 교환가치를 반영하면 시가로 볼 수 있다며 원심을 지지했다. -/
def «80누522-2» : Facts := { date := 19820209, method := .supplementary, asset := some .unlistedStock, armsLength := some true, marketExists := some true }

/-- 81누82-1 (선고 19820323). 피상속인이 사망 전 1977.9.22 매매계약을 맺고 사망 당일 대금을 250,000,000원으로 증액하였으므로 원심은 이 실지매매가격을 평가액으로 보았다. 대법원은 객관적 교환가치 미반영 등 특별사정이 없는 한 그 매매가격이 시가라며 원심을 지지하고, 계약 실효 시 시가표준액에 의해야 한다는 원고 주장과 계약금 공제 주장을 배척했다. -/
def «81누82-1» : Facts := { date := 19820323, method := .sale, asset := some .land, armsLength := some true, marketExists := some true }

/-- 83누480-1 (선고 19840131). 부동산은 상속개시 당시 임대보증금 270,000,000원에 임대 중이었고 한국감정원이 1981.2.8 상속개시 당시 시가를 276,161,200원으로 평가했다. 원심은 시가 산정이 어렵지 않으므로 시가에 의해야 하고 과세시가표준액에 의할 것이 아니라고 했고, 대법원은 이를 지지하며 조세관행·금반언 주장도 배척했다. -/
def «83누480-1» : Facts := { date := 19840131, method := .appraisal, marketExists := some true }

/-- 84누322-2 (선고 19841127). 피고는 시행령 제5조 제2항 제1호 (가)목의 배율방법으로 평가했으나 시가 산정이 어려웠다는 증거가 없고 증언상 시가 산정이 어렵지 않았던 사정이 엿보인다. 원심이 배율방법 평가를 위법하다고 본 판단을 지지했고, 시가의 입증책임은 과세관청에 있다고 했다. -/
def «84누322-2» : Facts := { date := 19841127, method := .supplementary, marketExists := some true }

/-- 85누256-1 (선고 19850723). 피고는 영등포구 대 270평 1홉을 시가표준액(24,309,000원)이 아닌 1977.11.21 감정가액 40,515,000원으로 평가했고, 원심은 토지상황 불변·시가 불하락을 이유로 이를 수긍했다. 대법원은 2년 전 감정은 물가변동에 비추어 상속개시 당시 시가로 볼 수 없고 달리 시가 자료도 없다며 원심을 파기했다. 당시 법령에 평가기간 규정이 없어 ev -/
def «85누256-1» : Facts := { date := 19791231, method := .appraisal, asset := some .land, marketExists := some false }

/-- 85누208-1 (선고 19850924). 피고는 원고가 1980.3.14 동해생명 주식 15,000주를 주당 1,000원에 양도한 것을, 같은 해 경영권과 함께 총발행주식을 주당 10,300원에 양도한 거래가격을 시가로 보아 부당행위로 과세했다. 원심은 경영권 지배를 수반한 이례적 거래가격은 객관적 교환가치를 반영하는 시가가 아니라며 처분을 위법하다고 했고, 대법원이 이를 지지했다. -/
def «85누208-1» : Facts := { date := 19800314, method := .sale, asset := some .unlistedStock, armsLength := some false }

/-- 84누72-1 (선고 19860610). 피고는 한국감정원의 1981.6.17자 감정가액(235,730,410원)을 시가로 보아 과세했으나 원심은 시가 산정이 어려운 때라며 과세시가표준액에 의해야 한다고 했다. 대법원은 감정평가와 일부 임대 사실에 비추어 시가 산정이 어려운 경우가 아니었다고 보아, 감정가액을 시가로 볼 수 있는지 더 심리하라며 파기환송했다(방향은 감정가 평가 적법 쪽). -/
def «84누72-1» : Facts := { date := 19860610, method := .appraisal, asset := some .other, marketExists := some true }

/-- 86누191-3 (선고 19860819). 시행령 제5조 제5항 제1호 나목·마목에 따른 보충적 평가에서, 위법행위는 최근 3년 내 발생했으나 벌금형이 상속개시 후(1978.7.20) 확정되어 최근 3년간 손금계정에 오르지 않았으므로 순이익 공제금액이 될 수 없다고 본 원심을 지지했다(벌금 미공제 평가 적법). -/
def «86누191-3» : Facts := { date := 19860819, method := .supplementary, asset := some .unlistedStock, supplementaryOk := some true }

/-- 86누200-1 (선고 19860923). 피고는 증여일(1979.5.28)보다 50여일 앞선 4.6자 한국감정원의 대지·공장건물 감정가액으로 평가했다. 부동산 시가 상승은 공지의 사실이고 시가 하락의 특단의 사정이 없으므로 이를 증여 당시 시가로 보아야 하고 과세시가표준액에 의할 것이 아니라는 원심을 지지했다. -/
def «86누200-1» : Facts := { date := 19790528, method := .appraisal, asset := some .other, marketExists := some true }

/-- 86누361-1 (선고 19860923). 부전동 대 403㎡에 상속개시(1982.4.2) 당시 채권최고액 합계 360,000,000원의 근저당권이 있었고 과세시가표준액이 이에 못 미쳐 제9조 제4항·시행령 제5조의2 제3호에 따라 채권최고액으로 평가했다. 상속개시 후 건물이 추가담보로 제공되었으니 안분해야 한다는 원고 주장을, 공동저당 여부는 상속개시 당시 기준이라며 배척한 원심을 지지했다. -/
def «86누361-1» : Facts := { date := 19820402, method := .other, asset := some .land, supplementaryOk := some true }

/-- 86누536-1 (선고 19870623). 중곡동 대지·건물에 채권최고액 250,000,000원의 근저당권이 있었으나 원심은 상속개시 당시 시가 87,115,300원으로 보아야 한다고 했다. 대법원은 근저당 설정 재산은 반드시 현황가액과 채권최고액 중 큰 금액으로 평가해야 한다며 원심의 이 부분(원고 김종성 관련)을 파기환송했다(채권최고액 평가 적법 방향). -/
def «86누536-1» : Facts := { date := 19870623, method := .other, asset := some .other, marketExists := some true }

/-- 87누934-1 (선고 19881213). 근저당권도 저당권의 일종이므로 시행령 제5조의2 제3호는 위임 없는 무효 규정이 아니고, 조세법률주의·실질과세 원칙에도 반하지 않는다며 피고 처분을 정당하다고 본 원심을 지지했다. -/
def «87누934-1» : Facts := { date := 19881213, method := .other }

/-- 88누8463-2 (선고 19890912). 원심은 시가 산정이 어려웠다는 증거가 없고 오히려 회사 주식의 매매실례가 있으며 그 가액이 증여의제 당시 시가로 볼 여지가 있다며 보충적 평가에 의한 처분을 취소했고, 대법원이 이를 지지했다. 보충적 평가방법을 택할 수밖에 없었다는 점의 입증책임은 과세관청에 있다. -/
def «88누8463-2» : Facts := { date := 19890912, method := .supplementary, asset := some .unlistedStock, marketExists := some true }

/-- 89누6457-1 (선고 19900125). 근저당권의 채권최고액이 시가보다 높아도 그 최고액으로 평가하도록 한 규정 취지에 비추어, 원인무효로 말소되어야 할 근저당권의 채권최고액은 상속재산 가액으로 삼을 수 없다는 원심을 지지하고 피고 상고를 기각했다. -/
def «89누6457-1» : Facts := { date := 19900125, method := .other, supplementaryOk := some false }

/-- 89누7481-1 (선고 19900327). 수증자 명의 소유권이전등기 직전까지 근저당권이 유효하게 존재했다면 그 부동산은 시행령 제5조의2 제3호의 근저당권 설정 재산에 포함되고, 채권최고액이 실제가액보다 큰 예외적 경우라는 사실은 주장자가 입증해야 하는데 그런 사정이 없다며 원심을 지지했다. -/
def «89누7481-1» : Facts := { date := 19900327, method := .other }

/-- 90누1106-1 (선고 19900608). 마포구 대지 344.8㎡에 상속개시(1984.10.21) 이후인 1986.3.7~7.16 근저당권이 설정되었으므로 근저당권 설정 재산이 아니고, 채권최고액 기준 평가는 위법이다. 원심 이유에 모순이 있었으나 결론에 영향이 없다며 피고 상고를 기각했다. -/
def «90누1106-1» : Facts := { date := 19841021, method := .other, asset := some .land, supplementaryOk := some false }

/-- 90누2062-2 (선고 19900626). 시행령 제5조의2 제3호는 무효가 아니라는 원심을 지지했고, 원심은 근저당권 피담보채권최고액 합계 630,000,000원을 증여가액으로 보았다. -/
def «90누2062-2» : Facts := { date := 19900626, method := .other }

/-- 90누1939-1 (선고 19900727). 피고는 기본통칙(전후 6월 내 매매가액)에 따라 상속개시(1985.10.17) 6개월째인 1986.4.17 서울체신청에 매도한 대금 345,000,000원을 평가액으로 했다. 원심은 통칙은 구속력이 없고 시가 불변동의 입증이 없어 시가 산정이 어려운 경우이므로 배율방법에 의해야 한다며 위법이라 했고, 대법원은 이를 지지했다. 파기는 임차보증금 쟁점 때문. -/
def «90누1939-1» : Facts := { date := 19851017, method := .sale, asset := some .land, marketExists := some false }

/-- 90누4136-1 (선고 19910129). 피고는 레이코 주식 45,920주를 시행령 제5조 제5항 제1호 (나)목 산식으로 평가하면서 1987년 손금산입한 준비금 400,660,485원에 대한 장래 법인세 등을 부채로 공제하지 않았다. 원심은 부과 여부가 불확실하여 부채가 아니라며 적법하다고 했고, 대법원이 이를 지지했다. -/
def «90누4136-1» : Facts := { date := 19880501, method := .supplementary, asset := some .unlistedStock, supplementaryOk := some true }

/-- 90누8459-1 (선고 19910412). 피고는 1988.12.19 기준 감정가격으로 종로구 대지 214.9㎡를 평가했다. 대법원은 가격변동 없음을 과세관청이 입증해야 하고 기본통칙상 기간 내 감정가라는 것만으로 시가가 될 수 없으며 오히려 가격상승이 인정된다며 이 감정가를 시가로 볼 수 없다는 원심을 지지했다. 법정 평가기간 규정이 없어 evidence_in_period는 null. -/
def «90누8459-1» : Facts := { date := 19910412, method := .appraisal, asset := some .land, marketExists := some false }

/-- 90누8459-2 (선고 19910412). 원심은 소급감정이라는 이유로 증여일 기준 감정(을 제9호증)을 배척하고 처분 전부를 취소했다. 대법원은 소급감정도 시가가 될 수 있고 정당세액 초과 부분만 취소해야 하므로 다른 배척사유가 있는지 심리하라며 파기환송했다. -/
def «90누8459-2» : Facts := { date := 19910412, method := .appraisal, asset := some .land }

/-- 90누5795-2 (선고 19910423). 피고는 증여세 부과 당시(1986.12.8) 시가를 알 수 없다며 과세시가표준액으로 평가했다고 주장할 뿐 시가 산정 곤란을 입증하지 않았으므로 처분이 위법하다는 원심을 지지했다. 법원이 직권으로 시가를 산정할 필요는 없다(입증책임 불이행으로 위법). -/
def «90누5795-2» : Facts := { date := 19910423, method := .supplementary }

/-- 90누9568-1 (선고 19910514). 피고는 1988.12.20. 실제 증여세 부과 당시의 특정지역 배율방법으로 증여재산가액을 산정하였다. 원심은 과세관청이 증여재산이 있음을 알고 부과할 수 있었던 당시의 시가를 기준으로 평가했어야 한다며 처분을 위법하다고 판단했고, 대법원은 이를 정당하다고 보아 피고 상고를 기각했다. -/
def «90누9568-1» : Facts := { date := 19910514, method := .supplementary, asset := some .land, supplementaryOk := some false }

/-- 91누1394-1 (선고 19910611). 피고는 증여의제한 비상장주식 8,500주의 가액을 액면가액 기준으로 산출하여 과세표준으로 삼았다. 원심은 가액산정이 잘못되어 위법하다고 판단했고, 대법원은 매매실례가 없으면 시행령 제5조 제5항의 유가증권 평가방법에 따라야 하고 액면가액을 바로 과세표준으로 삼을 수 없다며 원심을 지지했다. -/
def «91누1394-1» : Facts := { date := 19910611, method := .other, asset := some .unlistedStock, supplementaryOk := some false }

/-- 91누4348-1 (선고 19911112). 원고들은 1988.4.8. 토지를 증여받고 신고하지 않았고, 토지 소재지는 같은 해 9.21. 특정지역으로 고시되었다. 신고기간 내에 피고가 증여사실을 알았더라도 그때 부과권을 행사할 수 없으므로 신고기간 경과 다음날인 10.9.경 기준으로 특정지역배율방법에 의해 평가한 처분이 적법하다는 원심을 지지했다. -/
def «91누4348-1» : Facts := { date := 19880408, method := .supplementary, asset := some .land, supplementaryOk := some true }

/-- 91누5891-1 (선고 19911126). 증여재산의 근저당권설정등기가 원고 앞 증여 소유권이전등기 바로 전일에 변제로 말소된 경우에도, 특별한 사정이 없는 한 채권최고액은 증여 당시 실제가액을 반영하는 최소한의 기준이므로 근저당권이 설정된 재산에 포함시켜도 된다. 같은 취지의 원심을 지지하고 원고 상고를 기각했다. -/
def «91누5891-1» : Facts := { date := 19911126, method := .other, supplementaryOk := some true }

/-- 91누12585-1 (선고 19920710). 구 상속세법 제9조 제4항·시행령 제5조의2 제3호의 채권최고액 평가 규정은 채무자와 부동산소유자가 동일인인지와 관계없이 적용된다. 같은 취지의 원심을 지지했다. -/
def «91누12585-1» : Facts := { date := 19920710, method := .other, supplementaryOk := some true }

/-- 92누4840-1 (선고 19920724). 상속재산은 주택 2동과 토지 13필지이다. 피고는 시행령 제5조 제2항 제1호의 보충적 평가방법으로 평가했으나, 시가 산정이 어렵다는 점의 입증책임은 과세관청에 있고 소송 중 제출한 소급감정서의 '거주자가 문을 열어주지 않아 감정불능'이라는 사유는 납득할 만한 감정불능 사유가 아니어서 입증되지 않았다고 보았다. 원심의 처분 위법 판단을 지지했다. -/
def «92누4840-1» : Facts := { date := 19860216, method := .supplementary, asset := some .other, marketExists := some true }

/-- 92누4840-3 (선고 19920724). 피고는 1988.11.경을 기준으로 평가했으나 1987.5.21. 이미 부동산을 상속재산으로 적시한 상속세사전안내서를 보낸 바 있어 그 이전에 상속재산을 알았다고 볼 수 있으므로, 특별한 사정이 없는 한 평가시점이 잘못되어 이 사유만으로도 처분이 위법하다고 했다. -/
def «92누4840-3» : Facts := { date := 19860216, method := .supplementary, asset := some .other, supplementaryOk := some false }

/-- 91누2137-1 (선고 19930323). 근저당권 채권최고액 평가규정은 시가주의 원칙을 보충하는 취지이므로 예외적으로 실제가액보다 큰 금액이 채권최고액인 경우 납세의무자가 이를 입증하여 그 적용을 벗어날 수 있다. 제1화영호 선박의 채권최고액이 상속개시 당시 시가보다 훨씬 크므로 시가로 평가해야 한다는 원심을 지지하고, 반대 취지의 종전 판례(86누536, 87누354, 87누934)를 폐기했다. -/
def «91누2137-1» : Facts := { date := 19930323, method := .other, asset := some .other, marketExists := some true }

/-- 92누14113-1 (선고 19930413). 부천시가 두 감정평가사합동사무소의 1990.3.20. 기준 감정액을 산술평균한 수용보상예정가액으로 협의매수에 임했고 원고들도 당초 그 가액으로 신고했다. 시간 간격이 1개월 남짓이고 매수자 입장에서 제시된 가액이며 급격한 지가상승 사정의 자료가 없으므로 상속개시 당시 시가로 본 원심을 지지했다. (당시 법령에 평가기간 규정은 없으며 evidence_in_p -/
def «92누14113-1» : Facts := { date := 19900212, method := .auction, asset := some .land, inPeriod := some true, armsLength := some true, marketExists := some true }

/-- 92누13240-3 (선고 19930514). 예식장의 전화가입권·차량운반구·시설장치·비품은 건물과 일체라고 볼 자료가 없어 별도 상속재산이고, 대차대조표상 가액은 상속개시 직전인 1987.12.31. 기준이며 피상속인이 소득세 신고 시 스스로 신고한 감가상각 후 가액으로 보이므로 이를 평가액으로 한 피고의 조처가 타당하다고 했다. 원심 이유설시는 다소 미흡하나 결과는 정당하다고 보았다. -/
def «92누13240-3» : Facts := { date := 19930514, method := .other, asset := some .other, inPeriod := some true }

/-- 92누13240-6 (선고 19930514). 상속부동산(별지목록 1, 2)이 1988.4.3. 및 4.21. 매도되었고, 매도시기가 상속개시일로부터 10일 정도 또는 1개월이 채 안 된 때이며 그 사이 가격변동을 추인할 특별한 사정이 없으므로 그 매매가격을 상속개시 당시 시가로 본 원심을 정당하다고 했다. (당시 법령상 평가기간 규정은 없음; evidence_in_period=true는 시간 간격을  -/
def «92누13240-6» : Facts := { date := 19930514, method := .sale, inPeriod := some true, marketExists := some true }

/-- 93누2025-1 (선고 19930727). 원고가 증여받은 토지를 포함한 인접 4필지를 증여일 5일 후 총 122억원(계약금 20억원 당일, 중도금 60억원 2년 후, 잔금 42억원은 2년 6개월 후 오피스텔 소유권이전으로 갈음)에 공영토건에 매도했다. 이 대금이 특별사정에 따른 가격이 아니라 정상거래 가격이므로 중간이자를 공제하고 4필지 기준시가 비율로 안분한 금액을 시가로 본 처분이 적법하다는  -/
def «93누2025-1» : Facts := { date := 19930727, method := .sale, asset := some .land, inPeriod := some true, armsLength := some true, marketExists := some true }

/-- 93누18891-1 (선고 19931210). 피고는 원고가 아버지로부터 증여받은 비상장주식 8,280주를 시행령 제5조 제5항 제1호 나목의 보충적 평가방법으로 평가했다. 1989.6.10. 외국인 투자가가 투자원본 회수를 위해 대표이사에게 액면가로 양도한 거래는 특수한 상황의 거래로 시가를 반영하지 않는다(원심도 같은 판단). 원심이 시가로 본 증권회사 감정가액(1주당 37,594원)은 유가증권분석 -/
def «93누18891-1» : Facts := { date := 19891030, method := .supplementary, asset := some .unlistedStock, armsLength := some false, marketExists := some false }

/-- 93누20221-1 (선고 19931228). 원고들은 1990.9.13. 토지 27필지를 상속하고 신고하지 않았고 피고는 1992.7.2. 개별공시지가로 평가해 과세했다. 구 상속세법 제9조 제2항 본문·단서는 평가방법 규정일 뿐 신고의무를 면제하지 않으므로, 신고된 경우에 관한 부칙 제2항(종전 과세시가표준액)을 적용할 것이 아니라 상속개시 당시 시행령에 따라 개별공시지가로 평가해야 한다는 원심을  -/
def «93누20221-1» : Facts := { date := 19900913, method := .supplementary, asset := some .land, supplementaryOk := some true }

/-- 93누20221-2 (선고 19931228). 부칙 제2항은 시행령 제5조의 평가방법에 관한 경과조치로서 모법의 위임이 필요 없고, 부칙 제1항이 공포일부터 시행한다고 규정한 점에 비추어 납세자에게 불리하거나 비합리적이지 않아 무효가 아니라는 원심을 지지했다. -/
def «93누20221-2» : Facts := { date := 19900913, method := .supplementary, asset := some .land, supplementaryOk := some true }

/-- 94누3032-1 (선고 19941028). 시행령 제5조 제2항 제1호 (가)목은 시가주의 원칙에 접근하려는 취지의 규정이고, 국세청장의 특정지역 기준시가액표는 특정지역 선정과 적용배율을 결정하는 것에 불과하여 효력이 없다거나 실질과세원칙에 반한다고 볼 수 없다고 했다. -/
def «94누3032-1» : Facts := { date := 19941028, method := .supplementary, asset := some .land, supplementaryOk := some true }

/-- 94누3032-2 (선고 19941028). 피고는 상속세법 기본통칙 39…9 제1항 각호에 해당하지 않는다는 이유로 배율방법을 적용했다고 주장할 뿐 시가 산정이 어려운 사정을 주장·입증하지 않았다. 원심이 시가산정 곤란을 전제로 처분을 정당하다고 본 것은 입증책임 법리 오해라며 파기환송했다. -/
def «94누3032-2» : Facts := { date := 19941028, method := .supplementary, asset := some .land, marketExists := some true }

/-- 94누14896-1 (선고 19950310). 부칙 제2항은 조세징수에 협력하는 납세자를 우대하고 성실신고를 유도하기 위한 평가방법 경과조치 특례로서 모법 위임이 필요 없고 평등권에 위배되지 않는다는 종전 판례를 유지했다. 구 상속세법 제9조 제2항 본문에 대한 헌법재판소 위헌결정이 있어도 달리 볼 것이 아니라고 했다. -/
def «94누14896-1» : Facts := { date := 19950310, method := .supplementary, asset := some .land, supplementaryOk := some true }

/-- 94누14896-2 (선고 19950310). 시행령 제5조 제2항 제1호 (가)목이 토지 시가 산정 곤란 시 개별공시지가에 의하도록 한 것은 시가주의 원칙에 근접하려는 취지로서 조세법률주의에 위배되지 않으며, 지가공시법 국회 심의과정의 조항 삭제도 결론을 바꾸지 않는다고 했다. -/
def «94누14896-2» : Facts := { date := 19950310, method := .supplementary, asset := some .land, supplementaryOk := some true }

/-- 94누14896-3 (선고 19950310). 피고가 토지 시가를 산정하기 어려워 개별공시지가로 평가할 수밖에 없었다는 원심의 사실인정과 이에 따른 과세처분 적법 판단에 채증법칙 위배나 법리오해가 없다고 했다. -/
def «94누14896-3» : Facts := { date := 19950310, method := .supplementary, asset := some .land, marketExists := some false, supplementaryOk := some true }

/-- 94누8402-3 (선고 19950630). 피고는 과세처분 시 임야·상가를 기준시가로 평가했으나 소송에서 취득가액이 시가라고 주장했고, 원고들은 1988.4.19. 임야 1억 5,000만원, 5.24. 상가 9,800만원 매수 증거를 냈다. 매매가 상속개시 3~4개월 전이고 원심도 비슷한 시기 매수한 여관의 취득가액을 시가로 인정한 점에서 취득가액을 시가로 볼 여지가 충분한데, 원심이 시가를 심리하 -/
def «94누8402-3» : Facts := { date := 19880902, method := .supplementary, asset := some .other }

/-- 95누5301-3 (선고 19960510). 피고는 한국중공업 명의로 등기된 사옥을 한라건설 자산으로 보고 저당권 채권최고액을 적용해 1주당 1,637원으로 평가했다. 사옥은 한국중공업이 점유·사용하고 재산세를 내며, 한라건설은 소유권 회복 소송을 위해 대차대조표에 계상했을 뿐 감가상각 등 세무계산을 하지 않았으므로 자산으로 취급할 수 없다는 원심을 지지했다(법인세 저가양도 판정에서의 주식 평가). -/
def «95누5301-3» : Facts := { date := 19860911, method := .supplementary, asset := some .unlistedStock, supplementaryOk := some false }

/-- 95누5301-4 (선고 19960510). 원고는 1988.5.25.과 6.25. 현대해상화재보험 주식을 특수관계자에게 주당 10,000원에 양도했고, 피고는 1989.7.10. 기업공개 시 공모가액 26,000원(유가증권분석기준에 따라 주간사회사와 협의로 결정)을 양도 당시 시가로 보았다. 양도 당시 교환가치를 반영한 거래실례가 없고, 공모가액은 상당한 시차를 둔 공모단계의 상대가치·시장상황을 고 -/
def «95누5301-4» : Facts := { date := 19880525, method := .other, asset := some .unlistedStock, inPeriod := some false, marketExists := some false }

/-- 95누5301-6 (선고 19960510). 피고는 현대엔진 주식을 시행령 제5조 제5항으로 평가하면서 제9조 제4항·시행령 제5조의2를 적용해 1주당 11,593원으로 산정했다. 이 규정은 주식 자체에 질권·양도담보가 설정된 경우에만 적용되고 순자산가액 평가에는 적용되지 않으며, 법인세법시행규칙 제16조의2에 의한 평가라도 같다고 하여 피고 상고를 배척했다. -/
def «95누5301-6» : Facts := { date := 19880531, method := .supplementary, asset := some .unlistedStock, supplementaryOk := some false }

/-- 96누4411-1 (선고 19960823). 피고는 증여일 1993.4.24. 당시 고시되어 있던 1992년도 개별공시지가로 평가했다. 개별공시지가는 공시기준일(1.1.) 기준으로 효력이 있으므로 증여 후 고시된 당해연도 개별공시지가가 증여 당시 현황을 더 적정히 반영하며, 납세자에게 유리하게 낮아진 경우 당해연도 공시지가로 평가해야 한다. 상속개시일 현재 고시된 공시지가에 의한다는 기본통칙은 법규가 -/
def «96누4411-1» : Facts := { date := 19930424, method := .supplementary, asset := some .land, supplementaryOk := some false }

/-- 96누2392-1 (선고 19970211). 환송 후 원심은 외국인 투자가가 투자원본 회수를 위해 주식 전부를 내국인에게 처분한 특수한 상황의 거래가격은 시가를 반영하지 않고, 한신증권·대신증권의 감정가액은 객관적·합리적 평가로 보기 어렵다며 배척했고, 대법원은 이를 옳다고 하여 원고 상고를 기각했다. -/
def «96누2392-1» : Facts := { date := 19970211, method := .supplementary, asset := some .unlistedStock, armsLength := some false, marketExists := some false }

/-- 96누10423-1 (선고 19970711). 원심은 원고들이 처분 후 개인적으로 의뢰한 한국감정원 소급감정가액이 개별공시지가의 72% 정도에 불과하고 장차 공시지가 상당 보상을 받을 수 있는 점을 고려하지 않았다며 배척하고 개별공시지가에 의한 평가를 유지했다. 대법원은 공법상 제한 토지의 교환가격은 보상금이 구체적으로 산정되는 등 특별한 사정이 없으면 제한 상태에서 형성되므로 감정가액도 이를 고려해야 -/
def «96누10423-1» : Facts := { date := 19970711, method := .supplementary, asset := some .land }

/-- 96누15626-1 (선고 19970909). 원심은 보호구역 지정은 없으나 1979.경부터 군사시설이 설치되어 거래가 전혀 없는 토지는 지정 토지와 같은 제한을 받으므로 특수배율을 적용해야 한다고 했다. 대법원은 적용특례는 군사시설보호법상 제한을 받는 지정 토지의 세부담 완화 취지이므로 지정되지 않은 토지에는 그 제한이 따르지 않아 특수배율을 적용할 수 없다며 원심을 파기환송했다(피고의 일반배율 적용 -/
def «96누15626-1» : Facts := { date := 19970909, method := .supplementary, asset := some .land, supplementaryOk := some true }

/-- 97누8366-2 (선고 19971226). 피고는 임대료·임대보증금 환산가액으로 평가했다. 제9조 제4항은 시가주의를 보충하는 규정이므로 환산가액이 실제 시가보다 큼을 납세의무자가 입증하면 적용되지 않고 시가가 가액이 된다. 감정평가법인 소속 원심 감정인이 비교표준지 선정, 개별요인 비교, 지가변동률·인근 거래실례를 참작해 상속개시 당시 기준으로 한 소급감정가액을 시가로 본 원심을 지지했다. -/
def «97누8366-2» : Facts := { date := 19971226, method := .other, marketExists := some true }

/-- 97누10765-1 (선고 19980710). 상속개시일 1994.6.28.로부터 약 4개월 25일 후인 11.22. 재개발사업 시행자인 소외 회사에 96억 6,000만원에 매도되었다. 원심은 그 사이 가격변동이 없다며 매매가액을 시가로 보았으나, 1994.4.30. 기준 두 감정평가법인 감정평균은 63억 7,034만 7,000원에 불과하고 시행자가 주변 토지를 다 매수한 뒤 사업 일정상 필요로 매수한 -/
def «97누10765-1» : Facts := { date := 19940628, method := .sale, armsLength := some false }

/-- 98두2157-2 (선고 19981211). 순자산가액평가법은 청산가치를 전제로 하므로 사용인 전원 퇴직 시 퇴직금추계액 전액이 부채로 공제되어야 하고, 50/100만 부채로 규정한 시행규칙 제5조 제3항 제3호는 위임 없이 납세자에게 불리하게 범위를 축소하여 무효이다. 피고들이 50/100만 공제한 것으로 보이는데도 원심이 이를 심리하지 않고 법인장부에 의해 적정 평가했다며 원고 주장을 배척한 것은 -/
def «98두2157-2» : Facts := { date := 19981211, method := .supplementary, asset := some .unlistedStock, supplementaryOk := some false }

/-- 99두1595-2 (선고 19990427). 피고는 상속인들이 신고한 중앙감정평가법인 평가액(제1토지 22억 1,112만원)으로 과세했다가 지방국세청 감사 지적 후 개별공시지가(38억 8,440만원)로 증액경정했다. 원심은 보충적 평가를 택할 수밖에 없었다는 피고의 입증이 없어 위법하고, 원고 측 두 감정평가액은 시가가 아니며 피고가 제출한 한국감정원 평가액(27억 8,880만원)이 객관적·합리적 시 -/
def «99두1595-2» : Facts := { date := 19990427, method := .supplementary, asset := some .land, marketExists := some true }

theorem «79누312-1_ok» : calibrated «79누312-1» = unlawful := by decide
theorem «80누522-2_ok» : calibrated «80누522-2» = unlawful := by decide
theorem «81누82-1_ok» : calibrated «81누82-1» = lawful := by decide
theorem «83누480-1_ok» : calibrated «83누480-1» = lawful := by decide
theorem «84누322-2_ok» : calibrated «84누322-2» = unlawful := by decide
theorem «85누256-1_ok» : calibrated «85누256-1» = unlawful := by decide
theorem «85누208-1_ok» : calibrated «85누208-1» = unlawful := by decide
theorem «84누72-1_fail» : calibrated «84누72-1» ≠ undetermined := by decide
theorem «86누191-3_ok» : calibrated «86누191-3» = lawful := by decide
theorem «86누200-1_ok» : calibrated «86누200-1» = lawful := by decide
theorem «86누361-1_ok» : calibrated «86누361-1» = lawful := by decide
theorem «86누536-1_ok» : calibrated «86누536-1» = lawful := by decide
theorem «87누934-1_ok» : calibrated «87누934-1» = lawful := by decide
theorem «88누8463-2_ok» : calibrated «88누8463-2» = unlawful := by decide
theorem «89누6457-1_ok» : calibrated «89누6457-1» = unlawful := by decide
theorem «89누7481-1_ok» : calibrated «89누7481-1» = lawful := by decide
theorem «90누1106-1_ok» : calibrated «90누1106-1» = unlawful := by decide
theorem «90누2062-2_ok» : calibrated «90누2062-2» = lawful := by decide
theorem «90누1939-1_ok» : calibrated «90누1939-1» = unlawful := by decide
theorem «90누4136-1_ok» : calibrated «90누4136-1» = lawful := by decide
theorem «90누8459-1_ok» : calibrated «90누8459-1» = unlawful := by decide
theorem «90누8459-2_fail» : calibrated «90누8459-2» ≠ undetermined := by decide
theorem «90누5795-2_fail» : calibrated «90누5795-2» ≠ unlawful := by decide
theorem «90누9568-1_ok» : calibrated «90누9568-1» = unlawful := by decide
theorem «91누1394-1_ok» : calibrated «91누1394-1» = unlawful := by decide
theorem «91누4348-1_ok» : calibrated «91누4348-1» = lawful := by decide
theorem «91누5891-1_ok» : calibrated «91누5891-1» = lawful := by decide
theorem «91누12585-1_ok» : calibrated «91누12585-1» = lawful := by decide
theorem «92누4840-1_ok» : calibrated «92누4840-1» = unlawful := by decide
theorem «92누4840-3_ok» : calibrated «92누4840-3» = unlawful := by decide
theorem «91누2137-1_fail» : calibrated «91누2137-1» ≠ unlawful := by decide
theorem «92누14113-1_ok» : calibrated «92누14113-1» = lawful := by decide
theorem «92누13240-3_ok» : calibrated «92누13240-3» = lawful := by decide
theorem «92누13240-6_ok» : calibrated «92누13240-6» = lawful := by decide
theorem «93누2025-1_ok» : calibrated «93누2025-1» = lawful := by decide
theorem «93누18891-1_ok» : calibrated «93누18891-1» = lawful := by decide
theorem «93누20221-1_ok» : calibrated «93누20221-1» = lawful := by decide
theorem «93누20221-2_ok» : calibrated «93누20221-2» = lawful := by decide
theorem «94누3032-1_ok» : calibrated «94누3032-1» = lawful := by decide
theorem «94누3032-2_ok» : calibrated «94누3032-2» = unlawful := by decide
theorem «94누14896-1_ok» : calibrated «94누14896-1» = lawful := by decide
theorem «94누14896-2_ok» : calibrated «94누14896-2» = lawful := by decide
theorem «94누14896-3_ok» : calibrated «94누14896-3» = lawful := by decide
theorem «94누8402-3_fail» : calibrated «94누8402-3» ≠ undetermined := by decide
theorem «95누5301-3_ok» : calibrated «95누5301-3» = unlawful := by decide
theorem «95누5301-4_ok» : calibrated «95누5301-4» = unlawful := by decide
theorem «95누5301-6_ok» : calibrated «95누5301-6» = unlawful := by decide
theorem «96누4411-1_ok» : calibrated «96누4411-1» = unlawful := by decide
theorem «96누2392-1_ok» : calibrated «96누2392-1» = lawful := by decide
theorem «96누10423-1_fail» : calibrated «96누10423-1» ≠ undetermined := by decide
theorem «96누15626-1_ok» : calibrated «96누15626-1» = lawful := by decide
theorem «97누8366-2_fail» : calibrated «97누8366-2» ≠ unlawful := by decide
theorem «97누10765-1_ok» : calibrated «97누10765-1» = unlawful := by decide
theorem «98두2157-2_ok» : calibrated «98두2157-2» = unlawful := by decide
theorem «99두1595-2_ok» : calibrated «99두1595-2» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «79누312-1_literal» : literal «79누312-1» = unlawful := by decide
theorem «80누522-2_literal» : literal «80누522-2» = unlawful := by decide
theorem «81누82-1_literal» : literal «81누82-1» = lawful := by decide
theorem «83누480-1_literal» : literal «83누480-1» = lawful := by decide
theorem «84누322-2_literal» : literal «84누322-2» = unlawful := by decide
theorem «85누256-1_literal» : literal «85누256-1» = unlawful := by decide
theorem «85누208-1_literal» : literal «85누208-1» = unlawful := by decide
theorem «84누72-1_literal_fails» : literal «84누72-1» ≠ undetermined := by decide
theorem «86누191-3_literal» : literal «86누191-3» = lawful := by decide
theorem «86누200-1_literal» : literal «86누200-1» = lawful := by decide
theorem «86누361-1_literal» : literal «86누361-1» = lawful := by decide
theorem «86누536-1_literal» : literal «86누536-1» = lawful := by decide
theorem «87누934-1_literal» : literal «87누934-1» = lawful := by decide
theorem «88누8463-2_literal» : literal «88누8463-2» = unlawful := by decide
theorem «89누6457-1_literal» : literal «89누6457-1» = unlawful := by decide
theorem «89누7481-1_literal» : literal «89누7481-1» = lawful := by decide
theorem «90누1106-1_literal» : literal «90누1106-1» = unlawful := by decide
theorem «90누2062-2_literal» : literal «90누2062-2» = lawful := by decide
theorem «90누1939-1_literal» : literal «90누1939-1» = unlawful := by decide
theorem «90누4136-1_literal» : literal «90누4136-1» = lawful := by decide
theorem «90누8459-1_literal» : literal «90누8459-1» = unlawful := by decide
theorem «90누8459-2_literal_fails» : literal «90누8459-2» ≠ undetermined := by decide
theorem «90누5795-2_literal_fails» : literal «90누5795-2» ≠ unlawful := by decide
theorem «90누9568-1_literal» : literal «90누9568-1» = unlawful := by decide
theorem «91누1394-1_literal» : literal «91누1394-1» = unlawful := by decide
theorem «91누4348-1_literal» : literal «91누4348-1» = lawful := by decide
theorem «91누5891-1_literal» : literal «91누5891-1» = lawful := by decide
theorem «91누12585-1_literal» : literal «91누12585-1» = lawful := by decide
theorem «92누4840-1_literal» : literal «92누4840-1» = unlawful := by decide
theorem «92누4840-3_literal» : literal «92누4840-3» = unlawful := by decide
theorem «91누2137-1_literal_fails» : literal «91누2137-1» ≠ unlawful := by decide
theorem «92누14113-1_literal» : literal «92누14113-1» = lawful := by decide
theorem «92누13240-3_literal» : literal «92누13240-3» = lawful := by decide
theorem «92누13240-6_literal» : literal «92누13240-6» = lawful := by decide
theorem «93누2025-1_literal» : literal «93누2025-1» = lawful := by decide
theorem «93누18891-1_literal» : literal «93누18891-1» = lawful := by decide
theorem «93누20221-1_literal» : literal «93누20221-1» = lawful := by decide
theorem «93누20221-2_literal» : literal «93누20221-2» = lawful := by decide
theorem «94누3032-1_literal» : literal «94누3032-1» = lawful := by decide
theorem «94누3032-2_literal» : literal «94누3032-2» = unlawful := by decide
theorem «94누14896-1_literal» : literal «94누14896-1» = lawful := by decide
theorem «94누14896-2_literal» : literal «94누14896-2» = lawful := by decide
theorem «94누14896-3_literal» : literal «94누14896-3» = lawful := by decide
theorem «94누8402-3_literal_fails» : literal «94누8402-3» ≠ undetermined := by decide
theorem «95누5301-3_literal» : literal «95누5301-3» = unlawful := by decide
theorem «95누5301-4_literal» : literal «95누5301-4» = unlawful := by decide
theorem «95누5301-6_literal» : literal «95누5301-6» = unlawful := by decide
theorem «96누4411-1_literal» : literal «96누4411-1» = unlawful := by decide
theorem «96누2392-1_literal» : literal «96누2392-1» = lawful := by decide
theorem «96누10423-1_literal_fails» : literal «96누10423-1» ≠ undetermined := by decide
theorem «96누15626-1_literal» : literal «96누15626-1» = lawful := by decide
theorem «97누8366-2_literal_fails» : literal «97누8366-2» ≠ unlawful := by decide
theorem «97누10765-1_literal» : literal «97누10765-1» = unlawful := by decide
theorem «98두2157-2_literal» : literal «98두2157-2» = unlawful := by decide
theorem «99두1595-2_literal» : literal «99두1595-2» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("79누312-1", «79누312-1», unlawful),
  ("80누522-2", «80누522-2», unlawful),
  ("81누82-1", «81누82-1», lawful),
  ("83누480-1", «83누480-1», lawful),
  ("84누322-2", «84누322-2», unlawful),
  ("85누256-1", «85누256-1», unlawful),
  ("85누208-1", «85누208-1», unlawful),
  ("84누72-1", «84누72-1», undetermined),
  ("86누191-3", «86누191-3», lawful),
  ("86누200-1", «86누200-1», lawful),
  ("86누361-1", «86누361-1», lawful),
  ("86누536-1", «86누536-1», lawful),
  ("87누934-1", «87누934-1», lawful),
  ("88누8463-2", «88누8463-2», unlawful),
  ("89누6457-1", «89누6457-1», unlawful),
  ("89누7481-1", «89누7481-1», lawful),
  ("90누1106-1", «90누1106-1», unlawful),
  ("90누2062-2", «90누2062-2», lawful),
  ("90누1939-1", «90누1939-1», unlawful),
  ("90누4136-1", «90누4136-1», lawful),
  ("90누8459-1", «90누8459-1», unlawful),
  ("90누8459-2", «90누8459-2», undetermined),
  ("90누5795-2", «90누5795-2», unlawful),
  ("90누9568-1", «90누9568-1», unlawful),
  ("91누1394-1", «91누1394-1», unlawful),
  ("91누4348-1", «91누4348-1», lawful),
  ("91누5891-1", «91누5891-1», lawful),
  ("91누12585-1", «91누12585-1», lawful),
  ("92누4840-1", «92누4840-1», unlawful),
  ("92누4840-3", «92누4840-3», unlawful),
  ("91누2137-1", «91누2137-1», unlawful),
  ("92누14113-1", «92누14113-1», lawful),
  ("92누13240-3", «92누13240-3», lawful),
  ("92누13240-6", «92누13240-6», lawful),
  ("93누2025-1", «93누2025-1», lawful),
  ("93누18891-1", «93누18891-1», lawful),
  ("93누20221-1", «93누20221-1», lawful),
  ("93누20221-2", «93누20221-2», lawful),
  ("94누3032-1", «94누3032-1», lawful),
  ("94누3032-2", «94누3032-2», unlawful),
  ("94누14896-1", «94누14896-1», lawful),
  ("94누14896-2", «94누14896-2», lawful),
  ("94누14896-3", «94누14896-3», lawful),
  ("94누8402-3", «94누8402-3», undetermined),
  ("95누5301-3", «95누5301-3», unlawful),
  ("95누5301-4", «95누5301-4», unlawful),
  ("95누5301-6", «95누5301-6», unlawful),
  ("96누4411-1", «96누4411-1», unlawful),
  ("96누2392-1", «96누2392-1», lawful),
  ("96누10423-1", «96누10423-1», undetermined),
  ("96누15626-1", «96누15626-1», lawful),
  ("97누8366-2", «97누8366-2», unlawful),
  ("97누10765-1", «97누10765-1», unlawful),
  ("98두2157-2", «98두2157-2», unlawful),
  ("99두1595-2", «99두1595-2», unlawful)
]

end VJK.Gift.Valuation.Holdout

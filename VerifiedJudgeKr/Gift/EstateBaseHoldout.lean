import VerifiedJudgeKr.Gift.EstateBase

/-!
# 상속세 과세가액 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/inh13/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Gift.EstateBase.Holdout

open Verdict

/-- 77누304-1 (선고 19790612). 대법원은 상속개시 전 1년 이내에 증여한 재산은 증여가 없는 것으로 보고 상속재산과 함께 과세가액 산정의 기초로 삼는다고 하여, 증여재산을 상속재산에 합산한 원심을 정당하다고 하고 원고들 상고를 기각하였다. 상속세가 상속재산을 초과하게 되더라도 불합리하거나 재산권 보장에 배치되지 않는다고 하였다. 파기환송은 쟁점 4(피고 상고) 때문이다. -/
def «77누304-1» : Facts := { kind := .giftAdd, deathHi := 19790612, withinPeriod := some true }

/-- 83누145-2 (선고 19840327). 소외 유병호 등 3인은 상속개시 당시 근속기간이 1년 미만이어서 퇴직금 지급대상이 아님이 분명하므로 그 퇴직금은 상속개시 당시 현존하거나 확정될 수 있는 채무로 볼 수 없다고 하여, 같은 취지의 원심을 정당하다고 하고 원고 상고를 기각하였다. 금액은 판결문에 없다. -/
def «83누145-2» : Facts := { kind := .deduction, deathLo := 19800922, deathHi := 19800922, officeDeducted := some false, proven := some false, item := some .debt }

/-- 83누710-3 (선고 19840327). 원심은 건물이 소외 2가 1976. 5. 24. 자기 자금으로 건축한 것이라며 가산할 증여재산이 아니라고 하였다. 대법원은 소외 2가 일정한 직업과 수입이 없고 건물 부지와 구 건물이 피상속인 소유이므로 자금출처에 관한 납득할 만한 입증이 없는 한 피상속인으로부터 증여받은 재산으로 보아 구 상속세법 제4조 제1항에 의하여 상속재산가액에 포함시켜야 한다고 하 -/
def «83누710-3» : Facts := { kind := .giftAdd, deathHi := 19840327, giftProven := some true }

/-- 83누710-4 (선고 19840327). 원심은 위 차용금 채무가 사망 당시 잔존한다고 인정하였다. 대법원은 등기부상 공장건물과 대지가 1976. 6. 30. 매매를 원인으로 이전된 이상 그 뒤인 1976. 9.경 공장경영자금으로 10,000,000원을 차용하였다는 것은 등기부상 매매일자가 실제와 다르다는 등 특단의 사정이 없는 한 증거 내용과 모순된다고 하여 파기환송하였다. office_dedu -/
def «83누710-4» : Facts := { kind := .deduction, deathHi := 19840327, officeDeducted := some false, item := some .debt }

/-- 85누760-3 (선고 19860311). 원심은 주채무자 회사가 부채과다로 변제능력을 상실하여 사실상 변제불능이어서 구상권 행사가 불가능하다고 확정하고 25,590,372원을 상속재산가액에서 공제하였다. 대법원은 회사가 1981. 11. 부도로 폐업하고 자산도 실재하지 않으며 법인세적까지 제각된 사실에 비추어 원심 판단을 수긍하고 피고 상고를 기각하였다. office_deducted는 피고가 원심 -/
def «85누760-3» : Facts := { kind := .deduction, deathHi := 19860311, officeDeducted := some false, principalInsolvent := some true, item := some .guaranty }

/-- 85누928-1 (선고 19860722). 대여자들이 피상속인과 각별한 친분·고용관계에 있고, 차용 당시 증서가 없다가 사망에 임박하여 약속어음을 발행하였으며, 피상속인이 상당한 재력을 가지고 기업에 35,854,148원의 현금·예금잔고가 있었던 점에 비추어 과세가액을 줄이기 위한 허위가공의 채무라고 의심하기에 충분하다고 하였다. 사망 후 지급명령이나 의제자백 패소판결이 있었다는 사정은 그 의심을  -/
def «85누928-1» : Facts := { kind := .deduction, deathLo := 19830105, deathHi := 19830105, officeDeducted := some false, proven := some false, item := some .debt }

/-- 88누3185-2 (선고 19890214). 피상속인은 1983. 3. 15. 사망하였고 그로부터 1년 이전인 1982. 2. 20. 대지 483평을 매각하였으므로, 중도금을 사망 전 1년 이내에 수령하였다고 하여 그 중도금 상당을 제7조의2 제1항에 의하여 상속재산에 포함시킬 수 없다고 하여 피고 상고이유 제1점을 배척하였다(피고 상고기각). 금액은 판결문에 없다. threshold_met=fals -/
def «88누3185-2» : Facts := { kind := .presumed, deathLo := 19830315, deathHi := 19830315, thresholdMet := some false }

/-- 89누510-1 (선고 19890912). 원고는 산입된 109,041,373원 중 48,000,000원은 소외 신성의, 36,000,000원은 소외 김병곤에 대한 채무변제에 사용하였다고 주장하였으나, 원심은 그 증거들을 믿지 않고 위 금액을 산입한 처분이 적법하다고 하였고 대법원은 이를 정당하다고 하였다. 제7조의2 제1항이 재산권 보장에 관한 헌법정신에 위배되어 무효라는 주장도 배척하였다. 1년 -/
def «89누510-1» : Facts := { kind := .presumed, deathHi := 19890912, usageClear := some false, unexplained := some 109041373, included := some 109041373 }

/-- 89누1490-1 (선고 19891212). 원심은 대출금이 선이자 521,328원을 뺀 나머지가 소외 이왕강(24,478,672원)·이기성(25,000,000원)의 예금구좌에 입금된 사실만으로 용도가 명백하다고 보아 산입이 위법하다고 하였다. 대법원은 변제하였다는 위 채무의 존재가 확인되지 않으면 시행령 제3조 제3항 제4호에 비추어 용도가 객관적으로 명백하지 않은 경우에 해당할 수 있으므로 먼저  -/
def «89누1490-1» : Facts := { kind := .presumed, deathHi := 19891212, amt1y := some 50000000, included := some 27636270 }

/-- 89누1490-2 (선고 19891212). 원심이 거시한 증거에 의하면 소외 김영에 대한 15,000,000원 채무 중 상속개시 당시 8,000,000원이 남아 있었던 사실이 적법하게 인정된다고 하여 피고의 이 부분 상고를 기각하였다. office_deducted는 피고가 원심의 채무 인정을 상고이유로 다툰 데서 적은 것이다. -/
def «89누1490-2» : Facts := { kind := .deduction, deathHi := 19891212, officeDeducted := some false, proven := some true, item := some .debt }

/-- 89누5577-1 (선고 19891226). 원고는 피상속인(모)이 매매대금 중 80,000,000원을 소외 김순만 목사에게 기증하였다고 주장하였으나, 원심은 상속세가 문제되자 헌금하겠다며 미리 확인서를 받고는 헌금하지 않은 사실을 인정하여 용도가 불명하다고 하였고 대법원은 이를 옳다고 하였다. 제7조의2가 위헌이라는 주장도 배척하였다. 처분이 산입한 금액, 처분 총액, 상속개시일은 판결문에 따로 적 -/
def «89누5577-1» : Facts := { kind := .presumed, deathHi := 19891226, usageClear := some false, unexplained := some 80000000 }

/-- 89누6402-2 (선고 19900209). 원심은 1억원은 종전 생활비 차용금과 상계하고 6천만원 중 2천만원은 자동차 구입, 4천만원은 생활비에 충당하여 용도가 명백하다며 산입할 수 없다고 하였다. 대법원은 자동차 구입비 2천만원은 용도가 명백하지만 생활비로 약 1억 4천만원을 소비하였다는 점은 증언이 다른 판결의 사실인정·다른 증언과 엇갈리고 수긍하기 어려워 용도가 객관적으로 명백하다고 하기 어 -/
def «89누6402-2» : Facts := { kind := .presumed, deathHi := 19900209, usageClear := some false, unexplained := some 140000000 }

/-- 89누3311-1 (선고 19900323). 원고들은 차용금 채무를 합계 6천만원으로 신고하였고 피고는 1년 이내 5천만원 이상 채무로서 용도가 명백하지 않다며 전부 산입하였다. 원심은 은행차용금 3천만원을 소외 2에게 변제하였다는 주장을 증거 부족으로 배척하였으나, 대법원은 수표·어음, 약정서, 영수증, 부채증명 등과 증언을 종합하면 그 주장사실을 충분히 인정할 수 있어 용도가 객관적으로 명백하므로 -/
def «89누3311-1» : Facts := { kind := .presumed, deathHi := 19900323, usageClear := some true, amt1y := some 60000000, unexplained := some 30000000, included := some 60000000 }

/-- 92누4413-2 (선고 19920925). 대법원은 제7조의2 제1항이 실질적인 입증책임의 전환을 인정한 규정으로서 5천만원 이상일 경우 용도를 입증하지 못한 부분 전부가 산입된다고 하여 같은 취지의 원심을 정당하다고 하고, 5천만원 이상 부분만 산입된다는 원고 주장을 독자적 견해라며 배척하였다. 구체적 금액과 상속개시일은 판결문에 없다. -/
def «92누4413-2» : Facts := { kind := .presumed, deathHi := 19920925, thresholdMet := some true, usageClear := some false }

/-- 92누10197-2 (선고 19921009). 원고들은 산입된 2억 2,500만 원 중 97,640,000원과 94,575,343원이 소외 3·소외 4에 대한 채무변제에 쓰였다고 주장했으나 원심은 증거를 믿지 않아 배척하였고 대법원은 이를 정당하다고 하였다. 매각대금이 제3자에게 입금교부된 사실만 있고 그 제3자에 대한 채무의 존재가 구체적으로 확인되지 않으므로 용도가 객관적으로 명백하지 아니한 경우에 -/
def «92누10197-2» : Facts := { kind := .presumed, deathHi := 19921009, usageClear := some false, unexplained := some 225000000, included := some 225000000 }

/-- 94누9719-1 (선고 19950314). 피고가 부동산 매각 잔금 상당액을 상속재산가액에 포함시킨 것은 위법하다고 본 원심을 정당하다고 하고 피고의 이 부분 상고이유를 배척하였다. 매각일자가 상속개시일 전 2년 이내가 아니면 중도금·잔금을 2년 이내에 받았더라도 산입할 수 없다는 것이다(금액 기준이 아니라 기간 기준 미해당). 금액은 판결문에 없다. 판결 전체는 다른 쟁점(주식 평가) 때문에 파기 -/
def «94누9719-1» : Facts := { kind := .presumed, deathLo := 19910416, deathHi := 19910416, thresholdMet := some false }

/-- 94누15929-1 (선고 19950512). 예금 인출은 예금채권을 소멸시키는 행위로서 소액·보통예금이라도 상속재산 처분행위에 해당하고, 신한은행 계좌 인출 합계 113,600,000원은 재산종류별 5천만 원 이상 요건에 해당하며 그중 47,000,000원이 용도 불명이라는 원심 판단은 수긍하였다. 그러나 원고들이 법리를 오해하여 47,000,000원의 용도를 입증하지 않은 것이 명백하므로 원심은 입 -/
def «94누15929-1» : Facts := { kind := .presumed, deathLo := 19901017, deathHi := 19901017, amt1y := some 113600000, unexplained := some 47000000, included := some 47000000 }

/-- 95누13821-1 (선고 19960823). 상속채무가 258,130,000원이라고 한 원심의 인정·판단이 정당하고, 원고들의 상고이유는 스스로 입증을 다하지 않은 채 사실인정을 탓하는 것이라며 배척하였다. 원고들이 주장한 채무의 내용·금액, 과세관청이 공제한 금액은 판결문에 없다. debt_proven=false는 인정액을 넘는 원고들 주장 부분에 관한 것이다. -/
def «95누13821-1» : Facts := { kind := .deduction, deathLo := 19910211, deathHi := 19910211, proven := some false, item := some .debt }

/-- 95누13821-2 (선고 19960823). 제7조의2는 입증책임을 실질적으로 전환한 규정으로 근거과세·실질과세 원칙에 위반되지 않는다고 본 원심이 옳다고 하였다. 원고들이 용도를 입증하지 못한 200,604,117원이 피상속인의 치료비로 지출되었다고 인정하지 않은 원심에 경험칙 위배·심리미진이 없다고 하여 원고들 상고를 기각하였다. 처분·채무부담 총액과 처분이 실제 산입한 금액은 따로 적혀 있지 않 -/
def «95누13821-2» : Facts := { kind := .presumed, deathLo := 19910211, deathHi := 19910211, usageClear := some false, unexplained := some 200604117 }

/-- 95누15285-1 (선고 19961129). 원심은 1990. 3. 15. 인출 처리된 정기예금 309,937,701원 중 300,000,000원이 회사 대출금 채무와 특별상계되었으므로 용도가 명백하여 산입할 수 없다고 보았다. 대법원은 피상속인과 회사 사이의 재산출연 원인관계(증여·구상약정 등)가 밝혀지기 전에는 용도가 객관적으로 명백하다고 단정할 수 없다며 심리미진·법리오해로 피고 패소부분을 파기 -/
def «95누15285-1» : Facts := { kind := .presumed, deathHi := 19961129, included := some 300000000 }

/-- 96누7441-3 (선고 19970613). 원심이 상속개시 전 3년 이내에 망인이 원고에게 증여한 재산을 제4조 제1항에 의하여 과세가액에 산입한 것은 옳다고 하였다. 대법원 85누479 판결은 산입되었다고 하여 증여재산이 상속재산으로 전환되는 것은 아니라는 취지일 뿐이어서 증여재산에 이 규정을 적용할 수 없다는 근거가 되지 않는다고 하여 원고의 상고이유를 배척하였다. 증여일·상속개시일·금액은 판결 -/
def «96누7441-3» : Facts := { kind := .giftAdd, deathHi := 19961231, doneeHeir := some true, withinPeriod := some true }

/-- 96누7441-4 (선고 19970613). 제7조의2 제1항은 처분의사를 결정하고 처분행위를 한 때를 기준으로 적용 여부를 정하고 매매의 경우 매매계약일이 기준일이라고 하였다. 별지 제6목록 토지의 매매계약일이 상속개시일로부터 1년 이전이어서 그 처분대금을 산입할 것이 아니라고 한 원심 판단이 옳다고 하여 피고의 상고이유를 배척하였다(기간 기준 미해당, 금액은 판결문에 없음). -/
def «96누7441-4» : Facts := { kind := .presumed, deathHi := 19961231, thresholdMet := some false }

/-- 97누669-2 (선고 19971114). 법이 장례비용의 범위를 제한하지 않고 있고 장례비용은 상속개시에 수반하는 필연적 비용이므로 사회통념·풍속에 비추어 합리적인 범위 내의 비석·상석 설치비용은 공제되는 장례비용에 해당한다고 본 원심을 정당하다고 하여 피고의 상고를 기각하였다. 금액은 판결문에 없다. 과세관청이 공제를 부인하였다는 점은 피고가 이 점을 상고이유로 삼은 데서 알 수 있을 뿐 직접  -/
def «97누669-2» : Facts := { kind := .deduction, deathHi := 19961231, officeDeducted := some false, item := some .funeral }

/-- 97누5367-1 (선고 19980210). 계속적 보증채무도 상속개시 당시 주채무자가 변제불능의 무자력 상태여서 보증인이 이행할 수밖에 없고 구상해도 변제받을 가능성이 없으면 공제할 수 있다고 하였다. 약정기간 내 발생한 채무는 발생시점이 사망 후인지와 관계없이 피상속인의 종국적 부담이 확실시되면 상속채무로 공제하여야 한다는 원심 판단과, 주채무자 신라코포레이션·이오에스회사가 상속개시 당시 무자력이 -/
def «97누5367-1» : Facts := { kind := .deduction, deathHi := 19961231, officeDeducted := some false, principalInsolvent := some true, item := some .guaranty }

/-- 97누5367-2 (선고 19980210). 이오에스회사의 조흥은행 채무에 대한 공동 연대보증인 신라상사의 부담 부분까지 피상속인 명의 예금에서 변제되었으나 신라상사가 무자력이어서 구상 가능성이 없으므로 그 부분도 공제하여야 한다는 원심 판단을 옳다고 하였다. 또 신라상사의 대동은행 채무에 대한 연대보증인 소외 1·소외 2의 부담 부분이 실제로는 0이라는 원심 인정도 수긍하였다. principal_i -/
def «97누5367-2» : Facts := { kind := .deduction, deathHi := 19961231, officeDeducted := some false, principalInsolvent := some true, item := some .guaranty }

/-- 97누3651-1 (선고 19980424). 원고들이 처분대금에서 지출되었다고 주장한 항목들은 지출사실 자체를 인정하기 어렵거나 그 처분대금에서 지출된 것이라고 인정할 수 없어 용도가 객관적으로 명백하다고 보기 어려우므로 과세가액에 산입되어야 한다는 원심 판단을 정당하다고 하였다. 금액·상속개시일은 판결문에 없다. 이 판결은 제7조의2에는 법률 제5193호 표기를, 제4조 제1항 제2호에는 '1993 -/
def «97누3651-1» : Facts := { kind := .presumed, deathHi := 19961231, usageClear := some false }

/-- 97누3651-2 (선고 19980424). 합리적인 범위 내의 비석·상석 설치비용, 묘지구입 및 조경비용은 공제되는 장례비용에 해당한다는 법리를 선언하였다. 원심은 24,800,000원의 지출사실을 인정하고도 처분대금에서 지출된 것이 아니어서 제7조의2로 산입된다고만 판단하고, 장례비용 공제 주장은 판단하지 않았으므로 판단유탈로 원고들 패소 부분을 파기환송하였다(법리 방향은 공제 긍정이나, 이 금액 -/
def «97누3651-2» : Facts := { kind := .deduction, deathHi := 19961231, officeDeducted := some false, funeralSpent := some 24800000, item := some .funeral }

/-- 97누20335-1 (선고 19980724). 피고는 2년 이내 예금인출금 705,644,617원을 용도 불명으로 산입하였다. 그중 148,000,000원 전부가 소외 2에 대한 150,000,000원 차용금 채무 변제에 사용되었다고 인정하여 용도가 명백하다고 본 원심 조처는 정당하다고 하였다. included_amount와 unexplained_amount는 이 148,000,000원 부분만에 관한  -/
def «97누20335-1» : Facts := { kind := .presumed, deathHi := 19961231, usageClear := some true, amt2y := some 705644617, unexplained := some 0, included := some 148000000 }

/-- 97누20335-2 (선고 19980724). 원심은 304,137,423원이 대출원리금 변제에 쓰였다고 인정하였으나, 대법원은 대출 다음날 갚은 대출금은 특별한 사정이 없으면 대출받은 그 돈으로 갚는 것이 일반적이므로 대출금의 다른 사용처를 밝히기 전에는 예금인출금이 변제에 사용되었다고 단정하기 어렵다고 하여 심리미진·채증법칙 위반으로 파기환송하였다(방향은 원심의 '용도 명백' 인정 부정). incl -/
def «97누20335-2» : Facts := { kind := .presumed, deathHi := 19961231, amt2y := some 705644617, included := some 318644617 }

/-- 97누20335-3 (선고 19980724). 피고는 임대보증금 1,510,000,000원 중 망인 지분(74/145)인 770,620,680원을 용도 불명 채무부담액으로 산입하였고 원심은 전액 용도가 명백하다고 보았다. 대법원은 공사비 지급을 위해 부담한 채무로 밝혀진 것은 150,000,000원 차용금과 280,000,000원 대출금뿐이고(전자는 예금인출금으로 변제) 임대보증금이 그 채무 변제에 어 -/
def «97누20335-3» : Facts := { kind := .presumed, deathHi := 19961231, amt2y := some 770620680, included := some 770620680 }

/-- 97누5480-1 (선고 19981223). 원심이 망인이 주식을 상속개시일(1993. 10. 8.)로부터 2년 이내인 1993. 3. 3.에 처분한 것으로 인정한 조치는 정당하다고 하여 원고들의 상고를 기각하였다. 처분금액과 용도에 관한 판단은 판결문에 없고, threshold_met는 기간 기준(2년 이내 처분)에 관한 판단만을 반영한 것이다. -/
def «97누5480-1» : Facts := { kind := .presumed, deathLo := 19931008, deathHi := 19931008, thresholdMet := some true }

/-- 97누5480-2 (선고 19981223). 2년 이내 인출 합계 2,831,294,905원에서 인출 후 입금 합계 1,753,652,500원을 뺀 1,077,642,405원만을 처분가액으로 보고 그 용도가 명백하지 않다 하여 이를 산입할 금액으로 본 원심 판단을 정당하다고 하여 피고의 상고를 기각하였다. 즉 순인출액 1,077,642,405원의 산입은 유지되고, 재입금액을 빼지 않은 범위의 산입은  -/
def «97누5480-2» : Facts := { kind := .presumed, deathLo := 19931008, deathHi := 19931008, usageClear := some false, amt2y := some 2831294905, back2y := some 1753652500, unexplained := some 1077642405 }

/-- 97누5480-3 (선고 19981223). 망인이 1990. 5. 12. 3억 원, 7. 2. 3억 원, 11. 17. 5억 원 합계 11억 원을 차용하였고 이는 상속개시 당시 부담하던 채무로서 구 상속세법 제4조 제1항에 의하여 공제하여야 한다는 원심의 사실인정·판단을 정당하다고 하여 피고의 상고를 기각하였다. 과세관청의 공제 부인은 피고 상고 구조에서 알 수 있을 뿐 직접 적혀 있지는 않다. -/
def «97누5480-3» : Facts := { kind := .deduction, deathLo := 19931008, deathHi := 19931008, officeDeducted := some false, proven := some true, item := some .debt }

/-- 99두1540-1 (선고 19990511). 원심은 673,100,000원이 호텔 신축공사대금으로 지급되어 용도가 명백하므로 산입할 것이 아니라고 보았다. 대법원은 피상속인과 흥인산업 사이의 재산출연 원인관계(증여·구상약정 등)가 밝혀지기 전에는 용도가 객관적으로 명백하다고 단정할 수 없다며 법리오해·심리미진으로 피고 패소 부분을 파기환송하였다(방향은 원심의 '용도 명백' 판단 부정). 토지는 198 -/
def «99두1540-1» : Facts := { kind := .presumed, deathHi := 19961231, included := some 673100000 }

theorem «77누304-1_ok» : calibrated «77누304-1» = lawful := by decide
theorem «83누145-2_ok» : calibrated «83누145-2» = lawful := by decide
theorem «83누710-3_ok» : calibrated «83누710-3» = lawful := by decide
theorem «83누710-4_fail» : calibrated «83누710-4» ≠ undetermined := by decide
theorem «85누760-3_ok» : calibrated «85누760-3» = unlawful := by decide
theorem «85누928-1_ok» : calibrated «85누928-1» = lawful := by decide
theorem «88누3185-2_ok» : calibrated «88누3185-2» = unlawful := by decide
theorem «89누510-1_ok» : calibrated «89누510-1» = lawful := by decide
theorem «89누1490-1_fail» : calibrated «89누1490-1» ≠ undetermined := by decide
theorem «89누1490-2_ok» : calibrated «89누1490-2» = unlawful := by decide
theorem «89누5577-1_ok» : calibrated «89누5577-1» = lawful := by decide
theorem «89누6402-2_ok» : calibrated «89누6402-2» = lawful := by decide
theorem «89누3311-1_ok» : calibrated «89누3311-1» = unlawful := by decide
theorem «92누4413-2_ok» : calibrated «92누4413-2» = lawful := by decide
theorem «92누10197-2_ok» : calibrated «92누10197-2» = lawful := by decide
theorem «94누9719-1_ok» : calibrated «94누9719-1» = unlawful := by decide
theorem «94누15929-1_fail» : calibrated «94누15929-1» ≠ undetermined := by decide
theorem «95누13821-1_ok» : calibrated «95누13821-1» = lawful := by decide
theorem «95누13821-2_ok» : calibrated «95누13821-2» = lawful := by decide
theorem «95누15285-1_fail» : calibrated «95누15285-1» ≠ undetermined := by decide
theorem «96누7441-3_ok» : calibrated «96누7441-3» = lawful := by decide
theorem «96누7441-4_ok» : calibrated «96누7441-4» = unlawful := by decide
theorem «97누669-2_ok» : calibrated «97누669-2» = unlawful := by decide
theorem «97누5367-1_ok» : calibrated «97누5367-1» = unlawful := by decide
theorem «97누5367-2_ok» : calibrated «97누5367-2» = unlawful := by decide
theorem «97누3651-1_ok» : calibrated «97누3651-1» = lawful := by decide
theorem «97누3651-2_fail» : calibrated «97누3651-2» ≠ undetermined := by decide
theorem «97누20335-1_ok» : calibrated «97누20335-1» = unlawful := by decide
theorem «97누20335-2_fail» : calibrated «97누20335-2» ≠ undetermined := by decide
theorem «97누20335-3_fail» : calibrated «97누20335-3» ≠ undetermined := by decide
theorem «97누5480-1_ok» : calibrated «97누5480-1» = lawful := by decide
theorem «97누5480-2_fail» : calibrated «97누5480-2» ≠ unlawful := by decide
theorem «97누5480-3_ok» : calibrated «97누5480-3» = unlawful := by decide
theorem «99두1540-1_fail» : calibrated «99두1540-1» ≠ undetermined := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «77누304-1_literal» : literal «77누304-1» = lawful := by decide
theorem «83누145-2_literal» : literal «83누145-2» = lawful := by decide
theorem «83누710-3_literal» : literal «83누710-3» = lawful := by decide
theorem «83누710-4_literal_fails» : literal «83누710-4» ≠ undetermined := by decide
theorem «85누760-3_literal» : literal «85누760-3» = unlawful := by decide
theorem «85누928-1_literal» : literal «85누928-1» = lawful := by decide
theorem «88누3185-2_literal» : literal «88누3185-2» = unlawful := by decide
theorem «89누510-1_literal» : literal «89누510-1» = lawful := by decide
theorem «89누1490-1_literal_fails» : literal «89누1490-1» ≠ undetermined := by decide
theorem «89누1490-2_literal» : literal «89누1490-2» = unlawful := by decide
theorem «89누5577-1_literal» : literal «89누5577-1» = lawful := by decide
theorem «89누6402-2_literal» : literal «89누6402-2» = lawful := by decide
theorem «89누3311-1_literal» : literal «89누3311-1» = unlawful := by decide
theorem «92누4413-2_literal» : literal «92누4413-2» = lawful := by decide
theorem «92누10197-2_literal» : literal «92누10197-2» = lawful := by decide
theorem «94누9719-1_literal» : literal «94누9719-1» = unlawful := by decide
theorem «94누15929-1_literal_fails» : literal «94누15929-1» ≠ undetermined := by decide
theorem «95누13821-1_literal» : literal «95누13821-1» = lawful := by decide
theorem «95누13821-2_literal» : literal «95누13821-2» = lawful := by decide
theorem «95누15285-1_literal_fails» : literal «95누15285-1» ≠ undetermined := by decide
theorem «96누7441-3_literal» : literal «96누7441-3» = lawful := by decide
theorem «96누7441-4_literal» : literal «96누7441-4» = unlawful := by decide
theorem «97누669-2_literal» : literal «97누669-2» = unlawful := by decide
theorem «97누5367-1_literal» : literal «97누5367-1» = unlawful := by decide
theorem «97누5367-2_literal» : literal «97누5367-2» = unlawful := by decide
theorem «97누3651-1_literal» : literal «97누3651-1» = lawful := by decide
theorem «97누3651-2_literal_fails» : literal «97누3651-2» ≠ undetermined := by decide
theorem «97누20335-1_literal» : literal «97누20335-1» = unlawful := by decide
theorem «97누20335-2_literal_fails» : literal «97누20335-2» ≠ undetermined := by decide
theorem «97누20335-3_literal_fails» : literal «97누20335-3» ≠ undetermined := by decide
theorem «97누5480-1_literal» : literal «97누5480-1» = lawful := by decide
theorem «97누5480-2_literal_fails» : literal «97누5480-2» ≠ unlawful := by decide
theorem «97누5480-3_literal» : literal «97누5480-3» = unlawful := by decide
theorem «99두1540-1_literal_fails» : literal «99두1540-1» ≠ undetermined := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("77누304-1", «77누304-1», lawful),
  ("83누145-2", «83누145-2», lawful),
  ("83누710-3", «83누710-3», lawful),
  ("83누710-4", «83누710-4», undetermined),
  ("85누760-3", «85누760-3», unlawful),
  ("85누928-1", «85누928-1», lawful),
  ("88누3185-2", «88누3185-2», unlawful),
  ("89누510-1", «89누510-1», lawful),
  ("89누1490-1", «89누1490-1», undetermined),
  ("89누1490-2", «89누1490-2», unlawful),
  ("89누5577-1", «89누5577-1», lawful),
  ("89누6402-2", «89누6402-2», lawful),
  ("89누3311-1", «89누3311-1», unlawful),
  ("92누4413-2", «92누4413-2», lawful),
  ("92누10197-2", «92누10197-2», lawful),
  ("94누9719-1", «94누9719-1», unlawful),
  ("94누15929-1", «94누15929-1», undetermined),
  ("95누13821-1", «95누13821-1», lawful),
  ("95누13821-2", «95누13821-2», lawful),
  ("95누15285-1", «95누15285-1», undetermined),
  ("96누7441-3", «96누7441-3», lawful),
  ("96누7441-4", «96누7441-4», unlawful),
  ("97누669-2", «97누669-2», unlawful),
  ("97누5367-1", «97누5367-1», unlawful),
  ("97누5367-2", «97누5367-2», unlawful),
  ("97누3651-1", «97누3651-1», lawful),
  ("97누3651-2", «97누3651-2», undetermined),
  ("97누20335-1", «97누20335-1», unlawful),
  ("97누20335-2", «97누20335-2», undetermined),
  ("97누20335-3", «97누20335-3», undetermined),
  ("97누5480-1", «97누5480-1», lawful),
  ("97누5480-2", «97누5480-2», unlawful),
  ("97누5480-3", «97누5480-3», unlawful),
  ("99두1540-1", «99두1540-1», undetermined)
]

end VJK.Gift.EstateBase.Holdout

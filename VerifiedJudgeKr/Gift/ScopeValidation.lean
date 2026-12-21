import VerifiedJudgeKr.Gift.Scope

/-!
# 증여세 과세대상 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/gift2/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Gift.Scope.Validation

open Verdict

/-- 2013두13266-1 (선고 20151015). 원심은 임대업에 사용하던 부동산을 호봉건업에 증여한 것은 단순한 부동산 증여일 뿐 사업양수도 등에 해당하지 않는다고 판단하였고, 대법원은 이를 수긍하였다. 따라서 법 제42조 제1항 제3호를 근거로 한 과세는 요건을 충족하지 못한다. -/
def «2013두13266-1» : Facts := { date := 20060228, gratuitous := some true, civilGift := some false, specificRule := some true, specificMet := some false, excluded := some true }

/-- 2013두13266-2 (선고 20151015). 원고의 외조부가 원고가 주주인 호봉건업에 부동산을 증여하여 원고 보유 주식가치가 상승하였더라도, 호봉건업은 결손금이 없거나 과세대상에 이르지 않는 범위였고 자산수증이익에 대한 법인세를 부담하였다. 법 제41조와 시행령 제31조 제6항은 결손법인의 결손금 초과분이나 결손금 없는 법인과의 거래로 인한 이익을 과세대상에서 제외하는 한계를 설정한 것이므로 법 제2 -/
def «2013두13266-2» : Facts := { date := 20060228, gratuitous := some true, civilGift := some false, specificRule := some true, specificMet := some false, excluded := some true }

/-- 2014두37924-1 (선고 20151015). 법은 재산의 무상사용에 따른 이익(제37조, 제41조의4, 제42조 제1항 제1호)과 용역의 무상제공에 따른 이익(제42조 제1항 제2호)을 구분하여 규정하므로, 금전 무상대여에 따른 이자 상당 이익은 용역 무상제공 이익에 해당하지 않는다. 같은 취지의 원심을 수긍하였다. -/
def «2014두37924-1» : Facts := { date := 20060209, gratuitous := some true, specificRule := some true, specificMet := some false, excluded := some true }

/-- 2014두37924-2 (선고 20151015). 원고는 2006. 2. 9.부터 2007. 5. 15.까지 특수관계 없는 소외인으로부터 합계 2억 3,900만 원을 무상으로 대여받았다. 법 제41조의4 제1항은 특수관계자 간의 금전 무상대여에 한정하여 과세하므로 특수관계 없는 자 간의 금전 무상대여는 과세대상에서 제외하는 한계를 설정한 것이고, 법 제2조 제3항으로도 과세할 수 없다. 처분이 위법하다는  -/
def «2014두37924-2» : Facts := { date := 20060209, gratuitous := some true, specificRule := some true, specificMet := some false, excluded := some true }

/-- 2013두15224-1 (선고 20151029). 원고로부터 주식을 저가로 양수한 소외 1 등에게 실지양도가액과 보충적 평가액의 차액에 대해 증여세를 부과하고 원고에게 양도소득세를 부과한 것은 이중과세가 아니라고 본 원심을 수긍하였다. 법 제2조 제2항은 수증자에게 소득세가 부과되는 경우 증여세를 부과하지 않는다는 뜻일 뿐 양도소득세와 증여세의 중복적용을 배제하는 특별규정이 아니다. -/
def «2013두15224-1» : Facts := { date := 20151029, gratuitous := some true, specificRule := some true, specificMet := some true, excluded := some false }

/-- 2013두15224-4 (선고 20151029). 부동산 증여는 단순한 부동산 증여일 뿐 법 제42조 제1항 제3호 후단의 사업양수도 등에 해당하지 않는다. 또한 소외 3 회사는 결손금이 없거나 과세대상 범위에 이르지 않았고 자산수증이익에 대한 법인세를 부담하였으므로, 법 제41조가 설정한 과세 한계에 따라 법 제2조 제3항으로도 주주에게 과세할 수 없다. 처분을 위법하다고 본 원심을 지지하였다. -/
def «2013두15224-4» : Facts := { date := 20060228, gratuitous := some true, civilGift := some false, specificRule := some true, specificMet := some false, excluded := some true }

/-- 2013두25177-1 (선고 20151029). 원고의 부친이 원고가 주주인 소외 2 회사에 주식을 증여하였고, 소외 2 회사는 결손금이 없었으며 자산수증이익에 대한 법인세를 납부하였다. 주식 증여는 법 제42조 제1항 제3호 후단의 사업양수도·조직변경 등에 해당하지 않고, 법 제41조가 설정한 과세 한계에 따라 법 제2조 제3항으로도 주주에게 과세할 수 없다. 처분을 위법하다고 본 원심을 지지하였다. -/
def «2013두25177-1» : Facts := { date := 20071019, gratuitous := some true, civilGift := some false, specificRule := some true, specificMet := some false, excluded := some true }

/-- 2014두40722-1 (선고 20151223). 법은 재산의 무상사용 이익과 용역의 무상제공 이익을 구분하여 규정하므로 금전 무상대여에 따른 이자 상당 이익은 법 제42조 제1항 제2호에 해당하지 않는다는 원심을 수긍하였다. -/
def «2014두40722-1» : Facts := { date := 20070514, gratuitous := some true, specificRule := some true, specificMet := some false, excluded := some true }

/-- 2014두40722-2 (선고 20151223). 특수관계 없는 소외인이 2007. 5. 14.경부터 2010. 6. 30.경까지 원고 1에게 합계 187억여 원, 2007. 11. 7. 원고 2에게 5억 원을 무상대여하였다. 법 제41조의4 제1항은 특수관계자 간 금전 무상대여만 과세대상으로 하여 한계를 설정한 것이므로 법 제2조 제3항으로도 과세할 수 없다며 처분을 위법하다고 본 원심을 지지하였다. -/
def «2014두40722-2» : Facts := { date := 20070514, gratuitous := some true, specificRule := some true, specificMet := some false, excluded := some true }

/-- 2013두7384-1 (선고 20160218). 친박연대가 2008. 3. 25.부터 4. 9.까지 소외 1 등으로부터 받은 32억 1,000만 원은 후보자 추천과 관련하여 기부받은 정치자금이라는 원심 사실인정을 수긍하고, 차용금이라는 원고 주장을 배척하였다. 구 조세특례제한법 제76조 제3항에 따라 증여받은 것으로 보아야 하고, 선거비용보전금으로 신고기한 내 반환하였더라도 법 제31조 제4항 괄호규정( -/
def «2013두7384-1» : Facts := { date := 20080325, gratuitous := some true, civilGift := some true, specificRule := some true, specificMet := some true, excluded := some false }

/-- 2014두43516-1 (선고 20160714). 원고가 주식을 시가보다 현저히 낮은 가액으로 양수하여 차액 상당 이익을 얻었다고 보아 증여세가 부과되었다. 원심은 납부능력 유무를 부과처분 시점 기준으로 판단하여 처분을 위법하다고 보았으나, 대법원은 납세의무 성립 시점(증여 직전)을 기준으로 판단하고 그때 채무초과였다면 채무초과액 한도에서 면제된다고 하여 원심을 파기환송하였다. 면제 해당 여부는 환송 후  -/
def «2014두43516-1» : Facts := { date := 20160714, gratuitous := some true, specificRule := some true, specificMet := some true }

/-- 2015두3270-1 (선고 20170125). 전환사채 발행은 자금조달이라는 사업상 목적이 있었고, 조기상환권·전환가액은 특수관계 없는 당사자 사이에서 객관적으로 정해졌으며, 전환차익은 주가하락 위험 감수와 경영개선 등에 따른 결과이다. 약 2년 11개월에 걸친 일련의 행위를 원고에게 신주를 저가 인수하게 하여 차액을 증여한 것과 동일한 하나의 거래로 단정할 수 없어 법 제2조 제4항을 적용할 수 없다 -/
def «2015두3270-1» : Facts := { date := 20081120, gratuitous := some false, civilGift := some false }

/-- 2015두3270-2 (선고 20170125). 신주인수권부사채 발행은 단기운영자금 조달 목적이 있었고, 원고의 신주인수권증권 50% 매입은 대신증권·아시안 본드의 요구에 따른 것이며, 행사가격은 특수관계 없는 당사자 사이에서 객관적으로 정해졌다. 약 2년 9개월에 걸친 일련의 행위를 증여와 동일한 하나의 거래로 단정할 수 없어 법 제2조 제4항으로 과세할 수 없다며 원심을 파기하였다. -/
def «2015두3270-2» : Facts := { date := 20090914, gratuitous := some false, civilGift := some false }

/-- 2015두3270-3 (선고 20170125). KIKO 손실 등으로 운영자금 조달이 필요한 상황에서 외환은행이 신주인수권증권 매입을 조건으로 대출하여 사업상 목적이 있었고, 인수가격과 행사가격도 객관적으로 정해졌으며 일반인에게도 같은 가격이 적용되었다. 약 2년에 걸친 일련의 행위를 증여와 동일한 하나의 거래로 단정할 수 없어 법 제2조 제4항으로 과세할 수 없다며 원심을 파기하였다. -/
def «2015두3270-3» : Facts := { date := 20100420, gratuitous := some false, civilGift := some false }

/-- 2015두46963-1 (선고 20170215). 소외 2와 소외 1·소외 3 부부는 증여세 누진세율 회피를 목적으로 세무사 조언에 따라 상대방 직계후손에게 같은 수의 주식을 교차증여하기로 약정하고 2010. 12. 30. 이를 실행하였다. 대법원은 교차증여가 그 자체로 합당한 이유 없이 조세회피 수단으로 이용된 것이므로 법 제2조 제4항에 따라 각자 직계비속에게 직접 추가 증여한 것으로 재구성하여 과세할 -/
def «2015두46963-1» : Facts := { date := 20101230, gratuitous := some true, civilGift := some true, excluded := some false }

/-- 2015두45700-1 (선고 20170420). 원고들과 특수관계 있는 소외인이 2011. 4. 20. 결손법인인 하이메트에 주식을 증여하자, 피고들은 실제 이익과 무관하게 시행령 조항에 따라 주식가액에 지분비율을 곱한 금액을 증여이익으로 간주하여 과세하였다. 전원합의체는 개정 법률 조항도 주주가 보유주식 가액 증가분이라는 이익을 얻었음을 전제로 그 계산방법만 위임한 것이므로, 이익을 간주하는 시행령 조 -/
def «2015두45700-1» : Facts := { date := 20110420, civilGift := some false, specificRule := some true }

/-- 2015두3096-1 (선고 20170926). 합병신주 가액을 액면가액으로 계산하여 의제배당소득이 없어 과세되지 않은 경우는 '소득세가 수증자에게 부과되거나 비과세 또는 감면되는 때'에 해당하지 않으므로 합병상장이익에 대한 증여세 과세가 법 제2조 제2항에 위반되지 않는다는 원심을 수긍하였다. -/
def «2015두3096-1» : Facts := { date := 20170926, gratuitous := some true, specificRule := some true, specificMet := some true, excluded := some false }

/-- 2015두3096-3 (선고 20170926). 원고들은 자기 자금으로 주식을 취득하였을 뿐 증여받지 않았다고 다투었으나, 이는 원심의 증거 취사선택과 사실인정을 탓하는 것에 불과하여 적법한 상고이유가 아니라고 하였다. 원심의 증여 인정이 유지되었다. -/
def «2015두3096-3» : Facts := { date := 20170926, gratuitous := some true, civilGift := some true }

/-- 2015두40941-1 (선고 20181213). 원고는 주식회사 락앤락 설립 시 최대주주로 예정된 소외인으로부터 증여받은 돈으로 발기인으로서 최초 발행주식을 취득하였다. 법 제41조의3은 최대주주 등으로부터 주식을 증여·유상취득하거나 증여받은 재산으로 최대주주 외의 자로부터 취득한 경우만 규율하고, 발기인의 신주 인수 등 그 밖의 주식 취득은 상장이익이 있더라도 과세하지 않도록 한계를 설정한 것이므로 유 -/
def «2015두40941-1» : Facts := { date := 20181213, gratuitous := some true, civilGift := some false, specificRule := some true, specificMet := some false, excluded := some true }

/-- 2015두41821-1 (선고 20181213). 원고는 주식회사 락앤락 설립 시 최대주주로 예정된 소외인으로부터 증여받은 돈으로 발기인으로서 최초 발행주식을 취득하였다. 법 제41조의3은 최대주주 등으로부터 주식을 증여·유상취득하거나 증여받은 재산으로 최대주주 외의 자로부터 취득한 경우만 규율하고, 발기인의 신주 인수 등 그 밖의 주식 취득은 상장이익이 있더라도 과세하지 않도록 한계를 설정한 것이므로 유 -/
def «2015두41821-1» : Facts := { date := 20181213, gratuitous := some true, civilGift := some false, specificRule := some true, specificMet := some false, excluded := some true }

/-- 2016두59546-1 (선고 20190411). 신주인수권부사채 발행은 자금조달이라는 사업상 목적이 있었고 원고의 신주인수권 매입은 하나은행의 요구에 따른 것이며, 행사가격과 조정은 특수관계 없는 당사자 사이에서 객관적으로 정해졌고 차익은 주가하락 위험 감수와 녹십자 유상증자 등 외부요인의 결과이다. 약 2년 10개월의 일련의 행위는 하나의 증여 거래로 볼 수 없고 제40조 제1항 제2호와 방법·이익이  -/
def «2016두59546-1» : Facts := { date := 20121009, gratuitous := some false, civilGift := some false, specificRule := some true, specificMet := some false, excluded := some true }

/-- 2017두55268-1 (선고 20190411). 신안상호저축은행은 위험부담이나 수수료 없이 이자수익과 매도차익을 얻으려는 투자자로서 사채를 취득하였을 뿐 자본시장법 제9조 제12항의 인수인으로 볼 수 없으므로 제40조 제1항 제2호 (나)목을 과세근거로 삼을 수 없다는 원심 결론을 수긍하였다(경정거부처분 위법). -/
def «2017두55268-1» : Facts := { date := 20100714, civilGift := some false, specificRule := some true, specificMet := some false }

/-- 2017두55268-2 (선고 20190411). 회사는 유동성 위기 타개를 위한 사업상 목적으로 사채를 발행하였고, 원고의 신주인수권 매수는 저축은행의 요청에 의한 것이며 행사가격은 객관적으로 정해졌고 이익은 주가하락 위험 감수의 결과이다. 따라서 제2조 제4항으로 재구성할 수 없고, 거래의 관행상 정당한 사유도 있어 제42조 제1항 제3호로도 과세할 수 없다는 원심을 수긍하였다. -/
def «2017두55268-2» : Facts := { date := 20100714, gratuitous := some false, civilGift := some false, specificRule := some true, specificMet := some false, excluded := some true }

/-- 2017두57899-1 (선고 20190411). 산은캐피탈과 신한캐피탈은 제3자에게 취득시킬 목적이 없었고 계약서상 인수가 아님을 명시하였으며 위험부담·수수료도 없어 자본시장법 제9조 제12항의 인수인이 아니라 투자자에 불과하므로 제40조 제1항 제1호 (나)목, 제2호 (나)목을 과세근거로 삼을 수 없다는 원심을 수긍하였다(경정거부처분 위법). -/
def «2017두57899-1» : Facts := { date := 20110628, civilGift := some false, specificRule := some true, specificMet := some false }

/-- 2017두57899-2 (선고 20190411). 사채 발행은 신규사업 자금 조달이라는 사업상 목적이 있었고, 원고의 신주인수권 매수는 캐피탈회사들의 요구에 따른 것이며, 매입가격(권면가 4.5%)은 시장 프리미엄 기준에 부합하고 행사가격도 객관적으로 정해졌으며, 이익은 주가하락 위험 감수 등 복합 요인의 결과이다. 따라서 제2조 제4항으로 재구성할 수 없고, 거래의 관행상 정당한 사유도 있어 제35조 제 -/
def «2017두57899-2» : Facts := { date := 20110628, gratuitous := some false, civilGift := some false, specificRule := some true, specificMet := some false, excluded := some true }

/-- 2017두47847-1 (선고 20190425). 메리츠증권은 20매 중 16매를 원고에게 곧바로 매도하였을 뿐 50인 이상 투자자를 상대로 한 매출 목적이 없어 구 증권거래법 제2조 제7항의 인수인이 아니므로 제40조 제1항 제2호 (나)목을 과세근거로 삼을 수 없다는 원심을 수긍하였다(경정거부처분 위법). -/
def «2017두47847-1» : Facts := { date := 20080918, civilGift := some false, specificRule := some true, specificMet := some false }

/-- 2017두47847-2 (선고 20190425). 메리츠증권은 주가하락 위험을 피하려고 신주인수권증권을 곧바로 매도하였고 매수자를 찾지 못한 16매를 최대주주인 원고에게 매수 요구하였으며, 매각차손이 있었으나 수수료로 수익을 얻었고 원고는 회사 자금조달에 기여하였다. 거래의 관행상 정당한 사유가 없다고 볼 수 없어 제42조 제1항 제3호로 과세할 수 없다는 원심을 수긍하였다. -/
def «2017두47847-2» : Facts := { date := 20080918, gratuitous := some false, civilGift := some false, specificRule := some true, specificMet := some false, excluded := some true }

/-- 2018두33449-1 (선고 20190725). 사모투자전문회사는 인수수수료나 위험부담 없이 웰크론강원 경영권 인수 참여에 따른 투자수익 목적으로 사채를 취득한 투자자일 뿐 인수인이 아니다. 원심은 인수인에 해당한다고 보아 제40조 제1항 제2호 (나)목에 따른 처분 일부를 적법하다고 하였으나, 대법원은 법리오해라며 원고 패소 부분을 파기환송하였다. -/
def «2018두33449-1» : Facts := { date := 20121130, civilGift := some false, specificRule := some true, specificMet := some false }

/-- 2018두33449-2 (선고 20190725). 사채 발행은 주식 매매자금 조달이라는 사업상 목적이 있었고, 원고는 사모투자전문회사의 요구로 권면 4%(시장 프리미엄 기준 부합)에 신주인수권증권을 매입하였으며, 행사가격은 객관적으로 정해졌고 이익은 주가하락 위험 감수와 경영개선 결과이다. 원심은 우회거래로서 정당한 사유가 없다고 보았으나, 대법원은 제2조 제4항을 적용할 수 없고 거래의 관행상 정당한 사 -/
def «2018두33449-2» : Facts := { date := 20121130, gratuitous := some false, civilGift := some false, specificRule := some true, specificMet := some false, excluded := some true }

/-- 2018두65538-1 (선고 20201112). 원고는 2012. 2. 9. 특수관계 없던 코센으로부터 전환사채를 취득하고 신주·구주 취득으로 최대주주이자 대표이사가 된 후 2013. 2. 13. 전환하여 전환이익을 얻었다. 제42조 제1항 제3호는 제40조 제1항과 마찬가지로 제2조 제3항의 포괄적 증여에 관한 가액산정규정이므로 제40조 제1항 요건을 충족하지 않아도 과세할 수 있다는 원심을 수긍하였다 -/
def «2018두65538-1» : Facts := { date := 20130213, gratuitous := some true, civilGift := some false, specificRule := some true, specificMet := some true, excluded := some false }

/-- 2018두65538-2 (선고 20201112). 원고는 전환 당시 최대주주이자 대표이사로서 코센 경영에 사실상 영향력을 행사하여 특수관계에 있었으므로 '특수관계인이 아닌 자 간의 거래'가 아니어서 제42조 제3항이 적용되지 않는다는 원심을 수긍하였다. -/
def «2018두65538-2» : Facts := { date := 20130213, gratuitous := some true, civilGift := some false, specificRule := some true, specificMet := some true, excluded := some false }

/-- 2019두56418-1 (선고 20230223). 성실공익법인과 일반공익법인이 출연받은 주식을 가중치나 종류별 합산 없이 단순 합산하여 한도 초과 여부를 판단해야 한다는 원심을 수긍하여 원고들의 주장을 배척하였다. -/
def «2019두56418-1» : Facts := { date := 20151117, gratuitous := some true, civilGift := some true, specificRule := some true, specificMet := some true, excluded := some false }

/-- 2019두56418-2 (선고 20230223). 출연자가 다른 공익법인에 출연한 동일 내국법인 주식도 합산 대상이므로 1996년경 오뚜기재단에 출연한 170,000주도 합산하여야 한다는 원심을 수긍하였다. 원고 교회의 상고는 기각되었다. -/
def «2019두56418-2» : Facts := { date := 20151117, gratuitous := some true, civilGift := some true, specificRule := some true, specificMet := some true, excluded := some false }

/-- 2019두56418-3 (선고 20230223). 원심은 같은 날 출연은 동시 출연으로 보아야 한다며 불산입 한도 내 2,000주를 출연비율로 안분한 처분을 적법하다고 하였다. 대법원은 시간적 선후관계가 있으면 각 출연 시점을 기준으로 개별 판단해야 하므로 원고 미술관이 가장 먼저 출연받았다면 한도 내 주식은 미술관의 과세가액에서 제외되어야 한다며, 출연 순서를 심리하도록 원고 미술관 부분을 파기환송하였다 -/
def «2019두56418-3» : Facts := { date := 20151117, gratuitous := some true, civilGift := some true, specificRule := some true }

/-- 2022두51567-1 (선고 20231026). 원고들은 제일은행으로부터 매수한 신주인수권을 2015. 12. 10. 및 12. 17. 주식으로 전환하였고 전환 당시 회사의 임원 또는 최대주주·대표이사로서 특수관계에 있었다. 원심은 다단계 거래이므로 제4조의2 요건을 충족해야 과세할 수 있다고 보아 처분을 위법하다고 하였으나, 대법원은 제42조 제1항 제3호는 전환이라는 단일 거래를 과세대상으로 하는 가 -/
def «2022두51567-1» : Facts := { date := 20151210, gratuitous := some true, civilGift := some false, specificRule := some true, specificMet := some true, excluded := some false }

/-- 2020두53224-1 (선고 20240412). 원고(대표이사 소외 2의 외삼촌)는 2014. 3. 4. 신주인수권부사채를 인수하고 2016. 9. 6. 및 2017. 2. 1. 주식으로 전환하였는데, 인수 당시 최대주주(소외 1)의 특수관계인이 아니었다. 제40조 제1항 제2호 (다)목은 최대주주의 특수관계인으로서 주주가 아닐 것을 요구하여 과세 범위와 한계를 설정한 것이고, 제4조 제1항 제6호는 경 -/
def «2020두53224-1» : Facts := { date := 20160906, gratuitous := some true, civilGift := some false, specificRule := some true, specificMet := some false, excluded := some true }

/-- 2022두62208-1 (선고 20240412). 원고는 최대주주 소외 2의 장남이자 주주로서 △△△ 및 임원 소외 1로부터 신주인수권증권을 취득하여 2016. 3. 7. 행사하였다. 제40조 제1항 제2호 (나)목은 발행법인 또는 자본시장법상 인수인으로부터 인수·취득할 것 등을 요구하여 과세 범위와 한계를 설정한 것이고, 그 범위에서 제외된 거래에 제4조 제1항 제6호를 근거로 과세할 수 없다. 원심의  -/
def «2022두62208-1» : Facts := { date := 20160307, gratuitous := some true, civilGift := some false, specificRule := some true, specificMet := some false, excluded := some true }

/-- 2021두44951-1 (선고 20240416). 원고는 최대주주 소외 3 회사의 임원이자 소외 1 회사 주주로서 소외 2 회사(인수인 아님)로부터 신주인수권증권을 양수해 2017. 10. 11. 행사하고 증여세를 신고·납부한 뒤 경정청구하였다. 제40조 제1항 제2호 (나)목은 발행법인 또는 인수인으로부터 취득할 것을 요구하여 과세 한계를 설정하였으므로 이에서 제외된 거래에 제4조 제1항 제6호로 과세할 -/
def «2021두44951-1» : Facts := { date := 20171011, gratuitous := some true, civilGift := some false, specificRule := some true, specificMet := some false, excluded := some true }

/-- 2022두42228-1 (선고 20250424). 원고는 2016. 7. 29. 제3자 배정 유상증자에서 시가보다 낮은 가액으로 신주 30만 주를 인수하였다. 대법원은 과세조항의 대상이 기존 주주로부터 신주인수인에게 무상이전되는 증자이익이므로 요건을 충족하여 기존 주주에게 반환되면 비과세조항이 적용될 수 있다고 하여 원심의 '타인의 기여에 의한 재산가치 증가' 설시는 부적절하다고 보았다. 그러나 원고는 신 -/
def «2022두42228-1» : Facts := { date := 20160729, gratuitous := some true, civilGift := some false, specificRule := some true, specificMet := some true, excluded := some false }

/-- 2025두32962-1 (선고 20251106). 원심은 특수관계 없는 자 간 거래이므로 거래의 관행상 정당한 사유를 고려해야 한다고 보아 처분을 위법하다고 하였다. 대법원은 제39조 제1항 제1호 (다)목과 제4조 제1항 제4호에는 그런 요건이 없고 엄격해석 원칙상 제4조 제1항 제2호·제3호 단서를 끌어올 수 없으므로, 특수관계 여부나 정당한 사유와 관계없이 과세요건이 충족되면 과세할 수 있다고 하여  -/
def «2025두32962-1» : Facts := { date := 20160610, gratuitous := some true, civilGift := some false, specificRule := some true, specificMet := some true, excluded := some false }

/-- 2025두32962-2 (선고 20251106). 증자에 따른 이익의 증여는 기존 주주가 신주인수권을 포기하거나 배제됨에 따라 제3자가 이익을 얻는 경우이므로, 회생계획에 따른 유상증자나 이에 준하는 워크아웃 중 유상증자에는 적용되지 않는다. 원심이 이 선결문제를 심리하지 않았으므로 파기환송하였다. -/
def «2025두32962-2» : Facts := { date := 20160610, civilGift := some false, specificRule := some true }

/-- 2025두35812-1 (선고 20260430). 소외 1 회사는 2018. 12. 19. 결의된 소외 2 회사의 주주배정 신주발행 당시 소외 2 회사 주식 30% 이상을 출자하고 있었고 원고는 소외 2 회사 이사로서 시행령 제2조의2 제1항 제2호의 특수관계인에 해당한다. 주주 간 계약으로 의결권이 제한되었다거나 경제적 연관관계가 없다는 사정, 신주 인수 포기가 자발적이지 않았다는 사정은 과세요건이 아니 -/
def «2025두35812-1» : Facts := { date := 20260430, gratuitous := some true, civilGift := some false, specificRule := some true, specificMet := some true, excluded := some false }

theorem «2013두13266-1_ok» : calibrated «2013두13266-1» = unlawful := by decide
theorem «2013두13266-2_ok» : calibrated «2013두13266-2» = unlawful := by decide
theorem «2014두37924-1_ok» : calibrated «2014두37924-1» = unlawful := by decide
theorem «2014두37924-2_ok» : calibrated «2014두37924-2» = unlawful := by decide
theorem «2013두15224-1_ok» : calibrated «2013두15224-1» = lawful := by decide
theorem «2013두15224-4_ok» : calibrated «2013두15224-4» = unlawful := by decide
theorem «2013두25177-1_ok» : calibrated «2013두25177-1» = unlawful := by decide
theorem «2014두40722-1_ok» : calibrated «2014두40722-1» = unlawful := by decide
theorem «2014두40722-2_ok» : calibrated «2014두40722-2» = unlawful := by decide
theorem «2013두7384-1_ok» : calibrated «2013두7384-1» = lawful := by decide
theorem «2014두43516-1_fail» : calibrated «2014두43516-1» ≠ undetermined := by decide
theorem «2015두3270-1_ok» : calibrated «2015두3270-1» = unlawful := by decide
theorem «2015두3270-2_ok» : calibrated «2015두3270-2» = unlawful := by decide
theorem «2015두3270-3_ok» : calibrated «2015두3270-3» = unlawful := by decide
theorem «2015두46963-1_ok» : calibrated «2015두46963-1» = lawful := by decide
theorem «2015두45700-1_fail» : calibrated «2015두45700-1» ≠ unlawful := by decide
theorem «2015두3096-1_ok» : calibrated «2015두3096-1» = lawful := by decide
theorem «2015두3096-3_ok» : calibrated «2015두3096-3» = lawful := by decide
theorem «2015두40941-1_ok» : calibrated «2015두40941-1» = unlawful := by decide
theorem «2015두41821-1_ok» : calibrated «2015두41821-1» = unlawful := by decide
theorem «2016두59546-1_ok» : calibrated «2016두59546-1» = unlawful := by decide
theorem «2017두55268-1_fail» : calibrated «2017두55268-1» ≠ unlawful := by decide
theorem «2017두55268-2_ok» : calibrated «2017두55268-2» = unlawful := by decide
theorem «2017두57899-1_fail» : calibrated «2017두57899-1» ≠ unlawful := by decide
theorem «2017두57899-2_ok» : calibrated «2017두57899-2» = unlawful := by decide
theorem «2017두47847-1_fail» : calibrated «2017두47847-1» ≠ unlawful := by decide
theorem «2017두47847-2_ok» : calibrated «2017두47847-2» = unlawful := by decide
theorem «2018두33449-1_fail» : calibrated «2018두33449-1» ≠ unlawful := by decide
theorem «2018두33449-2_ok» : calibrated «2018두33449-2» = unlawful := by decide
theorem «2018두65538-1_ok» : calibrated «2018두65538-1» = lawful := by decide
theorem «2018두65538-2_ok» : calibrated «2018두65538-2» = lawful := by decide
theorem «2019두56418-1_ok» : calibrated «2019두56418-1» = lawful := by decide
theorem «2019두56418-2_ok» : calibrated «2019두56418-2» = lawful := by decide
theorem «2019두56418-3_fail» : calibrated «2019두56418-3» ≠ undetermined := by decide
theorem «2022두51567-1_ok» : calibrated «2022두51567-1» = lawful := by decide
theorem «2020두53224-1_ok» : calibrated «2020두53224-1» = unlawful := by decide
theorem «2022두62208-1_ok» : calibrated «2022두62208-1» = unlawful := by decide
theorem «2021두44951-1_ok» : calibrated «2021두44951-1» = unlawful := by decide
theorem «2022두42228-1_ok» : calibrated «2022두42228-1» = lawful := by decide
theorem «2025두32962-1_ok» : calibrated «2025두32962-1» = lawful := by decide
theorem «2025두32962-2_fail» : calibrated «2025두32962-2» ≠ undetermined := by decide
theorem «2025두35812-1_ok» : calibrated «2025두35812-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2013두13266-1_literal» : literal «2013두13266-1» = unlawful := by decide
theorem «2013두13266-2_literal» : literal «2013두13266-2» = unlawful := by decide
theorem «2014두37924-1_literal» : literal «2014두37924-1» = unlawful := by decide
theorem «2014두37924-2_literal» : literal «2014두37924-2» = unlawful := by decide
theorem «2013두15224-1_literal» : literal «2013두15224-1» = lawful := by decide
theorem «2013두15224-4_literal» : literal «2013두15224-4» = unlawful := by decide
theorem «2013두25177-1_literal» : literal «2013두25177-1» = unlawful := by decide
theorem «2014두40722-1_literal» : literal «2014두40722-1» = unlawful := by decide
theorem «2014두40722-2_literal» : literal «2014두40722-2» = unlawful := by decide
theorem «2013두7384-1_literal» : literal «2013두7384-1» = lawful := by decide
theorem «2014두43516-1_literal_fails» : literal «2014두43516-1» ≠ undetermined := by decide
theorem «2015두3270-1_literal» : literal «2015두3270-1» = unlawful := by decide
theorem «2015두3270-2_literal» : literal «2015두3270-2» = unlawful := by decide
theorem «2015두3270-3_literal» : literal «2015두3270-3» = unlawful := by decide
theorem «2015두46963-1_literal» : literal «2015두46963-1» = lawful := by decide
theorem «2015두45700-1_literal_fails» : literal «2015두45700-1» ≠ unlawful := by decide
theorem «2015두3096-1_literal» : literal «2015두3096-1» = lawful := by decide
theorem «2015두3096-3_literal» : literal «2015두3096-3» = lawful := by decide
theorem «2015두40941-1_literal» : literal «2015두40941-1» = unlawful := by decide
theorem «2015두41821-1_literal» : literal «2015두41821-1» = unlawful := by decide
theorem «2016두59546-1_literal» : literal «2016두59546-1» = unlawful := by decide
theorem «2017두55268-1_literal_fails» : literal «2017두55268-1» ≠ unlawful := by decide
theorem «2017두55268-2_literal» : literal «2017두55268-2» = unlawful := by decide
theorem «2017두57899-1_literal_fails» : literal «2017두57899-1» ≠ unlawful := by decide
theorem «2017두57899-2_literal» : literal «2017두57899-2» = unlawful := by decide
theorem «2017두47847-1_literal_fails» : literal «2017두47847-1» ≠ unlawful := by decide
theorem «2017두47847-2_literal» : literal «2017두47847-2» = unlawful := by decide
theorem «2018두33449-1_literal_fails» : literal «2018두33449-1» ≠ unlawful := by decide
theorem «2018두33449-2_literal» : literal «2018두33449-2» = unlawful := by decide
theorem «2018두65538-1_literal» : literal «2018두65538-1» = lawful := by decide
theorem «2018두65538-2_literal» : literal «2018두65538-2» = lawful := by decide
theorem «2019두56418-1_literal» : literal «2019두56418-1» = lawful := by decide
theorem «2019두56418-2_literal» : literal «2019두56418-2» = lawful := by decide
theorem «2019두56418-3_literal_fails» : literal «2019두56418-3» ≠ undetermined := by decide
theorem «2022두51567-1_literal» : literal «2022두51567-1» = lawful := by decide
theorem «2020두53224-1_literal» : literal «2020두53224-1» = unlawful := by decide
theorem «2022두62208-1_literal» : literal «2022두62208-1» = unlawful := by decide
theorem «2021두44951-1_literal» : literal «2021두44951-1» = unlawful := by decide
theorem «2022두42228-1_literal» : literal «2022두42228-1» = lawful := by decide
theorem «2025두32962-1_literal» : literal «2025두32962-1» = lawful := by decide
theorem «2025두32962-2_literal_fails» : literal «2025두32962-2» ≠ undetermined := by decide
theorem «2025두35812-1_literal» : literal «2025두35812-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2013두13266-1", «2013두13266-1», unlawful),
  ("2013두13266-2", «2013두13266-2», unlawful),
  ("2014두37924-1", «2014두37924-1», unlawful),
  ("2014두37924-2", «2014두37924-2», unlawful),
  ("2013두15224-1", «2013두15224-1», lawful),
  ("2013두15224-4", «2013두15224-4», unlawful),
  ("2013두25177-1", «2013두25177-1», unlawful),
  ("2014두40722-1", «2014두40722-1», unlawful),
  ("2014두40722-2", «2014두40722-2», unlawful),
  ("2013두7384-1", «2013두7384-1», lawful),
  ("2014두43516-1", «2014두43516-1», undetermined),
  ("2015두3270-1", «2015두3270-1», unlawful),
  ("2015두3270-2", «2015두3270-2», unlawful),
  ("2015두3270-3", «2015두3270-3», unlawful),
  ("2015두46963-1", «2015두46963-1», lawful),
  ("2015두45700-1", «2015두45700-1», unlawful),
  ("2015두3096-1", «2015두3096-1», lawful),
  ("2015두3096-3", «2015두3096-3», lawful),
  ("2015두40941-1", «2015두40941-1», unlawful),
  ("2015두41821-1", «2015두41821-1», unlawful),
  ("2016두59546-1", «2016두59546-1», unlawful),
  ("2017두55268-1", «2017두55268-1», unlawful),
  ("2017두55268-2", «2017두55268-2», unlawful),
  ("2017두57899-1", «2017두57899-1», unlawful),
  ("2017두57899-2", «2017두57899-2», unlawful),
  ("2017두47847-1", «2017두47847-1», unlawful),
  ("2017두47847-2", «2017두47847-2», unlawful),
  ("2018두33449-1", «2018두33449-1», unlawful),
  ("2018두33449-2", «2018두33449-2», unlawful),
  ("2018두65538-1", «2018두65538-1», lawful),
  ("2018두65538-2", «2018두65538-2», lawful),
  ("2019두56418-1", «2019두56418-1», lawful),
  ("2019두56418-2", «2019두56418-2», lawful),
  ("2019두56418-3", «2019두56418-3», undetermined),
  ("2022두51567-1", «2022두51567-1», lawful),
  ("2020두53224-1", «2020두53224-1», unlawful),
  ("2022두62208-1", «2022두62208-1», unlawful),
  ("2021두44951-1", «2021두44951-1», unlawful),
  ("2022두42228-1", «2022두42228-1», lawful),
  ("2025두32962-1", «2025두32962-1», lawful),
  ("2025두32962-2", «2025두32962-2», undetermined),
  ("2025두35812-1", «2025두35812-1», lawful)
]

end VJK.Gift.Scope.Validation

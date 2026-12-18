import VerifiedJudgeKr.Civil.TortLimitation

/-!
# 불법행위 손해배상청구권 소멸시효 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/tort766/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Civil.TortLimitation.Validation

open Verdict

/-- 2013다50435-1 (선고 20150115). 부곡레저의 공동대표이사 피고 1, 3이 공모하여 회사 자금을 횡령한 사안. 원심은 원고(감사로 업무수행 안 함)나 부동산개발팀장은 법인의 이익을 정당하게 보전할 권한을 가진 임직원이 아니어서 이들이 안 것으로 단기시효가 진행하지 않는다며 시효항변을 배척했고, 대법원은 이를 지지했다. 구체적 날짜는 판결문에 없다. -/
def «2013다50435-1» : Facts := { date := 20150115, decided := 20150115, knowUnknown := some true, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2013다73957-3 (선고 20150910). 1984. 4. 2. 사고 후 헌병대가 자살로 발표했고, 의문사위(2002. 9. 10. 타살 발표)와 국방부 특별조사단(2002. 11. 28. 자살 발표)의 상반된 발표를 거쳐 2004. 6. 28. 의문사위가 타살이라는 최종 조사결과를 발표할 때까지 권리행사를 기대할 수 없는 객관적 장애가 있었다. 원고들은 그로부터 약 2년 10개월 뒤인 2007.  -/
def «2013다73957-3» : Facts := { date := 19840402, decided := 20150910, act := some 19840402, claim := some 20070416, stateMoney := some true, pastHistory := some false, minorSexual := some false, abuse := some true }

/-- 2014다14627-1 (선고 20151223). 불법행위일(사고일, 약 52년 전, 날짜 미기재)부터 5년의 시효는 완성되었다. 국방부가 2009. 12. 7.경 재조사 결과로 사망원인을 알려 신뢰를 부여했더라도, 원고들은 그로부터 6개월을 넘겨 약 1년 4개월 뒤 소를 제기했고(소 제기일은 '1년 4개월 정도 지난 시점'에서 추정) 6월 이상 지연될 특별한 사정이 없으므로, 시효항변을 권리남용으로 배척 -/
def «2014다14627-1» : Facts := { date := 20151223, decided := 20151223, know := some 20091207, claim := some 20110401, knowUnknown := some false, stateMoney := some true, pastHistory := some false, minorSexual := some false, abuse := some false }

/-- 2014다230535-2 (선고 20170215). 수술은 1950년경부터 1978년경 사이에 행해졌다. 한센인피해사건법에 따른 피해자 결정(2010. 6. 24.~2012. 6. 27.) 시까지 객관적 장애사유가 있었고, 보상입법 개정안 발의 등으로 입법적 피해보상을 기대할 특수한 사정이 있어 피해자 결정일부터 3년 내 소를 제기한 원고들은 상당한 기간 내 권리를 행사했다는 원심을 수긍했다. 소 제기일은  -/
def «2014다230535-2» : Facts := { date := 20170215, decided := 20170215, stateMoney := some true, pastHistory := some false, minorSexual := some false, abuse := some true }

/-- 2013다26708-3 (선고 20171109). 원심은 위 원고들의 채권이 시효로 소멸했다고 보고, 한국혈우재단의 치료비 지원은 별개 법인의 지원이라 채무 승인·변제가 아니어서 시효중단·시효이익 포기가 아니며, 녹십자의 고소나 인과관계 증명 곤란 등 사정만으로는 시효항변이 권리남용이 아니라고 했다. 대법원은 이를 수긍했다. 기산점·시효의 종류와 날짜는 판결문에 없다. -/
def «2013다26708-3» : Facts := { date := 20171109, decided := 20171109, stateMoney := some false, pastHistory := some false, minorSexual := some false, abuse := some false }

/-- 2013다26708-4 (선고 20171109). 원심은 급성간염 환자(원고 2, 14)는 최초 발견일부터 최대 잠복기 160일이 지난 때, 항바이러스치료를 받은 원고 3, 31, 36은 치료를 받은 때, 만성간염 환자 원고 15, 23, 44는 실제 간 손상 증상 발현 시를 기산점으로 보고, 모두 10년 내 소가 제기되었거나 소 제기 10년 이전 증상 발현 증거가 없다며 시효항변을 배척했다. 대법원은 이 -/
def «2013다26708-4» : Facts := { date := 20171109, decided := 20171109, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2017다252987-2 (선고 20171205). 피고가 2006. 12. 6. 공정위 시정명령을 받고 2007. 1. 15.경 대리점주들에게 이를 통지하여, 원고들은 그 무렵부터 각 구입강제 행위가 있을 때마다 불법행위임을 인식했다. 그러나 대리점 영업을 계속한 기간에는 권리행사를 기대할 수 없는 객관적인 사실상 장애사유가 있었고 그 장애는 거래관계 종료일에 해소되었으므로 소멸시효는 거래종료일부터 진행한 -/
def «2017다252987-2» : Facts := { date := 20171205, decided := 20171205, know := some 20070115, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false, abuse := some true }

/-- 2018다241403-1 (선고 20180913). 원심은 금융위 조사결과 발표(2011. 2. 23.) 내지 영업정지 확정(2011. 5. 31.)경 원고들이 손해 및 가해자를 알았다고 보아 2016. 1. 26. 접수된 소는 시효 완성이라 했다. 대법원은 피고들의 혐의 부인, 형사 1심 유죄판결(2016. 1. 25.), 민사 1심 사용자책임 인정 판결(2015. 11. 26.경부터), 도이치은행이 제재 -/
def «2018다241403-1» : Facts := { date := 20180913, decided := 20180913, claim := some 20160126, knowUnknown := some true, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2013다67587-4 (선고 20181129). 청구권협정 관련 문서 비공개와 개인청구권까지 해결되었다는 견해의 확산 등으로 소 제기 당시까지 대한민국에서 객관적으로 권리를 행사할 수 없는 장애사유가 있었으므로, 피고의 시효완성 주장은 권리남용이라는 환송 후 원심을 수긍했다. 강제노동 일자·소 제기일은 판결문에 없다. -/
def «2013다67587-4» : Facts := { date := 20181129, decided := 20181129, stateMoney := some false, pastHistory := some false, minorSexual := some false, abuse := some true }

/-- 2015다45420-4 (선고 20181129). 피고의 소멸시효 완성 주장은 현저히 부당하여 신의칙에 반하는 권리남용이라는 원심 결론을 수긍했다. 날짜는 판결문에 없다. -/
def «2015다45420-4» : Facts := { date := 20181129, decided := 20181129, stateMoney := some false, pastHistory := some false, minorSexual := some false, abuse := some true }

/-- 2016다43872-1 (선고 20181227). 채권자인 원고가 지방자치단체여서 지방재정법 제82조 제1항의 5년 시효가 적용된다. 원심은 1차 계약 및 총괄계약 체결일인 2004. 12. 30. 총공사금액 전부에 관한 손해가 현실화되었다며 5년 경과 후 제기된 소의 채권 전부가 시효로 소멸했다고 보았다. 대법원은 총괄계약만으로 총공사대금이 확정되지 않으므로 연차별 계약마다 공사대금 확정 여부를 심리해  -/
def «2016다43872-1» : Facts := { date := 20041230, decided := 20181227, act := some 20041230, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 2018다255105-1 (선고 20190131). 위법한 환지처분이 1980. 1. 23. 인가·고시되어 종전 소유자 소외 1이 다음 날 소유권을 잃었고, 그의 손해배상청구권은 1980. 1. 24.부터 민법 제766조 제2항의 시효가 진행되어 늦어도 1990. 1. 24. 완성되었다. 원고는 1992년에 토지를 매수했을 뿐 소유권이나 손해배상청구권을 취득하지 못했다. 원심의 이유는 잘못이나 청구기각 결론 -/
def «2018다255105-1» : Facts := { date := 19800124, decided := 20190131, act := some 19800124, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2016다1687-1 (선고 20190725). 원심은 사고일(2006. 3.경, 날짜는 추정) 손해 및 가해자를 알았다며 3년이 지난 2012. 3. 21.경 청구는 시효 완성이라 했다. 대법원은 사고 직후에는 언어장애·치매 등으로 인한 손해가 현실화되었다고 단정하기 어렵고, 2011. 11.경 첫 장애진단, 2014. 1.경 신체감정에서 치매 진단이 나온 경과 등을 고려하면 원고 측이 손해를 확실히  -/
def «2016다1687-1» : Facts := { date := 20060301, decided := 20190725, act := some 20060301, claim := some 20120321, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2017다276679-2 (선고 20190829). 채권자인 원고가 국가여서 국가재정법 제96조 제1항의 5년 시효가 적용된다. 원심은 1차 계약·총괄계약 체결일인 2010. 3. 24. 총공사금액 전부의 손해가 현실화되었다며 5년 경과 후 제기된 소의 채권 전부가 시효로 소멸했다고 보았다. 대법원은 총괄계약만으로 총공사대금이 확정되지 않으므로 차수별 계약(2010. 3. 30.~2012. 1. 13.) 시 -/
def «2017다276679-2» : Facts := { date := 20100324, decided := 20190829, act := some 20100324, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 2018다233686-3 (선고 20191114). 원심은 구 농지법 부칙에 따라 1998. 12. 31.이 지나 손해가 현실화되었고(기산점 늦어도 1999. 1. 1.) 2013. 5. 22. 소 제기 시 5년이 지났지만 시효항변은 권리남용이라고 했다. 대법원은 2018. 8. 30. 헌법재판소 위헌결정의 효력이 계속 중인 이 사건에도 미쳐 민법 제766조 제2항과 구 예산회계법 제96조의 장기시효가 적용 -/
def «2018다233686-3» : Facts := { date := 19990101, decided := 20191114, act := some 19990101, claim := some 20130522, stateMoney := some true, pastHistory := some true, minorSexual := some false }

/-- 2019다259371-1 (선고 20191213). 원심은 관련사건 1심판결 선고(2014. 12. 11.) 무렵 원고가 요건사실을 인식했다며 3년 경과 후 접수된 소를 시효 완성으로 기각했다. 대법원은 화재 원인 판단에 전문지식이 필요하고 피고가 상급심에서 계속 다툰 점, 원고 대표이사에 대한 구상금 소송 경과 등에 비추어, 관련사건 판결 확정일(2016. 4. 15.)에 비로소 인식했다고 볼 여지가 있다 -/
def «2019다259371-1» : Facts := { date := 20191213, decided := 20191213, know := some 20160415, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2019다231625-1 (선고 20191224). 헌법소원 당해 사건이라 위헌결정 효력이 미쳐 장기시효와 국가재정법 제96조 제2항의 5년 시효는 배제되고 단기시효만 적용된다. 유죄확정판결이 있는 경우 재심 무죄판결 확정일(2011. 1. 13.)에 비로소 요건사실을 인식했다고 보아야 하고, 그로부터 3년 내인 2012. 3. 22. 소를 제기했으므로 시효항변을 배척한 재심 원심을 수긍했다. -/
def «2019다231625-1» : Facts := { date := 20191224, decided := 20191224, know := some 20110113, claim := some 20120322, knowUnknown := some false, stateMoney := some true, pastHistory := some true, minorSexual := some false }

/-- 2019다220526-4 (선고 20200326). 망인은 1950. 7. 16.경 총살되었고, 과거사정리위원회는 2009. 8. 18. 진실규명결정을 했으며 그 통지서는 2009. 9. 11. 원고에게 도달했다. 손해 및 가해자를 안 날은 결정일이 아니라 통지서 송달일인 2009. 9. 11.이고, 2012. 8. 22. 소 제기는 그로부터 3년 내여서 단기시효가 완성되지 않았다는 원심을 수긍했다. 위헌결 -/
def «2019다220526-4» : Facts := { date := 19500716, decided := 20200326, act := some 19500716, know := some 20090911, claim := some 20120822, knowUnknown := some false, stateMoney := some true, pastHistory := some true, minorSexual := some false }

/-- 2018다238865-3 (선고 20200409). 원심은 손해가 1999. 1. 1. 현실화되고 5년 후 소가 제기되었으나 시효항변이 권리남용이라 했다. 대법원은 위헌결정 효력에 따라 민법 제766조 제2항과 구 예산회계법 제96조 제2항이 적용되지 않으므로 원심 이유는 잘못이나 결론은 정당하다고 했다. claim_date는 원고 13의 소 제기일(2013. 7. 4.)이며, 다른 원고들의 소 제기일은 판 -/
def «2018다238865-3» : Facts := { date := 19990101, decided := 20200409, act := some 19990101, claim := some 20130704, stateMoney := some true, pastHistory := some true, minorSexual := some false }

/-- 2019다246573-1 (선고 20200409). 망인은 1950. 12. 27. 경찰에 사살되었고, 과거사정리위원회는 2008. 6. 24. 진실규명결정을 했으나 원고들에게 통지되었거나 원고들이 그 내용을 알았다는 증거가 없다. 원고들은 2016. 12. 국가기록원에서 자료철을 열람·등사한 때 비로소 결정을 알게 되었고(know_date는 그 달 1일로 추정) 그로부터 3년 내 소를 제기했으므로 단기시효 -/
def «2019다246573-1» : Facts := { date := 19501227, decided := 20200409, act := some 19501227, know := some 20161201, knowUnknown := some false, stateMoney := some true, pastHistory := some true, minorSexual := some false }

/-- 2018다239455-1 (선고 20200429). 망인은 1950. 10. 18.경 해군·경찰에 사살되었고, 2008. 12. 30. 진실규명결정(다른 자녀의 신청)이 있었으며, 원고는 2016. 11. 15. 소를 제기했다. 원심은 장기시효 완성으로 청구를 기각했으나, 대법원은 위헌결정에 따라 장기시효와 구 회계법 제32조는 적용되지 않고 단기시효만 적용된다며 파기했다. 단기시효 기산점은 진실규명결정통지 -/
def «2018다239455-1» : Facts := { date := 19501018, decided := 20200429, act := some 19501018, claim := some 20161115, stateMoney := some true, pastHistory := some true, minorSexual := some false }

/-- 2018다286925-1 (선고 20200429). 망인은 1950. 7.경~8.경 헌병대·경찰에 사살되었고(act_date는 1950. 7. 1.로 추정), 2009. 11. 17. 진실규명결정이 있었으며, 원고들은 2017. 5. 15. 소를 제기했다. 원심은 장기시효 완성으로 기각했으나, 대법원은 위헌결정에 따라 장기시효는 적용되지 않고 단기시효만 적용된다며 파기했다. 단기시효 기산점은 진실규명결정통지 -/
def «2018다286925-1» : Facts := { date := 19500701, decided := 20200429, act := some 19500701, claim := some 20170515, stateMoney := some true, pastHistory := some true, minorSexual := some false }

/-- 2019다220380-1 (선고 20200514). 원심은 손해가 1999. 1. 1. 현실화되었고 그로부터 5년 후 소가 제기되었으나 시효항변은 권리남용이라 했다. 대법원은 위헌결정 효력에 따라 민법 제766조 제2항과 구 예산회계법 제96조 제2항이 적용되지 않으므로 원심 이유는 잘못이나 시효항변 배척 결론은 정당하다고 했다. 소 제기일은 판결문에 없다. -/
def «2019다220380-1» : Facts := { date := 19990101, decided := 20200514, act := some 19990101, stateMoney := some true, pastHistory := some true, minorSexual := some false }

/-- 2019다276307-2 (선고 20201126). 위헌결정 효력에 따라 장기시효와 구 예산회계법 제71조 제2항은 적용되지 않고 단기시효만 적용된다. 원고들은 재심 무죄판결이 확정된 2013. 8.과 9.(know_date는 2013. 8. 1.로 추정) 이후에야 요건사실을 인식할 수 있었고 그로부터 3년 내 소를 제기했으므로 단기시효는 완성되지 않았다며 원심 결론을 수긍했다. 소 제기일은 판결문에 없다. -/
def «2019다276307-2» : Facts := { date := 20201126, decided := 20201126, know := some 20130801, knowUnknown := some false, stateMoney := some true, pastHistory := some true, minorSexual := some false }

/-- 2020다205455-2 (선고 20201210). 원고들은 1980. 12.경 강제 해고되었고(act_date는 그 달 1일로 추정) 1987. 8. 블랙리스트가 발견되었다. 과거사정리위원회는 2010. 6. 30. 진실규명결정을 했고 소는 2013. 6. 18. 제기되었다. 단기시효 기산점은 통지서 송달일인데, 송달일이 불명확하더라도 결정일부터 3년 내 소가 제기되었으므로 단기시효는 완성되지 않았다며 시 -/
def «2020다205455-2» : Facts := { date := 19801201, decided := 20201210, act := some 19801201, claim := some 20130618, stateMoney := some true, pastHistory := some true, minorSexual := some false }

/-- 2016다211606-2 (선고 20210114). 원심은 1979. 12. 석방 시(act_date는 그 달 1일로 추정)부터 5년이 지나 구 예산회계법상 시효가 완성되었으나, 2013. 4. 18. 대법원 결정 시까지 객관적 장애가 있었고 그로부터 6개월 내 소를 제기했으므로 시효항변은 권리남용이라 했다. 대법원은 위헌결정 효력으로 민법 제766조 제2항과 구 예산회계법 제71조 제2항이 적용되지 않으므 -/
def «2016다211606-2» : Facts := { date := 19791201, decided := 20210114, act := some 19791201, stateMoney := some true, pastHistory := some true, minorSexual := some false }

/-- 2020다206564-2 (선고 20210429). 원심은 원고 2, 3이 불법구금이 해소된 1987. 7.경 손해와 가해자를 알 수 있었다며 단기시효 완성을 인정했다. 대법원은 원고 2, 3에 대한 조서가 원고 1의 국가보안법 위반 유죄 증거로 쓰였고 수사 목적이 동일하므로, 원고 1의 재심 무죄판결이 확정된 2017. 12. 8.에야 요건사실을 인식했다고 봄이 합리적이고 그로부터 3년 내인 2018. 5 -/
def «2020다206564-2» : Facts := { date := 19870706, decided := 20210429, act := some 19870706, know := some 20171208, claim := some 20180530, knowUnknown := some false, stateMoney := some true, minorSexual := some false }

/-- 2016다11257-1 (선고 20210729). 2002. 4. 16. 사고 후 종전 소송의 신체감정에서 사고일부터 4.982년의 여명이 예측되어 2004. 1. 15. 일시금 화해권고결정이 확정되었다. 원심은 추가 손해가 날마다 발생해 소 제기일부터 역산 3년 이내 부분은 시효 미완성이라 했으나, 대법원은 추가 손해 배상청구권은 늦어도 예측된 여명기간이 지난 때(know_date는 사고일+4.982년으 -/
def «2016다11257-1» : Facts := { date := 20020416, decided := 20210729, act := some 20020416, know := some 20070410, claim := some 20120716, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2016다259363-2 (선고 20210729). 원고는 1980. 6. 3.경 영장 없이 연행되어 불법구금·가혹행위를 당하고 유죄판결이 1981. 6. 9. 확정되었으나 재심 무죄판결이 2012. 6. 8. 확정되었다. 원심은 장기시효 완성으로 청구를 기각했으나, 대법원은 위헌결정 효력에 따라 민법 제766조 제2항과 구 예산회계법 제71조 제2항이 적용되지 않고 단기시효만 적용된다며 파기했다. 단기시효 -/
def «2016다259363-2» : Facts := { date := 19800603, decided := 20210729, act := some 19800603, stateMoney := some true, pastHistory := some true, minorSexual := some false }

/-- 2019다297137-1 (선고 20210819). 피고는 2001. 7. 하순경부터 2002. 8. 초순경까지 만 10~11세 원고를 4회 강간했다. 원고는 2016. 5.경 피고와 우연히 마주친 뒤 증상이 악화되어 2016. 6. 7.경 처음 외상 후 스트레스 장애 진단을 받았다. 대법원은 그 진단 시에 손해가 현실화되어 그때부터 민법 제766조 제2항의 시효가 진행한다며 시효항변을 배척한 원심을 수긍했 -/
def «2019다297137-1» : Facts := { date := 20160607, decided := 20210819, act := some 20160607, stateMoney := some false, pastHistory := some false, minorSexual := some true }

/-- 2021다220642-1 (선고 20211111). 피고는 2008. 1. 15.부터 2012. 4. 16.까지 19회 형식적으로 입원해 보험금을 편취했다. 각 보험금 지급 시마다 손해가 현실화되어 개별적으로 시효가 진행하므로, 2018. 12. 3. 소 제기일부터 역산해 10년 이전에 지급된 제1~6 보험금 부분은 민법 제766조 제2항의 10년이 지나 소멸했는데, 원심은 이 장기시효 주장을 판단하지 않았 -/
def «2021다220642-1» : Facts := { date := 20211111, decided := 20211111, claim := some 20181203, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2021다220642-2 (선고 20211111). 제1심은 단기시효 주장을 배척했고, 대법원은 나머지 부분에 대한 피고의 상고를 기각했다. 상법상 5년 단기시효는 불법행위 손해배상채권에 적용되지 않아 판단 누락이 결과에 영향이 없다고 했다. -/
def «2021다220642-2» : Facts := { date := 20211111, decided := 20211111, claim := some 20181203, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2019다282197-2 (선고 20220114). 원심은 폐기처분일(2013. 3. 25.)부터 5년이 지난 2018. 5. 16. 소가 제기되어 장기시효가 완성되었다고 했다. 대법원은 위법한 폐기로 인한 손해는 형사재판 확정 전에는 잠재적일 뿐이고 무죄판결이 확정된 2015. 5. 21.에 현실화되므로 그때부터 장기시효가 진행하며, 그로부터 5년 내 소가 제기되어 시효가 완성되지 않았다며 파기했다. -/
def «2019다282197-2» : Facts := { date := 20150521, decided := 20220114, act := some 20150521, claim := some 20180516, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 2020다255375-1 (선고 20220512). 원심은 원고 경영진의 배임 혐의에 대한 형사 1심 무죄판결 선고(2012. 10. 5.)경 원고가 피고를 가해자로 인식했다며 3년 경과로 시효 완성이라 했다. 대법원은 배임 공소사실이 '대표이사 불법행위에 대한 가담·인식'을 핵심으로 해 손해배상청구권 발생과 직접 관련되므로, 그 무죄판결이 확정된 2013. 8. 22.에야 요건사실을 현실적·구체적으로 인식 -/
def «2020다255375-1» : Facts := { date := 20220512, decided := 20220512, know := some 20130822, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2022다206384-1 (선고 20220630). 피고는 원고가 성년에 이른 2013. 4. 2.부터 단기시효가 진행해 완성되었다고 항변했다. 원심은 위력에 의한 행위의 위법성 인식이 어려웠던 점, 2018년 미투 운동을 계기로 피해를 진술한 경위, 피고가 형사절차에서 극구 다툰 점 등을 들어 형사 1심 유죄판결 선고일(2018. 9. 20.)부터 단기시효가 진행한다며 항변을 배척했고, 대법원은 이를 수긍 -/
def «2022다206384-1» : Facts := { date := 20220630, decided := 20220630, know := some 20180920, majority := some 20130402, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some true }

/-- 2019다241455-1 (선고 20220907). 원고 1은 1973. 4. 3. 불법체포되어 고문을 당하고 강박 상태에서 낸 전역지원서에 따라 1973. 4. 20.부로 전역처분을 받았다. 원심은 1973. 4.경 손해와 가해자를 알았다며 단기시효 완성을 인정했다. 대법원은 외관상 유효한 전역처분이 있었으므로 전역처분 무효확인 승소판결이 확정된 2017. 9. 23.에야 요건사실을 인식하고 소로써 청구할 -/
def «2019다241455-1» : Facts := { date := 19730403, decided := 20220907, act := some 19730403, know := some 20170923, claim := some 20180313, knowUnknown := some false, stateMoney := some true, minorSexual := some false }

/-- 2018다224408-4 (선고 20220929). 원심은 늦어도 1980년대까지 종료된 가해행위 이후 5년이 지나 소가 제기되었으나 시효항변이 권리남용이라 했다. 대법원은 위헌결정 효력이 미쳐 민법 제766조 제2항과 구 예산회계법 제71조 제2항이 적용되지 않으므로, 이유는 잘못이나 장기시효 항변 배척의 결론은 정당하다고 했다. 구체적 날짜는 판결문에 없다. -/
def «2018다224408-4» : Facts := { date := 20220929, decided := 20220929, stateMoney := some true, pastHistory := some true, minorSexual := some false }

/-- 2018다247715-2 (선고 20221130). 원고 1은 1991. 6. 24. 구속되어 위법한 조사와 접견교통권 침해를 당했고, 2007. 11. 13. 진실규명결정, 2015. 5. 14. 재심 무죄 확정을 거쳐 2015. 11. 3. 소를 제기했다. 원심은 수사과정 개별 불법행위 부분에 장기시효 완성을 인정했으나, 대법원은 위헌결정 효력에 따라 민법 제766조 제2항과 구 예산회계법 제96조 제2 -/
def «2018다247715-2» : Facts := { date := 19910624, decided := 20221130, act := some 19910624, claim := some 20151103, stateMoney := some true, pastHistory := some true, minorSexual := some false }

/-- 2018다247715-3 (선고 20221130). 원심은 피고 2, 3, 4 개인의 소멸시효 항변이 권리남용이 아니라며 원고들의 청구를 배척했고, 대법원은 이유 설시에 일부 부적절한 부분이 있으나 결론을 수긍했다. 위헌결정의 효력은 국가배상청구에 관한 것이며, 개인에 대한 시효의 종류와 기산점은 판결문에 구체적으로 나오지 않는다. -/
def «2018다247715-3» : Facts := { date := 20221130, decided := 20221130, claim := some 20151103, stateMoney := some false, pastHistory := some true, minorSexual := some false, abuse := some false }

/-- 2019다216879-1 (선고 20221130). 1951. 2. 9.~11. 국군이 거창 주민 수백 명을 사살했고, 1998. 2. 17. 거창사건법에 따른 사망자·유족결정이 있었으며, 원고들은 2017. 2. 10. 소를 제기했다. 원심은 구 회계법 제32조의 5년 시효가 완성되고 권리남용 재항변도 이유 없다고 했다. 대법원은 과거사정리위원회의 진실규명결정이 없어도 거창사건은 과거사정리법 제2조 제1항 -/
def «2019다216879-1» : Facts := { date := 19510209, decided := 20221130, act := some 19510209, claim := some 20170210, stateMoney := some true, pastHistory := some true, minorSexual := some false }

/-- 2020다210976-2 (선고 20230112). 원고는 1977. 11. 11. 체포·구속되었다가 1978. 5. 15. 석방되고 1980. 1. 19. 면소판결이 확정되었으며, 2013. 9. 17. 국가배상 소를 제기했다(재심을 거쳐 위자료 청구 부분이 다시 심리됨). 긴급조치 사건은 과거사정리법 제2조 제1항 제4호에 해당해 장기시효가 적용되지 않고 단기시효만 문제된다. 단기시효는 손해 및 가해자를 -/
def «2020다210976-2» : Facts := { date := 19771111, decided := 20230112, act := some 19771111, claim := some 20130917, stateMoney := some true, pastHistory := some true, minorSexual := some false }

/-- 2021다201184-2 (선고 20230112). 원고는 1974. 4. 23. 구속되었다가 1974. 8. 8. 기소 없이 석방되었고, 2007~2008년 민주화보상금 지급결정에 동의했으며, 2019. 5. 10. 소를 제기했다. 원심은 석방 시 손해와 가해자를 알았다며 단기시효 완성을 인정했다. 대법원은 장기시효는 적용되지 않고 단기시효는 '권리를 행사할 수 있는 때'가 도래해야 진행하는데, 형사재심이 -/
def «2021다201184-2» : Facts := { date := 19740423, decided := 20230112, act := some 19740423, claim := some 20190510, stateMoney := some true, pastHistory := some true, minorSexual := some false }

/-- 2020다270633-3 (선고 20230202). 원고는 1976. 3. 10.경 연행되어 유죄판결 후 1977. 3. 10. 석방되었고, 재심 무죄판결이 2013. 8. 3. 확정되었다. 2013. 9. 13. 선행소송을 제기했으나 민주화보상법상 재판상 화해를 이유로 각하판결이 2018. 5. 15. 확정되었고, 2018. 8. 30. 위헌결정 후 2019. 2. 22. 다시 소를 제기했다. 장기시효는  -/
def «2020다270633-3» : Facts := { date := 19760310, decided := 20230202, act := some 19760310, know := some 20130803, claim := some 20190222, knowUnknown := some false, stateMoney := some true, pastHistory := some true, minorSexual := some false }

/-- 2021다202903-2 (선고 20230309). 원고 1은 1998. 5. 14. 귀국 직후 임의동행 형식으로 연행되어 1998. 5. 16.까지 불법구금 상태에서 조사받았다. 원심은 불법구금만 따로 떼어 과거사정리법상 중대한 인권침해사건에 해당하지 않는다며 시효 완성을 인정했다. 대법원은 수사발표·보도자료 배포·지명수배·불법구금이 모두 중대한 인권침해·조작의혹사건을 구성하는 일부이므로 장기시효가 적용되 -/
def «2021다202903-2» : Facts := { date := 19980514, decided := 20230309, act := some 19980514, stateMoney := some true, pastHistory := some true, minorSexual := some false }

/-- 2019다279788-2 (선고 20230316). 원고 1은 1979. 10. 17. 시위 참여로 체포되어 영장 없이 구금되고 가혹행위를 당했으며, 2015. 11. 9. 부마항쟁 관련자로 인정받고 2017. 9. 21. 가족들과 함께 소를 제기했다. 원심은 가족들이 가혹행위 당시 요건사실을 알았다며 단기시효 완성을 인정했다. 대법원은 단기시효는 '권리를 행사할 수 있는 때'가 도래해야 진행하는데, 긴급조 -/
def «2019다279788-2» : Facts := { date := 19791017, decided := 20230316, act := some 19791017, claim := some 20170921, stateMoney := some true, minorSexual := some false }

/-- 2021다213477-4 (선고 20230427). 원심은 원고가 노조 위원장의 진정서 제출일(2014. 6. 14.)이나 소 제기일에서 역산한 3년 시점(2015. 1. 18.)에 차별적 처우의 불법행위를 인식했다고 보기 어렵다며 시효항변을 배척했고, 대법원은 이를 수긍했다. claim_date는 역산일에서 추정했다. -/
def «2021다213477-4» : Facts := { date := 20230427, decided := 20230427, claim := some 20180118, knowUnknown := some true, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2021다229588-5 (선고 20230427). 원심은 진정서 제출일(2014. 6. 14.)이나 소 제기일에서 역산한 3년 시점(2015. 2. 26.)에 원고들이 차별적 처우의 불법행위를 현실적·구체적으로 인식했다고 보기 어렵다며 시효항변을 배척했고, 대법원은 이를 수긍했다. claim_date는 역산일에서 추정했다. -/
def «2021다229588-5» : Facts := { date := 20230427, decided := 20230427, claim := some 20180226, knowUnknown := some true, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2021다229618-3 (선고 20230427). 원심은 노조 지부장의 진정서 제출일인 2014. 6. 24. 당시 원고가 차별적 처우의 불법행위를 현실적·구체적으로 인식했다고 인정하기 어렵다며 시효항변을 배척했고, 대법원은 이를 수긍했다. 소 제기일은 판결문에 없다. -/
def «2021다229618-3» : Facts := { date := 20230427, decided := 20230427, knowUnknown := some true, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2020다236848-1 (선고 20231026). 이사·감사의 임무해태책임은 위임관계로 인한 채무불이행책임이므로 단기시효가 적용되지 않는다며 피고 2, 3의 단기시효 항변을 배척한 원심을 수긍했다. 횡령 유죄판결은 2016. 5. 24. 확정되었다. 행위일과 소 제기일은 판결문에 특정되어 있지 않다. -/
def «2020다236848-1» : Facts := { date := 20231026, decided := 20231026, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2020다236848-2 (선고 20231026). 상법 401조의2 1항의 책임은 이사로 의제되는 데 따른 책임이므로 단기시효가 적용되지 않는다며 피고 1(회장)의 시효항변을 배척한 원심을 수긍했다. -/
def «2020다236848-2» : Facts := { date := 20231026, decided := 20231026, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2018다303653-4 (선고 20231221). 일제강점기 강제동원 피해자와 상속인들이 2014. 2. 27. 소를 제기했다. 2012년 대법원 판결 이후에도 논란이 계속되었으므로 2018. 10. 30. 전원합의체 판결 선고 때까지는 객관적으로 권리를 사실상 행사할 수 없는 장애사유가 있었다고 보고, 피고의 시효 항변을 권리남용으로 배척한 원심을 수긍했다. 강제동원 일시는 판결문에 특정되어 있지 않다. -/
def «2018다303653-4» : Facts := { date := 20231221, decided := 20231221, claim := some 20140227, stateMoney := some false, pastHistory := some false, minorSexual := some false, abuse := some true }

/-- 2019다17485-4 (선고 20231221). 망인들은 2013. 3. 11. 소를 제기했다. 2018. 10. 30. 전원합의체 판결 선고 때까지는 객관적 장애사유가 있었다고 보고, 피고의 시효 항변을 권리남용으로 배척한 원심을 수긍했다. 강제동원 일시는 판결문에 특정되어 있지 않다. -/
def «2019다17485-4» : Facts := { date := 20231221, decided := 20231221, claim := some 20130311, stateMoney := some false, pastHistory := some false, minorSexual := some false, abuse := some true }

/-- 2019다208021-2 (선고 20231228). 망인은 2014. 11. 14. 소를 제기했다. 2018. 10. 30. 전원합의체 판결 선고 때까지는 객관적 장애사유가 있었다고 보고, 피고의 시효 항변을 권리남용으로 배척한 원심을 수긍했다. 강제동원 일시는 판결문에 특정되어 있지 않다. -/
def «2019다208021-2» : Facts := { date := 20231228, decided := 20231228, claim := some 20141114, stateMoney := some false, pastHistory := some false, minorSexual := some false, abuse := some true }

/-- 2018다47533-4 (선고 20240111). 피해자의 상속인들이 2015. 5. 12. 소를 제기했다. 2018. 10. 30. 전원합의체 판결 선고 때까지 상속인들에게 객관적 장애사유가 있었다며, 원심 이유에 일부 부적절한 점이 있으나 시효 항변을 배척한 결론은 정당하다고 했다. 강제동원 일시는 판결문에 특정되어 있지 않다. -/
def «2018다47533-4» : Facts := { date := 20240111, decided := 20240111, claim := some 20150512, stateMoney := some false, pastHistory := some false, minorSexual := some false, abuse := some true }

/-- 2019다3226-4 (선고 20240125). 근로정신대 피해자와 상속인들이 2013. 2. 14. 소를 제기했다. 2018. 10. 30. 전원합의체 판결 선고 때까지 객관적 장애사유가 있었다며 시효 항변을 배척한 결론을 수긍했다. 강제동원 일시는 판결문에 특정되어 있지 않다. -/
def «2019다3226-4» : Facts := { date := 20240125, decided := 20240125, claim := some 20130214, stateMoney := some false, pastHistory := some false, minorSexual := some false, abuse := some true }

/-- 2023다249456-2 (선고 20240530). 전사확인서를 받은 2017. 2. 23.까지 통지의무 위반의 계속적 불법행위가 있었다. 소 제기일(2019. 3. 4.)에서 역산해 5년이 되는 2014. 3. 4. 이전에 발생한 부분과 그 전에 사망한 부모들의 청구권은 국가에 대한 5년 시효로 소멸했다. 장애사유 해소일(2017. 2. 23.)부터 6개월이 지나 소를 제기했으므로 시효 항변이 권리남용이  -/
def «2023다249456-2» : Facts := { date := 20240530, decided := 20240530, know := some 20170223, claim := some 20190304, stateMoney := some true, pastHistory := some false, minorSexual := some false, abuse := some false }

/-- 2024다296213-2 (선고 20250814). 담합 입찰은 2013. 4. 23.부터 2015. 7. 21.까지 있었고, 공정위 처분일인 2020. 4. 27.에 인식했다. 2020. 11. 26. 소를 제기했다. 원심은 2023. 11. 24. 불법행위 청구를 예비적으로 추가했으므로 시효가 완성됐다고 보았다. 대법원은 소장에서부터 불법행위 손해배상청구를 하면서 손해액 산정 근거만 달리한 것이므로 소  -/
def «2024다296213-2» : Facts := { date := 20130423, decided := 20250814, act := some 20130423, know := some 20200427, claim := some 20201126, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2025다213347-1 (선고 20250925). 사고는 2020. 3. 30.이었고 보험금은 2020. 4. 28.까지 지급했다. 원심은 보험자가 별도의 구상금채권을 취득했다고 보아 5년 상사시효를 적용하고 시효 항변을 배척했다. 대법원은 보험자대위로 피보험자의 손해배상채권 자체를 취득하므로 민법 766조 1항의 3년 시효가 적용된다며 파기환송했다. 소 제기일이 판결문에 없어 시효 완성 여부는 환송심에서 -/
def «2025다213347-1» : Facts := { date := 20200330, decided := 20250925, act := some 20200330, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2020다225848-3 (선고 20251016). 원심은 각 결제일마다 손해가 확정된다고 보고, 최고 시점에서 3년을 소급한 2013. 11. 22. 이전 결제일 손실분은 시효로 소멸했다고 판단했다. 대법원은 계약 전체의 거래손실이 손해이므로 중도 해지되지 않은 잔여 부분은 계약기간 만료로 총거래손실이 확정된 때 손해가 발생하고 원고도 그때 인식했다며 파기했다. claim_date는 최고일로, 2013.  -/
def «2020다225848-3» : Facts := { date := 20251016, decided := 20251016, claim := some 20161122, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2025다216025-2 (선고 20251211). 업무집행지시자 등의 책임은 법률 규정에 따라 생기는 것이므로 단기시효가 적용되지 않는다는 법리에 따라 시효완성 주장을 배척한 원심 결론을 수긍했다. 송금일과 소 제기일은 판결문에 특정되어 있지 않다. -/
def «2025다216025-2» : Facts := { date := 20251211, decided := 20251211, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2025다211537-1 (선고 20260108). 원고들은 2011. 1. 17. 인수대금을 납입했다. 거래정지는 2011. 3. 22., 상장폐지는 2013. 10. 4.이었다. 손해는 인수대금 지급일에 곧바로 현실적으로 발생했으므로 그때부터 10년이 지난 2021. 10. 13.에 제기한 소는 장기시효가 완성되었다는 원심을 수긍했다. 은행조회서 허위 작성은 2010년(추정)이고, act_date는 손해 -/
def «2025다211537-1» : Facts := { date := 20110117, decided := 20260108, act := some 20110117, claim := some 20211013, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2025다211537-2 (선고 20260108). 피고들이 권리행사를 곤란하게 하거나 객관적 장애사유가 있었다고 보기 어렵고, 시효 완성 후 시효를 원용하지 않을 듯한 태도를 보인 사정도 없다며 권리남용 주장을 배척한 원심을 수긍했다. -/
def «2025다211537-2» : Facts := { date := 20110117, decided := 20260108, act := some 20110117, claim := some 20211013, stateMoney := some false, pastHistory := some false, minorSexual := some false, abuse := some false }

/-- 2023다285162-1 (선고 20260122). 불법행위는 1980. 5. 18. 전후(구금·고문은 1980. 5. 20., 1980. 6. 12., 1980. 6. 20. 등)에 있었다. 보상금 지급결정일(1990. 12. 6.; 소외 3 관련은 1994. 5. 2.)에 손해와 가해자를 알았더라도, 2021. 5. 27. 헌재의 화해간주조항 위헌결정 때까지 가족 고유의 위자료청구권을 행사할 객관적·합리 -/
def «2023다285162-1» : Facts := { date := 19800518, decided := 20260122, act := some 19800518, know := some 19901206, claim := some 20211125, knowUnknown := some false, stateMoney := some true, minorSexual := some false }

/-- 2024다203655-1 (선고 20260129). 사고는 2015. 3. 24.이었다. 원심은 공제회의 권리를 10년 시효의 고유 구상권으로 보아 시효항변을 배척했다. 대법원은 공제회가 수급권자의 손해배상청구권(보험금직접청구권)을 대위취득하므로 민법 766조 1항의 3년 시효가 적용되고, 사고일에서 3년이 지난 2021. 7. 16. 제기된 소는 시효가 완성되었을 가능성이 있다며 파기환송했다. know_d -/
def «2024다203655-1» : Facts := { date := 20150324, decided := 20260129, act := some 20150324, know := some 20150324, claim := some 20210716, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2024다202935-3 (선고 20260923). 1983. 9. 22. 대구 미문화원 폭파 사건 이후 불법구금과 고문이 있었다(act_date는 사건 발생일로 추정). 1984. 3. 2. 석방되었고, 2010. 6. 30. 과거사정리위원회 진실규명결정, 2019. 10. 9. 재심판결 확정, 2020. 8. 18. 소 제기 순이다. 원심은 늦어도 2010. 6. 30. 손해와 가해자를 알았다며 단기시효 -/
def «2024다202935-3» : Facts := { date := 19830922, decided := 20260923, act := some 19830922, know := some 20100630, claim := some 20200818, stateMoney := some true, pastHistory := some true, minorSexual := some false }

theorem «2013다50435-1_ok» : calibrated «2013다50435-1» = unlawful := by decide
theorem «2013다73957-3_ok» : calibrated «2013다73957-3» = unlawful := by decide
theorem «2014다14627-1_fail» : calibrated «2014다14627-1» ≠ lawful := by decide
theorem «2014다230535-2_ok» : calibrated «2014다230535-2» = unlawful := by decide
theorem «2013다26708-3_ok» : calibrated «2013다26708-3» = lawful := by decide
theorem «2013다26708-4_ok» : calibrated «2013다26708-4» = unlawful := by decide
theorem «2017다252987-2_ok» : calibrated «2017다252987-2» = unlawful := by decide
theorem «2018다241403-1_ok» : calibrated «2018다241403-1» = unlawful := by decide
theorem «2013다67587-4_ok» : calibrated «2013다67587-4» = unlawful := by decide
theorem «2015다45420-4_ok» : calibrated «2015다45420-4» = unlawful := by decide
theorem «2016다43872-1_fail» : calibrated «2016다43872-1» ≠ undetermined := by decide
theorem «2018다255105-1_fail» : calibrated «2018다255105-1» ≠ lawful := by decide
theorem «2016다1687-1_fail» : calibrated «2016다1687-1» ≠ undetermined := by decide
theorem «2017다276679-2_fail» : calibrated «2017다276679-2» ≠ undetermined := by decide
theorem «2018다233686-3_ok» : calibrated «2018다233686-3» = unlawful := by decide
theorem «2019다259371-1_ok» : calibrated «2019다259371-1» = unlawful := by decide
theorem «2019다231625-1_ok» : calibrated «2019다231625-1» = unlawful := by decide
theorem «2019다220526-4_ok» : calibrated «2019다220526-4» = unlawful := by decide
theorem «2018다238865-3_ok» : calibrated «2018다238865-3» = unlawful := by decide
theorem «2019다246573-1_ok» : calibrated «2019다246573-1» = unlawful := by decide
theorem «2018다239455-1_fail» : calibrated «2018다239455-1» ≠ undetermined := by decide
theorem «2018다286925-1_fail» : calibrated «2018다286925-1» ≠ undetermined := by decide
theorem «2019다220380-1_ok» : calibrated «2019다220380-1» = unlawful := by decide
theorem «2019다276307-2_ok» : calibrated «2019다276307-2» = unlawful := by decide
theorem «2020다205455-2_ok» : calibrated «2020다205455-2» = unlawful := by decide
theorem «2016다211606-2_ok» : calibrated «2016다211606-2» = unlawful := by decide
theorem «2020다206564-2_fail» : calibrated «2020다206564-2» ≠ unlawful := by decide
theorem «2016다11257-1_ok» : calibrated «2016다11257-1» = lawful := by decide
theorem «2016다259363-2_fail» : calibrated «2016다259363-2» ≠ undetermined := by decide
theorem «2019다297137-1_ok» : calibrated «2019다297137-1» = unlawful := by decide
theorem «2021다220642-1_fail» : calibrated «2021다220642-1» ≠ lawful := by decide
theorem «2021다220642-2_ok» : calibrated «2021다220642-2» = unlawful := by decide
theorem «2019다282197-2_ok» : calibrated «2019다282197-2» = unlawful := by decide
theorem «2020다255375-1_ok» : calibrated «2020다255375-1» = unlawful := by decide
theorem «2022다206384-1_ok» : calibrated «2022다206384-1» = unlawful := by decide
theorem «2019다241455-1_fail» : calibrated «2019다241455-1» ≠ unlawful := by decide
theorem «2018다224408-4_ok» : calibrated «2018다224408-4» = unlawful := by decide
theorem «2018다247715-2_fail» : calibrated «2018다247715-2» ≠ undetermined := by decide
theorem «2018다247715-3_fail» : calibrated «2018다247715-3» ≠ lawful := by decide
theorem «2019다216879-1_fail» : calibrated «2019다216879-1» ≠ undetermined := by decide
theorem «2020다210976-2_ok» : calibrated «2020다210976-2» = unlawful := by decide
theorem «2021다201184-2_ok» : calibrated «2021다201184-2» = unlawful := by decide
theorem «2020다270633-3_fail» : calibrated «2020다270633-3» ≠ unlawful := by decide
theorem «2021다202903-2_ok» : calibrated «2021다202903-2» = unlawful := by decide
theorem «2019다279788-2_fail» : calibrated «2019다279788-2» ≠ unlawful := by decide
theorem «2021다213477-4_ok» : calibrated «2021다213477-4» = unlawful := by decide
theorem «2021다229588-5_ok» : calibrated «2021다229588-5» = unlawful := by decide
theorem «2021다229618-3_ok» : calibrated «2021다229618-3» = unlawful := by decide
theorem «2020다236848-1_ok» : calibrated «2020다236848-1» = unlawful := by decide
theorem «2020다236848-2_ok» : calibrated «2020다236848-2» = unlawful := by decide
theorem «2018다303653-4_ok» : calibrated «2018다303653-4» = unlawful := by decide
theorem «2019다17485-4_ok» : calibrated «2019다17485-4» = unlawful := by decide
theorem «2019다208021-2_ok» : calibrated «2019다208021-2» = unlawful := by decide
theorem «2018다47533-4_ok» : calibrated «2018다47533-4» = unlawful := by decide
theorem «2019다3226-4_ok» : calibrated «2019다3226-4» = unlawful := by decide
theorem «2023다249456-2_fail» : calibrated «2023다249456-2» ≠ lawful := by decide
theorem «2024다296213-2_ok» : calibrated «2024다296213-2» = unlawful := by decide
theorem «2025다213347-1_fail» : calibrated «2025다213347-1» ≠ undetermined := by decide
theorem «2020다225848-3_ok» : calibrated «2020다225848-3» = unlawful := by decide
theorem «2025다216025-2_ok» : calibrated «2025다216025-2» = unlawful := by decide
theorem «2025다211537-1_ok» : calibrated «2025다211537-1» = lawful := by decide
theorem «2025다211537-2_ok» : calibrated «2025다211537-2» = lawful := by decide
theorem «2023다285162-1_fail» : calibrated «2023다285162-1» ≠ unlawful := by decide
theorem «2024다203655-1_fail» : calibrated «2024다203655-1» ≠ undetermined := by decide
theorem «2024다202935-3_fail» : calibrated «2024다202935-3» ≠ unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2013다50435-1_literal» : literal «2013다50435-1» = unlawful := by decide
theorem «2013다73957-3_literal_fails» : literal «2013다73957-3» ≠ unlawful := by decide
theorem «2014다14627-1_literal_fails» : literal «2014다14627-1» ≠ lawful := by decide
theorem «2014다230535-2_literal» : literal «2014다230535-2» = unlawful := by decide
theorem «2013다26708-3_literal_fails» : literal «2013다26708-3» ≠ lawful := by decide
theorem «2013다26708-4_literal» : literal «2013다26708-4» = unlawful := by decide
theorem «2017다252987-2_literal» : literal «2017다252987-2» = unlawful := by decide
theorem «2018다241403-1_literal» : literal «2018다241403-1» = unlawful := by decide
theorem «2013다67587-4_literal» : literal «2013다67587-4» = unlawful := by decide
theorem «2015다45420-4_literal» : literal «2015다45420-4» = unlawful := by decide
theorem «2016다43872-1_literal_fails» : literal «2016다43872-1» ≠ undetermined := by decide
theorem «2018다255105-1_literal_fails» : literal «2018다255105-1» ≠ lawful := by decide
theorem «2016다1687-1_literal_fails» : literal «2016다1687-1» ≠ undetermined := by decide
theorem «2017다276679-2_literal_fails» : literal «2017다276679-2» ≠ undetermined := by decide
theorem «2018다233686-3_literal» : literal «2018다233686-3» = unlawful := by decide
theorem «2019다259371-1_literal» : literal «2019다259371-1» = unlawful := by decide
theorem «2019다231625-1_literal» : literal «2019다231625-1» = unlawful := by decide
theorem «2019다220526-4_literal» : literal «2019다220526-4» = unlawful := by decide
theorem «2018다238865-3_literal» : literal «2018다238865-3» = unlawful := by decide
theorem «2019다246573-1_literal» : literal «2019다246573-1» = unlawful := by decide
theorem «2018다239455-1_literal_fails» : literal «2018다239455-1» ≠ undetermined := by decide
theorem «2018다286925-1_literal_fails» : literal «2018다286925-1» ≠ undetermined := by decide
theorem «2019다220380-1_literal» : literal «2019다220380-1» = unlawful := by decide
theorem «2019다276307-2_literal» : literal «2019다276307-2» = unlawful := by decide
theorem «2020다205455-2_literal» : literal «2020다205455-2» = unlawful := by decide
theorem «2016다211606-2_literal» : literal «2016다211606-2» = unlawful := by decide
theorem «2020다206564-2_literal_fails» : literal «2020다206564-2» ≠ unlawful := by decide
theorem «2016다11257-1_literal» : literal «2016다11257-1» = lawful := by decide
theorem «2016다259363-2_literal_fails» : literal «2016다259363-2» ≠ undetermined := by decide
theorem «2019다297137-1_literal» : literal «2019다297137-1» = unlawful := by decide
theorem «2021다220642-1_literal_fails» : literal «2021다220642-1» ≠ lawful := by decide
theorem «2021다220642-2_literal» : literal «2021다220642-2» = unlawful := by decide
theorem «2019다282197-2_literal» : literal «2019다282197-2» = unlawful := by decide
theorem «2020다255375-1_literal» : literal «2020다255375-1» = unlawful := by decide
theorem «2022다206384-1_literal» : literal «2022다206384-1» = unlawful := by decide
theorem «2019다241455-1_literal_fails» : literal «2019다241455-1» ≠ unlawful := by decide
theorem «2018다224408-4_literal» : literal «2018다224408-4» = unlawful := by decide
theorem «2018다247715-2_literal_fails» : literal «2018다247715-2» ≠ undetermined := by decide
theorem «2018다247715-3_literal_fails» : literal «2018다247715-3» ≠ lawful := by decide
theorem «2019다216879-1_literal_fails» : literal «2019다216879-1» ≠ undetermined := by decide
theorem «2020다210976-2_literal» : literal «2020다210976-2» = unlawful := by decide
theorem «2021다201184-2_literal» : literal «2021다201184-2» = unlawful := by decide
theorem «2020다270633-3_literal_fails» : literal «2020다270633-3» ≠ unlawful := by decide
theorem «2021다202903-2_literal» : literal «2021다202903-2» = unlawful := by decide
theorem «2019다279788-2_literal_fails» : literal «2019다279788-2» ≠ unlawful := by decide
theorem «2021다213477-4_literal» : literal «2021다213477-4» = unlawful := by decide
theorem «2021다229588-5_literal» : literal «2021다229588-5» = unlawful := by decide
theorem «2021다229618-3_literal» : literal «2021다229618-3» = unlawful := by decide
theorem «2020다236848-1_literal» : literal «2020다236848-1» = unlawful := by decide
theorem «2020다236848-2_literal» : literal «2020다236848-2» = unlawful := by decide
theorem «2018다303653-4_literal» : literal «2018다303653-4» = unlawful := by decide
theorem «2019다17485-4_literal» : literal «2019다17485-4» = unlawful := by decide
theorem «2019다208021-2_literal» : literal «2019다208021-2» = unlawful := by decide
theorem «2018다47533-4_literal» : literal «2018다47533-4» = unlawful := by decide
theorem «2019다3226-4_literal» : literal «2019다3226-4» = unlawful := by decide
theorem «2023다249456-2_literal_fails» : literal «2023다249456-2» ≠ lawful := by decide
theorem «2024다296213-2_literal» : literal «2024다296213-2» = unlawful := by decide
theorem «2025다213347-1_literal_fails» : literal «2025다213347-1» ≠ undetermined := by decide
theorem «2020다225848-3_literal» : literal «2020다225848-3» = unlawful := by decide
theorem «2025다216025-2_literal» : literal «2025다216025-2» = unlawful := by decide
theorem «2025다211537-1_literal» : literal «2025다211537-1» = lawful := by decide
theorem «2025다211537-2_literal» : literal «2025다211537-2» = lawful := by decide
theorem «2023다285162-1_literal_fails» : literal «2023다285162-1» ≠ unlawful := by decide
theorem «2024다203655-1_literal_fails» : literal «2024다203655-1» ≠ undetermined := by decide
theorem «2024다202935-3_literal_fails» : literal «2024다202935-3» ≠ unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2013다50435-1", «2013다50435-1», unlawful),
  ("2013다73957-3", «2013다73957-3», unlawful),
  ("2014다14627-1", «2014다14627-1», lawful),
  ("2014다230535-2", «2014다230535-2», unlawful),
  ("2013다26708-3", «2013다26708-3», lawful),
  ("2013다26708-4", «2013다26708-4», unlawful),
  ("2017다252987-2", «2017다252987-2», unlawful),
  ("2018다241403-1", «2018다241403-1», unlawful),
  ("2013다67587-4", «2013다67587-4», unlawful),
  ("2015다45420-4", «2015다45420-4», unlawful),
  ("2016다43872-1", «2016다43872-1», undetermined),
  ("2018다255105-1", «2018다255105-1», lawful),
  ("2016다1687-1", «2016다1687-1», undetermined),
  ("2017다276679-2", «2017다276679-2», undetermined),
  ("2018다233686-3", «2018다233686-3», unlawful),
  ("2019다259371-1", «2019다259371-1», unlawful),
  ("2019다231625-1", «2019다231625-1», unlawful),
  ("2019다220526-4", «2019다220526-4», unlawful),
  ("2018다238865-3", «2018다238865-3», unlawful),
  ("2019다246573-1", «2019다246573-1», unlawful),
  ("2018다239455-1", «2018다239455-1», undetermined),
  ("2018다286925-1", «2018다286925-1», undetermined),
  ("2019다220380-1", «2019다220380-1», unlawful),
  ("2019다276307-2", «2019다276307-2», unlawful),
  ("2020다205455-2", «2020다205455-2», unlawful),
  ("2016다211606-2", «2016다211606-2», unlawful),
  ("2020다206564-2", «2020다206564-2», unlawful),
  ("2016다11257-1", «2016다11257-1», lawful),
  ("2016다259363-2", «2016다259363-2», undetermined),
  ("2019다297137-1", «2019다297137-1», unlawful),
  ("2021다220642-1", «2021다220642-1», lawful),
  ("2021다220642-2", «2021다220642-2», unlawful),
  ("2019다282197-2", «2019다282197-2», unlawful),
  ("2020다255375-1", «2020다255375-1», unlawful),
  ("2022다206384-1", «2022다206384-1», unlawful),
  ("2019다241455-1", «2019다241455-1», unlawful),
  ("2018다224408-4", «2018다224408-4», unlawful),
  ("2018다247715-2", «2018다247715-2», undetermined),
  ("2018다247715-3", «2018다247715-3», lawful),
  ("2019다216879-1", «2019다216879-1», undetermined),
  ("2020다210976-2", «2020다210976-2», unlawful),
  ("2021다201184-2", «2021다201184-2», unlawful),
  ("2020다270633-3", «2020다270633-3», unlawful),
  ("2021다202903-2", «2021다202903-2», unlawful),
  ("2019다279788-2", «2019다279788-2», unlawful),
  ("2021다213477-4", «2021다213477-4», unlawful),
  ("2021다229588-5", «2021다229588-5», unlawful),
  ("2021다229618-3", «2021다229618-3», unlawful),
  ("2020다236848-1", «2020다236848-1», unlawful),
  ("2020다236848-2", «2020다236848-2», unlawful),
  ("2018다303653-4", «2018다303653-4», unlawful),
  ("2019다17485-4", «2019다17485-4», unlawful),
  ("2019다208021-2", «2019다208021-2», unlawful),
  ("2018다47533-4", «2018다47533-4», unlawful),
  ("2019다3226-4", «2019다3226-4», unlawful),
  ("2023다249456-2", «2023다249456-2», lawful),
  ("2024다296213-2", «2024다296213-2», unlawful),
  ("2025다213347-1", «2025다213347-1», undetermined),
  ("2020다225848-3", «2020다225848-3», unlawful),
  ("2025다216025-2", «2025다216025-2», unlawful),
  ("2025다211537-1", «2025다211537-1», lawful),
  ("2025다211537-2", «2025다211537-2», lawful),
  ("2023다285162-1", «2023다285162-1», unlawful),
  ("2024다203655-1", «2024다203655-1», undetermined),
  ("2024다202935-3", «2024다202935-3», unlawful)
]

end VJK.Civil.TortLimitation.Validation

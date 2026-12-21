import VerifiedJudgeKr.NTS.Audit

/-!
# 세무조사 절차·과세전적부심사 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/nts81/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.Audit.Validation

open Verdict

/-- 2014두12062-1 (선고 20150226). 세무조사결정 취소 사건. 피고는 2011. 7. 6. 법인세 부분조사(2006~2010, 본사 지방이전 임시특별세액 감면 관련) 세무조사결정을 하고 조사한 뒤, 2012. 3. 21. 다시 법인제세 통합조사(2009~2010) 세무조사결정을 하였다. 대법원은 종전 조사가 특정 항목에 한정되었고 이번 조사대상에서 그 항목이 제외되었더라도 2010 사업연도 법 -/
def «2014두12062-1» : Facts := { date := 20120321, priorAudit := some true, sameItem := some true, samePeriod := some true, fieldAudit := some true, partialAudit := some true }

/-- 2014두43257-2 (선고 20150528). 피고는 2009. 8. 24.~9. 1. 원고의 부동산 취득 자금출처 세무조사를 하고 증여세를 부과하지 않았는데, 광주지방국세청이 2011. 8. 22.~9. 8. 동대문세무서 정기 업무종합감사 중 양도인들에게 질문하고 세금계산서를 제출받는 등 조사한 뒤 증여세 부과를 요구하였다. 대법원은 과세관청이 종전 세무조사에서 작성·취득한 과세자료는 '각종 과세자료 -/
def «2014두43257-2» : Facts := { date := 20110822, priorAudit := some true, sameItem := some true, samePeriod := some true, fieldAudit := some true, basedOnReaudit := some true, material := some true, materialNew := some false, dataProcessing := some false, dataFromOutside := some false }

/-- 2013두6206-3 (선고 20150910). 피고는 2001. 2. 20.~6. 29. 법인세 등 정기 세무조사(조사대상기간 1996~1998, 과세대상기간 1996~2000)를 하고 2000 사업연도 법인세 부과 예정을 고지한 뒤, 2005. 12. 7.~2006. 1. 5. 다시 2000 사업연도 법인세 등에 대하여 '주식변동내용 확인'을 사유로 세무조사를 하고 그 결과에 기초하여 부과처분을 하였 -/
def «2013두6206-3» : Facts := { date := 20051207, priorAudit := some true, sameItem := some true, samePeriod := some true, fieldAudit := some true, basedOnReaudit := some true }

/-- 2015두52326-2 (선고 20160415). 피고는 감사원 감사결과 시정요구에 따라 2012. 8. 10. 2007~2010 사업연도 법인세를 부과하면서 과세예고 통지를 하지 않았다. 대법원은 법령상 과세예고 통지 대상이 아니거나 과세전적부심사를 거치지 않아도 되는 예외사유가 없는 한 과세예고 통지를 하지 않아 과세전적부심사 기회를 주지 않은 과세처분은 중대한 절차적 하자가 있어 위법하고, 감사원의  -/
def «2015두52326-2» : Facts := { date := 20120810, noticeGiven := some false, requested := some false, decidedBefore := some false, noticeExempt := some false }

/-- 2016두47659-1 (선고 20161215). 국세청 공무원이 토지 분쟁 상대방의 부탁을 받고 직접 탈세제보서를 작성·접수시키고 관할 조정에 개입하여 서울지방국세청이 2012. 9. 6.부터 약 3개월간 소외 1과 회사를 세무조사하였고, 그 과정에서 확인된 명의신탁 자료로 원고에게 증여세가 부과되었다. 대법원은 이 세무조사가 객관적 필요성이 없고, 혐의가 인정되지 않는다는 결론을 내리고도 합리적 이유  -/
def «2016두47659-1» : Facts := { date := 20120906, otherPurpose := some true }

/-- 2016두47659-2 (선고 20161215). 원심은 탈세제보서에 소외 1의 부동산 저가 양수 증여세 포탈 혐의만 적혀 있고 회사의 법인세 포탈 혐의 등은 없었으며 조사 직후 그 혐의도 인정할 수 없다는 결론에 이르렀으므로 '구체적인 탈세 제보'나 '명백한 자료'가 있는 경우가 아니어서 선정사유가 없다고 판단하였다. 피고는 선정사유를 지나치게 좁게 해석하였다고 상고하였으나, 대법원은 주로 제81조의4  -/
def «2016두47659-2» : Facts := { date := 20120906, specificTip := some false, clearError := some false }

/-- 2016두49228-1 (선고 20161227). 대법원은 예외사유 등 특별한 사정이 없는 한 과세예고 통지 후 과세전적부심사 청구나 그에 대한 결정이 있기 전에 한 과세처분은 절차상 하자가 중대·명백하여 무효라고 하고, 청구기간이 지나지 않아 원고가 청구하기도 전에 이루어진 소득금액변동통지와 이에 기초한 배당소득세 징수처분 및 가산세 부과처분이 무효라고 본 원심을 지지하였다. 과세예고 통지일, 처분일,  -/
def «2016두49228-1» : Facts := { date := 20161227, noticeGiven := some true, requested := some false, decidedBefore := some false }

/-- 2014두8360-1 (선고 20170316). 세무공무원 5명이 2008. 12. 18.~12. 26. '현지확인' 절차로 원고 사업장에서 하드디스크를 제출받고 노트·메모를 점검하며 2005년 1기~2008년 1기 매출금액 확인서를 받았고(1차 조사), 그 결과를 토대로 2009. 2. 2.부터 부가가치세(2005. 4. 16.~2008. 6. 30.) 세무조사(2차 조사, 이후 조세범칙조사로 전환)를 -/
def «2014두8360-1» : Facts := { date := 20090202, priorAudit := some true, sameItem := some true, samePeriod := some true, fieldAudit := some true, basedOnReaudit := some true }

/-- 2016두64043-1 (선고 20170413). 원심은 감사 과정에서 피고 담당 공무원의 요청으로 원고 회계팀장과 세무자문 회계사가 당초 신고 시 제출한 자료를 중심으로 약 30분~1시간 계산근거 등을 단순 설명한 사정만으로는 재조사가 금지되는 세무조사에 해당하지 않아 그 후의 법인세 통합조사가 위법한 재조사가 아니라고 판단하였다. 대법원은 제1심 이유 설시에 일부 부적절한 부분이 있으나 재조사에 해당하 -/
def «2016두64043-1» : Facts := { date := 20170413, priorAudit := some false, fieldAudit := some true }

/-- 2014두6562-1 (선고 20170427). 서울지방국세청장은 2008. 7. 14.~8. 8. 제1차 세무조사(2005 사업연도 통합조사, 결과통지에서 2003~2007 사업연도 법인세 항목 적출)를 한 뒤 2011. 11. 8. 2007~2010 사업연도 통합조사를 개시하고 2012. 2. 14. 2006 사업연도 일부로 범위를 확대하여 성과상여금을 손금불산입하였다. 대법원은 제2차 세무조사가 재 -/
def «2014두6562-1» : Facts := { date := 20111108, priorAudit := some true, sameItem := some true, samePeriod := some true, fieldAudit := some true, basedOnReaudit := some true, multiPeriod := some true }

/-- 2015두3805-4 (선고 20171213). 서울지방국세청장은 2001. 7. 18.~9. 18. 닉스의 주식변동조사를 하면서 원고 등에게 문답서를 받고 자료를 수집하여 명의신탁 사실을 확인하였으나 원고에게는 과세하지 않았고, 피고는 2010. 10. 14.~11. 2. 그 보고서 등을 근거로 원고에 대한 증여세 조사를 한 뒤 2011. 2. 1. 처분하였다. 대법원은 주식변동조사 과정에서 이 사건  -/
def «2015두3805-4» : Facts := { date := 20101014, priorAudit := some true, sameItem := some true, samePeriod := some true }

/-- 2016두55421-1 (선고 20171213). 강동세무서장은 2012. 10. 4.~10. 23. 원고의 2012년 귀속 양도소득세 세무조사를 하여 공사비를 필요경비로 인정하고 종결하였는데, 국세청 업무감사에서 재경정 시정지시가 있자 조사담당 공무원이 2014. 7. 23.~7. 25. 부동산을 현장 방문하여 양수회사 대표자·직원에게서 진술서와 장부를 제출받고 공사비를 부인하였고, 피고는 2014. 1 -/
def «2016두55421-1» : Facts := { date := 20140723, priorAudit := some true, sameItem := some true, samePeriod := some true, fieldAudit := some true, material := some true }

/-- 2016두1240-1 (선고 20180619). 서울지방국세청은 2008. 4. 22.~7. 3. 회사 세무조사에서 원고들 등을 질문조사하여 이 사건 주식이 1991·1994년 원고들에게 증여되었다고 인정하였는데, 감사원이 2010. 10.경 정기감사에서 그 결론이 잘못이라며 수시 주식변동조사를 요구하자 2011. 4. 18.~7. 1. 다시 세무조사를 하여 종전 결과를 번복하고 2011. 8. 10.  -/
def «2016두1240-1» : Facts := { date := 20110418, priorAudit := some true, sameItem := some true, samePeriod := some true, fieldAudit := some true, basedOnReaudit := some true, material := some true, materialNew := some false, dataProcessing := some false, dataFromOutside := some false }

/-- 2018두53849-3 (선고 20190131). 원심은 피고가 원고가 제출한 법인세 신고서, 매입처별세금계산서합계표, 부가가치세신고서, 지급명세서, 사업자등록, 법인등기부 등 객관성과 합리성이 뒷받침되는 자료에 의하여 신고내용에 탈루나 오류가 있다고 보아 비정기조사 대상자로 선정하였으므로 선정이 위법하지 않다고 판단하였고, 대법원은 이를 수긍하여 상고를 기각하였다. 세무조사 개시일 등 날짜는 판결문에 나 -/
def «2018두53849-3» : Facts := { date := 20161231, clearError := some true }

/-- 2018두53849-4 (선고 20190131). 원심은 세무조사의 착수·진행 경위에 비추어 피고가 사전통지 절차를 생략한 것은 신고내용에 탈루나 오류의 혐의가 있었고 증거인멸이 우려되는 상황에서 이루어진 것이어서 현저히 합리성을 잃어 위법하다고 볼 수 없다고 판단하였고(조사 중지신청 수용, 소명기회 부여 사정도 설시), 대법원은 이를 수긍하였다. 조사 개시일은 판결문에 나오지 않는다. 적용 조문은 구 국 -/
def «2018두53849-4» : Facts := { date := 20161231, prenoticeGiven := some false, evidenceRisk := some true }

/-- 2017두50492-2 (선고 20200409). 서울지방국세청장은 2009. 4. 20.~6. 24. 2004·2005 사업연도 통합조사(결과통지에서 2004~2008 사업연도 법인세 항목 적출, 폐석회처리공사 비용은 조치 없음)를 한 뒤, 2013. 3. 11. 2009~2010 사업연도 통합조사를 개시하고 2013. 3. 27. 2007·2008 사업연도 복구손실충당금 사용금액의 자산화 여부로 조사범 -/
def «2017두50492-2» : Facts := { date := 20130327, priorAudit := some true, sameItem := some true, samePeriod := some true, fieldAudit := some true, basedOnReaudit := some true, material := some true, materialNew := some true, multiPeriod := some true }

/-- 2018두57490-3 (선고 20200409). 대구지방국세청장은 2010. 11. 30. 과세예고 통지를 하였고 원고는 2010. 12. 29. 과세전적부심사를 청구하였는데, 피고는 심리 계속 중인 2011. 3. 22. 부과제척기간 임박을 이유로 2005 사업연도 법인세 20,820,170,520원(가산세 포함)을 부과하였다(결정은 2012. 2. 6.). 원심은 제81조의15 제2항 제3호 예외의  -/
def «2018두57490-3» : Facts := { date := 20101130, noticeGiven := some true, requested := some true, decidedBefore := some false, limitationEnd := some 20110331, taxAmount := some 20820170520 }

/-- 2017두51174-1 (선고 20201029). 파기환송(소득금액변동통지 부분만 파기, 피고 동대문세무서장에 대한 상고는 기각). 서울지방국세청장은 2015. 4. 7. 세무조사결과통지, 2015. 4. 10. 소득금액변동통지, 2015. 5. 7. 2010~2013 사업연도 법인세·부가가치세 포탈 혐의로 고발하였다. 대법원은 법인세 포탈에 대한 고발은 소득처분에 따른 소득금액변동통지와 관련된 조세포탈에 -/
def «2017두51174-1» : Facts := { date := 20150407, noticeGiven := some true, decidedBefore := some false, criminalCase := some true, criminalRelated := some false }

/-- 2020두52689-1 (선고 20210429). 소득금액변동통지는 납세고지에 해당하지 않고, 구 국세기본법 시행령(2017. 2. 7. 대통령령 제27833호 개정 전) 제63조의14 제2항 제3호의 '납세고지'에 납세고지와 유사한 성격의 것까지 포함된다고 해석할 수 없으므로 과세예고통지 대상이 아니라고 본 원심을 수긍하였다. 법정 예외사유(납기전징수, 고발 등)가 아니라 과세예고통지 대상 자체에 해당하 -/
def «2020두52689-1» : Facts := { date := 20160512, noticeGiven := some false }

/-- 2021두37748-1 (선고 20231102). 원심은 각 처분이 원고의 과세전적부심사 청구나 그 결정 전에 이루어져 무효이고, 피고가 든 사정만으로는 긴급한 과세처분의 필요가 있어 예외사유가 있었다고 보기 어렵다고 판단하였고, 대법원은 이를 정당하다고 하였다. 고발·통고처분 대상이나 공소시효 만료로 고발·통고처분이 이루어지지 않은 경우도 예외라는 피고 주장은 상고심의 새로운 주장이라 판단하지 않았다(고 -/
def «2021두37748-1» : Facts := { date := 20181231, noticeGiven := some true, decidedBefore := some false, earlyCollection := some false, criminalCase := some false }

/-- 2021두46742-1 (선고 20231102). 피상속인 주식의 명의신탁과 주식매매예약이 2017. 10.경 다른 세무조사에서 드러났고, 원고의 대리인(사위)이 허위진술을 유도하고 조사 과정에서 허위 경위서를 제출하였으며, 피고가 확정 전 보전압류를 한 사정(3개월 내 미확정 시 압류 해제) 등에 비추어 긴급한 과세처분의 필요성이 인정되어 구 국세기본법 제81조의15 제2항 제1호의 예외사유가 존재한다고 -/
def «2021두46742-1» : Facts := { date := 20171128, noticeGiven := some true, decidedBefore := some false, earlyCollection := some true }

/-- 2021두46742-2 (선고 20231102). 원심은 상속세 신고내용에 탈루나 오류의 혐의가 있었고 원고 측의 증거인멸이 우려되는 상황이어서 구 국세기본법 제81조의7 제1항 단서에 따라 사전통지를 생략할 수 있다고 판단하였고, 대법원은 법리오해가 없다고 하였다. 조사 개시일은 '2017. 10.경'으로만 나와 그 달 1일로 적었다. 2010. 6.경 종전 상속세 세무조사가 있었다는 사실이 나오지만 재 -/
def «2021두46742-2» : Facts := { date := 20171001, prenoticeGiven := some false, evidenceRisk := some true }

/-- 2022두45968-1 (선고 20231207). 파기환송. 원심은 세무조사결과통지 내용 중 통고처분의 대상이 된 부분뿐 아니라 그렇지 않은 부분에도 예외조항(구 국세기본법 제81조의15 제2항 제2호)이 적용되어 과세전적부심사 없이 곧바로 과세할 수 있다고 보았으나, 대법원은 통고처분 대상 범칙행위와 동일성이 인정되지 않는 부분에는 예외사유가 없다고 하여 법리오해로 파기하였다. 이 쟁점은 통고처분 대상과 -/
def «2022두45968-1» : Facts := { date := 20160913, noticeGiven := some true, decidedBefore := some false, criminalCase := some true, criminalRelated := some false }

/-- 2021두32088-1 (선고 20240312). 대법원은 증여세 같은 부과과세방식 세목은 구 국세기본법 제81조의6 제3항 각호의 선정사유가 없어도 제4항으로 조사대상 선정이 가능하지만, 그 상대방이 되려면 개별 세법(구 상증세법 제84조)의 질문·조사권 행사의 상대방이어야 한다고 하였다. 조사 전에 알 수 있었던 사정만으로는 원고들에게 증여세 납세의무가 성립하였다고 합리적으로 추정할 수 없어 원고들이  -/
def «2021두32088-1» : Facts := { date := 20170614, assessedTax := some true }

/-- 2023두41659-1 (선고 20250213). 원심은 예정신고일부터 처분일까지 약 5년 6개월간 피고가 사실관계 확인 노력을 하지 않았고 지연 사유도 제시하지 못하여 제3호 규정 예외사유의 증명이 없다는 이유로, 과세예고통지를 생략하고 과세전적부심사 기회를 주지 않은 처분이 위법하다고 보아 취소하였다. 대법원은 피고의 귀책사유를 고려하여 제3호 예외사유의 존부를 판단한 원심 설시는 적절하지 않으나(제3 -/
def «2023두41659-1» : Facts := { date := 20201231, noticeGiven := some false }

/-- 2023두46777-1 (선고 20250213). 파기환송. 피고가 조세심판원장인 재결 취소 사건으로, 부과처분 자체의 취소를 구하는 사건이 아니다. 원심은 제척기간 만료일까지 3개월 이하인 기간에 과세예고통지를 생략하였더라도 처분을 무효로 볼 정도의 절차적 권리 침해가 아니라고 보았으나, 대법원은 이 경우에도 과세예고통지를 생략한 처분은 특별한 사정이 없는 한 위법하다고 하였다. 다만 특별한 사정이 증명 -/
def «2023두46777-1» : Facts := { date := 20201231, noticeGiven := some false }

/-- 2023두51700-1 (선고 20250213). 원심은 과세관청이 과세행정을 장기간 해태하여 스스로 제척기간 만료일까지 3개월 이하에 이르는 사정을 초래하고 이를 이유로 과세예고통지를 생략한 채 과세전적부심사 기회를 주지 않은 것은 제3호 규정 예외사유에 해당하지 않는다고 보아 처분을 취소하였다. 대법원은 과세예고통지를 생략한 처분이 위법하다는 원심 판단이 정당하다고 하였다. 처분일, 제척기간 만료일,  -/
def «2023두51700-1» : Facts := { date := 20201231, noticeGiven := some false }

/-- 2025두33014-1 (선고 20250605). 현행 국세기본법 제81조의15를 적용하였다(구 법 표기 없음). 원심은 피고가 과세자료를 이관받은 2021. 8. 3.부터 과세예고통지일인 2022. 5. 2.까지 부과 여부를 검토하거나 조사한 증거가 없고 추가 조사할 것도 없었으므로, 통지가 늦어질 수밖에 없었던 정당한 사유가 증명되지 않았다고 보아 과세전적부심사 기회를 박탈한 절차적 하자로 위법하다고  -/
def «2025두33014-1» : Facts := { date := 20220502, noticeGiven := some true, decidedBefore := some false }

/-- 2025두32185-1 (선고 20250926). 제2차 납세의무자에 대한 납부고지는 실질적으로 확정된 주된 납세의무의 징수절차상 처분이므로 징수 단계에서 제2차 납세의무자에게 별도로 과세예고통지를 할 필요가 없고, 제2차 납세의무자는 구 국세기본법 시행령(2015. 2. 3. 대통령령 제26066호 개정 전) 제63조의14 제2항 제2호·제3호의 과세예고통지 대상이 아니라고 하였다. 과세예고통지 없이 처 -/
def «2025두32185-1» : Facts := { date := 20141231, noticeGiven := some false }

/-- 2025두34254-1 (선고 20251204). 현행 국세기본법 제81조의15를 적용하였다(구 법 표기는 구 국세기본법 시행령 제12조의3과 구 조세특례제한법뿐). 원심은 지방이전 감면세액 추징 법인세의 부과제척기간 기산일이 본점을 수도권으로 이전한 2017. 7. 5.이 아니라 2017 사업연도 법인세 신고기한 다음 날인 2018. 4. 1.이고 만료일은 2023. 3. 31.이어서, 과세예고통지일인  -/
def «2025두34254-1» : Facts := { date := 20220621, noticeGiven := some true, decidedBefore := some false, limitationEnd := some 20230331 }

/-- 2022두42020-3 (선고 20260812). 원심은 향후 기타소득으로 소득처분이 이루어지리라는 점을 원고가 충분히 인식할 수 있었고, 그 세무조사 결과 통지로 소득금액변동통지에 관한 과세전적부심사를 제기하여 다투는 데 별다른 어려움이나 불이익이 없었으며, 세무조사 결과 통지 자체가 이루어지지 않았다고 볼 수 없다는 이유로 절차적 하자 주장을 배척하였고, 대법원은 이를 수긍하였다. 근거 조문은 구 국세 -/
def «2022두42020-3» : Facts := { date := 20171231, noticeGiven := some true }

/-- 2026두30542-1 (선고 20260813). 현행 국세기본법을 적용하였다. 당초 처분(2022. 5. 27., 과세전적부심사 청구의 기회 없이 결정)은 조사청이 이의신청에서 하자가 중대·명백하다고 보아 취소하였다. 대법원은 부과제척기간이 지나지 않은 이상 당초 처분을 취소한 뒤 절차적 하자를 보완하여 같은 내용의 재처분을 하는 것은 원칙적으로 허용되고, 원고가 재통지 후 2023. 11. 10. 과세 -/
def «2026두30542-1» : Facts := { date := 20231016, noticeGiven := some true, requested := some true, decidedBefore := some true, taxAmount := some 1015717780 }

theorem «2014두12062-1_ok» : calibrated «2014두12062-1» = unlawful := by decide
theorem «2014두43257-2_ok» : calibrated «2014두43257-2» = unlawful := by decide
theorem «2013두6206-3_ok» : calibrated «2013두6206-3» = unlawful := by decide
theorem «2015두52326-2_fail» : calibrated «2015두52326-2» ≠ unlawful := by decide
theorem «2016두47659-1_ok» : calibrated «2016두47659-1» = unlawful := by decide
theorem «2016두47659-2_ok» : calibrated «2016두47659-2» = unlawful := by decide
theorem «2016두49228-1_fail» : calibrated «2016두49228-1» ≠ unlawful := by decide
theorem «2014두8360-1_ok» : calibrated «2014두8360-1» = unlawful := by decide
theorem «2016두64043-1_ok» : calibrated «2016두64043-1» = lawful := by decide
theorem «2014두6562-1_fail» : calibrated «2014두6562-1» ≠ undetermined := by decide
theorem «2015두3805-4_fail» : calibrated «2015두3805-4» ≠ undetermined := by decide
theorem «2016두55421-1_fail» : calibrated «2016두55421-1» ≠ unlawful := by decide
theorem «2016두1240-1_ok» : calibrated «2016두1240-1» = unlawful := by decide
theorem «2018두53849-3_ok» : calibrated «2018두53849-3» = lawful := by decide
theorem «2018두53849-4_ok» : calibrated «2018두53849-4» = lawful := by decide
theorem «2017두50492-2_ok» : calibrated «2017두50492-2» = lawful := by decide
theorem «2018두57490-3_ok» : calibrated «2018두57490-3» = unlawful := by decide
theorem «2017두51174-1_fail» : calibrated «2017두51174-1» ≠ unlawful := by decide
theorem «2020두52689-1_ok» : calibrated «2020두52689-1» = lawful := by decide
theorem «2021두37748-1_fail» : calibrated «2021두37748-1» ≠ unlawful := by decide
theorem «2021두46742-1_ok» : calibrated «2021두46742-1» = lawful := by decide
theorem «2021두46742-2_ok» : calibrated «2021두46742-2» = lawful := by decide
theorem «2022두45968-1_fail» : calibrated «2022두45968-1» ≠ unlawful := by decide
theorem «2021두32088-1_fail» : calibrated «2021두32088-1» ≠ unlawful := by decide
theorem «2023두41659-1_ok» : calibrated «2023두41659-1» = unlawful := by decide
theorem «2023두46777-1_ok» : calibrated «2023두46777-1» = unlawful := by decide
theorem «2023두51700-1_ok» : calibrated «2023두51700-1» = unlawful := by decide
theorem «2025두33014-1_fail» : calibrated «2025두33014-1» ≠ unlawful := by decide
theorem «2025두32185-1_ok» : calibrated «2025두32185-1» = lawful := by decide
theorem «2025두34254-1_fail» : calibrated «2025두34254-1» ≠ unlawful := by decide
theorem «2022두42020-3_ok» : calibrated «2022두42020-3» = lawful := by decide
theorem «2026두30542-1_ok» : calibrated «2026두30542-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2014두12062-1_literal» : literal «2014두12062-1» = unlawful := by decide
theorem «2014두43257-2_literal_fails» : literal «2014두43257-2» ≠ unlawful := by decide
theorem «2013두6206-3_literal» : literal «2013두6206-3» = unlawful := by decide
theorem «2015두52326-2_literal_fails» : literal «2015두52326-2» ≠ unlawful := by decide
theorem «2016두47659-1_literal» : literal «2016두47659-1» = unlawful := by decide
theorem «2016두47659-2_literal_fails» : literal «2016두47659-2» ≠ unlawful := by decide
theorem «2016두49228-1_literal_fails» : literal «2016두49228-1» ≠ unlawful := by decide
theorem «2014두8360-1_literal» : literal «2014두8360-1» = unlawful := by decide
theorem «2016두64043-1_literal» : literal «2016두64043-1» = lawful := by decide
theorem «2014두6562-1_literal_fails» : literal «2014두6562-1» ≠ undetermined := by decide
theorem «2015두3805-4_literal_fails» : literal «2015두3805-4» ≠ undetermined := by decide
theorem «2016두55421-1_literal_fails» : literal «2016두55421-1» ≠ unlawful := by decide
theorem «2016두1240-1_literal_fails» : literal «2016두1240-1» ≠ unlawful := by decide
theorem «2018두53849-3_literal» : literal «2018두53849-3» = lawful := by decide
theorem «2018두53849-4_literal» : literal «2018두53849-4» = lawful := by decide
theorem «2017두50492-2_literal» : literal «2017두50492-2» = lawful := by decide
theorem «2018두57490-3_literal» : literal «2018두57490-3» = unlawful := by decide
theorem «2017두51174-1_literal_fails» : literal «2017두51174-1» ≠ unlawful := by decide
theorem «2020두52689-1_literal» : literal «2020두52689-1» = lawful := by decide
theorem «2021두37748-1_literal_fails» : literal «2021두37748-1» ≠ unlawful := by decide
theorem «2021두46742-1_literal» : literal «2021두46742-1» = lawful := by decide
theorem «2021두46742-2_literal» : literal «2021두46742-2» = lawful := by decide
theorem «2022두45968-1_literal_fails» : literal «2022두45968-1» ≠ unlawful := by decide
theorem «2021두32088-1_literal_fails» : literal «2021두32088-1» ≠ unlawful := by decide
theorem «2023두41659-1_literal» : literal «2023두41659-1» = unlawful := by decide
theorem «2023두46777-1_literal» : literal «2023두46777-1» = unlawful := by decide
theorem «2023두51700-1_literal» : literal «2023두51700-1» = unlawful := by decide
theorem «2025두33014-1_literal_fails» : literal «2025두33014-1» ≠ unlawful := by decide
theorem «2025두32185-1_literal» : literal «2025두32185-1» = lawful := by decide
theorem «2025두34254-1_literal_fails» : literal «2025두34254-1» ≠ unlawful := by decide
theorem «2022두42020-3_literal» : literal «2022두42020-3» = lawful := by decide
theorem «2026두30542-1_literal» : literal «2026두30542-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2014두12062-1", «2014두12062-1», unlawful),
  ("2014두43257-2", «2014두43257-2», unlawful),
  ("2013두6206-3", «2013두6206-3», unlawful),
  ("2015두52326-2", «2015두52326-2», unlawful),
  ("2016두47659-1", «2016두47659-1», unlawful),
  ("2016두47659-2", «2016두47659-2», unlawful),
  ("2016두49228-1", «2016두49228-1», unlawful),
  ("2014두8360-1", «2014두8360-1», unlawful),
  ("2016두64043-1", «2016두64043-1», lawful),
  ("2014두6562-1", «2014두6562-1», undetermined),
  ("2015두3805-4", «2015두3805-4», undetermined),
  ("2016두55421-1", «2016두55421-1», unlawful),
  ("2016두1240-1", «2016두1240-1», unlawful),
  ("2018두53849-3", «2018두53849-3», lawful),
  ("2018두53849-4", «2018두53849-4», lawful),
  ("2017두50492-2", «2017두50492-2», lawful),
  ("2018두57490-3", «2018두57490-3», unlawful),
  ("2017두51174-1", «2017두51174-1», unlawful),
  ("2020두52689-1", «2020두52689-1», lawful),
  ("2021두37748-1", «2021두37748-1», unlawful),
  ("2021두46742-1", «2021두46742-1», lawful),
  ("2021두46742-2", «2021두46742-2», lawful),
  ("2022두45968-1", «2022두45968-1», unlawful),
  ("2021두32088-1", «2021두32088-1», unlawful),
  ("2023두41659-1", «2023두41659-1», unlawful),
  ("2023두46777-1", «2023두46777-1», unlawful),
  ("2023두51700-1", «2023두51700-1», unlawful),
  ("2025두33014-1", «2025두33014-1», unlawful),
  ("2025두32185-1", «2025두32185-1», lawful),
  ("2025두34254-1", «2025두34254-1», unlawful),
  ("2022두42020-3", «2022두42020-3», lawful),
  ("2026두30542-1", «2026두30542-1», lawful)
]

end VJK.NTS.Audit.Validation

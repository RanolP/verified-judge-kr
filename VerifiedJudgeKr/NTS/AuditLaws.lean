import VerifiedJudgeKr.NTS.Audit

/-! # 세무조사 절차·과세전적부심사 규칙의 일반 성질 -/

namespace VJK.NTS.Audit

/-- 날짜 계산. -/
example : dayNum 20240301 = dayNum 20240228 + 2 := by decide
example : dayNum 20230301 = dayNum 20230228 + 1 := by decide
example : dayNum 20250101 = dayNum 20241231 + 1 := by decide
example : addMonths 20061120 3 = 20070220 := by decide

/-- 절차 사실이 하나도 없으면 적법. -/
example : literal { date := 20100101 } = .lawful := by decide
example : calibrated { date := 20100101 } = .lawful := by decide

/-- 같은 세목·같은 과세기간의 재조사는 사유가 없으면 위법, 세목이나 과세기간이 다르면 재조사가 아니다. -/
example : literal { date := 20050101, priorAudit := some true } = .unlawful := by decide
example : literal { date := 20050101, priorAudit := some true, sameItem := some false } = .lawful := by decide
example : literal { date := 20050101, priorAudit := some true, samePeriod := some false } = .lawful := by decide
/-- 재조사 금지 조항 신설(1996. 12. 30.) 전에는 제한이 없다. -/
example : literal { date := 19961229, priorAudit := some true } = .lawful := by decide
/-- 실지조사 없이 한 재경정은 금지되는 재조사가 아니다. -/
example : literal { date := 20050101, priorAudit := some true, fieldAudit := some false } = .lawful := by decide
/-- 거래상대방 조사, 2 이상 과세기간 잘못은 처음부터 사유다. -/
example : literal { date := 19990101, priorAudit := some true, counterparty := some true } = .lawful := by decide
example : literal { date := 19990101, priorAudit := some true, multiPeriod := some true } = .lawful := by decide
/-- 사유별 시행일: 재조사 결정 2008. 1. 1., 금품 제공 2016. 1. 1., 부분조사 2018. 1. 1., 범칙 자료 2014. 2. 21. -/
example : literal { date := 20071231, priorAudit := some true, reauditDecision := some true } = .unlawful := by decide
example : literal { date := 20080101, priorAudit := some true, reauditDecision := some true } = .lawful := by decide
example : literal { date := 20151231, priorAudit := some true, bribe := some true } = .unlawful := by decide
example : literal { date := 20160101, priorAudit := some true, bribe := some true } = .lawful := by decide
example : literal { date := 20171231, priorAudit := some true, partialAudit := some true } = .unlawful := by decide
example : literal { date := 20180101, priorAudit := some true, partialAudit := some true } = .lawful := by decide
example : literal { date := 20140220, priorAudit := some true, criminalMaterial := some true } = .unlawful := by decide
example : literal { date := 20140221, priorAudit := some true, criminalMaterial := some true } = .lawful := by decide
/-- 과세자료 처리: 2019. 2. 12.부터 과세관청 외 기관이 제공한 자료만. -/
example : literal { date := 20190211, priorAudit := some true, dataProcessing := some true, dataFromOutside := some false } = .lawful := by decide
example : literal { date := 20190212, priorAudit := some true, dataProcessing := some true, dataFromOutside := some false } = .unlawful := by decide

/-- 명백한 자료: literal은 자료가 있으면 충족, calibrated는 객관성·합리성과 새 자료일 것을 요구한다. -/
example : literal { date := 20050101, priorAudit := some true, material := some true, materialObjective := some false } = .lawful := by decide
example : calibrated { date := 20050101, priorAudit := some true, material := some true, materialObjective := some false } = .unlawful := by decide
example : calibrated { date := 20050101, priorAudit := some true, material := some true, materialObjective := some true, materialNew := some false } = .unlawful := by decide
example : calibrated { date := 20050101, priorAudit := some true, material := some true, materialObjective := some true } = .lawful := by decide
/-- calibrated는 객관성·합리성 판단이 없으면 유보한다. -/
example : calibrated { date := 20050101, priorAudit := some true, material := some true } = .undetermined := by decide
/-- calibrated: 재조사와 무관한 처분 부분은 재조사가 위법해도 적법. -/
example : calibrated { date := 20050101, priorAudit := some true, basedOnReaudit := some false } = .lawful := by decide
example : literal { date := 20050101, priorAudit := some true, basedOnReaudit := some false } = .unlawful := by decide

/-- 다른 목적을 위한 조사는 2002. 12. 18.부터 위법. -/
example : literal { date := 20021218, otherPurpose := some true } = .unlawful := by decide
example : literal { date := 20021217, otherPurpose := some true } = .lawful := by decide
/-- 선정사유: calibrated만 제한으로 읽는다. 다투어졌는데 인정된 사유가 없으면 위법, 하나라도 있으면 적법. -/
example : calibrated { date := 20060906, nonCompliance := some false } = .unlawful := by decide
example : literal { date := 20060906, nonCompliance := some false } = .lawful := by decide
example : calibrated { date := 20060906, nonCompliance := some false, specificTip := some true } = .lawful := by decide
example : calibrated { date := 20020101, nonCompliance := some false } = .lawful := by decide
example : calibrated { date := 20160101, clearError := some false, bribe := some true } = .lawful := by decide
example : calibrated { date := 20151231, clearError := some false, bribe := some true } = .unlawful := by decide

/-- 사전통지 기간: 7일 → 10일(2007) → 15일(2018) → 20일(2025, 재조사 결정에 따른 재조사는 7일). -/
example : literal { date := 20061120, prenoticeDate := some 20061113 } = .lawful := by decide
example : literal { date := 20070120, prenoticeDate := some 20070113 } = .unlawful := by decide
example : literal { date := 20070120, prenoticeDate := some 20070110 } = .lawful := by decide
example : literal { date := 20180120, prenoticeDate := some 20180110 } = .unlawful := by decide
example : literal { date := 20180120, prenoticeDate := some 20180105 } = .lawful := by decide
example : literal { date := 20250320, prenoticeDate := some 20250305 } = .unlawful := by decide
/-- 적용례: 2006년에 통지하고 2007년에 개시한 조사는 7일, 2024년에 통지하고 2025년에 개시한 조사는 15일. -/
example : literal { date := 20070105, prenoticeDate := some 20061229 } = .lawful := by decide
example : literal { date := 20250110, prenoticeDate := some 20241226 } = .lawful := by decide
example : literal { date := 20250110, prenoticeDate := some 20241227 } = .unlawful := by decide
example : literal { date := 20250320, prenoticeDate := some 20250228 } = .lawful := by decide
example : literal { date := 20250320, prenoticeDate := some 20250313, reauditDecision := some true } = .lawful := by decide
/-- 사전통지 예외: 증거인멸 우려. 범칙조사는 2018년까지만. -/
example : literal { date := 20100101, prenoticeGiven := some false } = .unlawful := by decide
example : literal { date := 20100101, prenoticeGiven := some false, evidenceRisk := some true } = .lawful := by decide
example : literal { date := 20181231, prenoticeGiven := some false, criminalAudit := some true } = .lawful := by decide
example : literal { date := 20190101, prenoticeGiven := some false, criminalAudit := some true } = .unlawful := by decide

/-- 과세전적부심사: 청구가 있는데 결정 전에 처분하면 위법, 제외 사유가 있으면 적법. -/
example : literal { date := 20100101, requested := some true, decidedBefore := some false } = .unlawful := by decide
example : literal { date := 19991231, requested := some true, decidedBefore := some false } = .lawful := by decide
example : literal { date := 20100101, requested := some true, decidedBefore := some false, earlyCollection := some true } = .lawful := by decide
/-- 제척기간 만료일까지 3개월 이하이면 제외. -/
example : literal { date := 20100101, requested := some true, decidedBefore := some false, limitationEnd := some 20100401 } = .lawful := by decide
example : literal { date := 20100101, requested := some true, decidedBefore := some false, limitationEnd := some 20100402 } = .unlawful := by decide
/-- 고발·통고처분: 2024. 1. 1.부터 관련 없는 세목·세액은 제외 사유가 아니다. -/
example : literal { date := 20231231, requested := some true, decidedBefore := some false, criminalCase := some true, criminalRelated := some false } = .lawful := by decide
example : literal { date := 20240101, requested := some true, decidedBefore := some false, criminalCase := some true, criminalRelated := some false } = .unlawful := by decide
/-- 조기결정 신청은 2009. 1. 1.부터, 재조사 결정에 따른 조사는 2017. 2. 7.부터. -/
example : literal { date := 20090101, requested := some true, decidedBefore := some false, earlyDecision := some true } = .lawful := by decide
example : literal { date := 20170206, requested := some true, decidedBefore := some false, reauditDecision := some true } = .unlawful := by decide
/-- 과세예고통지 의무는 2019. 1. 1.부터, 고지세액 100만원 이상. -/
example : literal { date := 20181231, noticeGiven := some false } = .lawful := by decide
example : literal { date := 20190101, noticeGiven := some false } = .unlawful := by decide
example : literal { date := 20190101, noticeGiven := some false, taxAmount := some 999999 } = .lawful := by decide
example : literal { date := 20190101, noticeGiven := some false, noticeExempt := some true } = .lawful := by decide

end VJK.NTS.Audit

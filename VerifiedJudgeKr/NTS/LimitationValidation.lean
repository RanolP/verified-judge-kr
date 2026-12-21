import VerifiedJudgeKr.NTS.Limitation

/-!
# 국세 부과제척기간 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/nts26/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.Limitation.Validation

open Verdict

/-- 2014두42001-1 (선고 20150226). 2001년 제2기 부가세. 기산일은 신고기한 2002.1.25. 다음날(계산). 처분일 미기재, 원심(2014.8.20.) 전이라 경과 13년 미만. 명의위장 세금계산서 매입세액공제의 부정행위(조세수입 감소 인식) 여부 미심리로 파기환송 → fraud 미정. -/
def «2014두42001-1» : Facts := { kind := .general, start := some 20020126, elapsed := some (0, 13), filed := some true }

/-- 2013두16975-1 (선고 20150709). 2002년 토지 양도 양도소득세, 2002.11.6. 신고. 기산일 2003.6.1.(판결문), 2011.6.3. 처분. 실지양도가액 사실 부합·연장 사유 없음 → 5년 도과 무효. -/
def «2013두16975-1» : Facts := { kind := .general, start := some 20030601, assessed := some 20110603, filed := some true, fraud := some false }

/-- 2010두1385-1 (선고 20150910). 1999년 12월 귀속 증권거래세(양도 1999.12.17., 신고 2000.2.29., 처분 2006.5.4.). 증권거래세 신고기한은 판결문에 없어 기산일 미상; 기산일은 양도일 뒤이므로 경과 7년 미만으로 적음. 대리인의 가장 중간거래 계약서 작성은 본인의 부정행위 → 10년. -/
def «2010두1385-1» : Facts := { kind := .general, elapsed := some (0, 7), filed := some true, fraud := some true, assessed := some 20060504 }

/-- 2014두2522-1 (선고 20150915). 대부업 2001~2008 귀속 종합소득세: 장부 고의 미작성·차명계좌 → 부정행위 10년. 대표로 가장 이른 2001 귀속(신고기한 다음날 2002.6.1. 계산) 코딩. 처분일 미기재, 원심(2014.1.8.) 전이라 경과 12년 미만. 신고 여부 미기재. -/
def «2014두2522-1» : Facts := { kind := .general, start := some 20020601, elapsed := some (0, 12), fraud := some true }

/-- 2016두52811-1 (선고 20170112). 2005년 제1기·제2기 부가세(대표: 제2기, 신고기한 2006.1.25. 다음날 계산). 처분일 미기재, 원심(2016.8.30.) 전이라 경과 11년 미만. 허위 세금계산서 조세수입 감소 인식 미심리로 파기환송 → fraud 미정. -/
def «2016두52811-1» : Facts := { kind := .general, start := some 20060126, elapsed := some (0, 11), filed := some true }

/-- 2017두69991-1 (선고 20180329). 명의신탁 주식 배당 2004 귀속 종합소득세. 명의신탁만으로 부정행위 아님, 법원이 제3호 5년 확정 적용(신고 여부 미기재 → 무신고 아님으로 코딩). 기산일 계산. -/
def «2017두69991-1» : Facts := { kind := .general, start := some 20050601, assessed := some 20150309, filed := some true, fraud := some false }

/-- 2017두69991-2 (선고 20180329). 같은 사안 2005 귀속. 제3호 5년(무신고 아님으로 코딩). 기산일 계산. -/
def «2017두69991-2» : Facts := { kind := .general, start := some 20060601, assessed := some 20150311, filed := some true, fraud := some false }

/-- 2017두69991-3 (선고 20180329). 2008년 귀속 양도소득세, 2008.8.29.경 명의자 명의로 모두 신고. 부정행위 아님 → 5년. 기산일 계산. -/
def «2017두69991-3» : Facts := { kind := .general, start := some 20090601, assessed := some 20150317, filed := some true, fraud := some false }

/-- 2018두128-1 (선고 20181213). 2001 귀속 종합소득세(BVI 기지회사 송금 배당·홍콩 계좌 이자). 기산일 2002.6.1.(판결문). 부정행위 아님, 제3호 5년 확정 적용(신고 여부 미기재 → 무신고 아님으로 코딩). 역외 사안이나 기산일이 2015년 전이라 특례 없음. -/
def «2018두128-1» : Facts := { kind := .general, start := some 20020601, assessed := some 20100628, filed := some true, fraud := some false, offshore := true }

/-- 2018두128-2 (선고 20181213). 2002 귀속(송금 배당·명의신탁 배당·이자). 기산일 2003.6.1.(판결문). 제3호 5년(무신고 아님으로 코딩). -/
def «2018두128-2» : Facts := { kind := .general, start := some 20030601, assessed := some 20100628, filed := some true, fraud := some false, offshore := true }

/-- 2018두128-3 (선고 20181213). 2003 귀속(명의신탁 배당·이자). 기산일 2004.6.1.(판결문). 제3호 5년(무신고 아님으로 코딩; 무신고 7년이면 기간 내). -/
def «2018두128-3» : Facts := { kind := .general, start := some 20040601, assessed := some 20100628, filed := some true, fraud := some false, offshore := true }

/-- 2018두128-4 (선고 20181213). 2004 귀속(명의신탁 배당·이자). 기산일 2005.6.1.(판결문). 제3호 5년(무신고 아님으로 코딩). -/
def «2018두128-4» : Facts := { kind := .general, start := some 20050601, assessed := some 20100628, filed := some true, fraud := some false, offshore := true }

/-- 2018두128-5 (선고 20181213). 2005 귀속: 기산일 다음 해 6.1.(판결문), 2010.6.28. 처분은 5년 통상기간으로도 기간 내. 부정행위·신고 여부 판단 없음(미정). -/
def «2018두128-5» : Facts := { kind := .general, start := some 20060601, assessed := some 20100628, offshore := true }

/-- 2018두128-6 (선고 20181213). 2006 귀속, 같음. -/
def «2018두128-6» : Facts := { kind := .general, start := some 20070601, assessed := some 20100628, offshore := true }

/-- 2018두128-7 (선고 20181213). 2007 귀속, 같음. -/
def «2018두128-7» : Facts := { kind := .general, start := some 20080601, assessed := some 20100628, offshore := true }

/-- 2018두128-8 (선고 20181213). 2008 귀속: 2009.11.1. 처분 후 2010.6.28. 증액경정(증액경정일로 코딩). 5년으로도 기간 내. -/
def «2018두128-8» : Facts := { kind := .general, start := some 20090601, assessed := some 20100628, offshore := true }

/-- 2016두62726-1 (선고 20190830). 명의위장등록가산세 2008년 제1기: 제1호의2 열거 가산세 아님·별도 신고의무 없음 → 5년(fraud false, 신고의무 없음). 사업장별 부가세는 신고·납부. 기산일은 부가세 신고기한 다음날(계산; 판결문은 '역수상 명백'만). -/
def «2016두62726-1» : Facts := { kind := .general, start := some 20080726, assessed := some 20140310, filed := some true, filingExempt := true, fraud := some false }

/-- 2016두62726-2 (선고 20190830). 같은 가산세 2008년 제2기. 기산일 계산. -/
def «2016두62726-2» : Facts := { kind := .general, start := some 20090126, assessed := some 20140310, filed := some true, filingExempt := true, fraud := some false }

/-- 2016두62726-3 (선고 20190830). 같은 가산세 2009년 제1기~2013년 제1기(대표: 2009년 제1기, 기산일 계산): 대법원이 '부과제척기간이 도과하지 않은' 부분이라 함. -/
def «2016두62726-3» : Facts := { kind := .general, start := some 20090726, assessed := some 20140310, filed := some true, filingExempt := true, fraud := some false }

/-- 2019두31730-1 (선고 20190909). 사실과 다른 세금계산서 매입세액공제 2009년 제1기: 발급자가 매출세액 신고·납부 → 조세수입 감소 인식 없음, 5년 도과. 기산일 계산. -/
def «2019두31730-1» : Facts := { kind := .general, start := some 20090726, assessed := some 20160509, filed := some true, fraud := some false }

/-- 2019두31730-2 (선고 20190909). 같은 쟁점 2010년 제2기. 기산일 계산. -/
def «2019두31730-2» : Facts := { kind := .general, start := some 20110126, assessed := some 20160509, filed := some true, fraud := some false }

/-- 2019두31730-3 (선고 20190909). 배우자 명의 계좌 이용 매출 신고누락 2009년 제1기~2010년 제2기(대표: 2010년 제2기): 차명계좌 외 은닉행위 여부 미심리로 파기환송 → fraud 미정(5년이면 도과, 10년이면 기간 내). -/
def «2019두31730-3» : Facts := { kind := .general, start := some 20110126, assessed := some 20160509, filed := some true }

/-- 2017두38959-1 (선고 20210218). 2005 사업연도 법인세: 사용인의 배임적 부정행위도 장기 제척기간의 부정행위(전원합의체 다수의견) → 10년. 기산일은 역년 사업연도 가정(계산). -/
def «2017두38959-1» : Facts := { kind := .general, start := some 20060401, assessed := some 20131101, filed := some true, fraud := some true }

/-- 2017두38959-2 (선고 20210218). 같은 쟁점 2007 사업연도(5년이면 2013.3.31. 만료). 기산일 계산. -/
def «2017두38959-2» : Facts := { kind := .general, start := some 20080401, assessed := some 20131101, filed := some true, fraud := some true }

/-- 2020두54630-1 (선고 20210429). 2009 귀속 인정상여 종합소득세. 확정신고 안 함(법정신고기한 2010.5.31. 판결문). 근로소득만 있고 연말정산 납부했으면 5년(도과), 아니면 7년(기간 내) → 다른 소득·연말정산 여부 미심리로 파기환송. 신고의무 면제 여부가 미정인데 filingExempt는 Bool이라 미정을 적을 수 없어 기본값(false). 기산일 계산. -/
def «2020두54630-1» : Facts := { kind := .general, start := some 20100601, assessed := some 20160607, filed := some false }

/-- 2017두75415-1 (선고 20211230). 사실과 다른 세금계산서 기초 법인세 과소신고 2009 사업연도: 부정행위 10년(원심 지지). 기산일 역년 가정 계산. -/
def «2017두75415-1» : Facts := { kind := .general, start := some 20100401, assessed := some 20151201, filed := some true, fraud := some true }

/-- 2017두75415-2 (선고 20211230). 증명서류 수취 불성실 가산세 2009 사업연도: 별도 가산세라 5년(fraud false). 대법원은 '일부는 5년 경과 후로 무효로 볼 여지'만 밝히고 판단누락으로 파기환송(어느 부분이 도과인지 원심에 남김). 기산일은 법인세 신고기한 다음날로 계산, 처분일은 양천세무서장 2015.12.1.(강남세무서장 2017.6.9. 재산정 처분과의 관계는 미정). -/
def «2017두75415-2» : Facts := { kind := .general, start := some 20100401, assessed := some 20151201, filed := some true, fraud := some false }

/-- 2021두33371-1 (선고 20211230). 담합 가공거래 세금계산서 2008년 제1기 부가세: 거래회사들이 매출세액 신고·납부 → 인식 없음, 5년 도과(원심 지지). 기산일 계산. -/
def «2021두33371-1» : Facts := { kind := .general, start := some 20080726, assessed := some 20180716, filed := some true, fraud := some false }

/-- 2021두33371-2 (선고 20211230). 같은 쟁점 2013년 제1기(2008년 제2기~2013년 제1기는 2018.10.1. 부과). 기산일 계산. -/
def «2021두33371-2» : Facts := { kind := .general, start := some 20130726, assessed := some 20181001, filed := some true, fraud := some false }

/-- 2021두33371-3 (선고 20211230). 2009 사업연도 법인세: 허위 회계장부·사실과 다른 세금계산서 증빙 허위신고 → 부정행위 10년(원심 파기). 기산일 역년 가정 계산. -/
def «2021두33371-3» : Facts := { kind := .general, start := some 20100401, assessed := some 20181001, filed := some true, fraud := some true }

/-- 2021두33371-4 (선고 20211230). 같은 쟁점 2012 사업연도(5년이면 2018.3.31. 만료). 기산일 계산. -/
def «2021두33371-4» : Facts := { kind := .general, start := some 20130401, assessed := some 20181001, filed := some true, fraud := some true }

/-- 2021두33371-5 (선고 20211230). 2013 사업연도 법인세: 원심이 기간 내라 본 부분(원고 상고기각). 부정행위 판단 불요. 기산일 계산. -/
def «2021두33371-5» : Facts := { kind := .general, start := some 20140401, assessed := some 20181001, filed := some true }

/-- 2022두32825-1 (선고 20220526). 가공거래 세금계산서 증빙 2006 사업연도 법인세: 부정행위 10년(원심 지지). 기산일 역년 가정 계산. -/
def «2022두32825-1» : Facts := { kind := .general, start := some 20070401, assessed := some 20170102, filed := some true, fraud := some true }

/-- 2022두32825-2 (선고 20220526). 같은 쟁점 2007 사업연도. 기산일 계산. -/
def «2022두32825-2» : Facts := { kind := .general, start := some 20080401, assessed := some 20180212, filed := some true, fraud := some true }

/-- 2022두32825-3 (선고 20220526). 가공 세금계산서 매입세액 2006년 제2기 부가세: 발급자 납부의무 면탈·원고 인식 미심리로 파기환송 → fraud 미정(5년이면 도과, 10년이면 기간 내). 기산일 계산. -/
def «2022두32825-3» : Facts := { kind := .general, start := some 20070126, assessed := some 20170102, filed := some true }

/-- 2024두57262-1 (선고 20250227). 영세율과세표준 부정과소신고가산세: 부정행위는 있으나 본세 포탈 없음·제1호의2 열거 가산세 아님 → 5년, 5년 경과 후 처분. 과세기간·처분일·경과 연수 판결문에 없음. -/
def «2024두57262-1» : Facts := { kind := .general, filed := some true, fraud := some false }

/-- 2024두54935-1 (선고 20250313). 본세 부정행위(대리징수계약서 소급 작성, 해외관계법인 명의 변경) → 과소신고·납부불성실가산세에도 10년. 국외 오픈마켓 관련. 과세기간·처분일·신고 여부 판결문에 없음. -/
def «2024두54935-1» : Facts := { kind := .general, fraud := some true, offshore := true }

/-- 2023두41314-1 (선고 20250529). 원고 2 회사 2011 사업연도 법인세 본세: 페이퍼컴퍼니 서류 조작 → 부정행위 10년(원심 지지). 기산일 역년 가정 계산. 처분일은 '2019.1.18.부터 2019.4.1.까지 사이'로만 기재 → 경과 6년 이상 8년 미만. -/
def «2023두41314-1» : Facts := { kind := .general, start := some 20120401, elapsed := some (6, 8), filed := some true, fraud := some true }

/-- 2023두41314-2 (선고 20250529). 원고 3 회사 2009 사업연도 법인세 본세, 같음. 처분 2019.1.18.~2019.4.1. 사이 → 경과 8년 이상 10년 미만(2019.4.1.이면 정확히 9년). -/
def «2023두41314-2» : Facts := { kind := .general, start := some 20100401, elapsed := some (8, 10), filed := some true, fraud := some true }

/-- 2023두41314-3 (선고 20250529). 원고 2 회사 2011 사업연도 일반·부당과소신고·납부불성실가산세: 본세 부정행위로 가산세도 10년(5년 전제 원심 파기). 사실은 쟁점 1과 같음. -/
def «2023두41314-3» : Facts := { kind := .general, start := some 20120401, elapsed := some (6, 8), filed := some true, fraud := some true }

/-- 2023두41314-4 (선고 20250529). 원고 1 회사 세금계산서위장수취가산세 2011년 제1기~: 부정행위로 제1호의2 (다)목 가산세 부과대상 → 본세 포탈과 무관하게 10년. 기산일 부가세 신고기한 다음날(계산), 처분 2019.1.21.~2019.4.1. 사이 → 경과 7년 이상 8년 미만. -/
def «2023두41314-4» : Facts := { kind := .general, start := some 20110726, elapsed := some (7, 8), filed := some true, fraud := some true }

/-- 2026두30111-1 (선고 20260716). 사무장병원 면세 가장 부가세 무신고 2011년 제1기: 회계장부 조작 등 적극적 행위 없음 → 무신고 7년, 경과 부분 위법(원심 지지). 기산일 계산. 고지일 2021.7.22. 또는 2021.9.6.(기간별 구분 없음) → 경과 9년 이상 11년 미만. -/
def «2026두30111-1» : Facts := { kind := .general, start := some 20110726, elapsed := some (9, 11), filed := some false, fraud := some false }

/-- 2026두30111-2 (선고 20260716). 같은 처분 2018년 제1기: 원심이 7년 경과 부분만 취소 → 그 밖 부분은 기간 내(판시에서 도출). 기산일 계산, 고지 2021.7.22./9.6. -/
def «2026두30111-2» : Facts := { kind := .general, start := some 20180726, elapsed := some (2, 4), filed := some false, fraud := some false }

/-- 2026두30772-1 (선고 20260902). 부가세 가산세: 위장수취가산세(제1호의2, 10년)와 본세 확정 전제 가산세(본세 따라 5년)를 구분하지 않은 원심을 파기환송. 가산세 유형 구분·본세 취소 여부 미정, 과세기간·처분일 판결문에 없음. -/
def «2026두30772-1» : Facts := { kind := .general, filed := some true }

theorem «2014두42001-1_ok» : calibrated «2014두42001-1» = undetermined := by decide
theorem «2013두16975-1_ok» : calibrated «2013두16975-1» = expired := by decide
theorem «2010두1385-1_ok» : calibrated «2010두1385-1» = withinPeriod := by decide
theorem «2014두2522-1_fail» : calibrated «2014두2522-1» ≠ withinPeriod := by decide
theorem «2016두52811-1_ok» : calibrated «2016두52811-1» = undetermined := by decide
theorem «2017두69991-1_ok» : calibrated «2017두69991-1» = expired := by decide
theorem «2017두69991-2_ok» : calibrated «2017두69991-2» = expired := by decide
theorem «2017두69991-3_ok» : calibrated «2017두69991-3» = expired := by decide
theorem «2018두128-1_ok» : calibrated «2018두128-1» = expired := by decide
theorem «2018두128-2_ok» : calibrated «2018두128-2» = expired := by decide
theorem «2018두128-3_ok» : calibrated «2018두128-3» = expired := by decide
theorem «2018두128-4_ok» : calibrated «2018두128-4» = expired := by decide
theorem «2018두128-5_ok» : calibrated «2018두128-5» = withinPeriod := by decide
theorem «2018두128-6_ok» : calibrated «2018두128-6» = withinPeriod := by decide
theorem «2018두128-7_ok» : calibrated «2018두128-7» = withinPeriod := by decide
theorem «2018두128-8_ok» : calibrated «2018두128-8» = withinPeriod := by decide
theorem «2016두62726-1_ok» : calibrated «2016두62726-1» = expired := by decide
theorem «2016두62726-2_ok» : calibrated «2016두62726-2» = expired := by decide
theorem «2016두62726-3_ok» : calibrated «2016두62726-3» = withinPeriod := by decide
theorem «2019두31730-1_ok» : calibrated «2019두31730-1» = expired := by decide
theorem «2019두31730-2_ok» : calibrated «2019두31730-2» = expired := by decide
theorem «2019두31730-3_ok» : calibrated «2019두31730-3» = undetermined := by decide
theorem «2017두38959-1_ok» : calibrated «2017두38959-1» = withinPeriod := by decide
theorem «2017두38959-2_ok» : calibrated «2017두38959-2» = withinPeriod := by decide
theorem «2020두54630-1_fail» : calibrated «2020두54630-1» ≠ undetermined := by decide
theorem «2017두75415-1_ok» : calibrated «2017두75415-1» = withinPeriod := by decide
theorem «2017두75415-2_fail» : calibrated «2017두75415-2» ≠ undetermined := by decide
theorem «2021두33371-1_ok» : calibrated «2021두33371-1» = expired := by decide
theorem «2021두33371-2_ok» : calibrated «2021두33371-2» = expired := by decide
theorem «2021두33371-3_ok» : calibrated «2021두33371-3» = withinPeriod := by decide
theorem «2021두33371-4_ok» : calibrated «2021두33371-4» = withinPeriod := by decide
theorem «2021두33371-5_ok» : calibrated «2021두33371-5» = withinPeriod := by decide
theorem «2022두32825-1_ok» : calibrated «2022두32825-1» = withinPeriod := by decide
theorem «2022두32825-2_ok» : calibrated «2022두32825-2» = withinPeriod := by decide
theorem «2022두32825-3_ok» : calibrated «2022두32825-3» = undetermined := by decide
theorem «2024두57262-1_fail» : calibrated «2024두57262-1» ≠ expired := by decide
theorem «2024두54935-1_fail» : calibrated «2024두54935-1» ≠ withinPeriod := by decide
theorem «2023두41314-1_ok» : calibrated «2023두41314-1» = withinPeriod := by decide
theorem «2023두41314-2_ok» : calibrated «2023두41314-2» = withinPeriod := by decide
theorem «2023두41314-3_ok» : calibrated «2023두41314-3» = withinPeriod := by decide
theorem «2023두41314-4_ok» : calibrated «2023두41314-4» = withinPeriod := by decide
theorem «2026두30111-1_ok» : calibrated «2026두30111-1» = expired := by decide
theorem «2026두30111-2_ok» : calibrated «2026두30111-2» = withinPeriod := by decide
theorem «2026두30772-1_ok» : calibrated «2026두30772-1» = undetermined := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2014두42001-1_literal» : literal «2014두42001-1» = undetermined := by decide
theorem «2013두16975-1_literal» : literal «2013두16975-1» = expired := by decide
theorem «2010두1385-1_literal» : literal «2010두1385-1» = withinPeriod := by decide
theorem «2014두2522-1_literal_fails» : literal «2014두2522-1» ≠ withinPeriod := by decide
theorem «2016두52811-1_literal» : literal «2016두52811-1» = undetermined := by decide
theorem «2017두69991-1_literal» : literal «2017두69991-1» = expired := by decide
theorem «2017두69991-2_literal» : literal «2017두69991-2» = expired := by decide
theorem «2017두69991-3_literal» : literal «2017두69991-3» = expired := by decide
theorem «2018두128-1_literal» : literal «2018두128-1» = expired := by decide
theorem «2018두128-2_literal» : literal «2018두128-2» = expired := by decide
theorem «2018두128-3_literal» : literal «2018두128-3» = expired := by decide
theorem «2018두128-4_literal» : literal «2018두128-4» = expired := by decide
theorem «2018두128-5_literal» : literal «2018두128-5» = withinPeriod := by decide
theorem «2018두128-6_literal» : literal «2018두128-6» = withinPeriod := by decide
theorem «2018두128-7_literal» : literal «2018두128-7» = withinPeriod := by decide
theorem «2018두128-8_literal» : literal «2018두128-8» = withinPeriod := by decide
theorem «2016두62726-1_literal» : literal «2016두62726-1» = expired := by decide
theorem «2016두62726-2_literal» : literal «2016두62726-2» = expired := by decide
theorem «2016두62726-3_literal» : literal «2016두62726-3» = withinPeriod := by decide
theorem «2019두31730-1_literal» : literal «2019두31730-1» = expired := by decide
theorem «2019두31730-2_literal» : literal «2019두31730-2» = expired := by decide
theorem «2019두31730-3_literal» : literal «2019두31730-3» = undetermined := by decide
theorem «2017두38959-1_literal» : literal «2017두38959-1» = withinPeriod := by decide
theorem «2017두38959-2_literal» : literal «2017두38959-2» = withinPeriod := by decide
theorem «2020두54630-1_literal_fails» : literal «2020두54630-1» ≠ undetermined := by decide
theorem «2017두75415-1_literal» : literal «2017두75415-1» = withinPeriod := by decide
theorem «2017두75415-2_literal_fails» : literal «2017두75415-2» ≠ undetermined := by decide
theorem «2021두33371-1_literal» : literal «2021두33371-1» = expired := by decide
theorem «2021두33371-2_literal» : literal «2021두33371-2» = expired := by decide
theorem «2021두33371-3_literal» : literal «2021두33371-3» = withinPeriod := by decide
theorem «2021두33371-4_literal» : literal «2021두33371-4» = withinPeriod := by decide
theorem «2021두33371-5_literal» : literal «2021두33371-5» = withinPeriod := by decide
theorem «2022두32825-1_literal» : literal «2022두32825-1» = withinPeriod := by decide
theorem «2022두32825-2_literal» : literal «2022두32825-2» = withinPeriod := by decide
theorem «2022두32825-3_literal» : literal «2022두32825-3» = undetermined := by decide
theorem «2024두57262-1_literal_fails» : literal «2024두57262-1» ≠ expired := by decide
theorem «2024두54935-1_literal_fails» : literal «2024두54935-1» ≠ withinPeriod := by decide
theorem «2023두41314-1_literal» : literal «2023두41314-1» = withinPeriod := by decide
theorem «2023두41314-2_literal» : literal «2023두41314-2» = withinPeriod := by decide
theorem «2023두41314-3_literal» : literal «2023두41314-3» = withinPeriod := by decide
theorem «2023두41314-4_literal» : literal «2023두41314-4» = withinPeriod := by decide
theorem «2026두30111-1_literal» : literal «2026두30111-1» = expired := by decide
theorem «2026두30111-2_literal» : literal «2026두30111-2» = withinPeriod := by decide
theorem «2026두30772-1_literal» : literal «2026두30772-1» = undetermined := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2014두42001-1", «2014두42001-1», undetermined),
  ("2013두16975-1", «2013두16975-1», expired),
  ("2010두1385-1", «2010두1385-1», withinPeriod),
  ("2014두2522-1", «2014두2522-1», withinPeriod),
  ("2016두52811-1", «2016두52811-1», undetermined),
  ("2017두69991-1", «2017두69991-1», expired),
  ("2017두69991-2", «2017두69991-2», expired),
  ("2017두69991-3", «2017두69991-3», expired),
  ("2018두128-1", «2018두128-1», expired),
  ("2018두128-2", «2018두128-2», expired),
  ("2018두128-3", «2018두128-3», expired),
  ("2018두128-4", «2018두128-4», expired),
  ("2018두128-5", «2018두128-5», withinPeriod),
  ("2018두128-6", «2018두128-6», withinPeriod),
  ("2018두128-7", «2018두128-7», withinPeriod),
  ("2018두128-8", «2018두128-8», withinPeriod),
  ("2016두62726-1", «2016두62726-1», expired),
  ("2016두62726-2", «2016두62726-2», expired),
  ("2016두62726-3", «2016두62726-3», withinPeriod),
  ("2019두31730-1", «2019두31730-1», expired),
  ("2019두31730-2", «2019두31730-2», expired),
  ("2019두31730-3", «2019두31730-3», undetermined),
  ("2017두38959-1", «2017두38959-1», withinPeriod),
  ("2017두38959-2", «2017두38959-2», withinPeriod),
  ("2020두54630-1", «2020두54630-1», undetermined),
  ("2017두75415-1", «2017두75415-1», withinPeriod),
  ("2017두75415-2", «2017두75415-2», undetermined),
  ("2021두33371-1", «2021두33371-1», expired),
  ("2021두33371-2", «2021두33371-2», expired),
  ("2021두33371-3", «2021두33371-3», withinPeriod),
  ("2021두33371-4", «2021두33371-4», withinPeriod),
  ("2021두33371-5", «2021두33371-5», withinPeriod),
  ("2022두32825-1", «2022두32825-1», withinPeriod),
  ("2022두32825-2", «2022두32825-2», withinPeriod),
  ("2022두32825-3", «2022두32825-3», undetermined),
  ("2024두57262-1", «2024두57262-1», expired),
  ("2024두54935-1", «2024두54935-1», withinPeriod),
  ("2023두41314-1", «2023두41314-1», withinPeriod),
  ("2023두41314-2", «2023두41314-2», withinPeriod),
  ("2023두41314-3", «2023두41314-3», withinPeriod),
  ("2023두41314-4", «2023두41314-4», withinPeriod),
  ("2026두30111-1", «2026두30111-1», expired),
  ("2026두30111-2", «2026두30111-2», withinPeriod),
  ("2026두30772-1", «2026두30772-1», undetermined)
]

end VJK.NTS.Limitation.Validation

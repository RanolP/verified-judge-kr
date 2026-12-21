import VerifiedJudgeKr.NTS.Limitation

/-!
# 국세 부과제척기간 보정용 판례 (2000~2014년 선고)

`scripts/nts26/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.Limitation.Calibration

open Verdict

/-- 2000두406-1 (선고 20010914). 증여(원고 취득) 1990.10.24. → 신고기한(6월) 다음날 1991.4.25.로 계산(3월이어도 1991.1.25.; 어느 쪽이든 1991.1.1. 이후라 부칙 제2조로 무신고 10년 단서 적용). 처분일 미기재, 원심 선고(1999.12.16.) 전이라 경과 9년 미만. 무신고는 원심의 10년 단서 적용에서 추론. -/
def «2000두406-1» : Facts := { kind := .inheritGift, start := some 19910425, elapsed := some (0, 9), filed := some false }

/-- 2001두9431-1 (선고 20020329). 증여세 무신고 10년(1993.12.31. 개정 전 법 제1호 단서 가목) 합헌, 원심 적용 지지. 증여일·처분일·경과 연수 모두 판결문에 없음. -/
def «2001두9431-1» : Facts := { kind := .inheritGift, filed := some false }

/-- 2000두6237-1 (선고 20020723). 1988~1992 귀속 종합소득세 종전처분(임대소득) 전부취소 확정 후 1년 내 이자소득으로 보완한 재처분: 제2항 특례 적용. 판결 확정일·재처분일은 판결문에 없음("1년 내"라는 판단만 있음). -/
def «2000두6237-1» : Facts := { kind := .general, litigation := some { finalized := none, followsDecision := true, sameTaxpayer := true, sameUnit := true, withinYear := some true } }

/-- 2001두9776-1 (선고 20030708). 토지거래허가구역 지정 해제(1998.1.)로 계약이 확정적 유효 → 1998년 귀속 양도소득세 신고기한 1999.5.31. 다음날 기산(대법원 법리, 날짜는 계산). 처분일 미기재, 원심 선고(2001.10.24.) 전이라 경과 3년 미만. 파기환송이나 기산일 사실은 확정됨. -/
def «2001두9776-1» : Facts := { kind := .general, start := some 19990601, elapsed := some (0, 3) }

/-- 2002두11011-1 (선고 20040127). 1992 사업연도 법인세(역년 가정, 신고기한 1993.3.31. 다음날; 1993년 중 어느 날이어도 결론 같음) 5년. 1994 귀속 처분 심판결정(1999.3.12., 확정일로 봄)의 취지대로 1992 사업연도에 익금산입한 증액경정(1999.5.19.)은 다른 과세단위라 특례 부적용. -/
def «2002두11011-1» : Facts := { kind := .general, start := some 19930401, assessed := some 19990519, litigation := some { finalized := some 19990312, followsDecision := true, sameTaxpayer := true, sameUnit := false } }

/-- 2003두1752-1 (선고 20040610). 1993.11.10. 부담부증여 양도소득세, 신고기한 1994.5.31.부터 5년(판결문은 만료일 1999.5.31.로 기재). 상속인(원고 2)의 증여세 심판결정(2002.2.18.경)을 근거로 망인의 양도소득세를 증액(2002.4.19.): 처분 효력이 미치지 않는 납세자·세목이라 특례 부적용. -/
def «2003두1752-1» : Facts := { kind := .general, start := some 19940601, assessed := some 20020419, litigation := some { finalized := some 20020218, followsDecision := true, sameTaxpayer := false, sameUnit := false } }

/-- 2003두9473-1 (선고 20050324). 같은 부담부증여 양도소득세(사망자에 대한 상속인 신고기한 1994.5.13. 다음날 기산, 판결문 만료일 1999.5.13.). 수증자(소외인) 증여세 심판결정을 근거로 원고에게 한 2002.4.19. 처분: 제3자에 대한 재처분이라 특례 부적용. 심판결정일은 이 판결문에 없음. -/
def «2003두9473-1» : Facts := { kind := .general, start := some 19940514, assessed := some 20020419, litigation := some { finalized := none, followsDecision := true, sameTaxpayer := false, sameUnit := false } }

/-- 2005두1688-1 (선고 20060209). 상속세 신고는 했고, 비상속인 포함 신고·무관한 증여재산 누락은 시행령 제12조의2 열거 허위신고·누락이 아니라 10년 연장 없음(5년). 날짜는 같은 사건 환송판결 2002두9971에서 옮김: 만료일 1997.6.11.(5년 역산 기산일 1992.6.12.), 5차 처분 1998.12.7. -/
def «2005두1688-1» : Facts := { kind := .inheritGift, start := some 19920612, assessed := some 19981207, filed := some true, falseReturn := false }

/-- 2005두1688-2 (선고 20060209). 다른 공동상속인(소외인)의 상속세 취소판결을 근거로 원고들에게 추가 부과: 판결 당사자가 아닌 제3자라 특례 부적용. 확정일 미기재. 날짜는 2002두9971에서 옮김. -/
def «2005두1688-2» : Facts := { kind := .inheritGift, start := some 19920612, assessed := some 19981207, filed := some true, falseReturn := false, litigation := some { finalized := none, followsDecision := true, sameTaxpayer := false, sameUnit := true } }

/-- 2004두3625-1 (선고 20060824). 상속개시 1993.11.13., 신고 1994.5.12.; 신고기한(6월) 1994.5.13. 다음날 기산(계산). 2002.3.11. 제4차 경정처분은 부과권 제척기간 내(징수권 소멸시효와 무관). -/
def «2004두3625-1» : Facts := { kind := .inheritGift, start := some 19940514, assessed := some 20020311, filed := some true }

/-- 2006두11750-1 (선고 20081023). 주된 납세의무자(법인) 1996 사업연도 법인세·특별부가세: 기한 내 신고 증거 없어 무신고 7년. 기산일은 역년 사업연도 가정 신고기한 1997.3.31. 다음날(계산; 1997년 중 어느 날이어도 결론 같음). 부정행위 판단 없음. -/
def «2006두11750-1» : Facts := { kind := .general, start := some 19970401, assessed := some 20031202, filed := some false }

/-- 2006두11750-2 (선고 20081023). 제2차 납세의무(과점주주)는 주된 납세의무와 별도로 성립일부터 5년. 원고에 대한 처분은 성립일부터 5년 경과 전(판결문). 제2차 납세의무는 신고의무 없음. -/
def «2006두11750-2» : Facts := { kind := .general, elapsed := some (0, 5), filingExempt := true }

/-- 2007두16974-1 (선고 20091224). 1997년 제1기~1998년 제1기 부가세 가산세. 가공 매입·매출 세금계산서 동액이라 포탈세액 없음 → 부정행위 10년 부적용, 5년. 기산일은 마지막 과세기간(1998년 제1기) 신고기한 1998.7.25. 다음날(계산). -/
def «2007두16974-1» : Facts := { kind := .general, start := some 19980726, assessed := some 20040108, filed := some true, fraud := some false }

/-- 2007두11382-1 (선고 20100429). 대표자 인정상여 1995~1997 귀속 소득세: 허위 세금계산서 수취는 대표자 소득세 포탈 부정행위 아님, 제3호 5년 → 늦어도 2003.6.1. 도과, 그 뒤 소득금액변동통지(2003.8.11.) 위법. 기산일은 1997 귀속분(계산). 신고 여부는 판결문에 없음: 법원이 제3호 5년을 확정 적용했으므로 무신고 아님으로 코딩. -/
def «2007두11382-1» : Facts := { kind := .general, start := some 19980601, assessed := some 20030811, filed := some true, fraud := some false }

/-- 2008두12160-1 (선고 20100930). 부동산 무상제공 부당행위계산 부인 1998 귀속 종합소득세, 전혀 신고 안 함 → 무신고 7년. 기산일 계산. -/
def «2008두12160-1» : Facts := { kind := .general, start := some 19990601, assessed := some 20060522, filed := some false }

/-- 2008두12160-2 (선고 20100930). 같은 사안 1999 귀속, 무신고 7년. 기산일 계산. -/
def «2008두12160-2» : Facts := { kind := .general, start := some 20000601, assessed := some 20060621, filed := some false }

/-- 2008두10522-1 (선고 20101223). 등기부상 대표이사 인정상여 1996 귀속 종합소득세: 기한 내 신고, 부정행위 아님 → 5년, 기산일 1997.6.1.(판결문). 2004.2.1. 처분 무효(결론은 다른 이유로 상고기각). -/
def «2008두10522-1» : Facts := { kind := .general, start := some 19970601, assessed := some 20040201, filed := some true, fraud := some false }

/-- 2008두10522-2 (선고 20101223). 같은 사안 1997 귀속, 기산일 1998.6.1.(판결문). -/
def «2008두10522-2» : Facts := { kind := .general, start := some 19980601, assessed := some 20040201, filed := some true, fraud := some false }

/-- 2010두13234-1 (선고 20120509). 과점주주 제2차 납세의무: 직권취소된 당초처분이 아닌 새 부과처분 납부기한(2005.5.31.) 경과 후 성립 → 빨라야 2005.6.1.부터 5년. 2008.5.28. 처분 적법. 실제 기산일이 더 늦어도 결론 같음. -/
def «2010두13234-1» : Facts := { kind := .general, start := some 20050601, assessed := some 20080528, filingExempt := true }

/-- 2013두5555-1 (선고 20130711). 근로소득만 있고 연말정산으로 납부한 자의 누락 인정상여 2002 귀속 소득세: 확정신고서 미제출이어도 무신고 아닌 과소신고 취급 → 5년. 기산일 계산. 부정행위 주장 없음(피고는 7년만 주장). -/
def «2013두5555-1» : Facts := { kind := .general, start := some 20030601, assessed := some 20100104, filed := some false, filingExempt := true, fraud := some false }

/-- 2013두7667-1 (선고 20131212). 2001 사업연도 법인세: 부당행위계산 은폐 위한 명의신탁·허위 매매계약서·대금 허위지급 → 부정행위 10년. 기산일은 역년 사업연도 가정(계산). 파기환송이나 부정행위 해당을 대법원이 확정. -/
def «2013두7667-1» : Facts := { kind := .general, start := some 20020401, assessed := some 20100408, fraud := some true }

/-- 2013두7667-2 (선고 20131212). 2004 사업연도 저가양도분, 같은 이유로 10년(5년이면 2010.3.31. 만료라 도과). 기산일은 역년 사업연도 가정(계산). -/
def «2013두7667-2» : Facts := { kind := .general, start := some 20050401, assessed := some 20100408, fraud := some true }

/-- 2013두22109-1 (선고 20140410). 2004 귀속 상여처분 소득 외 다른 종합소득 없는 자: 신고의무 유예라 신고서 미제출이어도 무신고 아님 → 5년, 기산일 2005.6.1.(판결문). 2011.6.13. 소득금액변동통지 위법. 법원이 제3호 5년 확정 적용(부정행위 판단 없음). -/
def «2013두22109-1» : Facts := { kind := .general, start := some 20050601, assessed := some 20110613, filed := some false, filingExempt := true, fraud := some false }

/-- 2000두5852-1 (선고 20020423). 조합 현물출자 양도시기 = 동업계약 체결일 1991.3.9. → 1991 귀속 양도소득세, 신고기한 1992.5.31. 다음날 기산(계산). 처분일·경과 연수 미기재(원심이 제척기간 경과로 판단한 것을 지지). -/
def «2000두5852-1» : Facts := { kind := .general, start := some 19920601 }

/-- 2002두2826-1 (선고 20031010). 증여의제 수증자도 신고의무 → 기한 내 미신고면 10년(1993.12.31. 개정 전 법). 5년으로 무효 본 원심 파기. 증여일·처분일·경과 연수 미기재. -/
def «2002두2826-1» : Facts := { kind := .inheritGift, filed := some false }

/-- 2002두9971-1 (선고 20040213). 6차 증액경정처분: 만료일(1997.6.11.) 후라 증액부분 무효, 당초 4차 처분(1997.5.1.)은 유효. 기산일은 만료일에서 5년 역산; 신고·열거 허위신고 아님은 같은 사건 2005두1688에서 옮김. 6차 처분일 미기재, 원심(2002.9.17.) 전. -/
def «2002두9971-1» : Facts := { kind := .inheritGift, start := some 19920612, elapsed := some (5, 11), filed := some true, falseReturn := false }

/-- 2002두9971-2 (선고 20040213). 5차 처분(1998.12.7.)은 개별고지세액 기준 증액경정이고 만료일(1997.6.11.) 후라 무효. 기산일·신고 사실은 쟁점 1과 같음. -/
def «2002두9971-2» : Facts := { kind := .inheritGift, start := some 19920612, assessed := some 19981207, filed := some true, falseReturn := false }

/-- 2002두12137-1 (선고 20040924). 상속개시 전 다른 원인으로 상속인 명의 등기된 부동산 신고누락도 시행령 제12조의2 제2호 허위신고·누락 → 10년(1993.12.31. 개정 전 법). 상속개시(1992년경)·처분일 미기재. -/
def «2002두12137-1» : Facts := { kind := .inheritGift, filed := some true, falseReturn := true }

/-- 2004두11459-1 (선고 20050225). 양도소득세·방위세 5년(1989.12.30. 개정 전 법 → 기산일 1985~1989년, 2001.12.10. 처분까지 11~17년 경과로 계산). 청구기각 판결(2001.6.15. 확정)은 특례의 '판결'이 아니고 증액경정은 판결에 따른 처분 아님. -/
def «2004두11459-1» : Facts := { kind := .general, assessed := some 20011210, elapsed := some (11, 17), litigation := some { finalized := some 20010615, followsDecision := false, sameTaxpayer := true, sameUnit := true } }

/-- 2007두1415-1 (선고 20071025). 2000.4.5. 주식매수선택권 행사이익 미신고 → 신고기간 만료일(2001.5.31.) 다음날부터 7년. 처분은 7년 이내(역수상 분명). 처분일 미기재, 원심(2006.12.6.) 전이라 경과 6년 미만. -/
def «2007두1415-1» : Facts := { kind := .general, start := some 20010601, elapsed := some (0, 6), filed := some false }

/-- 2007두24364-1 (선고 20090528). 1996 귀속 종합소득세: 기한 내 신고, 대물변제계약서 허위작성 등은 부정행위 포탈로 보기 어려움 → 5년, 기산일 1997.6.1.(판결문). 처분은 2003.11.8.경 증액결정(2003.12.26.경 재경정). -/
def «2007두24364-1» : Facts := { kind := .general, start := some 19970601, assessed := some 20031108, filed := some true, fraud := some false }

/-- 2007두24364-2 (선고 20090528). 1997 귀속, 기산일 1998.6.1.(판결문). 2003.11.8.경 증액결정 후 2003.12.26.경 감액경정. -/
def «2007두24364-2» : Facts := { kind := .general, start := some 19980601, assessed := some 20031108, filed := some true, fraud := some false }

/-- 2007두20959-1 (선고 20100128). 대표자 횡령금 상여 1998 귀속 소득세: 장부조작은 부정행위 아님. 기한 내 신고서 제출했다면 무신고 아님 → 제출 여부 미심리로 파기환송(5년이면 도과, 7년이면 기간 내). 2005.4.4.은 소득금액변동통지일. -/
def «2007두20959-1» : Facts := { kind := .general, start := some 19990601, assessed := some 20050404, fraud := some false }

/-- 2007두20959-2 (선고 20100128). 원천징수의무는 원천납세의무자 소득세가 제척기간 도과로 소멸하면 성립 안 함. 기간 판단은 쟁점 1에 종속(신고 여부 환송). -/
def «2007두20959-2» : Facts := { kind := .general, start := some 19990601, assessed := some 20050404, fraud := some false }

/-- 2007두16493-1 (선고 20100624). 상속개시 1991.5.14.(신고기한 6월 다음날 1991.11.15. 계산). 2차 처분 증액부분이 고지절차 하자로 취소 확정된 뒤 1년 내 같은 과세대상으로 한 재처분(원고 2·3). 확정일 미기재 → 1심 선고일 2003.3.31.을 하한으로 적음; 처분일은 결정결의서일 2004.3.2.로 봄. -/
def «2007두16493-1» : Facts := { kind := .inheritGift, start := some 19911115, assessed := some 20040302, litigation := some { finalized := some 20030331, followsDecision := true, sameTaxpayer := true, sameUnit := true }, filed := some true }

/-- 2007두16493-2 (선고 20100624). 취소소송 당사자가 아닌 공동상속인(원고 5)에 대한 처분: 판결 효력이 미치지 않는 제3자라 특례 부적용, 제척기간 도과. -/
def «2007두16493-2» : Facts := { kind := .inheritGift, start := some 19911115, assessed := some 20040302, litigation := some { finalized := some 20030331, followsDecision := true, sameTaxpayer := false, sameUnit := true }, filed := some true }

/-- 2009두19984-1 (선고 20110728). 후발적 공급가액 감액 수정세금계산서(2006.7.18.) 수취에 따른 매입세액 감소분은 2006년 제2기 귀속, 신고기한 다음날 2007.1.26.부터 기산(판결문). 2008.3.3. 처분 기간 내. -/
def «2009두19984-1» : Facts := { kind := .general, start := some 20070126, assessed := some 20080303, filed := some true }

/-- 2012두6636-1 (선고 20121011). 2000 귀속 처분 취소판결(2008.11.19. 선고, 그 무렵 확정) 취지대로 2002 귀속으로 새로 부과: 다른 과세기간이라 특례 부적용, 5년 도과(판결문). 기산일 계산, 처분일 미기재(원심 2012.2.15. 전). 법원이 5년 확정 적용. -/
def «2012두6636-1» : Facts := { kind := .general, start := some 20030601, elapsed := some (5, 9), filed := some true, fraud := some false, litigation := some { finalized := none, followsDecision := true, sameTaxpayer := true, sameUnit := false } }

/-- 2013두10519-1 (선고 20131011). 2002.8.2. 미등기전매 양도소득세: 직접 매매계약서 작성 가담·직접 등기·무신고 → 부정행위 10년. 기산일은 확정신고기한 다음날(계산). 처분일 미기재, 원심(2013.5.9.) 전이라 경과 10년 미만. -/
def «2013두10519-1» : Facts := { kind := .general, start := some 20030601, elapsed := some (0, 10), filed := some false, fraud := some true }

/-- 2013두19516-1 (선고 20140227). 허위 도급계약서·세금계산서로 매입세액공제: 10년 적용에는 국가 조세수입 감소 인식이 필요한데 원심 미심리 → 파기환송(부정행위 여부 미정). 과세기간·처분일도 판결문에 없음. -/
def «2013두19516-1» : Facts := { kind := .general, filed := some true }

theorem «2000두406-1_ok» : calibrated «2000두406-1» = withinPeriod := by decide
theorem «2001두9431-1_fail» : calibrated «2001두9431-1» ≠ withinPeriod := by decide
theorem «2000두6237-1_ok» : calibrated «2000두6237-1» = withinPeriod := by decide
theorem «2001두9776-1_ok» : calibrated «2001두9776-1» = withinPeriod := by decide
theorem «2002두11011-1_ok» : calibrated «2002두11011-1» = expired := by decide
theorem «2003두1752-1_ok» : calibrated «2003두1752-1» = expired := by decide
theorem «2003두9473-1_ok» : calibrated «2003두9473-1» = expired := by decide
theorem «2005두1688-1_ok» : calibrated «2005두1688-1» = expired := by decide
theorem «2005두1688-2_ok» : calibrated «2005두1688-2» = expired := by decide
theorem «2004두3625-1_ok» : calibrated «2004두3625-1» = withinPeriod := by decide
theorem «2006두11750-1_ok» : calibrated «2006두11750-1» = withinPeriod := by decide
theorem «2006두11750-2_ok» : calibrated «2006두11750-2» = withinPeriod := by decide
theorem «2007두16974-1_ok» : calibrated «2007두16974-1» = expired := by decide
theorem «2007두11382-1_ok» : calibrated «2007두11382-1» = expired := by decide
theorem «2008두12160-1_ok» : calibrated «2008두12160-1» = withinPeriod := by decide
theorem «2008두12160-2_ok» : calibrated «2008두12160-2» = withinPeriod := by decide
theorem «2008두10522-1_ok» : calibrated «2008두10522-1» = expired := by decide
theorem «2008두10522-2_ok» : calibrated «2008두10522-2» = expired := by decide
theorem «2010두13234-1_ok» : calibrated «2010두13234-1» = withinPeriod := by decide
theorem «2013두5555-1_ok» : calibrated «2013두5555-1» = expired := by decide
theorem «2013두7667-1_ok» : calibrated «2013두7667-1» = withinPeriod := by decide
theorem «2013두7667-2_ok» : calibrated «2013두7667-2» = withinPeriod := by decide
theorem «2013두22109-1_ok» : calibrated «2013두22109-1» = expired := by decide
theorem «2000두5852-1_fail» : calibrated «2000두5852-1» ≠ expired := by decide
theorem «2002두2826-1_fail» : calibrated «2002두2826-1» ≠ withinPeriod := by decide
theorem «2002두9971-1_ok» : calibrated «2002두9971-1» = expired := by decide
theorem «2002두9971-2_ok» : calibrated «2002두9971-2» = expired := by decide
theorem «2002두12137-1_fail» : calibrated «2002두12137-1» ≠ withinPeriod := by decide
theorem «2004두11459-1_ok» : calibrated «2004두11459-1» = expired := by decide
theorem «2007두1415-1_ok» : calibrated «2007두1415-1» = withinPeriod := by decide
theorem «2007두24364-1_ok» : calibrated «2007두24364-1» = expired := by decide
theorem «2007두24364-2_ok» : calibrated «2007두24364-2» = expired := by decide
theorem «2007두20959-1_ok» : calibrated «2007두20959-1» = undetermined := by decide
theorem «2007두20959-2_ok» : calibrated «2007두20959-2» = undetermined := by decide
theorem «2007두16493-1_ok» : calibrated «2007두16493-1» = withinPeriod := by decide
theorem «2007두16493-2_ok» : calibrated «2007두16493-2» = expired := by decide
theorem «2009두19984-1_ok» : calibrated «2009두19984-1» = withinPeriod := by decide
theorem «2012두6636-1_ok» : calibrated «2012두6636-1» = expired := by decide
theorem «2013두10519-1_ok» : calibrated «2013두10519-1» = withinPeriod := by decide
theorem «2013두19516-1_ok» : calibrated «2013두19516-1» = undetermined := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2000두406-1_literal» : literal «2000두406-1» = withinPeriod := by decide
theorem «2001두9431-1_literal_fails» : literal «2001두9431-1» ≠ withinPeriod := by decide
theorem «2000두6237-1_literal» : literal «2000두6237-1» = withinPeriod := by decide
theorem «2001두9776-1_literal» : literal «2001두9776-1» = withinPeriod := by decide
theorem «2002두11011-1_literal_fails» : literal «2002두11011-1» ≠ expired := by decide
theorem «2003두1752-1_literal_fails» : literal «2003두1752-1» ≠ expired := by decide
theorem «2003두9473-1_literal_fails» : literal «2003두9473-1» ≠ expired := by decide
theorem «2005두1688-1_literal» : literal «2005두1688-1» = expired := by decide
theorem «2005두1688-2_literal_fails» : literal «2005두1688-2» ≠ expired := by decide
theorem «2004두3625-1_literal» : literal «2004두3625-1» = withinPeriod := by decide
theorem «2006두11750-1_literal» : literal «2006두11750-1» = withinPeriod := by decide
theorem «2006두11750-2_literal» : literal «2006두11750-2» = withinPeriod := by decide
theorem «2007두16974-1_literal» : literal «2007두16974-1» = expired := by decide
theorem «2007두11382-1_literal» : literal «2007두11382-1» = expired := by decide
theorem «2008두12160-1_literal» : literal «2008두12160-1» = withinPeriod := by decide
theorem «2008두12160-2_literal» : literal «2008두12160-2» = withinPeriod := by decide
theorem «2008두10522-1_literal» : literal «2008두10522-1» = expired := by decide
theorem «2008두10522-2_literal» : literal «2008두10522-2» = expired := by decide
theorem «2010두13234-1_literal» : literal «2010두13234-1» = withinPeriod := by decide
theorem «2013두5555-1_literal_fails» : literal «2013두5555-1» ≠ expired := by decide
theorem «2013두7667-1_literal» : literal «2013두7667-1» = withinPeriod := by decide
theorem «2013두7667-2_literal» : literal «2013두7667-2» = withinPeriod := by decide
theorem «2013두22109-1_literal_fails» : literal «2013두22109-1» ≠ expired := by decide
theorem «2000두5852-1_literal_fails» : literal «2000두5852-1» ≠ expired := by decide
theorem «2002두2826-1_literal_fails» : literal «2002두2826-1» ≠ withinPeriod := by decide
theorem «2002두9971-1_literal» : literal «2002두9971-1» = expired := by decide
theorem «2002두9971-2_literal» : literal «2002두9971-2» = expired := by decide
theorem «2002두12137-1_literal_fails» : literal «2002두12137-1» ≠ withinPeriod := by decide
theorem «2004두11459-1_literal» : literal «2004두11459-1» = expired := by decide
theorem «2007두1415-1_literal» : literal «2007두1415-1» = withinPeriod := by decide
theorem «2007두24364-1_literal» : literal «2007두24364-1» = expired := by decide
theorem «2007두24364-2_literal» : literal «2007두24364-2» = expired := by decide
theorem «2007두20959-1_literal» : literal «2007두20959-1» = undetermined := by decide
theorem «2007두20959-2_literal» : literal «2007두20959-2» = undetermined := by decide
theorem «2007두16493-1_literal» : literal «2007두16493-1» = withinPeriod := by decide
theorem «2007두16493-2_literal_fails» : literal «2007두16493-2» ≠ expired := by decide
theorem «2009두19984-1_literal» : literal «2009두19984-1» = withinPeriod := by decide
theorem «2012두6636-1_literal_fails» : literal «2012두6636-1» ≠ expired := by decide
theorem «2013두10519-1_literal» : literal «2013두10519-1» = withinPeriod := by decide
theorem «2013두19516-1_literal» : literal «2013두19516-1» = undetermined := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2000두406-1", «2000두406-1», withinPeriod),
  ("2001두9431-1", «2001두9431-1», withinPeriod),
  ("2000두6237-1", «2000두6237-1», withinPeriod),
  ("2001두9776-1", «2001두9776-1», withinPeriod),
  ("2002두11011-1", «2002두11011-1», expired),
  ("2003두1752-1", «2003두1752-1», expired),
  ("2003두9473-1", «2003두9473-1», expired),
  ("2005두1688-1", «2005두1688-1», expired),
  ("2005두1688-2", «2005두1688-2», expired),
  ("2004두3625-1", «2004두3625-1», withinPeriod),
  ("2006두11750-1", «2006두11750-1», withinPeriod),
  ("2006두11750-2", «2006두11750-2», withinPeriod),
  ("2007두16974-1", «2007두16974-1», expired),
  ("2007두11382-1", «2007두11382-1», expired),
  ("2008두12160-1", «2008두12160-1», withinPeriod),
  ("2008두12160-2", «2008두12160-2», withinPeriod),
  ("2008두10522-1", «2008두10522-1», expired),
  ("2008두10522-2", «2008두10522-2», expired),
  ("2010두13234-1", «2010두13234-1», withinPeriod),
  ("2013두5555-1", «2013두5555-1», expired),
  ("2013두7667-1", «2013두7667-1», withinPeriod),
  ("2013두7667-2", «2013두7667-2», withinPeriod),
  ("2013두22109-1", «2013두22109-1», expired),
  ("2000두5852-1", «2000두5852-1», expired),
  ("2002두2826-1", «2002두2826-1», withinPeriod),
  ("2002두9971-1", «2002두9971-1», expired),
  ("2002두9971-2", «2002두9971-2», expired),
  ("2002두12137-1", «2002두12137-1», withinPeriod),
  ("2004두11459-1", «2004두11459-1», expired),
  ("2007두1415-1", «2007두1415-1», withinPeriod),
  ("2007두24364-1", «2007두24364-1», expired),
  ("2007두24364-2", «2007두24364-2», expired),
  ("2007두20959-1", «2007두20959-1», undetermined),
  ("2007두20959-2", «2007두20959-2», undetermined),
  ("2007두16493-1", «2007두16493-1», withinPeriod),
  ("2007두16493-2", «2007두16493-2», expired),
  ("2009두19984-1", «2009두19984-1», withinPeriod),
  ("2012두6636-1", «2012두6636-1», expired),
  ("2013두10519-1", «2013두10519-1», withinPeriod),
  ("2013두19516-1", «2013두19516-1», undetermined)
]

end VJK.NTS.Limitation.Calibration

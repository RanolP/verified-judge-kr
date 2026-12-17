import VerifiedJudgeKr.VAT.InputTax

/-!
# 부가가치세 매입세액 보정용 판례 (2000~2014년 선고)

`scripts/vat17/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.VAT.InputTax.Calibration

open Verdict

/-- 99두11615-1 (선고 20010713). 의료업(면세)·주차장업(과세) 공통매입세액 중 면세 안분분. -/
def «99두11615-1» : Facts := { category := .exemptBusiness }

/-- 2000두8097-1 (선고 20010824). 작성일자가 다른 과세기간이나 거래사실 확인·합계표 제출로 공제(2002두5771 전원합의체로 변경된 판례). -/
def «2000두8097-1» : Facts := { supply := some 19950131, invoice := some (.defective (.falseDate false)), confirmed := some true }

/-- 2000두79-1 (선고 20020108). 공동매수인 각자 지분 공급받음, 공급시기 전 교부. -/
def «2000두79-1» : Facts := { supply := some 19951031 }

/-- 2002두1328-1 (선고 20020514). 경락대금에 부가가치세 거래징수분 없음. -/
def «2002두1328-1» : Facts := { vatCharged := false }

/-- 2002두2277-1 (선고 20020628). 명의위장, 의심할 사정 있어 무과실 아님(파기환송, 법리 방향). -/
def «2002두2277-1» : Facts := { supply := some 19960331, invoice := some (.defective .falseSupplier), goodFaith := some false }

/-- 2001두4849-1 (선고 20021108). 의제매입세액 증명서류 미제출. -/
def «2001두4849-1» : Facts := { invoice := some .missing }

/-- 2001두3105-1 (선고 20030110). 사실과 다른 세금계산서(유형 미기재). -/
def «2001두3105-1» : Facts := { invoice := some (.defective .other) }

/-- 2001두8964-1 (선고 20030516). 공급받는 자 등록번호 착오, 다른 기재사항으로 거래사실 확인. -/
def «2001두8964-1» : Facts := { invoice := some (.defective .missingItem), confirmed := some true }

/-- 2002두318-1 (선고 20031127). 적법한 등록신청 후 매입(면세사업자등록증 교부와 무관). 공급일 미기재. -/
def «2002두318-1» : Facts := { registration := .applied }

/-- 2002두4761-1 (선고 20031211). 작성일자가 실제 거래시기와 다른 과세기간. -/
def «2002두4761-1» : Facts := { supply := some 19931102, invoice := some (.defective (.falseDate false)) }

/-- 2002두5146-1 (선고 20040312). 면세사업자 등록증만 교부: 등록 전 매입세액. -/
def «2002두5146-1» : Facts := { registration := .exemptOnly }

/-- 2002두1717-1 (선고 20040527). 수정세금계산서 요건 없는 이중발행 세금계산서(파기환송, 법리 방향). -/
def «2002두1717-1» : Facts := { invoice := some (.defective .other) }

/-- 2002두5771-1 (선고 20041118). 전원합의체: 다른 과세기간 소급 작성은 거래사실 확인돼도 불공제. 과세기간 시작일로 공급일 근사. 원심이 거래사실 확인. -/
def «2002두5771-1» : Facts := { supply := some 19980101, invoice := some (.defective (.falseDate false)), confirmed := some true }

/-- 2003두1905-1 (선고 20041126). 2002두5771에 따름. 원심이 거래사실 확인. -/
def «2003두1905-1» : Facts := { supply := some 19980101, invoice := some (.defective (.falseDate false)), confirmed := some true }

/-- 2003두5853-1 (선고 20041126). 소급 작성(다른 과세기간). 시행령 제60조 제2항 제3호 유효. -/
def «2003두5853-1» : Facts := { invoice := some (.defective (.falseDate false)) }

/-- 2004두10425-1 (선고 20050623). 특별한 사정 있어도 다른 과세기간이면 불공제. -/
def «2004두10425-1» : Facts := { supply := some 20000121, invoice := some (.defective (.falseDate false)), confirmed := some true }

/-- 2004두9197-1 (선고 20051110). 사실과 다른 세금계산서인지 더 심리하라는 파기환송. -/
def «2004두9197-1» : Facts := { supply := some 19970701, invoice := none }

/-- 2005두14608-1 (선고 20060126). 신규사업장 재화에 기존사업장 등록번호 기재(사업자도 다름). -/
def «2005두14608-1» : Facts := { invoice := some (.defective .other), recipientMatches := false }

/-- 2004두13844-1 (선고 20060728). 골프장 잔디·그린 조성은 토지 조성 자본적 지출. -/
def «2004두13844-1» : Facts := { category := .land }

/-- 2004두13288-1 (선고 20061027). 카지노(비과세사업) 관련분 안분 불공제. -/
def «2004두13288-1» : Facts := { category := .exemptBusiness }

/-- 2006두18522-1 (선고 20070906). 리스이용자가 부담할 유지보수비. -/
def «2006두18522-1» : Facts := { businessRelated := some false }

/-- 2006두18522-2 (선고 20070906). 전광판 운영 임료·전력비. -/
def «2006두18522-2» : Facts := { supply := some 19981001 }

/-- 2006두18522-3 (선고 20070906). 작성일자가 공급시기와 다른 과세기간. -/
def «2006두18522-3» : Facts := { supply := some 19980401, invoice := some (.defective (.falseDate false)) }

/-- 2006두18522-4 (선고 20070906). 가공 매입세금계산서. -/
def «2006두18522-4» : Facts := { invoice := some (.defective .noSupply) }

/-- 2005두11036-1 (선고 20070920). 리스이용자가 운영하는 전광판 전력비. -/
def «2005두11036-1» : Facts := { businessRelated := some false }

/-- 2005두11036-2 (선고 20070920). 임차인 부담분을 대신 부담. -/
def «2005두11036-2» : Facts := { businessRelated := some false }

/-- 2007두15049-1 (선고 20080118). 과세기간 내 세금계산서 미교부. -/
def «2007두15049-1» : Facts := { invoice := some .missing }

/-- 2007두2524-1 (선고 20080201). 신축 부지용 기존 건물 취득·철거 비용. -/
def «2007두2524-1» : Facts := { category := .land }

/-- 2006두9900-1 (선고 20080911). 같은 과세기간, 거래사실 분명. -/
def «2006두9900-1» : Facts := { supply := some 20031101, invoice := some (.defective (.falseDate true)), confirmed := some true }

/-- 2006두11620-1 (선고 20081211). 임차인에게 무상 양도할 인테리어. -/
def «2006두11620-1» : Facts := { businessRelated := some false }

/-- 2008두9737-1 (선고 20081211). 금지금 수출, 폭탄업체 존재만으로 명목상 거래 단정 불가(파기환송, 2011 전원합의체 신의칙 법리 이전). -/
def «2008두9737-1» : Facts := { supply := some 20040213, zeroRated := true, upstreamFraud := true }

/-- 2007두4896-1 (선고 20090514). 계약·대금 지급한 서울사무소가 공급받는 자. -/
def «2007두4896-1» : Facts := { vatCharged := true }

/-- 2007두4896-2 (선고 20090514). 공통매입세액, 면세비율 5% 미만 전액 공제. -/
def «2007두4896-2» : Facts := { category := .commonSmallExempt }

/-- 2009두1808-1 (선고 20090611). 명의위장, 선의·무과실 인정 안 됨. -/
def «2009두1808-1» : Facts := { invoice := some (.defective .falseSupplier), goodFaith := some false }

/-- 2009두1808-2 (선고 20090611). 실질적 폐업일 전 매입(파기환송, 법리 방향). -/
def «2009두1808-2» : Facts := { supply := some 20050101 }

/-- 2008두13446-1 (선고 20090623). 2008두9737과 같음. -/
def «2008두13446-1» : Facts := { supply := some 20030930, zeroRated := true, upstreamFraud := true }

/-- 2007두15469-1 (선고 20090625). 공급자가 사실과 다른 세금계산서일 수 있다며 심리미진 파기환송. -/
def «2007두15469-1» : Facts := { invoice := none }

/-- 2007두10389-1 (선고 20090709). 면세사업(월간지) 전용 매입. -/
def «2007두10389-1» : Facts := { category := .exemptBusiness }

/-- 2007두20744-1 (선고 20100114). 토지 소유자 아닌 사업자의 조성비는 토지관련 아님, 사업 관련성 심리하라는 파기환송. -/
def «2007두20744-1» : Facts := { supply := some 20030701, businessRelated := none }

/-- 2007두18017-1 (선고 20100325). 공통매입세액 면세 안분분. -/
def «2007두18017-1» : Facts := { category := .exemptBusiness }

/-- 2008두5520-1 (선고 20100819). 교부특례로 다음 달 10일 내 발급. -/
def «2008두5520-1» : Facts := { supply := some 20050621, invoice := some (.defective .withinIssueSpecial) }

/-- 2010두11108-1 (선고 20101028). 허위 세금계산서(유형 미기재). -/
def «2010두11108-1» : Facts := { invoice := some (.defective .other) }

/-- 2009두13474-3 (선고 20110120). 전원합의체: 악의·중과실이면 신의칙상 공제 불가, 인식 여부 심리하라는 파기환송. -/
def «2009두13474-3» : Facts := { supply := some 20040101, zeroRated := true, upstreamFraud := true }

/-- 2010두6083-1 (선고 20110127). 겸영사업자 공통매입세액 면세분. -/
def «2010두6083-1» : Facts := { supply := some 20030101, category := .exemptBusiness }

/-- 2007두21587-1 (선고 20110224). 계약 당사자가 공급받는 자. -/
def «2007두21587-1» : Facts := { vatCharged := true }

/-- 2009두15791-2 (선고 20110224). 2009두13474에 따라 인식 여부 심리. -/
def «2009두15791-2» : Facts := { supply := some 20040916, zeroRated := true, upstreamFraud := true }

/-- 2009두22317-1 (선고 20110224). 사실과 다른 세금계산서 아님. -/
def «2009두22317-1» : Facts := { vatCharged := true }

/-- 2009두22317-2 (선고 20110224). 국내 과세거래(영세율 아님)에는 신의칙 제한 없음. -/
def «2009두22317-2» : Facts := { upstreamFraud := true }

/-- 2010두7758-2 (선고 20110630). 구매확인서 국내 영세율 매출도 신의칙 제한, 인식 여부 심리. -/
def «2010두7758-2» : Facts := { supply := some 20030101, zeroRated := true, upstreamFraud := true }

/-- 2010두7758-3 (선고 20110630). 국내 과세거래 부분은 신의칙 제한 없음. -/
def «2010두7758-3» : Facts := { supply := some 20030101, upstreamFraud := true }

/-- 2009두17070-2 (선고 20110728). 2009두13474에 따라 인식 여부 심리. -/
def «2009두17070-2» : Facts := { supply := some 20040214, zeroRated := true, upstreamFraud := true }

/-- 2010두12552-1 (선고 20120726). 주식 인수 컨설팅은 사업 관련성 있음(대법원 판단). -/
def «2010두12552-1» : Facts := { supply := some 20070105 }

/-- 2010두12552-2 (선고 20120726). 토지관련 매입세액 아님. -/
def «2010두12552-2» : Facts := { vatCharged := true }

/-- 2010두4810-1 (선고 20121129). 면세 안분분. -/
def «2010두4810-1» : Facts := { category := .exemptBusiness }

/-- 2010두15902-1 (선고 20130509). 사업 관련성 있음(대법원 판단). -/
def «2010두15902-1» : Facts := { supply := some 20061228 }

/-- 2013두6527-1 (선고 20130725). 명의위장 선의·무과실. -/
def «2013두6527-1» : Facts := { supply := some 20090101, invoice := some (.defective .falseSupplier), goodFaith := some true }

/-- 2011두12917-1 (선고 20130926). 설립 전 용역의 사업 관련성 "볼 여지가 크다"며 파기환송. -/
def «2011두12917-1» : Facts := { businessRelated := none }

/-- 2013두11796-1 (선고 20131114). 실질 수입자(본점) 아닌 지점 등록번호 기재. -/
def «2013두11796-1» : Facts := { supply := some 20070701, invoice := some (.defective .missingItem), recipientMatches := false }

/-- 2013두14887-1 (선고 20131128). 접대 목적 골프회원권. -/
def «2013두14887-1» : Facts := { supply := some 20090129, category := .entertainment }

/-- 2013두17336-1 (선고 20131226). 여객운송업(면세)에만 관련. -/
def «2013두17336-1» : Facts := { supply := some 20060701, category := .exemptBusiness }

/-- 2012두20618-2 (선고 20141211). 위장거래, 선의·무과실 증명 부족. -/
def «2012두20618-2» : Facts := { supply := some 20070101, invoice := some (.defective .falseSupplier), goodFaith := some false }

theorem «99두11615-1_ok» : calibrated «99두11615-1» = notDeductible := by decide
theorem «2000두8097-1_fail» : calibrated «2000두8097-1» ≠ deductible := by decide
theorem «2000두79-1_ok» : calibrated «2000두79-1» = deductible := by decide
theorem «2002두1328-1_ok» : calibrated «2002두1328-1» = notDeductible := by decide
theorem «2002두2277-1_ok» : calibrated «2002두2277-1» = notDeductible := by decide
theorem «2001두4849-1_ok» : calibrated «2001두4849-1» = notDeductible := by decide
theorem «2001두3105-1_ok» : calibrated «2001두3105-1» = notDeductible := by decide
theorem «2001두8964-1_ok» : calibrated «2001두8964-1» = deductible := by decide
theorem «2002두318-1_ok» : calibrated «2002두318-1» = deductible := by decide
theorem «2002두4761-1_ok» : calibrated «2002두4761-1» = notDeductible := by decide
theorem «2002두5146-1_ok» : calibrated «2002두5146-1» = notDeductible := by decide
theorem «2002두1717-1_ok» : calibrated «2002두1717-1» = notDeductible := by decide
theorem «2002두5771-1_ok» : calibrated «2002두5771-1» = notDeductible := by decide
theorem «2003두1905-1_ok» : calibrated «2003두1905-1» = notDeductible := by decide
theorem «2003두5853-1_ok» : calibrated «2003두5853-1» = notDeductible := by decide
theorem «2004두10425-1_ok» : calibrated «2004두10425-1» = notDeductible := by decide
theorem «2004두9197-1_ok» : calibrated «2004두9197-1» = undetermined := by decide
theorem «2005두14608-1_ok» : calibrated «2005두14608-1» = notDeductible := by decide
theorem «2004두13844-1_ok» : calibrated «2004두13844-1» = notDeductible := by decide
theorem «2004두13288-1_ok» : calibrated «2004두13288-1» = notDeductible := by decide
theorem «2006두18522-1_ok» : calibrated «2006두18522-1» = notDeductible := by decide
theorem «2006두18522-2_ok» : calibrated «2006두18522-2» = deductible := by decide
theorem «2006두18522-3_ok» : calibrated «2006두18522-3» = notDeductible := by decide
theorem «2006두18522-4_ok» : calibrated «2006두18522-4» = notDeductible := by decide
theorem «2005두11036-1_ok» : calibrated «2005두11036-1» = notDeductible := by decide
theorem «2005두11036-2_ok» : calibrated «2005두11036-2» = notDeductible := by decide
theorem «2007두15049-1_ok» : calibrated «2007두15049-1» = notDeductible := by decide
theorem «2007두2524-1_ok» : calibrated «2007두2524-1» = notDeductible := by decide
theorem «2006두9900-1_ok» : calibrated «2006두9900-1» = deductible := by decide
theorem «2006두11620-1_ok» : calibrated «2006두11620-1» = notDeductible := by decide
theorem «2008두9737-1_fail» : calibrated «2008두9737-1» ≠ deductible := by decide
theorem «2007두4896-1_ok» : calibrated «2007두4896-1» = deductible := by decide
theorem «2007두4896-2_ok» : calibrated «2007두4896-2» = deductible := by decide
theorem «2009두1808-1_ok» : calibrated «2009두1808-1» = notDeductible := by decide
theorem «2009두1808-2_ok» : calibrated «2009두1808-2» = deductible := by decide
theorem «2008두13446-1_fail» : calibrated «2008두13446-1» ≠ deductible := by decide
theorem «2007두15469-1_ok» : calibrated «2007두15469-1» = undetermined := by decide
theorem «2007두10389-1_ok» : calibrated «2007두10389-1» = notDeductible := by decide
theorem «2007두20744-1_ok» : calibrated «2007두20744-1» = undetermined := by decide
theorem «2007두18017-1_ok» : calibrated «2007두18017-1» = notDeductible := by decide
theorem «2008두5520-1_ok» : calibrated «2008두5520-1» = deductible := by decide
theorem «2010두11108-1_ok» : calibrated «2010두11108-1» = notDeductible := by decide
theorem «2009두13474-3_ok» : calibrated «2009두13474-3» = undetermined := by decide
theorem «2010두6083-1_ok» : calibrated «2010두6083-1» = notDeductible := by decide
theorem «2007두21587-1_ok» : calibrated «2007두21587-1» = deductible := by decide
theorem «2009두15791-2_ok» : calibrated «2009두15791-2» = undetermined := by decide
theorem «2009두22317-1_ok» : calibrated «2009두22317-1» = deductible := by decide
theorem «2009두22317-2_ok» : calibrated «2009두22317-2» = deductible := by decide
theorem «2010두7758-2_ok» : calibrated «2010두7758-2» = undetermined := by decide
theorem «2010두7758-3_ok» : calibrated «2010두7758-3» = deductible := by decide
theorem «2009두17070-2_ok» : calibrated «2009두17070-2» = undetermined := by decide
theorem «2010두12552-1_ok» : calibrated «2010두12552-1» = deductible := by decide
theorem «2010두12552-2_ok» : calibrated «2010두12552-2» = deductible := by decide
theorem «2010두4810-1_ok» : calibrated «2010두4810-1» = notDeductible := by decide
theorem «2010두15902-1_ok» : calibrated «2010두15902-1» = deductible := by decide
theorem «2013두6527-1_ok» : calibrated «2013두6527-1» = deductible := by decide
theorem «2011두12917-1_ok» : calibrated «2011두12917-1» = undetermined := by decide
theorem «2013두11796-1_ok» : calibrated «2013두11796-1» = notDeductible := by decide
theorem «2013두14887-1_ok» : calibrated «2013두14887-1» = notDeductible := by decide
theorem «2013두17336-1_ok» : calibrated «2013두17336-1» = notDeductible := by decide
theorem «2012두20618-2_ok» : calibrated «2012두20618-2» = notDeductible := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «99두11615-1_literal» : literal «99두11615-1» = notDeductible := by decide
theorem «2000두8097-1_literal» : literal «2000두8097-1» = deductible := by decide
theorem «2000두79-1_literal» : literal «2000두79-1» = deductible := by decide
theorem «2002두1328-1_literal» : literal «2002두1328-1» = notDeductible := by decide
theorem «2002두2277-1_literal» : literal «2002두2277-1» = notDeductible := by decide
theorem «2001두4849-1_literal» : literal «2001두4849-1» = notDeductible := by decide
theorem «2001두3105-1_literal» : literal «2001두3105-1» = notDeductible := by decide
theorem «2001두8964-1_literal» : literal «2001두8964-1» = deductible := by decide
theorem «2002두318-1_literal_fails» : literal «2002두318-1» ≠ deductible := by decide
theorem «2002두4761-1_literal_fails» : literal «2002두4761-1» ≠ notDeductible := by decide
theorem «2002두5146-1_literal» : literal «2002두5146-1» = notDeductible := by decide
theorem «2002두1717-1_literal» : literal «2002두1717-1» = notDeductible := by decide
theorem «2002두5771-1_literal_fails» : literal «2002두5771-1» ≠ notDeductible := by decide
theorem «2003두1905-1_literal_fails» : literal «2003두1905-1» ≠ notDeductible := by decide
theorem «2003두5853-1_literal_fails» : literal «2003두5853-1» ≠ notDeductible := by decide
theorem «2004두10425-1_literal_fails» : literal «2004두10425-1» ≠ notDeductible := by decide
theorem «2004두9197-1_literal» : literal «2004두9197-1» = undetermined := by decide
theorem «2005두14608-1_literal» : literal «2005두14608-1» = notDeductible := by decide
theorem «2004두13844-1_literal» : literal «2004두13844-1» = notDeductible := by decide
theorem «2004두13288-1_literal» : literal «2004두13288-1» = notDeductible := by decide
theorem «2006두18522-1_literal» : literal «2006두18522-1» = notDeductible := by decide
theorem «2006두18522-2_literal» : literal «2006두18522-2» = deductible := by decide
theorem «2006두18522-3_literal_fails» : literal «2006두18522-3» ≠ notDeductible := by decide
theorem «2006두18522-4_literal» : literal «2006두18522-4» = notDeductible := by decide
theorem «2005두11036-1_literal» : literal «2005두11036-1» = notDeductible := by decide
theorem «2005두11036-2_literal» : literal «2005두11036-2» = notDeductible := by decide
theorem «2007두15049-1_literal» : literal «2007두15049-1» = notDeductible := by decide
theorem «2007두2524-1_literal» : literal «2007두2524-1» = notDeductible := by decide
theorem «2006두9900-1_literal» : literal «2006두9900-1» = deductible := by decide
theorem «2006두11620-1_literal» : literal «2006두11620-1» = notDeductible := by decide
theorem «2008두9737-1_literal» : literal «2008두9737-1» = deductible := by decide
theorem «2007두4896-1_literal» : literal «2007두4896-1» = deductible := by decide
theorem «2007두4896-2_literal» : literal «2007두4896-2» = deductible := by decide
theorem «2009두1808-1_literal» : literal «2009두1808-1» = notDeductible := by decide
theorem «2009두1808-2_literal» : literal «2009두1808-2» = deductible := by decide
theorem «2008두13446-1_literal» : literal «2008두13446-1» = deductible := by decide
theorem «2007두15469-1_literal» : literal «2007두15469-1» = undetermined := by decide
theorem «2007두10389-1_literal» : literal «2007두10389-1» = notDeductible := by decide
theorem «2007두20744-1_literal» : literal «2007두20744-1» = undetermined := by decide
theorem «2007두18017-1_literal» : literal «2007두18017-1» = notDeductible := by decide
theorem «2008두5520-1_literal» : literal «2008두5520-1» = deductible := by decide
theorem «2010두11108-1_literal» : literal «2010두11108-1» = notDeductible := by decide
theorem «2009두13474-3_literal_fails» : literal «2009두13474-3» ≠ undetermined := by decide
theorem «2010두6083-1_literal» : literal «2010두6083-1» = notDeductible := by decide
theorem «2007두21587-1_literal» : literal «2007두21587-1» = deductible := by decide
theorem «2009두15791-2_literal_fails» : literal «2009두15791-2» ≠ undetermined := by decide
theorem «2009두22317-1_literal» : literal «2009두22317-1» = deductible := by decide
theorem «2009두22317-2_literal» : literal «2009두22317-2» = deductible := by decide
theorem «2010두7758-2_literal_fails» : literal «2010두7758-2» ≠ undetermined := by decide
theorem «2010두7758-3_literal» : literal «2010두7758-3» = deductible := by decide
theorem «2009두17070-2_literal_fails» : literal «2009두17070-2» ≠ undetermined := by decide
theorem «2010두12552-1_literal» : literal «2010두12552-1» = deductible := by decide
theorem «2010두12552-2_literal» : literal «2010두12552-2» = deductible := by decide
theorem «2010두4810-1_literal» : literal «2010두4810-1» = notDeductible := by decide
theorem «2010두15902-1_literal» : literal «2010두15902-1» = deductible := by decide
theorem «2013두6527-1_literal_fails» : literal «2013두6527-1» ≠ deductible := by decide
theorem «2011두12917-1_literal» : literal «2011두12917-1» = undetermined := by decide
theorem «2013두11796-1_literal» : literal «2013두11796-1» = notDeductible := by decide
theorem «2013두14887-1_literal» : literal «2013두14887-1» = notDeductible := by decide
theorem «2013두17336-1_literal» : literal «2013두17336-1» = notDeductible := by decide
theorem «2012두20618-2_literal» : literal «2012두20618-2» = notDeductible := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("99두11615-1", «99두11615-1», notDeductible),
  ("2000두8097-1", «2000두8097-1», deductible),
  ("2000두79-1", «2000두79-1», deductible),
  ("2002두1328-1", «2002두1328-1», notDeductible),
  ("2002두2277-1", «2002두2277-1», notDeductible),
  ("2001두4849-1", «2001두4849-1», notDeductible),
  ("2001두3105-1", «2001두3105-1», notDeductible),
  ("2001두8964-1", «2001두8964-1», deductible),
  ("2002두318-1", «2002두318-1», deductible),
  ("2002두4761-1", «2002두4761-1», notDeductible),
  ("2002두5146-1", «2002두5146-1», notDeductible),
  ("2002두1717-1", «2002두1717-1», notDeductible),
  ("2002두5771-1", «2002두5771-1», notDeductible),
  ("2003두1905-1", «2003두1905-1», notDeductible),
  ("2003두5853-1", «2003두5853-1», notDeductible),
  ("2004두10425-1", «2004두10425-1», notDeductible),
  ("2004두9197-1", «2004두9197-1», undetermined),
  ("2005두14608-1", «2005두14608-1», notDeductible),
  ("2004두13844-1", «2004두13844-1», notDeductible),
  ("2004두13288-1", «2004두13288-1», notDeductible),
  ("2006두18522-1", «2006두18522-1», notDeductible),
  ("2006두18522-2", «2006두18522-2», deductible),
  ("2006두18522-3", «2006두18522-3», notDeductible),
  ("2006두18522-4", «2006두18522-4», notDeductible),
  ("2005두11036-1", «2005두11036-1», notDeductible),
  ("2005두11036-2", «2005두11036-2», notDeductible),
  ("2007두15049-1", «2007두15049-1», notDeductible),
  ("2007두2524-1", «2007두2524-1», notDeductible),
  ("2006두9900-1", «2006두9900-1», deductible),
  ("2006두11620-1", «2006두11620-1», notDeductible),
  ("2008두9737-1", «2008두9737-1», deductible),
  ("2007두4896-1", «2007두4896-1», deductible),
  ("2007두4896-2", «2007두4896-2», deductible),
  ("2009두1808-1", «2009두1808-1», notDeductible),
  ("2009두1808-2", «2009두1808-2», deductible),
  ("2008두13446-1", «2008두13446-1», deductible),
  ("2007두15469-1", «2007두15469-1», undetermined),
  ("2007두10389-1", «2007두10389-1», notDeductible),
  ("2007두20744-1", «2007두20744-1», undetermined),
  ("2007두18017-1", «2007두18017-1», notDeductible),
  ("2008두5520-1", «2008두5520-1», deductible),
  ("2010두11108-1", «2010두11108-1», notDeductible),
  ("2009두13474-3", «2009두13474-3», undetermined),
  ("2010두6083-1", «2010두6083-1», notDeductible),
  ("2007두21587-1", «2007두21587-1», deductible),
  ("2009두15791-2", «2009두15791-2», undetermined),
  ("2009두22317-1", «2009두22317-1», deductible),
  ("2009두22317-2", «2009두22317-2», deductible),
  ("2010두7758-2", «2010두7758-2», undetermined),
  ("2010두7758-3", «2010두7758-3», deductible),
  ("2009두17070-2", «2009두17070-2», undetermined),
  ("2010두12552-1", «2010두12552-1», deductible),
  ("2010두12552-2", «2010두12552-2», deductible),
  ("2010두4810-1", «2010두4810-1», notDeductible),
  ("2010두15902-1", «2010두15902-1», deductible),
  ("2013두6527-1", «2013두6527-1», deductible),
  ("2011두12917-1", «2011두12917-1», undetermined),
  ("2013두11796-1", «2013두11796-1», notDeductible),
  ("2013두14887-1", «2013두14887-1», notDeductible),
  ("2013두17336-1", «2013두17336-1», notDeductible),
  ("2012두20618-2", «2012두20618-2», notDeductible)
]

end VJK.VAT.InputTax.Calibration

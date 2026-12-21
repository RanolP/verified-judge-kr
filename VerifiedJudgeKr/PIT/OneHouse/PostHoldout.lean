import VerifiedJudgeKr.PIT.OneHouse.Statute

/-!
# 1세대1주택 사후 검증용 판례 (기존 hold-out, 이전 세션에서 채점)

`scripts/pit_onehouse/post_holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.OneHouse.PostHoldout

open Verdict

/-- 95누6670-1 (선고 19951226). 퇴거하리라는 사정을 예상하면서 취득한 것은 부득이한 사유가 아니라고 보아 비과세로 본 원심을 파기환송(방향은 과세). 입주하지 못했다고 하여 거주기간 0으로 적음. 취득일·양도일은 판결문에 없음. -/
def «95누6670-1» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 14467 }, residenceMonths := some 0, residenceArea := true }

/-- 95누10112-1 (선고 19960409). 대지만 취득한 상태에서의 주거이전은 부득이한 사유가 아니라고 보아 비과세로 본 원심을 파기환송(방향은 과세). 구 법·시행령 표기는 참조조문에만 있고 본문은 구 시행규칙(총리령 제505호)만 표기. 판시사항의 '비거주'에 따라 거주기간 0으로 적음. 취득일·양도일 없음. -/
def «95누10112-1» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 14467 }, residenceMonths := some 0, residenceArea := true }

/-- 96누16391-1 (선고 19970408). 근무상의 형편으로 세대 전원이 다른 시로 퇴거하는 경우에 해당한다고 보아 과세로 본 원심을 파기환송(방향은 비과세). 보유기간은 1989-11-19~1992-04-23로 계산. 거주기간은 3년 미만이라고만 나와 null. -/
def «96누16391-1» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 14467 }, transfer := some 19920423, subjectAcquired := some 19891119, holdingMonths := some 29, residenceArea := true, periodException := true }

/-- 96누16254-1 (선고 19970425). 공용 창고를 안분 산입하여 주택 연면적 264㎡ 이상인 고급주택으로 본 원심을 수긍, 상고기각. 취득일·양도일·보유·거주기간은 판결문에 없음. -/
def «96누16254-1» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 14467 }, residenceArea := true, highValue := true }

/-- 95누10150-1 (선고 19970516). 취득일은 대금청산일(1991-11-07) 전의 소유권이전등기 접수일 1991-10-14. 양도일 1992-11-10까지 3년 미달이어서 거주 여부를 따질 것 없이 과세, 상고기각. 보유기간은 두 날짜로 계산(12개월). 취득일 이후 거주기간은 법원이 따지지 않아 null(입주는 1989-05-23). -/
def «95누10150-1» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 14083 }, transfer := some 19921110, subjectAcquired := some 19911014, holdingMonths := some 12, residenceArea := true, residenceMonths := some 12 }

/-- 96누12559-1 (선고 19970613). 취득 후 미거주 중 새로 발생한 해외근무 사유는 거주사실 여부를 묻지 않고 부득이한 사유에 해당한다고 보아 과세로 본 원심을 파기환송(방향은 비과세). 보유기간은 1988-09-29~1992-12-29로 계산. 입주한 적이 없어 거주기간 0으로 적음. -/
def «96누12559-1» : Facts := { citation := { lawBefore := some 4661, decreeBefore := some 13802 }, transfer := some 19921229, subjectAcquired := some 19880929, holdingMonths := some 51, residenceMonths := some 0, residenceArea := true, periodException := true }

/-- 97누3712-1 (선고 19970826). 임대한 2층은 영 제15조 제3항의 '다른 목적의 건물'이어서 과세대상이라고 본 원심 수긍, 상고기각. 쟁점 부분은 2층. 취득시기는 신 건물 건축일(1989. 3. 6.경)로 적고 보유기간은 그날부터 양도일까지로 계산함(대지 취득은 1988-04-25). 거주기간은 날짜가 없어 null. -/
def «97누3712-1» : Facts := { citation := { lawBefore := some 4661, decreeBefore := some 13896 }, transfer := some 19930311, subjectIsHouse := false, subjectAcquired := some 19890306, holdingMonths := some 48, residenceArea := true }

/-- 97누4746-1 (선고 19970826). 신 주택은 겸용주택이고 거주 부분이 나머지보다 작으므로 대지 중 임대 부분 비율 상당은 과세대상이라고 보아 전부 비과세로 본 원심을 파기환송(방향은 과세). 쟁점 부분은 임대 부분에 상응하는 대지. 보유기간은 대지·구 주택 취득일 1986-12-22부터 양도일까지로 계산. 거주기간은 구체적 날짜가 없어 null. -/
def «97누4746-1» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 14467 }, transfer := some 19940702, subjectIsHouse := false, subjectAcquired := some 19861222, holdingMonths := some 90, residenceArea := true }

/-- 97누11171-1 (선고 19971010). 신주택은 겸용주택이고 거주 부분이 나머지보다 작아 거주 면적 외 비율 상당 대지는 과세대상, 상고기각. 쟁점 부분은 임대 부분에 상응하는 대지. 양도일은 원심이 든 1994-05-30으로 적음(매매계약 1994-03-16, 이전등기 1994-05-31). 보유기간은 1978-11-09 취득일부터 계산. 거주기간은 날짜가 없어 null. -/
def «97누11171-1» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 14467 }, transfer := some 19940530, subjectIsHouse := false, subjectAcquired := some 19781109, holdingMonths := some 186, residenceArea := true }

/-- 97누16404-1 (선고 19971226). 제2부동산 취득일 1991-06-29(등기접수일), 제1부동산 양도일 1992-10-22(등기접수일)로 약 1년 4개월이 지나 1년 이내 양도에 해당하지 않아 과세, 상고기각. 보유기간은 1987-12-17~1992-10-22로 계산. 거주기간과 신규 주택 이전 여부는 판결문에 없음. -/
def «97누16404-1» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 14467 }, transfer := some 19921022, subjectAcquired := some 19871217, others := [{ acquired := some 19910629 }], holdingMonths := some 58, residenceArea := true, special := .temporaryTwo { newAcquired := 19910629 } }

/-- 97누7479-1 (선고 19971226). 세대원 전원이 3년 이상 거주할 필요는 없고 원고와 자녀 1인이 3년 이상 거주했으면 1세대1주택이라고 보아 파기환송. 방향은 비과세. 거주기간은 1989-06-01(취득할 무렵 입주)~1992-06-29(양도)로 36개월 계산. 취득일은 '취득할 무렵'으로만 나와 null. -/
def «97누7479-1» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 14083 }, transfer := some 19920629, residenceMonths := some 36, residenceArea := true }

/-- 97누13856-1 (선고 19980414). 환지 전체(권리면적+증평면적)가 1세대1주택 부수토지의 양도이고 시행령 15조 9항 면적 범위 내에서는 비과세되어야 한다고 보아 파기환송. 면적 한도 초과 여부는 심리되지 않아 증평 부분의 비과세 여부는 확정되지 않음. 보유기간은 종전 토지 취득 1978-12-22~양도 1990-12-17로 143개월 계산. -/
def «97누13856-1» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 14467 }, transfer := some 19901217, subjectAcquired := some 19781222, holdingMonths := some 143, residenceArea := true }

/-- 97누19465-1 (선고 19980529). 배우자는 동거·생계 여부와 무관하게 배우자라는 사실만으로 1세대를 구성한다고 보아, 배우자를 별도 세대로 본 원심을 파기환송. 원고가 주장한 세대 구성(배우자 제외)이 부정되어 household=false, 배우자 소유 아파트를 others에 넣음. 방향은 과세. 양도일·취득일은 판결문에 없음. -/
def «97누19465-1» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 14467 }, household := false, others := [{}], residenceArea := true }

/-- 97누13306-1 (선고 19980710). 지분이 같은 공동상속인 중 그 주택에 거주한 모친만을 소유자로 보므로 원고가 1세대 2주택임을 전제로 한 과세는 위법(상고기각, 처분 취소 유지). 양도 자산이 공동상속주택 자체이고 others는 원고가 1993-08-10 취득한 다른 주택. transfer는 매도일 1994-12-23. 보유기간은 상속개시 1984-04-04~1994-12-23로 128개월 계산. 원고 세대의 거주기간은 판결문에 없음(모친이 거주). -/
def «97누13306-1» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 14467 }, transfer := some 19941223, subjectAcquired := some 19840404, others := [{ acquired := some 19930810 }], holdingMonths := some 128, residenceArea := true, special := .other true }

/-- 97누20816-1 (선고 19980710). 양도 당시 고급주택이 아니면 족하고 고급주택이었던 기간도 거주·보유기간에 포함된다고 보아, 그 기간을 제외해 비과세를 부정한 원심을 파기환송. 원심이 든 유일한 부정 사유가 배척되어 방향은 비과세로 적었으나, 판결문에 양도일·취득일·구체적 기간은 없음. -/
def «97누20816-1» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 14467 }, residenceArea := true }

/-- 98두7404-1 (선고 19980714). 1세대를 구성하던 자가 상속으로 주택을 취득한 것이 아니므로 비과세 아님(상고기각). 모친의 상속주택(1989-02-05 상속개시)을 같은 세대의 다른 주택으로 others에 넣음. transfer는 매도일 1993-03-12. 양도 주택의 취득일·거주기간은 판결문에 없음. -/
def «98두7404-1» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 14467 }, transfer := some 19930312, others := [{ acquired := some 19890205 }], residenceArea := true, special := .other false }

/-- 98두13508-1 (선고 19981208). 기존 주택을 헐고 신축한 것은 별개 주택의 취득이 아니므로 일시적 2주택에 해당하지 않음(상고기각). 구 법 표기 없음(현행 소득세법 89조 3호, 시행령 155조 1항 적용). others의 acquired는 법원이 본 취득시기인 단독주택 취득일 1976-08-06, special.new_acquired는 납세자가 신규 취득으로 주장한 다가구주택 사용검사일 1996-02-06(철거 1995-09-27). 판시사항이 '국내에 2주택을 소유하던 1세대'라고 하여 one_house_before=false. 보유기간은 1989-11-01~1996-02-28로 75개월 계산. -/
def «98두13508-1» : Facts := { transfer := some 19960228, subjectAcquired := some 19891101, others := [{ acquired := some 19760806 }], holdingMonths := some 75, special := .temporaryTwo { newAcquired := 19960206, rebuildOfOwn := true, oneHouseBefore := false } }

/-- 98두17463-1 (선고 19990223). 법률상 배우자가 있으면 파탄 상태라도 15조 2항이 적용되지 않아 부부 일방만으로 1세대를 구성할 수 없다고 보아 1세대1주택 주장 배척(상고기각). 원고 주장 세대 구성이 부정되어 household=false. 이 판결문 자체에는 배우자 소유 주택에 관한 사실 설시가 없어 others는 비움(환송판결 97누19465에는 배우자가 양도 당시 아파트를 소유했다고 나옴). 양도일 등 날짜 없음. -/
def «98두17463-1» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 14467 }, household := false, residenceArea := true }

/-- 98두19155-1 (선고 19991112). 증여를 받는 날은 등기일이므로 등기가 없는 이상 이 사건 건물(주택)은 양도 당시 여전히 원고 소유라고 보아, 유일한 주택이라고 본 원심을 파기환송. 방향은 과세. others의 acquired는 '1972.경 건축'에 따라 1972. 양도 주택(○○동 주택)의 취득일·거주기간은 판결문에 없음. -/
def «98두19155-1» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 14467 }, transfer := some 19931105, others := [{ acquired := some 19720101 }], residenceArea := true }

/-- 98두3051-1 (선고 19991210). 관리처분계획 인가 전 양도라도 양도 대상은 1세대1주택 및 부수토지로 간주되고, 양도시까지 보유기간 5년 이상이며 다른 주택이 없어 비과세(상고기각). 법원은 보유기간을 양도시 기준으로 판단하였고 인가일·철거일(1991-07-22) 현재 요건 충족 여부는 판단하지 않아 base_met=null. 관리처분계획 인가는 양도 후인 1996-08-23. 보유기간은 1988-09-30~1995-02-10로 76개월 계산. 거주기간은 판결문에 없음(5년 이상 보유 시 거주기간 제한 없음). -/
def «98두3051-1» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 14467 }, transfer := some 19950210, entitlement := some { baseMet := none }, subjectAcquired := some 19880930, holdingMonths := some 76, residenceArea := true }

/-- 2005구합4436-1 (선고 20070523). 양도 자산은 재건축 입주자 지위(구 시행령 155조 16항 특례). 판결은 시행령을 둘로 인용함: 155조 16항은 대통령령 제18173호 개정 전, 154조 1항은 부칙 3조 1항에 따라 대통령령 제17751호 개정 전(보유 3년, 거주요건 없음)의 것. decree_before_no에는 18173을 적음. subject_acquired는 법원이 분양권 취득일로 본 사업계획승인일(2003-03-11)이고 기존주택 취득일은 1990-12-15. holding_months는 기존주택 취득일부터 사업계획승인일까지(양도일까지는 151개월). 다른 주택(대덕맨션)은 2003-07-01 양도하여 양도일 현재 미보유. 처분 취소. -/
def «2005구합4436-1» : Facts := { citation := { lawBefore := some 7837, decreeBefore := some 18173 }, transfer := some 20030729, entitlement := some { baseMet := some true }, subjectAcquired := some 20030311, others := [{ acquired := some 19911216, held := some false }], holdingMonths := some 146 }

/-- 2007누19630-1 (선고 20080212). 법원은 계쟁주택이 구조·기능상 언제든 주택으로 쓸 수 있어 소득세법상 주택으로 봄이 상당하다고 하면서도, 별장은 주택으로 보지 않는다는 비과세 관행이 형성되어 있고 계쟁주택은 상시 주거용이 아닌 별장이라고 보아 1세대1주택 양도로 인정, 처분 취소. 원고는 고가주택인 1세대1주택으로 신고(초과분 과세)하였고 그 신고가 유지되므로 excess_only. 양도일·취득일은 '경'으로 적힌 날짜. 거주기간은 '2년 이상 거주'의 최솟값. 서울 성동구 소재 2004년 양도라 residence_area true로 적었으나 판결이 거주요건 적용 여부를 직접 판시하지는 않음. 계쟁주택 취득일은 신축일. -/
def «2007누19630-1» : Facts := { citation := { lawBefore := some 7837 }, transfer := some 20041029, subjectAcquired := some 19830623, others := [{ usedAsDwelling := false, acquired := some 19760714 }], holdingMonths := some 256, residenceMonths := some 24, residenceArea := true, highValue := true, special := .other true }

/-- 2022누49221-1 (선고 20221213). others는 배우자(원고) 소유 오피스텔 3채(제1·제2오피스텔과, 피고도 주택이 아니라고 본 같은 구조의 다른 호수 1채)로, 공부상 업무시설(오피스텔)임. 법원은 오피스텔이 주거에 적합한 구조·설비를 갖추었더라도 2004두14960 법리(구조·기능상 언제든 주택으로 사용 가능하면 주택)를 오피스텔에는 그대로 적용할 수 없고, 사실상 주거용 사용의 입증책임은 과세관청에 있는데 양도 당시 주거용 사용을 단정할 수 없다고 보아 주택이 아니라고 판단. dwelling_structure는 주방·욕실 등 주거 가능한 구조를 갖춘 사실에 따라 true로 적었으나 법원은 이를 '언제든 주택으로 사용할 수 있는 건물'로 보지 않음. 양도일은 소유권이전등기일(매매계약 2018-01-10), 취득일은 소유권이전등기일(매매 1982-02-27)로 적음. 양도가액 20억 원의 고가주택으로 9억 원 초과분만 과세하는 신고가 유지됨. 시행령 제28637호 표기는 참조조문의 제167조의3(중과)에 붙은 것이고 판결 본문 별지는 생략됨. -/
def «2022누49221-1» : Facts := { citation := { lawBefore := some 16104, decreeBefore := some 28637 }, transfer := some 20180312, subjectAcquired := some 19840915, others := [{ usedAsDwelling := false, acquired := some 20130731 }, { usedAsDwelling := false, acquired := some 20010615 }, { usedAsDwelling := false }], holdingMonths := some 401, highValue := true }

/-- 2003구단8961-1 (선고 20040917). 다른 주택은 1999-07-14 경매로 취득한 주택을 2000년 초 철거하고 신축하여 2001-01-18 사용검사를 받은 건물(6층 근린생활시설 및 주택, 주택 부분 195.1㎡). 법원은 철거 전 주택과 신축 주택을 별개의 주택으로 볼 수 없다고 하여 취득일을 1999-07-14로 보고, 그로부터 2년(부칙 3항, 대통령령 제17555호 개정 전 155조 1항)이 지난 3년 4개월 뒤의 양도라 일시적 2주택 특례 부정, 청구 기각. 양도 주택 취득일은 '1990. 7. 7. 무렵'. 서울 소재 2002-11 양도이나 판결에 거주요건 언급이 없어 residence_area는 기본값 false. 법률은 구법 표기 없이 '소득세법 제89조 제3호'로 인용. -/
def «2003구단8961-1» : Facts := { citation := { decreeBefore := some 17555 }, transfer := some 20021127, subjectAcquired := some 19900707, others := [{ acquired := some 19990714 }], holdingMonths := some 148, special := .temporaryTwo { newAcquired := 19990714, rebuildOfOwn := true } }

/-- 2004구단5945-1 (선고 20050422). 입주권(입주자로 선정된 지위) 양도. 법원은 기준시점을 최초 사업계획승인일 2000-09-06으로 보고, 1999-09-02 계약으로 보유기간 3년이 1년으로 단축되나 취득일 1999-10-09부터 승인일까지 1년 미만(약 10개월)이라 요건 불비로 과세. holding_months 28은 기존 아파트 취득일(1999-10-09)부터 입주권 양도일(2002-02-14)까지의 만 개월 수이고, 승인일 기준 보유는 만 10개월. 사업계획변경승인일 2001-04-07, 2002-09-06은 기준이 아니라고 판단. 양도일 현재 다른 주택 유무는 판결에 언급 없음. -/
def «2004구단5945-1» : Facts := { citation := { lawBefore := some 6781, decreeBefore := some 17555 }, transfer := some 20020214, entitlement := some { baseMet := some false }, subjectAcquired := some 19991009, holdingMonths := some 28, special := .other true }

/-- 2004구단5150-1 (선고 20051004). 법원은 사업계획승인(2003-02-08) 후의 재건축아파트는 건물이 멸실되지 않았어도 분양권(부동산을 취득할 수 있는 권리)만 보유한 것으로 보고, 구 시행령 제155조 제16항은 분양권을 양도할 때에만 주택으로 간주하므로 다른 주택 양도 시에는 주택 수에 넣지 않는다고 하여 비과세. 재건축아파트 건물은 양도일 당시 존속하였고 임차인이 2003-09-26까지 거주(철거 2004-05-18)하여 dwelling_structure·used_as_dwelling은 true로 적음. others.acquired는 종전 아파트 취득일(법원은 권리의 취득시기를 사업계획승인 시로 봄). 법 표기: 판결 본문은 '소득세법(2002.12.30. 법률 제6852호로 개정되기 전의 것)'(제94조 관련), 판결요지는 제7006호, 참조조문 [2]는 제89조에 관하여 제7837호로 서로 다름 - 본문 표기를 적음. 판결은 보유기간 3년 요건만 언급하고 거주요건은 언급하지 않아 residence_area false. 판결문 (4)항의 '2003. 2. 8.에 이르러 양도'는 처분 경위의 양도일 2003-06-18과 달라 처분 경위를 따름. -/
def «2004구단5150-1» : Facts := { citation := { lawBefore := some 6852, decreeBefore := some 18044 }, transfer := some 20030618, subjectAcquired := some 19980114, others := [{ kind := .entitlement, approval := some 20030208, acquired := some 19911224 }], holdingMonths := some 65 }

/-- 2006구단5703-1 (선고 20070628). 법원은 농장주택이 구조·기능상 주거용에 적합하고 주거기능이 유지·관리되어 언제든지 주택으로 사용할 수 있는 상태이므로 주택이고, 예규에 따르더라도 별장으로 인정하기 부족하다고 하여 1세대1주택 부정. 양도일은 '2004. 10. 29.경 매도'를 그대로 적음. 거주는 '2년 이상 거주'의 최솟값 24. high_value는 원고가 고가주택인 1세대1주택(양도가액 8억 원)으로 신고한 전제를 따른 것으로 법원이 따로 다투어 판단한 것은 아님. 농장주택 used_as_dwelling은 원고 세대가 상주한 적은 없으나 관리인 가족·회사 직원이 전부 또는 일부를 주거용으로 사용하고 있었다는 인정에 따름. 시행령은 '구' 표기 없음. -/
def «2006구단5703-1» : Facts := { citation := { lawBefore := some 7837 }, transfer := some 20041029, subjectAcquired := some 19830623, others := [{ acquired := some 19760714 }], holdingMonths := some 256, residenceMonths := some 24, residenceArea := true, highValue := true, special := .other false }

/-- 2007구단8273-1 (선고 20071205). 법원은 다른 아파트(재건축 대상)가 2005-03-19경 퇴거 후 전기·수도·도시가스 시설이 철거된 채 1년 이상 지속되어 주거용 사용이 불가능하므로 주택이 아니고, 관리처분계획인가 전이라 조합원입주권도 아니라고 보아 1세대1주택 인정(경정거부처분 취소). 재건축 대상 아파트 취득일은 '양도시기 이전부터 소유'라고만 나와 null. '구 법' 표기 없음(관계 법령은 별지로 판결문에 없음). 양도 아파트의 거주기간·거주요건에 관한 판시는 없고, residence_area는 2006년 양도 서울(송파구) 주택이라는 지침 기준에 따라 true로 적음. -/
def «2007구단8273-1» : Facts := { transfer := some 20060320, subjectAcquired := some 20010813, others := [{ dwellingStructure := false, usedAsDwelling := false }], holdingMonths := some 55, residenceArea := true }

/-- 2007구단8082-1 (선고 20080117). 원고는 1998-06-09 취득한 아파트가 1999-09-09 사업계획승인으로 입주자로 선정된 지위로 전환된 뒤 2001-04-23 쟁점아파트를 취득, 재건축아파트는 2004-08-23 준공. 법원은 준공일에 비로소 2주택이 되었고 그로부터 1년 내 양도하였으므로 일시적 2주택(시행령 제155조 제1항)으로 비과세. rebuild_of_own은 신규 주택이 원고가 종전에 가졌던 아파트의 재건축분이라는 사실에 따라 true로 적었으나, 법원은 2주택 중 하나를 헐고 신축한 경우에 관한 대법원 98두13508 법리는 이 사건(쟁점아파트 취득 전에 이미 권리로 변환)에는 적용되지 않는다고 판단. one_house_before는 준공 당시 쟁점아파트 1채만 보유하였다는 판단에 따름. 거주는 '3년 이상 보유·거주'의 최솟값 36, 판결은 요건을 '3년 보유, 2년 거주'로 적음. 원고는 재건축아파트로 이사하지 않았으나 법원은 이사가 요건이 아니라고 봄(시행규칙 제71조 제2항 제4호 관련). 재건축아파트의 실제 주거 사용 여부는 언급 없어 기본값. -/
def «2007구단8082-1» : Facts := { citation := { lawBefore := some 7837, decreeBefore := some 19254 }, transfer := some 20050502, subjectAcquired := some 20010423, others := [{ acquired := some 20040823 }], holdingMonths := some 48, residenceMonths := some 36, residenceArea := true, special := .temporaryTwo { newAcquired := 20040823, rebuildOfOwn := true } }

/-- 2007구단10689-1 (선고 20080603). 법원은 창고 부분이 주택의 효용과 편익을 위한 부대시설로서 주거전용 지하실 부분이므로 연면적에 포함되어 268.17㎡로 264㎡ 이상인 고급주택(실지거래가액 10억 3,000만 원)에 해당한다고 보아 비과세 배제, 본세 유지. 취득은 2002-04-09 남편으로부터의 증여이고 holding_months 8은 그 날부터 양도일까지의 만 개월 수이며, 보유·거주기간은 다투어지지 않았고 판결에 판단 없음. 적용 시행령이 제17751호 개정 전의 것이고 거주요건 언급이 없어 residence_area false. -/
def «2007구단10689-1» : Facts := { citation := { lawBefore := some 6781, decreeBefore := some 17751 }, transfer := some 20021230, subjectAcquired := some 20020409, holdingMonths := some 8, highValue := true }

/-- 2008구단17182-1 (선고 20090625). 원고(1968년생)와 함께 거주한 동생(1972년생, 2000-06부터 다른 아파트 보유)은 시행령 154조 2항 1호에 따라, 또 생계를 달리하므로 각각 독립 세대라고 보아 1세대 2주택 전제의 과세처분을 취소. 동생 주택은 별도 세대 소유로 보아 others에 넣지 않음. 보유기간은 1999-11-29~2006-05-17로 계산(77개월). 서울 서초구 소재라 residence_area true로 적었으나 판결은 거주기간을 다투거나 명시하지 않음(양도 당시 거주 사실만 나옴). -/
def «2008구단17182-1» : Facts := { citation := { decreeBefore := some 20618 }, transfer := some 20060517, subjectAcquired := some 19991129, holdingMonths := some 77, residenceArea := true }

/-- 2023구단55644-1 (선고 20240214). 원고 2인(각 1/2 지분)이 종전주택 취득(2017-01-18) 후 신규주택 취득(2020-06-23), 종전주택 양도(2020-07-30). 신규주택에 전 소유자와 임차인 간 임대차(2019-07-30~2021-07-29)가 있어 전입기한은 2021-07-29까지 연장되나, 원고들이 그때까지 이사·전입하지 못함(임차인이 원고들에게 계약갱신요구권 행사, 이는 연장 사유 아님). 시행령 조항은 유효하고 특례 배제는 적법. 보유기간은 두 날짜로 계산(42개월). 판결은 종전주택을 조정대상지역 소재라고만 하고 거주기간 요건 적용 여부·거주기간은 판단하지 않아 residence_area는 기본값 false, residence_months는 null('거주하던 중'이라고만 나옴). 시행령은 '2020. 2. 11. 대통령령 제30395호로 개정되어 2021. 2. 17. 대통령령 제31442호로 개정되기 전의 것'. 신규주택이 양도일 현재 임차인 거주 중이었으나 주택으로 사용 중이므로 used_as_dwelling true. -/
def «2023구단55644-1» : Facts := { citation := { lawBefore := some 17477, decreeBefore := some 31442 }, transfer := some 20200730, subjectAcquired := some 20170118, others := [{ acquired := some 20200623 }], holdingMonths := some 42, special := .temporaryTwo { newAcquired := 20200623, bothAdjusted := true, movedIn := some false } }

theorem «95누6670-1_ok» : calibrated «95누6670-1» = taxable := by decide
theorem «95누10112-1_ok» : calibrated «95누10112-1» = taxable := by decide
theorem «96누16391-1_ok» : calibrated «96누16391-1» = exempt := by decide
theorem «96누16254-1_ok» : calibrated «96누16254-1» = taxable := by decide
theorem «95누10150-1_ok» : calibrated «95누10150-1» = taxable := by decide
theorem «96누12559-1_ok» : calibrated «96누12559-1» = exempt := by decide
theorem «97누3712-1_ok» : calibrated «97누3712-1» = taxable := by decide
theorem «97누4746-1_ok» : calibrated «97누4746-1» = taxable := by decide
theorem «97누11171-1_ok» : calibrated «97누11171-1» = taxable := by decide
theorem «97누16404-1_ok» : calibrated «97누16404-1» = taxable := by decide
theorem «97누7479-1_ok» : calibrated «97누7479-1» = exempt := by decide
theorem «97누13856-1_fail» : calibrated «97누13856-1» ≠ undetermined := by decide
theorem «97누19465-1_ok» : calibrated «97누19465-1» = taxable := by decide
theorem «97누13306-1_ok» : calibrated «97누13306-1» = exempt := by decide
theorem «97누20816-1_ok» : calibrated «97누20816-1» = exempt := by decide
theorem «98두7404-1_ok» : calibrated «98두7404-1» = taxable := by decide
theorem «98두13508-1_ok» : calibrated «98두13508-1» = taxable := by decide
theorem «98두17463-1_ok» : calibrated «98두17463-1» = taxable := by decide
theorem «98두19155-1_ok» : calibrated «98두19155-1» = taxable := by decide
theorem «98두3051-1_fail» : calibrated «98두3051-1» ≠ exempt := by decide
theorem «2005구합4436-1_ok» : calibrated «2005구합4436-1» = exempt := by decide
theorem «2007누19630-1_ok» : calibrated «2007누19630-1» = excessOnly := by decide
theorem «2022누49221-1_fail» : calibrated «2022누49221-1» ≠ excessOnly := by decide
theorem «2003구단8961-1_ok» : calibrated «2003구단8961-1» = taxable := by decide
theorem «2004구단5945-1_ok» : calibrated «2004구단5945-1» = taxable := by decide
theorem «2004구단5150-1_ok» : calibrated «2004구단5150-1» = exempt := by decide
theorem «2006구단5703-1_ok» : calibrated «2006구단5703-1» = taxable := by decide
theorem «2007구단8273-1_ok» : calibrated «2007구단8273-1» = exempt := by decide
theorem «2007구단8082-1_fail» : calibrated «2007구단8082-1» ≠ exempt := by decide
theorem «2007구단10689-1_ok» : calibrated «2007구단10689-1» = taxable := by decide
theorem «2008구단17182-1_ok» : calibrated «2008구단17182-1» = exempt := by decide
theorem «2023구단55644-1_ok» : calibrated «2023구단55644-1» = taxable := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «95누6670-1_literal» : literal «95누6670-1» = taxable := by decide
theorem «95누10112-1_literal» : literal «95누10112-1» = taxable := by decide
theorem «96누16391-1_literal» : literal «96누16391-1» = exempt := by decide
theorem «96누16254-1_literal» : literal «96누16254-1» = taxable := by decide
theorem «95누10150-1_literal» : literal «95누10150-1» = taxable := by decide
theorem «96누12559-1_literal» : literal «96누12559-1» = exempt := by decide
theorem «97누3712-1_literal» : literal «97누3712-1» = taxable := by decide
theorem «97누4746-1_literal» : literal «97누4746-1» = taxable := by decide
theorem «97누11171-1_literal» : literal «97누11171-1» = taxable := by decide
theorem «97누16404-1_literal» : literal «97누16404-1» = taxable := by decide
theorem «97누7479-1_literal» : literal «97누7479-1» = exempt := by decide
theorem «97누13856-1_literal_fails» : literal «97누13856-1» ≠ undetermined := by decide
theorem «97누19465-1_literal» : literal «97누19465-1» = taxable := by decide
theorem «97누13306-1_literal» : literal «97누13306-1» = exempt := by decide
theorem «97누20816-1_literal» : literal «97누20816-1» = exempt := by decide
theorem «98두7404-1_literal» : literal «98두7404-1» = taxable := by decide
theorem «98두13508-1_literal» : literal «98두13508-1» = taxable := by decide
theorem «98두17463-1_literal» : literal «98두17463-1» = taxable := by decide
theorem «98두19155-1_literal» : literal «98두19155-1» = taxable := by decide
theorem «98두3051-1_literal_fails» : literal «98두3051-1» ≠ exempt := by decide
theorem «2005구합4436-1_literal» : literal «2005구합4436-1» = exempt := by decide
theorem «2007누19630-1_literal» : literal «2007누19630-1» = excessOnly := by decide
theorem «2022누49221-1_literal» : literal «2022누49221-1» = excessOnly := by decide
theorem «2003구단8961-1_literal» : literal «2003구단8961-1» = taxable := by decide
theorem «2004구단5945-1_literal» : literal «2004구단5945-1» = taxable := by decide
theorem «2004구단5150-1_literal» : literal «2004구단5150-1» = exempt := by decide
theorem «2006구단5703-1_literal» : literal «2006구단5703-1» = taxable := by decide
theorem «2007구단8273-1_literal» : literal «2007구단8273-1» = exempt := by decide
theorem «2007구단8082-1_literal» : literal «2007구단8082-1» = exempt := by decide
theorem «2007구단10689-1_literal» : literal «2007구단10689-1» = taxable := by decide
theorem «2008구단17182-1_literal» : literal «2008구단17182-1» = exempt := by decide
theorem «2023구단55644-1_literal» : literal «2023구단55644-1» = taxable := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("95누6670-1", «95누6670-1», taxable),
  ("95누10112-1", «95누10112-1», taxable),
  ("96누16391-1", «96누16391-1», exempt),
  ("96누16254-1", «96누16254-1», taxable),
  ("95누10150-1", «95누10150-1», taxable),
  ("96누12559-1", «96누12559-1», exempt),
  ("97누3712-1", «97누3712-1», taxable),
  ("97누4746-1", «97누4746-1», taxable),
  ("97누11171-1", «97누11171-1», taxable),
  ("97누16404-1", «97누16404-1», taxable),
  ("97누7479-1", «97누7479-1», exempt),
  ("97누13856-1", «97누13856-1», undetermined),
  ("97누19465-1", «97누19465-1», taxable),
  ("97누13306-1", «97누13306-1», exempt),
  ("97누20816-1", «97누20816-1», exempt),
  ("98두7404-1", «98두7404-1», taxable),
  ("98두13508-1", «98두13508-1», taxable),
  ("98두17463-1", «98두17463-1», taxable),
  ("98두19155-1", «98두19155-1», taxable),
  ("98두3051-1", «98두3051-1», exempt),
  ("2005구합4436-1", «2005구합4436-1», exempt),
  ("2007누19630-1", «2007누19630-1», excessOnly),
  ("2022누49221-1", «2022누49221-1», excessOnly),
  ("2003구단8961-1", «2003구단8961-1», taxable),
  ("2004구단5945-1", «2004구단5945-1», taxable),
  ("2004구단5150-1", «2004구단5150-1», exempt),
  ("2006구단5703-1", «2006구단5703-1», taxable),
  ("2007구단8273-1", «2007구단8273-1», exempt),
  ("2007구단8082-1", «2007구단8082-1», exempt),
  ("2007구단10689-1", «2007구단10689-1», taxable),
  ("2008구단17182-1", «2008구단17182-1», exempt),
  ("2023구단55644-1", «2023구단55644-1», taxable)
]

end VJK.PIT.OneHouse.PostHoldout

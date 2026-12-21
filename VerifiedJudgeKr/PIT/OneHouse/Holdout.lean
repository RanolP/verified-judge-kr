import VerifiedJudgeKr.PIT.OneHouse.Statute

/-!
# 1세대1주택 새 hold-out 판례 (규칙 동결 뒤 처음 열람)

`scripts/pit_onehouse/holdout2.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.OneHouse.Holdout

open Verdict

/-- 91누5938-1 (선고 19910910). 개정 전 요건(1년 거주)은 갖추었으나 개정령 공포일부터 6개월 내 처분·이전등기를 마친 경우가 아니어서 개정령이 적용되어 1세대1주택에 해당하지 않는다고 봄. 양도일은 판결문에 없음(transfer null, 보유기간 null). residence_months 12는 1988-08-25 개정 당시 '이미 1년 이상 거주'의 최솟값이며 양도일까지의 거주기간은 적혀 있지 않음. 참조조문 표기는 '1988.8.25. 대통령령 제12509호로 개정되기 전후의 것'이고 법원이 적용한 것은 개정 후 시행령이므로 decree_before_no는 null. -/
def «91누5938-1» : Facts := { subjectAcquired := some 19851129, residenceMonths := some 12, residenceArea := true }

/-- 91누5693-1 (선고 19910924). 쟁점 부분은 토지. 주택과 부수토지를 각 1년 이상 소유하여야 하므로 1년 이내 양도한 토지 소득은 비과세가 아니라고 봄(건물 자체는 1년 이상 소유·거주로 비과세라는 원심 전제). 토지 취득시기는 판결문에 특정되지 않음(1987-10-26 서울시와 매수계약·계약금 지급, 1987-12-23 잔대금 지급)이라 subject_acquired는 null, holding_months 1은 계약일~양도일 기준 어림값(법원은 '1년 이내'라고만 판단). residence_months 12는 건물 '1년 이상 거주'의 최솟값. -/
def «91누5693-1» : Facts := { citation := { lawBefore := some 4019, decreeBefore := some 12509 }, transfer := some 19871223, holdingMonths := some 1, residenceMonths := some 12, residenceArea := true }

/-- 91누9817-1 (선고 19920310). 파기환송이나 원심 확정 사실대로라면 소득세를 부과할 수 없다고 판시하여 방향은 비과세. 양도 주택은 1973-04-27 취득한 대지·구주택을 1984-04-30 헐고 1984-09-28 신축한 단독주택으로, subject_acquired·holding_months는 신축일 기준(대지는 1973-04-27 취득). 신축 주택에는 거주한 적 없어 residence_months 0(구주택에는 1973-04-27~1975-03-27, 1975-06-02~1978-02-23 거주). '단독주택을 신축하여 양도하는 경우'로 거주기간 제한을 받지 않는다고 보아 period_exception true. 신규 아파트는 1989-04-01 취득, 1989-03-30 주거 이전. -/
def «91누9817-1» : Facts := { citation := { decreeBefore := some 12767 }, transfer := some 19890516, subjectAcquired := some 19840928, others := [{ acquired := some 19890401 }], holdingMonths := some 55, residenceMonths := some 0, residenceArea := true, periodException := true, special := .temporaryTwo { newAcquired := 19890401, movedIn := some true } }

/-- 91누12523-1 (선고 19920428). 1세대로서 1년 이상 거주한 사실이 인정되지 않았고(거주기간 수치는 판결문에 없어 residence_months null), 3년 이상 보유 특례는 취득일 이후 다른 주택을 취득한 사실이 없을 때만 적용되므로 양도 당시 유일한 주택이었더라도 비과세가 아니라고 봄. 다른 주택은 '다른 주택들'(복수, 수·취득일 불명)이며 양도 전 처분되어 held false로 1건만 기재. holding_months 36은 '3년 이상'의 최솟값. 양도시기(대금청산일)가 1988-09-19인지 그 후인지는 파기환송으로 미확정이라 transfer null. 이 쟁점 상고이유는 배척(원심 파기는 쟁점 2 때문). -/
def «91누12523-1» : Facts := { citation := { lawBefore := some 4019, decreeBefore := some 12509 }, others := [{ held := some false }], holdingMonths := some 36, residenceArea := true, residenceMonths := some 0 }

/-- 92누886-1 (선고 19920428). 상속받은 것이 주택의 1/18 지분에 불과하여도(상속포기도 인정 안 됨) 그 지분을 보유한 상태에서 양도하였으므로 1세대1주택이 아니라고 봄. 상속 지분은 1982-02-01 상속등기, 1990-04-16자 매매로 1990-04-19 이전등기되어 양도일 현재 보유. 거주기간은 '1983.5.3. 취득하여 그 무렵 입주하여 거주하다가 1990.3.8. 양도'에서 계산. 판결은 '공동상속주택'이라는 용어를 쓰지 않으며(참조조문에 시행령 제15조 제6항), 상속 지분을 주택으로 보지 않아야 한다는 주장을 special other로 옮김. -/
def «92누886-1» : Facts := { transfer := some 19900308, subjectAcquired := some 19830503, others := [{ acquired := some 19820201 }], holdingMonths := some 82, residenceMonths := some 82, residenceArea := true, special := .other false }

/-- 92누1889-1 (선고 19920512). 파기환송. 철거 당시 종전 주택이 1세대1주택 비과세요건을 갖추었다면 나대지 상태로 양도되었다는 이유만으로 과세할 수 없다는 법리를 판시하였으나, 신축 단독주택(거주기간 제한 없음)·다른 주택 무소유 등은 '원고가 주장하고 있는 바와 같이 … 라면'이라는 가정으로만 판단하여 expect는 undetermined(주장 사실이 인정되면 비과세 방향). 주택 신축(1980-03경)·거주·철거(1982-11경, 토지 일부 수용)와 period_exception true(신축 단독주택), others 없음은 원고 주장 사실 기준. subject_is_house true는 나대지라는 이유만으로 부수토지가 아니라고 볼 수 없다는 대법원 판단에 따른 것(양도 당시 지상에 주택 없음). residence_months 32는 1980-03~1982-11 계산값(판결문 표현은 '2년여'), land_after_expropriation_months 77은 1982-11~1989-04-18. -/
def «92누1889-1» : Facts := { citation := { decreeBefore := some 12767 }, transfer := some 19890418, subjectAcquired := some 19790912, holdingMonths := some 115, residenceMonths := some 32, residenceArea := true, periodException := true, landAfterExpropriation := some 77 }

/-- 92누5713-1 (선고 19920728). 파기환송이나 (주소 1) 대지와 지상 건물은 신·구주택 거주기간을 통산하면 3년 이상임이 명백하여 비과세하여야 한다고 판시. 1972-03-06 대지·구주택 취득·거주, 1987-12-24 신축, 신주택 거주 1년 9개월, 1989-09-30 양도. holding·residence_months는 1972-03-06~1989-09-30 계산값(구주택 거주 종료·공사기간은 판결문에 따로 없음, 법원은 '3년 이상'이라고만 판단). -/
def «92누5713-1» : Facts := { citation := { decreeBefore := some 13194 }, transfer := some 19890930, subjectAcquired := some 19720306, holdingMonths := some 210, residenceMonths := some 210, residenceArea := true }

/-- 92누5713-2 (선고 19920728). 대법원은 (주소 1) 대지와 건물 부분만 1세대1주택 요건에 해당한다고 명시하고 (주소 2) 대지에 대하여는 판단하지 않음. 이 쟁점은 판결문이 비과세 범위를 '이 부분'으로 한정한 데서 나눈 것이며 법원의 명시적 판단은 없음. holding_months는 1987-04-02~1989-09-30 계산값, 이 부분에 대한 거주기간 판단은 없어 residence_months null. -/
def «92누5713-2» : Facts := { citation := { decreeBefore := some 13194 }, transfer := some 19890930, subjectAcquired := some 19870402, holdingMonths := some 29, residenceArea := true, residenceMonths := some 21 }

/-- 92누8439-1 (선고 19920914). 미분양 연립주택은 주택판매사업의 재고상품이 아니라 주택이므로 이 사건 주택 양도는 1세대1주택 양도가 아니라고 봄. 판결 이유는 양도 대상을 '이 사건 주택', 임대 중인 것을 '이 사건 연립주택'(현재까지 임대)으로 구별하여 적고 있어 연립주택을 세대가 보유한 다른 주택으로 others에 기재함(다만 판결요지는 '연립주택의 양도'라고 표현하여 양도 자산이 연립주택 자체일 가능성도 있음). 양도일·양도 주택 취득일·거주기간은 판결문에 없음. 연립주택 acquired는 신축일 1979-12-28(원고 명의 등기일은 불명), used_as_dwelling은 타인에게 임대 중이라는 기재에 따른 기본값. -/
def «92누8439-1» : Facts := { others := [{ acquired := some 19791228 }], residenceArea := true }

/-- 92누8781-1 (선고 19921027). 파기환송. 주택이 낡아 헐고 신축한 경우 제15조 제11항(1990.12.31. 대통령령 제13194호로 신설) 유무와 상관없이 거주기간을 통산한다는 법리를 판시하였으나, 신축 경위를 살피지 않은 심리미진을 이유로 '이 범위 안에서' 파기하여 expect는 undetermined(노후로 인한 재건축이 인정되면 비과세 방향). 1978-05-20 토지·종전주택 취득·거주, 1988-08-24 헐고 신축하여 계속 거주, 1989-10-31 양도. holding·residence_months는 1978-05-20~1989-10-31 통산 계산값(신주택만의 거주는 약 14개월). 적용 시행령의 '개정되기 전의 것' 표기는 없음. -/
def «92누8781-1» : Facts := { transfer := some 19891031, subjectAcquired := some 19780520, holdingMonths := some 137, residenceMonths := some 137, residenceArea := true }

/-- 90누10346-1 (선고 19921208). 대법원은 분양권을 1세대1주택인 무허가건물과 부수토지로 간주한 원심을 수긍(상고기각). 취득일은 무허가건물 소유 시작일 1983-03-29로 적음(대지는 1987-02-28 매수, 아파트 분양 1988-02-22, 분양처분고시 1988-09-13). 거주기간은 1983-03-29~1986-10-30(이사일)로 계산, 보유기간은 1983-03-29~양도일로 계산. 원심은 '1년 이상 거주하다가 재개발사업 시행으로 부득이 이사'라고 설시하였으나 대법원은 시행규칙 제6조 제4항 제2호 적용 여부와 무관하게 결론을 유지하여 period_exception은 기본값. base_met은 종전 무허가건물을 1세대1주택으로 본 판단에 따라 true로 적음(관리처분계획 인가일 기준 판단은 명시 없음). -/
def «90누10346-1» : Facts := { transfer := some 19880502, entitlement := some { baseMet := some true }, subjectAcquired := some 19830329, holdingMonths := some 61, residenceMonths := some 43, residenceArea := true }

/-- 93누562-1 (선고 19930413). 신·구주택 거주기간을 통산해야 한다는 원심을 수긍하여 과세관청 상고기각. 판결문에 양도일·취득일·거주기간 등 구체적 사실은 없음. 시행령 표기는 본문 '1991. 12. 31. 대통령령 제13194호', 판시사항 '1990.12.31. 대통령령 제13194호'(참조조문에는 '제3194호' 오기)로 되어 있음. -/
def «93누562-1» : Facts := { citation := { lawBefore := some 4281, decreeBefore := some 13194 }, residenceArea := true }

/-- 93누3011-1 (선고 19930611). 파기환송. 대법원은 5년 이상 보유하고 양도 당시 세대가 소유한 유일한 주택이면 충분하다고 판시(시행령 제15조 제1항 제2호). 원심 인정 사실상 배우자 주택(1986-04-30 취득)은 1990-04-27 처분되어 양도 당시 유일한 주택이었으므로 방향은 비과세. 거주기간은 판결문에 없음; 5년 이상 보유로 거주기간 제한을 받지 않는 경우이나 period_exception 열거 사유가 아니어서 기본값으로 둠. 구법 표기는 시행규칙(1992.2.29. 재무부령 제1875호 개정 전)뿐. -/
def «93누3011-1» : Facts := { transfer := some 19900830, subjectAcquired := some 19831212, others := [{ acquired := some 19860430, held := some false }], holdingMonths := some 80, residenceArea := true }

/-- 92누14601-1 (선고 19930629). 재개발사업 시행에 의한 취득이 아니므로 취득시기 소급·거주기간 통산 불가, 취득일(1987-11-20)부터 3년 이상 거주하지 않고 양도하여 비과세 요건 미충족(상고기각). 실제 거주 개월 수는 판결문에 없어 null(보유 23개월 이내). 협의매수된 것은 종전 주택이고 양도 자산은 특별분양 아파트임. -/
def «92누14601-1» : Facts := { transfer := some 19891023, subjectAcquired := some 19871120, holdingMonths := some 23, residenceArea := true, residenceMonths := some 23 }

/-- 92누16546-1 (선고 19930713). 파기환송. 부득이한 사유가 있으면 거주 사실 유무를 묻지 않는다고 판시하고, 부득이한 사유 해당 여부는 원심이 심리하지 않았다고 하여 환송(방향 미정). period_exception은 법원 판단이 없어 기본값 false. 원심 인정: 거주 사실 없음, 보유기간 5년 미달(개월 수·양도일·취득일은 판결문에 없음). -/
def «92누16546-1» : Facts := { residenceMonths := some 0, residenceArea := true }

/-- 93누10163-1 (선고 19930727). 신·구주택 거주기간 통산을 인정하여 과세처분을 위법하다고 한 원심 수긍(상고기각). 양도 당시 이 사건 주택만 소유. 대지 취득 1977-12-30, 종전주택 신축 1978-02-22, 1987-11 철거 후 신축(신주택 완공일 없음); 법원이 취득시기를 특정하지 않아 subject_acquired는 null. 거주기간은 판결문 기재 1977-11-25~1980-07-14(31), 1980-09-13~1982-07-19(22), 1982-10-07~1990-05-14(91)의 만 개월 합계. -/
def «93누10163-1» : Facts := { citation := { decreeBefore := some 13194 }, transfer := some 19900514, residenceMonths := some 144, residenceArea := true }

/-- 93누3202-1 (선고 19930824). 1주택을 2 이상의 주택으로 분할 양도한 것이 아니라 1주택의 일부(지분)를 양도한 것에 불과하여 비과세 대상이라고 한 원심 수긍(상고기각). 양도일·취득일·기간 등 구체적 사실은 판결문에 없고, 원심이 비과세 요건을 갖춘 1세대1주택이라고 확정함. -/
def «93누3202-1» : Facts := { residenceArea := true }

/-- 93누12718-1 (선고 19930910). 토지 1967-11-27 취득, 구 목조주택 1975-11-18 건축·거주, 철거 후 1990-02-26 신축, 1990-03-12 양도. 구주택에서 거주요건을 갖춘 뒤 철거·신축한 경우 신축주택에서 요건을 못 갖추어도 비과세라는 원심 판단을 정당하다고 함. 거주기간은 '주민등록상 15년 가량'을 180개월로 적음. 취득시기는 법원이 특정하지 않아 null. 같은 해 처분한 분할 대지들은 주택이 아니어서 others에 넣지 않음. 파기환송은 취소범위(쟁점 2) 때문임. -/
def «93누12718-1» : Facts := { transfer := some 19900312, residenceMonths := some 180, residenceArea := true }

/-- 93누5772-1 (선고 19930910). 종전주택 1985-04-17 취득, 거주하지 않음. 1989-10-01 다른 주택 취득, 1990-04-17 그곳으로 주거이전, 1990-08-10 종전주택 양도. 양도 당시 5년 이상 보유(시행령 제15조 제1항 제2호)로 거주기간 제한을 받지 않고 다른 주택 취득일부터 1년 이내 양도이므로 비과세. 보유기간 이후에 다른 주택을 취득해야 한다는 제한 없음. 5년 보유에 따른 거주요건 배제는 period_exception 열거 사유가 아니어서 false로 두고 holding_months에 반영. 시행규칙 제6조 제3항 제2호는 위임 한계를 벗어나 무효. 구 법·시행령 '개정되기 전의 것' 표기는 없음(시행규칙만 1992.2.29. 재무부령 제1875호 개정 전). -/
def «93누5772-1» : Facts := { transfer := some 19900810, subjectAcquired := some 19850417, others := [{ acquired := some 19891001 }], holdingMonths := some 63, residenceMonths := some 0, residenceArea := true, special := .temporaryTwo { newAcquired := 19891001, movedIn := some true } }

/-- 92누18191-1 (선고 19930914). 1984-02-24 혼인하여 전 남편 소유 주택에 거주, 1988-07-19 이혼, 1988-07-20 위자료로 원고 명의 이전등기, 1989-05-08 양도. 위자료 대물변제는 유상양도이므로 1세대1주택 여부는 원고만을 기준으로 판단, 원고는 1988-07-20 취득 후 1989-05-08 양도하여 요건 불비가 명백. 거주기간은 법원이 기준으로 삼은 원고 취득 이후 기간(9개월)을 적음(혼인일부터는 62개월이나 통산 부정). household는 세대 구성 자체가 부정된 것이 아니어서 true로 둠. 파기환송이나 방향이 과세로 정해짐. -/
def «92누18191-1» : Facts := { transfer := some 19890508, subjectAcquired := some 19880720, holdingMonths := some 9, residenceMonths := some 9, residenceArea := true }

/-- 93누11425-1 (선고 19931228). 양도 당시 건물 본체 전부와 별채 상당부분이 병원 용도 상태로 빈집으로 방치되어 주거용 면적이 비주거용보다 작으므로 시행령 제15조 제3항 단서에 따라 주거용 부분 이외의 건물은 주택으로 볼 수 없다고 함. 먼저 분할 양도하고 남은 부분은 면적비율을 따지지 않고 비과세라는 원심 법리를 배척. 파기환송이나 비주거 부분은 방향이 정해졌다고 보아 taxable. 시행령 호수는 원심 판단 인용 부분의 표기(1988.12.31. 대통령령 제12564호로 개정되기 전의 것). -/
def «93누11425-1» : Facts := { citation := { decreeBefore := some 12564 }, transfer := some 19881228, subjectIsHouse := false, residenceArea := true }

/-- 93누11425-2 (선고 19931228). 원고는 1974-07-29 처와 출국, 아버지·차남 가족은 남아 세대를 달리하게 되었을 뿐이어서 세대전원 해외이주로 비거주자가 된 경우로 보기 어렵다고 함(period_exception false). 1세대1주택 여부는 비거주자가 된 때가 아니라 양도 당시(1988-12-28) 기준으로 판단해야 하고, 양도 당시 이용실태를 심리하여 판단하라고 파기환송. 건물은 1978~1985.1. 임대되어 대부분 병원으로 사용, 이후 빈집. 주거용 부분의 비과세 여부는 정해지지 않음. 취득일·거주기간은 판결문에 없음. -/
def «93누11425-2» : Facts := { citation := { decreeBefore := some 12564 }, transfer := some 19881228, residenceArea := true }

/-- 93누13841-1 (선고 19940128). 원고는 아파트에 거주한 사실이 없고 등기부상 1989-12-29 원고 앞 이전등기, 1991-07-11 양도. 원고는 그 전부터 동생 명의로 신탁하여 5년 이상 보유했다고 주장. 대법원: 5년 넘게 보유하면 거주하지 않아도 비과세 대상이고, 5년 보유는 등기부등본 외의 자료로도 입증 가능(시행규칙 제6조 제3항 제1호는 예시). 명의신탁 사실과 5년 보유 여부를 심리하라고 파기환송하여 취득시기·보유기간 미확정(null). 5년 보유에 따른 거주요건 배제는 period_exception 열거 사유가 아니어서 false로 둠. -/
def «93누13841-1» : Facts := { transfer := some 19910711, residenceMonths := some 0, residenceArea := true }

/-- 93누17324-1 (선고 19940308). 1985.1. 초순 재개발지구 내 토지·무허가주택 매수(1985-01-23 이전등기; 법원은 '1985.1.23. 이전에 취득'이라 함), 조합에 출자, 관리처분계획 인가고시 1987-11-21, 1988-02-09 아파트 배정, 1987.9.말 다른 아파트 취득·이사, 분양처분고시 전인 1988-03-17 분양권 양도. 분양권을 종전 주택·부수토지로 간주하고 양도시까지 보유기간을 따져 '양도 당시 1주택을 3년 이상 보유'로 판단(1985-01-23~1988-03-17 기준 37개월로 적음). 관리처분계획 인가일 현재 요건 충족 여부에 관한 판단은 없어 base_met null. 다른 주택 취득 후 2년 이내 양도(구 시행규칙 제6조 제1항, 1988.8.25. 재무부령 제1760호 개정 전). 종전 주택 거주기간은 판결문에 없음. -/
def «93누17324-1» : Facts := { citation := { lawBefore := some 4019, decreeBefore := some 12509 }, transfer := some 19880317, entitlement := some { baseMet := none }, subjectAcquired := some 19850101, others := [{ acquired := some 19870901 }], holdingMonths := some 37, residenceArea := true, special := .temporaryTwo { newAcquired := 19870901, movedIn := some true } }

/-- 93누20764-1 (선고 19940429). 1983-04-06 대지·주택 취득·거주, 1988-04-20 노후로 철거, 1989-01-27 주상복합 신축·거주, 1990-05-01 2층을 주택으로 용도변경, 1990-06-01 양도(1990-06-29 이전등기). 공용부분(보일러실·창고)을 안분하면 주택 219.93㎡ > 근린생활시설 146.69㎡이므로 전체가 주택으로 간주되고 신·구주택 거주기간을 통산하면 3년 이상이어서 건물·부수토지 전부 비과세 대상. 원고 패소부분 파기환송(방향은 비과세), 피고 상고 기각. 거주기간은 구주택(1983-04-06~1988-04-20, 60개월)+신주택(1989-01-27~1990-06-01, 16개월)으로 계산한 값이며 법원은 '3년 이상이 역수상 명백'이라고만 함. 보유기간은 취득일~양도일. 시행령 표기는 이유 본문의 '1990.12.31. 대통령령 제13194호로 개정되기 전의 것'을 따름(판결요지·참조조문은 1993.12.31. 대통령령 제14083호로 표기). -/
def «93누20764-1» : Facts := { citation := { decreeBefore := some 13194 }, transfer := some 19900601, subjectAcquired := some 19830406, holdingMonths := some 85, residenceMonths := some 76, residenceArea := true }

/-- 94누4820-1 (선고 19941011). 원고는 단독주택 잔금 수령일이 1988-12-29(아파트 취득 전)라고 주장했으나 원심이 인정하지 않아 양도시기는 1990-05-10(이전등기일). 아파트는 1989-01-28 입주·주민등록 이전, 1989-10-04 이전등기. 아파트 취득일이 등기일(1989-10-04)이어서 1년 이내 양도라는 주장은 원심에서 한 바 없고, 피고의 취득일 1989-01-28 주장을 원고가 자백한 것으로 보아야 하며 아파트는 입주일을 취득시기로 봄이 온당하다고 하여 배척. 상고기각(과세 유지). 단독주택의 취득일·거주기간은 판결문에 없음. -/
def «94누4820-1» : Facts := { transfer := some 19900510, others := [{ acquired := some 19890128 }], residenceArea := true, special := .temporaryTwo { newAcquired := 19890128, movedIn := some true } }

/-- 94누7911-1 (선고 19950310). 종전주택 1985-12-18 취득, 1987-03-19부터 가족과 거주, 1990-12-19 신주택(43평형) 취득, 1991-05-24 종전주택 양도 후 타인 주택을 임차해 거주하다 1993-01-12 신주택으로 이전. 종전주택에 3년 이상 거주했고 신주택 취득일부터 1년 이내 양도했으나 시행규칙 제6조 제1항 소정 기간 내에 신주택으로 주거를 이전하지 않아 비과세 요건 불비. 자녀 학교·매수인 잔금 미지급 사정도 결론에 영향 없음. 구 법 표기는 참조조문(1994.12.22. 법률 제4803호로 전문 개정되기 전)에만 있음. 보유·거주기간은 날짜로 계산(거주는 1987-03-19~양도일). 신주택의 양도일 당시 사용 현황은 판결문에 없어 기본값. -/
def «94누7911-1» : Facts := { citation := { lawBefore := some 4803 }, transfer := some 19910524, subjectAcquired := some 19851218, others := [{ acquired := some 19901219 }], holdingMonths := some 65, residenceMonths := some 50, residenceArea := true, special := .temporaryTwo { newAcquired := 19901219, movedIn := some false } }

/-- 94누15165-1 (선고 19950509). 종전주택 1988-09-19 취득·거주, 1991-03-19부터 해외근무, 1991-09-27 신주택 매수(판결은 이를 취득으로 전제하여 6월 내 양도 인정), 1992-02-28 종전주택 양도, 1993-06-29 신주택 입주. 대법원은 시행령 15조 1항 3호 부득이한 사유로 3년 거주요건은 충족으로 보았으나(거주기간은 3년 미만이라고만 판시, 개월 수 없음) 기간 내 신주택 주거이전이 없어 비과세 불가라며 파기환송. 방향은 과세. -/
def «94누15165-1» : Facts := { citation := { lawBefore := some 4803 }, transfer := some 19920228, subjectAcquired := some 19880919, others := [{ acquired := some 19910927 }], holdingMonths := some 41, residenceArea := true, periodException := true, special := .temporaryTwo { newAcquired := 19910927, movedIn := some false } }

/-- 94누15530-1 (선고 19950714). 모가 1976-06-03 주택 건립·보존등기 후 원고와 1세대로 계속 거주, 원고가 1987-08-13 증여받아 1989-11-10 매도(이전등기 1990-01-05). 판결은 양도시기를 따로 특정하지 않아 transfer는 매도일을 적음. 소유·거주요건을 세대 단위로 보므로 subject_acquired·기간은 세대 기준(1976-06-03~1989-11-10)으로 적음(원고 개인 취득은 1987-08-13). 모의 다른 공동주택은 1981-07-18 취득, 1983-12-30 양도로 양도 당시 미보유. -/
def «94누15530-1» : Facts := { transfer := some 19891110, subjectAcquired := some 19760603, others := [{ acquired := some 19810718, held := some false }], holdingMonths := some 161, residenceMonths := some 161, residenceArea := true }

/-- 95누7383-1 (선고 19950822). 1988-09-28경 주택과 그 대지 및 인접 대지 451.6㎡를 양도. 인접 대지는 울타리로 구분되고 지반이 연속되지 않으며 비닐하우스 화원으로 사용되어 주택 부수토지가 아니라고 판단(양도 시점 기준). 쟁점 부분은 인접 대지뿐이며 과세. -/
def «95누7383-1» : Facts := { citation := { lawBefore := some 4019 }, transfer := some 19880928, subjectIsHouse := false, residenceArea := true }

/-- 95누10723-1 (선고 19951121). 대금청산일 불분명으로 양도시기는 등기접수일 1992-11-23. 신규 아파트 취득 1992-01-06. 시행규칙 6조 1항의 기간은 1년이어서 기간 내 양도는 했으나(원심의 6개월 판단은 잘못) 같은 기간 내 신규 아파트로 주거를 이전하지 않아 비과세 불가. 종전 주택의 취득일·거주기간은 판결문에 없음. -/
def «95누10723-1» : Facts := { transfer := some 19921123, others := [{ acquired := some 19920106 }], residenceArea := true, special := .temporaryTwo { newAcquired := 19920106, movedIn := some false } }

/-- 95누4599-2 (선고 19951124). 원고(처)가 1991-03-11 남편으로부터 위자료에 갈음하여 취득해 거주하다 1992-01-24 양도. 남편과 관계없이 원고만을 기준으로 판단하여 비과세 부정. 거주기간은 취득일~양도일로 계산한 값(취득 전 거주 여부는 판결문에 없음). -/
def «95누4599-2» : Facts := { transfer := some 19920124, subjectAcquired := some 19910311, holdingMonths := some 10, residenceMonths := some 10, residenceArea := true }

/-- 95누17007-1 (선고 19960906). 양도 자산은 이주자택지분양권(부동산을 취득할 수 있는 권리)으로 주택·부수토지가 아님. 1990-07-10 매도, 잔금 1990-07-31 수령(양도시기 명시 없어 잔금수령일을 적음). 취득시기는 이주대책대상자 확인·결정시이나 날짜 없음. 판결문상 종전 주택(1987-05-15경 매수)은 1990-12-28 공사에 매도·1991-01-09 대금 수령으로 적혀 있어 분양권 양도일 무렵 보유 중인 것으로 others에 넣음. 재개발·재건축 입주자 지위가 아니어서 entitlement는 null. -/
def «95누17007-1» : Facts := { citation := { lawBefore := some 4281, decreeBefore := some 13194 }, transfer := some 19900731, subjectIsHouse := false, others := [{ acquired := some 19870515 }], residenceArea := true }

/-- 95누14039-1 (선고 19961025). 원고 부부 1983-09-05 미국 이민, 1984-06-29 대금청산·취득, 아들들이 거주하다 1985-06·1985-12 이민, 1994-01-05 양도. 대법원은 취득 당시(1985-12까지)는 거주자였다고 보고, 양도 시 비거주자라도 비과세하는 관행(기본통칙 1-2-39…5)의 존부를 심리하라며 파기환송. 비과세 여부 방향 미정. 종전 아파트는 이 사건 아파트 취득 직전 매각(날짜 없음)되어 held=false. 원고 세대의 거주기간은 판결문상 특정되지 않음(아들들 거주만 언급). 해외이주에 따른 기간 예외 해당 여부도 판단 없음(기본값). -/
def «95누14039-1» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 14467 }, transfer := some 19940105, subjectAcquired := some 19840629, others := [{ held := some false }], holdingMonths := some 114, residenceArea := true }

/-- 96누9935-1 (선고 19961025). 제2주택 대금청산(취득) 1993-09-16, 이 사건 주택 대금청산(양도) 1993-10-13으로 양도 당시 일시적 2주택. 제2주택으로 주거이전하지 않아 비과세 불가. 원고는 이 사건 주택에 전혀 거주하지 않음(원심 인정). 대법원은 부득이한 사유가 있으면 거주 사실을 묻지 않는다고 하면서도 그 사유 존부는 판단하지 않아 period_exception은 기본값. 매매계약일은 날짜 없음. -/
def «96누9935-1» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 14467 }, transfer := some 19931013, others := [{ acquired := some 19930916 }], residenceMonths := some 0, residenceArea := true, special := .temporaryTwo { newAcquired := 19930916, movedIn := some false } }

/-- 96누11440-1 (선고 19961122). 거주기간은 '2년 남짓'이라고만 나와 최솟값 24로 적음. 양도일·취득일은 판결문에 없음. 이혼 위자료 지급을 위한 양도는 시행규칙 6조 4항 1호의 부득이한 사유에 해당하지 않아 3년 거주요건 미충족으로 과세. -/
def «96누11440-1» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 14467 }, residenceMonths := some 24, residenceArea := true }

/-- 97누19199-1 (선고 19980313). 건물 235.04㎡ 중 주택 약 39평·그 외 약 32평이라 전부가 1세대1주택 비과세 요건을 갖추었으나, 건물을 세로로 반분해 주거 부분 중 117.52㎡와 토지 330.58㎡를 분할양도했고 남은 부분에 주택이 있어 구 시행규칙(총리령 제505호로 전문 개정되기 전) 제6조 제2항 후단(1주택을 분할양도하면 먼저 양도하는 부분은 1세대1주택으로 보지 않음)에 따라 과세. 과세 사유가 이 분할양도 규정뿐이어서 다른 필드로는 드러나지 않음(special은 납세자에게 유리한 특례가 아니라 none으로 둠). transfer는 판결이 '양도하였다'고 한 1995-01-27(대금청산일 별도 언급 없음). 보유·거주기간과 취득일은 판결에 없음. residence_area는 판결이 인용한 구 시행령 제15조 제1항(3년 이상 거주)에 따름. -/
def «97누19199-1» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 14467 }, transfer := some 19950127, residenceArea := true }

/-- 2004누662-1 (선고 20040827). 배우자는 그 사실만으로 1세대를 구성하므로 원고는 남편 사망 전 이미 1세대 3주택이었고, 1세대1주택이 상속으로 2주택이 된 경우가 아니어서 제155조 제2항 특례 불해당. expect는 이 쟁점(상속주택 특례)만의 결론이며, 판결의 최종 결론은 쟁점 2(귀농주택 특례)로 비과세·처분 취소. 필드 메모: subject_acquired·holding_months는 같은 세대인 남편의 ①주택 취득일(1993-04-27)부터 양도일(2002-02-04)까지로 적음(원고의 상속 취득일은 1999-08-14, 혼인일 1999-03-22; 법원은 취득시기·보유기간을 따로 판단하지 않았고 '귀농 전부터 보유'라고만 함). others: ②주택(아산 농촌주택, 남편 1995-09-11 취득, 원고 1999-08-14 상속, 보유 중), ③주택(원고 1999-03-12 취득, 2002-01-03 양도로 held=false). 거주기간 요건은 판결에 언급이 없어 residence_area=false(양도 주택은 서울 목동, 2002년 양도). 판결은 '구 소득세법시행령'이라고만 하고 개정 번호 표기 없음(별지 관계법령 미수록). -/
def «2004누662-1» : Facts := { transfer := some 20020204, subjectAcquired := some 19930427, others := [{ acquired := some 19950911 }, { acquired := some 19990312, held := some false }], holdingMonths := some 105, special := .other false }

/-- 2004누662-2 (선고 20040827). ③주택은 귀농 후 취득한 일반주택이고 양도 당시 1세대 3주택이어서 제7항이 적용되지 않는 과세대상 양도였고(양도차익이 없어 세액 없음) 비과세 혜택을 받은 바 없으므로, 그 뒤 ①주택 양도는 농촌주택과 일반주택 각 1개를 가진 1세대의 일반주택 양도로서 제7항에 따라 비과세. 피고 항소 기각. 필드 메모: subject_acquired·holding_months는 같은 세대인 남편의 ①주택 취득일(1993-04-27)부터 양도일(2002-02-04)까지로 적음(원고의 상속 취득일은 1999-08-14, 혼인일 1999-03-22; 법원은 취득시기·보유기간을 따로 판단하지 않았고 '귀농 전부터 보유'라고만 함). others: ②주택(아산 농촌주택, 남편 1995-09-11 취득, 원고 1999-08-14 상속, 보유 중), ③주택(원고 1999-03-12 취득, 2002-01-03 양도로 held=false). 거주기간 요건은 판결에 언급이 없어 residence_area=false(양도 주택은 서울 목동, 2002년 양도). 판결은 '구 소득세법시행령'이라고만 하고 개정 번호 표기 없음(별지 관계법령 미수록). -/
def «2004누662-2» : Facts := { transfer := some 20020204, subjectAcquired := some 19930427, others := [{ acquired := some 19950911 }, { acquired := some 19990312, held := some false }], holdingMonths := some 105, special := .rural true false }

/-- 2024누20314-1 (선고 20240830). ㉡주택(2017-04-20 등기, 2019-04-26 배우자에게 1/2 증여) 양도. ㉢주택 취득(2019-04-19) 당시 ㉠·㉡ 2주택 보유였으므로 one_house_before=false. ㉠주택은 2021-01-13 이전등기로 처분(held=false). 법원은 3주택-1주택=2주택은 일시적 2주택 특례 대상이 아니라고 보았고, 가정적으로 유추하더라도 보유기간 기산일은 ㉠주택 처분 시점(그 기준으로는 약 10개월)이라고 판시. holding_months 55는 취득등기일~양도등기일의 단순 계산. 양도일·취득일은 법원이 따로 확정하지 않아 소유권이전등기일을 적음. 조정대상지역 여부는 판결문에 없음. -/
def «2024누20314-1» : Facts := { citation := { decreeBefore := some 32654 }, transfer := some 20211126, subjectAcquired := some 20170420, others := [{ acquired := some 20190419 }, { acquired := some 20151207, held := some false }], holdingMonths := some 55, special := .temporaryTwo { newAcquired := 20190419, oneHouseBefore := false } }

/-- 90구6905-1 (선고 19901123). 양도 자산은 재개발 아파트 분양권(1988-02-22 관리처분계획에 따라 분양, 분양처분 고시 1988-09-13). 무허가건물은 1983-03-29부터 소유·거주, 1986-07-30 사업시행인가 고시 후 1986-10-30 이사(거주 43개월), 대지는 1987-02-28 서울시로부터 매수. 법원은 건물 5년 이상·대지 1년 이상 소유, 재개발로 거주하지 못한 것은 시행령 15조 1항 3호의 부득이한 사유라고 판단. subject_acquired·holding_months는 무허가건물 기준(1983-03-29~1988-05-02). 관리처분계획 인가일은 판결문에 없음. -/
def «90구6905-1» : Facts := { citation := { lawBefore := some 4019, decreeBefore := some 12509 }, transfer := some 19880502, entitlement := some { baseMet := some true }, subjectAcquired := some 19830329, holdingMonths := some 61, residenceMonths := some 43, residenceArea := true, periodException := true }

/-- 90구18076-1 (선고 19910530). 종전 주택(중화동) 1978-10-15 취득·거주, 우성연립 1988-06-25 취득, 종전 주택 1989-04-30 잔대금 수령(양도). 같은 날 처 명의 신동아아파트(1989-04-01 계약) 잔대금을 종전 주택 잔대금으로 지급. 법원은 같은 날이라도 실제 선후에 따라야 하고 양도 당시에는 아파트를 아직 취득하지 않았다고 판단 → others 두 번째 항목은 held=false로 적음(양도 직후 같은 날 취득). 거주기간은 판결문에 수치 없음. 구법 표기 없음. -/
def «90구18076-1» : Facts := { transfer := some 19890430, subjectAcquired := some 19781015, others := [{ acquired := some 19880625 }, { acquired := some 19890430, held := some false }], holdingMonths := some 126, residenceArea := true, special := .temporaryTwo { newAcquired := 19880625 } }

/-- 92구27821-1 (선고 19930519). 쟁점 부분은 제2건물 부지인 (주소 2) 대지 331㎡. 법원은 제2건물이 본건물(제1건물)과 하나의 주거생활단위를 이루는 부대시설로서 하나의 주거용 건물의 일부이고 그 부지는 1세대1주택 부수토지라고 판단. 제2건물을 별도 주택으로 보지 않았으므로 others는 비움. 양도일은 서울특별시 앞 협의취득 원인 소유권이전등기일(1990-12-08)을 적음(대금청산일 불명). 취득은 '1977.1.1.경부터 소유'. 제2건물은 1985-06경 신축. 협의취득에 따른 기간 특례 판단은 없음. 거주기간 수치 없음. 부수토지 면적 한도는 다투어지지 않음. -/
def «92구27821-1» : Facts := { transfer := some 19901208, subjectAcquired := some 19770101, holdingMonths := some 167, residenceArea := true }

/-- 94구20398-1 (선고 19950216). 아파트 1985-03-08 취득, 1985-03-13~1986-10-30 거주(1년 7개월여), 1989-01-05 매도·1989-02-10 등기로 양도. 상속주택 1987-01-20 상속, 1987-11-29 잔금 수령으로 양도(등기 1987-12-08, held=false; 시행령 15조 6항으로 1세대1주택 양도 간주). 신주택 1987-10-05 매수, 1987-11-29 잔금 지급으로 취득(전입신고 1987-11-27). 법원은 상속주택 양도와 '동시에' 신주택을 취득했다고 보아 one_house_before=true로 적음. 1988-08-25 개정 시행령·시행규칙 부칙 경과규정에 따라 개정 전 규정(거주 1년, 대체취득 2년; 경과기한 1989-02-25) 적용. 피고의 '양도 시까지 계속 거주하다 이전해야 한다'는 주장 배척(moved_in=true). 법률 표기는 참조조문의 제4803호(본문에는 '제4019호로 개정되기 전의 것이나 개정 후나 내용 같다'는 표기도 있음). -/
def «94구20398-1» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 12509 }, transfer := some 19890210, subjectAcquired := some 19850308, others := [{ acquired := some 19871129 }, { acquired := some 19870120, held := some false }], holdingMonths := some 47, residenceMonths := some 19, residenceArea := true, special := .temporaryTwo { newAcquired := 19871129, newContract := some 19871005, movedIn := some true } }

/-- 96구25427-1 (선고 19970212). 토지·1층 1977-05-02 매입, 2층 1977-08 증축, 3층 1988년 증축, 1989-06-02 양도(등기 1989-06-15). 피고는 1층 일부 29.88㎡와 2층 133.42㎡만 주택으로 인정. 법원은 실제 구조·사용형태로 판정하여 3층 중 49.33㎡도 주택으로 사용되었다고 보아 주택 212.63㎡가 주택 외 면적보다 크므로 시행령 15조 3항 본문에 따라 전체를 주택으로 판단(쟁점 부분=주택 외로 과세된 부분, subject_is_house=true). 1977년부터 가족과 거주했으나 거주기간은 다투어지지 않아 null. -/
def «96구25427-1» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 14083 }, transfer := some 19890602, subjectAcquired := some 19770502, holdingMonths := some 145, residenceArea := true }

/-- 2007누12851-2 (선고 20071204). 원고: 1주택(강동구 아파트) 1999-09-30 취득·2002-11-27 양도, 2주택(용인) 2002-08-22 취득. 2002-10-19 혼인. 배우자: 3주택(광주시) 2000-09-15 취득·2003-03-06 양도, 4주택(용인) 2001-12-27 취득. 법원은 155조 1항의 일시적 2주택 보유자도 5항의 '1주택을 보유하는 자'에 포함된다고 보아 혼인 당시 각자 1주택 보유자(each_had_one=true)로 판단하고, 원고가 배우자보다 먼저, 2주택 취득일부터 1년 내에 양도했으므로 비과세라고 판단. 개정 전 시행령·부칙 3조에 따라 보유기간 3년만 요건으로 설시(거주요건 미적용으로 보아 residence_area=false). others는 양도일 현재 세대 보유 3채(2·3·4주택). -/
def «2007누12851-2» : Facts := { citation := { lawBefore := some 6781, decreeBefore := some 17751 }, transfer := some 20021127, subjectAcquired := some 19990930, others := [{ acquired := some 20020822 }, { acquired := some 20000915 }, { acquired := some 20011227 }], holdingMonths := some 37, special := .marriage 20021019 true }

/-- 2008누20743-2 (선고 20090609). 항소심은 처분 경위를 제1심(서울행정법원 2006구단9439) 기재대로 인용하였고, 날짜는 그 인용 사실에 따름. 제1주택(서울 서초구, 2001-08-04 매수)이 임의경매로 2005-12-13 매각됨(대금납부일은 판결문에 없어 매각일을 양도일로 적음). 제2주택 2003-06-04 취득 후 1년 내 양도하지 못했고 처분금지가처분(2004-02-26)은 경매신청과 같이 볼 수 없다고 하여 특례 부정. others 둘째는 2005-02-04 혼인한 배우자의 제3주택(취득일 미기재). 실제 다툼은 1세대 3주택 중과세율(60%) 적용에 대한 감액경정거부. 원고 거주 여부·기간은 판결문에 없음. residence_area는 지침의 2002~2011 서울 기준으로 true(판결은 거주요건을 논하지 않음). -/
def «2008누20743-2» : Facts := { citation := { decreeBefore := some 21301 }, transfer := some 20051213, subjectAcquired := some 20010804, others := [{ acquired := some 20030604 }, {}], holdingMonths := some 52, residenceArea := true, special := .temporaryTwo { newAcquired := 20030604 } }

/-- 2008누20743-3 (선고 20090609). 항소심은 처분 경위를 제1심(서울행정법원 2006구단9439) 기재대로 인용하였고, 날짜는 그 인용 사실에 따름. 원고는 제1·제2주택 2채 보유 상태에서 제3주택을 가진 배우자와 2005-02-04 혼인·합가. 155조 5항은 1주택자끼리의 혼인만 규정하고 2주택자의 혼인에는 특례가 없으며 이는 위헌이 아니라고 판단. 양도일은 경매 매각일로 적음. residence_area는 지침의 2002~2011 서울 기준으로 true. 법원은 방론으로 2주택자가 된 때부터 1년이 지나 양도하여 155조 1항 예외에도 해당하지 않는다고 덧붙임. -/
def «2008누20743-3» : Facts := { citation := { decreeBefore := some 21301 }, transfer := some 20051213, subjectAcquired := some 20010804, others := [{ acquired := some 20030604 }, {}], holdingMonths := some 52, residenceArea := true, special := .marriage 20050204 false }

/-- 2006구단968-1 (선고 20061002). 양도 주택은 분당 양지마을아파트(2002-09-24 취득, 2005-03-15 양도, 보유 약 2년 6개월). 다른 주택은 1987-11-26 취득한 재건축아파트를 조합에 출자하고 받은 신축아파트(사업계획승인 2000-09-06, 준공인가 2004-09-30을 취득일로 적음). 법원은 신축아파트를 기존 주택과 별개의 주택 취득으로 볼 수 없어 '1주택 세대가 다른 주택을 취득하여 일시적 2주택이 된 경우'가 아니라고 판단. 보유기간 특례(시행규칙 71조 2항 4호) 주장은 판단하지 않음(period_exception 기본값). 까치마을아파트(1995-10-31 취득)는 2002-07-15 양도하여 held=false. high_value는 양도가액 6억 4,500만 원이고 원고가 6억 원 초과분만 신고하였다는 기재에 따른 것으로 법원의 명시적 고가주택 판단은 없음. one_house_before는 기본값. 거주기간은 '거주하다가'로만 나와 null. residence_area는 지침의 2002~2011 분당 기준. -/
def «2006구단968-1» : Facts := { citation := { decreeBefore := some 19254 }, transfer := some 20050315, subjectAcquired := some 20020924, others := [{ acquired := some 20040930 }, { acquired := some 19951031, held := some false }], holdingMonths := some 29, residenceArea := true, highValue := true, special := .temporaryTwo { newAcquired := 20040930, rebuildOfOwn := true } }

/-- 2006구단9439-1 (선고 20080627). 제1주택(서울 서초구, 2001-08-04 매수)이 임의경매로 2005-12-13 매각됨(대금납부일은 판결문에 없어 매각일을 양도일로 적음). 제2주택 2003-06-04 취득 후 1년 내 양도하지 못했고 처분금지가처분(2004-02-26)은 경매신청과 같이 볼 수 없다고 하여 특례 부정. others 둘째는 2005-02-04 혼인한 배우자의 제3주택(취득일 미기재). 실제 다툼은 1세대 3주택 중과세율(60%) 적용에 대한 감액경정거부. 원고 거주 여부·기간은 판결문에 없음. residence_area는 지침의 2002~2011 서울 기준으로 true(판결은 거주요건을 논하지 않음). 판결은 시행령에 '구' 표기를 하지 않음(시행규칙만 2005. 12. 31. 재정경제부령 제476호 개정 전). -/
def «2006구단9439-1» : Facts := { transfer := some 20051213, subjectAcquired := some 20010804, others := [{ acquired := some 20030604 }, {}], holdingMonths := some 52, residenceArea := true, special := .temporaryTwo { newAcquired := 20030604 } }

/-- 2006구단9439-2 (선고 20080627). 원고는 제1·제2주택 2채 보유 상태에서 제3주택을 가진 배우자와 2005-02-04 혼인·합가. 155조 5항은 1주택자끼리의 혼인만 규정하고 2주택자의 혼인에는 특례가 없으며 이는 위헌이 아니라고 판단. 양도일은 경매 매각일로 적음. residence_area는 지침의 2002~2011 서울 기준으로 true. -/
def «2006구단9439-2» : Facts := { transfer := some 20051213, subjectAcquired := some 20010804, others := [{ acquired := some 20030604 }, {}], holdingMonths := some 52, residenceArea := true, special := .marriage 20050204 false }

/-- 2008구단7062-1 (선고 20081110). 처가 2002-09-16 취득한 아파트가 2006-01-25 관리처분계획 인가되어 조합원입주권이 됨(입주권 취득일은 판결 표현대로 인가일로 기재). 법률 제7837호로 신설된 소득세법 제89조 제2항과 부칙 제12조 제1항에 따라 주택으로 간주되어 비과세 불가. 원고가 주장한 대통령령 제18850호 개정 전 시행령 제155조 제16항은 입주권 양도에 관한 규정이라 적용 없다고 판단(법원이 적용한 구법 표기는 없음). 양도일은 판결의 '2006. 12. 11. 양도'. 원고는 취득 후 거주하였으나 기간 미기재. 서울 관악구 소재. -/
def «2008구단7062-1» : Facts := { transfer := some 20061211, subjectAcquired := some 19991218, others := [{ kind := .entitlement, approval := some 20060125, acquired := some 20060125 }], holdingMonths := some 83, residenceArea := true, special := .other false }

/-- 2009구단16551-1 (선고 20100609). 자양동 아파트(2007-08-29 취득) 외에 임대아파트 5채(2006-09-08부터 2006-11-10까지 취득, 첫 채 외 개별 취득일 미기재라 '2006')를 양도 당시 소유. 임대아파트를 주택 수에서 제외할 법적 근거가 없어 특례 불해당. one_house_before=false는 신규주택 취득 당시 이미 임대아파트들을 보유한 사실에 따른 기재(법원은 양도 당시 보유를 근거로 판단). 서울 동대문구 소재, 거주기간 미기재. -/
def «2009구단16551-1» : Facts := { citation := { decreeBefore := some 20720 }, transfer := some 20071220, subjectAcquired := some 20020326, others := [{ acquired := some 20070829 }, { acquired := some 20060908 }, { acquired := some 20060101 }, { acquired := some 20060101 }, { acquired := some 20060101 }, { acquired := some 20060101 }], holdingMonths := some 68, residenceArea := true, special := .temporaryTwo { newAcquired := 20070829, oneHouseBefore := false } }

/-- 2014구단4217-1 (선고 20140515). 1세대1주택 비과세 적용 자체는 피고도 인정(과세전적부심사 결과). 쟁점은 공부상 1층 상가·2층 주택인 건물을 전부 주택으로 볼지이고, 주택 부분 실제 면적이 주택 외 부분보다 크다는 점을 피고가 자인하여 전체를 주택으로 봄. 양도가액 16억 원으로 고가주택 기준 9억 원 초과분 과세. 처분 취소. 서울 관악구 소재, 거주기간 미기재(residence_area는 지침의 2002~2011년 서울 기준에 따른 기재이며 판결은 거주요건을 언급하지 않음). -/
def «2014구단4217-1» : Facts := { transfer := some 20110221, subjectAcquired := some 19880928, holdingMonths := some 268, residenceArea := true, highValue := true }

/-- 2014구단55505-1 (선고 20150724). 2008-01-11 협의이혼, 2009-01-02 재혼인신고. 위장이혼으로 실제 혼인관계가 지속되어 원고와 전 배우자를 1세대로 봄. 전 배우자 소유 아파트 8채(관악구 아파트 1채 외 7채: 분양권 2006-12-28 취득·2008-05-07 보존등기한 아파트 1채와 2008-06경 취득한 부산 임대주택 7채로 읽음; 첫 채 취득일은 보존등기일로 기재)를 others에 기재. 구법 표기는 중과세율 조항(법 제104조, 시행령 제167조의3)에 붙은 것이고, 시행령 번호는 판결문에 '제210682호'로 적혀 있어 그대로 옮김(제21068호의 오기로 보임). 이 사건 부동산은 서울특별시에 협의취득으로 양도되었으나 보유·거주기간 특례에 관한 판단은 없음. 서울 종로구 소재, 거주기간 미기재. -/
def «2014구단55505-1» : Facts := { citation := { lawBefore := some 9270, decreeBefore := some 210682 }, transfer := some 20080908, household := false, subjectAcquired := some 20030521, others := [{ acquired := some 20080507 }, { acquired := some 20080601 }, { acquired := some 20080601 }, { acquired := some 20080601 }, { acquired := some 20080601 }, { acquired := some 20080601 }, { acquired := some 20080601 }, { acquired := some 20080601 }], holdingMonths := some 63, residenceArea := true }

/-- 2024구단60339-1 (선고 20241220). 종전 주택(1999. 12. 27. 매수, 12. 29. 등기)을 2020. 9. 3. 매도계약, 2020. 12. 23. 잔금·등기. 신규 주택(원고·배우자 각 1/2)은 2020. 9. 7. 계약, 2020. 11. 2. 잔금·등기로 약 52일간 2주택. 신규 주택 기존 임대차는 2021. 10. 9.까지였으나 임차인과 약정으로 2022. 6. 7. 명도받아 같은 날 전입. 법원은 임대차 종료일을 2022. 6. 7.로 해석하여 전입요건 충족, 비과세로 보아 처분 전부 취소. 취득일은 판결문 표의 소유일자(등기일) 기준. 거주기간은 소유 후 전입신고 내역(1999-12-29~2004-02-13)으로 어림한 것(취득 전 1993. 11. 18.부터 거주). 거주요건은 쟁점 아님. 양도가액 14억 5,000만 원이나 고가주택 여부에 관한 법원 판단은 없어 high_value는 기본값. 신규 주택은 양도일 당시 임차인이 거주. -/
def «2024구단60339-1» : Facts := { citation := { lawBefore := some 18578, decreeBefore := some 31380 }, transfer := some 20201223, subjectAcquired := some 19991229, others := [{ acquired := some 20201102 }], holdingMonths := some 251, residenceMonths := some 49, special := .temporaryTwo { newAcquired := 20201102, bothAdjusted := true, newContract := some 20200907, movedIn := some true } }

/-- 2021구단7055-1 (선고 20221026). 배우자 2013. 2. 23. 사망. 원고는 양도주택(배우자가 2008. 9. 19. 원고 명의로 취득, 법원은 실질적으로 피상속인 소유였다가 상속받은 주택으로 봄)을 2019. 11. 15. 양도. 공동상속주택(원고 1/2, 아들 1/2, 아들 거주)은 보유 중. 법원은 상속개시 당시 상속인과 피상속인이 동일세대이면 제155조 제2항·제3항 특례가 적용되지 않는다고 보아 과세 적법. 취득일·보유기간은 법원이 상속주택으로 본 데 따라 상속개시일 기준으로 적은 것(명의상 취득일은 2008-09-19, 그 기준이면 133개월). others 둘째는 2014. 6. 30. 이미 양도한 상속주택(○○동 주택). 구 시행령의 개정 호수 표기는 본문에 없음(별지 생략). 판결문에 세대 구성 다툼은 없음. -/
def «2021구단7055-1» : Facts := { transfer := some 20191115, subjectAcquired := some 20130223, others := [{ acquired := some 20130223 }, { acquired := some 20130223, held := some false }], holdingMonths := some 80, special := .other false }

theorem «91누5938-1_fail» : calibrated «91누5938-1» ≠ taxable := by decide
theorem «91누5693-1_fail» : calibrated «91누5693-1» ≠ taxable := by decide
theorem «91누9817-1_ok» : calibrated «91누9817-1» = exempt := by decide
theorem «91누12523-1_fail» : calibrated «91누12523-1» ≠ taxable := by decide
theorem «92누886-1_ok» : calibrated «92누886-1» = taxable := by decide
theorem «92누1889-1_fail» : calibrated «92누1889-1» ≠ undetermined := by decide
theorem «92누5713-1_ok» : calibrated «92누5713-1» = exempt := by decide
theorem «92누5713-2_fail» : calibrated «92누5713-2» ≠ undetermined := by decide
theorem «92누8439-1_ok» : calibrated «92누8439-1» = taxable := by decide
theorem «92누8781-1_fail» : calibrated «92누8781-1» ≠ undetermined := by decide
theorem «90누10346-1_ok» : calibrated «90누10346-1» = exempt := by decide
theorem «93누562-1_ok» : calibrated «93누562-1» = exempt := by decide
theorem «93누3011-1_ok» : calibrated «93누3011-1» = exempt := by decide
theorem «92누14601-1_ok» : calibrated «92누14601-1» = taxable := by decide
theorem «92누16546-1_ok» : calibrated «92누16546-1» = undetermined := by decide
theorem «93누10163-1_ok» : calibrated «93누10163-1» = exempt := by decide
theorem «93누3202-1_ok» : calibrated «93누3202-1» = exempt := by decide
theorem «93누12718-1_ok» : calibrated «93누12718-1» = exempt := by decide
theorem «93누5772-1_ok» : calibrated «93누5772-1» = exempt := by decide
theorem «92누18191-1_ok» : calibrated «92누18191-1» = taxable := by decide
theorem «93누11425-1_ok» : calibrated «93누11425-1» = taxable := by decide
theorem «93누11425-2_fail» : calibrated «93누11425-2» ≠ undetermined := by decide
theorem «93누13841-1_fail» : calibrated «93누13841-1» ≠ undetermined := by decide
theorem «93누17324-1_fail» : calibrated «93누17324-1» ≠ exempt := by decide
theorem «93누20764-1_ok» : calibrated «93누20764-1» = exempt := by decide
theorem «94누4820-1_ok» : calibrated «94누4820-1» = taxable := by decide
theorem «94누7911-1_fail» : calibrated «94누7911-1» ≠ taxable := by decide
theorem «94누15165-1_fail» : calibrated «94누15165-1» ≠ taxable := by decide
theorem «94누15530-1_ok» : calibrated «94누15530-1» = exempt := by decide
theorem «95누7383-1_ok» : calibrated «95누7383-1» = taxable := by decide
theorem «95누10723-1_fail» : calibrated «95누10723-1» ≠ taxable := by decide
theorem «95누4599-2_ok» : calibrated «95누4599-2» = taxable := by decide
theorem «95누17007-1_ok» : calibrated «95누17007-1» = taxable := by decide
theorem «95누14039-1_fail» : calibrated «95누14039-1» ≠ undetermined := by decide
theorem «96누9935-1_ok» : calibrated «96누9935-1» = taxable := by decide
theorem «96누11440-1_ok» : calibrated «96누11440-1» = taxable := by decide
theorem «97누19199-1_fail» : calibrated «97누19199-1» ≠ taxable := by decide
theorem «2004누662-1_ok» : calibrated «2004누662-1» = taxable := by decide
theorem «2004누662-2_ok» : calibrated «2004누662-2» = exempt := by decide
theorem «2024누20314-1_ok» : calibrated «2024누20314-1» = taxable := by decide
theorem «90구6905-1_ok» : calibrated «90구6905-1» = exempt := by decide
theorem «90구18076-1_ok» : calibrated «90구18076-1» = exempt := by decide
theorem «92구27821-1_ok» : calibrated «92구27821-1» = exempt := by decide
theorem «94구20398-1_fail» : calibrated «94구20398-1» ≠ exempt := by decide
theorem «96구25427-1_ok» : calibrated «96구25427-1» = exempt := by decide
theorem «2007누12851-2_fail» : calibrated «2007누12851-2» ≠ exempt := by decide
theorem «2008누20743-2_ok» : calibrated «2008누20743-2» = taxable := by decide
theorem «2008누20743-3_ok» : calibrated «2008누20743-3» = taxable := by decide
theorem «2006구단968-1_ok» : calibrated «2006구단968-1» = taxable := by decide
theorem «2006구단9439-1_ok» : calibrated «2006구단9439-1» = taxable := by decide
theorem «2006구단9439-2_ok» : calibrated «2006구단9439-2» = taxable := by decide
theorem «2008구단7062-1_ok» : calibrated «2008구단7062-1» = taxable := by decide
theorem «2009구단16551-1_ok» : calibrated «2009구단16551-1» = taxable := by decide
theorem «2014구단4217-1_ok» : calibrated «2014구단4217-1» = excessOnly := by decide
theorem «2014구단55505-1_ok» : calibrated «2014구단55505-1» = taxable := by decide
theorem «2024구단60339-1_ok» : calibrated «2024구단60339-1» = exempt := by decide
theorem «2021구단7055-1_ok» : calibrated «2021구단7055-1» = taxable := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «91누5938-1_literal_fails» : literal «91누5938-1» ≠ taxable := by decide
theorem «91누5693-1_literal_fails» : literal «91누5693-1» ≠ taxable := by decide
theorem «91누9817-1_literal» : literal «91누9817-1» = exempt := by decide
theorem «91누12523-1_literal_fails» : literal «91누12523-1» ≠ taxable := by decide
theorem «92누886-1_literal» : literal «92누886-1» = taxable := by decide
theorem «92누1889-1_literal_fails» : literal «92누1889-1» ≠ undetermined := by decide
theorem «92누5713-1_literal» : literal «92누5713-1» = exempt := by decide
theorem «92누5713-2_literal_fails» : literal «92누5713-2» ≠ undetermined := by decide
theorem «92누8439-1_literal» : literal «92누8439-1» = taxable := by decide
theorem «92누8781-1_literal_fails» : literal «92누8781-1» ≠ undetermined := by decide
theorem «90누10346-1_literal» : literal «90누10346-1» = exempt := by decide
theorem «93누562-1_literal» : literal «93누562-1» = exempt := by decide
theorem «93누3011-1_literal» : literal «93누3011-1» = exempt := by decide
theorem «92누14601-1_literal» : literal «92누14601-1» = taxable := by decide
theorem «92누16546-1_literal» : literal «92누16546-1» = undetermined := by decide
theorem «93누10163-1_literal» : literal «93누10163-1» = exempt := by decide
theorem «93누3202-1_literal» : literal «93누3202-1» = exempt := by decide
theorem «93누12718-1_literal» : literal «93누12718-1» = exempt := by decide
theorem «93누5772-1_literal» : literal «93누5772-1» = exempt := by decide
theorem «92누18191-1_literal» : literal «92누18191-1» = taxable := by decide
theorem «93누11425-1_literal» : literal «93누11425-1» = taxable := by decide
theorem «93누11425-2_literal_fails» : literal «93누11425-2» ≠ undetermined := by decide
theorem «93누13841-1_literal_fails» : literal «93누13841-1» ≠ undetermined := by decide
theorem «93누17324-1_literal_fails» : literal «93누17324-1» ≠ exempt := by decide
theorem «93누20764-1_literal» : literal «93누20764-1» = exempt := by decide
theorem «94누4820-1_literal» : literal «94누4820-1» = taxable := by decide
theorem «94누7911-1_literal_fails» : literal «94누7911-1» ≠ taxable := by decide
theorem «94누15165-1_literal_fails» : literal «94누15165-1» ≠ taxable := by decide
theorem «94누15530-1_literal» : literal «94누15530-1» = exempt := by decide
theorem «95누7383-1_literal» : literal «95누7383-1» = taxable := by decide
theorem «95누10723-1_literal_fails» : literal «95누10723-1» ≠ taxable := by decide
theorem «95누4599-2_literal» : literal «95누4599-2» = taxable := by decide
theorem «95누17007-1_literal» : literal «95누17007-1» = taxable := by decide
theorem «95누14039-1_literal_fails» : literal «95누14039-1» ≠ undetermined := by decide
theorem «96누9935-1_literal» : literal «96누9935-1» = taxable := by decide
theorem «96누11440-1_literal» : literal «96누11440-1» = taxable := by decide
theorem «97누19199-1_literal_fails» : literal «97누19199-1» ≠ taxable := by decide
theorem «2004누662-1_literal» : literal «2004누662-1» = taxable := by decide
theorem «2004누662-2_literal_fails» : literal «2004누662-2» ≠ exempt := by decide
theorem «2024누20314-1_literal» : literal «2024누20314-1» = taxable := by decide
theorem «90구6905-1_literal» : literal «90구6905-1» = exempt := by decide
theorem «90구18076-1_literal» : literal «90구18076-1» = exempt := by decide
theorem «92구27821-1_literal» : literal «92구27821-1» = exempt := by decide
theorem «94구20398-1_literal_fails» : literal «94구20398-1» ≠ exempt := by decide
theorem «96구25427-1_literal» : literal «96구25427-1» = exempt := by decide
theorem «2007누12851-2_literal_fails» : literal «2007누12851-2» ≠ exempt := by decide
theorem «2008누20743-2_literal» : literal «2008누20743-2» = taxable := by decide
theorem «2008누20743-3_literal» : literal «2008누20743-3» = taxable := by decide
theorem «2006구단968-1_literal» : literal «2006구단968-1» = taxable := by decide
theorem «2006구단9439-1_literal» : literal «2006구단9439-1» = taxable := by decide
theorem «2006구단9439-2_literal» : literal «2006구단9439-2» = taxable := by decide
theorem «2008구단7062-1_literal» : literal «2008구단7062-1» = taxable := by decide
theorem «2009구단16551-1_literal» : literal «2009구단16551-1» = taxable := by decide
theorem «2014구단4217-1_literal» : literal «2014구단4217-1» = excessOnly := by decide
theorem «2014구단55505-1_literal» : literal «2014구단55505-1» = taxable := by decide
theorem «2024구단60339-1_literal» : literal «2024구단60339-1» = exempt := by decide
theorem «2021구단7055-1_literal» : literal «2021구단7055-1» = taxable := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("91누5938-1", «91누5938-1», taxable),
  ("91누5693-1", «91누5693-1», taxable),
  ("91누9817-1", «91누9817-1», exempt),
  ("91누12523-1", «91누12523-1», taxable),
  ("92누886-1", «92누886-1», taxable),
  ("92누1889-1", «92누1889-1», undetermined),
  ("92누5713-1", «92누5713-1», exempt),
  ("92누5713-2", «92누5713-2», undetermined),
  ("92누8439-1", «92누8439-1», taxable),
  ("92누8781-1", «92누8781-1», undetermined),
  ("90누10346-1", «90누10346-1», exempt),
  ("93누562-1", «93누562-1», exempt),
  ("93누3011-1", «93누3011-1», exempt),
  ("92누14601-1", «92누14601-1», taxable),
  ("92누16546-1", «92누16546-1», undetermined),
  ("93누10163-1", «93누10163-1», exempt),
  ("93누3202-1", «93누3202-1», exempt),
  ("93누12718-1", «93누12718-1», exempt),
  ("93누5772-1", «93누5772-1», exempt),
  ("92누18191-1", «92누18191-1», taxable),
  ("93누11425-1", «93누11425-1», taxable),
  ("93누11425-2", «93누11425-2», undetermined),
  ("93누13841-1", «93누13841-1», undetermined),
  ("93누17324-1", «93누17324-1», exempt),
  ("93누20764-1", «93누20764-1», exempt),
  ("94누4820-1", «94누4820-1», taxable),
  ("94누7911-1", «94누7911-1», taxable),
  ("94누15165-1", «94누15165-1», taxable),
  ("94누15530-1", «94누15530-1», exempt),
  ("95누7383-1", «95누7383-1», taxable),
  ("95누10723-1", «95누10723-1», taxable),
  ("95누4599-2", «95누4599-2», taxable),
  ("95누17007-1", «95누17007-1», taxable),
  ("95누14039-1", «95누14039-1», undetermined),
  ("96누9935-1", «96누9935-1», taxable),
  ("96누11440-1", «96누11440-1», taxable),
  ("97누19199-1", «97누19199-1», taxable),
  ("2004누662-1", «2004누662-1», taxable),
  ("2004누662-2", «2004누662-2», exempt),
  ("2024누20314-1", «2024누20314-1», taxable),
  ("90구6905-1", «90구6905-1», exempt),
  ("90구18076-1", «90구18076-1», exempt),
  ("92구27821-1", «92구27821-1», exempt),
  ("94구20398-1", «94구20398-1», exempt),
  ("96구25427-1", «96구25427-1», exempt),
  ("2007누12851-2", «2007누12851-2», exempt),
  ("2008누20743-2", «2008누20743-2», taxable),
  ("2008누20743-3", «2008누20743-3», taxable),
  ("2006구단968-1", «2006구단968-1», taxable),
  ("2006구단9439-1", «2006구단9439-1», taxable),
  ("2006구단9439-2", «2006구단9439-2», taxable),
  ("2008구단7062-1", «2008구단7062-1», taxable),
  ("2009구단16551-1", «2009구단16551-1», taxable),
  ("2014구단4217-1", «2014구단4217-1», excessOnly),
  ("2014구단55505-1", «2014구단55505-1», taxable),
  ("2024구단60339-1", «2024구단60339-1», exempt),
  ("2021구단7055-1", «2021구단7055-1», taxable)
]

end VJK.PIT.OneHouse.Holdout

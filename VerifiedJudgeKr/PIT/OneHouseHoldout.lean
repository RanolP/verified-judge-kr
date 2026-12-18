import VerifiedJudgeKr.PIT.OneHouse

/-!
# 1세대1주택 hold-out 판례 (1990년대 대법원·하급심, 규칙 고정 후)

`scripts/pit_onehouse/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.OneHouse.Holdout

open Verdict

/-- 95누6670-1 (선고 19951226). 해외근무로 거주 0년. 취득 전부터 세대 전원 퇴거를 예상했으므로 부득이한 사유 아님(파기환송). 양도일 미상. 거주요건(구 시행령 15조 3년)을 residenceArea로 적었다. -/
def «95누6670-1» : Facts := { residenceArea := true, residenceMonths := some 0, holdingException := false }

/-- 95누10112-1 (선고 19960409). 대지만 취득한 상태에서 근무상 주거이전은 부득이한 사유 아님(파기환송). 양도일·거주기간 미상. -/
def «95누10112-1» : Facts := { residenceArea := true, holdingException := false }

/-- 96누16391-1 (선고 19970408). 전근·배우자 복직으로 세대 전원 구리시 이전은 근무상 부득이한 사유(파기환송, 비과세 방향). 3년 미만 보유. -/
def «96누16391-1» : Facts := { transfer := some 19920423, subjectAcquired := some 19891119, holdingMonths := some 29, holdingException := true }

/-- 96누16254-1 (선고 19970425). 공용 부대시설 면적을 안분 산입하면 연면적 264㎡ 이상 고급주택이라 비과세 제외. -/
def «96누16254-1» : Facts := { highValue := true }

/-- 95누10150-1 (선고 19970516). 대금청산 전 등기 시 취득일은 등기접수일(1991. 10. 14.). 양도일까지 3년 미달. -/
def «95누10150-1» : Facts := { transfer := some 19921110, subjectAcquired := some 19911014, holdingMonths := some 12 }

/-- 96누12559-1 (선고 19970613). 거주하지 않던 중 장기해외연수 확정이라는 부득이한 사유가 새로 생기면 거주 여부를 묻지 않음(파기환송, 비과세 방향). -/
def «96누12559-1» : Facts := { transfer := some 19921229, subjectAcquired := some 19880929, holdingMonths := some 51, residenceArea := true, residenceMonths := some 0, holdingException := true }

/-- 97누3712-1 (선고 19970826). 실질상 공동주택인 겸용주택의 임대 2층은 '다른 목적의 건물'. 3층 거주부분 비과세는 다툼 없음(쟁점 부분만 과세). -/
def «97누3712-1» : Facts := { transfer := some 19930311, subjectAcquired := some 19880425, subjectIsHouse := false }

/-- 97누4746-1 (선고 19970826). 구 주택을 헐고 신축한 겸용주택에서 거주 면적이 더 작아 나머지 비율 대지는 과세(파기환송). 부분 과세: 거주부분 상응 대지는 비과세. -/
def «97누4746-1» : Facts := { transfer := some 19940702, subjectAcquired := some 19861222, holdingMonths := some 90, subjectIsHouse := false }

/-- 97누11171-1 (선고 19971010). 신축 다가구주택은 겸용주택이고 거주 2층이 나머지보다 작아 거주부분만 비과세. 부분 과세. 양도일은 추출값(매도계약일). -/
def «97누11171-1» : Facts := { transfer := some 19940316, subjectAcquired := some 19781109, subjectIsHouse := false }

/-- 97누7479-1 (선고 19971226). 세대원 전원 3년 거주 불요. 원고와 자녀 1인이 3년 이상 거주(파기환송, 비과세 방향). 취득일은 '1989. 6.'의 첫날. -/
def «97누7479-1» : Facts := { transfer := some 19920629, subjectAcquired := some 19890601, residenceArea := true, residenceMonths := some 37 }

/-- 97누16404-1 (선고 19971226). 일시적 2주택 판정에도 취득시기 의제(대금청산 전 등기 시 등기접수일) 적용. 다른 주택 취득일부터 1년 도과. -/
def «97누16404-1» : Facts := { transfer := some 19921022, subjectAcquired := some 19871217, others := [{ acquired := some 19910629 }], special := .temporaryTwo 19910629 19910629 }

/-- 97누13856-1 (선고 19980414). 환지된 부수토지는 권리·증평면적 모두 부수토지로 시행령 15조 9항 면적 한도 내 비과세(파기환송). 면적 한도는 모형에 없다. -/
def «97누13856-1» : Facts := { transfer := some 19901217, subjectAcquired := some 19781222, holdingMonths := some 143 }

/-- 97누19465-1 (선고 19980529). 별거·생계 별도인 배우자도 1세대 구성. 배우자 소유 아파트를 포함하면 2주택(파기환송). 주택 수는 판결 취지상 추론. -/
def «97누19465-1» : Facts := { others := [{}] }

/-- 97누13306-1 (선고 19980710). 공동상속주택(각 1/3) 소유자 판정 특례로 거주자인 모를 소유자로 봄. 원고는 상속 후 다른 주택 취득. 일시적 2주택 요건 불요. -/
def «97누13306-1» : Facts := { transfer := some 19941223, subjectAcquired := some 19840404, others := [{}] }

/-- 97누20816-1 (선고 19980710). 양도 당시 고급주택이 아니면 족하고 과거 고급주택이던 기간도 보유·거주기간에 산입(파기환송, 비과세 방향). 양도일 미상. -/
def «97누20816-1» : Facts := { highValue := false }

/-- 98두7404-1 (선고 19980714). 별개 세대이던 모가 상속받은 주택에 합가한 뒤 종전 주택 양도. 1세대가 상속으로 취득한 것이 아니어서 상속주택 특례 불적용. -/
def «98두7404-1» : Facts := { transfer := some 19930312, others := [{}] }

/-- 98두13508-1 (선고 19981208). 1976년 취득 단독주택을 헐고 다가구주택 신축(1996. 2. 6. 사용검사)은 별개 주택 취득이 아님. 1976년 취득일은 연도만 있어 1월 1일로 적었다. -/
def «98두13508-1» : Facts := { transfer := some 19960228, subjectAcquired := some 19891101, others := [{ acquired := some 19760101 }], special := .temporaryTwo 19960206 19760101 }

/-- 98두17463-1 (선고 19990223). 법률상 배우자가 있으면 부부관계가 파탄되어도 원고 단독으로 1세대를 구성할 수 없다. 추출의 single_household=false를 그대로 적었다. 주택 수 등 구체 사실은 판결문에 없음. -/
def «98두17463-1» : Facts := { household := false }

/-- 98두19155-1 (선고 19991112). 미등기 상태로 아들에게 증여한 주택은 등기 전까지 원고 소유. 양도 당시 2주택(파기환송, 과세 방향). -/
def «98두19155-1» : Facts := { transfer := some 19931105, others := [{}] }

/-- 98두3051-1 (선고 19991210). 재개발로 주택 철거 후 관리처분인가 전 잔존 부수토지와 조합원 지위 양도도 1세대1주택 및 부수토지로 간주. 보유 5년 이상. -/
def «98두3051-1» : Facts := { transfer := some 19950210, subjectAcquired := some 19880930, holdingMonths := some 76 }

/-- 2003구단8961-1 (선고 20040917). 나중에 취득한 주택(1999. 7. 14. 경매)을 철거·신축해도 별개 주택 취득이 아니어서 신축 사용검사일(2001. 1. 18.)로 기산할 수 없음(하급심, 청구기각). -/
def «2003구단8961-1» : Facts := { transfer := some 20021127, subjectAcquired := some 19900707, others := [{ acquired := some 19990714 }], special := .temporaryTwo 19990714 19990714 }

/-- 2004구단5945-1 (선고 20050422). 재건축 입주권 특례 판정시점은 사업계획승인일(2000. 9. 6.). 그날 현재 보유 1년 미달(하급심, 청구기각). -/
def «2004구단5945-1» : Facts := { transfer := some 20020214, subjectAcquired := some 19991009, holdingMonths := some 28, special := .reconstruction false 0 }

/-- 2004구단5945-2 (선고 20050422). 사업계획승인일은 최초 승인일이고 변경승인일이 아님(하급심, 청구기각). -/
def «2004구단5945-2» : Facts := { transfer := some 20020214, subjectAcquired := some 19991009, holdingMonths := some 28, special := .reconstruction false 0 }

/-- 2004구단5150-1 (선고 20051004). 사업계획승인(2003. 2. 8.)으로 재건축아파트는 분양권으로 변환되어 멸실 전이라도 주택 수 불산입(하급심, 처분 취소). 승인일을 entitlementApproval에 적었다(모형 필드는 관리처분 인가일). -/
def «2004구단5150-1» : Facts := { transfer := some 20030618, subjectAcquired := some 19980114, holdingMonths := some 65, others := [{ entitlementApproval := some 20030208 }] }

/-- 2006구단5703-1 (선고 20070628). 농장 내 주택은 주거기능이 유지되는 주택이고 별장으로 보기도 부족. 1세대 2주택(하급심, 청구기각; 항소심 2007누19630에서 취소). -/
def «2006구단5703-1» : Facts := { transfer := some 20041029, subjectAcquired := some 19830623, holdingMonths := some 256, others := [{}], highValue := true, residenceArea := true }

/-- 2005구합4436-1 (선고 20070523). 재건축 분양권 특례는 승인일 현재 기존주택 3년 보유와 양도일 현재 다른 주택 없음이면 족하고 승인일 현재 1주택일 필요 없음(하급심, 처분 취소). 거주요건은 부칙상 부적용. -/
def «2005구합4436-1» : Facts := { transfer := some 20030729, subjectAcquired := some 19901215, holdingMonths := some 151, special := .reconstruction true 0 }

/-- 2007구단8273-1 (선고 20071205). 전기·수도·가스가 철거된 채 1년 이상 방치된 재건축 대상 아파트(관리처분인가 전)는 주택 아님(하급심, 처분 취소). 대법원 2008두11310(보정용)과 사실관계가 겹친다. -/
def «2007구단8273-1» : Facts := { transfer := some 20060320, subjectAcquired := some 20010813, holdingMonths := some 55, others := [{ residential := false }] }

/-- 2007구단8082-1 (선고 20080117). 사업계획승인(1999. 9. 9.) 후 입주자 지위는 주택이 아니어서 재건축아파트 준공(2004. 8. 23.) 시 2주택. 1년 내 양도로 일시적 2주택(하급심, 처분 취소). 종전 아파트 취득일 1998. 6. 9.을 처음 가진 날로 적었다. 거주 36개월은 '3년 이상'의 하한. -/
def «2007구단8082-1» : Facts := { transfer := some 20050502, subjectAcquired := some 20010423, holdingMonths := some 48, residenceArea := true, residenceMonths := some 36, others := [{ acquired := some 20040823 }], special := .temporaryTwo 20040823 19980609 }

/-- 2007구단8082-2 (선고 20080117). 재건축 중 대체주택 특례(시행규칙 71조 2항 4호)의 이사 요건은 보유·거주기간을 이미 갖춘 자에게 요구되지 않음(하급심). -/
def «2007구단8082-2» : Facts := { transfer := some 20050502, subjectAcquired := some 20010423, holdingMonths := some 48, residenceArea := true, residenceMonths := some 36, others := [{ acquired := some 20040823 }], special := .temporaryTwo 20040823 19980609 }

/-- 2007누19630-1 (선고 20080212). 별장을 주택으로 보지 않는 비과세 관행에 따라 농장주택은 주택 수 불산입. 아파트 양도는 1세대1주택(고가주택) 양도(항소심, 제1심 취소). 고가주택이라 기준금액 초과분만 과세. -/
def «2007누19630-1» : Facts := { transfer := some 20041029, subjectAcquired := some 19830623, holdingMonths := some 256, others := [{ residential := false }], highValue := true, residenceArea := true }

/-- 2007구단10689-1 (선고 20080603). 주택 효용을 위한 지하 창고도 연면적에 넣어 268.17㎡로 고급주택(하급심, 본세 청구기각·가산세 취소). -/
def «2007구단10689-1» : Facts := { transfer := some 20021230, subjectAcquired := some 20020409, highValue := true }

/-- 2008구단17182-1 (선고 20090625). 30세 이상 미혼 자매는 주소 동일과 관계없이 각각 독립 세대. 동생 아파트는 원고 세대 주택이 아님(하급심, 처분 취소). -/
def «2008구단17182-1» : Facts := { transfer := some 20060517, subjectAcquired := some 19991129, holdingMonths := some 77 }

/-- 2022누49221-1 (선고 20221213). 배우자 소유 오피스텔 2채는 사실상 주거용 사용이 증명되지 않아 주택 아님. 1세대1주택(고가주택) 양도(항소심, 제1심 취소). 고가주택이라 9억 초과분만 과세. -/
def «2022누49221-1» : Facts := { transfer := some 20180312, subjectAcquired := some 19840915, holdingMonths := some 401, others := [{ residential := false }, { residential := false }], highValue := true }

/-- 2023구단55644-1 (선고 20240214). 조정대상지역 일시적 2주택 신규주택 전입요건(구 시행령 155조 1항 2호 가목)은 위임범위 내로 유효. 전입요건 미충족(하급심, 청구기각). -/
def «2023구단55644-1» : Facts := { transfer := some 20200730, subjectAcquired := some 20170118, holdingMonths := some 42, others := [{ acquired := some 20200623 }], special := .temporaryTwo 20200623 20200623 }

/-- 2023구단55644-2 (선고 20240214). 계약갱신요구권 행사로 갱신된 임대차도 '취득일 이후 갱신한 임대차' 제한 적용. 전입기한 연장 불인정(하급심). -/
def «2023구단55644-2» : Facts := { transfer := some 20200730, subjectAcquired := some 20170118, holdingMonths := some 42, others := [{ acquired := some 20200623 }], special := .temporaryTwo 20200623 20200623 }

/-- 2023구단55644-3 (선고 20240214). 37일 만의 양도라도 법령 요건 없이 1세대1주택으로 볼 특별한 사정 없음(하급심). -/
def «2023구단55644-3» : Facts := { transfer := some 20200730, subjectAcquired := some 20170118, holdingMonths := some 42, others := [{ acquired := some 20200623 }], special := .temporaryTwo 20200623 20200623 }

theorem «95누6670-1_fail» : judge «95누6670-1» ≠ taxable := by decide
theorem «95누10112-1_fail» : judge «95누10112-1» ≠ taxable := by decide
theorem «96누16391-1_ok» : judge «96누16391-1» = exempt := by decide
theorem «96누16254-1_ok» : judge «96누16254-1» = taxable := by decide
theorem «95누10150-1_ok» : judge «95누10150-1» = taxable := by decide
theorem «96누12559-1_ok» : judge «96누12559-1» = exempt := by decide
theorem «97누3712-1_ok» : judge «97누3712-1» = taxable := by decide
theorem «97누4746-1_ok» : judge «97누4746-1» = taxable := by decide
theorem «97누11171-1_ok» : judge «97누11171-1» = taxable := by decide
theorem «97누7479-1_ok» : judge «97누7479-1» = exempt := by decide
theorem «97누16404-1_ok» : judge «97누16404-1» = taxable := by decide
theorem «97누13856-1_ok» : judge «97누13856-1» = exempt := by decide
theorem «97누19465-1_ok» : judge «97누19465-1» = taxable := by decide
theorem «97누13306-1_fail» : judge «97누13306-1» ≠ exempt := by decide
theorem «97누20816-1_ok» : judge «97누20816-1» = exempt := by decide
theorem «98두7404-1_ok» : judge «98두7404-1» = taxable := by decide
theorem «98두13508-1_ok» : judge «98두13508-1» = taxable := by decide
theorem «98두17463-1_ok» : judge «98두17463-1» = taxable := by decide
theorem «98두19155-1_ok» : judge «98두19155-1» = taxable := by decide
theorem «98두3051-1_ok» : judge «98두3051-1» = exempt := by decide
theorem «2003구단8961-1_ok» : judge «2003구단8961-1» = taxable := by decide
theorem «2004구단5945-1_ok» : judge «2004구단5945-1» = taxable := by decide
theorem «2004구단5945-2_ok» : judge «2004구단5945-2» = taxable := by decide
theorem «2004구단5150-1_ok» : judge «2004구단5150-1» = exempt := by decide
theorem «2006구단5703-1_ok» : judge «2006구단5703-1» = taxable := by decide
theorem «2005구합4436-1_ok» : judge «2005구합4436-1» = exempt := by decide
theorem «2007구단8273-1_ok» : judge «2007구단8273-1» = exempt := by decide
theorem «2007구단8082-1_fail» : judge «2007구단8082-1» ≠ exempt := by decide
theorem «2007구단8082-2_fail» : judge «2007구단8082-2» ≠ exempt := by decide
theorem «2007누19630-1_fail» : judge «2007누19630-1» ≠ exempt := by decide
theorem «2007구단10689-1_ok» : judge «2007구단10689-1» = taxable := by decide
theorem «2008구단17182-1_ok» : judge «2008구단17182-1» = exempt := by decide
theorem «2022누49221-1_fail» : judge «2022누49221-1» ≠ exempt := by decide
theorem «2023구단55644-1_fail» : judge «2023구단55644-1» ≠ taxable := by decide
theorem «2023구단55644-2_fail» : judge «2023구단55644-2» ≠ taxable := by decide
theorem «2023구단55644-3_fail» : judge «2023구단55644-3» ≠ taxable := by decide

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
  ("97누7479-1", «97누7479-1», exempt),
  ("97누16404-1", «97누16404-1», taxable),
  ("97누13856-1", «97누13856-1», exempt),
  ("97누19465-1", «97누19465-1», taxable),
  ("97누13306-1", «97누13306-1», exempt),
  ("97누20816-1", «97누20816-1», exempt),
  ("98두7404-1", «98두7404-1», taxable),
  ("98두13508-1", «98두13508-1», taxable),
  ("98두17463-1", «98두17463-1», taxable),
  ("98두19155-1", «98두19155-1», taxable),
  ("98두3051-1", «98두3051-1», exempt),
  ("2003구단8961-1", «2003구단8961-1», taxable),
  ("2004구단5945-1", «2004구단5945-1», taxable),
  ("2004구단5945-2", «2004구단5945-2», taxable),
  ("2004구단5150-1", «2004구단5150-1», exempt),
  ("2006구단5703-1", «2006구단5703-1», taxable),
  ("2005구합4436-1", «2005구합4436-1», exempt),
  ("2007구단8273-1", «2007구단8273-1», exempt),
  ("2007구단8082-1", «2007구단8082-1», exempt),
  ("2007구단8082-2", «2007구단8082-2», exempt),
  ("2007누19630-1", «2007누19630-1», exempt),
  ("2007구단10689-1", «2007구단10689-1», taxable),
  ("2008구단17182-1", «2008구단17182-1», exempt),
  ("2022누49221-1", «2022누49221-1», exempt),
  ("2023구단55644-1", «2023구단55644-1», taxable),
  ("2023구단55644-2", «2023구단55644-2», taxable),
  ("2023구단55644-3", «2023구단55644-3», taxable)
]

end VJK.PIT.OneHouse.Holdout

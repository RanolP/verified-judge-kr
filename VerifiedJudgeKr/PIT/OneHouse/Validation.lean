import VerifiedJudgeKr.PIT.OneHouse.Statute

/-!
# 1세대1주택 사후 검증용 판례 (2015년 이후 선고, 이전 세션에서 열람)

`scripts/pit_onehouse/post_validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.OneHouse.Validation

open Verdict

/-- 2015두37235-1 (선고 20160128). 직접 쟁점은 고가주택 환산취득가액 계산방법(양도차익 계산)이나, 대법원이 154조 3항 본문으로 상가 부분 포함 전체를 주택으로 보고 1세대1주택·고가주택(16억 원)임을 전제로 시행령 160조 1항 1호의 초과분 계산을 적용한다고 판시하여 비과세 범위 쟁점으로 적음. 파기환송. residence_area는 지침의 '2002~2011년 서울 주택' 기준에 따른 것이고 판결은 거주요건·거주기간을 언급하지 않음. 양도일 2011.2.21.은 판결이 '양도'한 날로 적은 날. -/
def «2015두37235-1» : Facts := { citation := { lawBefore := some 12169, decreeBefore := some 25193 }, transfer := some 20110221, subjectAcquired := some 19880928, holdingMonths := some 268, residenceArea := true, highValue := true }

/-- 2016두35083-1 (선고 20170907). 대법원은 1세대를 구성하는 배우자는 법률상 배우자만이고 조세회피 목적 이혼·사실혼 유지만으로 이혼이 무효가 아니므로 종전 배우자는 별도 세대라고 보아, 이 사건 아파트가 비과세 대상 1세대1주택에 해당한다고 판시(파기환송). 종전 배우자의 아파트 8채는 별도 세대 소유여서 others에 넣지 않음. 처분은 1세대 3주택 이상 60% 중과세율 적용이었음. 양도는 서울특별시 협의취득이나 기간 예외에 관한 판단은 없음. 아파트 소재지·거주요건 언급 없어 residence_area는 기본값(판결은 보유 3년 요건만 인용). -/
def «2016두35083-1» : Facts := { citation := { lawBefore := some 9897, decreeBefore := some 22034 }, transfer := some 20080908, subjectAcquired := some 20030521, holdingMonths := some 63 }

/-- 2023두53799-1 (선고 20231221). 155조 3항은 상속개시 당시 상속인과 피상속인이 별도 세대임을 전제로 하므로 동일 세대 상속인이 공동상속한 주택은 공동상속주택이 아니라고 보아 과세처분 적법(상고기각). 판결문에 양도일·취득일·소재지 등 구체적 사실이 없어 날짜·기간은 null. others의 1건은 공동상속받은 주택이며 취득일·실제 사용 여부는 판결문에 없음(기본값). -/
def «2023두53799-1» : Facts := { citation := { lawBefore := some 17477, decreeBefore := some 30395 }, others := [{}], special := .other false }

/-- 2024두55426-1 (선고 20250213). 부부인 원고들이 ㉠주택(2015.12.7. 취득, 2021.1.13. 처분), ㉡주택(2017.4.20. 취득, 2021.11.26. 양도, 쟁점 자산), ㉢주택(2019.4.19. 취득)을 보유. 155조 1항 1호는 1주택 세대가 신규 주택 취득으로 일시적 2주택이 된 경우를 전제하므로 적용 불가, 과세 적법(상고기각). 양도일은 판결이 '양도한' 날로 적은 날. 소재지·조정대상지역 여부·거주 여부는 판결문에 없음(기본값). -/
def «2024두55426-1» : Facts := { citation := { lawBefore := some 18578, decreeBefore := some 32654 }, transfer := some 20211126, subjectAcquired := some 20170420, others := [{ acquired := some 20190419 }, { acquired := some 20151207, held := some false }], holdingMonths := some 55, special := .temporaryTwo { newAcquired := 20190419, oneHouseBefore := false } }

/-- 2026두30078-1 (선고 20260605). 종전 주택(목동) 1999.12.27. 매수·12.29. 등기, 2020.9.3. 매도·2020.12.23. 잔금 및 이전등기. 신규 주택(공덕동) 2020.9.7. 매수·2020.11.2. 잔금 및 등기, 기존 임대차 2019.10.10.~2021.10.9., 2021.3.13. 약정으로 2022.6.7. 명도·전입. 두 주택 모두 조정대상지역. 대법원은 취득 후 연장 약정에 따른 종료일(2022.6.7.)은 단서의 '임대차기간이 끝나는 날'이 아니라고 보아 전입요건 충족을 인정한 원심을 파기환송. 파기환송이나 판시 법리와 인정 사실상 전입요건 불충족 방향이어서 taxable·moved_in=false로 적음. 취득시기는 판결이 명시하지 않아 등기일(종전)·잔금일(신규)로 적음. 종전 주택 매매대금 14억 5,000만 원이나 고가주택 판단은 없어 high_value 기본값. 신규 주택은 양도일 당시 임차인 거주. -/
def «2026두30078-1» : Facts := { citation := { lawBefore := some 18578, decreeBefore := some 31380 }, transfer := some 20201223, subjectAcquired := some 19991229, others := [{ acquired := some 20201102 }], holdingMonths := some 251, special := .temporaryTwo { newAcquired := 20201102, bothAdjusted := true, newContract := some 20200907, movedIn := some false } }

theorem «2015두37235-1_ok» : calibrated «2015두37235-1» = excessOnly := by decide
theorem «2016두35083-1_ok» : calibrated «2016두35083-1» = exempt := by decide
theorem «2023두53799-1_ok» : calibrated «2023두53799-1» = taxable := by decide
theorem «2024두55426-1_ok» : calibrated «2024두55426-1» = taxable := by decide
theorem «2026두30078-1_ok» : calibrated «2026두30078-1» = taxable := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2015두37235-1_literal» : literal «2015두37235-1» = excessOnly := by decide
theorem «2016두35083-1_literal» : literal «2016두35083-1» = exempt := by decide
theorem «2023두53799-1_literal» : literal «2023두53799-1» = taxable := by decide
theorem «2024두55426-1_literal» : literal «2024두55426-1» = taxable := by decide
theorem «2026두30078-1_literal» : literal «2026두30078-1» = taxable := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2015두37235-1", «2015두37235-1», excessOnly),
  ("2016두35083-1", «2016두35083-1», exempt),
  ("2023두53799-1", «2023두53799-1», taxable),
  ("2024두55426-1", «2024두55426-1», taxable),
  ("2026두30078-1", «2026두30078-1», taxable)
]

end VJK.PIT.OneHouse.Validation

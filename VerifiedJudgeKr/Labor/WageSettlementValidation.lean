import VerifiedJudgeKr.Labor.WageSettlement

/-!
# 금품 청산 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/wage36/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Labor.WageSettlement.Validation

open Verdict

/-- 2014도9691-1 (선고 20150115). 원심은 제반 사정을 종합하여 임금 및 연차휴가수당 미지급으로 인한 근로기준법 위반의 점을 유죄로 인정하였고, 대법원은 채증법칙 위반 등이 없다며 이를 수긍하였다. 판결문에 퇴직일 등 구체적 사실은 적혀 있지 않다(금품청산 위반인지 정기지급 위반인지 명시 없음; 참조조문 제36조, 제109조). -/
def «2014도9691-1» : Facts := { date := 20150115, kind := .wage, employer := some true, unpaid := some true }

/-- 2014도9691-2 (선고 20150115). 피고인은 경영부진 등 불가피한 사정에 따른 면책을 주장하였으나, 원심은 퇴직금 미지급으로 인한 근로기준법 위반의 점을 유죄로 인정하였다. 대법원은 면책사유에 관한 법리오해가 없다며 원심을 유지하였다. -/
def «2014도9691-2» : Facts := { date := 20150115, kind := .severance, employer := some true, retired := some true, unpaid := some true, unavoidable := some false }

/-- 2014도12753-1 (선고 20150212). 원심은 회사가 2010년경부터 임금 체불 상태였고 피고인이 총괄사장 취임 후 구조조정·개인재산 약 13억 원 출연 등 노력을 하였으며, 2012. 1. 27. 회생절차개시결정으로 관리인으로 선임된 후 회생법원에 지급 허가를 요청하였으나 특별한 경우에만 허가되었고, 5년 분할변제의 회생계획 인가 후 상당 부분 변제한 점 등을 들어 불가피한 사정을 인정하여 무 -/
def «2014도12753-1» : Facts := { date := 20150212, kind := .wage, employer := some true, retired := some true, unpaid := some true, unavoidable := some true }

/-- 2014도12753-2 (선고 20150212). 원심은 회사가 2010년경부터 임금 체불 상태였고 피고인이 총괄사장 취임 후 구조조정·개인재산 약 13억 원 출연 등 노력을 하였으며, 2012. 1. 27. 회생절차개시결정으로 관리인으로 선임된 후 회생법원에 지급 허가를 요청하였으나 특별한 경우에만 허가되었고, 5년 분할변제의 회생계획 인가 후 상당 부분 변제한 점 등을 들어 불가피한 사정을 인정하여 무 -/
def «2014도12753-2» : Facts := { date := 20150212, kind := .severance, employer := some true, retired := some true, unpaid := some true, unavoidable := some true }

/-- 2014도15915-1 (선고 20150611). 원심은 피고인이 하도급을 받아 목수들의 임금결정·지급·업무지시를 했다며 사용자로 보아 유죄로 판단하였다. 대법원은 퇴직근로자들이 공소외 2 회사를 사용자로 한 근로계약서를 작성했고 미지급 임금은 피고인이 하도급받았다는 증거가 없는 '지상' 공사 기간에 발생하였으며 공소외 2 회사가 2012. 10. 1.경부터 직영했다는 진술 등에 비추어 피고인을 사용자로  -/
def «2014도15915-1» : Facts := { date := 20150611, kind := .wage, employee := some true, employer := some false, retired := some true, unpaid := some true }

/-- 2016도1060-1 (선고 20161013). 원심은 근로계약서에 근로시간과 일당만 기재되어 수당 포함 취지가 없고 근로형태상 근로시간 산출이 어렵거나 연장·야간·휴일근로가 당연히 예상되는 경우가 아니어서 포괄임금계약이 체결되었다고 보기 어렵다며, 임금 및 퇴직금 미지급 사실과 임금체불의 고의를 인정하여 유죄로 판단하였다. 대법원은 포괄임금약정 성립 및 기일 내 지급의무 위반죄의 고의에 관한 법리오해가 -/
def «2016도1060-1» : Facts := { date := 20161013, kind := .wage, employee := some true, employer := some true, retired := some true, unpaid := some true, disputeGround := some false }

/-- 2016도1060-2 (선고 20161013). 원심은 근로계약서에 근로시간과 일당만 기재되어 수당 포함 취지가 없고 근로형태상 근로시간 산출이 어렵거나 연장·야간·휴일근로가 당연히 예상되는 경우가 아니어서 포괄임금계약이 체결되었다고 보기 어렵다며, 임금 및 퇴직금 미지급 사실과 임금체불의 고의를 인정하여 유죄로 판단하였다. 대법원은 포괄임금약정 성립 및 기일 내 지급의무 위반죄의 고의에 관한 법리오해가 -/
def «2016도1060-2» : Facts := { date := 20161013, kind := .severance, employee := some true, employer := some true, retired := some true, unpaid := some true, disputeGround := some false }

/-- 2015도13909-2 (선고 20170711). 공소사실은 퇴직근로자 공소외 1의 최저임금 미달액 19,211,520원을 퇴직일부터 14일 내 지급하지 않았다는 것이다. 원심은 포괄임금약정·휴게시간 산입이 인정되지 않아 미달액 존재의 증명이 부족하고, 피고인이 사용자가 여전히 공소외 2 회사라고 인식했을 것으로 보여 고의도 인정하기 어렵다며 무죄로 판단하였고, 대법원은 금품 미지급의 고의를 인정하기 어렵 -/
def «2015도13909-2» : Facts := { date := 20121031, kind := .wage, retired := some true, unpaid := some false, disputeGround := some true }

/-- 2015도15317-1 (선고 20180424). 공소사실은 식당 조리실장 공소외 1이 2013. 4. 17. 퇴직하였음에도 임금·퇴직금 일부를 14일 내 지급하지 않았다는 것이나, 공동경영자인 남편이 2013. 4. 16.경 해고사유와 시기를 서면 통지하지 않고 해고하여 근로기준법 제27조에 따라 해고가 무효이므로 근로관계가 적법하게 종료되었다고 볼 수 없다. 따라서 퇴직금지급의무·금품청산의무가 발생하지 -/
def «2015도15317-1» : Facts := { date := 20130417, kind := .wage, employer := some true, retired := some false }

/-- 2015도15317-2 (선고 20180424). 공소사실은 식당 조리실장 공소외 1이 2013. 4. 17. 퇴직하였음에도 임금·퇴직금 일부를 14일 내 지급하지 않았다는 것이나, 공동경영자인 남편이 2013. 4. 16.경 해고사유와 시기를 서면 통지하지 않고 해고하여 근로기준법 제27조에 따라 해고가 무효이므로 근로관계가 적법하게 종료되었다고 볼 수 없다. 따라서 퇴직금지급의무·금품청산의무가 발생하지 -/
def «2015도15317-2» : Facts := { date := 20130417, kind := .severance, employer := some true, retired := some false }

/-- 2018도9012-1 (선고 20191031). 예비적 공소사실은 피고인이 건설업자 아닌 공소외인에게 골조공사를 하도급하였고 공소외인에게 고용되어 퇴직한 근로자 15명의 2015. 9.·10.분 임금 23,355,000원을 퇴직일부터 14일 내 지급하지 않았다는 것이다. 원심은 피고인이 약정 도급금액 이상을 지출하였으므로 연대의무가 없다며 무죄로 판단하였으나, 대법원은 직상 수급인은 귀책사유나 대금 지급 -/
def «2018도9012-1» : Facts := { date := 20191031, kind := .wage, employer := some true, retired := some true, unpaid := some true }

/-- 2020도17654-1 (선고 20210225). 원심은 웨딩컨설팅 회사가 웨딩플래너의 업무를 지휘·감독하고 근무시간·장소를 엄격히 관리하며 비품을 제공하고 성과와 무관한 고정급과 직급·승진심사를 둔 점 등을 종합하여 피해근로자들이 근로기준법상 근로자라고 판단하였다. 대법원은 근로자성 판단에 관한 법리오해가 없다며 피고인의 상고를 기각하였다. -/
def «2020도17654-1» : Facts := { date := 20210225, kind := .wage, employee := some true, employer := some true, unpaid := some true }

/-- 2020도17654-2 (선고 20210225). 원심은 웨딩컨설팅 회사가 웨딩플래너의 업무를 지휘·감독하고 근무시간·장소를 엄격히 관리하며 비품을 제공하고 성과와 무관한 고정급과 직급·승진심사를 둔 점 등을 종합하여 피해근로자들이 근로기준법상 근로자라고 판단하였다. 대법원은 근로자성 판단에 관한 법리오해가 없다며 피고인의 상고를 기각하였다. -/
def «2020도17654-2» : Facts := { date := 20210225, kind := .severance, employee := some true, employer := some true, retired := some true, unpaid := some true }

/-- 2020노1052-1 (선고 20211224). 제1심은 근로관계 성립의 증명이 없다며 무죄를 선고하였으나, 항소심은 상급단체 규정에 따라 피고인이 교역자 채용·면직의 최종 권한을 가졌고 구체적 지시·감독, 고정 사례금과 근로소득세 원천징수, 직장가입자 가입 등을 종합하여 전도사 공소외 1을 근로자로, 피고인을 사용자로 보고 고의를 인정하였다. 공소장 변경에 따른 직권파기 사유와 함께 검사 항소를 받아들 -/
def «2020노1052-1» : Facts := { date := 20180627, kind := .wage, employee := some true, employer := some true, retired := some true, unpaid := some true, disputeGround := some false, noPunishWish := some false }

/-- 2020노1052-2 (선고 20211224). 제1심은 근로관계 성립의 증명이 없다며 무죄를 선고하였으나, 항소심은 상급단체 규정에 따라 피고인이 교역자 채용·면직의 최종 권한을 가졌고 구체적 지시·감독, 고정 사례금과 근로소득세 원천징수, 직장가입자 가입 등을 종합하여 전도사 공소외 1을 근로자로, 피고인을 사용자로 보고 고의를 인정하였다. 공소장 변경에 따른 직권파기 사유와 함께 검사 항소를 받아들 -/
def «2020노1052-2» : Facts := { date := 20180627, kind := .severance, employee := some true, employer := some true, retired := some true, unpaid := some true, disputeGround := some false, noPunishWish := some false }

/-- 2022도2188-1 (선고 20220526). 원심은 강사들이 근로자이기는 하나 비율제 보수, 사업소득세 원천징수 등 독립사업자 징표가 있어 근로자로 인식하기 어려웠고 위약금 조항을 이유로 퇴사월 임금만 거절했다며 고의를 부정하고 무죄로 판단하였다. 대법원은 계약서에 '근로자'로 명시되고 구체적 지시를 한 점, 위약금 약정은 근로기준법 제20조에 반하여 무효이고 임금채권과 상계할 수 없는 점 등에 비추 -/
def «2022도2188-1» : Facts := { date := 20200531, kind := .wage, employee := some true, employer := some true, retired := some true, unpaid := some true, extension := some false, disputeGround := some false }

/-- 2022도742-1 (선고 20220630). 대법원은 전도사 공소외인이 담임목사인 피고인으로부터 구체적 지시·감독을 받는 등 근로자에 해당한다는 원심 판단과 퇴직급여법 위반죄의 고의를 인정한 원심 판단을 정당하다고 하였다. 다만 상상적 경합 관계인 근로기준법 위반 부분의 파기로 원심판결이 전부 파기되었다. -/
def «2022도742-1» : Facts := { date := 20180627, kind := .severance, employee := some true, employer := some true, retired := some true, unpaid := some true, disputeGround := some false }

/-- 2022도742-2 (선고 20220630). 공소외인이 2018. 6. 27. 퇴직하였으므로 근로기준법 위반죄는 2018. 7. 12. 성립하는데, 2013. 7.부터 2015. 6.까지의 수당차액(미지급 임금)과 2013. 10. 7.~2014. 10. 6. 연차유급휴가 미사용수당 416,800원은 근로기준법 제49조의 3년 소멸시효가 이미 지난 것으로 보인다. 대법원은 이 부분 지급의무 존부를 다 -/
def «2022도742-2» : Facts := { date := 20180627, kind := .wage, employee := some true, employer := some true, retired := some true, unpaid := some true, disputeGround := some true }

/-- 2018도2720-1 (선고 20221229). 원심은 근로자 공소외 1 등이 상위 수급인 공소외 2에 대하여 처벌불원 의사를 표시한 데에 하수급인 피고인 1, 직상 수급인 피고인 2에 대한 처벌불원 의사도 포함되어 있다고 보아, 제1심판결 선고 전 처벌불원 의사표시가 있는 경우로서 형사소송법 제327조 제6호에 따라 피고인들의 근로기준법 위반 부분 공소를 기각하였다. 대법원은 처벌불원 의사표시 해석에  -/
def «2018도2720-1» : Facts := { date := 20221229, kind := .wage, retired := some true, unpaid := some true, noPunishWish := some true }

/-- 2020도10392-1 (선고 20230427). 피고인은 의료재단을 매입하고 대표권 있는 이사로 취임한 후 산하 요양병원 운영 전반을 관장하며 근로자 채용·급여 지급 등 사업을 경영하였다. 대법원은 사업경영에 관한 책임과 권한을 실질적으로 행사한 피고인은 사업 경영 담당자로서 사용자이고, 사후 이사 선임 결의 무효 확인 판결이 확정되었더라도 달리 볼 수 없다며 유죄로 본 원심을 유지하였다. -/
def «2020도10392-1» : Facts := { date := 20230427, kind := .wage, employer := some true, retired := some true, unpaid := some true }

/-- 2020도16431-1 (선고 20230427). 원심은 근로계약서를 취업규칙으로 볼 수 있어 탄력적 근로시간제가 유효하고, 그렇지 않더라도 장기간 적용해 왔고 이의제기가 없었다며 고의를 부정하여 무죄로 판단하였다. 대법원은 탄력적 근로시간제는 취업규칙으로만 도입할 수 있고 별도 취업규칙이 존재하며 근로계약서에 단위기간 등이 기재되지 않았고 회사 규모상 유효한 시행이 가능했으므로 다툴 만한 근거가 없어 고 -/
def «2020도16431-1» : Facts := { date := 20230427, kind := .wage, employer := some true, unpaid := some true, disputeGround := some false }

/-- 2023도188-1 (선고 20230713). 피고인은 퇴직일인 2021. 5. 28. 근로자와 퇴직금 일부는 2021. 6. 16.까지, 나머지는 그 이후 지급하기로 합의하였으나 2021. 6. 16.까지 전혀 지급하지 않았다. 원심은 연장 합의가 있으면 위반죄가 성립하지 않는다며 무죄로 판단하였으나, 대법원은 단서는 형사책임까지 배제하는 취지가 아니라며 파기환송하였다(유죄 방향). -/
def «2023도188-1» : Facts := { date := 20210528, kind := .severance, employer := some true, retired := some true, unpaid := some true, extension := some true }

/-- 2023도6323-1 (선고 20230831). 원심은 공소외인이 지휘·감독 없이 위임 사무를 처리하는 임원이어서 근로자가 아니라며 무죄로 판단하였다. 대법원은 정규직 근로계약서 작성, 등기 임원이 아니고 4대 보험 가입, 업무 보고와 지시, 고정급과 근로소득세 원천징수, 취업규칙에 따른 징계해고, 노동위원회에서 근로자성을 전제로 다툰 점 등에 비추어 근로자에 해당한다며 파기환송하였다(유죄 방향). -/
def «2023도6323-1» : Facts := { date := 20200930, kind := .wage, employee := some true, employer := some true, retired := some true, unpaid := some true }

/-- 2021도11675-1 (선고 20230921). 원심은 위탁진료계약서에 근로자가 아니라는 기재가 있고 취업규칙·지시감독·징계가 없으며 대체의사를 구한 점 등을 들어 근로자성을 부정하고 무죄로 판단하였다. 대법원은 정해진 시간 진료와 고정 대가 지급이 계약의 핵심이고, 근무시간·장소가 특정되고 월 실적 보고의무가 있었으며 장비를 피고인이 제공하고 실적과 무관한 고정급을 받은 점, 구체적 지휘·감독 부재는  -/
def «2021도11675-1» : Facts := { date := 20190731, kind := .severance, employee := some true, employer := some true, retired := some true, unpaid := some true, extension := some false }

/-- 2023도5476-1 (선고 20241212). 원심은 2017년·2018년 각 연도 동안 학원이 계속하여 5명 이상 사용 사업장이라고 인정하기 어려워 연차휴가 미사용수당 청구권이 성립하지 않는다며 무죄로 판단하였다. 대법원은 강사별 근로 개시일부터 기산한 계속근로기간별로 상시 5인 이상 여부를 심리해야 하는데 막연히 역년을 기준으로 삼고 포함될 가능성이 있는 근로자를 제외하였다며 심리미진으로 파기환송하 -/
def «2023도5476-1» : Facts := { date := 20241212, kind := .wage, employee := some true, employer := some true }

/-- 2023도5476-2 (선고 20241212). 대법원은 원심의 유죄 부분(퇴직급여법 위반죄의 고의와 증명책임, 강사들의 근로자성)에 법리오해가 없다고 하였으나, 무죄 부분과 상상적 경합 관계에 있어 원심판결 전부가 파기되었다. -/
def «2023도5476-2» : Facts := { date := 20241212, kind := .severance, employee := some true, employer := some true, unpaid := some true, disputeGround := some false }

/-- 2024도20470-1 (선고 20260129). 원심은 정비직 직원과 조합원인 승무직 직원 모두 조합의 근로자이고, 형식상 이사에 불과한 피고인이 조합을 사실상 경영하여 사업 경영 담당자로서 사용자에 해당한다고 보아 근로기준법 위반을 유죄로 판단하였다. 대법원은 근로계약서·취업규칙에 따른 복무규율, 업무지시·근태관리, 소정근로시간과 기준금, 업무 대가인 보수 등에 비추어 조합원 지위와 별도로 근로자 지위 -/
def «2024도20470-1» : Facts := { date := 20260129, kind := .wage, employee := some true, employer := some true }

/-- 2024도14708-1 (선고 20260212). 원심은 용역계약 성격, 근로계약서·취업규칙 부재, 용역대금 안분 지급, 겸업 등을 들어 근로자성을 부정하고 무죄로 판단하였다. 대법원은 피고인이 업무 배정의 최종 결정권을 갖고 출퇴근·근무장소를 지정하며 비품 제공, 고정 보수, 계속성·전속성 등에 비추어 근로자로 볼 소지가 크다며 심리미진으로 파기환송하였다. 환송 후 원심은 퇴직금 지급의무에 관하여 다툴  -/
def «2024도14708-1» : Facts := { date := 20211231, kind := .severance, employee := some true, employer := some true, retired := some true, unpaid := some true, extension := some false }

theorem «2014도9691-1_ok» : calibrated «2014도9691-1» = lawful := by decide
theorem «2014도9691-2_ok» : calibrated «2014도9691-2» = lawful := by decide
theorem «2014도12753-1_ok» : calibrated «2014도12753-1» = unlawful := by decide
theorem «2014도12753-2_ok» : calibrated «2014도12753-2» = unlawful := by decide
theorem «2014도15915-1_ok» : calibrated «2014도15915-1» = unlawful := by decide
theorem «2016도1060-1_ok» : calibrated «2016도1060-1» = lawful := by decide
theorem «2016도1060-2_ok» : calibrated «2016도1060-2» = lawful := by decide
theorem «2015도13909-2_ok» : calibrated «2015도13909-2» = unlawful := by decide
theorem «2015도15317-1_ok» : calibrated «2015도15317-1» = unlawful := by decide
theorem «2015도15317-2_ok» : calibrated «2015도15317-2» = unlawful := by decide
theorem «2018도9012-1_ok» : calibrated «2018도9012-1» = lawful := by decide
theorem «2020도17654-1_ok» : calibrated «2020도17654-1» = lawful := by decide
theorem «2020도17654-2_ok» : calibrated «2020도17654-2» = lawful := by decide
theorem «2020노1052-1_ok» : calibrated «2020노1052-1» = lawful := by decide
theorem «2020노1052-2_ok» : calibrated «2020노1052-2» = lawful := by decide
theorem «2022도2188-1_ok» : calibrated «2022도2188-1» = lawful := by decide
theorem «2022도742-1_ok» : calibrated «2022도742-1» = lawful := by decide
theorem «2022도742-2_ok» : calibrated «2022도742-2» = unlawful := by decide
theorem «2018도2720-1_ok» : calibrated «2018도2720-1» = unlawful := by decide
theorem «2020도10392-1_ok» : calibrated «2020도10392-1» = lawful := by decide
theorem «2020도16431-1_ok» : calibrated «2020도16431-1» = lawful := by decide
theorem «2023도188-1_fail» : calibrated «2023도188-1» ≠ lawful := by decide
theorem «2023도6323-1_ok» : calibrated «2023도6323-1» = lawful := by decide
theorem «2021도11675-1_ok» : calibrated «2021도11675-1» = lawful := by decide
theorem «2023도5476-1_fail» : calibrated «2023도5476-1» ≠ undetermined := by decide
theorem «2023도5476-2_ok» : calibrated «2023도5476-2» = lawful := by decide
theorem «2024도20470-1_ok» : calibrated «2024도20470-1» = lawful := by decide
theorem «2024도14708-1_fail» : calibrated «2024도14708-1» ≠ undetermined := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2014도9691-1_literal» : literal «2014도9691-1» = lawful := by decide
theorem «2014도9691-2_literal» : literal «2014도9691-2» = lawful := by decide
theorem «2014도12753-1_literal_fails» : literal «2014도12753-1» ≠ unlawful := by decide
theorem «2014도12753-2_literal_fails» : literal «2014도12753-2» ≠ unlawful := by decide
theorem «2014도15915-1_literal» : literal «2014도15915-1» = unlawful := by decide
theorem «2016도1060-1_literal» : literal «2016도1060-1» = lawful := by decide
theorem «2016도1060-2_literal» : literal «2016도1060-2» = lawful := by decide
theorem «2015도13909-2_literal» : literal «2015도13909-2» = unlawful := by decide
theorem «2015도15317-1_literal» : literal «2015도15317-1» = unlawful := by decide
theorem «2015도15317-2_literal» : literal «2015도15317-2» = unlawful := by decide
theorem «2018도9012-1_literal» : literal «2018도9012-1» = lawful := by decide
theorem «2020도17654-1_literal» : literal «2020도17654-1» = lawful := by decide
theorem «2020도17654-2_literal» : literal «2020도17654-2» = lawful := by decide
theorem «2020노1052-1_literal» : literal «2020노1052-1» = lawful := by decide
theorem «2020노1052-2_literal» : literal «2020노1052-2» = lawful := by decide
theorem «2022도2188-1_literal» : literal «2022도2188-1» = lawful := by decide
theorem «2022도742-1_literal» : literal «2022도742-1» = lawful := by decide
theorem «2022도742-2_literal_fails» : literal «2022도742-2» ≠ unlawful := by decide
theorem «2018도2720-1_literal» : literal «2018도2720-1» = unlawful := by decide
theorem «2020도10392-1_literal» : literal «2020도10392-1» = lawful := by decide
theorem «2020도16431-1_literal» : literal «2020도16431-1» = lawful := by decide
theorem «2023도188-1_literal_fails» : literal «2023도188-1» ≠ lawful := by decide
theorem «2023도6323-1_literal» : literal «2023도6323-1» = lawful := by decide
theorem «2021도11675-1_literal» : literal «2021도11675-1» = lawful := by decide
theorem «2023도5476-1_literal_fails» : literal «2023도5476-1» ≠ undetermined := by decide
theorem «2023도5476-2_literal» : literal «2023도5476-2» = lawful := by decide
theorem «2024도20470-1_literal» : literal «2024도20470-1» = lawful := by decide
theorem «2024도14708-1_literal_fails» : literal «2024도14708-1» ≠ undetermined := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2014도9691-1", «2014도9691-1», lawful),
  ("2014도9691-2", «2014도9691-2», lawful),
  ("2014도12753-1", «2014도12753-1», unlawful),
  ("2014도12753-2", «2014도12753-2», unlawful),
  ("2014도15915-1", «2014도15915-1», unlawful),
  ("2016도1060-1", «2016도1060-1», lawful),
  ("2016도1060-2", «2016도1060-2», lawful),
  ("2015도13909-2", «2015도13909-2», unlawful),
  ("2015도15317-1", «2015도15317-1», unlawful),
  ("2015도15317-2", «2015도15317-2», unlawful),
  ("2018도9012-1", «2018도9012-1», lawful),
  ("2020도17654-1", «2020도17654-1», lawful),
  ("2020도17654-2", «2020도17654-2», lawful),
  ("2020노1052-1", «2020노1052-1», lawful),
  ("2020노1052-2", «2020노1052-2», lawful),
  ("2022도2188-1", «2022도2188-1», lawful),
  ("2022도742-1", «2022도742-1», lawful),
  ("2022도742-2", «2022도742-2», unlawful),
  ("2018도2720-1", «2018도2720-1», unlawful),
  ("2020도10392-1", «2020도10392-1», lawful),
  ("2020도16431-1", «2020도16431-1», lawful),
  ("2023도188-1", «2023도188-1», lawful),
  ("2023도6323-1", «2023도6323-1», lawful),
  ("2021도11675-1", «2021도11675-1», lawful),
  ("2023도5476-1", «2023도5476-1», undetermined),
  ("2023도5476-2", «2023도5476-2», lawful),
  ("2024도20470-1", «2024도20470-1», lawful),
  ("2024도14708-1", «2024도14708-1», undetermined)
]

end VJK.Labor.WageSettlement.Validation

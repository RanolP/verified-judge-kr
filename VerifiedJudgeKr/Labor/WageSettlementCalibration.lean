import VerifiedJudgeKr.Labor.WageSettlement

/-!
# 금품 청산 보정용 판례 (2000~2014년 선고)

`scripts/wage36/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Labor.WageSettlement.Calibration

open Verdict

/-- 2001도204-1 (선고 20010223). 피고인은 대표이사 취임 전부터 회사 재정이 극도로 악화되었고 체불임금 해소를 위해 차량·부동산 처분 등 노력했다고 항소이유에서 주장하며 자료도 제출했다. 원심이 항소이유를 양형부당으로만 보고 불가피한 사정을 심리·판단하지 않은 것은 심리미진·판단유탈이라며 파기환송했다. 결론은 환송심의 심리에 맡겨졌다. -/
def «2001도204-1» : Facts := { date := 20010223, kind := .wage, employer := some true, unpaid := some true }

/-- 2002도3666-1 (선고 20020924). 피고인이 근로자들에게 상여금을 지급하기 위해 최선의 노력을 다했으나 경영부진에 따른 자금사정으로 지급기일 안에 지급할 수 없었던 피할 수 없는 사정이 인정된다고 보아 무죄를 선고한 제1심을 유지한 원심을 지지했다. 검사의 상고를 기각했다. 판결문에 퇴직 여부 등 구체 사실은 나오지 않는다. -/
def «2002도3666-1» : Facts := { date := 20020924, kind := .wage, employer := some true, unpaid := some true, unavoidable := some true }

/-- 2002도5044-1 (선고 20021126). 근로자 17명의 퇴직일은 1999. 9. 30.이고 14일이 경과한 1999. 10. 15. 당시 피고인은 이미 1999. 10. 4. 대표이사직에서 해임된 상태였다. 죄는 14일 경과 시 성립하므로 그때 지급권한을 가진 대표자가 죄책을 지고, 피고인은 죄책이 없다. 무죄를 선고한 원심을 지지하고 검사의 상고를 기각했다. -/
def «2002도5044-1» : Facts := { date := 19990930, kind := .wage, employer := some false, retired := some true, unpaid := some true }

/-- 2002도649-1 (선고 20021126). 소사장 법인들은 독자성·독립성이 없어 형식적 존재에 불과하므로 그 소속 근로자는 공소외 1 회사와 사용종속관계에 있고, 대표이사인 피고인이 사용자라고 본 원심을 수긍했다. 피고인이 지급의무 자체를 부정하는 등 최선의 노력을 다하지 않았으므로 기대가능성 부존재·긴급피난 주장을 배척했다. 공소사실(근로기준법 제36조·제42조)을 모두 유죄로 본 원심을 유지했다 -/
def «2002도649-1» : Facts := { date := 20021126, kind := .wage, employee := some true, employer := some true, unpaid := some true, unavoidable := some false }

/-- 2002도5679-1 (선고 20030211). 피고인 1이 2001. 4. 21.부터 6. 27.까지 퇴직한 선원 39명의 퇴직금을 14일 이내에 지급하지 않았다는 공소사실을 원심은 유죄로 보았다. 대법원은 피고인이 사재를 투입하는 등 모든 노력을 다한 흔적이 있고 2001. 6. 5. 재산보전처분으로 법원 허가 없이 채무를 변제할 수 없었던 점을 들어 불가피한 사정 여부를 더 심리해야 한다며 파기환송 -/
def «2002도5679-1» : Facts := { date := 20010421, kind := .severance, employee := some true, employer := some true, retired := some true, unpaid := some true, extension := some false }

/-- 2002도5721-1 (선고 20040416). 원심은 피고인이 2000. 2. 1.부터 경영에서 배제되었고 부득이한 사정이 있었다며 무죄를 선고했다. 대법원은 피고인 명의로 사업자등록하고 근로계약을 체결했으므로 대외적으로 피고인만 의무를 지고, 근로자들은 2000. 2. 3. 퇴직하여 피고인이 14일 내 지급의무를 진다고 보았다. 220만 원만 주고 잠적하는 등 구체적 노력이 없어 부득이한 사정도 인정 -/
def «2002도5721-1» : Facts := { date := 20000203, kind := .wage, employee := some true, employer := some true, retired := some true, demanded := some true, unpaid := some true, unavoidable := some false }

/-- 2005도157-1 (선고 20050415). 관리비 미납으로 운영위원회 부채가 쌓이고, 피고인이 미납자 176명을 상대로 소송을 제기했으나 운영위원회가 관리단이 아니라는 판결로 징수가 막혔으며, 점포 매도도 어려웠고 휴업 후에도 5개월간 임금을 지급한 사실을 인정했다. 퇴직 후 14일 이내 지급이나 기일연장 합의 등 적법행위를 기대할 수 없었던 불가피한 사정이 있다고 보아 무죄를 선고한 원심을 지지했 -/
def «2005도157-1» : Facts := { date := 20050415, kind := .wage, employer := some true, retired := some true, unpaid := some true, unavoidable := some true }

/-- 2005도4462-1 (선고 20051028). 2003. 12. 11. 퇴직한 공소외 1~4의 퇴직금 등 미지급에 대해 원심은 불가피한 사정을 이유로 무죄를 유지했다. 대법원은 직권으로, 2005. 7. 1. 시행 개정 근로기준법 제112조 제2항이 제36조 위반죄를 반의사불벌죄로 바꾸었고 피고인에게 유리하므로 적용되며, 피해자들이 공소제기 전 2004. 1. 9. 처벌불원 의사를 표시했으므로 공소기각 -/
def «2005도4462-1» : Facts := { date := 20031211, kind := .severance, employer := some true, retired := some true, unpaid := some true, extension := some false, noPunishWish := some true }

/-- 2005도4462-2 (선고 20051028). 피고인이 퇴직금 등을 지급하거나 기일연장 합의를 하는 등 적법행위를 기대할 수 없었던 불가피한 사정이 있었다며 무죄를 유지한 원심을 수긍하고 검사의 상고를 기각했다. 공소외 5의 퇴직일은 판결문에 나오지 않는다. -/
def «2005도4462-2» : Facts := { date := 20051028, kind := .severance, employer := some true, retired := some true, unpaid := some true, unavoidable := some true }

/-- 2005도9230-1 (선고 20060209). 피고인은 회사 경영이 악화되자 2003. 2.경부터 권고사직 등 인원감축에 치중했을 뿐 퇴직 근로자들의 임금·퇴직금 청산을 위한 변제노력이나 구체적 변제계획 제시, 근로자측과의 성실한 협의가 없었다. 불가피한 사정을 인정하지 않고 유죄로 본 원심을 지지했다. -/
def «2005도9230-1» : Facts := { date := 20060209, kind := .wage, employer := some true, retired := some true, unpaid := some true, unavoidable := some false }

/-- 2005도8364-2 (선고 20060511). 공소외 1이 2000. 3. 5. 공소외 3의 업체로 옮긴 뒤에는 피고인을 사업주·사업경영담당자 등 사용자로 볼 수 없어, 피고인 사업장에서의 퇴직일은 2000. 3. 4.경이다. 죄는 그로부터 14일 경과한 2000. 3. 18.경 성립했고 공소는 3년이 지난 2003. 11. 26. 제기되어 공소시효가 완성되었다. 2002. 7. 11.까지 사용자 지위 -/
def «2005도8364-2» : Facts := { date := 20000304, kind := .wage, employee := some true, employer := some false, retired := some true, unpaid := some true }

/-- 2006도300-1 (선고 20061207). 농협 직원들이 고소인들의 근무 여부, 보수, 업무내용을 정하고 출퇴근·휴가를 관리했으며, 고소인들은 농협 전체 상품의 진열·재고조사 등을 수행했다. 명시적 근로계약이 없어도 실질적으로 농협에 고용된 근로자이고 농협 대표자인 피고인이 근로기준법 제32조, 제36조의 의무를 지는 사용자라고 본 원심을 지지했다. 납품업체가 준 돈은 임금이 아니라 비용 부담이라고 -/
def «2006도300-1» : Facts := { date := 20061207, kind := .severance, employee := some true, employer := some true }

/-- 2007도97-1 (선고 20070329). 피고인은 근로자와 임금에 퇴직금을 포함하는 연봉제 약정을 하고 따로 돈을 빌려주었는데, 근로자는 차용금을 갚지 않고 우편으로 사직서를 낸 뒤 연락을 끊었고 상당 기간 퇴직금 이의를 제기하지 않았다. 피고인이 퇴직금 지급의무가 없다고 믿은 데 정당한 이유가 있고 기대가능성도 없다며 무죄로 본 원심을 지지했다. -/
def «2007도97-1» : Facts := { date := 20070329, kind := .severance, employee := some true, employer := some true, retired := some true, disputeGround := some true }

/-- 2007도1807-1 (선고 20070510). 근로감독관 작성 피의자신문조서는 피고인이 내용을 인정하지 않아 증거능력이 없고, 나머지 증거로는 피고인이 임금체불에 관한 사용자라는 점이 증명되지 않는다며 제1심 유죄를 파기하고 무죄를 선고한 원심을 지지했다. 검사의 상고를 기각했다. -/
def «2007도1807-1» : Facts := { date := 20070510, kind := .wage, employer := some false }

/-- 2007도1539-1 (선고 20070628). 이미 발생한 상여금은 단체협약만으로 포기·유예할 수 없어 상여금 및 퇴직금 차액의 지급의무는 인정된다(원심 지지). 그러나 경영난 속에서 노조 의견을 묻는 공식 절차를 거쳤고 노조가 수긍했으며 피고인이 사재를 출연한 점 등에 비추어 다툴 만한 근거가 있어 고의를 단정하기 어렵다. 고의를 인정한 원심을 파기환송했다(무죄 방향). -/
def «2007도1539-1» : Facts := { date := 20070628, kind := .wage, employee := some true, employer := some true, retired := some true, unpaid := some true, disputeGround := some true }

/-- 2007도3436-1 (선고 20070629). 임금을 법정기간 내에 지급하지 않은 이상 그 후 인력공급 사업자 등 제3자로부터 대위변제를 받았는지는 범죄 성립과 무관하다. 이 죄는 친고죄가 아니라 반의사불벌죄이므로 고소나 처벌희망 의사가 없었다는 것만으로 소추요건 흠결이 아니다. 유죄로 본 원심을 지지하고 적용법조를 구 근로기준법으로 경정했다. 적용조문(제36조 여부)과 퇴직 사실은 판결문에 명시되지  -/
def «2007도3436-1» : Facts := { date := 20070629, kind := .wage, employer := some true, unpaid := some true, noPunishWish := some false }

/-- 2007도4171-1 (선고 20070823). 2005. 10. 1. 퇴직한 가정의학과장의 퇴직금 미지급에 대해 원심은 연봉제로 퇴직금이 중간정산된 것으로 믿었다며 고의를 부정하고 무죄를 선고했다. 대법원은 퇴직금 포함 약정이 체결되었다고 보기 어렵고, 체결되었더라도 퇴직금 지급의 효력이 없고 사전포기로 무효이므로 이를 내세운 거절은 다툴 만한 근거가 아니라며 파기환송했다(유죄 방향). -/
def «2007도4171-1» : Facts := { date := 20051001, kind := .severance, employee := some true, employer := some true, retired := some true, demanded := some true, unpaid := some true, extension := some false, disputeGround := some false }

/-- 2006도7329-1 (선고 20071130). 운수회사 운영자가 지입제를 직영제로 운영하려고 한 사실만으로 지입차주들이 근로자로 전환된다고 단정할 수 없다고 보아, 지입차주들을 근로자로 볼 수 없다고 한 원심의 무죄 판단을 수긍하고 검사의 상고를 기각하였다. -/
def «2006도7329-1» : Facts := { date := 20071130, kind := .wage, employee := some false, employer := some true }

/-- 2006도7329-2 (선고 20071130). 피고인이 지입차주 외 근로자들에게 임금 등을 지급하지 않았더라도 지급을 위해 최선의 노력을 다하였으나 채권자들의 압류에 따른 자금사정 등으로 지급기일 내에 지급할 수 없었던 불가피한 사정이 있었다고 보아 책임을 지울 수 없다고 한 원심 판단을 수긍하였다. 원심 무죄 유지. -/
def «2006도7329-2» : Facts := { date := 20071130, kind := .wage, employee := some true, employer := some true, unpaid := some true, unavoidable := some true }

/-- 2008도5984-1 (선고 20081009). 원심은 피고인이 사업장을 사실상 운영해 온 이상 사용자에 해당한다며 퇴직 운전기사(2006. 7. 31.경 퇴직)의 9개월분 임금 및 퇴직금 체불을 유죄로 보았다. 대법원은 피고인이 인사·급여·근로조건 결정 등 실질적 사용자 권한을 행사한 자료가 없고 다른 직원과 같은 급여 직원에 불과해 보여 사용자로 단정하기 어렵다며 심리미진을 이유로 파기환송하였다(무죄 -/
def «2008도5984-1» : Facts := { date := 20060731, kind := .wage, employee := some true, retired := some true, unpaid := some true }

/-- 2008도5984-2 (선고 20081009). 설령 피고인이 사업장을 운영한 것으로 보더라도 구조적이고 고질적인 경영난으로 피고인 자신을 포함한 전 직원 급여를 지급할 수 없었던 이상 적법행위 기대가능성이 없는 경우에 해당할 여지가 있으므로 원심이 이를 더 심리했어야 한다고 보아 파기환송하였다. -/
def «2008도5984-2» : Facts := { date := 20060731, kind := .wage, employee := some true, retired := some true, unpaid := some true }

/-- 2009도7908-1 (선고 20091112). 조합장인 피고인이 2006. 12. 27. 징계해고한 근로자의 퇴직금을 14일 내 지급하지 않았다는 공소사실에 대해, 원심은 해고 취소는 범죄성립 이후의 사정이라며 유죄로 보았다. 대법원은 해고처분 취소·복직발령으로 해고의 효력과 퇴직금지급의무가 소급 소멸하여 구성요건사실의 증명이 없게 되었다며 원심을 파기환송하였다(무죄 방향). -/
def «2009도7908-1» : Facts := { date := 20061227, kind := .severance, employee := some true, employer := some true, retired := some false, extension := some false }

/-- 2009도7722-2 (선고 20100527). 근로자들의 퇴사일(2008. 4. 5., 4. 6., 4. 9.)부터 14일이 경과하기 전인 2008. 4. 18. 회사가 파산선고를 받아 대표이사인 피고인이 임금·퇴직금 지급권한을 상실하였으므로 제109조 제1항의 죄책을 물을 수 없다고 한 원심의 무죄 판단을 수긍하고 검사의 상고를 기각하였다. event_date는 퇴사일 중 가장 이른 날. -/
def «2009도7722-2» : Facts := { date := 20080405, kind := .wage, employee := some true, employer := some false, retired := some true, unpaid := some true }

/-- 2009도2357-1 (선고 20110526). 근로자가 사직하거나 합의해지한 것이 아니라 2007. 8. 22. 근로계약기간 만료로 근로관계가 종료되었고 계속근로연수가 1년 이상이므로 퇴직금 지급의무가 있다는 원심 판단을 수긍하고 피고인 상고를 기각하였다. -/
def «2009도2357-1» : Facts := { date := 20070822, kind := .severance, employee := some true, employer := some true, retired := some true, unpaid := some true }

/-- 2009도2357-2 (선고 20110526). 연말정산 환급금은 근로자에게 귀속되어야 하는 금품으로서 근로기준법 제36조의 '일체의 금품'에 해당한다고 본 원심을 수긍하고, 근로자에 대한 부당이득반환채권이 있다는 피고인 주장 배척도 수긍하였다. -/
def «2009도2357-2» : Facts := { date := 20070822, kind := .wage, employee := some true, employer := some true, retired := some true, unpaid := some true, extension := some false }

/-- 2009도2357-3 (선고 20110526). 근로계약이 포괄임금계약으로서 포괄임금에 연월차휴가수당이 포함되어 있다고 본 원심 판단을 수긍하여 이 부분에 관한 검사의 상고를 기각하였다. -/
def «2009도2357-3» : Facts := { date := 20070822, kind := .wage, employee := some true, employer := some true, retired := some true, unpaid := some false }

/-- 2011도3015-1 (선고 20110908). 2006. 7. 18. 퇴직한 근로자의 2006년도 연말정산환급금 999,166원을 지급기일 연장 합의 없이 지급사유 발생일부터 14일 이내에 지급하지 않은 행위가 구 근로기준법 제112조 제1항, 제36조 위반죄에 해당한다고 본 원심을 수긍하였다. event_date는 퇴직일(환급금의 지급사유 발생일은 판결에 특정되지 않음). -/
def «2011도3015-1» : Facts := { date := 20060718, kind := .wage, employee := some true, employer := some true, retired := some true, unpaid := some true, extension := some false }

/-- 2009도8248-1 (선고 20111013). 퇴직금 분할 약정은 중간정산이 아닌 한 무효여서 퇴직금 지급의 효력이 없다는 원심 판단은 정당하다. 그러나 근로자들 요구로 분할 약정을 맺고 퇴직금 명목 금원을 구분 지급하였고, 근로자들이 퇴직 후 수개월간 이의·지급요구가 없었으며, 퇴직 후 공소 퇴직금 합계를 훨씬 초과하는 금원을 지급한 점 등에 비추어 지급의무 존부에 다툴 만한 근거가 있어 고의를 단정 -/
def «2009도8248-1» : Facts := { date := 20060531, kind := .severance, employee := some true, employer := some true, retired := some true, demanded := some false, unpaid := some true, disputeGround := some true }

/-- 2010도14693-1 (선고 20111027). 민사판결로 법정퇴직금과 중간정산액의 차액 1,620,484원 지급의무가 확정되었으나, 근로자가 중간정산에 이의 없이 수령·독촉하였고 다른 근로자들도 이의가 없었으며 6개월 촉탁 근로기간은 종전 근로관계와 단절된 것으로 볼 여지가 있어 피고인이 지급의무가 없다고 믿을 수 있었으므로 다툴 만한 근거가 있다고 보았다. 유효한 중간정산 약정이 없다는 사정만 중시해 -/
def «2010도14693-1» : Facts := { date := 20080914, kind := .severance, employee := some true, employer := some true, retired := some true, unpaid := some true, extension := some false, disputeGround := some true }

/-- 2011도10539-1 (선고 20111110). 처벌규정(제36조, 제43조, 제109조)은 위헌이 아니라고 보았다. 대표이사인 피고인이 무리하게 취항했다가 2008. 12. 1.경 운항을 중단하고 직원들에게 '투자유치가 될 것이니 기다려 달라'는 말만 했을 뿐 구체적 지급계획 설명이나 합의가 없었으므로 체불 방지 노력을 다했다고 볼 수 없다며 책임조각 주장을 배척한 원심을 수긍하였다. -/
def «2011도10539-1» : Facts := { date := 20111110, kind := .wage, employee := some true, employer := some true, retired := some true, unpaid := some true, unavoidable := some false }

/-- 2011도9077-1 (선고 20121115). 요양보호사는 기관을 통해서만 요양대상자를 맡을 수 있고, 근무시간·장소·내용이 회사 계약으로 정해지며, 근무상황일지 보고·대체근무 등 회사의 상당한 지휘·감독을 받고, 시간당 보수를 받을 뿐 손익을 부담하지 않으므로 근로자에 해당한다고 본 원심의 유죄 판단을 수긍하였다. -/
def «2011도9077-1» : Facts := { date := 20121115, kind := .wage, employee := some true, employer := some true, retired := some true, unpaid := some true }

/-- 2012도6537-1 (선고 20130926). 레미콘 사업부장으로 영입된 등기이사로서 8% 넘는 주식을 보유하고 사업부 운영에 상당한 재량과 독립적 권한을 행사한 점 등에 비추어 근로자로 쉽게 단정하기 어려운데도, 원심이 형식적·명목적 이사인지 충분히 심리하지 않고 근로자로 보아 유죄를 유지한 것은 임원의 근로자성 법리 오해·심리미진이라며 파기환송하였다(무죄 방향). -/
def «2012도6537-1» : Facts := { date := 20101015, kind := .wage, employer := some true, retired := some true, unpaid := some true }

/-- 2012도10902-1 (선고 20131226). 근로기준법 시행령 제7조의2는 퇴직급여법상 상시 근로자 수 산정에 적용되지 않고 해당 근로자의 전체 근무기간을 기준으로 해야 한다고 하면서, 급여대장상 상용·일용근로자 고용 현황과 사업 특성에 비추어 상시 근로자 5인 이상을 인정하여 유죄로 본 원심을 수긍하였다. -/
def «2012도10902-1» : Facts := { date := 20131226, kind := .severance, employee := some true, employer := some true, retired := some true, unpaid := some true }

/-- 2012도5875-1 (선고 20131226). 2003. 10. 20.~2010. 8. 15. 근무한 근로자의 퇴직금 10,184,097원 미지급 공소사실에 대해, 원심은 근로기준법 시행령 제7조의2에 따라 퇴직일 전 1개월 기준 상시 근로자 4인 이하로 보아 무죄를 유지하였다. 대법원은 위 시행령은 퇴직급여법 적용에 적용되지 않고 전체 근무기간을 기준으로 산정해야 한다며 검사 상고를 받아들여 파기환송 -/
def «2012도5875-1» : Facts := { date := 20100815, kind := .severance, employee := some true, employer := some true, retired := some true, unpaid := some true, extension := some false }

/-- 2011도12114-1 (선고 20140626). 교수들의 업무가 근로시간 산정이 어려운 단속적 업무라고 본 원심 판단은 수긍하기 어렵지만, 포괄임금계약이 근로시간 규제 등 강행법규를 위반하거나 근로자에게 불이익하여 무효라고 볼 증거가 없어 미달 법정수당 지급의무가 인정되지 않으므로, 해당 공소사실을 무죄로 본 원심은 결론에서 정당하다며 검사 상고를 기각하였다. -/
def «2011도12114-1» : Facts := { date := 20140626, kind := .wage, employee := some true, employer := some true, unpaid := some false }

theorem «2001도204-1_fail» : calibrated «2001도204-1» ≠ undetermined := by decide
theorem «2002도3666-1_ok» : calibrated «2002도3666-1» = unlawful := by decide
theorem «2002도5044-1_ok» : calibrated «2002도5044-1» = unlawful := by decide
theorem «2002도649-1_ok» : calibrated «2002도649-1» = lawful := by decide
theorem «2002도5679-1_fail» : calibrated «2002도5679-1» ≠ undetermined := by decide
theorem «2002도5721-1_ok» : calibrated «2002도5721-1» = lawful := by decide
theorem «2005도157-1_ok» : calibrated «2005도157-1» = unlawful := by decide
theorem «2005도4462-1_fail» : calibrated «2005도4462-1» ≠ unlawful := by decide
theorem «2005도4462-2_ok» : calibrated «2005도4462-2» = unlawful := by decide
theorem «2005도9230-1_ok» : calibrated «2005도9230-1» = lawful := by decide
theorem «2005도8364-2_ok» : calibrated «2005도8364-2» = unlawful := by decide
theorem «2006도300-1_ok» : calibrated «2006도300-1» = lawful := by decide
theorem «2007도97-1_ok» : calibrated «2007도97-1» = unlawful := by decide
theorem «2007도1807-1_ok» : calibrated «2007도1807-1» = unlawful := by decide
theorem «2007도1539-1_ok» : calibrated «2007도1539-1» = unlawful := by decide
theorem «2007도3436-1_ok» : calibrated «2007도3436-1» = lawful := by decide
theorem «2007도4171-1_ok» : calibrated «2007도4171-1» = lawful := by decide
theorem «2006도7329-1_ok» : calibrated «2006도7329-1» = unlawful := by decide
theorem «2006도7329-2_ok» : calibrated «2006도7329-2» = unlawful := by decide
theorem «2008도5984-1_fail» : calibrated «2008도5984-1» ≠ undetermined := by decide
theorem «2008도5984-2_fail» : calibrated «2008도5984-2» ≠ undetermined := by decide
theorem «2009도7908-1_ok» : calibrated «2009도7908-1» = unlawful := by decide
theorem «2009도7722-2_ok» : calibrated «2009도7722-2» = unlawful := by decide
theorem «2009도2357-1_ok» : calibrated «2009도2357-1» = lawful := by decide
theorem «2009도2357-2_ok» : calibrated «2009도2357-2» = lawful := by decide
theorem «2009도2357-3_ok» : calibrated «2009도2357-3» = unlawful := by decide
theorem «2011도3015-1_ok» : calibrated «2011도3015-1» = lawful := by decide
theorem «2009도8248-1_ok» : calibrated «2009도8248-1» = unlawful := by decide
theorem «2010도14693-1_ok» : calibrated «2010도14693-1» = unlawful := by decide
theorem «2011도10539-1_ok» : calibrated «2011도10539-1» = lawful := by decide
theorem «2011도9077-1_ok» : calibrated «2011도9077-1» = lawful := by decide
theorem «2012도6537-1_fail» : calibrated «2012도6537-1» ≠ undetermined := by decide
theorem «2012도10902-1_ok» : calibrated «2012도10902-1» = lawful := by decide
theorem «2012도5875-1_ok» : calibrated «2012도5875-1» = lawful := by decide
theorem «2011도12114-1_ok» : calibrated «2011도12114-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2001도204-1_literal_fails» : literal «2001도204-1» ≠ undetermined := by decide
theorem «2002도3666-1_literal_fails» : literal «2002도3666-1» ≠ unlawful := by decide
theorem «2002도5044-1_literal» : literal «2002도5044-1» = unlawful := by decide
theorem «2002도649-1_literal» : literal «2002도649-1» = lawful := by decide
theorem «2002도5679-1_literal_fails» : literal «2002도5679-1» ≠ undetermined := by decide
theorem «2002도5721-1_literal» : literal «2002도5721-1» = lawful := by decide
theorem «2005도157-1_literal_fails» : literal «2005도157-1» ≠ unlawful := by decide
theorem «2005도4462-1_literal_fails» : literal «2005도4462-1» ≠ unlawful := by decide
theorem «2005도4462-2_literal_fails» : literal «2005도4462-2» ≠ unlawful := by decide
theorem «2005도9230-1_literal» : literal «2005도9230-1» = lawful := by decide
theorem «2005도8364-2_literal» : literal «2005도8364-2» = unlawful := by decide
theorem «2006도300-1_literal» : literal «2006도300-1» = lawful := by decide
theorem «2007도97-1_literal_fails» : literal «2007도97-1» ≠ unlawful := by decide
theorem «2007도1807-1_literal» : literal «2007도1807-1» = unlawful := by decide
theorem «2007도1539-1_literal_fails» : literal «2007도1539-1» ≠ unlawful := by decide
theorem «2007도3436-1_literal» : literal «2007도3436-1» = lawful := by decide
theorem «2007도4171-1_literal» : literal «2007도4171-1» = lawful := by decide
theorem «2006도7329-1_literal» : literal «2006도7329-1» = unlawful := by decide
theorem «2006도7329-2_literal_fails» : literal «2006도7329-2» ≠ unlawful := by decide
theorem «2008도5984-1_literal_fails» : literal «2008도5984-1» ≠ undetermined := by decide
theorem «2008도5984-2_literal_fails» : literal «2008도5984-2» ≠ undetermined := by decide
theorem «2009도7908-1_literal» : literal «2009도7908-1» = unlawful := by decide
theorem «2009도7722-2_literal» : literal «2009도7722-2» = unlawful := by decide
theorem «2009도2357-1_literal» : literal «2009도2357-1» = lawful := by decide
theorem «2009도2357-2_literal» : literal «2009도2357-2» = lawful := by decide
theorem «2009도2357-3_literal» : literal «2009도2357-3» = unlawful := by decide
theorem «2011도3015-1_literal» : literal «2011도3015-1» = lawful := by decide
theorem «2009도8248-1_literal_fails» : literal «2009도8248-1» ≠ unlawful := by decide
theorem «2010도14693-1_literal_fails» : literal «2010도14693-1» ≠ unlawful := by decide
theorem «2011도10539-1_literal» : literal «2011도10539-1» = lawful := by decide
theorem «2011도9077-1_literal» : literal «2011도9077-1» = lawful := by decide
theorem «2012도6537-1_literal_fails» : literal «2012도6537-1» ≠ undetermined := by decide
theorem «2012도10902-1_literal» : literal «2012도10902-1» = lawful := by decide
theorem «2012도5875-1_literal» : literal «2012도5875-1» = lawful := by decide
theorem «2011도12114-1_literal» : literal «2011도12114-1» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2001도204-1", «2001도204-1», undetermined),
  ("2002도3666-1", «2002도3666-1», unlawful),
  ("2002도5044-1", «2002도5044-1», unlawful),
  ("2002도649-1", «2002도649-1», lawful),
  ("2002도5679-1", «2002도5679-1», undetermined),
  ("2002도5721-1", «2002도5721-1», lawful),
  ("2005도157-1", «2005도157-1», unlawful),
  ("2005도4462-1", «2005도4462-1», unlawful),
  ("2005도4462-2", «2005도4462-2», unlawful),
  ("2005도9230-1", «2005도9230-1», lawful),
  ("2005도8364-2", «2005도8364-2», unlawful),
  ("2006도300-1", «2006도300-1», lawful),
  ("2007도97-1", «2007도97-1», unlawful),
  ("2007도1807-1", «2007도1807-1», unlawful),
  ("2007도1539-1", «2007도1539-1», unlawful),
  ("2007도3436-1", «2007도3436-1», lawful),
  ("2007도4171-1", «2007도4171-1», lawful),
  ("2006도7329-1", «2006도7329-1», unlawful),
  ("2006도7329-2", «2006도7329-2», unlawful),
  ("2008도5984-1", «2008도5984-1», undetermined),
  ("2008도5984-2", «2008도5984-2», undetermined),
  ("2009도7908-1", «2009도7908-1», unlawful),
  ("2009도7722-2", «2009도7722-2», unlawful),
  ("2009도2357-1", «2009도2357-1», lawful),
  ("2009도2357-2", «2009도2357-2», lawful),
  ("2009도2357-3", «2009도2357-3», unlawful),
  ("2011도3015-1", «2011도3015-1», lawful),
  ("2009도8248-1", «2009도8248-1», unlawful),
  ("2010도14693-1", «2010도14693-1», unlawful),
  ("2011도10539-1", «2011도10539-1», lawful),
  ("2011도9077-1", «2011도9077-1», lawful),
  ("2012도6537-1", «2012도6537-1», undetermined),
  ("2012도10902-1", «2012도10902-1», lawful),
  ("2012도5875-1", «2012도5875-1», lawful),
  ("2011도12114-1", «2011도12114-1», unlawful)
]

end VJK.Labor.WageSettlement.Calibration

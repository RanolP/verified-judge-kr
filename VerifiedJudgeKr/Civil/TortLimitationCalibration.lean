import VerifiedJudgeKr.Civil.TortLimitation

/-!
# 불법행위 손해배상청구권 소멸시효 보정용 판례 (2000~2014년 선고)

`scripts/tort766/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Civil.TortLimitation.Calibration

open Verdict

/-- 2000다11836-1 (선고 20010119). 사고 당시 만 2세 유아인 피해자의 좌족부 변형이 고정되어 후유장해가 판명된 1998년 1월경(추정: 연·월만 기재) 비로소 법정대리인이 현실화된 손해를 알았다고 보아 그때를 기산점으로 한 원심을 수긍. 보험사의 채무부존재확인(시효소멸 전제) 청구를 기각한 원심 유지. -/
def «2000다11836-1» : Facts := { date := 20010119, decided := 20010119, know := some 19980101, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2000다57856-1 (선고 20010424). 목포 침수피해에 대한 국가·목포시의 배상책임에서 예산회계법 제96조의 5년 시효가 적용된다고 보아 1990. 7. 28. 이전 손해는 시효완성, 그 이후 1996년 1월경까지의 손해만 인정한 원심을 유지. 민법 제766조 제2항 10년 시효 적용 주장 배척. -/
def «2000다57856-1» : Facts := { date := 20010424, decided := 20010424, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 2001다9496-1 (선고 20010904). 1992. 3. 12. 교통사고로 식물인간 상태가 된 원고가 전소 감정상 여명(1998. 4. 30.)을 넘어 생존하자 1999. 4. 15. 후발손해 배상 소를 제기. 후발손해는 합의 당시 예상할 수 없었으므로 종전 예측 여명기간 경과 시부터 시효가 진행하고 3년 내 제소되었다는 원심을 수긍. -/
def «2001다9496-1» : Facts := { date := 19920312, decided := 20010904, act := some 19920312, know := some 19980430, claim := some 19990415, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 99다42797-1 (선고 20010914). 후발손해의 시효는 원고의 증상이 호전되기 시작한 시점(사고 후 4년 여 경과 후, 구체적 날짜 미특정)부터 진행하고 그로부터 3년 내인 1997. 9. 27. 제소되어 시효 미완성. 원심이 종전 여명기간 경과 시점에 알았다고 단정한 설시는 부적절하나 결론은 정당하다고 하여 피고 상고 기각. -/
def «99다42797-1» : Facts := { date := 19920924, decided := 20010914, act := some 19920924, claim := some 19970927, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2000다16893-1 (선고 20010925). 관행어장은 1987. 10. 12. 탄도방조제 착공으로 피해가 시작되어 1994년 1월경 기능을 완전히 상실하였고, 원고 등은 소 제기일 1993. 5. 6. 이전까지 손해를 현실적·구체적으로 인식하지 못하였다고 보아 시효항변을 배척한 원심을 수긍. 단기시효는 사전보상 없는 사업 착수를 안 때가 아니라 권리 소멸을 인식한 때부터 진행. -/
def «2000다16893-1» : Facts := { date := 19871012, decided := 20010925, act := some 19871012, claim := some 19930506, knowUnknown := some true, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2000다16893-2 (선고 20010925). 민법 제766조 제2항의 10년은 소멸시효기간이므로 제척기간임을 전제로 시효중단 법리가 적용되지 않는다는 피고 주장 배척. -/
def «2000다16893-2» : Facts := { date := 19871012, decided := 20010925, act := some 19871012, claim := some 19930506, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2002다11441-1 (선고 20020614). 주식·경영권 양수인과 새 경영진이 실사로 부실채권액을 확인한 1996. 12. 20. 금고가 손해 및 가해자를 알았고, 불법행위 청구를 선택적으로 추가한 2000. 2. 23.에는 3년이 경과하여 시효완성. 상법 제399조에 기한 소 제기는 불법행위 청구권의 시효를 중단하지 않는다는 원심 유지. -/
def «2002다11441-1» : Facts := { date := 20020614, decided := 20020614, know := some 19961220, claim := some 20000223, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2000다22249-1 (선고 20020628). 1992. 4. 22. 긴급구속 당시 원고는 범죄사실·구속이유 미고지 및 변호인 조력권 침해를 알았으므로 그때부터 시효가 진행하고, 형사재판 확정 시까지 진행하지 않는다고 볼 사정이 없음. 그로부터 3년 경과 후 제소(제소일 미기재)되어 시효완성이라는 원심 유지. -/
def «2000다22249-1» : Facts := { date := 19920422, decided := 20020628, act := some 19920422, know := some 19920422, knowUnknown := some false, pastHistory := some false, minorSexual := some false }

/-- 2001다60392-1 (선고 20030725). 원고의 권리행사가 피고 소속 교도관들에 의해 사실상 불가능 또는 현저히 곤란하게 되었다는 이유로 피고(대한민국)의 소멸시효 주장을 신의칙 위반의 권리남용으로 배척한 원심을 수긍. 불법행위일은 명시되지 않음(지연손해금 기산일 1992. 8. 17.). -/
def «2001다60392-1» : Facts := { date := 20030725, decided := 20030725, stateMoney := some true, pastHistory := some false, minorSexual := some false, abuse := some true }

/-- 2002다72156-1 (선고 20031128). 대통령 담화(1988. 11. 26.)에 따른 신뢰는 그 대통령이 후속조치 없이 퇴임한 1993. 2. 24. 상실되어 손해배상청구권이 발생하였고, 1993. 2. 25.부터 5년이 지난 2001. 9. 15. 제소되어 시효소멸. 제16대 국회 개원 후 1년여 경과 시점에 청구권이 발생했다고 본 원심을 파기환송. -/
def «2002다72156-1» : Facts := { date := 19930224, decided := 20031128, act := some 19930224, claim := some 20010915, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 2004다71881-1 (선고 20050513). 장기시효 기산점은 만기 전역으로 손해가 현실화된 1959. 8. 1.이지 참전사실 확인일(1999. 3. 11.)이 아니며, 국가의 시효 주장을 권리남용으로 볼 특별한 사정도 없음. 확인일을 기산점으로 보더라도 3년 경과 후인 2002. 12. 12. 제소되었으므로 단기시효 완성 여부도 심리했어야 한다며 원심 파기환송. 판결은 민법 제766조 제2항을 언급 -/
def «2004다71881-1» : Facts := { date := 19590801, decided := 20050513, act := some 19590801, know := some 19990311, claim := some 20021212, knowUnknown := some false, stateMoney := some true, pastHistory := some false, minorSexual := some false, abuse := some false }

/-- 2003다6774-1 (선고 20051007). 원심은 자배법 제33조를 적용해 보험금 전액이 시효소멸했다고 판단했으나, 대법원은 자배법 제9조 직접청구권은 강제보험금 범위에 한하고, 상법 제724조 제2항 직접청구권은 손해배상채무의 병존적 인수로서 민법 제766조 제1항의 3년 시효가 적용된다며 파기환송. 3년 시효 완성 여부는 환송심에서 판단. -/
def «2003다6774-1» : Facts := { date := 20051007, decided := 20051007, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2005다32913-1 (선고 20061027). 원고가 1994. 2. 3. 맡긴 자기앞수표의 행방을 은행 직원들이 부인하여 알 수 없었고, 2002. 10. 2. 소 제기 후 은행이 제출한 대출서류로 비로소 유용을 짐작하여 2003. 8. 20.자 준비서면으로 사용자책임을 주장하였으므로 그때 손해 및 가해자를 안 것으로 봄. 시효항변을 배척한 원심 결론 유지. -/
def «2005다32913-1» : Facts := { date := 19940203, decided := 20061027, act := some 19940203, know := some 20030820, claim := some 20030820, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2004다63354-1 (선고 20061222). 상법 제401조 책임은 제3자 보호를 위한 특수한 법정책임이므로 민법 제766조 제1항이 적용되지 않고 민법 제162조 제1항의 10년 시효가 적용된다며 단기시효 항변을 배척한 원심 유지. -/
def «2004다63354-1» : Facts := { date := 20061222, decided := 20061222, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2005다28082-1 (선고 20070111). 원심은 실사 결과 구조조정방안 발표(1999. 11. 2.) 또는 실사결과 공식발표(1999. 11. 4.) 이전에 알았다고 보아 시효완성 판단. 대법원은 원고가 손해배상청구 가능성을 안 시점은 적어도 증권선물위원회 징계건의(2000. 9. 18.경) 내지 재경부장관 징계처분(2001. 1. 2.경) 이후라며 파기환송. 제소일은 판결문에 기재 없음. -/
def «2005다28082-1» : Facts := { date := 20070111, decided := 20070111, know := some 20000918, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2005다55312-1 (선고 20071116). 1987. 5.경 위조서류로 원고 명의 이전등기가 되었으나, 피고(경기도)가 제기한 말소등기 소송의 판결이 확정된 2000. 9. 8.에 비로소 손해가 현실화되었으므로 그날이 '불법행위를 한 날'이고 손해 및 가해자를 안 날도 그 무렵이라는 원심을 수긍하여 시효항변 배척. 제소일은 판결문에 기재 없음. -/
def «2005다55312-1» : Facts := { date := 20000908, decided := 20071116, act := some 20000908, know := some 20000908, knowUnknown := some false, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 2005다65579-1 (선고 20080118). 1999. 11. 4. 실사결과 발표 및 다음날 언론보도만으로는 분식회계에 누가 관여했는지 알았다고 보기 어렵고, 소 제기일 2002. 12. 7.부터 역산한 1999. 12. 7. 이전에 원고가 피고 1, 4의 분식회계 가담을 알았다는 자료가 없다며 시효항변을 배척한 원심 유지. -/
def «2005다65579-1» : Facts := { date := 20080118, decided := 20080118, claim := some 20021207, knowUnknown := some true, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2005다65579-2 (선고 20080118). 상법 제401조 책임에는 민법 제766조 제1항이 적용되지 않고 10년 시효가 적용된다며 피고 2, 3, 5의 단기시효 주장 배척. -/
def «2005다65579-2» : Facts := { date := 20080118, decided := 20080118, claim := some 20021207, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2006다82601-1 (선고 20080214). 상법 제401조 책임은 10년 시효이고 민법 제766조 제1항이나 주식회사의 외부감사에 관한 법률 제17조 제7항의 단기시효가 적용되지 않는다는 원심 판단 정당. 다만 다른 쟁점(감사의 중과실, 차환사채 손해)으로 원심 파기. -/
def «2006다82601-1» : Facts := { date := 20080214, decided := 20080214, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2005다60369-1 (선고 20080228). 상법 제401조 책임에는 민법 제766조 제1항 및 외부감사법 제17조 제7항의 단기시효가 적용되지 않고 10년 시효가 적용된다는 원심 판단 정당. -/
def «2005다60369-1» : Facts := { date := 20080228, decided := 20080228, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2005다60369-2 (선고 20080228). 원고 직원이 검찰 조사를 받을 무렵인 2000. 9. 20.경 비로소 원고가 손해 및 가해자를 현실적·구체적으로 인식했다는 원심 사실인정을 정당하다고 하여 피고 9, 10의 상고 기각(시효 미완성 결론 유지). 제소일은 판결문에 기재 없음. -/
def «2005다60369-2» : Facts := { date := 20080228, decided := 20080228, know := some 20000920, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2006다36905-1 (선고 20080228). 원심은 중앙회 검사(1996. 3. 4.)·은행감독원 검사(1997. 6.) 결과 통지로 사고가 발각되었다고 보고 변상지침 시행일 2000. 1. 10.부터 3년 경과로 변상책임이 소멸했다고 판단. 대법원은 이사장이 공동불법행위자인 이상 다른 임원 등이 안 때부터 진행한다며 심리미진으로 파기환송. -/
def «2006다36905-1» : Facts := { date := 20080228, decided := 20080228, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2006다70929-1 (선고 20080327). ① 1987. 1. 9.부터 1987. 4. 1.까지 감금·가혹행위, ② 협박·세뇌, ③ 1998. 12.경까지 감시·관리, ④ 출국금지 중 반소제기일로부터 역산 5년 전 부분은 구 예산회계법 제96조의 5년 시효 완성. 각 행위는 별개의 불법행위로 시효도 각각 진행. 피고 1은 석방 후 비교적 자유롭게 활동했으므로 권리남용 주장 배척. 반소제기일은 판결문 -/
def «2006다70929-1» : Facts := { date := 19870109, decided := 20080327, act := some 19870109, stateMoney := some true, minorSexual := some false, abuse := some false }

/-- 2006다70929-2 (선고 20080327). 출국금지 중 반소제기 시점부터 역산하여 5년 이후에 속하는 부분은 시효 미완성이라는 원심 유지. -/
def «2006다70929-2» : Facts := { date := 20080327, decided := 20080327, stateMoney := some true, minorSexual := some false }

/-- 2006다35865-1 (선고 20080417). 가해 아파트가 1995. 11. 20. 사용승인을 받았고 철거의무를 부과할 정도의 위법성은 아니므로, 원고들은 그 무렵 일조방해로 인한 재산상·정신적 손해를 모두 알았고 그로부터 3년 경과로 시효완성이라는 원심 유지(다수의견). 반대의견은 정신적 손해의 위자료청구권은 가해 건물 존속 중 날마다 개별 진행한다고 봄. -/
def «2006다35865-1» : Facts := { date := 19951120, decided := 20080417, act := some 19951120, know := some 19951120, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2006다30440-1 (선고 20080424). 원심은 불법구금이 구속영장 집행 시(1999. 12. 11.) 종료되고 형사 제1심이 긴급체포 위법을 판단한 2000. 5. 23.에는 알았다며 시효완성으로 판단. 대법원은 긴급체포 적법성은 법적 평가가 불확실하고 형사재판에서 계속 다투어졌으므로 관련 형사판결 확정 시 비로소 알았다고 보아 파기환송(확정일 미기재). act_date는 불법상태 종료일. -/
def «2006다30440-1» : Facts := { date := 19991211, decided := 20080424, act := some 19991211, knowUnknown := some true, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 2007다76221-1 (선고 20080424). 변상규정의 감축된 시효기간은 민사상 손해배상청구에도 적용되고, 원고 농협은 징계처분일인 2001. 8. 23.경 이미 손해 발생을 알았으므로 그때부터 3년 시효가 진행하여 완성되었다는 원심 유지. 제소일 미기재. -/
def «2007다76221-1» : Facts := { date := 20080424, decided := 20080424, know := some 20010823, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2004다33469-1 (선고 20080529). 1951. 2. 9.~11. 국군이 주민 수백 명을 사살한 거창사건에 대해, 원고들은 적어도 중앙고등군법회의 유죄판결 선고 시(1951. 12. 16.) 손해와 가해자를 알았고 그로부터 3년 경과로 단기시효 완성. 국가가 권리행사를 곤란하게 하거나 시효 불원용 태도를 보인 특별한 사정이 없어 시효항변이 권리남용이 아니라는 원심 유지. 소 제기일 2001.  -/
def «2004다33469-1» : Facts := { date := 19510209, decided := 20080529, act := some 19510209, know := some 19511216, claim := some 20010217, knowUnknown := some false, stateMoney := some true, pastHistory := some true, minorSexual := some false, abuse := some false }

/-- 2004다33469-2 (선고 20080529). 1960년대 초부터 1970년대 말까지의 불법행위(위령비 훼손, 임용 배제, 감시 등)에 대한 배상청구권은 구 예산회계법 제96조의 5년 시효가 완성되었고, 소 제기일 2001. 2. 17.부터 역산 5년 내 가해행위나 법률상 장애사유도 없다는 원심 유지. -/
def «2004다33469-2» : Facts := { date := 19610518, decided := 20080529, claim := some 20010217, stateMoney := some true, pastHistory := some true, minorSexual := some false, abuse := some false, act := some 19610518 }

/-- 2007다36445-1 (선고 20080612). 1970. 11. 26. 위법한 보존등기가 되었으나, 소유권 상실 손해는 제3자에 대한 말소청구 소송이 패소 확정된 2004. 2. 27. 현실화되었으므로 그날이 시효 기산점이라는 원심 결론 유지. 등기부 취득시효 완성 시에 손해가 현실화된 것이 아니다. -/
def «2007다36445-1» : Facts := { date := 20040227, decided := 20080612, act := some 20040227, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2008다21518-1 (선고 20080710). 원심은 2차 수술일 2002. 5. 20.경 손해를 알 수 있었다며 시효완성으로 보았으나, 대법원은 같은 부위 재발 사정만으로 그 당시 재발과 손해를 현실적·구체적으로 인식했다고 단정할 수 없고 증명책임은 시효이익 주장자에게 있다며 파기환송. 제소일 미기재. -/
def «2008다21518-1» : Facts := { date := 20020422, decided := 20080710, act := some 20020422, knowUnknown := some true, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2005다51471-1 (선고 20081211). 이사·감사의 회사에 대한 임무해태 책임은 위임관계로 인한 채무불이행책임이므로 민법 제766조 제1항이 적용되지 않는다며 피고들의 단기시효 주장을 배척한 원심 유지. -/
def «2005다51471-1» : Facts := { date := 20081211, decided := 20081211, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2007다65245-1 (선고 20090130). 원고가 경고장 발송·가처분신청을 했더라도 피고들이 자신의 등록 실용신안권에 기한 실시라고 다투어 가처분이 기각되었고, 피고 1의 실용신안등록 무효 특허법원 판결이 확정된 2005. 1. 28.에야 손해배상청구 가능성을 알았다고 보아 시효항변을 배척한 원심 유지. -/
def «2007다65245-1» : Facts := { date := 20090130, decided := 20090130, know := some 20050128, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2009다2545-1 (선고 20090514). 원고는 피고 회사가 제기한 요양승인처분 취소소송이 피고 회사 패소로 확정된 2003. 8.경(일자 추정)에야 불법행위 요건사실을 현실적·구체적으로 인식하여 손해배상청구가 사실상 가능하게 되었다는 원심 판단을 수긍하여 피고 회사 상고 기각. 부당처우는 1999. 8.경. -/
def «2009다2545-1» : Facts := { date := 19990801, decided := 20090514, know := some 20030801, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false, act := some 19990801 }

/-- 2008다88832-1 (선고 20091015). 2001. 7. 17.부터 2002. 10. 14.까지 6억 원을 갈취당한 피해자는 수사기관에 갈취 사실을 밝힌 2003. 11. 19.에는 손해 및 가해자를 알았고, 그로부터 3년이 지난 후 소가 제기되어 시효소멸(형사판결 확정 시부터 진행한다는 주장 배척). 시효항변이 권리남용이라고 볼 사정도 없음. 제소일 미기재(채권양도 2007. 8. 28.). -/
def «2008다88832-1» : Facts := { date := 20010717, decided := 20091015, act := some 20010717, know := some 20031119, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false, abuse := some false }

/-- 2009다79897-1 (선고 20100211). 2000. 7. 25. 청소년수련원 숙소에서 만 15세 원고가 간음당한 사건에서, 법정대리인이 피해사실과 가해자를 알았다는 증거가 없으므로 원고가 성년이 된 2005. 4. 25.경까지 단기시효가 진행하지 않았다는 원심 판단을 수긍. 제소일 미기재. -/
def «2009다79897-1» : Facts := { date := 20000725, decided := 20100211, act := some 20000725, majority := some 20050425, knowUnknown := some true, stateMoney := some false, pastHistory := some false, minorSexual := some true }

/-- 2009다86147-1 (선고 20100311). 1988. 1. 10. 선임병 구타 후 자살한 사건에서 원심은 군 수사대가 자살 동기를 애인 변심으로 단정·통보해 권리행사를 곤란하게 했다며 시효항변을 권리남용으로 배척. 대법원은 부실수사나 수사방향 의혹 정도로는 은폐·방해로 볼 수 없다며 파기환송(시효완성 방향). 기간 계산의 구체적 판단은 판결문에 없음. -/
def «2009다86147-1» : Facts := { date := 19880110, decided := 20100311, act := some 19880110, stateMoney := some true, pastHistory := some false, minorSexual := some false, abuse := some false }

/-- 2009다99105-1 (선고 20100429). 2002. 8. 26. 사고, 2002. 9. 4. 추간판탈출증 진단 시 손해를 알았다는 기산점 판단은 수긍. 그러나 피고 보험자가 시효 완성 전 2003. 1. 25., 2003. 2. 28., 2005. 9. 23., 2005. 9. 26. 치료비를 의료기관에 직접 지급한 것은 손해배상채무 전체의 승인이므로 일실수입·위자료에도 시효중단 효력이 미친다며  -/
def «2009다99105-1» : Facts := { date := 20020826, decided := 20100429, act := some 20020826, know := some 20020904, claim := some 20030125, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2010다7577-1 (선고 20100527). 배임 공모가담(2002년 9월~2003년 2월, act_date는 시작월 1일로 추정)에 대해 피고가 혐의를 극력 부인하고 형사 1심(2005. 7. 15.)에서 무죄였으므로 원고는 빨라도 항소심 유죄판결 선고일 2006. 7. 26.에 가해자를 알았고, 그로부터 3년 내인 2008. 7. 7. 제소되어 시효 미완성. 원심은 기소일 2004. 4. 22.을 -/
def «2010다7577-1» : Facts := { date := 20020901, decided := 20100527, act := some 20020901, know := some 20060726, claim := some 20080707, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2008다15865-1 (선고 20100909). 재임용거부처분을 다툴 수 없다는 종전 대법원 견해(2004. 4. 22. 전원합의체로 변경)는 손해배상청구의 법률상 장애사유가 아니므로 시효가 개정 교육공무원법 시행일 2005. 1. 27.부터 진행한다는 주장을 배척하고, 종전 견해의 존재를 이유로 국가의 시효 주장이 신의칙에 반한다는 주장도 배척한 원심 유지. 재임용거부일·제소일·적용 시효기간은 판결문에 -/
def «2008다15865-1» : Facts := { date := 20100909, decided := 20100909, stateMoney := some true, pastHistory := some false, minorSexual := some false, abuse := some false }

/-- 2010다48561-1 (선고 20101014). 주범의 편취행위가 인정되지 않는 한 방조자인 피고에게 손해배상을 구하기 어려운 특수한 사정이 있으므로, 관련 형사판결이 확정된 2006. 4. 14. 비로소 손해 등을 현실적·구체적으로 인식하였다는 원심 판단을 수긍. 보증금 지급은 2002. 8. 15.~9. 5. 제소일 미기재. -/
def «2010다48561-1» : Facts := { date := 20020815, decided := 20101014, act := some 20020815, know := some 20060414, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2010다71592-1 (선고 20101209). 원심은 폭행 다음날 2005. 2. 23. 손해를 알았다며 3년 경과 후 2008. 3. 12. 제소로 시효완성 판단. 대법원은 무고죄가 유죄가 되면 손해배상청구가 사실상 불가능하므로 무고죄 무죄판결이 확정된 때(상고기각 2007. 10. 11.)부터 시효가 진행한다며 파기환송. -/
def «2010다71592-1» : Facts := { date := 20050222, decided := 20101209, act := some 20050222, know := some 20071011, claim := some 20080312, knowUnknown := some false, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 2010다67500-1 (선고 20110113). 원심은 원고 보험사가 공동불법행위자 간 구상권을 대위취득했다며 10년 시효를 적용해 항변을 배척. 대법원은 피보험자가 공동불법행위자가 아니므로 원고는 피보험자의 손해배상채권 자체를 취득하고, 피보험자가 손해 및 가해자를 안 때부터 민법 제766조 제1항의 3년 시효가 진행하므로 그 시점을 심리하라며 파기환송. 사고일 2004. 11. 19. -/
def «2010다67500-1» : Facts := { date := 20041119, decided := 20110113, act := some 20041119, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2010다13282-1 (선고 20110310). 원심은 신설회사 설립일 2004. 1. 2.경 손해 및 가해자를 알았다며 3년 경과 후 2009. 10. 12. 추가된 위자료청구가 시효소멸했다고 판단. 대법원은 신설회사 설립만으로 위장폐업과 실질적 사주의 가해를 알았다고 단정할 수 없고, 2007. 3. 21. 고발, 피고의 부인, 2008. 2. 22. 유죄판결 확정 등을 고려해 인식 시점을 더 심리하 -/
def «2010다13282-1» : Facts := { date := 20040101, decided := 20110310, act := some 20040101, claim := some 20091012, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2007다83991-2 (선고 20110526). 원심은 태풍으로 크레인이 전파된 사고일에 원고가 손해 및 가해자를 알았다고 보고, 사고일로부터 3년이 넘은 2007. 2. 1. 제기된 공작물책임 예비적 청구는 단기시효 완성으로 판단했고 대법원은 이를 지지. 사고일의 구체적 날짜는 판결문에 기재되지 않아 act_date·know_date는 null(둘 다 사고일). -/
def «2007다83991-2» : Facts := { date := 20110526, decided := 20110526, claim := some 20070201, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2009다72599-1 (선고 20110630). 1950. 8. 5.경부터 8. 26.경까지 집단 총살(act_date는 시작일 '경'). 과거사정리위원회 진실규명결정일 2007. 11. 27.까지는 객관적으로 권리를 행사할 수 없는 장애사유가 있었고, 처형자 명부를 3급 비밀로 지정해 진상을 은폐한 국가의 시효 항변은 신의칙 위반. 시효항변을 받아들여 청구를 기각한 원심을 파기환송. -/
def «2009다72599-1» : Facts := { date := 19500805, decided := 20110630, act := some 19500805, claim := some 20080617, stateMoney := some true, pastHistory := some true, minorSexual := some false, abuse := some true }

/-- 2009다66969-1 (선고 20110908). 원심은 사건 발생 후 5년이 지난 1954. 12. 24.경 장기시효 완성, 헌법소원 청구일 2000. 3. 18.부터 3년 경과로 단기시효도 완성되었다고 보고 권리남용 주장을 배척. 대법원은 과거사정리위원회 진실규명결정일 2007. 6. 26.까지 객관적 장애사유가 있었고 진상을 은폐·조작한 국가의 시효항변은 신의칙 위반이라며 이 부분을 파기환송. -/
def «2009다66969-1» : Facts := { date := 19491224, decided := 20110908, act := some 19491224, claim := some 20080710, stateMoney := some true, pastHistory := some true, minorSexual := some false, abuse := some true }

/-- 2009다66969-2 (선고 20110908). 은폐·체포 행위는 사건 직후나 1960년 무렵(act_date는 '추정')에 이루어져 그로 인한 손해배상청구권은 시효로 소멸했고, 그 후의 계속적 불법행위는 인정되지 않는다는 원심 판단을 정당하다고 하여 이 부분 상고기각. -/
def «2009다66969-2» : Facts := { date := 19600101, decided := 20110908, act := some 19600101, claim := some 20080710, stateMoney := some true, pastHistory := some true, minorSexual := some false, abuse := some false }

/-- 2008다16776-2 (선고 20110929). 파기환송하면서 부가 판단: AIDS 잠복기는 약 10년으로 길고 HIV 감염과 AIDS 발병은 구별되므로 AIDS 환자가 되었다는 손해는 실제 AIDS 환자가 되었을 때 현실적으로 발생하였다고 볼 여지가 있다며, 환송심이 이를 살펴 소멸시효 완성 여부를 심리하도록 지적. -/
def «2008다16776-2» : Facts := { date := 20110929, decided := 20110929, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2011다36091-1 (선고 20111013). 망인 사망일 1991. 2. 3.부터 5년이 훨씬 지난 2009. 12. 10. 소 제기. 함구명령·부실 조사로 유족은 군의문사진상규명위원회 2009. 3. 16. 진상규명결정으로 비로소 불법행위를 알았거나 알 수 있었으므로 그 전까지 객관적 장애가 있었고, 국가의 시효항변은 권리남용이라는 원심 판단을 지지. -/
def «2011다36091-1» : Facts := { date := 19910203, decided := 20111013, act := some 19910203, know := some 20090316, claim := some 20091210, knowUnknown := some false, stateMoney := some true, pastHistory := some false, minorSexual := some false, abuse := some true }

/-- 2011다54709-1 (선고 20111027). 1980년 10~11월 불법구금·고문, 시효는 불법구금에서 벗어난 1980. 11. 26.부터 기산되어 5년이 훨씬 지난 2009. 6. 5. 소 제기로 완성. 정치적 상황은 사실상 장애에 불과하고, 국무총리 사과·국방부 과거사위 보고서·특별법 제정은 시효이익 포기가 아니며, 적어도 5공특위 국정조사결과보고서 채택일 1990. 7. 12.부터는 객관적 장애 -/
def «2011다54709-1» : Facts := { date := 19801126, decided := 20111027, act := some 19801126, claim := some 20090605, stateMoney := some true, pastHistory := some false, minorSexual := some false, abuse := some false }

/-- 2011다54686-2 (선고 20111110). 원고가 무고·간통으로 기소되어 있는 동안에는 강간으로 인한 손해배상청구가 사실상 불가능하므로 무죄판결 확정일 2004. 9. 24.부터 단기시효 진행. 2007. 9. 21. 지급명령 신청이 2007. 11. 13. 각하되었으나 6개월 내 2008. 3. 18. 소를 제기했으므로 민법 170조 2항에 따라 2007. 9. 21. 시효중단. 피고 시효항변 배 -/
def «2011다54686-2» : Facts := { date := 20000221, decided := 20111110, act := some 20000221, know := some 20040924, claim := some 20070921, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2011다83189-1 (선고 20120329). 원고들이 각 다세대주택 소유권을 취득할 당시 이미 소외인이 가해자라는 사실을 알았다고 보기 어렵다며 피고들의 소멸시효 완성 주장을 배척한 원심을 지지. 판결문에 구체적 날짜는 기재되지 않음. -/
def «2011다83189-1» : Facts := { date := 20120329, decided := 20120329, knowUnknown := some true, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2009다33754-1 (선고 20120413). 군무원의 직무상 불법행위로 1977. 10. 12. 납북. 본인이 그날 손해·가해자를 알았더라도 납북상태에서는 권리행사가 객관적으로 불가능하므로 민법 166조 1항에 따라 시효가 진행하지 않는다(실종선고 확정 2005. 8. 23. 후 상속인 행사 가능). 불법행위일부터 시효가 진행한다고 보아 완성을 인정한 원심을 파기. 소 제기일은 판결문에 없음. -/
def «2009다33754-1» : Facts := { date := 19771012, decided := 20120413, act := some 19771012, know := some 19771012, knowUnknown := some false, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 2009다33754-2 (선고 20120413). 처이자 자녀들의 법정대리인인 원고 1이 1977. 10. 13.경 손해 및 가해자를 알았으므로 다음날부터 3년이 지난 1980. 10. 14. 단기시효 완성. 시효완성 전 국가가 권리행사를 곤란하게 했다거나 객관적 장애가 있었다고 보기 어려워 시효항변은 권리남용이 아니라는 원심 결론 지지. -/
def «2009다33754-2» : Facts := { date := 19771012, decided := 20120413, act := some 19771012, know := some 19771013, knowUnknown := some false, stateMoney := some true, pastHistory := some false, minorSexual := some false, abuse := some false }

/-- 2012다20475-1 (선고 20120712). 대표이사가 2006. 12. 22. 이사회결의 없이 채무면제. 동석한 감사는 부작위에 의한 방조로 공동불법행위자이므로 감사가 안 때부터 시효가 진행한다고 볼 수 없고, 다른 각자 대표이사 등 회사의 이익을 정당하게 보전할 권한 있는 자가 안 때를 기산점으로 다시 판단하라며, 감사가 안 때부터 시효완성을 인정한 원심을 파기환송. -/
def «2012다20475-1» : Facts := { date := 20061222, decided := 20120712, act := some 20061222, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2010다54566-1 (선고 20120830). 원심은 물품 공급 시(1999. 9. 7.~11. 4.)를 기산점으로 5년 경과를 이유로 시효완성 판단. 대법원은 부가가치세를 부과·징수할 수 없는 손해는 부과처분 취소판결 확정일 2004. 8. 30.에 현실화되었으므로 그때가 기산점이라며 파기. 2006. 8. 31. 소 제기. 원고가 국가인 사건이라 state_money(피고 국가) 해당 없음. -/
def «2010다54566-1» : Facts := { date := 20040830, decided := 20120830, act := some 20040830, claim := some 20060831, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2010다54566-2 (선고 20120830). 원심은 물품 공급 시(1999. 6.~9.)를 기산점으로 시효완성 판단. 대법원은 진도에 대한 부과처분 취소판결 확정일 2005. 2. 18.에 손해가 현실화되었으므로 그때가 기산점이라며 파기. -/
def «2010다54566-2» : Facts := { date := 20050218, decided := 20120830, act := some 20050218, claim := some 20060831, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2012다202819-2 (선고 20130516). 망 소외 2는 1950. 10. 24., 망 소외 1은 1950. 11. 10. 경찰에 사살되었다는 원고 주장(act_date는 앞선 날). 국가에 대한 손해배상청구권은 구 회계법상 불법행위일부터 5년으로 이미 완성되었으나, 과거사정리법 제정과 진실규명결정(2009. 4. 6.)으로 국가가 시효를 원용하지 않을 것 같은 태도를 보였고, 결정 후 2년 10개 -/
def «2012다202819-2» : Facts := { date := 19501024, decided := 20130516, act := some 19501024, know := some 20090406, claim := some 20120214, knowUnknown := some false, stateMoney := some true, pastHistory := some true, minorSexual := some false, abuse := some true }

/-- 2013다23211-2 (선고 20130627). 국가에 대한 청구권은 구 재정법상 사망일 1956. 12. 15.부터 5년 경과로 이미 완성. 국방부가 2009. 12. 7.경 조사결과를 통보해 시효를 원용하지 않을 것이라는 신뢰를 부여했으므로 상당한 기간 내 권리행사 시 시효항변은 권리남용이라는 원심 판단은 정당하나, 그때부터 3년의 시효가 새로 진행한다고 본 것은 잘못. 상당한 기간을 6개월로 제한할 -/
def «2013다23211-2» : Facts := { date := 19561215, decided := 20130627, act := some 19561215, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 2012다204747-2 (선고 20130711). 한국전쟁 전후 희생(일자는 판결문에 없음). 정리위원회 진실규명결정일 2010. 6. 29.부터 약 1년 10개월 후 소 제기(정확한 일자 미기재로 claim_date null). 국가 입법 조치를 기대할 사정이 있어 상당한 기간 내 권리행사로 보아 시효항변은 권리남용이라며 원심 결론 지지. -/
def «2012다204747-2» : Facts := { date := 20130711, decided := 20130711, stateMoney := some true, pastHistory := some true, minorSexual := some false, abuse := some true }

/-- 2006다17539-3 (선고 20130712). 원심은 고엽제후유증환자 등록 무렵 비로소 손해를 현실적·구체적으로 인식했다고 보고, 등록일부터 3년 내에 특허권 가압류(1999. 5. 4.) 또는 소 제기(1999. 9. 30.)한 선정자들에 대해 단기시효 항변을, 발병시기 증명이 없는 경우 장기시효 항변을 배척. 대법원 지지. 선정자별 등록일·발병일은 판결문에 개별 기재 없음. -/
def «2006다17539-3» : Facts := { date := 20130712, decided := 20130712, claim := some 19990504, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2006다17539-4 (선고 20130712). 1990년대 초에야 고엽제 후유증 논의가 시작되었고 염소성여드름은 진단·고지 전에는 인식이 극히 곤란하여, 고엽제후유증환자 등록 전까지 객관적 장애사유가 있었음. 등록 후 시효정지에 준하는 단기간 내 권리행사는 어려웠으나 국제재판관할·준거법 검토, 증거의 미국 소재 등 매우 특수한 사정이 있어 상당한 기간(3년 이내) 내 권리행사로 보아 시효항변은 권리남용 -/
def «2006다17539-4» : Facts := { date := 20130712, decided := 20130712, claim := some 19990504, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false, abuse := some true }

/-- 2006다17539-5 (선고 20130712). 등록으로 장애사유가 소멸했는데 그때부터 3년이 지난 후에야 가압류·소 제기하였으므로 시효항변은 권리남용이 아니라며, 권리남용을 인정한 원심 부분을 파기. -/
def «2006다17539-5» : Facts := { date := 20130712, decided := 20130712, claim := some 19990504, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false, abuse := some false }

/-- 2006다17553-3 (선고 20130712). 원심은 고엽제후유증환자 등록 무렵 비로소 손해를 현실적·구체적으로 인식했다고 보고, 등록일부터 3년 내에 특허권 가압류(1999. 5. 4.) 또는 소 제기(1999. 9. 30.)한 선정자들에 대해 단기시효 항변을, 발병시기 증명이 없는 경우 장기시효 항변을 배척. 대법원 지지. 선정자별 등록일·발병일은 판결문에 개별 기재 없음. -/
def «2006다17553-3» : Facts := { date := 20130712, decided := 20130712, claim := some 19990504, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2006다17553-4 (선고 20130712). 1990년대 초에야 고엽제 후유증 논의가 시작되었고 염소성여드름은 진단·고지 전에는 인식이 극히 곤란하여, 고엽제후유증환자 등록 전까지 객관적 장애사유가 있었음. 등록 후 시효정지에 준하는 단기간 내 권리행사는 어려웠으나 국제재판관할·준거법 검토, 증거의 미국 소재 등 매우 특수한 사정이 있어 상당한 기간(3년 이내) 내 권리행사로 보아 시효항변은 권리남용 -/
def «2006다17553-4» : Facts := { date := 20130712, decided := 20130712, claim := some 19990504, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false, abuse := some true }

/-- 2006다17553-5 (선고 20130712). 등록으로 장애사유가 소멸했는데 그때부터 3년이 지난 후에야 가압류·소 제기하였으므로 시효항변은 권리남용이 아니라며, 권리남용을 인정한 원심 부분을 파기. -/
def «2006다17553-5» : Facts := { date := 20130712, decided := 20130712, claim := some 19990504, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false, abuse := some false }

/-- 2006다17553-6 (선고 20130712). 원심은 등록일을 1988. 3. 18., 1972. 6. 1., 1972. 1. 1.로 인정했으나 고엽제법은 1993. 5. 11. 시행되어 명백한 오인. 보훈병원 검진결과 통보일(1994. 1. 11., 1995. 3. 9., 1993년 8월경) 무렵 등록되었을 여지가 있으므로 등록일과 그로부터 3년 내 권리행사 여부를 다시 심리하라며 파기. -/
def «2006다17553-6» : Facts := { date := 20130712, decided := 20130712, claim := some 19990504, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2012다203911-2 (선고 20130725). 망인은 1950. 7. 23. 3차 집단총살로 희생. 국가에 대한 청구권은 피해일부터 5년으로 완성되었으나, 진실규명신청과 희생자 확인결정으로 국가가 시효를 원용하지 않으리라는 신뢰를 부여했고, 결정일부터 약 2년 7개월 후 소 제기도 입법조치 기대라는 특수사정상 상당한 기간 내. 원심이 든 객관적 장애·현저한 부당 사유는 잘못이나 결론 정당. 진실규명결정 -/
def «2012다203911-2» : Facts := { date := 19500723, decided := 20130725, act := some 19500723, stateMoney := some true, pastHistory := some true, minorSexual := some false, abuse := some true }

/-- 2013다16602-2 (선고 20130725). 1950. 7. 초순경~중순경 집단 총살(act_date는 '추정'). 2008. 11. 26. 진실규명결정(망 소외 4, 5는 직권조사, 나머지는 신청) 후 약 7개월 뒤 소 제기는 상당한 기간 내이므로 시효항변은 권리남용. 직권조사에 의한 진실규명결정도 신청에 의한 경우와 달리 볼 이유가 없음. 소 제기일 정확한 날짜는 판결문에 없음. -/
def «2013다16602-2» : Facts := { date := 19500701, decided := 20130725, act := some 19500701, stateMoney := some true, pastHistory := some true, minorSexual := some false, abuse := some true }

/-- 2013다203529-2 (선고 20130725). 망인들은 1950. 10.경 희생(act_date '추정'), 사망일부터 5년 경과로 시효 완성. 진실규명결정 2009. 2. 16.부터 3년을 넘긴 2012. 3. 7. 소 제기이므로 시효항변은 권리남용이 아님. 진실규명결정 무렵까지 권리행사 불가·손해를 알지 못했다며 항변을 배척한 원심 파기. -/
def «2013다203529-2» : Facts := { date := 19501001, decided := 20130725, act := some 19501001, claim := some 20120307, stateMoney := some true, pastHistory := some true, minorSexual := some false, abuse := some false }

/-- 2012다204693-2 (선고 20130822). 진실규명결정 2009. 4. 6. 후 약 2년 11개월 만에 소 제기(정확한 일자·희생일은 판결문에 없음). 입법조치 기대 사정이 있어 상당한 기간 내 권리행사이므로 시효항변은 권리남용이라며 원심 결론 지지. -/
def «2012다204693-2» : Facts := { date := 20130822, decided := 20130822, stateMoney := some true, pastHistory := some true, minorSexual := some false, abuse := some true }

/-- 2013다200568-1 (선고 20130822). 진실규명결정 2008. 11. 25.부터 약 2년 11개월 후인 2011. 11. 21. 소 제기로 망인 본인 위자료를 청구한 것은 상당한 기간 내이므로 시효항변은 권리남용. 원심 결론 지지(희생일은 판결문에 없음). -/
def «2013다200568-1» : Facts := { date := 20130822, decided := 20130822, claim := some 20111121, stateMoney := some true, pastHistory := some true, minorSexual := some false, abuse := some true }

/-- 2013다200568-2 (선고 20130822). 고유 위자료 청구권은 본인 위자료와 별개 권리로, 진실규명결정일 2008. 11. 25.부터 3년이 지난 2012. 6. 13.자 또는 2012. 7. 16.자 청구취지 변경으로 비로소 청구되었으므로 상당한 기간 내 권리행사가 아니어서 시효항변은 권리남용이 아님. 이를 배척한 원심 부분(원고 14, 15 부분 포함) 파기. -/
def «2013다200568-2» : Facts := { date := 20130822, decided := 20130822, claim := some 20120613, stateMoney := some true, pastHistory := some true, minorSexual := some false, abuse := some false }

/-- 2012다203652-1 (선고 20130823). 정리위원회가 2008. 12. 30. 직권으로 희생자 확인 진실규명결정, 약 2년 11개월 후 소 제기는 상당한 기간 내이므로 시효항변은 권리남용이라는 원심 결론 지지(희생일·소 제기일 정확한 날짜는 판결문에 없음). -/
def «2012다203652-1» : Facts := { date := 20130823, decided := 20130823, stateMoney := some true, pastHistory := some true, minorSexual := some false, abuse := some true }

/-- 2012다204273-1 (선고 20130823). 진실규명결정 2009. 8. 18.부터 약 2년 6개월 후인 2012. 3. 14. 소 제기는 상당한 기간 내이므로 시효항변은 권리남용이라는 원심 결론 지지(희생일은 판결문에 없음). -/
def «2012다204273-1» : Facts := { date := 20130823, decided := 20130823, claim := some 20120314, stateMoney := some true, pastHistory := some true, minorSexual := some false, abuse := some true }

/-- 2012다204273-2 (선고 20130823). 원고 4 등은 진실규명결정일 2009. 8. 18.부터 3년이 지난 2012. 10. 30. 청구취지 변경으로 망 소외 1의 고유 위자료를 추가했으므로 상당한 기간 내 권리행사가 아니어서 시효항변이 정당. 원심 해당 부분 파기. -/
def «2012다204273-2» : Facts := { date := 20130823, decided := 20130823, claim := some 20121030, stateMoney := some true, pastHistory := some true, minorSexual := some false, abuse := some false }

/-- 2013다23464-3 (선고 20130913). 국군에 의한 1950. 12. 6. 장교마을 주민 총살 등. 진실규명결정 2007. 7. 3.부터 3년 내인 2010. 6. 28. 소 제기한 부분은 상당한 기간 내 권리행사로 시효항변이 권리남용이라는 원심 결론 지지. -/
def «2013다23464-3» : Facts := { date := 19501206, decided := 20130913, act := some 19501206, claim := some 20100628, stateMoney := some true, pastHistory := some true, minorSexual := some false, abuse := some true }

/-- 2013다23464-4 (선고 20130913). 진실규명결정일 2007. 7. 3.부터 3년을 훨씬 지난 2012. 6. 29. 항소이유서로 별개 청구를 추가했으므로 상당한 기간 내 권리행사가 아니어서 시효항변은 권리남용 아님. 원심 파기. act_date는 장교마을 사건일로 각 망인의 희생일은 판결문상 개별 확인되지 않음. -/
def «2013다23464-4» : Facts := { date := 19501206, decided := 20130913, act := some 19501206, claim := some 20120629, stateMoney := some true, pastHistory := some true, minorSexual := some false, abuse := some false }

/-- 2013다23464-5 (선고 20130913). 2011. 10. 14. 준비서면(2011. 12. 1. 청구취지 확장)으로 비로소 추가되어 진실규명결정일 2007. 7. 3.부터 3년 경과 후이므로 시효항변은 권리남용 아님. 원심 파기. -/
def «2013다23464-5» : Facts := { date := 19501206, decided := 20130913, act := some 19501206, claim := some 20111014, stateMoney := some true, pastHistory := some true, minorSexual := some false, abuse := some false }

/-- 2013다23464-6 (선고 20130913). 원고 5는 소장에서 호적 미기재 누이 1명을 청구했다가 2011. 10. 14.~12. 1. 누나 소외 3, 4로 변경. 적어도 1명에 관하여는 상당한 기간 내 권리행사가 아니나, 소장에서 누구를 청구했는지 특정할 수 없으므로 이를 가려 판단하라며 파기환송. -/
def «2013다23464-6» : Facts := { date := 19501206, decided := 20130913, act := some 19501206, claim := some 20100628, stateMoney := some true, pastHistory := some true, minorSexual := some false }

/-- 2013다205624-1 (선고 20130926). 원고는 2000. 8. 19. 탄원서 제출 또는 2000. 11. 30. 부대 회신 이후에는 객관적 장애가 없었다는 원심 판단은 정당. 그러나 과거사위원회가 2009. 12. 15. 원고를 위법한 공권력 행사에 의한 인권침해 피해자로 확인한 진실규명결정은 국가가 시효를 원용하지 않을 태도를 보인 경우에 해당하므로, 결정 후 1년 6개월여 만의 소 제기가 상 -/
def «2013다205624-1» : Facts := { date := 20130926, decided := 20130926, stateMoney := some true, pastHistory := some true, minorSexual := some false }

/-- 2013다206429-1 (선고 20130926). 군 의문사 진상조사위원회 2009. 8. 21. 진상규명결정 전까지 객관적 장애가 있었다는 원심 판단은 정당. 그러나 그로부터 3년 내인 2012. 1. 10. 소 제기했으므로 당연히 시효항변이 권리남용이라고 본 원심은 잘못이며, 상당한 기간을 시효정지에 준하는 단기간으로 할지 3년 범위에서 연장할지 심리하라며 파기환송. 사망일은 판결문에 없음. -/
def «2013다206429-1» : Facts := { date := 20130926, decided := 20130926, know := some 20090821, claim := some 20120110, knowUnknown := some false, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 2013다201844-2 (선고 20131212). 1983. 7. 19. 보안부대의 불법 체포·고문, 1984. 6. 8. 유죄 확정. 2009. 1. 19. 진실·화해위원회 진실규명결정, 2011. 1. 27. 재심판결(대부분 무죄) 확정까지 사실상 장애. 그로부터 6개월 내인 2011. 2. 15. 형사보상청구, 2011. 12. 19. 형사보상결정 확정 후 6개월 내인 2012. 2. 1. 소 제기하 -/
def «2013다201844-2» : Facts := { date := 19830719, decided := 20131212, act := some 19830719, claim := some 20120201, stateMoney := some true, pastHistory := some true, minorSexual := some false, abuse := some true }

/-- 2013다202526-1 (선고 20131212). 불법구금·고문 후 1973. 7. 30.경 육군고등군법회의 유죄판결(act_date·know_date는 원심이 '그 당시 손해 및 가해자를 알았다'고 본 유죄판결일 '경'). 법률상 장애가 없어 단기 3년·장기 5년 시효가 완성되었다는 원심 판단은 정당. 그러나 2011. 6. 3. 재심무죄 확정 전까지 객관적 장애가 있었고 그 후 2011. 12. 6.  -/
def «2013다202526-1» : Facts := { date := 19730730, decided := 20131212, act := some 19730730, know := some 19730730, claim := some 20111206, knowUnknown := some false, stateMoney := some true, minorSexual := some false, abuse := some true }

/-- 2013다210220-1 (선고 20131212). 진실규명결정 2009. 1. 5.부터 3년을 넘긴 2012. 1. 16. 소 제기이므로 시효항변은 권리남용이 아님. 결정이 신청인에게 2009. 1. 21.경 통지되었더라도 달리 볼 것 아님. 상당한 기간 내 권리행사로 본 원심 파기(희생일은 판결문에 없음). -/
def «2013다210220-1» : Facts := { date := 20131212, decided := 20131212, claim := some 20120116, stateMoney := some true, pastHistory := some true, minorSexual := some false, abuse := some false }

/-- 2013다212646-1 (선고 20131226). 군의문사 진상규명위원회 2009. 10. 21. 진상규명결정으로 유족이 사망원인을 비로소 알았거나 알 수 있었고 그때까지 객관적 장애가 있었다는 판단은 정당. 그러나 3년 내인 2012. 10. 19. 소 제기면 당연히 상당한 기간 내라고 본 원심은 잘못이므로, 시효정지에 준하는 단기간으로 제한할지 3년 범위에서 연장할지 심리하라며 파기환송. 사망일은 판결 -/
def «2013다212646-1» : Facts := { date := 20131226, decided := 20131226, know := some 20091021, claim := some 20121019, knowUnknown := some false, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 2013다205341-1 (선고 20140116). 1985. 9. 16. 불법 체포·구금·고문, 1986. 7. 22.경 유죄 확정. 2008. 11. 18. 진실·화해위원회 진실규명결정, 재심무죄 확정 2011. 4. 14.까지 사실상 장애. 6개월 내 2011. 4. 27. 형사보상청구, 2011. 10. 10. 형사보상결정 후 6개월 내 2012. 2. 23. 소 제기로 상당한 기간 내 권리행사이므로 -/
def «2013다205341-1» : Facts := { date := 19850916, decided := 20140116, act := some 19850916, claim := some 20120223, stateMoney := some true, pastHistory := some true, minorSexual := some false, abuse := some true }

/-- 2013다59081-2 (선고 20140213). 원고는 2004. 4. 26.경 추간판탈출증 진단을 받을 때 그 발생과 교통사고와의 인과관계까지 인식하였다고 볼 여지가 충분하므로 그때부터 시효가 진행한다. 병원 상대 소송의 조정갈음결정 확정일에 비로소 알았다고 본 원심을 파기환송(시효완성 방향). 사고일·소 제기일은 판결문에 없음. -/
def «2013다59081-2» : Facts := { date := 20140213, decided := 20140213, know := some 20040426, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2012다67061-2 (선고 20140227). 원심은 원고들이 비용 지출 시 손해를 알았다고 보아 소 제기일 2009. 12. 22.부터 3년 전 이전 발생분의 시효 완성을 인정. 대법원은 불공정거래행위 해당 여부는 일반인이 쉽게 알 수 없어 비용 지출 당시 손해배상을 소구할 수 있다는 사실을 현실적·구체적으로 인식했다고 단정할 수 없다며 파기. 개별 비용 지출일은 판결문에 없음. -/
def «2012다67061-2» : Facts := { date := 20140227, decided := 20140227, claim := some 20091222, knowUnknown := some true, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2013다209831-1 (선고 20140227). 1980. 8. 14.경 중앙정보부 불법 체포·고문, 1982. 5. 25. 사형 확정, 1985. 10. 31. 집행. 재심무죄 확정 2011. 2. 24.까지 사실상 장애. 6개월 내 2011. 3. 14. 형사보상청구, 2011. 9. 27. 형사보상결정 확정 후 6개월 내 2012. 2. 15. 소 제기로 상당한 기간 내 권리행사이므로 시효항변은 권 -/
def «2013다209831-1» : Facts := { date := 19800814, decided := 20140227, act := some 19800814, claim := some 20120215, stateMoney := some true, minorSexual := some false, abuse := some true }

/-- 2013다217467-3 (선고 20140529). 망 소외 4는 음력 1950. 6. 25.(양력 1950. 8. 8.) 연행 후 총살(제적부 사망일 1950. 9. 8.; act_date는 연행일). 2009. 11. 3. 진실규명결정 후 약 2년 8~10개월 뒤인 2012. 7. 26. 또는 2012. 9. 10. 소 제기는 상당한 기간 내이므로 시효항변은 권리남용이라는 원심 지지. -/
def «2013다217467-3» : Facts := { date := 19500808, decided := 20140529, act := some 19500808, claim := some 20120726, stateMoney := some true, pastHistory := some true, minorSexual := some false, abuse := some true }

/-- 2012다6035-3 (선고 20140820). 피고는 2000. 5. 31.경부터 계속 침해. 소 제기일 2009. 12. 8.부터 3년 전(2006. 12. 8. 이전)에 발생한 침해로 인한 손해배상청구권은 3년 단기시효로 소멸하고, 그 이후 발생분은 소멸하지 않았다는 원심 판단을 지지(계속적 불법행위는 각 손해를 안 때부터 각별로 진행). 이후 발생분은 시효 미완성. -/
def «2012다6035-3» : Facts := { date := 20140820, decided := 20140820, claim := some 20091208, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2012다37343-2 (선고 20140904). 원심은 보건복지부장관의 급여중지 지시 공문을 받은 2006. 9. 29.경 손해 및 가해자를 알았다고 보아 그로부터 3년이 넘은 2009. 12. 30. 소 제기로 시효 완성 판단. 대법원은 식약청 발표와 일시적 급여중지 공문만으로는 가담자·위법행위 내용·손해의 확정적 발생을 현실적·구체적으로 인식했다고 볼 수 없다며 파기. -/
def «2012다37343-2» : Facts := { date := 20140904, decided := 20140904, claim := some 20091230, knowUnknown := some true, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2013다215843-2 (선고 20140904). 공정위 처분의 취소소송이 다투어지는 동안은 인식 부족, 공동행위자 1인의 행정소송 판결 확정시 인식. 신용카드사들은 2009. 3. 26., VAN사들은 2009. 8. 27.부터 3년 진행, 2011. 9. 9. 소 제기로 시효 미완성. act_date는 인하 수수료 지급 개시 2005. 3.(일자 추정). -/
def «2013다215843-2» : Facts := { date := 20050301, decided := 20140904, act := some 20050301, know := some 20090326, claim := some 20110909, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 2007나4288-3 (선고 20090203). 반인도적 전쟁범죄 관련 채권이라는 사정만으로 시효 적용을 배제할 수 없고, 불법행위일은 물론 국교정상화일(1965. 6. 22.)이나 1974. 8.경부터 기산해도 10년이 지나 2000. 5. 1. 소 제기 전에 시효 완성. 청구권협정·일본 국내법은 법률상 장애사유가 아니어서 2005. 8. 26. 기산 주장 배척, 피고 태도만으로 권리남용 아님. act -/
def «2007나4288-3» : Facts := { date := 19440901, decided := 20090203, act := some 19440901, claim := some 20000501, stateMoney := some false, pastHistory := some false, minorSexual := some false, abuse := some false }

theorem «2000다11836-1_ok» : calibrated «2000다11836-1» = unlawful := by decide
theorem «2000다57856-1_fail» : calibrated «2000다57856-1» ≠ lawful := by decide
theorem «2001다9496-1_ok» : calibrated «2001다9496-1» = unlawful := by decide
theorem «99다42797-1_ok» : calibrated «99다42797-1» = unlawful := by decide
theorem «2000다16893-1_ok» : calibrated «2000다16893-1» = unlawful := by decide
theorem «2000다16893-2_ok» : calibrated «2000다16893-2» = unlawful := by decide
theorem «2002다11441-1_ok» : calibrated «2002다11441-1» = lawful := by decide
theorem «2000다22249-1_fail» : calibrated «2000다22249-1» ≠ lawful := by decide
theorem «2001다60392-1_ok» : calibrated «2001다60392-1» = unlawful := by decide
theorem «2002다72156-1_ok» : calibrated «2002다72156-1» = lawful := by decide
theorem «2004다71881-1_ok» : calibrated «2004다71881-1» = lawful := by decide
theorem «2003다6774-1_fail» : calibrated «2003다6774-1» ≠ undetermined := by decide
theorem «2005다32913-1_ok» : calibrated «2005다32913-1» = unlawful := by decide
theorem «2004다63354-1_ok» : calibrated «2004다63354-1» = unlawful := by decide
theorem «2005다28082-1_ok» : calibrated «2005다28082-1» = unlawful := by decide
theorem «2005다55312-1_ok» : calibrated «2005다55312-1» = unlawful := by decide
theorem «2005다65579-1_ok» : calibrated «2005다65579-1» = unlawful := by decide
theorem «2005다65579-2_ok» : calibrated «2005다65579-2» = unlawful := by decide
theorem «2006다82601-1_ok» : calibrated «2006다82601-1» = unlawful := by decide
theorem «2005다60369-1_ok» : calibrated «2005다60369-1» = unlawful := by decide
theorem «2005다60369-2_ok» : calibrated «2005다60369-2» = unlawful := by decide
theorem «2006다36905-1_fail» : calibrated «2006다36905-1» ≠ undetermined := by decide
theorem «2006다70929-1_ok» : calibrated «2006다70929-1» = lawful := by decide
theorem «2006다70929-2_ok» : calibrated «2006다70929-2» = unlawful := by decide
theorem «2006다35865-1_fail» : calibrated «2006다35865-1» ≠ lawful := by decide
theorem «2006다30440-1_fail» : calibrated «2006다30440-1» ≠ undetermined := by decide
theorem «2007다76221-1_fail» : calibrated «2007다76221-1» ≠ lawful := by decide
theorem «2004다33469-1_ok» : calibrated «2004다33469-1» = lawful := by decide
theorem «2004다33469-2_ok» : calibrated «2004다33469-2» = lawful := by decide
theorem «2007다36445-1_ok» : calibrated «2007다36445-1» = unlawful := by decide
theorem «2008다21518-1_ok» : calibrated «2008다21518-1» = unlawful := by decide
theorem «2005다51471-1_ok» : calibrated «2005다51471-1» = unlawful := by decide
theorem «2007다65245-1_ok» : calibrated «2007다65245-1» = unlawful := by decide
theorem «2009다2545-1_ok» : calibrated «2009다2545-1» = unlawful := by decide
theorem «2008다88832-1_ok» : calibrated «2008다88832-1» = lawful := by decide
theorem «2009다79897-1_ok» : calibrated «2009다79897-1» = unlawful := by decide
theorem «2009다86147-1_ok» : calibrated «2009다86147-1» = lawful := by decide
theorem «2009다99105-1_ok» : calibrated «2009다99105-1» = unlawful := by decide
theorem «2010다7577-1_ok» : calibrated «2010다7577-1» = unlawful := by decide
theorem «2008다15865-1_ok» : calibrated «2008다15865-1» = lawful := by decide
theorem «2010다48561-1_ok» : calibrated «2010다48561-1» = unlawful := by decide
theorem «2010다71592-1_ok» : calibrated «2010다71592-1» = unlawful := by decide
theorem «2010다67500-1_fail» : calibrated «2010다67500-1» ≠ undetermined := by decide
theorem «2010다13282-1_fail» : calibrated «2010다13282-1» ≠ undetermined := by decide
theorem «2007다83991-2_fail» : calibrated «2007다83991-2» ≠ lawful := by decide
theorem «2009다72599-1_ok» : calibrated «2009다72599-1» = unlawful := by decide
theorem «2009다66969-1_ok» : calibrated «2009다66969-1» = unlawful := by decide
theorem «2009다66969-2_ok» : calibrated «2009다66969-2» = lawful := by decide
theorem «2008다16776-2_fail» : calibrated «2008다16776-2» ≠ undetermined := by decide
theorem «2011다36091-1_ok» : calibrated «2011다36091-1» = unlawful := by decide
theorem «2011다54709-1_ok» : calibrated «2011다54709-1» = lawful := by decide
theorem «2011다54686-2_ok» : calibrated «2011다54686-2» = unlawful := by decide
theorem «2011다83189-1_ok» : calibrated «2011다83189-1» = unlawful := by decide
theorem «2009다33754-1_ok» : calibrated «2009다33754-1» = unlawful := by decide
theorem «2009다33754-2_ok» : calibrated «2009다33754-2» = lawful := by decide
theorem «2012다20475-1_fail» : calibrated «2012다20475-1» ≠ undetermined := by decide
theorem «2010다54566-1_ok» : calibrated «2010다54566-1» = unlawful := by decide
theorem «2010다54566-2_ok» : calibrated «2010다54566-2» = unlawful := by decide
theorem «2012다202819-2_ok» : calibrated «2012다202819-2» = unlawful := by decide
theorem «2013다23211-2_fail» : calibrated «2013다23211-2» ≠ undetermined := by decide
theorem «2012다204747-2_ok» : calibrated «2012다204747-2» = unlawful := by decide
theorem «2006다17539-3_ok» : calibrated «2006다17539-3» = unlawful := by decide
theorem «2006다17539-4_ok» : calibrated «2006다17539-4» = unlawful := by decide
theorem «2006다17539-5_ok» : calibrated «2006다17539-5» = lawful := by decide
theorem «2006다17553-3_ok» : calibrated «2006다17553-3» = unlawful := by decide
theorem «2006다17553-4_ok» : calibrated «2006다17553-4» = unlawful := by decide
theorem «2006다17553-5_ok» : calibrated «2006다17553-5» = lawful := by decide
theorem «2006다17553-6_fail» : calibrated «2006다17553-6» ≠ undetermined := by decide
theorem «2012다203911-2_ok» : calibrated «2012다203911-2» = unlawful := by decide
theorem «2013다16602-2_ok» : calibrated «2013다16602-2» = unlawful := by decide
theorem «2013다203529-2_ok» : calibrated «2013다203529-2» = lawful := by decide
theorem «2012다204693-2_ok» : calibrated «2012다204693-2» = unlawful := by decide
theorem «2013다200568-1_ok» : calibrated «2013다200568-1» = unlawful := by decide
theorem «2013다200568-2_ok» : calibrated «2013다200568-2» = lawful := by decide
theorem «2012다203652-1_ok» : calibrated «2012다203652-1» = unlawful := by decide
theorem «2012다204273-1_ok» : calibrated «2012다204273-1» = unlawful := by decide
theorem «2012다204273-2_ok» : calibrated «2012다204273-2» = lawful := by decide
theorem «2013다23464-3_ok» : calibrated «2013다23464-3» = unlawful := by decide
theorem «2013다23464-4_ok» : calibrated «2013다23464-4» = lawful := by decide
theorem «2013다23464-5_ok» : calibrated «2013다23464-5» = lawful := by decide
theorem «2013다23464-6_fail» : calibrated «2013다23464-6» ≠ undetermined := by decide
theorem «2013다205624-1_fail» : calibrated «2013다205624-1» ≠ undetermined := by decide
theorem «2013다206429-1_fail» : calibrated «2013다206429-1» ≠ undetermined := by decide
theorem «2013다201844-2_ok» : calibrated «2013다201844-2» = unlawful := by decide
theorem «2013다202526-1_ok» : calibrated «2013다202526-1» = unlawful := by decide
theorem «2013다210220-1_ok» : calibrated «2013다210220-1» = lawful := by decide
theorem «2013다212646-1_fail» : calibrated «2013다212646-1» ≠ undetermined := by decide
theorem «2013다205341-1_ok» : calibrated «2013다205341-1» = unlawful := by decide
theorem «2013다59081-2_fail» : calibrated «2013다59081-2» ≠ undetermined := by decide
theorem «2012다67061-2_ok» : calibrated «2012다67061-2» = unlawful := by decide
theorem «2013다209831-1_ok» : calibrated «2013다209831-1» = unlawful := by decide
theorem «2013다217467-3_ok» : calibrated «2013다217467-3» = unlawful := by decide
theorem «2012다6035-3_fail» : calibrated «2012다6035-3» ≠ lawful := by decide
theorem «2012다37343-2_ok» : calibrated «2012다37343-2» = unlawful := by decide
theorem «2013다215843-2_ok» : calibrated «2013다215843-2» = unlawful := by decide
theorem «2007나4288-3_ok» : calibrated «2007나4288-3» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2000다11836-1_literal» : literal «2000다11836-1» = unlawful := by decide
theorem «2000다57856-1_literal_fails» : literal «2000다57856-1» ≠ lawful := by decide
theorem «2001다9496-1_literal» : literal «2001다9496-1» = unlawful := by decide
theorem «99다42797-1_literal» : literal «99다42797-1» = unlawful := by decide
theorem «2000다16893-1_literal» : literal «2000다16893-1» = unlawful := by decide
theorem «2000다16893-2_literal» : literal «2000다16893-2» = unlawful := by decide
theorem «2002다11441-1_literal» : literal «2002다11441-1» = lawful := by decide
theorem «2000다22249-1_literal_fails» : literal «2000다22249-1» ≠ lawful := by decide
theorem «2001다60392-1_literal» : literal «2001다60392-1» = unlawful := by decide
theorem «2002다72156-1_literal» : literal «2002다72156-1» = lawful := by decide
theorem «2004다71881-1_literal» : literal «2004다71881-1» = lawful := by decide
theorem «2003다6774-1_literal_fails» : literal «2003다6774-1» ≠ undetermined := by decide
theorem «2005다32913-1_literal» : literal «2005다32913-1» = unlawful := by decide
theorem «2004다63354-1_literal» : literal «2004다63354-1» = unlawful := by decide
theorem «2005다28082-1_literal» : literal «2005다28082-1» = unlawful := by decide
theorem «2005다55312-1_literal» : literal «2005다55312-1» = unlawful := by decide
theorem «2005다65579-1_literal» : literal «2005다65579-1» = unlawful := by decide
theorem «2005다65579-2_literal» : literal «2005다65579-2» = unlawful := by decide
theorem «2006다82601-1_literal» : literal «2006다82601-1» = unlawful := by decide
theorem «2005다60369-1_literal» : literal «2005다60369-1» = unlawful := by decide
theorem «2005다60369-2_literal» : literal «2005다60369-2» = unlawful := by decide
theorem «2006다36905-1_literal_fails» : literal «2006다36905-1» ≠ undetermined := by decide
theorem «2006다70929-1_literal_fails» : literal «2006다70929-1» ≠ lawful := by decide
theorem «2006다70929-2_literal» : literal «2006다70929-2» = unlawful := by decide
theorem «2006다35865-1_literal_fails» : literal «2006다35865-1» ≠ lawful := by decide
theorem «2006다30440-1_literal_fails» : literal «2006다30440-1» ≠ undetermined := by decide
theorem «2007다76221-1_literal_fails» : literal «2007다76221-1» ≠ lawful := by decide
theorem «2004다33469-1_literal» : literal «2004다33469-1» = lawful := by decide
theorem «2004다33469-2_literal» : literal «2004다33469-2» = lawful := by decide
theorem «2007다36445-1_literal» : literal «2007다36445-1» = unlawful := by decide
theorem «2008다21518-1_literal» : literal «2008다21518-1» = unlawful := by decide
theorem «2005다51471-1_literal» : literal «2005다51471-1» = unlawful := by decide
theorem «2007다65245-1_literal» : literal «2007다65245-1» = unlawful := by decide
theorem «2009다2545-1_literal» : literal «2009다2545-1» = unlawful := by decide
theorem «2008다88832-1_literal_fails» : literal «2008다88832-1» ≠ lawful := by decide
theorem «2009다79897-1_literal» : literal «2009다79897-1» = unlawful := by decide
theorem «2009다86147-1_literal_fails» : literal «2009다86147-1» ≠ lawful := by decide
theorem «2009다99105-1_literal» : literal «2009다99105-1» = unlawful := by decide
theorem «2010다7577-1_literal» : literal «2010다7577-1» = unlawful := by decide
theorem «2008다15865-1_literal_fails» : literal «2008다15865-1» ≠ lawful := by decide
theorem «2010다48561-1_literal» : literal «2010다48561-1» = unlawful := by decide
theorem «2010다71592-1_literal» : literal «2010다71592-1» = unlawful := by decide
theorem «2010다67500-1_literal_fails» : literal «2010다67500-1» ≠ undetermined := by decide
theorem «2010다13282-1_literal_fails» : literal «2010다13282-1» ≠ undetermined := by decide
theorem «2007다83991-2_literal_fails» : literal «2007다83991-2» ≠ lawful := by decide
theorem «2009다72599-1_literal_fails» : literal «2009다72599-1» ≠ unlawful := by decide
theorem «2009다66969-1_literal_fails» : literal «2009다66969-1» ≠ unlawful := by decide
theorem «2009다66969-2_literal» : literal «2009다66969-2» = lawful := by decide
theorem «2008다16776-2_literal_fails» : literal «2008다16776-2» ≠ undetermined := by decide
theorem «2011다36091-1_literal_fails» : literal «2011다36091-1» ≠ unlawful := by decide
theorem «2011다54709-1_literal» : literal «2011다54709-1» = lawful := by decide
theorem «2011다54686-2_literal» : literal «2011다54686-2» = unlawful := by decide
theorem «2011다83189-1_literal» : literal «2011다83189-1» = unlawful := by decide
theorem «2009다33754-1_literal» : literal «2009다33754-1» = unlawful := by decide
theorem «2009다33754-2_literal_fails» : literal «2009다33754-2» ≠ lawful := by decide
theorem «2012다20475-1_literal_fails» : literal «2012다20475-1» ≠ undetermined := by decide
theorem «2010다54566-1_literal» : literal «2010다54566-1» = unlawful := by decide
theorem «2010다54566-2_literal» : literal «2010다54566-2» = unlawful := by decide
theorem «2012다202819-2_literal_fails» : literal «2012다202819-2» ≠ unlawful := by decide
theorem «2013다23211-2_literal_fails» : literal «2013다23211-2» ≠ undetermined := by decide
theorem «2012다204747-2_literal» : literal «2012다204747-2» = unlawful := by decide
theorem «2006다17539-3_literal» : literal «2006다17539-3» = unlawful := by decide
theorem «2006다17539-4_literal» : literal «2006다17539-4» = unlawful := by decide
theorem «2006다17539-5_literal_fails» : literal «2006다17539-5» ≠ lawful := by decide
theorem «2006다17553-3_literal» : literal «2006다17553-3» = unlawful := by decide
theorem «2006다17553-4_literal» : literal «2006다17553-4» = unlawful := by decide
theorem «2006다17553-5_literal_fails» : literal «2006다17553-5» ≠ lawful := by decide
theorem «2006다17553-6_literal_fails» : literal «2006다17553-6» ≠ undetermined := by decide
theorem «2012다203911-2_literal» : literal «2012다203911-2» = unlawful := by decide
theorem «2013다16602-2_literal» : literal «2013다16602-2» = unlawful := by decide
theorem «2013다203529-2_literal» : literal «2013다203529-2» = lawful := by decide
theorem «2012다204693-2_literal» : literal «2012다204693-2» = unlawful := by decide
theorem «2013다200568-1_literal» : literal «2013다200568-1» = unlawful := by decide
theorem «2013다200568-2_literal_fails» : literal «2013다200568-2» ≠ lawful := by decide
theorem «2012다203652-1_literal» : literal «2012다203652-1» = unlawful := by decide
theorem «2012다204273-1_literal» : literal «2012다204273-1» = unlawful := by decide
theorem «2012다204273-2_literal_fails» : literal «2012다204273-2» ≠ lawful := by decide
theorem «2013다23464-3_literal_fails» : literal «2013다23464-3» ≠ unlawful := by decide
theorem «2013다23464-4_literal» : literal «2013다23464-4» = lawful := by decide
theorem «2013다23464-5_literal» : literal «2013다23464-5» = lawful := by decide
theorem «2013다23464-6_literal_fails» : literal «2013다23464-6» ≠ undetermined := by decide
theorem «2013다205624-1_literal_fails» : literal «2013다205624-1» ≠ undetermined := by decide
theorem «2013다206429-1_literal_fails» : literal «2013다206429-1» ≠ undetermined := by decide
theorem «2013다201844-2_literal_fails» : literal «2013다201844-2» ≠ unlawful := by decide
theorem «2013다202526-1_literal_fails» : literal «2013다202526-1» ≠ unlawful := by decide
theorem «2013다210220-1_literal_fails» : literal «2013다210220-1» ≠ lawful := by decide
theorem «2013다212646-1_literal_fails» : literal «2013다212646-1» ≠ undetermined := by decide
theorem «2013다205341-1_literal_fails» : literal «2013다205341-1» ≠ unlawful := by decide
theorem «2013다59081-2_literal_fails» : literal «2013다59081-2» ≠ undetermined := by decide
theorem «2012다67061-2_literal» : literal «2012다67061-2» = unlawful := by decide
theorem «2013다209831-1_literal_fails» : literal «2013다209831-1» ≠ unlawful := by decide
theorem «2013다217467-3_literal_fails» : literal «2013다217467-3» ≠ unlawful := by decide
theorem «2012다6035-3_literal_fails» : literal «2012다6035-3» ≠ lawful := by decide
theorem «2012다37343-2_literal» : literal «2012다37343-2» = unlawful := by decide
theorem «2013다215843-2_literal» : literal «2013다215843-2» = unlawful := by decide
theorem «2007나4288-3_literal» : literal «2007나4288-3» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2000다11836-1", «2000다11836-1», unlawful),
  ("2000다57856-1", «2000다57856-1», lawful),
  ("2001다9496-1", «2001다9496-1», unlawful),
  ("99다42797-1", «99다42797-1», unlawful),
  ("2000다16893-1", «2000다16893-1», unlawful),
  ("2000다16893-2", «2000다16893-2», unlawful),
  ("2002다11441-1", «2002다11441-1», lawful),
  ("2000다22249-1", «2000다22249-1», lawful),
  ("2001다60392-1", «2001다60392-1», unlawful),
  ("2002다72156-1", «2002다72156-1», lawful),
  ("2004다71881-1", «2004다71881-1», lawful),
  ("2003다6774-1", «2003다6774-1», undetermined),
  ("2005다32913-1", «2005다32913-1», unlawful),
  ("2004다63354-1", «2004다63354-1», unlawful),
  ("2005다28082-1", «2005다28082-1», unlawful),
  ("2005다55312-1", «2005다55312-1», unlawful),
  ("2005다65579-1", «2005다65579-1», unlawful),
  ("2005다65579-2", «2005다65579-2», unlawful),
  ("2006다82601-1", «2006다82601-1», unlawful),
  ("2005다60369-1", «2005다60369-1», unlawful),
  ("2005다60369-2", «2005다60369-2», unlawful),
  ("2006다36905-1", «2006다36905-1», undetermined),
  ("2006다70929-1", «2006다70929-1», lawful),
  ("2006다70929-2", «2006다70929-2», unlawful),
  ("2006다35865-1", «2006다35865-1», lawful),
  ("2006다30440-1", «2006다30440-1», undetermined),
  ("2007다76221-1", «2007다76221-1», lawful),
  ("2004다33469-1", «2004다33469-1», lawful),
  ("2004다33469-2", «2004다33469-2», lawful),
  ("2007다36445-1", «2007다36445-1», unlawful),
  ("2008다21518-1", «2008다21518-1», unlawful),
  ("2005다51471-1", «2005다51471-1», unlawful),
  ("2007다65245-1", «2007다65245-1», unlawful),
  ("2009다2545-1", «2009다2545-1», unlawful),
  ("2008다88832-1", «2008다88832-1», lawful),
  ("2009다79897-1", «2009다79897-1», unlawful),
  ("2009다86147-1", «2009다86147-1», lawful),
  ("2009다99105-1", «2009다99105-1», unlawful),
  ("2010다7577-1", «2010다7577-1», unlawful),
  ("2008다15865-1", «2008다15865-1», lawful),
  ("2010다48561-1", «2010다48561-1», unlawful),
  ("2010다71592-1", «2010다71592-1», unlawful),
  ("2010다67500-1", «2010다67500-1», undetermined),
  ("2010다13282-1", «2010다13282-1», undetermined),
  ("2007다83991-2", «2007다83991-2», lawful),
  ("2009다72599-1", «2009다72599-1», unlawful),
  ("2009다66969-1", «2009다66969-1», unlawful),
  ("2009다66969-2", «2009다66969-2», lawful),
  ("2008다16776-2", «2008다16776-2», undetermined),
  ("2011다36091-1", «2011다36091-1», unlawful),
  ("2011다54709-1", «2011다54709-1», lawful),
  ("2011다54686-2", «2011다54686-2», unlawful),
  ("2011다83189-1", «2011다83189-1», unlawful),
  ("2009다33754-1", «2009다33754-1», unlawful),
  ("2009다33754-2", «2009다33754-2», lawful),
  ("2012다20475-1", «2012다20475-1», undetermined),
  ("2010다54566-1", «2010다54566-1», unlawful),
  ("2010다54566-2", «2010다54566-2», unlawful),
  ("2012다202819-2", «2012다202819-2», unlawful),
  ("2013다23211-2", «2013다23211-2», undetermined),
  ("2012다204747-2", «2012다204747-2», unlawful),
  ("2006다17539-3", «2006다17539-3», unlawful),
  ("2006다17539-4", «2006다17539-4», unlawful),
  ("2006다17539-5", «2006다17539-5», lawful),
  ("2006다17553-3", «2006다17553-3», unlawful),
  ("2006다17553-4", «2006다17553-4», unlawful),
  ("2006다17553-5", «2006다17553-5», lawful),
  ("2006다17553-6", «2006다17553-6», undetermined),
  ("2012다203911-2", «2012다203911-2», unlawful),
  ("2013다16602-2", «2013다16602-2», unlawful),
  ("2013다203529-2", «2013다203529-2», lawful),
  ("2012다204693-2", «2012다204693-2», unlawful),
  ("2013다200568-1", «2013다200568-1», unlawful),
  ("2013다200568-2", «2013다200568-2», lawful),
  ("2012다203652-1", «2012다203652-1», unlawful),
  ("2012다204273-1", «2012다204273-1», unlawful),
  ("2012다204273-2", «2012다204273-2», lawful),
  ("2013다23464-3", «2013다23464-3», unlawful),
  ("2013다23464-4", «2013다23464-4», lawful),
  ("2013다23464-5", «2013다23464-5», lawful),
  ("2013다23464-6", «2013다23464-6», undetermined),
  ("2013다205624-1", «2013다205624-1», undetermined),
  ("2013다206429-1", «2013다206429-1», undetermined),
  ("2013다201844-2", «2013다201844-2», unlawful),
  ("2013다202526-1", «2013다202526-1», unlawful),
  ("2013다210220-1", «2013다210220-1», lawful),
  ("2013다212646-1", «2013다212646-1», undetermined),
  ("2013다205341-1", «2013다205341-1», unlawful),
  ("2013다59081-2", «2013다59081-2», undetermined),
  ("2012다67061-2", «2012다67061-2», unlawful),
  ("2013다209831-1", «2013다209831-1», unlawful),
  ("2013다217467-3", «2013다217467-3», unlawful),
  ("2012다6035-3", «2012다6035-3», lawful),
  ("2012다37343-2", «2012다37343-2», unlawful),
  ("2013다215843-2", «2013다215843-2», unlawful),
  ("2007나4288-3", «2007나4288-3», lawful)
]

end VJK.Civil.TortLimitation.Calibration

import VerifiedJudgeKr.Civil.TortLimitation

/-!
# 불법행위 손해배상청구권 소멸시효 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/tort766/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Civil.TortLimitation.Holdout

open Verdict

/-- 63다626-1 (선고 19631107). 가처분집행(1959.6.13.)으로 인한 손해는 피보전권리 부존재가 재판상 확정된 것을 안 때부터 시효가 진행한다. 이의소송 승소판결(1959.12.10.)이 즉일 확정되었다고 가정하더라도 1959.12.11.부터 3년이 진행하고, 1962.12.10. 소 제기로 시효 완성 전 청구가 있었으므로 시효항변은 이유 없다. 원심의 판단유탈은 결과에 영향이 없다고 -/
def «63다626-1» : Facts := { date := 19590613, decided := 19631107, act := some 19590613, know := some 19591210, claim := some 19621210, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 64다1696-1 (선고 19650504). 원심은 구속일(1959.9.3.)에 손해 및 가해자를 알았다고 보아 시효 완성을 인정했으나, 대법원은 '손해를 안 날'은 가해행위가 불법행위임을 안 때로서 무죄판결 확정시로 봄이 타당하다며, 원고 대리인의 진술 취지를 밝혀 기산일을 확정하지 않은 심리미진을 이유로 파기하였다. -/
def «64다1696-1» : Facts := { date := 19590903, decided := 19650504, act := some 19590903, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 65다924-1 (선고 19650907). 원심은 원고들이 1963.4.경 군법회의 기록을 보고서야 군인의 직무상 과실임을 알았다고 보아 시효항변을 배척했으나, 대법원은 운전사가 사람을 치어 사망케 한 경우 특단의 사정이 없는 한 사고 당일 손해 발생을 알았고, 가해자가 해병대 군인으로 군용차 운전 중 사고를 낸 사실을 안 이상 국가를 상대로 한다는 법률을 몰랐더라도 그날 가해자를 알았다고 하여 피 -/
def «65다924-1» : Facts := { date := 19580202, decided := 19650907, act := some 19580202, know := some 19580202, knowUnknown := some false, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 66다615-1 (선고 19660609). 원심은 원고가 1947.5.1. 손해 및 가해자를 알았고 불법행위시(1945.5.1.)부터 기산해도 시효가 완성되었다고 보았다. 대법원은 소유권이 상실되었다면 최초에 안 때부터 전부에 대해 시효가 진행하나, 소유권이 상실되지 않았다면 불법점거는 계속적 불법행위로서 나날이 발생하는 손해마다 별개로 시효가 진행한다며, 소유권 상실 여부 심리와 석명을 하지 않은 -/
def «66다615-1» : Facts := { date := 19450501, decided := 19660609, act := some 19450501, know := some 19470501, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 66다1051-2 (선고 19660920). 원심은 원고가 1961.7.경 고소를 제기한 때 가해자를 알았다고 보아 시효항변을 배척했으나, 대법원은 특별한 사정이 없는 한 피고가 지분권을 침해하기 시작한 당시(청구 기간 시작 1958.5.1.) 이미 가해자를 알았다고 봄이 상당하다며 원심을 파기하였다. 1962.11.27. 제소 기준 3년이 지난 부분은 시효 소멸 방향이다(전부가 아닌 일부 기간 손해 -/
def «66다1051-2» : Facts := { date := 19580501, decided := 19660920, act := some 19580501, know := some 19580501, claim := some 19621127, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 68다1896-2 (선고 19681203). 원고는 1962.7.18. 법원 통지를 받음으로써 손해 발생과 가해자를 알았다. 법무부장관의 배상청구 기각결정은 법률적 의견에 불과하여 손해 인식에 영향이 없고, 결정 송달일(1963.7.2.)부터 대법원 판결 선고(1966.2.22.)까지 시효가 정지되었다는 주장도 민법상 시효정지사유가 아니어서 배척하였다. 법무부장관 결정이 별도 불법행위라는 예비적 주장 -/
def «68다1896-2» : Facts := { date := 19681203, decided := 19681203, know := some 19620718, knowUnknown := some false, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 69다597-1 (선고 19700414). 원심은 원고가 늦어도 1964.12.10. 손해와 가해자(피고 회사)를 알았다고 인정하고 1965.6.12.에 알았다는 원고 주장을 배척하였다. 대법원은 단기시효는 형사판결 확정시가 아니라 손해 및 가해자를 안 날부터 진행하고, 재판상 일부청구는 나머지 부분의 시효를 중단하지 않아 나머지 청구 시에 비로소 중단된다며 원심을 수긍하였다(나머지 청구 부분 시효 -/
def «69다597-1» : Facts := { date := 19700414, decided := 19700414, know := some 19641210, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 70다452-2 (선고 19700526). 피해자가 1964.11.24. 갱내 일산화탄소 중독으로 1965.4.2. 사망하였으므로 사망일이 손해를 안 날이고, 1968.3.5. 소 제기는 3년 내이어서 단기시효가 완성되지 않았다는 원심 판단을 수긍하였다. -/
def «70다452-2» : Facts := { date := 19641124, decided := 19700526, act := some 19641124, know := some 19650402, claim := some 19680305, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 70다269-1 (선고 19710406). 원심이 산재보험 심사청구 인용일을 안 날로 본 것은 잘못이나, 손해를 안다는 것은 가해행위가 불법행위임을 아는 것이고 사인이 판명되지 않는 한 사망일에 알았다고 볼 수 없으며, 안 시기는 시효를 주장하는 피고가 입증해야 하는데 입증이 없고, 원고 주장 1965.11.10.(사인 규명)부터 보더라도 1968.11.9. 소 제기는 3년 내이므로 시효항변 배척  -/
def «70다269-1» : Facts := { date := 19650925, decided := 19710406, act := some 19650925, claim := some 19681109, knowUnknown := some true, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 73다1501-2 (선고 19740115). 원심은 원고가 골절상을 입은 1967.9.20.(늦어도 재골절된 1968.6.12.)에 손해를 알았다고 인정했고 대법원은 이를 정당하다고 보아 신체감정일(1971.6.10.) 기산 주장, 치료기간 중 불법행위 계속 주장을 배척하였다. 1967.9.22.자 각서를 채무승인으로 보더라도 시효 소멸 판단에 영향이 없다. '가해자'는 손해배상청구의 상대방이 될 자 -/
def «73다1501-2» : Facts := { date := 19670920, decided := 19740115, act := some 19670920, know := some 19670920, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 74다3-2 (선고 19740726). 원심은 원고들이 부동산을 매수한 때부터 기산하여 시효 미완성으로 보았으나, 대법원은 불법행위가 있은 날부터 기산해야 하고 적어도 상환완료를 원인으로 한 소유권이전등기일(1961.5.6., 다른 부동산은 1963.1.21.)을 기준으로 하더라도 예산회계법상 5년 경과 후 소가 제기되었다며 파기하였다. act_date는 가장 이른 등기완료일이다. -/
def «74다3-2» : Facts := { date := 19610506, decided := 19740726, act := some 19610506, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 74다647-1 (선고 19741022). 원심은 원고가 농지를 매수한 1967.12.5.부터 기산하였으나, 대법원은 위법 농지분배처분은 상환완료(1962.1.22.)로 종료되었고 그로부터 10년이 지난 1972.8.17. 소가 제기되어 민법 제766조 제2항으로 소멸하였으며, 원심 취지가 1967.12.5.에 손해와 가해자를 알았다는 것이라면 예산회계법 5년을 기다릴 것 없이 3년 단기시효로 소멸 -/
def «74다647-1» : Facts := { date := 19620122, decided := 19741022, act := some 19620122, claim := some 19720817, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 76다2520-1 (선고 19770222). 원심은 공매에 의한 최초 소유권이전등기일(1970.1.15.)부터 예산회계법상 5년이 지나 시효 소멸했다고 보았으나, 대법원은 행정처분의 공정력 때문에 손해는 공매처분 취소 행정소송 판결이 확정된 때(1974.2.26.) 비로소 발생하므로 그때가 기산점이라며 파기하였다. -/
def «76다2520-1» : Facts := { date := 19740226, decided := 19770222, act := some 19740226, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 76다1356-2 (선고 19770308). 원심은 퇴직일(1974.11.18.)부터 시효가 진행한다고 보았으나, 대법원은 '손해를 안다'는 것은 손해발생을 예견할 수 있을 때를 포함하고 원고가 평생불구로 퇴직을 예견할 수 있었던 것으로 보이므로 그 시점을 심리해야 한다며 파기하였다. -/
def «76다1356-2» : Facts := { date := 19720314, decided := 19770308, act := some 19720314, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 76다256-1 (선고 19770322). 원심은 환지공고일(1968.12.17.)에 손해를 알았다고 보아 단기시효 완성을 인정했으나, 대법원은 어떤 법률적 원인으로 청구할 수 있는지 판례가 귀일되지 않은 경우 이를 불법행위로 본 대법원 전원합의체 판결 선고일(1975.4.22.)에 알았다고 해야 한다며, 그날을 기준으로 시효 완성 여부를 다시 판단하라고 파기환송하였다. -/
def «76다256-1» : Facts := { date := 19681217, decided := 19770322, act := some 19681217, know := some 19750422, knowUnknown := some false, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 76다2008-1 (선고 19770607). 원심은 환지처분공고일(1969.12.18.)에 손해를 알았다고 보아 1973.1.8. 제소는 3년 경과 후라며 청구를 배척했으나, 대법원은 손해를 안 날은 불법행위로 인한 손해임까지 현실적·구체적으로 안 때이고, 이러한 경우 불법행위 책임을 인정한 1975.4.22. 판례변경 전에는 위법성을 인식하기 어려우며 안 시기는 시효이익 주장자가 입증해야 한다며,  -/
def «76다2008-1» : Facts := { date := 19691218, decided := 19770607, act := some 19691218, claim := some 19730108, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 76다1778-1 (선고 19770928). 원고(대한민국, 철도청)는 형사사건 공소제기일(1971.10.21.)에 비로소 가해자와 손해를 알았다는 원심 인정을 수긍하였다. 피고들은 시효를 주장만 하고 입증하지 않았고, 수사권한이 없는 원고 공무원이 불법행위 종료 즉시나 수사 착수 시에 알았다고 볼 근거가 없다고 하여 시효항변 배척을 유지하였다. 소 제기일은 판결문에 나타나지 않는다. -/
def «76다1778-1» : Facts := { date := 19770928, decided := 19770928, know := some 19711021, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 79다586-2 (선고 19790626). 피고는 1971.11.10. 또는 1973.6.1.경 원고가 손해를 알았다고 주장했으나, 원심은 말소소송 판결 확정(1973.6.22. 이후) 때 손해를 확실히 알았다고 보아 1976.6.21. 제소는 3년 내라고 하였다. 대법원은 안 날은 불법행위로 인한 손해임을 현실적·구체적으로 안 때이고 시효이익 주장자가 입증해야 하는데 제소일부터 역산 3년 이전에  -/
def «79다586-2» : Facts := { date := 19790626, decided := 19790626, claim := some 19760621, knowUnknown := some true, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 80다1713-2 (선고 19810113). 원심은 파면처분 무효확인 소송이 대법원에서 원고 승소로 확정된 1976.6.22.에 비로소 손해를 알았다고 보아, 1972.5. 효력정지가처분 신청 시에 알았음을 전제로 한 피고의 시효항변을 배척했고 대법원은 이를 수긍하였다. -/
def «80다1713-2» : Facts := { date := 19720119, decided := 19810113, act := some 19720119, know := some 19760622, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 80다2150-1 (선고 19810707). 원고 1은 사고(1976.6.24.) 후 완치 판정을 받고 재취업했으나 통증이 악화되어 1979.2.21. 진단으로 고관절 운동제한이 영구적으로 악화된 것이 판명되었다. 부상 당시 이를 예견할 수 없었으므로 그날 확대된 손해를 알았다고 본 원심을 수긍하여 피고의 상고를 기각하였다. 소 제기일은 판결문에 나타나지 않는다. -/
def «80다2150-1» : Facts := { date := 19760624, decided := 19810707, act := some 19760624, know := some 19790221, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 81다1071-1 (선고 19811124). 공무원이 서류를 위조해 1960.12.23. 상환완료 등기를 마친 뒤 원고가 순차 취득했고, 국가가 1973.7.23. 말소등기 소송을 제기해 1977.7.31. 승소 확정되었다. 대법원은 소멸시효는 말소소송 제기시가 아니라 국가 승소 판결 확정시부터 진행한다는 원심을 수긍하였다. 상환완료일 기준 10년 경과 주장은 적법한 상고이유가 아니라고 하였다. -/
def «81다1071-1» : Facts := { date := 19770731, decided := 19811124, act := some 19770731, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 84다552-2 (선고 19850409). 원고는 1981.1.21. 퇴원 후 예상치 못한 후유증으로 1982.9.20. 재입원하였고, 재입원 치료비와 향후 성형수술비는 예견할 수 없던 새로운 손해로서 재입원시에 비로소 알게 되어 그때부터 시효가 진행한다는 원심을 수긍하였다. 사고일과 소 제기일은 판결문에 명시되지 않았다. -/
def «84다552-2» : Facts := { date := 19850409, decided := 19850409, know := some 19820920, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 85다402-1 (선고 19851008). 원고는 가해자에 대한 형사판결 확정시부터 시효가 진행한다고 주장했으나, 대법원은 단기시효는 손해 및 가해자를 안 날부터 진행하고 형사판결 확정 여부와 무관하다며 상고를 기각하였다(원심의 시효 완성 판단 유지로 보이나 구체적 날짜는 판결문에 없다). 소액사건심판법상 적법한 상고이유도 아니라고 하였다. -/
def «85다402-1» : Facts := { date := 19851008, decided := 19851008, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 83다카2022-1 (선고 19860819). 원심은 말소청구 소장부본 송달시(늦어도 1976.10.28. 이전)에 손해를 알았다고 보아 1980.8.경 배상신청 전에 3년이 지났다고 했으나, 대법원은 취소판결 자체로 원고 등기가 당연히 말소되는 것이 아니므로 말소청구소송에서 원고 패소가 확정된 1977.9.13.에 비로소 손해를 알았고, 그로부터 3년 내인 1980.8.경 배상신청 후 이 사건 청구에 -/
def «83다카2022-1» : Facts := { date := 19860819, decided := 19860819, know := some 19770913, claim := some 19800801, knowUnknown := some false, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 86다카536-1 (선고 19861223). 1차 신체감정서(1982.1.20.)로 두개골 성형수술과 일정 기간 항경련제 투여 필요가 이미 밝혀졌으므로 특단의 사정이 없는 한 그 손해는 1982.1.20.경 알았고 1985.2.2. 제소 시 3년이 지났다. 피고가 1981.9.4.만 기산일로 주장했다고 단정하고 이를 심리하지 않은 원심은 법리오해·심리미진으로 파기되었다. -/
def «86다카536-1» : Facts := { date := 19861223, decided := 19861223, know := some 19820120, claim := some 19850202, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 86다카536-2 (선고 19861223). 1차 감정 후 상당 기간이 지나 시행한 2차 감정(1982.11.15.)에서 1차 감정으로는 도저히 예견할 수 없을 정도로 중한 후유증이 밝혀졌으므로 추가 손해는 그때 비로소 안 새로운 손해이고, 이 부분 시효항변을 배척한 원심 결론은 정당하다고 하였다. -/
def «86다카536-2» : Facts := { date := 19861223, decided := 19861223, know := some 19821115, claim := some 19850202, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 85다카693-3 (선고 19881011). 시효 기산일은 피해자의 등기가 현실적으로 말소될 것이 확실시되어 손해의 결과 발생이 현실화된 때, 즉 국가가 제기한 말소등기소송이 국가 승소로 확정된 때(1980.10.27. 및 1981.11.6.)이므로 피고의 시효항변을 배척한 원심이 정당하다고 하였다. 소장 송달 익일이 1981.3.29.로서 그 직전에 소가 제기되었다. 말소등기 미경료·계속 사용 중이 -/
def «85다카693-3» : Facts := { date := 19801027, decided := 19881011, act := some 19801027, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 87다카2005-1 (선고 19881227). 원심은 사고일(1983.9.11.)부터 시효가 진행한다고 보아 1986.8.6. 소 제기시 청구한 300만 원을 넘는 1986.11.17. 확장 부분이 시효 소멸했다고 했으나, 대법원은 노동능력상실 원인이 된 후유증은 사고 당시는 물론 1984.1.12. 중간치료 당시에도 판명하기 어려웠고 1986.3.31. 치료종결 당시 판명되었으므로 그때 손해를 알았다 -/
def «87다카2005-1» : Facts := { date := 19830911, decided := 19881227, act := some 19830911, know := some 19860331, claim := some 19861117, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 89다카2285-3 (선고 19890912). 원심은 손해를 안 날은 그 행위가 불법행위를 구성한다는 사실까지 안 날이라고 하고, 환송판결이 원고에게 송달된 날 비로소 지점장의 행위가 불법행위임을 알았다고 인정하여 시효항변을 배척했으며 대법원은 이를 수긍하였다. 송달일·소 제기일은 판결문에 나타나지 않는다. -/
def «89다카2285-3» : Facts := { date := 19890912, decided := 19890912, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 88다카32371-3 (선고 19890926). 담당대리의 진의 아닌 행위는 이례적이고 형사판결도 예금계약 유효를 전제했으며, 대법원 1987.7.7. 선고 86다카1004 판결로 비로소 예금계약 성립이 부정되었으므로, 원고들은 그 판결이 있은 때 위법성과 손해 발생을 인식했다고 보아 수기통장 신고일(1983.8.25.경)부터 시효가 진행한다는 피고 항변을 배척한 원심을 수긍하였다. -/
def «88다카32371-3» : Facts := { date := 19890926, decided := 19890926, know := some 19870707, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 89다카6584-1 (선고 19890926). 원심은 사고 직후 또는 늦어도 증거보전 현장검증이 있은 1983.12.경 손해와 가해자를 알았다고 보아 1987.5.2. 제소 전 시효가 완성되었다고 했으나, 대법원은 피해자 원고 박보순이 도리어 가해자로 형사소추를 받고 있었으므로 그에 대한 무죄(본건은 1986.12.5. 항소심 공소기각 판결, 그 후 확정)판결이 확정된 때가 '가해자를 안 날'이라며 파 -/
def «89다카6584-1» : Facts := { date := 19830921, decided := 19890926, act := some 19830921, claim := some 19870502, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 88다카32500-2 (선고 19891114). 국가배상법 제2조 제1항 전단 사건에는 같은 법 제8조로 민법 제766조 단기시효가 적용되고, 가해자를 안다는 것은 가해 공무원과 국가·지자체 사이의 공법상 근무관계와 직무집행 관련성을 인식하는 것이다. 원고가 피고가 배상청구 상대방이라는 사실을 구체적으로 안 것은 허가취소 관련 항소심판결을 송달받은 1987.3.13.경이고 그로부터 3년 내 제소되어 시효 -/
def «88다카32500-2» : Facts := { date := 19891114, decided := 19891114, know := some 19870313, knowUnknown := some false, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 88다카25168-1 (선고 19900112). 피고는 동일인 증명 발급(1976.1.20.) 또는 경정등기(1976.1.22.)부터 10년이 지났다고 항변했으나, 가해행위와 현실적 손해 발생 사이에 시간적 간격이 있는 경우 '불법행위를 한 날'은 손해의 결과 발생이 현실화된 때로서 근저당권설정등기 말소판결이 확정된 때(1986.8.경)이고, 단기시효의 손해를 안 날도 그 확정시라며 시효항변 배척을 수긍 -/
def «88다카25168-1» : Facts := { date := 19860801, decided := 19900112, act := some 19860801, know := some 19860801, knowUnknown := some false, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 90다카17153-2 (선고 19901113). 원심은 불법행위일(1984.5.31.)부터 3년으로 소멸했다고 했으나, 대법원은 원고가 다른 토지 가등기 말소소송을 제기한 1984.7.18.경 강박상태에서 벗어나 강박행위의 위법성을 알고 소를 제기할 수 있었으므로 그날이 기산일이라고 하면서도, 그로부터 3년이 지난 1988.7.25. 제소로 청구권이 소멸했다는 결론은 정당하다고 하였다. -/
def «90다카17153-2» : Facts := { date := 19840531, decided := 19901113, act := some 19840531, know := some 19840718, claim := some 19880725, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 90다16474-2 (선고 19910222). 손해는 환지처분 공고일(1973.7.4.)이 종료한 때 발생하므로 그 다음날부터 민법 제766조 제2항의 10년 시효가 진행하고, 1988.9.3. 제소는 10년 경과 후여서 청구권이 소멸했다. 원심이 공고일부터 기산한 것은 잘못이나 결과에 영향이 없다. 시효항변 수용이 헌법위반이라는 주장도 배척하였다. -/
def «90다16474-2» : Facts := { date := 19730704, decided := 19910222, act := some 19730704, claim := some 19880903, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 90다8152-2 (선고 19910322). 인감명의인이 1984.12.25. 배서·근저당설정 사실이 없다고 통보한 것만으로는 공무원의 부정발급을 알았다고 볼 수 없고, 원고가 명의인을 상대로 한 물품대금 소송에서 패소가 확정된 1986.8.19. 비로소 불법행위를 확정적으로 알았다는 원심을 수긍하였다. 소 제기일은 판결문에 나타나지 않는다. -/
def «90다8152-2» : Facts := { date := 19790811, decided := 19910322, act := some 19790811, know := some 19860819, knowUnknown := some false, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 90다11554-2 (선고 19910712). 원심은 1988.12.경 국회 청문회 때 비로소 불법행위임을 알았다며 시효항변을 배척했으나, 대법원은 원고 1이 불법행위 요건사실을 의원면직처분 시(1980.8.8.)에 이미 알았고 손해 발생은 각 일실급료·퇴직금 지급일(1980.9.1.~1982.9.26. 정년)에 알았으며 청문회로 안 것은 이면사정에 불과하다고 하여, 시효는 각 지급일부터 진행한다고 보 -/
def «90다11554-2» : Facts := { date := 19800808, decided := 19910712, act := some 19800808, know := some 19800901, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 92다2011-1 (선고 19920414). 원고는 1982.6.10. 부상, 이후 골수염 치료를 계속했는데, 늦어도 1986.1.20.(백병원 통원치료 종료)에는 손해 발생을 알았고 청구한 손해(1986.1.31.까지 일실수입)도 예상 못한 새로운 손해가 아니므로, 3년 경과 후인 1989.5.19. 제기된 소의 청구권은 시효소멸하였다는 원심을 수긍하였다. 피고의 시효이익 포기도 인정하지 않았다. -/
def «92다2011-1» : Facts := { date := 19820610, decided := 19920414, act := some 19820610, know := some 19860120, claim := some 19890519, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 91다40146-2 (선고 19920612). 원심은 발행인 상대 어음금청구 패소판결 확정일(1990.3.27.)에 비로소 손해를 알았다며 시효항변을 배척했으나, 대법원은 어음금소송에서 원고가 1985.10.경 피고의 사용자책임을 주장한 점 등에 비추어 늦어도 1985.10.경 손해 및 가해자를 알았다고 보아, 1990.8.20. 소 제기 시 3년이 지났다는 취지로 파기환송하였다. 안 날은 '1985. -/
def «91다40146-2» : Facts := { date := 19840508, decided := 19920612, act := some 19840508, know := some 19851001, claim := some 19900820, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 92다28365-2 (선고 19921113). 공무원의 사무착오(1968.10.28.경)로 손해가 생겼으나, 원고는 소유권이전등기 등 청구소송(87가단2448)의 패소판결이 확정된 1989.12.21.에 비로소 토지 소유권을 확정적으로 취득할 수 없게 되었으므로 소멸시효는 그 판결확정일부터 진행한다는 원심을 수긍하고 피고 국가의 상고를 기각하였다. 소 제기일은 판결문에 나타나지 않으며, 국가 상대 금전 -/
def «92다28365-2» : Facts := { date := 19891221, decided := 19921113, act := some 19891221, know := some 19891221, knowUnknown := some false, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 92다29924-2 (선고 19921208). 원심은 1990.3.27.자 신체감정결과 고지 시 손해 전부를 알았다며 항변을 배척하였고, 대법원은 그 기산점 판단(감정회보 취지 미심리)은 잘못이라 하면서도, 1986.8.5. 소장이 신체감정 후 확장을 전제로 한 일부청구여서 소 제기로 인한 시효중단 효력이 손해배상채권 전부에 미치므로 1991.8.29. 확장 부분도 시효완성되지 않았다고 보아 결론을 유 -/
def «92다29924-2» : Facts := { date := 19850920, decided := 19921208, act := some 19850920, claim := some 19860805, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 92다42583-1 (선고 19921208). 원고 1이 1986.9.28. 사고로 중상을 입은 이상 비뇨기과적 후유증 외의 장해로 인한 손해는 사고 당시 알았으므로 그때부터 시효가 진행하여 소멸하였다는 원심을 수긍하였다(1987.3.5.부터 기산될 수 있는 듯한 원심 설시는 결과에 영향 없음). 소 제기일은 판결문에 없음. -/
def «92다42583-1» : Facts := { date := 19860928, decided := 19921208, act := some 19860928, know := some 19860928, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 92다42583-2 (선고 19921208). 비뇨기과적 후유증은 사고 당시 예상할 수 없었고 1987.10.24.경 판명되었으므로 그때 비로소 손해를 알았고 시효는 그때부터 진행한다는 원심을 수긍하여 피고 상고를 기각하였다. -/
def «92다42583-2» : Facts := { date := 19860928, decided := 19921208, act := some 19860928, know := some 19871024, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 93다1770-2 (선고 19930629). 피보험자 강진용달은 특별한 사정이 없는 한 사고 당시(1985.3.20.) 손해 및 가해자를 알았으므로 그 손해배상청구권은 사고 다음날부터 3년이 경과한 1988.3.21. 시효로 소멸하였고, 보험자는 이를 대위할 수 없다는 원심을 수긍하였다. 보험자대위로 취득한 권리는 보험금 지급 시부터 10년 시효의 특별한 권리라는 상고논지를 배척하였다. 소 제기일은  -/
def «93다1770-2» : Facts := { date := 19850320, decided := 19930629, act := some 19850320, know := some 19850320, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 93다357-1 (선고 19930727). 1981.5.29. 사고로 입은 요추 추간판탈출증의 후유장해는 상해 부위·정도, 치료 경과, 후유증이 대부분 생기는 점 등에 비추어 사고일 당시 현실화되었다고 보아 제766조 제2항의 10년 시효가 1981.5.29.부터 진행하여 완성되었다는 원심을 수긍하였다. 장기시효는 피해자가 후유장해 발생을 예상할 수 있었는지와 무관하게 진행한다. 소 제기일은 판결문 -/
def «93다357-1» : Facts := { date := 19810529, decided := 19930727, act := some 19810529, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 93다357-2 (선고 19930727). 피고 회사가 1990.1.29.경 재요양신청서, 1990.6.경 평균임금개정신청서, 1990.9.14. 장해보상청구서에 사업주 증명을 해 준 것은 산재보험법 시행령에 따른 증명·조력에 불과하여 손해배상채무 승인으로 볼 수 없어 시효중단이 없다는 원심을 수긍하였다. -/
def «93다357-2» : Facts := { date := 19810529, decided := 19930727, act := some 19810529, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 92다3298-2 (선고 19930824). 원고들은 불법행위 요건사실을 해임발령 시 이미 알았고 손해발생은 각 일실급료·퇴직금 지급일에 알았으므로 시효는 그 지급일부터 진행한다는 원심(시효완성 취지)을 수긍하였다(90다11554 참조). 피고공사가 직원에게만 보상하고 임원인 원고들에게 보상하지 않았어도 신의칙 위반이 아니라고 하였다. 해임발령일·소 제기일은 판결문에 없음. -/
def «92다3298-2» : Facts := { date := 19930824, decided := 19930824, stateMoney := some false, pastHistory := some false, minorSexual := some false, abuse := some false }

/-- 93다23879-1 (선고 19930827). 사고가 피고 회사 시공 작업 중 발생하고 감독자·원인 제공 근로자·피해자 모두 피고 회사 근로자였으므로 피해자는 사고 당시(1988.9.12.) 손해와 가해자를 구체적으로 인식하였고, 도급인 상대 소송 패소판결 선고일(1991.4.26.)에 비로소 알았다는 주장은 배척되었다. 소는 사고일부터 3년이 지난 후 제기되어 시효소멸하였다는 원심을 수긍하였다(소 제 -/
def «93다23879-1» : Facts := { date := 19880912, decided := 19930827, act := some 19880912, know := some 19880912, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 93다55845-1 (선고 19940125). 대법원이 1988.6.28. 명패 고안이 원고 실용신안권의 권리범위에 속한다며 특허청 심결을 파기환송한 때 원고가 침해 사실과 손해 및 가해자를 현실적·구체적으로 알았다고 본 원심(시효소멸 취지)을 수긍하였다. 피고 1의 5,000만 원 배상 약정 주장도 배척되었다. 침해행위일·소 제기일은 판결문에 없음. -/
def «93다55845-1» : Facts := { date := 19940125, decided := 19940125, know := some 19880628, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 93다59304-2 (선고 19940426). 원고 1(1986.11.28. 출생)은 1986.12.1. 호흡중단 후 1987.12. 뇌성마비로 판명되었다. 모가 1988.6.17. 의사를 업무상과실치상죄로 고소한 사실만으로는 인과관계와 과실을 알았다고 할 수 없으므로(고소는 불기소처분), 그때부터 3년 경과 후 제기된 소의 청구권이 시효소멸하였다는 피고들의 항변을 배척한 원심을 수긍하였다. 소 제기일 -/
def «93다59304-2» : Facts := { date := 19861201, decided := 19940426, act := some 19861201, knowUnknown := some true, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 92다22831-1 (선고 19940729). 원고들은 면직처분무효확인 판결이 확정된 1990.2.9.에 손해를 알았다고 보아 피고 은행의 소멸시효항변을 배척한 원심을 수긍하였다. 면직처분일·소 제기일은 판결문에 없음. -/
def «92다22831-1» : Facts := { date := 19940729, decided := 19940729, know := some 19900209, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 94다16359-1 (선고 19950203). 원심은 사고일(1988.9.4.)에 손해와 가해자를 알았고 예견 불가능한 새 손해의 증거가 없다며 1992.12.2. 제기된 소의 청구를 시효소멸로 모두 기각했으나, 대법원은 척골 신경지연마비 후유증이 1990.12.에야 판명되었고 1988.10.22. 진단 시에는 증세가 없었으므로 사고 당시 예상할 수 없었을 여지가 있다며 증세 발현 시기·원인을 더 심리 -/
def «94다16359-1» : Facts := { date := 19880904, decided := 19950203, act := some 19880904, claim := some 19921202, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 94다30263-1 (선고 19950210). 소 제기(1991.7.24.) 약 9년 전 교통사고로 뇌를 심하게 다친 원고는 1989.경까지 인식·판단능력이 정상인에 훨씬 못 미쳐 부상 사실을 알았더라도 손해 및 가해자를 현실적·구체적으로 인식하였다고 할 수 없으므로, 소 제기 3년 전에 이미 알았음을 전제로 한 피고의 시효항변을 배척한 원심을 수긍하였다. 사고일은 '약 9년 전'으로만 기재되어 act -/
def «94다30263-1» : Facts := { date := 19950210, decided := 19950210, claim := some 19910724, knowUnknown := some true, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 94다13435-2 (선고 19950630). 피고는 학교설립 불승인일(1979.7.23.)부터 10년이 지나 1989.10.23. 소가 제기되었다고 주장했으나, 불법행위 시점은 토지를 제3자에게 매도·이전등기하여 환매권을 상실시킨 때(1987.1.19.)이므로 주장은 이유 없고, 원심의 판단누락은 결과에 영향이 없다고 하였다. -/
def «94다13435-2» : Facts := { date := 19870119, decided := 19950630, act := some 19870119, claim := some 19891023, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 94다13435-3 (선고 19950630). 원고들이 매도 당시 토지를 돌려달라고 요구한 것만으로 손해발생을 알았다고 보기 어렵고(입증책임은 시효이익 주장자), 나아가 1989.10.23. 환매권에 기한 소유권이전등기청구 소 제기가 기본적 권리관계에 관한 재판상 청구로서 시효를 중단시켰으므로, 1990.11.15. 예비적으로 추가된 손해배상청구는 시효완성되지 않았다는 원심을 수긍하였다. -/
def «94다13435-3» : Facts := { date := 19870119, decided := 19950630, act := some 19870119, claim := some 19891023, knowUnknown := some true, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 95다32228-1 (선고 19951110). 원심은 사고일(1991.7.2.)을 기산점으로 보고 1994.11.9. 제기된 소의 청구권이 시효소멸하였다고 했으나, 대법원은 초진 시 의사로부터 사고와 무관하다는 진단을 받은 흉추부 압박골절 손해는 정밀검사 결과가 나온 1991.11.14.에 비로소 알았다고 보아야 하므로 3년이 경과하지 않았다며 파기환송하였다. -/
def «95다32228-1» : Facts := { date := 19910702, decided := 19951110, act := some 19910702, know := some 19911114, claim := some 19941109, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 95다30352-1 (선고 19951114). 회계서류 조작에 의한 횡령은 상당한 조사를 해야 밝혀지므로, 1988.가을 교사 농성, 1988.10.말 교육위 감사반 파견, 1988.11.7. 검찰 고발, 1988.11.8. 이사장 사임 등만으로는 원고 법인 이사장이 소 제기 시부터 역산 3년이 되는 1988.12.5.까지 횡령 사실을 구체적·현실적으로 인식하였다고 볼 수 없다는 원심을 수긍하였다. c -/
def «95다30352-1» : Facts := { date := 19951114, decided := 19951114, claim := some 19911205, knowUnknown := some true, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 95다33450-1 (선고 19960823). 원심은 사고일(1991.5.28.)에 손해 및 가해자를 알았다며 1994.8.6. 제기된 소의 청구권이 시효소멸하였다고 했으나, 대법원은 가해자의 허위진술로 원고 측 운전자가 과실이 더 크다며 기소되고 가해자가 위증까지 한 상황에서는 손해배상청구가 사실상 불가능하였으므로 위증 유죄판결이 확정된 때(1994.6.22. 선고, 그 무렵 확정)부터 시효가 진행한 -/
def «95다33450-1» : Facts := { date := 19910528, decided := 19960823, act := some 19910528, know := some 19940622, claim := some 19940806, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 94다22927-3 (선고 19961219). 원심은 대통령·국방부장관 담화와 원고의 피해신고(1989.1.5.)가 채무승인·시효이익 포기라며 피고의 시효항변을 배척했으나, 다수의견은 담화는 정치적 시정방침의 표명에 불과하여 사법상 채무승인·시효이익 포기가 아니라며 파기환송하였다(시효완성 방향). 반대의견(4인)은 담화와 신고 접수로 신뢰가 생겨 국가의 시효항변은 신의칙에 반하는 권리남용이라 하였으나  -/
def «94다22927-3» : Facts := { date := 19961219, decided := 19961219, stateMoney := some true, minorSexual := some false, abuse := none }

/-- 94다23692-1 (선고 19970211). 원고는 삼청교육 중 병사들의 구타로 상해를 입은 1980.8.20.경 손해 및 가해자를 알았으므로 3년 경과로, 그렇지 않더라도 불법행위 종료일부터 예산회계법상 5년 경과로 시효소멸하였다는 원심을 수긍하고, 1988.12.3. 국방부장관 담화로 비로소 권리행사가 가능해졌다는 주장을 배척하였다. 소 제기일은 판결문에 없음. 과거사정리법 해당 여부는 판결문에  -/
def «94다23692-1» : Facts := { date := 19800820, decided := 19970211, act := some 19800820, know := some 19800820, knowUnknown := some false, stateMoney := some true, minorSexual := some false, abuse := some false }

/-- 94다23692-2 (선고 19970211). 대통령(1988.11.26.)·국방부장관(1988.12.3.) 담화는 정치적 시정방침 표명에 불과하여 채무승인이나 시효이익 포기가 아니고(94다22927 전원합의체 판결 참조), 대통령이 정치·도의적 책임을 지는 것은 별론으로 하고 국가의 소멸시효 주장이 금반언이나 신의칙에 반하는 권리남용이라 할 수 없다고 하였다. -/
def «94다23692-2» : Facts := { date := 19800820, decided := 19970211, act := some 19800820, know := some 19800820, knowUnknown := some false, stateMoney := some true, minorSexual := some false, abuse := some false }

/-- 96다1733-2 (선고 19970211). 공동광업권자는 손해배상청구권을 준합유하므로, 기존 공동광업권자(원고들)가 시효완성 전에 소를 제기하여 청구권 전부의 시효가 중단되었고, 그 후 지분을 양수한 공동소송참가인들도 시효가 중단된 청구권을 준합유하므로 그 지분 부분만 따로 시효가 진행하지 않는다며 피고의 시효항변을 배척한 원심을 수긍하였다. 사고일·소 제기일은 판결문에 없음. -/
def «96다1733-2» : Facts := { date := 19970211, decided := 19970211, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 96다36159-2 (선고 19970214). 원고의 중지요청에 대해 피고와 소외 회사가 침해가 아니라며 특허청에 소극적 권리범위확인심판과 등록무효심판을 청구한 상황에서는 원고가 대법원에서 그 심판이 확정된 때 비로소 불법행위를 알았다고 보아 그날부터 단기시효가 진행한다는 원심(시효항변 배척)을 수긍하였다. 심판 확정일·소 제기일은 판결문에 없어 know_date는 null. -/
def «96다36159-2» : Facts := { date := 19970214, decided := 19970214, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 95다29895-3 (선고 19971212). 원고는 세금을 부담한 1981.4.경 손해 및 가해자를 알아 1984.4.경 단기시효기간이 완료될 것이나, 피고가 분쟁해결약정에 따른 행정적 구제절차(1983.3.30. 청구, 1983.5.10. 소청 이의, 1986.8.25. 인용결정, 1989.9.29. 오류 있는 재심 기각결정)로 원고가 시효중단 조치를 미루도록 유인하였고 원고는 절차 종료 후 상당  -/
def «95다29895-3» : Facts := { date := 19810401, decided := 19971212, act := some 19810401, know := some 19810401, claim := some 19900123, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false, abuse := some true }

/-- 95다37421-1 (선고 19971216). 노동부장관이 보험급여로 대위 취득한 손해배상청구권은 동일성이 유지되므로 시효 기산점과 기간도 그 청구권 자체를 기준으로 하고(92다10968 판결 변경), 피재근로자는 상해를 입은 1991.4.8. 손해 및 가해자를 알았으므로 3년이 경과한 1994.5.2. 제기된 소의 대위청구권은 시효완성되었다는 원심을 수긍하였다(전원합의체). -/
def «95다37421-1» : Facts := { date := 19910408, decided := 19971216, act := some 19910408, know := some 19910408, claim := some 19940502, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 97다28780-1 (선고 19971226). 원고 1은 1987.3.경 퇴사 후 1989.경 진폐증 의심, 1990.4.28. 무장해 판정을 받았으나, 1993.1. 재검진에서 병형 2형 소견을 받고 1993.4.30. 노동부로부터 진폐요양급여대상자 결정 통지를 받은 때 비로소 중증 진폐증 이환 사실을 현실적·구체적으로 인식하였다고 보아 단기시효 기산일을 1993.4.30.로 본 원심을 수긍하였다.  -/
def «97다28780-1» : Facts := { date := 19971226, decided := 19971226, know := some 19930430, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 97다44539-1 (선고 19980123). 피고 의정부시가 환지를 정하지 않고 청산금도 교부하지 않은 채 환지처분 확정공고(1976.9.28.)를 하여 원고가 소유권을 상실한 데 따른 손해배상청구권은 공고일 다음날부터 민법 제766조 제2항의 시효가 진행하여, 10년이 지난 1994.11.22. 제기된 소의 청구권은 소멸하였다는 원심을 수긍하였다. 상고심에서 처음 주장한 최고·승인 등 시효중단 주장 -/
def «97다44539-1» : Facts := { date := 19760928, decided := 19980123, act := some 19760928, claim := some 19941122, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 97다36613-1 (선고 19980508). 가해행위(부실시공)와 현실적 손해 발생 사이에 시간적 간격이 있는 경우 '불법행위를 한 날'은 손해가 현실화된 때로서, 부실시공으로 인한 손해는 사고 발생일인 1993.1.7.에 현실화되었고 소 제기일까지 10년이 경과하지 않았다며 피고(망 소외 1의 소송수계인들)의 시효항변을 배척한 원심을 수긍하였다. 소 제기일은 판결문에 없음. -/
def «97다36613-1» : Facts := { date := 19930107, decided := 19980508, act := some 19930107, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 98다7001-2 (선고 19980710). 원고 1은 1992.1.18.경~2.17.경 신병교육 중 구타로 상해를 입고 1992.12.15. 의병제대, 1993.6.7. 제기한 전소는 국가배상법 제2조 제1항 단서로 패소확정되었다. 1996.3.7.경 보훈수혜 대상이 아니라는 통지를 받기 전까지는 손해배상청구권 행사에 법률상 장애가 있었으므로 그 무렵부터 시효가 진행하여 1996.9.18. 제기된  -/
def «98다7001-2» : Facts := { date := 19920118, decided := 19980710, act := some 19920118, know := some 19960307, claim := some 19960918, knowUnknown := some false, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 98다34126-2 (선고 19981110). 원심은 조합장이 1990.5.20.경~1991.8.24. 부당출고를 알았으므로 조합도 그때 알았다며 1995.5.9. 제기된 소의 청구가 시효소멸하였다고 했으나, 대법원은 대표자가 가담한 경우 법인의 이익을 정당하게 보전할 다른 임원 등이 안 때부터 진행한다며, 감사들의 자체 감사가 종료된 1993.11.30.부터 시효가 진행한다고 보아 해당 원고 패소부분 -/
def «98다34126-2» : Facts := { date := 19900520, decided := 19981110, act := some 19900520, know := some 19931130, claim := some 19950509, knowUnknown := some false, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 98다30285-1 (선고 19990323). 원고 1은 감사원에 진정서를 제출한 1991.11.25.경 부당한 설계변경으로 인한 손해 및 가해자를 알았고, 설계변경이 계속적 준공지연의 일환이더라도 그 손해에 관하여는 별개로 시효가 진행하므로, 3년이 지난 1995.4.20. 제기된 소의 이 부분 청구는 시효소멸하였다는 원심을 수긍하였다. 설계변경 일자는 판결문에 특정되지 않음. -/
def «98다30285-1» : Facts := { date := 19990323, decided := 19990323, know := some 19911125, claim := some 19950420, knowUnknown := some false, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 98다30285-2 (선고 19990323). 원심은 준공검사 완료일(1994.5.4.)부터 시효가 기산된다며 항변을 배척했으나, 대법원은 계속적 불법행위의 손해는 날마다 새로운 불법행위로서 각 손해를 안 때부터 별도로 시효가 진행하고, 1991.11.25. 진정 이후에는 손해 발생 시마다 알았으므로 1995.4.20.부터 소급 3년인 1992.4.20. 이전 손해는 시효완성되었다며 피고 대한민국 패소 -/
def «98다30285-2» : Facts := { date := 19910301, decided := 19990323, act := some 19910301, know := some 19911125, claim := some 19950420, knowUnknown := some false, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 98다30285-3 (선고 19990323). 1992.4.20. 이후 1994.5.4. 준공검사 시까지 날마다 발생한 손해는 각 발생·인지일부터 3년 내인 1995.4.20. 소가 제기되어 시효가 완성되지 않았다(대법원 법리에 따른 결과). 날짜는 소급 3년 기준일로 기재. -/
def «98다30285-3» : Facts := { date := 19920420, decided := 19990323, act := some 19920420, know := some 19920420, claim := some 19950420, knowUnknown := some false, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 99다3143-2 (선고 19990611). 피해차량 소유자 소외 1에게 지급한 물적 손해 보험금(1992.8.14.)에 관하여 원고는 구상권이 아니라 소외 1의 피고들에 대한 손해배상채권 자체를 대위 취득하므로, 소외 1이 손해 및 가해자를 안 때부터 민법 제766조 제1항의 3년 시효가 진행한다. 이를 10년 시효의 구상권으로 본 원심은 위법하다며 소외 1이 안 때를 심리하여 시효완성 여부를 판단 -/
def «99다3143-2» : Facts := { date := 19920716, decided := 19990611, act := some 19920716, claim := some 19970809, stateMoney := some false, pastHistory := some false, minorSexual := some false }

/-- 98다11529-3 (선고 19991123). 허가어업 피해는 장기간 계속적·누적적으로 확대된 손해로서 공사 착수 당시에는 현실적으로 확정되었거나 구체적으로 인식되었다고 보기 어렵고, 방조제 물막이공사가 끝난 1991.12.14.경에야 피해를 통일적으로 인식할 수 있었다며 피고 당진군의 시효항변을 배척한 원심을 수긍하였다. 공사 착수일·소 제기일은 판결문에 없음. 피고가 지방자치단체여서 state_mo -/
def «98다11529-3» : Facts := { date := 19991123, decided := 19991123, know := some 19911214, knowUnknown := some false, stateMoney := some true, pastHistory := some false, minorSexual := some false }

/-- 98다42929-3 (선고 19991207). 지점장 소외 1이 1983. 이전 환매채예수금을 횡령한 뒤 입출금확인서 발행 등 일련의 행위로 원고들의 권리행사나 시효중단을 불가능하거나 현저히 곤란하게 하였으므로, 사용자인 파산회사가 횡령행위 시부터 10년 경과만을 내세워 소멸시효를 주장하는 것은 신의칙에 반하는 권리남용이라 하였다. 원심이 기산점을 횡령 발각 시(1994.11.경)로 본 점은 판단할 필 -/
def «98다42929-3» : Facts := { date := 19991207, decided := 19991207, stateMoney := some false, pastHistory := some false, minorSexual := some false, abuse := some true }

theorem «63다626-1_ok» : calibrated «63다626-1» = unlawful := by decide
theorem «64다1696-1_fail» : calibrated «64다1696-1» ≠ undetermined := by decide
theorem «65다924-1_fail» : calibrated «65다924-1» ≠ lawful := by decide
theorem «66다615-1_fail» : calibrated «66다615-1» ≠ undetermined := by decide
theorem «66다1051-2_ok» : calibrated «66다1051-2» = lawful := by decide
theorem «68다1896-2_fail» : calibrated «68다1896-2» ≠ lawful := by decide
theorem «69다597-1_fail» : calibrated «69다597-1» ≠ lawful := by decide
theorem «70다452-2_ok» : calibrated «70다452-2» = unlawful := by decide
theorem «70다269-1_ok» : calibrated «70다269-1» = unlawful := by decide
theorem «73다1501-2_fail» : calibrated «73다1501-2» ≠ lawful := by decide
theorem «74다3-2_fail» : calibrated «74다3-2» ≠ lawful := by decide
theorem «74다647-1_ok» : calibrated «74다647-1» = lawful := by decide
theorem «76다2520-1_ok» : calibrated «76다2520-1» = unlawful := by decide
theorem «76다1356-2_fail» : calibrated «76다1356-2» ≠ undetermined := by decide
theorem «76다256-1_fail» : calibrated «76다256-1» ≠ undetermined := by decide
theorem «76다2008-1_fail» : calibrated «76다2008-1» ≠ undetermined := by decide
theorem «76다1778-1_ok» : calibrated «76다1778-1» = unlawful := by decide
theorem «79다586-2_ok» : calibrated «79다586-2» = unlawful := by decide
theorem «80다1713-2_ok» : calibrated «80다1713-2» = unlawful := by decide
theorem «80다2150-1_ok» : calibrated «80다2150-1» = unlawful := by decide
theorem «81다1071-1_ok» : calibrated «81다1071-1» = unlawful := by decide
theorem «84다552-2_ok» : calibrated «84다552-2» = unlawful := by decide
theorem «85다402-1_fail» : calibrated «85다402-1» ≠ lawful := by decide
theorem «83다카2022-1_ok» : calibrated «83다카2022-1» = unlawful := by decide
theorem «86다카536-1_ok» : calibrated «86다카536-1» = lawful := by decide
theorem «86다카536-2_ok» : calibrated «86다카536-2» = unlawful := by decide
theorem «85다카693-3_ok» : calibrated «85다카693-3» = unlawful := by decide
theorem «87다카2005-1_ok» : calibrated «87다카2005-1» = unlawful := by decide
theorem «89다카2285-3_ok» : calibrated «89다카2285-3» = unlawful := by decide
theorem «88다카32371-3_ok» : calibrated «88다카32371-3» = unlawful := by decide
theorem «89다카6584-1_ok» : calibrated «89다카6584-1» = unlawful := by decide
theorem «88다카32500-2_ok» : calibrated «88다카32500-2» = unlawful := by decide
theorem «88다카25168-1_ok» : calibrated «88다카25168-1» = unlawful := by decide
theorem «90다카17153-2_ok» : calibrated «90다카17153-2» = lawful := by decide
theorem «90다16474-2_ok» : calibrated «90다16474-2» = lawful := by decide
theorem «90다8152-2_ok» : calibrated «90다8152-2» = unlawful := by decide
theorem «90다11554-2_fail» : calibrated «90다11554-2» ≠ lawful := by decide
theorem «92다2011-1_ok» : calibrated «92다2011-1» = lawful := by decide
theorem «91다40146-2_ok» : calibrated «91다40146-2» = lawful := by decide
theorem «92다28365-2_ok» : calibrated «92다28365-2» = unlawful := by decide
theorem «92다29924-2_ok» : calibrated «92다29924-2» = unlawful := by decide
theorem «92다42583-1_fail» : calibrated «92다42583-1» ≠ lawful := by decide
theorem «92다42583-2_ok» : calibrated «92다42583-2» = unlawful := by decide
theorem «93다1770-2_fail» : calibrated «93다1770-2» ≠ lawful := by decide
theorem «93다357-1_fail» : calibrated «93다357-1» ≠ lawful := by decide
theorem «93다357-2_fail» : calibrated «93다357-2» ≠ lawful := by decide
theorem «92다3298-2_ok» : calibrated «92다3298-2» = lawful := by decide
theorem «93다23879-1_fail» : calibrated «93다23879-1» ≠ lawful := by decide
theorem «93다55845-1_fail» : calibrated «93다55845-1» ≠ lawful := by decide
theorem «93다59304-2_ok» : calibrated «93다59304-2» = unlawful := by decide
theorem «92다22831-1_ok» : calibrated «92다22831-1» = unlawful := by decide
theorem «94다16359-1_fail» : calibrated «94다16359-1» ≠ undetermined := by decide
theorem «94다30263-1_ok» : calibrated «94다30263-1» = unlawful := by decide
theorem «94다13435-2_ok» : calibrated «94다13435-2» = unlawful := by decide
theorem «94다13435-3_ok» : calibrated «94다13435-3» = unlawful := by decide
theorem «95다32228-1_ok» : calibrated «95다32228-1» = unlawful := by decide
theorem «95다30352-1_ok» : calibrated «95다30352-1» = unlawful := by decide
theorem «95다33450-1_ok» : calibrated «95다33450-1» = unlawful := by decide
theorem «94다22927-3_fail» : calibrated «94다22927-3» ≠ lawful := by decide
theorem «94다23692-1_ok» : calibrated «94다23692-1» = lawful := by decide
theorem «94다23692-2_ok» : calibrated «94다23692-2» = lawful := by decide
theorem «96다1733-2_ok» : calibrated «96다1733-2» = unlawful := by decide
theorem «96다36159-2_ok» : calibrated «96다36159-2» = unlawful := by decide
theorem «95다29895-3_ok» : calibrated «95다29895-3» = unlawful := by decide
theorem «95다37421-1_ok» : calibrated «95다37421-1» = lawful := by decide
theorem «97다28780-1_ok» : calibrated «97다28780-1» = unlawful := by decide
theorem «97다44539-1_ok» : calibrated «97다44539-1» = lawful := by decide
theorem «97다36613-1_ok» : calibrated «97다36613-1» = unlawful := by decide
theorem «98다7001-2_ok» : calibrated «98다7001-2» = unlawful := by decide
theorem «98다34126-2_ok» : calibrated «98다34126-2» = unlawful := by decide
theorem «98다30285-1_ok» : calibrated «98다30285-1» = lawful := by decide
theorem «98다30285-2_ok» : calibrated «98다30285-2» = lawful := by decide
theorem «98다30285-3_ok» : calibrated «98다30285-3» = unlawful := by decide
theorem «99다3143-2_fail» : calibrated «99다3143-2» ≠ undetermined := by decide
theorem «98다11529-3_ok» : calibrated «98다11529-3» = unlawful := by decide
theorem «98다42929-3_ok» : calibrated «98다42929-3» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «63다626-1_literal» : literal «63다626-1» = unlawful := by decide
theorem «64다1696-1_literal_fails» : literal «64다1696-1» ≠ undetermined := by decide
theorem «65다924-1_literal_fails» : literal «65다924-1» ≠ lawful := by decide
theorem «66다615-1_literal_fails» : literal «66다615-1» ≠ undetermined := by decide
theorem «66다1051-2_literal» : literal «66다1051-2» = lawful := by decide
theorem «68다1896-2_literal_fails» : literal «68다1896-2» ≠ lawful := by decide
theorem «69다597-1_literal_fails» : literal «69다597-1» ≠ lawful := by decide
theorem «70다452-2_literal» : literal «70다452-2» = unlawful := by decide
theorem «70다269-1_literal» : literal «70다269-1» = unlawful := by decide
theorem «73다1501-2_literal_fails» : literal «73다1501-2» ≠ lawful := by decide
theorem «74다3-2_literal_fails» : literal «74다3-2» ≠ lawful := by decide
theorem «74다647-1_literal» : literal «74다647-1» = lawful := by decide
theorem «76다2520-1_literal» : literal «76다2520-1» = unlawful := by decide
theorem «76다1356-2_literal_fails» : literal «76다1356-2» ≠ undetermined := by decide
theorem «76다256-1_literal_fails» : literal «76다256-1» ≠ undetermined := by decide
theorem «76다2008-1_literal_fails» : literal «76다2008-1» ≠ undetermined := by decide
theorem «76다1778-1_literal» : literal «76다1778-1» = unlawful := by decide
theorem «79다586-2_literal» : literal «79다586-2» = unlawful := by decide
theorem «80다1713-2_literal» : literal «80다1713-2» = unlawful := by decide
theorem «80다2150-1_literal» : literal «80다2150-1» = unlawful := by decide
theorem «81다1071-1_literal» : literal «81다1071-1» = unlawful := by decide
theorem «84다552-2_literal» : literal «84다552-2» = unlawful := by decide
theorem «85다402-1_literal_fails» : literal «85다402-1» ≠ lawful := by decide
theorem «83다카2022-1_literal» : literal «83다카2022-1» = unlawful := by decide
theorem «86다카536-1_literal» : literal «86다카536-1» = lawful := by decide
theorem «86다카536-2_literal» : literal «86다카536-2» = unlawful := by decide
theorem «85다카693-3_literal» : literal «85다카693-3» = unlawful := by decide
theorem «87다카2005-1_literal» : literal «87다카2005-1» = unlawful := by decide
theorem «89다카2285-3_literal» : literal «89다카2285-3» = unlawful := by decide
theorem «88다카32371-3_literal» : literal «88다카32371-3» = unlawful := by decide
theorem «89다카6584-1_literal» : literal «89다카6584-1» = unlawful := by decide
theorem «88다카32500-2_literal» : literal «88다카32500-2» = unlawful := by decide
theorem «88다카25168-1_literal» : literal «88다카25168-1» = unlawful := by decide
theorem «90다카17153-2_literal» : literal «90다카17153-2» = lawful := by decide
theorem «90다16474-2_literal» : literal «90다16474-2» = lawful := by decide
theorem «90다8152-2_literal» : literal «90다8152-2» = unlawful := by decide
theorem «90다11554-2_literal_fails» : literal «90다11554-2» ≠ lawful := by decide
theorem «92다2011-1_literal» : literal «92다2011-1» = lawful := by decide
theorem «91다40146-2_literal» : literal «91다40146-2» = lawful := by decide
theorem «92다28365-2_literal» : literal «92다28365-2» = unlawful := by decide
theorem «92다29924-2_literal» : literal «92다29924-2» = unlawful := by decide
theorem «92다42583-1_literal_fails» : literal «92다42583-1» ≠ lawful := by decide
theorem «92다42583-2_literal» : literal «92다42583-2» = unlawful := by decide
theorem «93다1770-2_literal_fails» : literal «93다1770-2» ≠ lawful := by decide
theorem «93다357-1_literal_fails» : literal «93다357-1» ≠ lawful := by decide
theorem «93다357-2_literal_fails» : literal «93다357-2» ≠ lawful := by decide
theorem «92다3298-2_literal_fails» : literal «92다3298-2» ≠ lawful := by decide
theorem «93다23879-1_literal_fails» : literal «93다23879-1» ≠ lawful := by decide
theorem «93다55845-1_literal_fails» : literal «93다55845-1» ≠ lawful := by decide
theorem «93다59304-2_literal» : literal «93다59304-2» = unlawful := by decide
theorem «92다22831-1_literal» : literal «92다22831-1» = unlawful := by decide
theorem «94다16359-1_literal_fails» : literal «94다16359-1» ≠ undetermined := by decide
theorem «94다30263-1_literal» : literal «94다30263-1» = unlawful := by decide
theorem «94다13435-2_literal» : literal «94다13435-2» = unlawful := by decide
theorem «94다13435-3_literal» : literal «94다13435-3» = unlawful := by decide
theorem «95다32228-1_literal» : literal «95다32228-1» = unlawful := by decide
theorem «95다30352-1_literal» : literal «95다30352-1» = unlawful := by decide
theorem «95다33450-1_literal» : literal «95다33450-1» = unlawful := by decide
theorem «94다22927-3_literal_fails» : literal «94다22927-3» ≠ lawful := by decide
theorem «94다23692-1_literal_fails» : literal «94다23692-1» ≠ lawful := by decide
theorem «94다23692-2_literal_fails» : literal «94다23692-2» ≠ lawful := by decide
theorem «96다1733-2_literal» : literal «96다1733-2» = unlawful := by decide
theorem «96다36159-2_literal» : literal «96다36159-2» = unlawful := by decide
theorem «95다29895-3_literal_fails» : literal «95다29895-3» ≠ unlawful := by decide
theorem «95다37421-1_literal» : literal «95다37421-1» = lawful := by decide
theorem «97다28780-1_literal» : literal «97다28780-1» = unlawful := by decide
theorem «97다44539-1_literal» : literal «97다44539-1» = lawful := by decide
theorem «97다36613-1_literal» : literal «97다36613-1» = unlawful := by decide
theorem «98다7001-2_literal» : literal «98다7001-2» = unlawful := by decide
theorem «98다34126-2_literal» : literal «98다34126-2» = unlawful := by decide
theorem «98다30285-1_literal» : literal «98다30285-1» = lawful := by decide
theorem «98다30285-2_literal» : literal «98다30285-2» = lawful := by decide
theorem «98다30285-3_literal» : literal «98다30285-3» = unlawful := by decide
theorem «99다3143-2_literal_fails» : literal «99다3143-2» ≠ undetermined := by decide
theorem «98다11529-3_literal» : literal «98다11529-3» = unlawful := by decide
theorem «98다42929-3_literal» : literal «98다42929-3» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("63다626-1", «63다626-1», unlawful),
  ("64다1696-1", «64다1696-1», undetermined),
  ("65다924-1", «65다924-1», lawful),
  ("66다615-1", «66다615-1», undetermined),
  ("66다1051-2", «66다1051-2», lawful),
  ("68다1896-2", «68다1896-2», lawful),
  ("69다597-1", «69다597-1», lawful),
  ("70다452-2", «70다452-2», unlawful),
  ("70다269-1", «70다269-1», unlawful),
  ("73다1501-2", «73다1501-2», lawful),
  ("74다3-2", «74다3-2», lawful),
  ("74다647-1", «74다647-1», lawful),
  ("76다2520-1", «76다2520-1», unlawful),
  ("76다1356-2", «76다1356-2», undetermined),
  ("76다256-1", «76다256-1», undetermined),
  ("76다2008-1", «76다2008-1», undetermined),
  ("76다1778-1", «76다1778-1», unlawful),
  ("79다586-2", «79다586-2», unlawful),
  ("80다1713-2", «80다1713-2», unlawful),
  ("80다2150-1", «80다2150-1», unlawful),
  ("81다1071-1", «81다1071-1», unlawful),
  ("84다552-2", «84다552-2», unlawful),
  ("85다402-1", «85다402-1», lawful),
  ("83다카2022-1", «83다카2022-1», unlawful),
  ("86다카536-1", «86다카536-1», lawful),
  ("86다카536-2", «86다카536-2», unlawful),
  ("85다카693-3", «85다카693-3», unlawful),
  ("87다카2005-1", «87다카2005-1», unlawful),
  ("89다카2285-3", «89다카2285-3», unlawful),
  ("88다카32371-3", «88다카32371-3», unlawful),
  ("89다카6584-1", «89다카6584-1», unlawful),
  ("88다카32500-2", «88다카32500-2», unlawful),
  ("88다카25168-1", «88다카25168-1», unlawful),
  ("90다카17153-2", «90다카17153-2», lawful),
  ("90다16474-2", «90다16474-2», lawful),
  ("90다8152-2", «90다8152-2», unlawful),
  ("90다11554-2", «90다11554-2», lawful),
  ("92다2011-1", «92다2011-1», lawful),
  ("91다40146-2", «91다40146-2», lawful),
  ("92다28365-2", «92다28365-2», unlawful),
  ("92다29924-2", «92다29924-2», unlawful),
  ("92다42583-1", «92다42583-1», lawful),
  ("92다42583-2", «92다42583-2», unlawful),
  ("93다1770-2", «93다1770-2», lawful),
  ("93다357-1", «93다357-1», lawful),
  ("93다357-2", «93다357-2», lawful),
  ("92다3298-2", «92다3298-2», lawful),
  ("93다23879-1", «93다23879-1», lawful),
  ("93다55845-1", «93다55845-1», lawful),
  ("93다59304-2", «93다59304-2», unlawful),
  ("92다22831-1", «92다22831-1», unlawful),
  ("94다16359-1", «94다16359-1», undetermined),
  ("94다30263-1", «94다30263-1», unlawful),
  ("94다13435-2", «94다13435-2», unlawful),
  ("94다13435-3", «94다13435-3», unlawful),
  ("95다32228-1", «95다32228-1», unlawful),
  ("95다30352-1", «95다30352-1», unlawful),
  ("95다33450-1", «95다33450-1», unlawful),
  ("94다22927-3", «94다22927-3», lawful),
  ("94다23692-1", «94다23692-1», lawful),
  ("94다23692-2", «94다23692-2», lawful),
  ("96다1733-2", «96다1733-2», unlawful),
  ("96다36159-2", «96다36159-2», unlawful),
  ("95다29895-3", «95다29895-3», unlawful),
  ("95다37421-1", «95다37421-1», lawful),
  ("97다28780-1", «97다28780-1», unlawful),
  ("97다44539-1", «97다44539-1», lawful),
  ("97다36613-1", «97다36613-1», unlawful),
  ("98다7001-2", «98다7001-2», unlawful),
  ("98다34126-2", «98다34126-2», unlawful),
  ("98다30285-1", «98다30285-1», lawful),
  ("98다30285-2", «98다30285-2», lawful),
  ("98다30285-3", «98다30285-3», unlawful),
  ("99다3143-2", «99다3143-2», undetermined),
  ("98다11529-3", «98다11529-3», unlawful),
  ("98다42929-3", «98다42929-3», unlawful)
]

end VJK.Civil.TortLimitation.Holdout

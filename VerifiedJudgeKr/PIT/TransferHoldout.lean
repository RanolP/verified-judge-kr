import VerifiedJudgeKr.PIT.Transfer

/-!
# 양도 해당 여부 holdout 판례 (규칙 고정 후)

`scripts/pit88/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.Transfer.Holdout

open Verdict

/-- 78누193-1 (선고 19780912). 원고는 대여금 담보로 형식상 매매 원인 가등기를 하였다가, 채무자의 부동산을 소개인이 제3자에게 매도하여 그 대금으로 채무 전액을 변제받고 담보를 해제하였을 뿐이며 원고 명의 이전등기와 제3자 앞 등기는 그 방편이었다. 대법원은 원고가 부동산을 취득하였다가 양도한 것이 아니라는 원심을 지지하였다. -/
def «78누193-1» : Facts := { date := 19780912, cause := some .security, forValue := some false, transferred := some true, securitySettled := some false, ownerTaxed := some false }

/-- 83누91-1 (선고 19830426). 원고는 대지·신축예정 건물을 매수하며 계약금만 지급하였고 건축허가 편의상 원고 명의 이전등기가 되었으나 매매계약이 합의해제되었으며, 이후 매도인이 제3자에게 매도하면서 원고 명의에서 제3자 명의로 등기되었다. 대법원은 원고가 취득하여 양도한 것으로 볼 수 없다는 원심을 지지하였다. -/
def «83누91-1» : Facts := { date := 19800413, cause := some .sale, forValue := some false, transferred := some false, rescinded := some true, ownerTaxed := some false }

/-- 82누450-1 (선고 19830510). 원고 등 6인은 대금 2억9천만원 중 6,787만여원만 지급한 상태에서 1977.8.31 갱개계약으로 매수인 지위를 한양주택에 넘기고 권리금을 받았다. 대법원은 사실상 소유권·처분권을 취득하지 못한 상태의 권리 양도로서 당시 법령상 과세근거가 없다는 원심을 지지하였다. -/
def «82누450-1» : Facts := { date := 19770831, cause := some .sale, forValue := some true, transferred := some false, ownerTaxed := some false }

/-- 83누48-1 (선고 19830510). 82누450과 같은 사실관계(원고 등 6인이 대금 2억9천만원 중 6,787만여원만 지급한 상태에서 매수인 지위를 한양주택에 양도)이다. 대법원은 잔금기일 경과만으로 사실상 소유권을 취득하였다고 볼 수 없어 매수인의 권리의무 양도에 불과하다는 원심을 지지하였다. -/
def «83누48-1» : Facts := { date := 19830510, cause := some .sale, forValue := some true, transferred := some false, ownerTaxed := some false }

/-- 83누120-1 (선고 19830524). 원심은 원고로부터 소외인 등 14인 앞으로의 이전등기가 채무담보 목적임을 확정하고, 시행령 제45조 제1항의 계약서 사본을 첨부하지 않았어도 양도담보로 인정하는 데 장애가 없다고 보았다. 대법원은 이를 정당하다고 하였다. -/
def «83누120-1» : Facts := { date := 19830524, cause := some .security, transferred := some true, securitySettled := some false, ownerTaxed := some true }

/-- 81누206-1 (선고 19830614). 원고는 대금 2,230만여원 중 계약금과 1차 중도금만 지급한 상태에서 1977.12.12 토지를 박성곤 등에게 매도하였고, 이후 갱개계약으로 박성곤 등이 매수인 지위를 승계해 잔금을 은행에 지급하고 등기를 받았다. 원심은 사실상 처분권 취득을 정지조건으로 한 양도라며 과세를 적법하다고 보았으나, 대법원은 매수인의 권리(부동산을 취득할 수 있는 권리)의 양 -/
def «81누206-1» : Facts := { date := 19771212, cause := some .sale, forValue := some true, transferred := some false, ownerTaxed := some false }

/-- 83누119-1 (선고 19830913). 82누450·83누48과 같은 사실관계(원고 등 6인이 대금 중 6,787만여원만 지급한 상태에서 매수인 지위를 한양주택에 양도)이다. 대법원은 매수인의 권리의무 양도에 불과하다는 원심을 지지하였다. -/
def «83누119-1» : Facts := { date := 19830913, cause := some .sale, forValue := some true, transferred := some false, ownerTaxed := some false }

/-- 83누289-1 (선고 19830913). 원고는 대여금 담보로 1979.6.18 매매 원인 이전등기를 받았다가 원리금을 수령하고 담보를 해제하여 서류를 교부하였고, 채무자가 1980.6.30 제3자에게 매도하여 7.1 등기되었다. 대법원은 담보 환원에 불과해 양도가 아니라는 원심을 지지하고, 시행령 제45조 제1항은 일응의 인정기준에 불과하다고 하였다. -/
def «83누289-1» : Facts := { date := 19800701, cause := some .security, forValue := some false, transferred := some true, securitySettled := some false, ownerTaxed := some false }

/-- 82누286-1 (선고 19840214). 원심은 1979.12.20 매수인 명의 등기가 실체관계에 부합해 양도가 확정되었고 이후 법정화해에 따른 등기 말소는 영향이 없다고 보았다. 대법원은 상계약정이 사회통념상 대금 거의 전부 지급에 해당하는지 심리해야 하고, 법정화해가 매매계약을 합의해제하여 원상회복하는 취지라면 양도차익이 없다고 보아 심리미진·법리오해로 파기환송하였다(대법원 법리 방향은 합의해 -/
def «82누286-1» : Facts := { date := 19791220, cause := some .sale, forValue := some true, ownerTaxed := some true }

/-- 83누575-1 (선고 19840214). 소외 유성수가 1960년경 매수하여 형인 원고 앞으로 등기해 두었다가 1979.2.8 신탁해지로 유성수 앞으로 이전등기하였다. 대법원은 신탁해지로 인한 소유권 환원은 유상의 사실상 이전이 아니라는 원심을 지지하였다. -/
def «83누575-1» : Facts := { date := 19790208, cause := some .nomineeReturn, forValue := some false, transferred := some true, ownerTaxed := some false }

/-- 83누717-1 (선고 19840424). 원고와 서병수는 공유 토지들을 1979.3.7 합의에 의한 공유물분할로 대가 없이 서로 지분이전등기하여 각 단독소유로 하였고 위치·가치 등에 비추어 공평하게 분할되었다. 대법원은 공유물분할로 인한 지분권이전은 유상양도가 아니라는 원심을 지지하였다. -/
def «83누717-1» : Facts := { date := 19790307, cause := some .partition, forValue := some false, transferred := some true, ownerTaxed := some true }

/-- 84누97-1 (선고 19840529). 83누717의 상대방 공유자 사건으로, 1979.3.7 합의에 의한 공유물분할로 대가 없이 지분이전등기하여 각 단독소유가 되었다. 대법원은 83누717을 인용하여 유상양도가 아니라는 원심을 지지하였다. -/
def «84누97-1» : Facts := { date := 19790307, cause := some .partition, forValue := some false, transferred := some true, ownerTaxed := some true }

/-- 84누117-1 (선고 19840626). 원고는 대여금 담보로 가등기 후 변제기 경과로 본등기를 하고 담보권 실행으로 제3자에게 4천만원에 매도해 채권에 충당하였다. 대법원은 담보권자에게 귀속할 양도소득이 없다고 하면서, 원심이 일부 잔액을 양도차익으로 보아 처분 일부를 유지한 것은 잘못이나 피고만 상고하여 원심 결론을 유지하였다. -/
def «84누117-1» : Facts := { date := 19840626, cause := some .security, forValue := some true, transferred := some true, securitySettled := some true, ownerTaxed := some false }

/-- 84누153-1 (선고 19840626). 원고는 처와 협의이혼하며 위자료 및 자녀양육비 조로 부동산지분을 이전하고 등기를 마쳤다. 대법원은 위자료·양육비 지급의무 소멸이라는 경제적 이익을 대가로 얻은 유상양도라는 원심을 지지하고, 양육비 부분은 양도가 아니라는 주장도 배척되었다고 보았다. -/
def «84누153-1» : Facts := { date := 19840626, cause := some .alimony, forValue := some true, transferred := some true, ownerTaxed := some true }

/-- 84누552-1 (선고 19841010). 김준수 등 3인이 1972년 매수한 토지를 원고 명의로 신탁하였다가 1981.9.29 신탁을 해지하고 1982.2.23 그들 명의로 이전등기하였다. 대법원은 유상양도가 아니라는 원심을 지지하였다. -/
def «84누552-1» : Facts := { date := 19820223, cause := some .nomineeReturn, forValue := some false, transferred := some true, ownerTaxed := some false }

/-- 84누392-1 (선고 19841226). 원고는 1979.10.3 동업계약으로 대지 736평을 2억원으로 평가하여 현물출자하고 다른 8인은 금전을 출자해 연립주택 신축·분양사업을 하였다. 대법원은 출자가 조합원 지위와 대가관계에 있어 유상양도라는 원심을 지지하였다. -/
def «84누392-1» : Facts := { date := 19841226, cause := some .inKind, forValue := some true, transferred := some true, ownerTaxed := some true }

/-- 84누533-1 (선고 19850213). 원고는 성업공사로부터 부동산을 매수하면서 대금 일부만 지급한 상태에서 채무변제 방법으로 매수인 지위를 소외 회사에 양도하였다. 대법원은 대금 일부 지급만으로는 사실상 소유권을 취득하지 못하므로 이는 매수인 지위(부동산을 취득할 수 있는 권리)의 양도일 뿐 토지·건물의 양도가 아니어서 당시 법상 과세대상이 아니라고 하여 원심을 지지하였다. cause는 계약상 -/
def «84누533-1» : Facts := { date := 19770518, cause := some .other, forValue := some true, transferred := some false, ownerTaxed := some false }

/-- 84누549-1 (선고 19850213). 원심은 조합원 지분의 처분 제한 등으로 출자자산이 출자자 지배를 벗어나지 않았고 조합원 지위 외 반대급부가 없어 유상이전이 아니라고 보았으나, 대법원은 현물출자는 조합원 지위를 대가로 한 유상이전으로서 양도에 해당한다고 하여 원심을 파기환송하였다. -/
def «84누549-1» : Facts := { date := 19850213, cause := some .inKind, forValue := some true, transferred := some true, ownerTaxed := some true }

/-- 83누243-1 (선고 19850312). 원고는 계약금만 받은 채 매수 회사 앞으로 소유권이전등기를 해 주고 가등기·제소전화해로 대비하였는데, 회사가 잔대금을 지급하지 않자 계약을 해제하고 1982.3.31 제소전화해에 따라 소유권을 회복하였다. 대법원은 매매계약이 해제되어 소급하여 효력을 잃었으므로 양도소득이 있음을 전제한 부과처분은 위법하다는 원심을 지지하였다(앞선 1979년 매매계약은 198 -/
def «83누243-1» : Facts := { date := 19850312, cause := some .sale, forValue := some true, transferred := some true, void := some false, rescinded := some true, ownerTaxed := some true }

/-- 84누544-1 (선고 19850312). 원고는 1979.6.5 6명과 동업계약을 맺고 토지를 2,670만 원으로 평가하여 출자하였다. 원심은 지배 이탈·반대급부가 없다며 양도가 아니고 사업소득 과세대상일 뿐이라고 보았으나, 대법원은 조합원 지위를 대가로 한 유상이전으로서 양도에 해당한다고 하여 파기환송하였다. -/
def «84누544-1» : Facts := { date := 19790605, cause := some .inKind, forValue := some true, transferred := some true, ownerTaxed := some true }

/-- 84누680-1 (선고 19850423). 원고는 1980.1.5 대지를 6,657만 원으로 평가하여 현물출자하고 다른 조합원은 건축비를 출자하였다. 대법원은 출자가 조합원 지위(지분)와 대가관계에 있어 제4조 제3항 전단의 양도에 해당하고, 건설업 사업소득 과세와는 별개라는 원심을 지지하였다. -/
def «84누680-1» : Facts := { date := 19800105, cause := some .inKind, forValue := some true, transferred := some true, ownerTaxed := some true }

/-- 84누545-1 (선고 19850528). 원고는 1979.4.10 동업계약을 맺고 대지를 2,850만 원으로 평가하여 출자하였다. 원심은 유상이전이 아니라고 보았으나 대법원은 현물출자는 유상이전으로서 양도에 해당한다며 원심을 파기환송하였다. -/
def «84누545-1» : Facts := { date := 19790410, cause := some .inKind, forValue := some true, transferred := some true, ownerTaxed := some true }

/-- 85누188-1 (선고 19850625). 원고는 공사대금채권의 담보로 소외 2 소유 부동산을 이전받았다가 1982.8. 변제를 받고 원상회복하면서 소유자 요구에 따라 소외 3 앞으로 직접 등기를 넘겨주었다. 대법원은 담보 등기를 환원해 준 데 불과하여 양도가 아니라는 원심을 지지하였다. -/
def «85누188-1» : Facts := { date := 19850625, cause := some .security, forValue := some false, securitySettled := some false, ownerTaxed := some false }

/-- 85누144-1 (선고 19850709). 연립주택조합이 매수한 토지를 대표자인 원고들 명의로 신탁등기하였다가 투자자 정창영(1981.12.29 지분이전등기)과 탈퇴 조합원 김명진 측에 매매 원인으로 이전등기하였다. 대법원은 명의신탁에 따른 등기를 실지소유자에게 건네준 것은 유상양도가 아니라는 원심을 지지하였다. -/
def «85누144-1» : Facts := { date := 19811229, cause := some .nomineeReturn, forValue := some false, ownerTaxed := some false }

/-- 85누339-1 (선고 19851112). 원고가 성태섭과 동업계약을 체결하면서 대지를 출자한 것은 구 소득세법 제4조 제3항 본문의 유상이전으로서 양도라는 원심을 지지하였다. -/
def «85누339-1» : Facts := { date := 19851112, cause := some .inKind, forValue := some true, transferred := some true, ownerTaxed := some true }

/-- 83누665-1 (선고 19851126). 원심은 원고가 1980.3.8 토지를 소외 회사에 매도하고 같은 해 12.6까지 대금 전액을 받았다고 확정하였다. 원고는 공동사업(동업)이라 주장하였으나 대법원은 현물출자라 하더라도 조합에 대한 유상이전으로서 양도에 해당하고 사업소득세와 중복과세도 아니라는 원심을 지지하였다. cause는 원심 확정 사실(매매)에 따름. -/
def «83누665-1» : Facts := { date := 19801206, cause := some .sale, forValue := some true, transferred := some true, ownerTaxed := some true }

/-- 85누756-1 (선고 19851224). 원고와 소외인은 연립주택·상가 공동건립을 위해 합필이 필요하여 1979.12.28 각 토지 1/2 지분을 교환하고 지분이전등기를 하였다. 원심은 명의신탁 등기라 보아 과세처분을 취소했으나, 대법원은 교환은 유상이전으로서 양도이고 합필 목적이 있어도 실질적 교환이며 명의신탁 인정 증거도 부족하다며 파기환송하였다. -/
def «85누756-1» : Facts := { date := 19851224, cause := some .exchange, forValue := some true, transferred := some true, ownerTaxed := some true }

/-- 85누919-1 (선고 19860225). 원고 등은 대여금 담보로 채무자 부동산에 가등기를 하였다가 변제기 도과 후 본등기를 하고 환가처분으로 제3자에게 1,600만 원에 매각, 원고는 안분액을 채권에 충당하였다. 대법원은 담보권자는 담보권을 실행하여 채권 만족을 얻은 것에 불과하고 잉여금은 채무자에게 반환할 성질이므로 담보권자에게 양도소득이 없다는 원심을 지지하였다. -/
def «85누919-1» : Facts := { date := 19860225, cause := some .security, forValue := some true, transferred := some true, securitySettled := some true, ownerTaxed := some false }

/-- 85누931-1 (선고 19860311). 원고는 이전등기가 명의신탁에 불과하다고 주장하였으나, 대법원은 조합에 대한 현물출자는 유상이전으로서 양도라는 일관된 견해에 따라 원고 주장을 배척한 원심을 지지하였다. -/
def «85누931-1» : Facts := { date := 19860311, cause := some .inKind, forValue := some true, transferred := some true, ownerTaxed := some true }

/-- 85누968-1 (선고 19860325). 물상보증인인 원고 소유 부동산이 주채무자의 채무 담보 근저당권 실행 임의경매로 경락·이전되었다. 대법원은 경락인이 소유권을 승계취득하므로 양도에 해당하고 그 소득은 소유자인 물상보증인에게 귀속한다며 과세처분이 적법하다는 원심을 지지하였다. -/
def «85누968-1» : Facts := { date := 19860325, cause := some .auction, forValue := some true, transferred := some true, ownerTaxed := some true }

/-- 86누60-1 (선고 19860527). 원고 소유 부동산이 저당권 실행 임의경매로 경락되었다. 대법원은 경락인이 소유권을 승계취득하므로 양도에 해당한다는 원심을 지지하였다. -/
def «86누60-1» : Facts := { date := 19860527, cause := some .auction, forValue := some true, transferred := some true, ownerTaxed := some true }

/-- 86누111-1 (선고 19860624). 원고는 1979.3.27 토지를 500만 원으로 평가하여 합자회사에 현물출자하고 유한책임사원이 되었다가 같은 해 7.9 퇴사하면서 지분환급으로 토지를 그대로 되찾았다. 대법원은 토지가 원상회복되었으므로 유상양도를 전제로 한 부과처분은 위법하다는 원심을 지지하였다(해제가 아닌 퇴사·지분환급에 의한 원상회복이므로 reason 'other'). -/
def «86누111-1» : Facts := { date := 19790327, cause := some .inKind, forValue := some true, transferred := some true, rescinded := some false, ownerTaxed := some true }

/-- 86누73-1 (선고 19860708). 물상보증인인 원고 소유 부동산이 주채무자의 채무 담보 근저당권 실행 임의경매로 경락·이전되었다. 대법원은 경락인이 소유권을 승계취득하므로 양도에 해당하고 그 소득은 소유자인 물상보증인에게 귀속한다며 과세처분이 적법하다는 원심을 지지하였다. -/
def «86누73-1» : Facts := { date := 19860708, cause := some .auction, forValue := some true, transferred := some true, ownerTaxed := some true }

/-- 85누657-1 (선고 19860909). 원고 부동산은 근저당권자 김명화의 임의경매 신청으로 그 자신이 경락하여 1982.9.21 대금을 완납하였고, 원고는 이후 말소소송에서 1984.10.22 대금·이자를 지급받고 부동산을 환원하기로 하는 법정화해를 하였다. 원심은 양도차익이 없다고 보았으나 대법원은 경락이 유효한 이상 양도에 해당하고 이후 환원 화해가 있어도 결론이 달라지지 않는다며 파기환송하 -/
def «85누657-1» : Facts := { date := 19820921, cause := some .auction, forValue := some true, transferred := some true, void := some false, rescinded := some false, ownerTaxed := some true }

/-- 86누711-1 (선고 19870324). 물상보증인인 원고 소유 부동산이 주채무자의 채무 담보 근저당권 실행 임의경매로 경락·이전되었다. 대법원은 경락인이 소유권을 승계취득하므로 양도에 해당하고 그 소득은 소유자인 물상보증인에게 귀속한다며 과세처분이 적법하다는 원심을 지지하였다. -/
def «86누711-1» : Facts := { date := 19870324, cause := some .auction, forValue := some true, transferred := some true, ownerTaxed := some true }

/-- 86누769-1 (선고 19870324). 원고는 채권 담보로 가등기·제소전화해 후 1978.11.22 본등기를 하고 선순위 가등기권자에게 대위변제한 뒤 1979.3.21 부동산을 3,700만 원에 매각하여 잔액을 다른 채권자와 안분하였다. 대법원은 양도소득세는 유상양도로 생기는 소득에 과세하는 것이므로 소득이 없으면 양도로 볼 수 없고 원고에게 양도소득이 없다는 원심을 지지하였으며, 시행령 제5조 -/
def «86누769-1» : Facts := { date := 19790321, cause := some .security, forValue := some true, transferred := some true, securitySettled := some true, ownerTaxed := some false }

/-- 86누819-1 (선고 19870324). 원고로부터 소외 최종직 앞으로 경료된 가등기에 기한 본등기가 채무담보 목적이라고 원심이 확정하였다. 대법원은 채무담보 목적의 소유권 이전만으로는 양도가 아니고 시행령 제45조 제1항 계약서 미첨부도 장애가 되지 않는다는 원심을 지지하였다. -/
def «86누819-1» : Facts := { date := 19870324, cause := some .security, ownerTaxed := some true }

/-- 86누771-1 (선고 19870428). 원고는 1981.6.1 연립주택 신축분양 동업계약을 체결하면서 토지를 출자하였다. 대법원은 제4조 제3항 본문의 매도·교환·법인 현물출자는 예시이므로 조합 현물출자도 유상이전으로서 양도이고 그 시기는 출자 이행시라는 원심을 지지하였다. 파기 사유는 양도차익 계산(배율방법) 쟁점이다. -/
def «86누771-1» : Facts := { date := 19810601, cause := some .inKind, forValue := some true, transferred := some true, ownerTaxed := some true }

/-- 87누516-1 (선고 19870908). (라)부분 토지가 변성금 앞으로 이전된 것은 공유물분할에 따른 것이다. 대법원은 공유물분할은 지분권을 특정부분에 집중시키는 소유형태의 변경일 뿐 유상양도가 아니라는 원심을 지지하였다. -/
def «87누516-1» : Facts := { date := 19870908, cause := some .partition, ownerTaxed := some true }

/-- 87누516-2 (선고 19870908). (나)부분 토지는 원래 변성금 소유인데 명의만 원고 앞으로 두었다가 환원한 것에 불과하여 유상양도가 아니라는 원심을 지지하였다. -/
def «87누516-2» : Facts := { date := 19870908, cause := some .nomineeReturn, forValue := some false, ownerTaxed := some false }

/-- 87누476-1 (선고 19870922). 원고 소유 부동산이 제3자 채무 담보를 위한 근저당권 실행 임의경매로 경락되어 경락인 명의로 이전등기되었다. 대법원은 임의경매는 환가행위로서 경락인이 소유권을 승계취득하므로 양도인은 물상보증인이고 경락대금은 물상보증인의 양도소득이라고 보아, 이를 소득세법 제4조 제1항 제3호·제3항의 자산의 양도로 본 원심을 지지했다. -/
def «87누476-1» : Facts := { date := 19870922, cause := some .auction, forValue := some true, transferred := some true, void := some false, rescinded := some false, ownerTaxed := some true }

/-- 88누3734-1 (선고 19880628). 원고로부터 채권자들 앞으로 경료된 가등기에 기한 본등기가 채무담보 목적이라고 확정한 원심을 지지하여 양도가 아니라고 했다. 구 소득세법시행령 제45조 제1항(계약서 사본 첨부 요건)은 일응의 인정기준에 불과하여 그 요건을 갖추지 않았다고 반드시 양도로 보는 것은 아니라고 하여 과세관청 주장을 배척했다. 정산 여부는 판결문에 나타나지 않는다. -/
def «88누3734-1» : Facts := { date := 19880628, cause := some .security, ownerTaxed := some true }

/-- 88누10183-1 (선고 19890627). 원고가 1986.12.19. 협의이혼하며 위자료로 부동산을 양도하기로 합의하고 그 다음날 처에게 이전등기했다(등기일은 날짜로 적혀 있지 않아 event_date null). 위자료지급의무 소멸이라는 경제적 이익을 대가로 얻은 유상양도라고 본 원심을 지지했다. -/
def «88누10183-1» : Facts := { date := 19890627, cause := some .alimony, forValue := some true, transferred := some true, void := some false, rescinded := some false, ownerTaxed := some true }

/-- 89누3175-1 (선고 19891024). 원고들이 1984.6.19. 동업관계에서 탈퇴하고 지분을 다른 조합원이 인수하며 4억 원을 받았다. 임차권은 조합재산으로 조합원은 점포임차인 지위를 가지므로 그 지분은 과세대상 자산이고, 수령 금원은 임차인 지위 상실과 대가관계에 있어 제4조 제3항 전단의 양도라고 본 원심을 지지했다. 민법 제719조의 지분 계산에 불과하다는 상고논지는 배척했다. -/
def «89누3175-1» : Facts := { date := 19840619, cause := some .other, forValue := some true, transferred := some true, void := some false, rescinded := some false, ownerTaxed := some true }

/-- 89누5270-1 (선고 19891114). 원고가 실제로 매수하였다가 유상양도했다고 볼 증거가 없고, 명의신탁받은 부동산을 환원한 것이어서 유상양도가 아니라고 본 원심을 지지했다. 과세된 원고는 명의수탁자이다. -/
def «89누5270-1» : Facts := { date := 19891114, cause := some .nomineeReturn, forValue := some false, ownerTaxed := some false }

/-- 90누3713-1 (선고 19901113). 공공용지의취득및보상에관한특례법 절차에 따른 협의취득(손실보상금 수령·공사 명의 이전등기)은 자산의 유상 사실상 이전이고, 사업완료 후 당초 가격으로 재분양받기로 한 약정이 있어도 양도가 없었다고 볼 수 없다는 원심을 지지했다. cause는 협의취득을 매매로 분류했다(수용으로 볼 여지 있음). -/
def «90누3713-1» : Facts := { date := 19901113, cause := some .sale, forValue := some true, transferred := some true, void := some false, rescinded := some false, ownerTaxed := some true }

/-- 90누9872-1 (선고 19910514). 명의수탁자의 상속인인 원고들로부터 명의신탁자 앞으로 신탁해지 승소확정판결에 따라 경료된 지분이전등기는 원상회복 등기에 불과하여 양도가 아니라고 본 원심을 지지했다. 과세된 원고들은 명의수탁자의 상속인이다. -/
def «90누9872-1» : Facts := { date := 19910514, cause := some .nomineeReturn, forValue := some false, transferred := some true, ownerTaxed := some false }

/-- 91누9787-1 (선고 19911224). 공유자 소외 1이 자기 몫으로 특정한 이 사건 토지를 1989.1.18. 제3자에게 양도하면서 원고 지분 명의도 이전되었으나, 이는 공유물분할 합의와 소외 1의 양도가 결합된 외관일 뿐 원고가 양도소득을 얻은 것이 아니라는 원심을 지지했다. 공유물분할은 소유형태 변경에 불과하여 유상양도가 아니라는 법리에 따랐다. taxpayer_is_owner는 실질적으로 -/
def «91누9787-1» : Facts := { date := 19890118, cause := some .partition, forValue := some false, transferred := some true, ownerTaxed := some false }

/-- 92누7832-1 (선고 19920724). 소외 1이 원고로부터 빌린 돈을 담보하려고 은행으로부터 재매수하면서 매수인 명의를 원고로 하였고, 차용금 완제 후 매매 형식으로 소외 1 앞으로 이전등기한 것은 채권담보 목적 등기를 환원한 것에 불과하여 원고에게 양도차익이 없다는 원심을 지지했다. 과세된 원고는 담보권자(채권자)이다. -/
def «92누7832-1» : Facts := { date := 19920724, cause := some .security, forValue := some false, transferred := some true, securitySettled := some false, ownerTaxed := some false }

/-- 92누9944-1 (선고 19921222). 원고는 1990.4.9. 매매계약 후 5.8.까지 대금 전액을 받았으나 거래신고구역 내 농지로 이전등기를 하지 못한 채 합의해제하고 대금을 반환했다. 원심은 대금청산으로 양도가 완성되었고 과세처분 후의 합의해제는 영향이 없다고 했으나, 대법원은 이행이 완결되지 않은 상태에서 합의해제되면 양도가 없다고 하여 파기환송했다. actually_transferred -/
def «92누9944-1» : Facts := { date := 19900508, cause := some .sale, forValue := some true, transferred := some true, void := some false, rescinded := some true, ownerTaxed := some true }

/-- 92누11220-1 (선고 19930427). 원고가 1966.6.29. 취득한 대지를 1973.12.29. 차용금 담보조로 채권자 앞으로 이전등기했다가 변제 후 1982.2.6. 말소한 것은 양도담보로서 유상양도가 아니므로 취득시기는 당초 취득일(의제 1977.1.1.)이라는 원심을 지지했다. 직접 쟁점은 취득시기이나 전제로 양도담보의 양도 해당 여부를 판단했다. -/
def «92누11220-1» : Facts := { date := 19731229, cause := some .security, forValue := some false, transferred := some true, securitySettled := some false, ownerTaxed := some true }

/-- 92누17884-1 (선고 19930511). 원고가 1989.10.6. 공유토지를 매도하고 10.12. 이전등기했으나 형질변경 문제로 합의해제하여 1990.11.14. 말소등기까지 마쳤다. 물권변동 효과가 소급 소멸하여 양도가 처음부터 없었다고 본 원심을 지지했고, 계약 이행이 완결되지 않은 상태에서 해제된 취지라 법리오해도 없다고 했다. -/
def «92누17884-1» : Facts := { date := 19891012, cause := some .sale, forValue := some true, transferred := some true, void := some false, rescinded := some true, ownerTaxed := some true }

/-- 93누12848-1 (선고 19930928). 원고가 공동소유 토지상에 호텔을 신축·공동경영하는 동업계약에 따라 토지 지분을 동업조합에 출자한 것은 소득세법 제4조 제3항 전단의 양도라고 본 원심을 지지했다. 출자 대가는 조합 지분(이익분배)이다. -/
def «93누12848-1» : Facts := { date := 19930928, cause := some .inKind, forValue := some true, ownerTaxed := some true }

/-- 94누6840-1 (선고 19941209). 원고와 은행이 서로 점거 중인 토지 부분을 같은 면적만큼 분할·교환한 것은 유상이전으로서 일응 양도에 해당한다고 본 원심을 지지했다. 사실상 소유관계를 등기에 일치시키는 것에 불과하다는 원고 주장은 약정·시효취득을 인정할 증거가 없다며 배척했다. -/
def «94누6840-1» : Facts := { date := 19941209, cause := some .exchange, forValue := some true, transferred := some true, void := some false, ownerTaxed := some true }

/-- 94누11460-1 (선고 19950120). 원고 등과 소외 1 사이의 상호 지분이전등기는 공유물분할로 인한 것으로 유상양도가 아니고, 시가 차액 정산 등 특단의 사정이 없는 한 위치에 따른 시가 차이만으로 달리 볼 수 없다는 원심을 지지했다. -/
def «94누11460-1» : Facts := { date := 19950120, cause := some .partition, forValue := some false, transferred := some true, ownerTaxed := some true }

/-- 95누5653-1 (선고 19950905). 동업관계 종료에 따라 여러 공유재산을 한꺼번에 분할해 각자 단독소유로 한 것은 지분권이 특정부분에 집중되는 소유형태의 변경일 뿐 유상양도가 아니라고 본 원심을 지지했다. 시가차액 정산이라는 특별한 사정이 없고, 영업허가권 부분이 유상양도라는 피고의 상고논지를 배척했다. -/
def «95누5653-1» : Facts := { date := 19950905, cause := some .partition, forValue := some false, transferred := some true, void := some false, rescinded := some false, ownerTaxed := some true }

/-- 95누4599-1 (선고 19951124). 남편이 위자료채무 이행에 갈음해 주택을 이전하면 위자료채무 소멸이라는 경제적 이익을 얻으므로 유상양도라고 했다. 이에 따라 아내인 원고가 1991. 3. 11. 남편으로부터 취득한 주택을 1992. 1. 24. 제3자에게 양도한 것은 별개의 유상양도가 된다. 주택이 원고 소유로서 남편에게 명의신탁된 것이라는 원고 주장을 배척한 원심도 지지했다. -/
def «95누4599-1» : Facts := { date := 19910311, cause := some .alimony, forValue := some true, transferred := some true, void := some false, rescinded := some false }

/-- 96누8901-1 (선고 19970121). 종중총회 결의 등 적법절차 없이 이사장이 한 임야 양도는 무효이므로, 대표자가 대금을 수령·사용하고 매수인 명의 이전등기 말소청구를 하지 않더라도 자산의 양도나 양도소득이 있다고 할 수 없다고 하여 처분이 위법하다는 원심을 지지했다(92누8361 인용). 대금이 종중에 보유되었는지는 확정되지 않았다(대표자가 수령·사용). -/
def «96누8901-1» : Facts := { date := 19970121, cause := some .sale, forValue := some true, transferred := some true, void := some true, rescinded := some false, ownerTaxed := some true }

/-- 95누18383-1 (선고 19970320). 전원합의체 판결로, 원고(매수인)가 1990. 12.경 토지를 매수하였으나 토지거래허가가 나지 않자 1991. 3. 8. 증여 원인 이전등기를 마친 사안이다. 계약은 확정적으로 무효이고, 매매계약이 무효인 이상 대금이 양도인에게 지급되었어도 자산의 양도나 양도소득이 있다고 할 수 없으며(92누8361), 증여받은 것도 아니어서 증여세 부과도 위법하다고 했다 -/
def «95누18383-1» : Facts := { date := 19910308, cause := some .sale, forValue := some true, transferred := some true, void := some true, retained := some true, rescinded := some false, ownerTaxed := some false }

/-- 96누16704-1 (선고 19970507). 교환에 의한 자산 이전은 유상이전이고 목적이 토지 합병이라도 실질적 교환이 아니라고 할 수 없다고 하여 양도로 본 원심을 지지하고 원고 상고를 기각했다. 원고가 든 판례는 공유물 분할에 관한 것이어서 원용이 부적절하다고 했다. -/
def «96누16704-1» : Facts := { date := 19930511, cause := some .exchange, forValue := some true, transferred := some true, void := some false, rescinded := some false, ownerTaxed := some true }

/-- 96누6387-1 (선고 19971010). 원고가 토지 지분 1/3을 소외 1에게 명의신탁하였다가 1992. 11. 30. 2/3 지분을 모두 양도한 사안에서, 양도의 주체이자 소득이 귀속된 명의신탁자인 원고가 전체 지분에 대한 납세의무자라고 하여, 수탁자 명의 예정신고를 부인하고 가산세를 부과한 처분을 적법하다고 본 원심을 지지했다. 판결문은 '1994. 12. 22. 법률 제4804호'로 표기하 -/
def «96누6387-1» : Facts := { date := 19921130, cause := some .sale, forValue := some true, transferred := some true, void := some false, rescinded := some false, ownerTaxed := some true }

/-- 96누14401-1 (선고 19980213). 원고들이 1991. 5. 1. 협의이혼에 앞서 혼인 중 형성한 재산을 분할하기로 하고 1991. 5. 15. 증여 원인으로 서로 소유권이전등기를 한 것은 재산분할의 방편이라고 본 원심 사실인정을 수긍했다. 재산분할은 실질적으로 공유물분할이어서 유상양도가 아니고, 재산분할의무 소멸의 경제적 이익도 대가관계에 있는 출연이 아니라 하여 피고 상고를 기각했다. 교 -/
def «96누14401-1» : Facts := { date := 19910515, cause := some .divorceDivision, forValue := some false, transferred := some true, void := some false, rescinded := some false, ownerTaxed := some true }

/-- 98두229-1 (선고 19980310). 원고가 소외 1, 2 명의 지분에 관하여 이전등기를 받은 것은 공유물 분할로서 유상양도가 아니라고 했다(95누5653 인용). 이는 원고가 이후 토지를 양도할 때의 취득가액 산정 전제로 판단되었다. -/
def «98두229-1» : Facts := { date := 19980310, cause := some .partition, forValue := some false, transferred := some true, void := some false, rescinded := some false, ownerTaxed := some true }

/-- 98두7084-1 (선고 19991126). 원고 종중이 명의신탁한 토지 지분을 수탁자의 상속인이 허위채무로 강제경매되게 하여 1991. 10. 17. 경락, 1991. 10. 30. 대금 완납된 사안이다. 수탁자의 임의 양도는 양도 주체가 수탁자이고, 원고가 가압류·손해배상소송·강제집행으로 2년 이상 지나 회수한 돈은 양도대가가 아니라 불법행위 손해배상이므로 양도소득이 신탁자에게 환원된 것이 아니라 -/
def «98두7084-1» : Facts := { date := 19911030, cause := some .auction, forValue := some true, transferred := some true, void := some false, retained := some false, rescinded := some false, ownerTaxed := some true }

theorem «78누193-1_ok» : calibrated «78누193-1» = notTransfer := by decide
theorem «83누91-1_ok» : calibrated «83누91-1» = notTransfer := by decide
theorem «82누450-1_ok» : calibrated «82누450-1» = notTransfer := by decide
theorem «83누48-1_ok» : calibrated «83누48-1» = notTransfer := by decide
theorem «83누120-1_ok» : calibrated «83누120-1» = notTransfer := by decide
theorem «81누206-1_ok» : calibrated «81누206-1» = notTransfer := by decide
theorem «83누119-1_ok» : calibrated «83누119-1» = notTransfer := by decide
theorem «83누289-1_ok» : calibrated «83누289-1» = notTransfer := by decide
theorem «82누286-1_fail» : calibrated «82누286-1» ≠ undetermined := by decide
theorem «83누575-1_ok» : calibrated «83누575-1» = notTransfer := by decide
theorem «83누717-1_ok» : calibrated «83누717-1» = notTransfer := by decide
theorem «84누97-1_ok» : calibrated «84누97-1» = notTransfer := by decide
theorem «84누117-1_fail» : calibrated «84누117-1» ≠ notTransfer := by decide
theorem «84누153-1_ok» : calibrated «84누153-1» = transfer := by decide
theorem «84누552-1_ok» : calibrated «84누552-1» = notTransfer := by decide
theorem «84누392-1_ok» : calibrated «84누392-1» = transfer := by decide
theorem «84누533-1_ok» : calibrated «84누533-1» = notTransfer := by decide
theorem «84누549-1_ok» : calibrated «84누549-1» = transfer := by decide
theorem «83누243-1_ok» : calibrated «83누243-1» = notTransfer := by decide
theorem «84누544-1_ok» : calibrated «84누544-1» = transfer := by decide
theorem «84누680-1_ok» : calibrated «84누680-1» = transfer := by decide
theorem «84누545-1_ok» : calibrated «84누545-1» = transfer := by decide
theorem «85누188-1_ok» : calibrated «85누188-1» = notTransfer := by decide
theorem «85누144-1_ok» : calibrated «85누144-1» = notTransfer := by decide
theorem «85누339-1_ok» : calibrated «85누339-1» = transfer := by decide
theorem «83누665-1_ok» : calibrated «83누665-1» = transfer := by decide
theorem «85누756-1_ok» : calibrated «85누756-1» = transfer := by decide
theorem «85누919-1_fail» : calibrated «85누919-1» ≠ notTransfer := by decide
theorem «85누931-1_ok» : calibrated «85누931-1» = transfer := by decide
theorem «85누968-1_ok» : calibrated «85누968-1» = transfer := by decide
theorem «86누60-1_ok» : calibrated «86누60-1» = transfer := by decide
theorem «86누111-1_fail» : calibrated «86누111-1» ≠ notTransfer := by decide
theorem «86누73-1_ok» : calibrated «86누73-1» = transfer := by decide
theorem «85누657-1_ok» : calibrated «85누657-1» = transfer := by decide
theorem «86누711-1_ok» : calibrated «86누711-1» = transfer := by decide
theorem «86누769-1_fail» : calibrated «86누769-1» ≠ notTransfer := by decide
theorem «86누819-1_fail» : calibrated «86누819-1» ≠ notTransfer := by decide
theorem «86누771-1_ok» : calibrated «86누771-1» = transfer := by decide
theorem «87누516-1_fail» : calibrated «87누516-1» ≠ notTransfer := by decide
theorem «87누516-2_ok» : calibrated «87누516-2» = notTransfer := by decide
theorem «87누476-1_ok» : calibrated «87누476-1» = transfer := by decide
theorem «88누3734-1_fail» : calibrated «88누3734-1» ≠ notTransfer := by decide
theorem «88누10183-1_ok» : calibrated «88누10183-1» = transfer := by decide
theorem «89누3175-1_ok» : calibrated «89누3175-1» = transfer := by decide
theorem «89누5270-1_ok» : calibrated «89누5270-1» = notTransfer := by decide
theorem «90누3713-1_ok» : calibrated «90누3713-1» = transfer := by decide
theorem «90누9872-1_ok» : calibrated «90누9872-1» = notTransfer := by decide
theorem «91누9787-1_ok» : calibrated «91누9787-1» = notTransfer := by decide
theorem «92누7832-1_ok» : calibrated «92누7832-1» = notTransfer := by decide
theorem «92누9944-1_ok» : calibrated «92누9944-1» = notTransfer := by decide
theorem «92누11220-1_ok» : calibrated «92누11220-1» = notTransfer := by decide
theorem «92누17884-1_ok» : calibrated «92누17884-1» = notTransfer := by decide
theorem «93누12848-1_ok» : calibrated «93누12848-1» = transfer := by decide
theorem «94누6840-1_ok» : calibrated «94누6840-1» = transfer := by decide
theorem «94누11460-1_ok» : calibrated «94누11460-1» = notTransfer := by decide
theorem «95누5653-1_ok» : calibrated «95누5653-1» = notTransfer := by decide
theorem «95누4599-1_ok» : calibrated «95누4599-1» = transfer := by decide
theorem «96누8901-1_fail» : calibrated «96누8901-1» ≠ notTransfer := by decide
theorem «95누18383-1_fail» : calibrated «95누18383-1» ≠ notTransfer := by decide
theorem «96누16704-1_ok» : calibrated «96누16704-1» = transfer := by decide
theorem «96누6387-1_ok» : calibrated «96누6387-1» = transfer := by decide
theorem «96누14401-1_ok» : calibrated «96누14401-1» = notTransfer := by decide
theorem «98두229-1_ok» : calibrated «98두229-1» = notTransfer := by decide
theorem «98두7084-1_fail» : calibrated «98두7084-1» ≠ notTransfer := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «78누193-1_literal» : literal «78누193-1» = notTransfer := by decide
theorem «83누91-1_literal» : literal «83누91-1» = notTransfer := by decide
theorem «82누450-1_literal» : literal «82누450-1» = notTransfer := by decide
theorem «83누48-1_literal» : literal «83누48-1» = notTransfer := by decide
theorem «83누120-1_literal» : literal «83누120-1» = notTransfer := by decide
theorem «81누206-1_literal» : literal «81누206-1» = notTransfer := by decide
theorem «83누119-1_literal» : literal «83누119-1» = notTransfer := by decide
theorem «83누289-1_literal» : literal «83누289-1» = notTransfer := by decide
theorem «82누286-1_literal_fails» : literal «82누286-1» ≠ undetermined := by decide
theorem «83누575-1_literal» : literal «83누575-1» = notTransfer := by decide
theorem «83누717-1_literal» : literal «83누717-1» = notTransfer := by decide
theorem «84누97-1_literal» : literal «84누97-1» = notTransfer := by decide
theorem «84누117-1_literal_fails» : literal «84누117-1» ≠ notTransfer := by decide
theorem «84누153-1_literal» : literal «84누153-1» = transfer := by decide
theorem «84누552-1_literal» : literal «84누552-1» = notTransfer := by decide
theorem «84누392-1_literal» : literal «84누392-1» = transfer := by decide
theorem «84누533-1_literal» : literal «84누533-1» = notTransfer := by decide
theorem «84누549-1_literal» : literal «84누549-1» = transfer := by decide
theorem «83누243-1_literal_fails» : literal «83누243-1» ≠ notTransfer := by decide
theorem «84누544-1_literal» : literal «84누544-1» = transfer := by decide
theorem «84누680-1_literal» : literal «84누680-1» = transfer := by decide
theorem «84누545-1_literal» : literal «84누545-1» = transfer := by decide
theorem «85누188-1_literal» : literal «85누188-1» = notTransfer := by decide
theorem «85누144-1_literal» : literal «85누144-1» = notTransfer := by decide
theorem «85누339-1_literal» : literal «85누339-1» = transfer := by decide
theorem «83누665-1_literal» : literal «83누665-1» = transfer := by decide
theorem «85누756-1_literal» : literal «85누756-1» = transfer := by decide
theorem «85누919-1_literal_fails» : literal «85누919-1» ≠ notTransfer := by decide
theorem «85누931-1_literal» : literal «85누931-1» = transfer := by decide
theorem «85누968-1_literal» : literal «85누968-1» = transfer := by decide
theorem «86누60-1_literal» : literal «86누60-1» = transfer := by decide
theorem «86누111-1_literal_fails» : literal «86누111-1» ≠ notTransfer := by decide
theorem «86누73-1_literal» : literal «86누73-1» = transfer := by decide
theorem «85누657-1_literal» : literal «85누657-1» = transfer := by decide
theorem «86누711-1_literal» : literal «86누711-1» = transfer := by decide
theorem «86누769-1_literal_fails» : literal «86누769-1» ≠ notTransfer := by decide
theorem «86누819-1_literal_fails» : literal «86누819-1» ≠ notTransfer := by decide
theorem «86누771-1_literal» : literal «86누771-1» = transfer := by decide
theorem «87누516-1_literal_fails» : literal «87누516-1» ≠ notTransfer := by decide
theorem «87누516-2_literal» : literal «87누516-2» = notTransfer := by decide
theorem «87누476-1_literal» : literal «87누476-1» = transfer := by decide
theorem «88누3734-1_literal_fails» : literal «88누3734-1» ≠ notTransfer := by decide
theorem «88누10183-1_literal» : literal «88누10183-1» = transfer := by decide
theorem «89누3175-1_literal» : literal «89누3175-1» = transfer := by decide
theorem «89누5270-1_literal» : literal «89누5270-1» = notTransfer := by decide
theorem «90누3713-1_literal» : literal «90누3713-1» = transfer := by decide
theorem «90누9872-1_literal» : literal «90누9872-1» = notTransfer := by decide
theorem «91누9787-1_literal» : literal «91누9787-1» = notTransfer := by decide
theorem «92누7832-1_literal» : literal «92누7832-1» = notTransfer := by decide
theorem «92누9944-1_literal_fails» : literal «92누9944-1» ≠ notTransfer := by decide
theorem «92누11220-1_literal» : literal «92누11220-1» = notTransfer := by decide
theorem «92누17884-1_literal_fails» : literal «92누17884-1» ≠ notTransfer := by decide
theorem «93누12848-1_literal» : literal «93누12848-1» = transfer := by decide
theorem «94누6840-1_literal» : literal «94누6840-1» = transfer := by decide
theorem «94누11460-1_literal» : literal «94누11460-1» = notTransfer := by decide
theorem «95누5653-1_literal» : literal «95누5653-1» = notTransfer := by decide
theorem «95누4599-1_literal» : literal «95누4599-1» = transfer := by decide
theorem «96누8901-1_literal_fails» : literal «96누8901-1» ≠ notTransfer := by decide
theorem «95누18383-1_literal_fails» : literal «95누18383-1» ≠ notTransfer := by decide
theorem «96누16704-1_literal» : literal «96누16704-1» = transfer := by decide
theorem «96누6387-1_literal» : literal «96누6387-1» = transfer := by decide
theorem «96누14401-1_literal» : literal «96누14401-1» = notTransfer := by decide
theorem «98두229-1_literal» : literal «98두229-1» = notTransfer := by decide
theorem «98두7084-1_literal_fails» : literal «98두7084-1» ≠ notTransfer := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("78누193-1", «78누193-1», notTransfer),
  ("83누91-1", «83누91-1», notTransfer),
  ("82누450-1", «82누450-1», notTransfer),
  ("83누48-1", «83누48-1», notTransfer),
  ("83누120-1", «83누120-1», notTransfer),
  ("81누206-1", «81누206-1», notTransfer),
  ("83누119-1", «83누119-1», notTransfer),
  ("83누289-1", «83누289-1», notTransfer),
  ("82누286-1", «82누286-1», undetermined),
  ("83누575-1", «83누575-1», notTransfer),
  ("83누717-1", «83누717-1», notTransfer),
  ("84누97-1", «84누97-1», notTransfer),
  ("84누117-1", «84누117-1», notTransfer),
  ("84누153-1", «84누153-1», transfer),
  ("84누552-1", «84누552-1», notTransfer),
  ("84누392-1", «84누392-1», transfer),
  ("84누533-1", «84누533-1», notTransfer),
  ("84누549-1", «84누549-1», transfer),
  ("83누243-1", «83누243-1», notTransfer),
  ("84누544-1", «84누544-1», transfer),
  ("84누680-1", «84누680-1», transfer),
  ("84누545-1", «84누545-1», transfer),
  ("85누188-1", «85누188-1», notTransfer),
  ("85누144-1", «85누144-1», notTransfer),
  ("85누339-1", «85누339-1», transfer),
  ("83누665-1", «83누665-1», transfer),
  ("85누756-1", «85누756-1», transfer),
  ("85누919-1", «85누919-1», notTransfer),
  ("85누931-1", «85누931-1», transfer),
  ("85누968-1", «85누968-1», transfer),
  ("86누60-1", «86누60-1», transfer),
  ("86누111-1", «86누111-1», notTransfer),
  ("86누73-1", «86누73-1», transfer),
  ("85누657-1", «85누657-1», transfer),
  ("86누711-1", «86누711-1», transfer),
  ("86누769-1", «86누769-1», notTransfer),
  ("86누819-1", «86누819-1», notTransfer),
  ("86누771-1", «86누771-1», transfer),
  ("87누516-1", «87누516-1», notTransfer),
  ("87누516-2", «87누516-2», notTransfer),
  ("87누476-1", «87누476-1», transfer),
  ("88누3734-1", «88누3734-1», notTransfer),
  ("88누10183-1", «88누10183-1», transfer),
  ("89누3175-1", «89누3175-1», transfer),
  ("89누5270-1", «89누5270-1», notTransfer),
  ("90누3713-1", «90누3713-1», transfer),
  ("90누9872-1", «90누9872-1», notTransfer),
  ("91누9787-1", «91누9787-1», notTransfer),
  ("92누7832-1", «92누7832-1», notTransfer),
  ("92누9944-1", «92누9944-1», notTransfer),
  ("92누11220-1", «92누11220-1», notTransfer),
  ("92누17884-1", «92누17884-1», notTransfer),
  ("93누12848-1", «93누12848-1», transfer),
  ("94누6840-1", «94누6840-1», transfer),
  ("94누11460-1", «94누11460-1», notTransfer),
  ("95누5653-1", «95누5653-1», notTransfer),
  ("95누4599-1", «95누4599-1», transfer),
  ("96누8901-1", «96누8901-1», notTransfer),
  ("95누18383-1", «95누18383-1», notTransfer),
  ("96누16704-1", «96누16704-1», transfer),
  ("96누6387-1", «96누6387-1», transfer),
  ("96누14401-1", «96누14401-1», notTransfer),
  ("98두229-1", «98두229-1», notTransfer),
  ("98두7084-1", «98두7084-1», notTransfer)
]

end VJK.PIT.Transfer.Holdout

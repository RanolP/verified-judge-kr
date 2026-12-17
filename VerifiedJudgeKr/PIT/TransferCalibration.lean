import VerifiedJudgeKr.PIT.Transfer

/-!
# 양도 해당 여부 보정용 판례 (2000~2014년 선고)

`scripts/pit88/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.Transfer.Calibration

open Verdict

/-- 98두20018-1 (선고 20000121). 원고들이 병원 자산과 채무를 의료법인에 출연하여 채무를 인수시킨 것은 부담부증여로서, 출연재산이 증여세 과세가액에서 제외되더라도 출연자는 채무를 면하는 이익을 얻으므로 인수채무액 상당은 유상양도로 양도소득세 과세대상이다. 이를 전제로 한 원심 판단을 지지하고 재산권 침해 주장을 배척하였다. -/
def «98두20018-1» : Facts := { date := 19930917, cause := some .giftWithDebt, forValue := some true, transferred := some true, void := some false, rescinded := some false, debtAssumed := some true, ownerTaxed := some true }

/-- 98두5811-1 (선고 20000613). 허가를 받지 못한 부분은 제3자 낙찰로 확정적 무효가 되었고, 매수인이 대금을 모두 지급하고 토지를 담보로 사용·수익했더라도 매도인이 대금을 보관하고 있다는 것만으로는 양도나 양도소득이 있다고 할 수 없다고 본 원심을 지지하였다(2011년 전원합의체 이전 법리). 파기 사유는 취소 범위에 관한 것으로 양도 쟁점과 무관하다. -/
def «98두5811-1» : Facts := { date := 19890529, cause := some .sale, forValue := some true, transferred := some false, void := some true, retained := some true, rescinded := some false, ownerTaxed := some true }

/-- 2000두1508-1 (선고 20000706). 물상보증으로 설정된 근저당권 실행으로 소유권을 상실한 원고가 양도인이고 낙찰대금도 원고의 양도소득으로 귀속된다고 본 원심을 지지하였다. -/
def «2000두1508-1» : Facts := { date := 20000706, cause := some .auction, forValue := some true, transferred := some true, void := some false, rescinded := some false, ownerTaxed := some true }

/-- 98두205-1 (선고 20000929). 이축권은 건축허가를 받아 건물을 건축할 수 있는 권리일 뿐 부동산 자체의 취득을 목적으로 하는 권리가 아니어서 과세대상 자산이 아니고, 신축건물 공부상 명의변경 약정이 포함되어도 마찬가지이므로 그 양도는 과세대상인 자산의 양도가 아니다. 이를 과세대상으로 본 원심을 파기환송하였다(유상성·이전 여부가 아니라 과세대상 자산 범위의 문제). -/
def «98두205-1» : Facts := { date := 20000929, cause := some .sale, forValue := some true, ownerTaxed := some true }

/-- 98두13492-1 (선고 20001027). 허가 없는 제1차 계약은 유동적 무효이고 대금이 먼저 지급되어 양도인이 보관하고 있다는 것만으로는 양도가 아니며, 3자 합의만으로 매수인 지위가 이전되지도 않는다. 더구나 제1차 계약은 합의해제되어 양도가 처음부터 없었던 것이 되므로, 제2차 계약 허가만으로 제1차 계약을 유효로 보아 1990년 귀속 양도소득으로 과세한 원심을 파기환송하였다. -/
def «98두13492-1» : Facts := { date := 19901219, cause := some .sale, forValue := some true, transferred := some false, void := some true, retained := some true, rescinded := some true, ownerTaxed := some true }

/-- 98두199-1 (선고 20001027). 화해계약은 상호 양보가 대가관계에 서는 유상계약이므로 화해에 의한 자산 이전은 원칙적으로 유상양도이고, 단순한 명의 회복이나 실질상 무상양도라는 특별한 사정은 이를 주장하는 자가 입증해야 한다. 명의신탁·증여 주장을 배척하고 유상양도로 본 원심을 지지하였다. -/
def «98두199-1» : Facts := { date := 19950623, cause := some .other, forValue := some true, transferred := some true, void := some false, rescinded := some false, ownerTaxed := some true }

/-- 99두7791-1 (선고 20010410). 부동산이 체비지·보류지로 충당되는 경우로서 구 소득세법 제4조 제4항(환지 등 양도 의제 제외)의 적용대상이 아니고, 조합으로부터 부동산 대가로 청산금을 받은 것은 자산의 유상양도에 해당한다고 본 원심을 지지하였다. -/
def «99두7791-1» : Facts := { date := 19910223, cause := some .readjustment, forValue := some true, transferred := some true, void := some false, rescinded := some false, ownerTaxed := some true }

/-- 2000두2952-1 (선고 20010615). 재심 원심은 토지가 원래 소외 1의 부친이 원고에게 명의신탁한 것이고 명의신탁자 지위를 승계한 소외 1이 의제자백 판결을 이용해 명의를 환원한 것이어서 유상 이전이 아니라고 판단하였고, 대법원은 이를 지지하였다. 등기원인이 취득시효완성이면 유상양도라는 점은 과세관청이 입증해야 하고, 원고의 시효취득 주장이 입증되지 않았다고 바로 유상양도가 인정되는 것은 아 -/
def «2000두2952-1» : Facts := { date := 19911231, cause := some .nomineeReturn, forValue := some false, transferred := some true, void := some false, rescinded := some false, ownerTaxed := some false }

/-- 2000두5852-1 (선고 20020423). 연립주택 소유자들이 부지를 제공하고 공사업자가 공사비를 투자해 신축 주택을 나누기로 한 계약은 동업(조합)계약이고, 조합에 대한 현물출자는 조합원 지위를 대가로 한 유상이전으로서 양도이며 양도시기는 출자 이행 시(동업계약 체결일)이다. 이에 따라 부과제척기간이 경과했다고 본 원심을 지지하였다(양도 해당이나 결론은 납세자 승소). -/
def «2000두5852-1» : Facts := { date := 19910309, cause := some .inKind, forValue := some true, transferred := some true, void := some false, rescinded := some false, ownerTaxed := some true }

/-- 2001두4573-1 (선고 20020614). 원심은 위자료와 재산분할 부분이 불분명하고 피고가 입증하지 않았다며 토지 과세처분 전부를 취소하였으나, 대법원은 위자료·양육비 부분은 유상양도로서 과세대상이고 처분청은 액수를 정할 자료만 제출하면 법원이 직권으로 액수를 정해야 한다며 심리미진으로 파기환송하였다. 위자료 부분은 양도(transfer), 재산분할 부분은 양도 아님이라는 방향이며 구체적 비율은  -/
def «2001두4573-1» : Facts := { date := 19931105, cause := some .alimony, transferred := some true, void := some false, rescinded := some false, ownerTaxed := some true }

/-- 2001두4573-2 (선고 20020614). 원심은 건물 지분 이전이 재산분할에 의한 것임을 피고가 자인하므로 유상양도가 아니라고 보았고, 대법원은 이 부분 상고를 기각하여 원심을 유지하였다(별도 이유 설시는 없음). -/
def «2001두4573-2» : Facts := { date := 19931105, cause := some .divorceDivision, forValue := some false, transferred := some true, void := some false, rescinded := some false, ownerTaxed := some true }

/-- 2000두5531-1 (선고 20020823). 토지수용법에 의한 수용은 양도에 해당하고 재개발조합의 수용도 같으며, 수용으로 양도가 이루어진 뒤에는 수용 자체의 흠 등 특별한 사정이 없는 한 보상금 반환·입주자격 부여 약정만으로 소급하여 수용을 없던 것으로 하거나 환지처분으로 바꿀 수 없고 약정은 장래효만 있다. 약정으로 소급 변경되었다고 본 원심을 파기환송하였다. -/
def «2000두5531-1» : Facts := { date := 19961022, cause := some .expropriation, forValue := some true, transferred := some true, void := some false, rescinded := some false, ownerTaxed := some true }

/-- 2001두5972-1 (선고 20020927). 소유권이전등기를 먼저 마쳤더라도 매수인의 잔대금 불이행으로 매도인이 계약을 해제하면 계약 효력이 소급 상실되어 양도소득을 전제로 한 부과처분은 위법하고, 후발적 경정청구제도와 별도로 처분 자체를 다툴 수 있다고 본 원심을 지지하였다. -/
def «2001두5972-1» : Facts := { date := 20020927, cause := some .sale, forValue := some true, transferred := some true, void := some false, rescinded := some true, ownerTaxed := some true }

/-- 2002두6422-1 (선고 20031114). 재산분할은 실질적으로 공유물분할에 해당하여 지분권을 특정 부분에 집중시키는 소유형태 변경일 뿐이므로 재산분할로 인한 부동산 이전은 유상양도가 아니다. 원고는 재산분할로 이전받은 부동산을 나중에 양도한 사람으로, 이 법리는 취득시기 판단의 전제로 쓰였다. -/
def «2002두6422-1» : Facts := { date := 20031114, cause := some .divorceDivision, forValue := some false, transferred := some true, void := some false, rescinded := some false }

/-- 2002두6149-1 (선고 20040611). 상가는 도시재개발법상 분양처분으로 취득한 것으로 분양가액 범위에서 종전 토지의 권리변환 성질을 가지고 권리의 동일성이 유지되므로(종전 토지의 권리 등기 전사, 취득세 비과세), 종전 토지 중 상가 분양가액 상응 부분은 양도가 아니라고 본 원심을 지지하였다. -/
def «2002두6149-1» : Facts := { date := 19960401, cause := some .readjustment, transferred := some true, void := some false, rescinded := some false, ownerTaxed := some true }

/-- 2010두15452-1 (선고 20101209). 매도·교환·현물출자 이외의 사유라도 자산이 유상으로 사실상 이전되면 양도이고, 건물 시가 상당 보상금 지급 약정으로 지방공사가 가등기를 마치고 철거할 수 있게 되었으므로 건물이 사실상 유상 이전되었다고 본 원심을 지지했다. 원고들의 양도 개념·실질과세 법리오해 주장을 배척했다. -/
def «2010두15452-1» : Facts := { date := 20101209, cause := some .expropriation, forValue := some true, transferred := some true, void := some false, rescinded := some false, ownerTaxed := some true }

/-- 2010두23644-1 (선고 20110721). (전원합의체) 토지거래허가를 배제·잠탈할 목적의 매매·전매계약은 확정적으로 무효이나, 최종매수인 명의 이전등기가 말소되지 않고 남아 있고 원고가 전매대금을 반환하지 않고 보유하고 있으면 예외적으로 양도소득세 과세대상이라고 했다. 계약이 무효이므로 양도가 아니라고 본 원심을 파기하고 종전 95누18383 전원합의체 판결 등을 변경했다. 대법관 6인의 반대의견 -/
def «2010두23644-1» : Facts := { date := 20110721, cause := some .sale, forValue := some true, transferred := some true, void := some true, retained := some true, rescinded := some false, ownerTaxed := some true }

/-- 2010두13630-1 (선고 20120913). 저당권 실행을 위한 임의경매는 양도소득세 과세대상인 자산의 양도이고 매각대금은 소유자에게 귀속되며, 한정승인 상속인도 소유자이므로 양도소득 귀속자라고 했다. 매각대금이 모두 상속채권자에게 배당되었어도 상속채무 소멸이라는 경제적 효과를 얻었다고 본 원심을 지지했다. -/
def «2010두13630-1» : Facts := { date := 20120913, cause := some .auction, forValue := some true, transferred := some true, void := some false, rescinded := some false, ownerTaxed := some true }

/-- 2012두10710-1 (선고 20140904). 명의수탁자가 임의로 양도하면 양도주체는 명의수탁자이고, 양도소득이 환원되지 않는 한 명의신탁자는 납세의무자가 아니며, 소송을 통해 상당한 시간 경과 후 조정으로 양도대가 상당액을 회수한 것은 환원이 아니라고 했다. 조정 성립으로 양도소득이 환원되었다고 보아 원고들(명의신탁자)에 대한 처분을 적법하다고 본 원심을 파기했다. -/
def «2012두10710-1» : Facts := { date := 20140904, cause := some .nomineeTransfer, forValue := some true, transferred := some true, void := some false, rescinded := some false, ownerTaxed := some true }

theorem «98두20018-1_ok» : calibrated «98두20018-1» = transfer := by decide
theorem «98두5811-1_ok» : calibrated «98두5811-1» = notTransfer := by decide
theorem «2000두1508-1_ok» : calibrated «2000두1508-1» = transfer := by decide
theorem «98두205-1_fail» : calibrated «98두205-1» ≠ notTransfer := by decide
theorem «98두13492-1_ok» : calibrated «98두13492-1» = notTransfer := by decide
theorem «98두199-1_ok» : calibrated «98두199-1» = transfer := by decide
theorem «99두7791-1_ok» : calibrated «99두7791-1» = transfer := by decide
theorem «2000두2952-1_ok» : calibrated «2000두2952-1» = notTransfer := by decide
theorem «2000두5852-1_ok» : calibrated «2000두5852-1» = transfer := by decide
theorem «2001두4573-1_ok» : calibrated «2001두4573-1» = undetermined := by decide
theorem «2001두4573-2_ok» : calibrated «2001두4573-2» = notTransfer := by decide
theorem «2000두5531-1_ok» : calibrated «2000두5531-1» = transfer := by decide
theorem «2001두5972-1_ok» : calibrated «2001두5972-1» = notTransfer := by decide
theorem «2002두6422-1_ok» : calibrated «2002두6422-1» = notTransfer := by decide
theorem «2002두6149-1_ok» : calibrated «2002두6149-1» = notTransfer := by decide
theorem «2010두15452-1_ok» : calibrated «2010두15452-1» = transfer := by decide
theorem «2010두23644-1_ok» : calibrated «2010두23644-1» = transfer := by decide
theorem «2010두13630-1_ok» : calibrated «2010두13630-1» = transfer := by decide
theorem «2012두10710-1_ok» : calibrated «2012두10710-1» = notTransfer := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «98두20018-1_literal» : literal «98두20018-1» = transfer := by decide
theorem «98두5811-1_literal» : literal «98두5811-1» = notTransfer := by decide
theorem «2000두1508-1_literal» : literal «2000두1508-1» = transfer := by decide
theorem «98두205-1_literal_fails» : literal «98두205-1» ≠ notTransfer := by decide
theorem «98두13492-1_literal» : literal «98두13492-1» = notTransfer := by decide
theorem «98두199-1_literal» : literal «98두199-1» = transfer := by decide
theorem «99두7791-1_literal_fails» : literal «99두7791-1» ≠ transfer := by decide
theorem «2000두2952-1_literal» : literal «2000두2952-1» = notTransfer := by decide
theorem «2000두5852-1_literal» : literal «2000두5852-1» = transfer := by decide
theorem «2001두4573-1_literal» : literal «2001두4573-1» = undetermined := by decide
theorem «2001두4573-2_literal» : literal «2001두4573-2» = notTransfer := by decide
theorem «2000두5531-1_literal» : literal «2000두5531-1» = transfer := by decide
theorem «2001두5972-1_literal_fails» : literal «2001두5972-1» ≠ notTransfer := by decide
theorem «2002두6422-1_literal» : literal «2002두6422-1» = notTransfer := by decide
theorem «2002두6149-1_literal» : literal «2002두6149-1» = notTransfer := by decide
theorem «2010두15452-1_literal» : literal «2010두15452-1» = transfer := by decide
theorem «2010두23644-1_literal» : literal «2010두23644-1» = transfer := by decide
theorem «2010두13630-1_literal» : literal «2010두13630-1» = transfer := by decide
theorem «2012두10710-1_literal_fails» : literal «2012두10710-1» ≠ notTransfer := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("98두20018-1", «98두20018-1», transfer),
  ("98두5811-1", «98두5811-1», notTransfer),
  ("2000두1508-1", «2000두1508-1», transfer),
  ("98두205-1", «98두205-1», notTransfer),
  ("98두13492-1", «98두13492-1», notTransfer),
  ("98두199-1", «98두199-1», transfer),
  ("99두7791-1", «99두7791-1», transfer),
  ("2000두2952-1", «2000두2952-1», notTransfer),
  ("2000두5852-1", «2000두5852-1», transfer),
  ("2001두4573-1", «2001두4573-1», undetermined),
  ("2001두4573-2", «2001두4573-2», notTransfer),
  ("2000두5531-1", «2000두5531-1», transfer),
  ("2001두5972-1", «2001두5972-1», notTransfer),
  ("2002두6422-1", «2002두6422-1», notTransfer),
  ("2002두6149-1", «2002두6149-1», notTransfer),
  ("2010두15452-1", «2010두15452-1», transfer),
  ("2010두23644-1", «2010두23644-1», transfer),
  ("2010두13630-1", «2010두13630-1», transfer),
  ("2012두10710-1", «2012두10710-1», notTransfer)
]

end VJK.PIT.Transfer.Calibration

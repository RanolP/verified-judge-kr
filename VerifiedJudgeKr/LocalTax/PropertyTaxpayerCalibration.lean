import VerifiedJudgeKr.LocalTax.PropertyTaxpayer

/-!
# 재산세 납세의무자 보정용 판례 (2000~2014년 선고)

`scripts/prop107/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.LocalTax.PropertyTaxpayer.Calibration

open Verdict

/-- 2004두8767-1 (선고 20050728). 과세기준일 현재 신탁등기 없이 수탁자인 파산자 회사 명의로 보존등기되었거나 건축물관리대장에 그 소유로 등재된 구분점포에는 위탁자 납세의무 특례(제182조 제5항)가 적용되지 않으므로, 원칙 규정(제1항)에 따라 과세대장상 소유자인 파산자 회사가 납세의무자라고 본 원심을 수긍하였다. 실질과세원칙 위반 주장도 배척하였다. -/
def «2004두8767-1» : Facts := { date := 20010501, role := some .trustee, registeredOwner := some true, trust := some true }

/-- 2004두8767-2 (선고 20050728). 249개 구분점포는 과세기준일보다 1년 이상 지난 2002. 10. 17. 보존등기되고 2003. 5. 19. 신탁 취지 경정등기가 되었으므로, 과세기준일에는 미등기 상태였고 경정등기의 소급효가 없는 한 부과처분에 영향이 없다고 본 원심을 수긍하였다. -/
def «2004두8767-2» : Facts := { date := 20010501, role := some .trustee, registeredOwner := some true, trust := some true }

/-- 2005두15045-1 (선고 20060323). 토지 매수인인 원고가 지상 건물에 관하여 무상양여계약을 체결하고 소유권이전청구권 가등기를 마쳤다면, 과세기준일 현재 철거되지 않은 건물의 사용·수익·처분권은 원고에게 있어 사실상 소유자이고 담보 목적이라도 달리 볼 수 없다. 증여의 실질이 없다며 사실상 소유자가 아니라고 본 원심을 법리오해로 파기하였다. -/
def «2005두15045-1» : Facts := { date := 20030601, role := some .other, registeredOwner := some false, actualOwner := some true }

/-- 2005두2261-2 (선고 20061109). 각 과세기준일 현재 재산세과세대장에 원고가 1/2 지분 소유자로 등재되어 있지 않고, 원시취득자는 종전 건축주이며 건축주명의변경·사용승인신청만으로 지분을 승계취득하였다고 볼 수 없어 사실상 소유자가 아니므로 재산세 부과처분이 위법하다고 본 원심을 수긍하였다. -/
def «2005두2261-2» : Facts := { date := 20061109, role := some .other, registeredOwner := some false, actualOwner := some false }

/-- 2007두160-3 (선고 20081113). 제182조 제1항 본문은 보유재산의 가치를 담세력으로 보는 재산세 본질에 맞추고 징수 효율을 높이기 위한 입법형성권 범위 내의 조항이므로 위헌·위법이 아니며, 이에 따른 부과처분이 위법하다는 주장을 배척하였다. 원고의 구체적 소유관계 사실은 판결문에 나타나지 않는다. -/
def «2007두160-3» : Facts := { date := 20081113, role := some .registeredOwner }

/-- 2009두8045-1 (선고 20111110). 철도자산은 철도건설사업 완공 또는 단위사업 종료로 공용이 개시되면 등기·대장상 명의와 무관하게 소유권이 국가에 귀속되어 공단은 납세의무를 지지 않는다. 공용개시 시점을 심리하지 않고 공단이 소유자로 등재되어 있다는 이유만으로 처분이 적법하다고 본 원심을 심리미진·법리오해로 파기환송하였다. -/
def «2009두8045-1» : Facts := { date := 20070601, role := some .registeredOwner, registeredOwner := some true }

/-- 2010두26223-1 (선고 20120510). 신탁법에 의하여 수탁자 명의로 등기된 신탁재산은 제183조 제2항 제5호에 따라 위탁자가 납세의무자이고, 실질적 관리처분권과 수익이 수익자에게 귀속되는 특약이 있어도 수익자에게 납세의무가 있다고 할 수 없다. 실질은 매도라며 위탁자에 대한 처분을 위법하다고 본 원심을 법리오해로 파기환송하였다. -/
def «2010두26223-1» : Facts := { date := 20120510, role := some .truster, registeredOwner := some false, actualOwner := some false, trust := some true }

/-- 2010두4964-1 (선고 20121213). 국가 명의 원인무효 보존등기 상태에서 국가가 도로로 사용해 왔더라도, 사정명의인의 상속인인 원고가 말소등기청구소송에서 진정한 소유자로 확정된 이상 판결 확정 전 과세기간에 대하여도 사용·수익·처분권능을 행사할 수 있는 지위에 있어 사실상 소유자에 해당한다. 원고를 납세의무자로 본 원심을 수긍하였다. 과세기준일별 등기 명의는 명시되지 않아 registered -/
def «2010두4964-1» : Facts := { date := 20121213, role := some .heir, actualOwner := some true }

/-- 2010두9105-1 (선고 20121213). 국가 명의 원인무효 보존등기 상태에서 국가가 도로로 사용해 왔더라도, 사정명의인의 상속인인 원고가 말소등기청구소송에서 진정한 소유자로 확정된 이상 판결 확정 전 과세기간에 대하여도 사용·수익·처분권능을 행사할 수 있는 지위에 있어 사실상 소유자에 해당한다. 토지분 재산세 납세의무자로서 종합부동산세 납세의무가 있다고 본 원심을 수긍하였다. 과세기준일별 등기  -/
def «2010두9105-1» : Facts := { date := 20121213, role := some .heir, actualOwner := some true }

/-- 2013두15675-1 (선고 20140424). 제183조 제2항 제4호는 연부매수자가 재산을 무상으로 독자적으로 사용·수익할 권리를 부여받은 경우에 한하여 사실상 소유자와 유사한 담세력을 인정하는 규정이다. 원고가 받은 토지사용승인은 건축허가에 필요한 범위의 제한적 이용 승낙에 불과하여 사용권을 무상으로 부여받은 것이 아니므로 2010년분 재산세 부과가 위법하다고 본 원심을 수긍하였다. -/
def «2013두15675-1» : Facts := { date := 20140424, role := some .buyer, registeredOwner := some false, actualOwner := some false, paid := some false }

/-- 2012두26852-1 (선고 20141127). 신탁등기가 없으면 위탁자 특례(제183조 제2항 제5호)가 적용되지 않아 제183조 제1항의 사실상 소유자가 납세의무자인데, 수탁자 앞으로 소유권이전등기가 되면 소유권이 수탁자에게 완전히 이전되므로 사실상 소유자는 수탁자다. 위탁자(조합원)를 사실상 소유자로 본 원심은 법리오해이나, 위탁자별 과세표준 산정 없이 부과한 처분이 정당세액 산출 불가로 전부 위법 -/
def «2012두26852-1» : Facts := { date := 20050601, role := some .trustee, actualOwner := some true, trust := some true }

theorem «2004두8767-1_ok» : calibrated «2004두8767-1» = liable := by decide
theorem «2004두8767-2_ok» : calibrated «2004두8767-2» = liable := by decide
theorem «2005두15045-1_ok» : calibrated «2005두15045-1» = liable := by decide
theorem «2005두2261-2_ok» : calibrated «2005두2261-2» = notLiable := by decide
theorem «2007두160-3_ok» : calibrated «2007두160-3» = liable := by decide
theorem «2009두8045-1_fail» : calibrated «2009두8045-1» ≠ undetermined := by decide
theorem «2010두26223-1_ok» : calibrated «2010두26223-1» = liable := by decide
theorem «2010두4964-1_ok» : calibrated «2010두4964-1» = liable := by decide
theorem «2010두9105-1_ok» : calibrated «2010두9105-1» = liable := by decide
theorem «2013두15675-1_ok» : calibrated «2013두15675-1» = notLiable := by decide
theorem «2012두26852-1_ok» : calibrated «2012두26852-1» = liable := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2004두8767-1_literal_fails» : literal «2004두8767-1» ≠ liable := by decide
theorem «2004두8767-2_literal_fails» : literal «2004두8767-2» ≠ liable := by decide
theorem «2005두15045-1_literal» : literal «2005두15045-1» = liable := by decide
theorem «2005두2261-2_literal» : literal «2005두2261-2» = notLiable := by decide
theorem «2007두160-3_literal» : literal «2007두160-3» = liable := by decide
theorem «2009두8045-1_literal_fails» : literal «2009두8045-1» ≠ undetermined := by decide
theorem «2010두26223-1_literal» : literal «2010두26223-1» = liable := by decide
theorem «2010두4964-1_literal» : literal «2010두4964-1» = liable := by decide
theorem «2010두9105-1_literal» : literal «2010두9105-1» = liable := by decide
theorem «2013두15675-1_literal» : literal «2013두15675-1» = notLiable := by decide
theorem «2012두26852-1_literal_fails» : literal «2012두26852-1» ≠ liable := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2004두8767-1", «2004두8767-1», liable),
  ("2004두8767-2", «2004두8767-2», liable),
  ("2005두15045-1", «2005두15045-1», liable),
  ("2005두2261-2", «2005두2261-2», notLiable),
  ("2007두160-3", «2007두160-3», liable),
  ("2009두8045-1", «2009두8045-1», undetermined),
  ("2010두26223-1", «2010두26223-1», liable),
  ("2010두4964-1", «2010두4964-1», liable),
  ("2010두9105-1", «2010두9105-1», liable),
  ("2013두15675-1", «2013두15675-1», notLiable),
  ("2012두26852-1", «2012두26852-1», liable)
]

end VJK.LocalTax.PropertyTaxpayer.Calibration

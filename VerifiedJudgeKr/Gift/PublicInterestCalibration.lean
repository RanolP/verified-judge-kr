import VerifiedJudgeKr.Gift.PublicInterest

/-!
# 공익법인 출연재산 과세가액 불산입·사후관리 보정용 판례 (2000~2014년 선고)

`scripts/gift48/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Gift.PublicInterest.Calibration

open Verdict

/-- 2000두4156-1 (선고 20010629). '출연'은 출연 계약에 그치지 않고 현실적인 이행까지 이루어진 것을 뜻하므로, 상속인들이 1995. 6. 7. 헌금 의사표시를 한 날 출연했다고 본 원심의 이유는 법리오해다. 그러나 피상속인이 생전에 2억 원 증여를 약정했고 상속인들이 그 약정상 의무 이행으로 1996. 2. 23. 지급했으므로 구 상속세법 제8조의2 제1항에 따라 상속세 과세가액에 산입되 -/
def «2000두4156-1» : Facts := { ground := .inheritance, date := 19950423, deathDate := some 19950423, pledgeDate := some 19950607, performDate := some 19960223, performed := some true, decedentPledge := some true }

/-- 2007두26711-1 (선고 20100527). 시행령의 '수익사업에서 발생한 소득금액'은 출연재산으로 영위하는 수익사업의 소득만을 뜻하고 출연재산과 무관한 수익사업 소득은 포함하지 않는다. 시행령이 무효라고 본 원심의 이유는 잘못이나, 원고는 출연재산으로 영위하는 수익사업이 없고 출연재산에서 생긴 임대료·이자 수입 전부를 공익목적사업에 사용했으므로 사용실적이 기준금액에 미달하지 않아 처분이 위법하다는  -/
def «2007두26711-1» : Facts := { ground := .income, date := 19971231, shortTotal := some true, shortContrib := some false }

/-- 2011두12580-1 (선고 20130627). 부득이한 사유로 3년 안에 사용하지 못한 공익법인등도 늦어도 그 사유가 소멸한 날부터 3년 안에는 사용해야 하고, 그 전이라도 사용할 수 없는 것으로 확정되면 특별한 사정이 없는 한 증여세를 과세할 수 있다. 2004. 5. 29.까지는 주무관청이 인정한 부득이한 사유가 있었다고 볼 여지가 있어도 2004. 5. 31. 설립허가 취소로 사용 불능이 확정되었 -/
def «2011두12580-1» : Facts := { ground := .notUsed, date := 20040531, obstacleEnd := some 20040529, used := some false, usedInTime := some false, obstacle := some true, recognized := some true, impossible := some true, notAttributable := some false }

/-- 2011두25807-1 (선고 20140129). 원고는 출연받을 당시 임야가 개발제한구역 안에 있어 종교시설 건축이 불가능하다는 법률상 장애를 알았거나 쉽게 알 수 있었고 그 장애가 가까운 장래에 해소될 가능성도 거의 없었으므로 부득이한 사유가 없다. 대전광역시장의 질의회신은 주무부장관의 인정이 아니고, 인정이 있었더라도 부득이한 사유가 없는 이상 추징 제외사유가 아니다. 원심의 '준비기간 3년 이상'  -/
def «2011두25807-1» : Facts := { ground := .notUsed, date := 20140129, receivedDate := some 20031120, used := some false, usedInTime := some false, obstacle := some true, obstacleKnown := some true, knownExcused := some false, recognized := some false }

/-- 2012두22706-1 (선고 20141015). 제16조 제1항의 '부득이한 사유'는 자신의 책임으로 돌릴 수 없는 법령상·행정상 장애사유로 출연이 지연되는 사유를 뜻하고, 상속인이 상속재산의 존재를 몰라 기한 내에 출연하지 못했다는 사정만으로는 해당하지 않는다. 신고기한이 지난 2010. 2. 27. 출연된 주식은 공익법인 출연재산이 아니고, 절차 이행만 위임한 관계는 공익신탁도 아니라는 원심을 수긍하 -/
def «2012두22706-1» : Facts := { ground := .inheritance, date := 20090422, deathDate := some 20090422, pledgeDate := some 20080219, performDate := some 20100227, performed := some true, decedentPledge := some true, delayLegal := some false, inDeadline := some false }

theorem «2000두4156-1_ok» : calibrated «2000두4156-1» = unlawful := by decide
theorem «2007두26711-1_ok» : calibrated «2007두26711-1» = unlawful := by decide
theorem «2011두12580-1_ok» : calibrated «2011두12580-1» = lawful := by decide
theorem «2011두25807-1_ok» : calibrated «2011두25807-1» = lawful := by decide
theorem «2012두22706-1_ok» : calibrated «2012두22706-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2000두4156-1_literal» : literal «2000두4156-1» = unlawful := by decide
theorem «2007두26711-1_literal_fails» : literal «2007두26711-1» ≠ unlawful := by decide
theorem «2011두12580-1_literal_fails» : literal «2011두12580-1» ≠ lawful := by decide
theorem «2011두25807-1_literal» : literal «2011두25807-1» = lawful := by decide
theorem «2012두22706-1_literal_fails» : literal «2012두22706-1» ≠ lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2000두4156-1", «2000두4156-1», unlawful),
  ("2007두26711-1", «2007두26711-1», unlawful),
  ("2011두12580-1", «2011두12580-1», lawful),
  ("2011두25807-1", «2011두25807-1», lawful),
  ("2012두22706-1", «2012두22706-1», lawful)
]

end VJK.Gift.PublicInterest.Calibration

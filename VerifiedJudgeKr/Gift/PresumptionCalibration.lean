import VerifiedJudgeKr.Gift.Presumption

/-!
# 증여추정(제44조·제45조) 보정용 판례 (2000~2014년 선고)

`scripts/gift44/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Gift.Presumption.Calibration

open Verdict

/-- 2004두8958-1 (선고 20050414). 취득 당시 23세 대학생으로 소득이 없었고 아버지는 주차장업·부동산임대업을 하며 여러 필지를 소유해 증여할 재력이 충분하였으므로 취득자금을 증여받은 것으로 추정된다. 낙찰 후 부동산을 담보로 대출받아 아버지 계좌에 입금한 사실만으로는 차용이라고 보기 어렵고 지불각서도 믿기 어렵다. 차용으로 보아 처분을 위법하다고 한 원심을 파기환송하였다(법리 방향: 처분  -/
def «2004두8958-1» : Facts := { date := 19981231, ground := some .acquisitionFund, sourceExplained := some false, ownMeans := some false, donorWealth := some true, fundAmount := some 370020000 }

/-- 2008두20598-1 (선고 20100722). 2003. 12. 30. 개정으로 '다른 자로부터'가 삭제되고 완전포괄주의가 도입되었어도 직계존속·배우자 등에게 증여할 만한 재력이 있다는 점에 관한 과세관청의 증명책임은 없어지지 않는다. 원고에게 자력이 없다는 이유만으로 증여자의 재력이 증명되었는지 살피지 않고 처분을 적법하다고 한 원심을 심리미진으로 파기환송하였다. -/
def «2008두20598-1» : Facts := { date := 20091231, ground := some .acquisitionFund, ownMeans := some false }

/-- 2010두27189-1 (선고 20130124). 이모 명의 등기는 명의신탁약정에 따른 것으로 무효여서 지분은 여전히 자녀 소유이고, 어머니가 법정대리인으로서 자녀 앞으로 회복해야 할 지분을 자기 명의로 이전한 것은 친권자와 자 사이의 이해상반행위로서 특별대리인 없이 한 이상 무효다. 제44조 제1항에 의해 증여로 추정된다는 사정만으로 처분을 적법하다고 한 원심을 파기환송하였다(법리 방향: 처분 위법).  -/
def «2010두27189-1» : Facts := { date := 20041224, ground := some .spouseTransfer, assessDate := some 20090601, disposal := some .ordinary, spouseOrLineal := some true, considerationProven := some false, transferVoid := some true }

theorem «2004두8958-1_ok» : calibrated «2004두8958-1» = lawful := by decide
theorem «2008두20598-1_ok» : calibrated «2008두20598-1» = undetermined := by decide
theorem «2010두27189-1_ok» : calibrated «2010두27189-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2004두8958-1_literal» : literal «2004두8958-1» = lawful := by decide
theorem «2008두20598-1_literal» : literal «2008두20598-1» = undetermined := by decide
theorem «2010두27189-1_literal_fails» : literal «2010두27189-1» ≠ unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2004두8958-1", «2004두8958-1», lawful),
  ("2008두20598-1", «2008두20598-1», undetermined),
  ("2010두27189-1", «2010두27189-1», unlawful)
]

end VJK.Gift.Presumption.Calibration

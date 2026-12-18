import VerifiedJudgeKr.Labor.WageSettlement

/-!
# 금품 청산 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/wage36/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Labor.WageSettlement.Holdout

open Verdict

/-- 83도1850-1 (선고 19840410). 피고인은 정리회사의 공동관리인 또는 상무로서 근로자에 관한 사항에 대하여 실질상 회사를 위하여 직무를 집행해 온 근로기준법 제15조의 사용자이다. 공익채권인 퇴직금은 수시변제가 가능하므로 청산에 최선을 다하거나 기일연장 합의라도 했어야 하는데 그런 노력 없이 기일을 도과했다. 유죄로 본 원심을 지지했다. -/
def «83도1850-1» : Facts := { date := 19840410, kind := .severance, employer := some true, retired := some true, unpaid := some true, extension := some false, unavoidable := some false }

/-- 86도830-1 (선고 19860624). 정리절차개시결정으로 회사 경영과 재산 관리·처분 권한이 관리인에게 전속되었으므로, 대표이사인 피고인은 개시 이후 퇴직한 근로자에 대한 퇴직금 등 청산의무를 지는 사용자가 아니다. 무죄를 선고한 제1심을 유지한 원심을 지지하고 검사의 상고를 기각했다. -/
def «86도830-1» : Facts := { date := 19860624, kind := .severance, employer := some false, retired := some true }

/-- 87도604-1 (선고 19870526). 사업 부진 등으로 자금압박을 받아 지급할 수 없었다는 것만으로는 제30조 단서의 특별한 사정이 아니므로 연장합의 없이 퇴직금 등을 제때 지급하지 않았다면 범죄가 성립한다. 피고인 사업장에서 지휘감독하에 노무를 제공하고 도급제로 급료를 받은 김태수는 근로자이다. 원심의 유죄 판단을 지지하고, 벌금형에 대한 양형부당 주장은 부적법하다고 했다. -/
def «87도604-1» : Facts := { date := 19870526, kind := .severance, employee := some true, employer := some true, retired := some true, unpaid := some true, extension := some false, unavoidable := some false }

/-- 89도1191-1 (선고 19890926). 피고인은 회사 퇴근 후 대리점 경리를 도와주다가 경영주가 부도로 잠적하자 약 한 달간 사무를 관리한 것에 불과하여, 업무 보조나 사무관리 범위를 넘어 사용자로 볼 수 없다. 사실상 경영주체로서 재산을 관리처분하고 종업원을 사용했다면 사용자로 볼 수 있으나 그런 사정은 인정되지 않는다. 무죄로 본 원심을 지지하고 검사의 상고를 기각했다. -/
def «89도1191-1» : Facts := { date := 19890926, kind := .wage, employer := some false }

/-- 90도2415-1 (선고 19920428). 원심은 지입차주가 독자적으로 영업하며 운전사를 채용했으므로 회사와 운전사 사이에 지배종속관계가 없다며 무죄를 유지했다. 대법원은 회사 명의로 자동차를 소유하고 화물운송업을 경영하는 이상 지입 실태는 내부적 사항에 불과하고 회사가 근로자에 대한 사용자라고 보아 원심을 파기환송했다(사용자성 인정 방향, 나머지 요건은 환송심 판단). -/
def «90도2415-1» : Facts := { date := 19920428, kind := .wage, employer := some true }

/-- 92도2089-1 (선고 19930713). 보전관리인인 피고인은 체불 없이 갱생에 노력했으나 대표이사 구속, 정리절차개시신청 기각 등으로 경영이 악화되고 단기간에 많은 종업원이 퇴직하여 1991년부터 퇴직금을 지급할 수 없게 되었다. 원심이 불가피한 사정을 인정하여 무죄로 판단한 것을 지지하고 검사의 상고를 기각했다. -/
def «92도2089-1» : Facts := { date := 19930713, kind := .severance, employer := some true, retired := some true, unpaid := some true, unavoidable := some true }

/-- 94도1724-1 (선고 19950414). 피고인은 1991. 11. 19.까지 대표이사였는데 공소외 4는 그 이후인 1991. 12. 2. 퇴직했다. 사용자 지위를 떠난 이후 퇴직한 근로자에 대하여는 퇴직금 체불의 죄책을 지지 않으므로 이를 유죄로 본 원심은 법리오해라 하여 파기했다. -/
def «94도1724-1» : Facts := { date := 19911202, kind := .severance, employer := some false, retired := some true, unpaid := some true }

/-- 94도1724-2 (선고 19950414). 피고인이 대표이사 재직 중 퇴직한 나머지 근로자들에 대한 퇴직금을 14일 이내 지급하지 않은 점 자체는 다투어지지 않았다. 다만 근로자들의 퇴직일자가 모두 달라 범의 단일성이 인정되지 않는데도 포괄일죄로 의율한 원심은 법리오해라 하여 파기환송했다. -/
def «94도1724-2» : Facts := { date := 19950414, kind := .severance, employer := some true, retired := some true, unpaid := some true }

/-- 94도1477-1 (선고 19951110). 죄는 지급사유 발생일부터 14일이 경과하는 때 성립하고 그 당시 지급권한을 가진 대표자가 죄책을 진다. 피고인 A는 1992. 9. 28. 정리절차 개시결정으로 권한을 상실했으므로 그 후 14일이 경과하는 6명 부분은 죄책이 없는데 원심이 유죄로 본 것은 법리오해라 하여 직권 파기했다. -/
def «94도1477-1» : Facts := { date := 19951110, kind := .wage, employer := some false, retired := some true, unpaid := some true }

/-- 94도1477-2 (선고 19951110). 피고인 D는 1993. 6. 30.까지만 관리인 업무를 수행하고 사임했으므로 사임일 이후 지급사유가 발생하거나 14일이 경과하는 12명 부분은 죄책이 없다. 원심이 이를 유죄로 본 것은 같은 법리오해라 하여 직권 파기했다. -/
def «94도1477-2» : Facts := { date := 19951110, kind := .wage, employer := some false, retired := some true, unpaid := some true }

/-- 94도1477-3 (선고 19951110). 원심은 자금집행계획서에 퇴직금이 계상되었으나 집행하지 않았고 기일연장 합의도 없었다는 이유로 책임조각 주장을 배척했다. 대법원은 계획서 계상만으로 자금 마련이 가능했다고 단정할 수 없고, 불가피한 사정이 있으면 연장합의가 없어도 죄책을 물을 수 없으며, 피고인 주장에 부합하는 증거도 있다며 심리미진으로 파기환송했다(책임조각 가능 방향). -/
def «94도1477-3» : Facts := { date := 19951110, kind := .severance, employer := some true, retired := some true, unpaid := some true, extension := some false }

/-- 96도133-1 (선고 19960312). 이복례의 사직서 제출과 퇴직금 수령은 양도인과 피고인의 일방적 결정에 따른 형식적 퇴직·재입사에 불과하여 계속근로관계가 단절되지 않으므로, 영업양수인인 피고인이 계속근로연수에 상응하는 퇴직금 중 미지급분을 기간 내 지급하지 않은 것은 제109조 위반이다. 양도인의 경업피지의무 위반은 영업양도를 무효로 하거나 불가피한 사정이 되지 않는다. 원심을 지지했다. -/
def «96도133-1» : Facts := { date := 19960312, kind := .severance, employee := some true, employer := some true, retired := some true, unpaid := some true, unavoidable := some false }

/-- 97도1091-1 (선고 19970829). 근로자들은 1995. 2. 15. 퇴사했고 피고인은 기소 후인 1996. 8.경 및 12.경에야 체불임금을 지급하여 합의했을 뿐 14일 이내 기일연장 합의를 한 것이 아니다. 사후 합의는 정상참작 사유일 뿐 범죄 성립에 영향이 없다며 상고를 기각했다. -/
def «97도1091-1» : Facts := { date := 19950215, kind := .wage, employer := some true, retired := some true, unpaid := some true, extension := some false }

/-- 97도1490-1 (선고 19970930). 피고인이 퇴직금 등 지급을 위하여 최선의 노력을 다한 것으로 인정되지 않으므로 유죄로 본 원심을 지지했다. 근로자가 수인이고 범의 단일성을 인정할 증거가 없어, 앞서 확정된 근로기준법위반 약식명령의 기판력이 이 사건에 미친다는 면소 주장도 배척했다. -/
def «97도1490-1» : Facts := { date := 19970930, kind := .severance, employer := some true, retired := some true, unpaid := some true, unavoidable := some false }

/-- 97도813-1 (선고 19971111). 원심은 피고인 2, 3, 4가 사주인 피고인 1에 의해 임금 지급업무에서 배제된 전문경영인에 불과하다며 금품청산의무위반(피고인 3은 임금지불의무위반 포함)에 대해 무죄를 선고했다. 대법원은 대표이사로 선임됨으로써 제도적으로 근로기준법 이행 권한과 책임이 부여되었고 현실적 권한 행사가 없어도 사업경영담당자로서 사용자에 해당한다며 원심을 파기환송했다(사용자성  -/
def «97도813-1» : Facts := { date := 19971111, kind := .wage, employer := some true, retired := some true }

/-- 97도813-2 (선고 19971111). 피고인 1은 등기상 대표이사·이사직을 사임했으나 회장으로서 회사를 직접 경영하며 임금 지급과 인사를 결재했으므로 사용자이다. 회사 부도 전후 모든 성의와 노력을 다해도 체불을 방지할 수 없었던 불가피한 사정이 있었다고 보이지 않고, 이사라는 이유만으로 근로자가 아니라고 할 수 없다. 임금·상여금·퇴직금 미지급을 제109조, 제30조, 제36조로 유죄 처단한 -/
def «97도813-2» : Facts := { date := 19971111, kind := .wage, employee := some true, employer := some true, retired := some true, unpaid := some true, unavoidable := some false }

/-- 98도1759-2 (선고 19981015). 피고인과 근로자들은 1995. 6. 13.경 임금·퇴직금을 경매절차에서 지급받기로 합의했고 1997. 3.경 전액 청산되었다(퇴직일은 1995. 6. 13.로 추정). 기일연장을 3월로 제한한 구 시행령 제12조는 죄형법정주의 위반으로 무효이므로 연장합의를 한 이상 형사처벌 대상에서 제외되는데, 원심이 유죄로 본 것은 법리오해라 하여 직권으로 지적했다. -/
def «98도1759-2» : Facts := { date := 19950613, kind := .wage, employer := some true, retired := some true, unpaid := some true, extension := some true }

/-- 99도2168-1 (선고 19990713). 임금은 전액 직접 지급하여야 하므로 초과지급 임금 반환채권 외에는 대출금이나 불법행위채권으로 임금채권과 상계할 수 없다. 피고인이 근로자들에 대하여 반대채권을 가진다는 사정은 임금 및 퇴직금 부지급에 따른 근로기준법위반을 정당화할 수 없다며 이 부분 상고를 기각했다. -/
def «99도2168-1» : Facts := { date := 19990713, kind := .wage, employer := some true, retired := some true, unpaid := some true, disputeGround := some false }

theorem «83도1850-1_ok» : calibrated «83도1850-1» = lawful := by decide
theorem «86도830-1_ok» : calibrated «86도830-1» = unlawful := by decide
theorem «87도604-1_ok» : calibrated «87도604-1» = lawful := by decide
theorem «89도1191-1_ok» : calibrated «89도1191-1» = unlawful := by decide
theorem «90도2415-1_ok» : calibrated «90도2415-1» = lawful := by decide
theorem «92도2089-1_ok» : calibrated «92도2089-1» = unlawful := by decide
theorem «94도1724-1_ok» : calibrated «94도1724-1» = unlawful := by decide
theorem «94도1724-2_ok» : calibrated «94도1724-2» = lawful := by decide
theorem «94도1477-1_ok» : calibrated «94도1477-1» = unlawful := by decide
theorem «94도1477-2_ok» : calibrated «94도1477-2» = unlawful := by decide
theorem «94도1477-3_fail» : calibrated «94도1477-3» ≠ undetermined := by decide
theorem «96도133-1_ok» : calibrated «96도133-1» = lawful := by decide
theorem «97도1091-1_ok» : calibrated «97도1091-1» = lawful := by decide
theorem «97도1490-1_ok» : calibrated «97도1490-1» = lawful := by decide
theorem «97도813-1_ok» : calibrated «97도813-1» = lawful := by decide
theorem «97도813-2_ok» : calibrated «97도813-2» = lawful := by decide
theorem «98도1759-2_ok» : calibrated «98도1759-2» = unlawful := by decide
theorem «99도2168-1_ok» : calibrated «99도2168-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «83도1850-1_literal» : literal «83도1850-1» = lawful := by decide
theorem «86도830-1_literal» : literal «86도830-1» = unlawful := by decide
theorem «87도604-1_literal» : literal «87도604-1» = lawful := by decide
theorem «89도1191-1_literal» : literal «89도1191-1» = unlawful := by decide
theorem «90도2415-1_literal» : literal «90도2415-1» = lawful := by decide
theorem «92도2089-1_literal_fails» : literal «92도2089-1» ≠ unlawful := by decide
theorem «94도1724-1_literal» : literal «94도1724-1» = unlawful := by decide
theorem «94도1724-2_literal» : literal «94도1724-2» = lawful := by decide
theorem «94도1477-1_literal» : literal «94도1477-1» = unlawful := by decide
theorem «94도1477-2_literal» : literal «94도1477-2» = unlawful := by decide
theorem «94도1477-3_literal_fails» : literal «94도1477-3» ≠ undetermined := by decide
theorem «96도133-1_literal» : literal «96도133-1» = lawful := by decide
theorem «97도1091-1_literal» : literal «97도1091-1» = lawful := by decide
theorem «97도1490-1_literal» : literal «97도1490-1» = lawful := by decide
theorem «97도813-1_literal» : literal «97도813-1» = lawful := by decide
theorem «97도813-2_literal» : literal «97도813-2» = lawful := by decide
theorem «98도1759-2_literal» : literal «98도1759-2» = unlawful := by decide
theorem «99도2168-1_literal» : literal «99도2168-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("83도1850-1", «83도1850-1», lawful),
  ("86도830-1", «86도830-1», unlawful),
  ("87도604-1", «87도604-1», lawful),
  ("89도1191-1", «89도1191-1», unlawful),
  ("90도2415-1", «90도2415-1», lawful),
  ("92도2089-1", «92도2089-1», unlawful),
  ("94도1724-1", «94도1724-1», unlawful),
  ("94도1724-2", «94도1724-2», lawful),
  ("94도1477-1", «94도1477-1», unlawful),
  ("94도1477-2", «94도1477-2», unlawful),
  ("94도1477-3", «94도1477-3», undetermined),
  ("96도133-1", «96도133-1», lawful),
  ("97도1091-1", «97도1091-1», lawful),
  ("97도1490-1", «97도1490-1», lawful),
  ("97도813-1", «97도813-1», lawful),
  ("97도813-2", «97도813-2», lawful),
  ("98도1759-2", «98도1759-2», unlawful),
  ("99도2168-1", «99도2168-1», lawful)
]

end VJK.Labor.WageSettlement.Holdout

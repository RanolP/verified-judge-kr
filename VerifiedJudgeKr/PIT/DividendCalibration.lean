import VerifiedJudgeKr.PIT.Dividend

/-!
# 배당소득·의제배당 보정용 판례 (2000~2014년 선고)

`scripts/pit17/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.Dividend.Calibration

open Verdict

/-- 2000두3924-1 (선고 20011228). 외국법인 주주의 감자 의제배당소득을 산정할 때 감자로 취득하는 금전, 출자에 소요된 금액, 그 차액을 모두 원화 기준으로 계산해야 하고 그것이 실질과세나 투자원본 불가침에 반하지 않는다는 원심을 지지하였다. 원화 기준으로는 취득 금전이 출자에 소요된 금액을 넘는다는 것이 전제이다. -/
def «2000두3924-1» : Facts := { date := 19951231, event := some .reduction, holder := some true, formSale := some false, gain := some true }

/-- 2001두6227-1 (선고 20021226). 원고 회사가 주식 매수에 앞서 주주총회에서 감자결의를 하고, 취득 후 곧바로 액면금 상당 자본금을 감소시키며 차액을 감자차손으로 회계처리한 점 등 거래 전체 과정을 보면 주식소각 방법에 의한 자본감소 절차의 일환으로서 자본의 환급이므로 주주가 얻은 이득은 의제배당이라는 원심을 지지하였다. 매매대금은 주당 100만 원으로 액면금액과의 차액이 의제배당소득으로  -/
def «2001두6227-1» : Facts := { date := 19981231, event := some .reduction, holder := some true, formSale := some true, cancelled := some true, cancelPurpose := some true, gain := some true }

/-- 2002두4587-1 (선고 20031128). 합병신주는 소멸법인 순자산가액 상당의 자본 증가를 전제로 발행되므로 교부 주식을 액면금액으로 계산하도록 한 시행령 규정은 모법에 부합하고 조세법률주의·실질과세원칙·재산권 보장에 반하지 않는다는 원심을 지지하였다. 2000. 12. 29. 개정으로 시가가 액면가액보다 낮으면 시가로 평가하게 되었다고 하여 달리 볼 것이 아니라고 하였다. -/
def «2002두4587-1» : Facts := { date := 19981231, event := some .merger, holder := some true, gain := some true, stockValuation := some .par }

/-- 2003두1059-2 (선고 20040709). 원고 회사가 주주들로부터 골프장 부지를 정상시가보다 높은 가격에 매입하고 대금을 직접 지급하였으므로 고가매입액 상당의 이익이 주주들에게 확정적으로 현실귀속되었고, 이러한 소득은 주주총회 결의 여부, 배당가능이익의 존부, 출자비율에 따른 지급인지와 관계없이 구 소득세법 제18조 제1항 제1호의 배당소득으로 추인할 수 있다는 원심을 지지하였다. 주주총회의 배당 -/
def «2003두1059-2» : Facts := { date := 19921231, event := some .profit, holder := some true, formal := some false, attributed := some true }

/-- 2003두7224-1 (선고 20040820). 대상 주식회사가 1999. 3. 31.경 자산재평가적립금을 자본전입하면서 자기주식에는 신주를 교부하지 않고 일반 주주에게만 교부하여 원고가 지분비율보다 보통주 2,959,285주, 우선주 10,667주를 더 받았고, 그 초과분의 가액은 구 소득세법 제17조 제2항 제5호의 의제배당이라는 이유로 경정청구 거부처분이 정당하다고 본 원심을 지지하였다. 주식 수는 -/
def «2003두7224-1» : Facts := { date := 19990331, event := some .treasuryAllot, holder := some true, treasuryHeld := some true, excess := some true, received := some 1484976000, allotted := some 6612211, proRata := some 3652926, source := some .revalUnspec }

/-- 2003두9596-1 (선고 20041112). 재평가적립금에는 일정토지분과 기타자산분 재평가차액이 구분 없이 혼재하므로 소득세법령에 안분 규정이 없더라도 법인이 임의로 기타자산분만 전입한 것으로 구분할 수 없고, 전입액을 재평가차액 비율로 안분한 토지분 상당액은 의제배당이라고 하여, 전입분이 기타자산분만으로 이루어졌다고 본 원심을 파기환송하였다. 대법원 법리 방향은 토지분 상당액에 대한 배당소득세 원천 -/
def «2003두9596-1» : Facts := { date := 19991231, event := some .capitalization, source := some .revalMixed }

/-- 2005두8924-2 (선고 20071025). 동원증권이 2000. 5. 26. 주식발행초과금의 50%를 자본전입하면서 자기주식에는 배정하지 못하고 다른 주주들에게만 배정하여 주주들이 소유주식 비율을 초과하여 받은 무상주는 의제배당이고, 구 법인세법 제16조 제1항 제3호와 구 소득세법 제17조 제2항 제5호는 법인의 임의적 의사에 의한 경우뿐 아니라 자기주식 취득금지라는 법령상 제한으로 인한 경우에도 -/
def «2005두8924-2» : Facts := { date := 20000526, event := some .treasuryAllot, holder := some true, treasuryHeld := some true, excess := some true, source := some .capitalReserve }

/-- 2006두3711-1 (선고 20080925). 아시아넷이 2000. 7. 22. 주식을 소각하면서 대가로 리타워테크 주식을 교부하였고, 이는 법인세법 제16조 제1항 제1호의 주식 소각으로 취득한 재산이며 처분제한 약정이 있더라도 취득 당시(시가 1주당 108,500원)를 기준으로 가액을 평가한 것이 타당하다는 원심을 지지하였다. APAI 명의 주식의 실질 귀속자도 원고라고 보았다. -/
def «2006두3711-1» : Facts := { date := 20000722, event := some .reduction, holder := some true, formSale := some false, gain := some true, stockValuation := some .market }

/-- 2007두10211-1 (선고 20090611). 소각된 무상주는 토지 재평가차액 상당액을 의제배당 제외 대상에서 빼는 괄호 규정이 시행되기 전에 자본전입으로 취득하여 취득 당시 의제배당에서 제외되었으므로 구 소득세법 제17조 제2항 제2호 단서 (나)목에 해당하고, 따라서 분할 의제배당액을 정할 때 그 액면가액을 소각 주식의 취득에 소요된 금액에서 제외한 처분이 적법하다는 원심을 지지하였다. 소급과세금지 -/
def «2007두10211-1» : Facts := { date := 20061231, event := some .division, holder := some true, bonusUntaxed := some true, bonusParInCost := some false, bonusSource := some .revalLand }

/-- 2008두19628-1 (선고 20101028). 망인이 2002. 10. 8. 원고 회사와 주식 매매계약을 체결하였으나, 회사는 임의소각으로 출자금을 환급할 수밖에 없음을 알고 계약을 체결하였고 1개월여 만인 2002. 11. 14.·15. 이사회와 임시주주총회에서 소각에 의한 자본감소를 결의한 점 등에 비추어, 회사의 취득은 자본감소 절차의 일환으로 상법 제341조 제1호에 따라 주식을 소각하여 출자금 -/
def «2008두19628-1» : Facts := { date := 20021115, event := some .reduction, holder := some true, formSale := some true, cancelled := some true, cancelPurpose := some true, gain := some true }

theorem «2000두3924-1_ok» : calibrated «2000두3924-1» = lawful := by decide
theorem «2001두6227-1_ok» : calibrated «2001두6227-1» = lawful := by decide
theorem «2002두4587-1_ok» : calibrated «2002두4587-1» = lawful := by decide
theorem «2003두1059-2_ok» : calibrated «2003두1059-2» = lawful := by decide
theorem «2003두7224-1_ok» : calibrated «2003두7224-1» = lawful := by decide
theorem «2003두9596-1_ok» : calibrated «2003두9596-1» = lawful := by decide
theorem «2005두8924-2_ok» : calibrated «2005두8924-2» = lawful := by decide
theorem «2006두3711-1_ok» : calibrated «2006두3711-1» = lawful := by decide
theorem «2007두10211-1_ok» : calibrated «2007두10211-1» = lawful := by decide
theorem «2008두19628-1_ok» : calibrated «2008두19628-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2000두3924-1_literal» : literal «2000두3924-1» = lawful := by decide
theorem «2001두6227-1_literal_fails» : literal «2001두6227-1» ≠ lawful := by decide
theorem «2002두4587-1_literal» : literal «2002두4587-1» = lawful := by decide
theorem «2003두1059-2_literal_fails» : literal «2003두1059-2» ≠ lawful := by decide
theorem «2003두7224-1_literal» : literal «2003두7224-1» = lawful := by decide
theorem «2003두9596-1_literal_fails» : literal «2003두9596-1» ≠ lawful := by decide
theorem «2005두8924-2_literal» : literal «2005두8924-2» = lawful := by decide
theorem «2006두3711-1_literal» : literal «2006두3711-1» = lawful := by decide
theorem «2007두10211-1_literal_fails» : literal «2007두10211-1» ≠ lawful := by decide
theorem «2008두19628-1_literal_fails» : literal «2008두19628-1» ≠ lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2000두3924-1", «2000두3924-1», lawful),
  ("2001두6227-1", «2001두6227-1», lawful),
  ("2002두4587-1", «2002두4587-1», lawful),
  ("2003두1059-2", «2003두1059-2», lawful),
  ("2003두7224-1", «2003두7224-1», lawful),
  ("2003두9596-1", «2003두9596-1», lawful),
  ("2005두8924-2", «2005두8924-2», lawful),
  ("2006두3711-1", «2006두3711-1», lawful),
  ("2007두10211-1", «2007두10211-1», lawful),
  ("2008두19628-1", «2008두19628-1», lawful)
]

end VJK.PIT.Dividend.Calibration

import VerifiedJudgeKr.NTS.Notice

/-!
# 납세고지의 방식과 하자 보정용 판례 (2000~2014년 선고)

`scripts/ntc9/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.Notice.Calibration

open Verdict

/-- 98두19650-1 (선고 20000310). 납세고지서에 상속인 전원의 총세액과 과세표준·세율·가산세·공제세액이 적히고 상속지분율이 적힌 검토조서가 첨부되었으나, 과세표준과 세액의 계산명세가 기재되거나 계산명세서가 첨부되었다고 볼 자료가 없고 원고별로 나눈 세액이 기재되지 않아 납세의무자별 부과세액이 특정되지 않았으므로 납세고지가 위법하다고 보았다. 지분율에 총세액을 곱하면 알 수 있다며 적법하다고  -/
def «98두19650-1» : Facts := { date := 19941216, accrual := some 19911117, issued := some true, amount := some true, basis := some true, base := some true, rate := some true, special := some false, perPerson := some .missing, posture := some .revocation }

/-- 99두3089-1 (선고 20001128). 상속인별 상속지분을 표시한 상속지분명세서만 첨부하고 상속인별 구체적 세액을 기재하거나 그것이 기재된 계산명세서를 첨부하지 않은 납세고지절차의 하자가 있기는 하나 중대·명백한 하자가 아니어서 과세처분이 당연무효가 아니라는 원심을 지지하였다. 호주상속인에 대한 납세고지의 효력은 다른 공동상속인에게도 미쳐 처분이 부존재하지도 않는다고 보았다. -/
def «99두3089-1» : Facts := { date := 19950104, issued := some true, special := some false, perPerson := some .missing, posture := some .nullity }

/-- 99두8039-2 (선고 20010327). 납세고지서만으로는 과세표준과 세액의 계산명세가 기재되거나 계산명세서가 첨부되었다고 보기 미흡하나, 처분 전에 원고에게 보낸 결정전통지서에 부족한 부분이 보완 기재되어 있으므로 납세고지가 위법하다고 할 수 없다고 보았다. 원심은 이유 설시가 다소 부적절하나 결론이 정당하다고 하였다. -/
def «99두8039-2» : Facts := { date := 20010327, issued := some true, special := some false, priorGiven := some true, priorComplete := some true, posture := some .revocation }

/-- 2000두7957-1 (선고 20010612). 납세고지서에 세율을 기재하지 않았으므로 양도소득세 부과처분이 위법하다고 본 원심을 지지하고 피고 상고를 기각하였다. -/
def «2000두7957-1» : Facts := { date := 20010612, issued := some true, rate := some false, posture := some .revocation }

/-- 2000두406-3 (선고 20010914). 납세고지서에 과세연도·세목·세액 및 그 산출근거·납부기한과 납부장소를 명시하였고 증여세 과세표준과 세액의 계산명세서도 첨부한 사실이 인정되므로 절차상 하자가 없다는 원심을 지지하였다. 증여세결정결의서는 과세관청 내부자료여서 근거법령이 기재되지 않았더라도 불복에 지장을 주지 않는다고 보았다. -/
def «2000두406-3» : Facts := { date := 20010914, issued := some true, year := some true, item := some true, amount := some true, basis := some true, dueStated := some true, place := some true, special := some true, posture := some .revocation }

/-- 98두892-2 (선고 20011109). 연대납세의무자별 고지세액 명세서를 첨부한 납세고지는 원고들 각자가 납부할 세액을 개별적으로 특정하여 고지한 것으로 적법하고, 그 고지서를 개인별 납부에 곧바로 쓸 수 없다는 점은 징수절차상의 편의 문제일 뿐이라는 원심을 지지하였다. 원심 파기는 처분 존부와 상속재산 평가규정 위헌결정 때문이다. -/
def «98두892-2» : Facts := { date := 20011109, issued := some true, amount := some true, perPerson := some .attached, posture := some .revocation }

/-- 2000두6237-5 (선고 20020723). 자산합산대상가족별 자산소득의 내용 등 자산합산대상소득에 대한 기재가 누락된 납세고지서에 의한 과세처분은 주된 소득자에 대한 관계에서도 위법하고, 합산대상소득을 제외하고 다른 소득을 증액하여 계산한 세액이 처분 세액을 넘더라도 고지의 하자가 치유되지 않는다고 보았다. 주된 소득자에 대하여는 적법하다고 본 원심(원고 2 부분)을 파기환송하였다. -/
def «2000두6237-5» : Facts := { date := 20020723, issued := some true, special := some false, posture := some .revocation }

/-- 2000두3078-1 (선고 20021025). 납세고지서에 법인세와 농어촌특별세의 납부세액과 합계액만 적혔을 뿐 과세단위가 별개인 각 농어촌특별세의 과세표준, 과세단위별 산출세액과 합산내역이 기재되지 않았고, 세액산출근거란의 과세표준·산출세액·공제세액도 법인세와 특별부가세를 합산한 금액이어서 농어촌특별세의 과세표준 등 산출근거를 알 수 없으므로 농어촌특별세 부과처분이 위법하다는 원심을 지지하였다. -/
def «2000두3078-1» : Facts := { date := 20021025, issued := some true, amount := some true, basis := some false, base := some false, special := some false, separate := some false, posture := some .revocation }

/-- 2001두1543-2 (선고 20021113). 법인세와 특별부가세는 별개의 과세처분이므로 납세고지서에 세목과 과세표준·세율 등 세액산출근거를 별도로 기재하여야 하는데, 세액과 과세표준을 세목별 구분 없이 일괄 기재하고 세율도 기재하지 않은 납세고지는 위법하다고 보았다. 원고가 스스로 신고하면서 세율을 알고 있었다는 이유로 적법하다고 본 원심을 파기환송하였다. -/
def «2001두1543-2» : Facts := { date := 20021113, issued := some true, amount := some true, base := some true, rate := some false, separate := some false, posture := some .revocation }

/-- 2001두11014-1 (선고 20040127). 과세귀속연도, 납부할 총세액과 그 산출근거인 과세표준, 세율, 공제세액 등을 기재한 법정의 납세고지서에 의하여 부과·고지하였으므로 산출근거나 세액의 계산명세는 그 정도로 충분하고, 익금과 손금 등 세액산출의 실질적 근거나 경로, 경위, 근거법령을 기재하지 않았다고 하여 위법하지 않다는 원심을 지지하였다. -/
def «2001두11014-1» : Facts := { date := 20040127, issued := some true, year := some true, amount := some true, basis := some true, base := some true, rate := some true, posture := some .revocation }

/-- 2002두9971-1 (선고 20040213). 증액경정처분이 제척기간 도과 후에 이루어져 증액 부분만 무효인 이상 납세의무자는 당초 처분에 의하여 이미 확정된 부분의 위법 여부를 다시 다툴 수 없으므로, 당초 처분의 납세고지절차에 하자가 있다는 주장은 더 살펴볼 필요 없이 이유 없다는 원심을 지지하였다. 당초 처분에 관한 하자가 당연무효 사유라고 할 수도 없다고 하였다. 하자의 유무 자체는 판단하지 않 -/
def «2002두9971-1» : Facts := { date := 20040213, posture := some .prior }

/-- 2003두14116-1 (선고 20050113). 당초처분은 과세표준과 세율·세액 및 산출근거, 납부기한 등을 기재한 납세고지서로 적법하게 통지되었고, 감액경정결정 통지서에도 과세표준과 세율·세액 등이 기재되어 있으므로 '납세고지서'라는 제목의 서면이 아니더라도 통지가 적법하다는 원심을 지지하였다. 국세징수법 제10조 제2호(징수결정 즉시 발부)는 훈시규정이어서 2개월여 뒤 통지하였더라도 효력에 영향이 없 -/
def «2003두14116-1» : Facts := { date := 20020220, issued := some true, amount := some true, base := some true, rate := some true, posture := some .revocation }

/-- 2003두14604-2 (선고 20051007). 피고가 2001. 9. 14. 증액경정처분을 하면서 납세고지서에 납부기한을 납세고지일 이전의 날짜로서 당초 처분의 납부기한인 1999. 1. 31.로 기재한 것은 위법하므로 그 과세처분은 취소 대상이라는 원심을 지지하였다. -/
def «2003두14604-2» : Facts := { date := 20010914, dueDate := some 19990131, issued := some true, dueStated := some true, posture := some .revocation }

/-- 2005두5505-1 (선고 20051013). 납세고지서와 첨부된 납세의무승계통지, 상속인별납세의무내역통지서에는 세율 기재가 누락되어 있고, 세율이 적힌 양도소득세 결정결의서가 고지서 교부 당시 첨부되었다고 인정할 자료가 없으며 하자를 사전에 보완할 적법한 서면을 교부하였다고 인정할 자료도 없다고 보았다. 결정결의서를 첨부하여 교부하였다고 인정하여 적법하다고 본 원심을 채증법칙 위배로 파기환송하였다(대 -/
def «2005두5505-1» : Facts := { date := 20051013, issued := some true, amount := some true, rate := some false, priorGiven := some false, perPerson := some .attached, posture := some .revocation }

/-- 2004두13837-1 (선고 20060428). 납세고지서에는 상속인 전원이 납부할 총세액과 산출근거인 과세표준·세율·가산세·공제세액만 적혀 있고, 상속지분율이 적힌 결정결의서 부표가 첨부되었더라도 원고별로 나눈 세액이 기재되지 않은 이상 납세의무자별 부과세액이 특정되지 않아 납세고지가 위법하다고 보았다. 지분에 해당하는 금액은 고유 납세의무, 나머지는 연대납세의무라며 적법하다고 본 원심을 파기환송하였다 -/
def «2004두13837-1» : Facts := { date := 20060428, issued := some true, amount := some true, basis := some true, base := some true, rate := some true, perPerson := some .missing, posture := some .revocation }

/-- 2007두6632-2 (선고 20100128). 납부의무자는 학교법인인 원고이고, 성명란에 원고의 사업장인 호남대학교 다음에 원고 대표자인 이사장의 성명을 적었으며 부가가치세는 사업장마다 신고·납부하는 점 등에 비추어, 납세의무자에 관한 납세고지서의 형식적 기재사항의 하자가 처분이 위법하다고 볼 정도에 이르지 않았다는 원심을 지지하였다. -/
def «2007두6632-2» : Facts := { date := 20030314, issued := some true, identifiable := some true, posture := some .revocation }

/-- 2007두16493-1 (선고 20100624). 납세고지서에 총세액만 고지하고 연대납세의무자별 세액을 따로 고지하지 않았다가 같은 날 '상속세 과세표준과 세액의 계산명세서'와 상속인별 개별납부세액이 기재된 명단을 따로 통지한 납세고지는 원고들의 불복청구에 어떠한 장애도 되지 않았던 이상 하자가 있다고 보기 어렵다는 원심을 지지하였다. -/
def «2007두16493-1» : Facts := { date := 20100624, issued := some true, amount := some true, special := some true, perPerson := some .separate, posture := some .revocation }

/-- 2007두16493-2 (선고 20100624). 제1차 부과처분의 납세고지서는 납세의무자를 '원고 2 외 4'로만 표시하고 상속세 총액과 산출근거만 기재하였을 뿐 상속지분에 따른 납부세액과 계산명세서가 없었으나, 그 하자는 당연무효 사유가 아니고, 증액경정처분이 있으면 당초처분은 흡수·소멸하며 그 절차적 하자는 증액경정처분에 승계되지 않으므로 이를 들어 이 사건 부과처분의 취소를 구할 수 없다는 원심을  -/
def «2007두16493-2» : Facts := { date := 19930701, issued := some true, amount := some true, basis := some true, special := some false, perPerson := some .missing, posture := some .prior }

/-- 2008두5773-1 (선고 20101111). 납세고지서에 법정기재사항인 세율이 누락되고 근거 법령이 총괄적으로 기재되었으나, 세율은 기재된 과세표준과 세액을 비교하여 쉽게 알 수 있고 제1 부과처분 전에 보낸 과세예고통지서에 과세표준과 세율, 세액 등이 기재되어 있었으며 원고가 신고·납부·감면신청을 하여 산출근거와 근거 법령을 잘 알고 있었던 점 등을 종합하면 불복 여부 결정과 불복신청에 지장을 받지 -/
def «2008두5773-1» : Facts := { date := 20101111, issued := some true, amount := some true, base := some true, rate := some false, priorGiven := some true, priorComplete := some true, posture := some .revocation }

/-- 2010두12347-1 (선고 20121018). 납세고지서에 증여세 본세의 과세표준, 세율, 세액은 기재되어 있으나 과세표준과 세액의 산출근거는 기재되어 있지 않았다. 그러나 피고가 고지서 발부 전에 과세예고통지서 또는 세무조사결과통지서로 증여가액, 과세표준, 산출세액, 예상고지세액 등을 미리 고지하여 원고들이 불복 여부 결정과 불복신청에 지장을 받지 않았음이 명백하므로 하자가 보완·치유되었다는 원심을  -/
def «2010두12347-1» : Facts := { date := 20080501, accrual := some 20060503, issued := some true, amount := some true, basis := some false, base := some true, rate := some true, special := some false, priorGiven := some true, priorComplete := some true, posture := some .revocation }

/-- 2010두12347-2 (선고 20121018). 납세고지서에 각 가산세가 종류별로 구분되지 않은 채 합계액만 본세액과 별도로 기재되고 산출근거도 기재되지 않았으며 하자가 보완되거나 치유되었다고 볼 사정도 없으므로 가산세 부과처분은 위법하다고 보았다. 본세 과세표준이 기재되어 있고 세법에 가산세율과 산출방식이 규정되어 있어 쉽게 파악할 수 있다며 적법하다고 본 원심을 가산세 부분에 한하여 파기환송하였다(전 -/
def «2010두12347-2» : Facts := { date := 20080501, issued := some true, amount := some true, basis := some false, separate := some false, priorComplete := some false, posture := some .revocation }

/-- 2013두17305-1 (선고 20140116). 각 납세고지서의 세액산출근거란 또는 안내말씀란에 '과다환급', '물납 비상장주식 현금환급시 1주당 가액 적용 잘못' 등 초과환급금 반환을 청구하는 취지의 문구가 기재되어 있어 원고들이 국세환급금 결정 취소와 초과환급금 반환을 구하는 고지임을 충분히 알 수 있으므로 고지의 방식이 적법하다는 원심을 지지하였다. 국세기본법 제51조 제7항 같은 근거규정이나 초과 -/
def «2013두17305-1» : Facts := { date := 20140116, issued := some true, basis := some false, recovery := some true, recoveryClear := some true, posture := some .revocation }

theorem «98두19650-1_ok» : calibrated «98두19650-1» = unlawful := by decide
theorem «99두3089-1_ok» : calibrated «99두3089-1» = lawful := by decide
theorem «99두8039-2_ok» : calibrated «99두8039-2» = lawful := by decide
theorem «2000두7957-1_ok» : calibrated «2000두7957-1» = unlawful := by decide
theorem «2000두406-3_ok» : calibrated «2000두406-3» = lawful := by decide
theorem «98두892-2_ok» : calibrated «98두892-2» = lawful := by decide
theorem «2000두6237-5_ok» : calibrated «2000두6237-5» = unlawful := by decide
theorem «2000두3078-1_ok» : calibrated «2000두3078-1» = unlawful := by decide
theorem «2001두1543-2_ok» : calibrated «2001두1543-2» = unlawful := by decide
theorem «2001두11014-1_ok» : calibrated «2001두11014-1» = lawful := by decide
theorem «2002두9971-1_ok» : calibrated «2002두9971-1» = lawful := by decide
theorem «2003두14116-1_ok» : calibrated «2003두14116-1» = lawful := by decide
theorem «2003두14604-2_ok» : calibrated «2003두14604-2» = unlawful := by decide
theorem «2005두5505-1_ok» : calibrated «2005두5505-1» = unlawful := by decide
theorem «2004두13837-1_ok» : calibrated «2004두13837-1» = unlawful := by decide
theorem «2007두6632-2_ok» : calibrated «2007두6632-2» = lawful := by decide
theorem «2007두16493-1_ok» : calibrated «2007두16493-1» = lawful := by decide
theorem «2007두16493-2_ok» : calibrated «2007두16493-2» = lawful := by decide
theorem «2008두5773-1_ok» : calibrated «2008두5773-1» = lawful := by decide
theorem «2010두12347-1_ok» : calibrated «2010두12347-1» = lawful := by decide
theorem «2010두12347-2_ok» : calibrated «2010두12347-2» = unlawful := by decide
theorem «2013두17305-1_ok» : calibrated «2013두17305-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «98두19650-1_literal_fails» : literal «98두19650-1» ≠ unlawful := by decide
theorem «99두3089-1_literal» : literal «99두3089-1» = lawful := by decide
theorem «99두8039-2_literal» : literal «99두8039-2» = lawful := by decide
theorem «2000두7957-1_literal» : literal «2000두7957-1» = unlawful := by decide
theorem «2000두406-3_literal» : literal «2000두406-3» = lawful := by decide
theorem «98두892-2_literal» : literal «98두892-2» = lawful := by decide
theorem «2000두6237-5_literal_fails» : literal «2000두6237-5» ≠ unlawful := by decide
theorem «2000두3078-1_literal» : literal «2000두3078-1» = unlawful := by decide
theorem «2001두1543-2_literal» : literal «2001두1543-2» = unlawful := by decide
theorem «2001두11014-1_literal» : literal «2001두11014-1» = lawful := by decide
theorem «2002두9971-1_literal» : literal «2002두9971-1» = lawful := by decide
theorem «2003두14116-1_literal» : literal «2003두14116-1» = lawful := by decide
theorem «2003두14604-2_literal_fails» : literal «2003두14604-2» ≠ unlawful := by decide
theorem «2005두5505-1_literal» : literal «2005두5505-1» = unlawful := by decide
theorem «2004두13837-1_literal_fails» : literal «2004두13837-1» ≠ unlawful := by decide
theorem «2007두6632-2_literal» : literal «2007두6632-2» = lawful := by decide
theorem «2007두16493-1_literal» : literal «2007두16493-1» = lawful := by decide
theorem «2007두16493-2_literal» : literal «2007두16493-2» = lawful := by decide
theorem «2008두5773-1_literal_fails» : literal «2008두5773-1» ≠ lawful := by decide
theorem «2010두12347-1_literal_fails» : literal «2010두12347-1» ≠ lawful := by decide
theorem «2010두12347-2_literal» : literal «2010두12347-2» = unlawful := by decide
theorem «2013두17305-1_literal_fails» : literal «2013두17305-1» ≠ lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("98두19650-1", «98두19650-1», unlawful),
  ("99두3089-1", «99두3089-1», lawful),
  ("99두8039-2", «99두8039-2», lawful),
  ("2000두7957-1", «2000두7957-1», unlawful),
  ("2000두406-3", «2000두406-3», lawful),
  ("98두892-2", «98두892-2», lawful),
  ("2000두6237-5", «2000두6237-5», unlawful),
  ("2000두3078-1", «2000두3078-1», unlawful),
  ("2001두1543-2", «2001두1543-2», unlawful),
  ("2001두11014-1", «2001두11014-1», lawful),
  ("2002두9971-1", «2002두9971-1», lawful),
  ("2003두14116-1", «2003두14116-1», lawful),
  ("2003두14604-2", «2003두14604-2», unlawful),
  ("2005두5505-1", «2005두5505-1», unlawful),
  ("2004두13837-1", «2004두13837-1», unlawful),
  ("2007두6632-2", «2007두6632-2», lawful),
  ("2007두16493-1", «2007두16493-1», lawful),
  ("2007두16493-2", «2007두16493-2», lawful),
  ("2008두5773-1", «2008두5773-1», lawful),
  ("2010두12347-1", «2010두12347-1», lawful),
  ("2010두12347-2", «2010두12347-2», unlawful),
  ("2013두17305-1", «2013두17305-1», lawful)
]

end VJK.NTS.Notice.Calibration

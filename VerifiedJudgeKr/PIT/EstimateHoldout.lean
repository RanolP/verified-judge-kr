import VerifiedJudgeKr.PIT.Estimate

/-!
# 추계과세 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/pit80/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.Estimate.Holdout

open Verdict

/-- 78누222-2 (선고 19790410). 원심은 영업세 과세표준이 동업자권형으로 추계되었더라도 실제 손금(차입금 이자)이 그 추계액을 초과하면 소득이 없어 법인세를 부과할 수 없다고 하여 처분을 위법하다고 하였다. 대법원은 영업세 과세표준을 동업자권형 등으로 결정한 경우 법인세 과세표준도 시행령 제93조 제2항(영업세 과세표준에 소득표준율을 곱하고 대표자 급료를 공제)에 따라 추계결정하도록 되어  -/
def «78누222-2» : Facts := { date := some 19741231, tax := some .corporate, byEstimate := some true, booksMissing := some true, method := some .revenueStatutory }

/-- 79누408-1 (선고 19800311). 피고는 원고의 1977년도 종합소득세 자진신고가 무기장·증빙서류 불비로 정당하지 않다는 이유로 총수입금액을 700만 원으로 추계결정하였다. 원심은 제시된 증빙의 부당성을 지적하고 새 자료를 제시받아 실지조사를 한 뒤에도 결정할 수 없을 때 비로소 추계할 수 있는데 피고가 아무런 자료조사 없이 막연한 이유만으로 추계하였으므로 위법하다고 판단하였고, 대법원은  -/
def «79누408-1» : Facts := { date := some 19771231, tax := some .income, byEstimate := some true, supplementTried := some false }

/-- 80누29-1 (선고 19800722). 원고는 임대계약서 10통만 제출하였고 피고는 장부가 없는 때에 해당한다고 보아 동일 업종 다른 사업자와 권형하는 방법으로 부동산임대소득을 추계하였다. 원심은 허위로 볼 수 없는 임대계약서의 보증금·임료를 기초로 총수입금액을 산출하였어야 하는데 동업자권형을 택한 것은 추계방법의 선택을 그르친 위법이라고 하였고, 대법원은 시행령 제169조 제2항상 실지조사된  -/
def «80누29-1» : Facts := { date := some 19771231, tax := some .income, byEstimate := some true, booksMissing := some true, perStatute := some false, method := some .peer }

/-- 82누39-1 (선고 19820928). 원고는 총수입금액 69,524,454원에 기본율 11%를 적용하여 신고·납부하였고, 피고는 수입금액은 그대로 인정하되 위장소득자에 대한 높은 율 22%를 적용하여 추가 부과하였다. 원심은 차등율 규정이 무효라고 하였으나 대법원은 그 부분은 법령해석을 잘못한 것이라고 하면서도, 위장소득 사실만으로 소득실액이 표준 소득수준의 배액이라고 추계하는 것이 합리적·타 -/
def «82누39-1» : Facts := { date := some 19781231, tax := some .income, byEstimate := some true, mixed := some false, perStatute := some true, reasonable := some false, method := some .standardRate, curRevenue := some 69524454 }

/-- 81누244-1 (선고 19830208). 피고는 손금 인정에 필요한 지출장부·증빙서류의 중요부분이 미비되어 실지조사결정을 할 수 없다는 이유로 추계하면서, 사업수익금액은 신고대로 30,297,325원으로 인정하고 3년간 계속 추계결정을 받은 실사기피자라 하여 높은 율 46.5%를 적용한 뒤 대표자 급료 400만 원을 공제하였다. 원심은 원고가 높은 율 적용대상자에 해당하므로 적법하다고 하였으나,  -/
def «81누244-1» : Facts := { date := some 19781231, tax := some .corporate, byEstimate := some true, booksMissing := some true, mixed := some false, perStatute := some true, reasonable := some false, method := some .standardRate, curRevenue := some 30297325 }

/-- 83누71-1 (선고 19830510). 원심은 원고와 대비한 동업자의 소득금액이 실지조사에 의하여 제대로 산정되었다거나 그 밖에 합리적이고 타당성 있는 근거에 의하여 산정되었다는 주장·입증이 없으므로 동업자권형의 방법으로 과세소득을 추계한 것은 합리성과 타당성을 결여하여 위법하다고 판단하였고, 대법원은 이를 정당하다고 하였다. 귀속 연도, 추계 사유, 장부 유무는 판결문에 나오지 않는다. -/
def «83누71-1» : Facts := { tax := some .income, byEstimate := some true, reasonable := some false, method := some .peer }

/-- 82누471-2 (선고 19830614). 원고는 추계사유가 없는데도 원심이 심리 없이 총수입금액에 소득표준율을 적용하여 과세표준과 세액을 산출할 것이라고 한 것이 위법하다고 주장하였다. 대법원은 원고가 매출누락이 없다는 점만 다투다가 원심 변론에서 추계결정한 점은 다투지 않는다고 하여 추계사유가 있음을 스스로 자인하였으므로 추계조사방법으로 결정할 것이라고 한 원심은 결과적으로 정당하다고 하였다.  -/
def «82누471-2» : Facts := { date := some 19771231, tax := some .corporate, byEstimate := some true, method := some .standardRate }

/-- 83누444-1 (선고 19831122). 피고는 부가가치세 확정신고에 터잡아 총수입금액을 조사 확정한 뒤 비용 실액 파악이 불가능하다며 소득표준율로 소득금액을 추계하였고, 원심은 신고서류 사이의 기재 불일치 5가지를 들어 실사가 불가능하다며 적법하다고 하였다. 대법원은 일부 모순·불일치만으로 과세자료 전부의 신뢰성을 부인하고 실액조사가 불가능하다고 단정할 수 없고, 신빙성 있는 자료를 가려낼 수  -/
def «83누444-1» : Facts := { date := some 19781231, tax := some .income, byEstimate := some true, booksMissing := some false, mixed := some false, method := some .standardRate }

/-- 83누502-1 (선고 19840124). 원고는 현금출납부, 수금장, 경비장 등을 구비하였다고 주장하였다. 대법원은 임대차보증금 255,500,000원으로 어떤 수입·소득이 있었는지 계산할 장부와 증빙서류가 없는 이상 총수입금액 계산에 필요한 장부와 증빙서류의 중요한 부분이 미비인 때에 해당하여 총수입금액은 추계조사결정할 수밖에 없고, 보증금에 의한 수입금액을 소득세법 제29조에 따라 정기예금 이 -/
def «83누502-1» : Facts := { date := some 19791231, tax := some .income, byEstimate := some true, booksMissing := some true }

/-- 81누48-2 (선고 19840410). 피고는 복식부기의무자인 원고가 수입금액은 실지조사결정 받았으나 소득금액을 계산할 장부와 증빙서류를 기장·비치하지 않아 추계받는 경우라는 이유만으로 높은 율(기본율의 150%)을 적용하였다. 대법원은 수입금액을 실지조사 받은 경우 높은 율을 적용할 수 없다는 원심 판시는 근거가 없다고 하면서도, 높은 율이 소득실액을 반영한 것이라거나 그에 의한 추계방법이 합 -/
def «81누48-2» : Facts := { tax := some .income, byEstimate := some true, booksMissing := some true, mixed := some false, reasonable := some false, method := some .standardRate }

/-- 84누686-1 (선고 19851008). 피고는 원고가 장부를 비치·기장하지 않았다 하여 건축사협회에 납부한 협회비를 기준으로 역산해 총수입금액을 산출했다. 원심은 소득이 설계수입으로 사안이 간단해 원고가 제시한 설계비대장·금전출납부와 증언으로 쉽게 총수입금액을 계산할 수 있어 추계조사결정을 할 명백한 객관적 사유가 없다고 보아 처분을 위법하다고 했고, 대법원은 이를 정당하다고 했다. 귀속 연도는 -/
def «84누686-1» : Facts := { tax := some .income, byEstimate := some true, booksMissing := some true, otherEvidence := some true }

/-- 84누788-1 (선고 19851022). 원고는 금전출납부와 설계대장만 기장하고 과세표준 계산에 필요한 장부는 비치·기장하지 않았다. 그러나 피고가 제시자료의 부당성을 지적하고 새 자료 제시를 요구했다는 주장·입증이 없고, 수입이 건축설계 보수뿐이라 설계비대장과 금전출납부로 총수입금액을 쉽게 산출할 수 있다는 원심 인정을 대법원이 수긍했다. 추계조사결정은 요건을 갖추지 못해 위법하다고 한 원심을  -/
def «84누788-1» : Facts := { date := some 19811231, tax := some .income, byEstimate := some true, booksMissing := some true, otherEvidence := some true, supplementTried := some false }

/-- 83누400-1 (선고 19851126). 원고는 보증금에 의한 수입·소득 계산에 필요한 장부와 증빙서류를 갖추지 않았고, 금전출납부 등을 갖추었더라도 일부 임차인의 보증금과 임료 기장이 누락되고 보증금을 즉시 인출·사용한 것으로 적혀 있으면서 인출 명세도 없었다. 대법원은 이는 총수입금액 계산에 필요한 장부와 증빙서류가 없거나 중요한 부분이 미비 또는 허위인 때에 해당해 추계조사결정할 수밖에 없다 -/
def «83누400-1» : Facts := { date := some 19781231, tax := some .income, booksMissing := some true, otherEvidence := some false }

/-- 84누49-1 (선고 19851210). 법인이 1976 사업연도의 총계정원장 등 장부를 작성·비치하고 있었는데도 관할 세무서장이 실지조사하지 않고 소득금액을 추계조사결정했고, 피고는 그 소득금액을 대표자인 원고의 상여로 인정해 과세했다. 대법원은 추계조사결정의 필요성에 관한 입증책임은 과세관청에 있는데 기록상 그 필요성을 인정할 자료가 없다고 하여, 추계 요건이 결여되어 위법하다고 한 원심을 지 -/
def «84누49-1» : Facts := { date := some 19761231, tax := some .corporate, byEstimate := some true, booksMissing := some false }

/-- 84누216-3 (선고 19860325). 원고회사는 총계정원장 등 법인세법 소정의 장부와 증빙서류를 비치·기장했고 결정 전에 피고 요청에 따라 모두 제출했으며, 그 장부·증빙이 미비 또는 허위라는 주장·입증이 없었다. 그런데도 피고는 사업소득을 소득표준율로 추계결정했고 단일 과세대상에 추계조사와 실지조사를 혼합해 과세표준을 결정했다. 대법원은 추계 요건을 갖추지 못했고 혼합도 허용되지 않는다고 하 -/
def «84누216-3» : Facts := { date := some 19800630, tax := some .corporate, byEstimate := some true, booksMissing := some false, mixed := some true, method := some .standardRate }

/-- 86누364-1 (선고 19860722). 원고는 1983.9.20 아파트 당첨권을 프레미엄 100만원에 양도했는데, 피고는 전산정보를 근거로 프레미엄 가액을 1,800만원으로 추계했다. 원심은 그 전산정보는 조사주체나 작성 경위가 밝혀져 있지 않아 신빙성이 없고 1984.6.21 기준 자료여서 합리성과 타당성이 없는 부당한 추계방법이라고 보았고, 대법원은 이를 정당하다고 했다. 세목은 양도소득세( -/
def «86누364-1» : Facts := { date := some 19831231, tax := some .income, byEstimate := some true, reasonable := some false }

/-- 86누721-1 (선고 19870310). 원고는 일기장의무자로서 총계정원장, 금전출납부, 보조장, 진료기록부, 세금계산서, 전표 등을 비치·기장했고 그 일부가 미비 또는 허위라고 볼 증거가 없으며, 피고가 제시 서류의 부당성을 지적하고 새 자료를 요구하는 등 실지조사 노력을 한 흔적도 없었다. 또 비교 대상으로 든 인근 두 의원의 수입금액과 권형을 이룬다고 볼 자료가 없어 동업자권형 방식도 합리성 -/
def «86누721-1» : Facts := { date := some 19821231, tax := some .income, byEstimate := some true, booksMissing := some false, supplementTried := some false, reasonable := some false, method := some .revenueStatutory }

/-- 86누663-2 (선고 19870623). 원심은 원고 법인이 제출한 장부와 증빙서류로 실지조사에 의한 세액 산출이 가능한 이상 소득표준율로 추계과세한 처분은 위법하다고 보고 실지조사방법으로 각 사업연도 세액을 산출했다. 대법원은 이를 정당하다고 하고, 실지조사에 의한 결과가 추계과세보다 납세자에게 불리하다고 하여 결론이 달라지지 않는다고 하며 원고의 상고를 기각했다. -/
def «86누663-2» : Facts := { date := some 19811231, tax := some .corporate, byEstimate := some true, booksMissing := some false, otherEvidence := some true, method := some .standardRate }

/-- 85누1004-2 (선고 19871013). 원심은 운송수입누락분을 포함한 각 사업연도 소득의 과세표준과 세액을 원고가 비치한 장부와 기타 증빙서류로 실지조사할 수 있는 경우라고 확정했다. 대법원은 누락수입에 대응하는 손금은 별도 지출이 장부·증빙으로 밝혀지는 등 특단의 사정이 없는 한 총손금에 포함된 것으로 보아야 하고 그 부분만 추계로 따로 결정할 수 없다고 하여, 추계로라도 손금을 결정해야 한다 -/
def «85누1004-2» : Facts := { date := some 19811231, tax := some .corporate, byEstimate := some false, otherEvidence := some true, expenseOnly := some true }

/-- 87누537-1 (선고 19881011). 원심은 상품수불부 미기록, 수입금액 327,099,603원 기장 누락, 가지급금·차입금 장부의 내용 없는 기재를 들어 장부·증빙의 중요부분이 미비 또는 허위인 때에 해당한다고 보아 추계과세를 적법하다고 했다. 대법원은 원고가 세법상 제반 장부와 증빙서류를 비치·기장해 직전 3년간 실지조사결정을 받아 왔고 피고가 그 장부로 총매출액을 산출해 냈으므로, 그 장 -/
def «87누537-1» : Facts := { date := some 19831231, tax := some .income, byEstimate := some true, booksMissing := some false, supplementTried := some false }

/-- 90누4655-1 (선고 19901226). 원고는 소득세법 제184조가 정하는 장부를 비치·기장하지 않았으나 아파트 전부에 대해 분양계약서, 전세계약서, 공과금영수증을 빠짐없이 갖고 있었고 이들로 과세표준이 되는 소득을 계산할 수 있었다. 대법원은 그런데도 추계조사방법으로 결정한 것은 위법하다고 한 원심을 지지했고, 현금출납장이 소급 작성되어 내용이 다소 사실과 맞지 않더라도 결론이 달라지지 않는다 -/
def «90누4655-1» : Facts := { tax := some .income, byEstimate := some true, booksMissing := some true, otherEvidence := some true }

/-- 92누1353-2 (선고 19920914). 피고는 1986.12.~1987.3.은 금전출납부 등으로 실지조사하고 1987.4.~6.은 같은 명동에 있고 면적·종업원수·탁자수가 같은 다른 다방의 매출신고액을 원고 수입으로 추계했으며, 원심은 장부·증빙이 없는 기간은 추계할 수밖에 없고 그 추계가 불합리하지 않다고 했다. 대법원은 비교 사업장이 상당한 거리를 두고 떨어져 있고 중심대로변과 골목이라는 차 -/
def «92누1353-2» : Facts := { date := some 19871231, tax := some .income, byEstimate := some true, booksMissing := some true, mixed := some true, reasonable := some false, method := some .revenueStatutory }

/-- 95누2777-1 (선고 19951208). 원심은 장부와 증빙서류가 제3자에 의해 버려져 멸실되었고 원고에게 귀책사유가 없으므로 추계사유에 해당하지 않는다고 했다. 대법원은 그런 경위로 멸실되었더라도 실지조사결정 등을 할 수 없는 이상 추계사유에 해당하고, 멸실 원인이 불가항력인지에 따라 추계 방법(소득표준율 또는 동업자권형)만 달라질 뿐이라고 하여 원심을 파기환송했다. 파기환송이므로 처분의 최종  -/
def «95누2777-1» : Facts := { tax := some .income, byEstimate := some true, booksMissing := some true }

/-- 97누10192-2 (선고 19971024). 피고들은 장부나 증빙 제출을 요구하지 않고 추계사유에 해당한다고 보아 매도대금에서 건물분 부가가치세를 뺀 금액에 소득표준율을 곱해 과세했다. 대법원은 자료 제시를 요구하지 않고 곧바로 추계한 것은 잘못이나, 원고들이 소송에서 낸 건축비 자료(비망록과 일부 영수증)만으로는 지출내역을 합리적으로 따질 수 없고 보완 자료도 없으며 건축비용이 복잡해 다른 증빙으로 -/
def «97누10192-2» : Facts := { date := some 19901231, tax := some .income, byEstimate := some true, booksMissing := some true, otherEvidence := some false, supplementTried := some false, clearlyFutile := some true, mixed := some false, perStatute := some true, reasonable := some true, method := some .standardRate }

/-- 96누14418-2 (선고 19971128). 피고는 실지조사로 수입금액누락분을 밝혀낸 뒤 그에 대응하는 필요경비도 실지조사로 인정해 과세했다. 대법원은 실지조사결정이 불가능하다고 할 수 없으므로 소득을 추계조사결정할 수 없고, 인정되지 않은 필요경비는 납세의무자가 주장·입증해야 하며 그 공제를 위해 추계할 수는 없다고 한 원심을 지지했다. 당초 신고 수입금액 비율이 56.8%·67.1%에 불과하다거나 -/
def «96누14418-2» : Facts := { date := some 19911231, tax := some .income, byEstimate := some false, otherEvidence := some true, expenseOnly := some true }

theorem «78누222-2_ok» : calibrated «78누222-2» = lawful := by decide
theorem «79누408-1_fail» : calibrated «79누408-1» ≠ unlawful := by decide
theorem «80누29-1_ok» : calibrated «80누29-1» = unlawful := by decide
theorem «82누39-1_ok» : calibrated «82누39-1» = unlawful := by decide
theorem «81누244-1_ok» : calibrated «81누244-1» = unlawful := by decide
theorem «83누71-1_ok» : calibrated «83누71-1» = unlawful := by decide
theorem «82누471-2_ok» : calibrated «82누471-2» = lawful := by decide
theorem «83누444-1_ok» : calibrated «83누444-1» = unlawful := by decide
theorem «83누502-1_ok» : calibrated «83누502-1» = lawful := by decide
theorem «81누48-2_ok» : calibrated «81누48-2» = unlawful := by decide
theorem «84누686-1_ok» : calibrated «84누686-1» = unlawful := by decide
theorem «84누788-1_ok» : calibrated «84누788-1» = unlawful := by decide
theorem «83누400-1_ok» : calibrated «83누400-1» = lawful := by decide
theorem «84누49-1_ok» : calibrated «84누49-1» = unlawful := by decide
theorem «84누216-3_ok» : calibrated «84누216-3» = unlawful := by decide
theorem «86누364-1_ok» : calibrated «86누364-1» = unlawful := by decide
theorem «86누721-1_ok» : calibrated «86누721-1» = unlawful := by decide
theorem «86누663-2_ok» : calibrated «86누663-2» = unlawful := by decide
theorem «85누1004-2_ok» : calibrated «85누1004-2» = lawful := by decide
theorem «87누537-1_ok» : calibrated «87누537-1» = unlawful := by decide
theorem «90누4655-1_ok» : calibrated «90누4655-1» = unlawful := by decide
theorem «92누1353-2_ok» : calibrated «92누1353-2» = unlawful := by decide
theorem «95누2777-1_ok» : calibrated «95누2777-1» = lawful := by decide
theorem «97누10192-2_ok» : calibrated «97누10192-2» = lawful := by decide
theorem «96누14418-2_ok» : calibrated «96누14418-2» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «78누222-2_literal» : literal «78누222-2» = lawful := by decide
theorem «79누408-1_literal_fails» : literal «79누408-1» ≠ unlawful := by decide
theorem «80누29-1_literal» : literal «80누29-1» = unlawful := by decide
theorem «82누39-1_literal_fails» : literal «82누39-1» ≠ unlawful := by decide
theorem «81누244-1_literal_fails» : literal «81누244-1» ≠ unlawful := by decide
theorem «83누71-1_literal_fails» : literal «83누71-1» ≠ unlawful := by decide
theorem «82누471-2_literal» : literal «82누471-2» = lawful := by decide
theorem «83누444-1_literal» : literal «83누444-1» = unlawful := by decide
theorem «83누502-1_literal» : literal «83누502-1» = lawful := by decide
theorem «81누48-2_literal_fails» : literal «81누48-2» ≠ unlawful := by decide
theorem «84누686-1_literal_fails» : literal «84누686-1» ≠ unlawful := by decide
theorem «84누788-1_literal_fails» : literal «84누788-1» ≠ unlawful := by decide
theorem «83누400-1_literal» : literal «83누400-1» = lawful := by decide
theorem «84누49-1_literal» : literal «84누49-1» = unlawful := by decide
theorem «84누216-3_literal» : literal «84누216-3» = unlawful := by decide
theorem «86누364-1_literal_fails» : literal «86누364-1» ≠ unlawful := by decide
theorem «86누721-1_literal» : literal «86누721-1» = unlawful := by decide
theorem «86누663-2_literal» : literal «86누663-2» = unlawful := by decide
theorem «85누1004-2_literal» : literal «85누1004-2» = lawful := by decide
theorem «87누537-1_literal» : literal «87누537-1» = unlawful := by decide
theorem «90누4655-1_literal_fails» : literal «90누4655-1» ≠ unlawful := by decide
theorem «92누1353-2_literal_fails» : literal «92누1353-2» ≠ unlawful := by decide
theorem «95누2777-1_literal» : literal «95누2777-1» = lawful := by decide
theorem «97누10192-2_literal» : literal «97누10192-2» = lawful := by decide
theorem «96누14418-2_literal» : literal «96누14418-2» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("78누222-2", «78누222-2», lawful),
  ("79누408-1", «79누408-1», unlawful),
  ("80누29-1", «80누29-1», unlawful),
  ("82누39-1", «82누39-1», unlawful),
  ("81누244-1", «81누244-1», unlawful),
  ("83누71-1", «83누71-1», unlawful),
  ("82누471-2", «82누471-2», lawful),
  ("83누444-1", «83누444-1», unlawful),
  ("83누502-1", «83누502-1», lawful),
  ("81누48-2", «81누48-2», unlawful),
  ("84누686-1", «84누686-1», unlawful),
  ("84누788-1", «84누788-1», unlawful),
  ("83누400-1", «83누400-1», lawful),
  ("84누49-1", «84누49-1», unlawful),
  ("84누216-3", «84누216-3», unlawful),
  ("86누364-1", «86누364-1», unlawful),
  ("86누721-1", «86누721-1», unlawful),
  ("86누663-2", «86누663-2», unlawful),
  ("85누1004-2", «85누1004-2», lawful),
  ("87누537-1", «87누537-1», unlawful),
  ("90누4655-1", «90누4655-1», unlawful),
  ("92누1353-2", «92누1353-2», unlawful),
  ("95누2777-1", «95누2777-1», lawful),
  ("97누10192-2", «97누10192-2», lawful),
  ("96누14418-2", «96누14418-2», lawful)
]

end VJK.PIT.Estimate.Holdout

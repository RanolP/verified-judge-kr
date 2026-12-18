import VerifiedJudgeKr.CIT.Timing

/-!
# 손익 귀속시기 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/cit40/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.CIT.Timing.Holdout

open Verdict

/-- 71누165-1 (선고 19720118). 원심은 제17조 제3항 신설 전에는 손익 귀속연도를 대금청산일 또는 소유권이전등기일을 기준으로 정하여야 한다고 보았다. 대법원은 그렇게 해석할 법적 근거가 없고 구 법인세법시행규칙 제6조의3 제2항·제3항과 구 법인세법 제26조를 종합하여 귀속연도를 정하여야 한다며 법령해석 잘못을 이유로 파기환송하였다. 과세관청 귀속의 적법 여부는 환송심에서 다시 판단된다 -/
def «71누165-1» : Facts := { date := 19720118, claimedYear := false, item := some .realEstate }

/-- 82누114-3 (선고 19821012). 원고는 1979.1.4.~1.8. 나머지 대금 3,637,421원을 수령하고 물품을 인도하였으므로 판매손익 귀속연도는 인도일이 속하는 1979 사업연도이다. 세금계산서를 1978년에 발행하였다고 달리 볼 수 없다며 이를 1978년 귀속으로 본 피고 주장을 배척한 원심을 유지하였다. -/
def «82누114-3» : Facts := { date := 19781231, claimedYear := false, item := some .saleGoods, fixed := some false, statutory := some false, laterEvent := some false }

/-- 81누347-1 (선고 19830308). 원고는 제품 종류·수량을 특정하지 않은 채 거래증거금 명목으로 약속어음을 받았을 뿐이고 출하요구가 있어야 비로소 제품이 특정되므로, 1977 사업연도 말 기말재고는 인도할 수 있는 상태에 있지 않다. 이를 1977 사업연도 판매로 본 과세가 위법하다는 원심을 유지하고 피고 상고를 기각하였다. -/
def «81누347-1» : Facts := { date := 19780331, claimedYear := false, item := some .saleGoods, fixed := some false, statutory := some false }

/-- 83누11-1 (선고 19840424). 제91기(1974) 사업연도에 익금으로 신고되어 유보처분된 채 이월된 경비액은 제100기(1979) 사업연도에 속하게 될 손금이 아니므로 피고의 손금부인은 적법하다. 이를 정당하다고 한 원심을 유지하였고, 그 익금·손금이 확정된 날이 속하는 사업연도의 소득을 경정할 문제라고 덧붙였다. -/
def «83누11-1» : Facts := { date := 19791231, claimedYear := true, item := some .expense, fixed := some false }

/-- 83누124-1 (선고 19841023). 부당이득환수금 중 100,479,657원은 1972~1974년 출판업 수익으로서 사외유출되어 익금에 가산되지 않았을 뿐이므로 그 각 사업연도의 소득이다. 1975년에 환수되었더라도 시행령 제12조 제1항 제8호의 환수금이 되는 것은 아니어서 1975 사업연도 소득에 포함한 과세는 위법하다는 원심을 유지하였다. -/
def «83누124-1» : Facts := { date := 19751231, claimedYear := false, item := some .other, fixed := some false, laterEvent := some true }

/-- 84누512-1 (선고 19841211). 원고는 1981년 계약금을 받고 중도금·잔금 지급을 위한 당좌수표를 받았으나 결제되지 않았고, 1982.1.12. 비로소 중도금 3억 원을 받았다. 계약금 외 대금 일부를 영수한 날은 1982.1.12.이므로 양도차익은 1982 사업연도에 귀속되고, 이를 1981 사업연도 귀속으로 본 부과처분은 위법하다는 원심을 유지하였다. -/
def «84누512-1» : Facts := { date := 19811231, claimedYear := false, item := some .realEstate, fixed := some false, statutory := some false }

/-- 82누427-1 (선고 19850423). 원심은 납세자가 결산·신고에서 미상계 가지급금을 손금처리하겠다는 의사를 표시한 때 손금이 확정된다며 210,913,923원을 1979 사업연도 손금으로 인정하였다. 대법원은 관세를 환급받지 못한 사정이 생겨 관세납부가 종국적으로 확정된 사업연도별로 손금처리하여야 하고, 납세자의 의사에 따라 귀속연도를 달리할 수 없다며 원심을 파기환송하였다(손금부인 쪽 방향 -/
def «82누427-1» : Facts := { date := 19791231, claimedYear := true, item := some .expense, fixed := some false, accounting := some false }

/-- 84누217-2 (선고 19850611). 원고가 실제로 이자를 원금 변제 시에 받았더라도 부당행위계산 부인에 따라 이를 부인하는 이상 귀속사업연도는 정상적인 이자지급방법에 따라 이자를 받아야 할 때를 기준으로 하는 것이 권리확정주의에 맞는다. 이에 따라 1980 사업연도 손해액을 익금산입한 처분을 정당하다고 본 원심을 유지하였다. -/
def «84누217-2» : Facts := { date := 19801231, claimedYear := false, item := some .interest, fixed := some true }

/-- 86누30-1 (선고 19860325). 임대료는 원칙적으로 계약조건에 따라 사용기간 해당 사업연도의 익금이지만, 사실상 그 해에 수익할 수 없게 하는 명백한 사유가 있으면 실제로 수입이 확정되는 사업연도의 수익으로 계산하여야 한다. 소유권 분쟁으로 임차인들이 1979년 이후 소송종결(1983.9.13.)까지 임대료 지급을 거절하였으므로 그 기간의 임대료를 각 기간의 소득으로 볼 수 없다는 원심을 -/
def «86누30-1» : Facts := { date := 19860325, claimedYear := false, item := some .rent, fixed := some false, statutory := some true, laterEvent := some true }

/-- 84누277-1 (선고 19870414). 산업금융채권은 발행일부터 3년 후 일시상환되고 만기 전 상환청구가 불가능하므로, 1979 사업연도 해당 경과이자를 안분계산할 수 있더라도 1981~1982년 만기에 가서야 받을 수 있는 것이어서 1979 사업연도 소득으로 볼 수 없다. 이를 위법하다고 한 원심을 유지하였다. -/
def «84누277-1» : Facts := { date := 19791231, claimedYear := false, item := some .interest, fixed := some false, statutory := some false }

/-- 87누465-1 (선고 19880927). 원심은 경락(1982.5.29.) 또는 결손처분(1982.11.) 시 대손상태가 발생하였으므로 1982.7.1.~1983.6.30. 사업연도 손금이라며 손금부인을 유지하였다. 대법원은 위 채권은 법적으로 소멸하지 않고 사실상 회수불능이 된 것에 불과하므로 원고가 손금경리한 사업연도의 손금으로 산입되어야 한다며 원고 패소 부분을 파기환송하였다. -/
def «87누465-1» : Facts := { date := 19840630, claimedYear := true, item := some .loss, accounting := some true, laterEvent := some false }

/-- 88누3710-2 (선고 19890214). 군부대시설 공사비 292,440,000원은 1·2차분 콘도 건설부지 확보를 위한 비용으로서 일시에 손금처리할 것이 아니라 콘도 공사원가에 포함하여 실분양구좌수·면적 비율에 따라 각 매출연도에 안분하여야 한다. 이에 따라 손금을 계산한 원심을 정당하다고 하여 원고 상고를 배척하였다. -/
def «88누3710-2» : Facts := { date := 19890214, claimedYear := true, item := some .expense, statutory := some false }

/-- 87누880-4 (선고 19890328). 수수료 50%는 계약보증금 수령 시 지급하고 매매계약이 해제되어도 반환하지 않으므로, 원고는 계약금 외 대금을 받지 않더라도 그 지급의무를 확정적으로 부담한다. 따라서 제17조 제6항의 '회수할 양도금액에 대응하는 비용'이 아니어서 선급비용으로 손금부인할 수 없다는 원심을 유지하였다. -/
def «87누880-4» : Facts := { date := 19890328, claimedYear := true, item := some .expense, fixed := some true }

/-- 88누8272-1 (선고 19890627). 위 규정은 대금청산과 소유권이전등기 중 먼저 이행된 날을 뜻하고 납세자가 택일할 수 있는 날을 뜻하지 않는다. 같은 취지로 과세처분을 유지한 원심을 정당하다고 하여 원고 상고를 기각하였다. -/
def «88누8272-1» : Facts := { date := 19890627, claimedYear := false, item := some .realEstate, statutory := some true }

/-- 88누3680-1 (선고 19890808). 계약금이 수령되면 나머지 매각대금 수령과 관계없이 수수료 지급의무가 생기므로 위 수수료는 제17조 제6항의 선급비용이 아니다. 같은 취지의 원심을 유지하고 피고 상고를 기각하였다. -/
def «88누3680-1» : Facts := { date := 19890808, claimedYear := true, item := some .expense, fixed := some true }

/-- 88누3680-2 (선고 19890808). 신문공고료는 신문사와의 약정에 따라 공고 시 지급의무가 확정되어 부동산 매각 여부와 관계없이 확정적으로 부담하므로 선급비용이 아니다. 손금부인이 위법하다는 원심을 유지하였다. -/
def «88누3680-2» : Facts := { date := 19890808, claimedYear := true, item := some .expense, fixed := some true }

/-- 88누4386-1 (선고 19890808). 대금의 80%는 공장실험완료증명서·선적서류 제출 시, 20%는 수령증명서와 교환하여 지급하는 조건은 시행령 제36조 제2항의 3회 이상 분할 수입이나 2년 이상 부불기간에 해당하지 않아 연불조건 계약이 아니고 제17조 제8항의 장기도급계약이다. 이를 전제로 1981 사업연도 과소신고분을 과세한 처분을 유지한 원심을 정당하다고 하였다(부불방법 정의에 관한 원 -/
def «88누4386-1» : Facts := { date := 19811231, claimedYear := false, item := some .service, statutory := some true }

/-- 89누2097-1 (선고 19890912). 환송판결(87누465)의 견해에 따라 법적으로 소멸하지 않은 채권은 법인이 회수불능으로 대손처리(결산조정)한 사업연도의 손금이라고 본 원심은 옳다. 권리의무확정주의 위반이나 과세불공평 주장은 이유 없다며 피고 상고를 기각하였다. -/
def «89누2097-1» : Facts := { date := 19840630, claimedYear := true, item := some .loss, accounting := some true }

/-- 88누6412-2 (선고 19891114). 1982.3.31. 사업연도 말 당시 상여금은 4.15. 임금인상에 따라 정해질 것이어서 경과일수분은 물론 전체 금액도 확정되지 않았고, 종전 관행은 지급일이 속하는 사업연도에 일괄 손금처리하는 것이었다. 사업연도 변경에 따른 1회적 처리이고 1981년분 16일치를 1982 사업연도 손금으로 계상하는 것도 허용되지 않으므로 손금부인이 정당하다는 원심을 유지 -/
def «88누6412-2» : Facts := { date := 19820331, claimedYear := true, item := some .expense, fixed := some false, accounting := some false }

/-- 88누7255-1 (선고 19891222). 원심은 고가매입이라면 주식 인수 사업연도에 손금부인해야 하므로 처분이 달라진다며 피고 주장을 배척하였다. 대법원은 투자자산 손익은 양도·대금청산 사업연도에 귀속되고, 고가매입 초과액도 매입연도에는 익금산입·손금산입(유보)으로 과세표준 증감이 없다가 양도연도에 익금산입되므로 귀속사업연도가 달라지지 않아 주장변경이 허용된다며 파기환송하였다(과세관청 귀속연도 지 -/
def «88누7255-1» : Facts := { date := 19891222, claimedYear := false, item := some .realEstate, statutory := some true }

/-- 85누811-2 (선고 19891226). 종업원에게 납부의무가 없는 근로소득세를 대납했더라도 당연히 1981 사업연도 손금이 되는 것은 아니다. 과세관청이 1982 사업연도 신고 전에 이미 1981 사업연도를 재갱정하여 세법상 수정이 이루어졌으므로 이후 환급액은 이월익금으로 익금불산입되고, 전기손익수정 회계관행에 따라 당기 익금으로 조정할 여지가 없다. 손금부인을 위법하다고 한 원심을 파기하였다. -/
def «85누811-2» : Facts := { date := 19811231, claimedYear := true, item := some .expense, fixed := some false, accounting := some false }

/-- 88누3123-1 (선고 19900313). 약속어음금채권은 1984.12.1., 선급금채권은 1982.5.3. 소멸시효가 완성되어 법적으로 소멸하였으므로 그 대손금은 소멸일이 속하는 1984 및 1982 사업연도의 손금이다. 원고가 회계처리한 1985 사업연도 손금에 산입할 수 없다는 원심을 유지하였다. -/
def «88누3123-1» : Facts := { date := 19851231, claimedYear := true, item := some .loss, fixed := some false, accounting := some false }

/-- 88누3123-2 (선고 19900313). 외상매출금은 승소확정 후 1985 사업연도 말까지 강제집행이 불능되었고, 어음 2매는 1985.3.11.과 10.8. 소멸시효가 완성되어 1985 사업연도에 회수불능이 확정되었다. 시행령 제21조 각호 요건은 하나만 충족하면 되고 강제집행불능조서도 필요하지 않으므로, 손금부인을 위법하다고 한 원심을 유지하였다. -/
def «88누3123-2» : Facts := { date := 19851231, claimedYear := true, item := some .loss, fixed := some true, statutory := some true }

/-- 89누5744-1 (선고 19900828). 판매수수료는 매출수익과 발생원인이 동일하여 매출원가에 준하는 비용이므로 제17조 제6항의 개별대응 원칙에 따라야 한다. 1983년도 판매수수료 중 회수기일 미도래 할부매출액 대응분을 안분계산하여 손금에서 제외한 것은 정당하다며 원고 상고를 기각하였다. -/
def «89누5744-1» : Facts := { date := 19831231, claimedYear := true, item := some .expense, statutory := some false }

/-- 89누6426-1 (선고 19901023). 몰수판결 확정일(1984.3.15.)이 1984 사업연도 개시일(1984.4.1.) 전이므로 몰수품 가액은 1983 사업연도 손금으로 산입함은 별론으로 하고 1984 사업연도 손금이 될 수 없다. 피고가 벌과금으로 본 것은 잘못이나 1984 사업연도 손금부인·익금가산은 정당하다는 원심을 유지하였다. -/
def «89누6426-1» : Facts := { date := 19850331, claimedYear := true, item := some .loss, fixed := some false }

/-- 90누325-1 (선고 19901030). 지급기일이 1979~1983년인 약속어음은 1982~1986년 사이 소멸시효가 완성되었으므로 각 해당연도의 대손금으로 손금산입되어야 하고, 대손 회계처리한 1987 사업연도 손금에 산입할 수 없다. 대손사유로 시행령 제21조 제1·2호를 들었더라도 마찬가지라며 원고 상고를 기각하였다. -/
def «90누325-1» : Facts := { date := 19871231, claimedYear := true, item := some .loss, fixed := some false, accounting := some false }

/-- 90누943-1 (선고 19901113). 정액환급율표에 의한 환급액은 다음 해에 받았더라도 수출과 동시에 구체적으로 확정되므로 수출 완료 사업연도의 익금이고, 개별환급액은 실제 환급받은 사업연도의 익금이다. 원고의 종전 회계처리를 문제삼지 않았더라도 기업회계 존중 원칙이나 신의칙 위반이 아니라는 원심을 유지하였다. -/
def «90누943-1» : Facts := { date := 19901113, claimedYear := false, item := some .other, fixed := some true, statutory := some true, accounting := some false }

/-- 90누943-2 (선고 19901113). 1983 사업연도 귀속분 중 초과계상된 금액이 있더라도 이는 그 사업연도의 문제이므로 1984·1985 사업연도 과세처분의 익금에서 공제를 구할 수 없고 1984 사업연도의 손금으로 처리할 성질도 아니라는 원심을 유지하였다. -/
def «90누943-2» : Facts := { date := 19901113, claimedYear := true, item := some .other, fixed := some false }

/-- 91누1691-1 (선고 19911122). 청산금을 받을 권리는 분양처분 고시일 다음날인 1985.11.12. 확정되었고, 1986년의 대물 약정은 확정된 청산금채권의 변제방법 변경에 불과하여 당초 계약의 해제로 볼 수 없다. 따라서 청산금 익금의 귀속사업연도는 1985년이라는 원심을 유지하였다. -/
def «91누1691-1» : Facts := { date := 19851231, claimedYear := false, item := some .realEstate, fixed := some true, laterEvent := some true }

/-- 91누1691-2 (선고 19911122). 원심은 법률 규정에 의한 소유권이전일(1985.11.12.)을 귀속시기로 보았다. 대법원은 위 규정이 귀속시기를 획일적으로 정한 의제규정이므로 법률행위에 의한 이전이든 법률 규정에 의한 이전이든 문언대로 소유권이전등기일을 귀속시기로 보아야 한다고 하여 원심 설시를 바로잡았다. 다만 등기일(1985.12.26.)도 1985 사업연도여서 결론에는 영향이 없다고 -/
def «91누1691-2» : Facts := { date := 19851231, claimedYear := false, item := some .realEstate, statutory := some true }

/-- 91누1684-2 (선고 19920121). 법인소득의 귀속사업연도는 수입할 권리가 확정되어 법률상 행사할 수 있게 된 연도이므로, 선박해체 용역대가는 각 채권이 확정된 사업연도의 익금이라는 원심을 정당하다고 하였다. 부가가치세 공급시기를 완공일로 본 원심 설시는 잘못이나 과세기간이 같아 결론에 영향이 없다. -/
def «91누1684-2» : Facts := { date := 19920121, claimedYear := false, item := some .service, fixed := some true }

/-- 91누1684-3 (선고 19920121). 법적으로 소멸하지 않은 채권은 법인이 대손 회계처리를 한 때에 한하여 그 사업연도의 손금이 되는데, 원고가 실제로 대손처리하였다고 인정할 자료가 없고 그 주장 자체로도 1981 사업연도에서 고려될 사항에 불과하다. 이를 배척한 원심을 정당하다고 하였다. -/
def «91누1684-3» : Facts := { date := 19920121, claimedYear := true, item := some .loss, accounting := some false }

/-- 91누254-1 (선고 19920121). 시설관리료는 공유지분권과 이용권이 혼합된 콘도 분양대금의 일부이지 20년간 시설관리용역의 대가가 아니라는 원심(환송판결 견해에 따름)을 정당하다고 하였다. 계약서를 따로 작성했거나 후에 잔여기간분 환급제도를 시행했더라도 달라지지 않는다. 따라서 관리기간 안분을 전제로 한 원고 주장을 배척하고 국세기본법상 기업회계 존중 규정 위반도 아니라고 하였다. -/
def «91누254-1» : Facts := { date := 19920121, claimedYear := false, item := some .realEstate, accounting := some false }

/-- 92누13622-1 (선고 19931123). 피고는 명의개서일(1987.12.30.)에야 계약이 확정되었다며 그 전 이자를 취득원가로 보아 손금부인하였다. 대법원은 매매계약이 1987.7.31. 확정되었고, 이자는 매매대금과 별도로 지출된 금융비용이어서 특별한 사정이 없는 한 영업외비용으로 손금산입할 수 있다는 원심을 유지하였다. -/
def «92누13622-1» : Facts := { date := 19871231, claimedYear := true, item := some .expense, fixed := some true, accounting := some true }

/-- 94누3469-2 (선고 19950714). 장기도급계약은 급부 유형별이 아니라 계약별로 일괄하여 건설 완료 정도를 계산해야 하는데, 원고 장부가 없어 작업진행률을 계산할 수 없었다. 이 경우 권리의무확정주의에 따라 약정된 지급조건대로 1986 사업연도에 받은 대가 합계액을 기준으로 수입을 인식한 과세를 정당하다고 본 원심을 유지하였다. -/
def «94누3469-2» : Facts := { date := 19861231, claimedYear := false, item := some .service, fixed := some true, statutory := some true }

theorem «71누165-1_fail» : calibrated «71누165-1» ≠ undetermined := by decide
theorem «82누114-3_ok» : calibrated «82누114-3» = unlawful := by decide
theorem «81누347-1_ok» : calibrated «81누347-1» = unlawful := by decide
theorem «83누11-1_ok» : calibrated «83누11-1» = lawful := by decide
theorem «83누124-1_ok» : calibrated «83누124-1» = unlawful := by decide
theorem «84누512-1_ok» : calibrated «84누512-1» = unlawful := by decide
theorem «82누427-1_ok» : calibrated «82누427-1» = lawful := by decide
theorem «84누217-2_ok» : calibrated «84누217-2» = lawful := by decide
theorem «86누30-1_ok» : calibrated «86누30-1» = unlawful := by decide
theorem «84누277-1_ok» : calibrated «84누277-1» = unlawful := by decide
theorem «87누465-1_ok» : calibrated «87누465-1» = unlawful := by decide
theorem «88누3710-2_ok» : calibrated «88누3710-2» = lawful := by decide
theorem «87누880-4_ok» : calibrated «87누880-4» = unlawful := by decide
theorem «88누8272-1_ok» : calibrated «88누8272-1» = lawful := by decide
theorem «88누3680-1_ok» : calibrated «88누3680-1» = unlawful := by decide
theorem «88누3680-2_ok» : calibrated «88누3680-2» = unlawful := by decide
theorem «88누4386-1_ok» : calibrated «88누4386-1» = lawful := by decide
theorem «89누2097-1_ok» : calibrated «89누2097-1» = unlawful := by decide
theorem «88누6412-2_ok» : calibrated «88누6412-2» = lawful := by decide
theorem «88누7255-1_fail» : calibrated «88누7255-1» ≠ undetermined := by decide
theorem «85누811-2_ok» : calibrated «85누811-2» = lawful := by decide
theorem «88누3123-1_ok» : calibrated «88누3123-1» = lawful := by decide
theorem «88누3123-2_ok» : calibrated «88누3123-2» = unlawful := by decide
theorem «89누5744-1_ok» : calibrated «89누5744-1» = lawful := by decide
theorem «89누6426-1_ok» : calibrated «89누6426-1» = lawful := by decide
theorem «90누325-1_ok» : calibrated «90누325-1» = lawful := by decide
theorem «90누943-1_ok» : calibrated «90누943-1» = lawful := by decide
theorem «90누943-2_ok» : calibrated «90누943-2» = lawful := by decide
theorem «91누1691-1_ok» : calibrated «91누1691-1» = lawful := by decide
theorem «91누1691-2_ok» : calibrated «91누1691-2» = lawful := by decide
theorem «91누1684-2_ok» : calibrated «91누1684-2» = lawful := by decide
theorem «91누1684-3_ok» : calibrated «91누1684-3» = lawful := by decide
theorem «91누254-1_ok» : calibrated «91누254-1» = lawful := by decide
theorem «92누13622-1_ok» : calibrated «92누13622-1» = unlawful := by decide
theorem «94누3469-2_ok» : calibrated «94누3469-2» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «71누165-1_literal_fails» : literal «71누165-1» ≠ undetermined := by decide
theorem «82누114-3_literal» : literal «82누114-3» = unlawful := by decide
theorem «81누347-1_literal» : literal «81누347-1» = unlawful := by decide
theorem «83누11-1_literal» : literal «83누11-1» = lawful := by decide
theorem «83누124-1_literal» : literal «83누124-1» = unlawful := by decide
theorem «84누512-1_literal» : literal «84누512-1» = unlawful := by decide
theorem «82누427-1_literal» : literal «82누427-1» = lawful := by decide
theorem «84누217-2_literal» : literal «84누217-2» = lawful := by decide
theorem «86누30-1_literal» : literal «86누30-1» = unlawful := by decide
theorem «84누277-1_literal» : literal «84누277-1» = unlawful := by decide
theorem «87누465-1_literal» : literal «87누465-1» = unlawful := by decide
theorem «88누3710-2_literal» : literal «88누3710-2» = lawful := by decide
theorem «87누880-4_literal» : literal «87누880-4» = unlawful := by decide
theorem «88누8272-1_literal» : literal «88누8272-1» = lawful := by decide
theorem «88누3680-1_literal» : literal «88누3680-1» = unlawful := by decide
theorem «88누3680-2_literal» : literal «88누3680-2» = unlawful := by decide
theorem «88누4386-1_literal» : literal «88누4386-1» = lawful := by decide
theorem «89누2097-1_literal» : literal «89누2097-1» = unlawful := by decide
theorem «88누6412-2_literal» : literal «88누6412-2» = lawful := by decide
theorem «88누7255-1_literal_fails» : literal «88누7255-1» ≠ undetermined := by decide
theorem «85누811-2_literal» : literal «85누811-2» = lawful := by decide
theorem «88누3123-1_literal» : literal «88누3123-1» = lawful := by decide
theorem «88누3123-2_literal» : literal «88누3123-2» = unlawful := by decide
theorem «89누5744-1_literal» : literal «89누5744-1» = lawful := by decide
theorem «89누6426-1_literal» : literal «89누6426-1» = lawful := by decide
theorem «90누325-1_literal» : literal «90누325-1» = lawful := by decide
theorem «90누943-1_literal» : literal «90누943-1» = lawful := by decide
theorem «90누943-2_literal» : literal «90누943-2» = lawful := by decide
theorem «91누1691-1_literal» : literal «91누1691-1» = lawful := by decide
theorem «91누1691-2_literal» : literal «91누1691-2» = lawful := by decide
theorem «91누1684-2_literal» : literal «91누1684-2» = lawful := by decide
theorem «91누1684-3_literal_fails» : literal «91누1684-3» ≠ lawful := by decide
theorem «91누254-1_literal» : literal «91누254-1» = lawful := by decide
theorem «92누13622-1_literal» : literal «92누13622-1» = unlawful := by decide
theorem «94누3469-2_literal» : literal «94누3469-2» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("71누165-1", «71누165-1», undetermined),
  ("82누114-3", «82누114-3», unlawful),
  ("81누347-1", «81누347-1», unlawful),
  ("83누11-1", «83누11-1», lawful),
  ("83누124-1", «83누124-1», unlawful),
  ("84누512-1", «84누512-1», unlawful),
  ("82누427-1", «82누427-1», lawful),
  ("84누217-2", «84누217-2», lawful),
  ("86누30-1", «86누30-1», unlawful),
  ("84누277-1", «84누277-1», unlawful),
  ("87누465-1", «87누465-1», unlawful),
  ("88누3710-2", «88누3710-2», lawful),
  ("87누880-4", «87누880-4», unlawful),
  ("88누8272-1", «88누8272-1», lawful),
  ("88누3680-1", «88누3680-1», unlawful),
  ("88누3680-2", «88누3680-2», unlawful),
  ("88누4386-1", «88누4386-1», lawful),
  ("89누2097-1", «89누2097-1», unlawful),
  ("88누6412-2", «88누6412-2», lawful),
  ("88누7255-1", «88누7255-1», undetermined),
  ("85누811-2", «85누811-2», lawful),
  ("88누3123-1", «88누3123-1», lawful),
  ("88누3123-2", «88누3123-2», unlawful),
  ("89누5744-1", «89누5744-1», lawful),
  ("89누6426-1", «89누6426-1», lawful),
  ("90누325-1", «90누325-1», lawful),
  ("90누943-1", «90누943-1», lawful),
  ("90누943-2", «90누943-2», lawful),
  ("91누1691-1", «91누1691-1», lawful),
  ("91누1691-2", «91누1691-2», lawful),
  ("91누1684-2", «91누1684-2», lawful),
  ("91누1684-3", «91누1684-3», lawful),
  ("91누254-1", «91누254-1», lawful),
  ("92누13622-1", «92누13622-1», unlawful),
  ("94누3469-2", «94누3469-2», lawful)
]

end VJK.CIT.Timing.Holdout

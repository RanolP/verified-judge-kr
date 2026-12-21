import VerifiedJudgeKr.LocalTax.AcqBase

/-!
# 취득세 과세표준 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/acq10/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.LocalTax.AcqBase.Holdout

open Verdict

/-- 68누208-1 (선고 19690708). 원고는 1964. 11.경 부동산을 매수하고 취득신고를 하지 않았고, 피고는 같은 해 12월경 지방세법 제111조 제2항 단서에 따라 과세표준 8,094,000원으로 취득세 178,068원을 부과하였다가 완납 후 1967. 12. 1. 실취득가격 2,797만 원을 기준으로 초과 부분 397,520원을 다시 부과하였다. 대법원은 등록세 과세표준액 산정의 예에 -/
def «68누208-1» : Facts := { date := 19730331, kind := .method, acqType := some .onerous, corp := some true, basis := some .actual, standard := some 8094000, actual := some 27970000 }

/-- 68누207-1 (선고 19691209). 원고는 1965. 3.에 토지 소유권을 취득하고 1965. 3. 30. 그 위에 건물을 신축하여 취득하였으나 취득신고를 하지 않았다. 대법원은 신고가 없는 경우 등록세 과세표준액 산정의 예에 의한 산정액을 과세표준으로 하여야 하고, 사실상의 취득가격이 이를 초과함이 당국에 의하여 조사·확인되었더라도 초과 부분은 과세할 수 없다고 하여 같은 견해의 원심을 정 -/
def «68누207-1» : Facts := { date := 19730331, kind := .method, corp := some true, basis := some .actual, proof := some .taxNoticeOrInvestigation }

/-- 77누172-2 (선고 19780314). 원고 법인은 1974. 12. 30. 토지를 대금 102,830,000원에 연부로 매수하여 같은 날 제1회 연부금 1,000만 원을 지급하고 잔대금은 1976. 3. 31.부터 1979. 3. 31.까지 4회에 걸쳐 2,320만 원씩 지급하기로 약정하였다. 원심은 1976. 1. 10. 취득세 부과 시 이미 지급된 제1회 연부금 1,000만 원만을 과세표준 -/
def «77누172-2» : Facts := { date := 19741230, kind := .method, acqType := some .onerous, corp := some true, installment := some true, basis := some .installmentAmount, actual := some 102830000 }

/-- 80누67-1 (선고 19800527). 대법원은 당시 지방세법 제130조 제1항, 제111조 제2항에 의한 부동산등록세 과세표준은 과세시가표준액 이상으로서 등기신청인이 신고한 가액이라고 본 원심이 정당하다고 하였다. 실지 취득가액이 시가표준액을 웃돌더라도 시가표준액을 과세표준으로 신고하여 등록세를 납부하였다면 위법이 없고 구 지방세법 제151조에 의한 추징의 여지가 없으며, 실질과세·신의성실·근 -/
def «80누67-1» : Facts := { date := 19781231, kind := .method, acqType := some .onerous, corp := some false, basis := some .actual }

/-- 82누72-2 (선고 19830208). 원고는 총도급금액 3,097,055,201원으로 석고처리장 설치공사를 하여 1977. 7. 16. 준공인가를 받았고, 호안제방 등 15,223평은 승인조건에 따라 준공과 동시에 국유로 귀속되었으며 나머지 162,656평을 잡종지로 신규등록하여 취득하였다. 원심은 공사비가 법인장부 등으로 알 수 있고 호안제방이 162,656평 취득에 필요불가결하다고 하더라도 -/
def «82누72-2» : Facts := { date := 19770716, kind := .scope, acqType := some .original, corp := some true, item := some .other, relation := some .otherObject, included := some true }

/-- 82누151-1 (선고 19840313). 원고는 1978. 9. 18. 서울특별시로부터 토지를 매수하면서 기한 내 미지급 시 연 2할의 연체료를 가산 지급하기로 약정하였고, 1981. 1. 22. 대지 대금 상당액 7,304,208,258원과 연체료 상당액 1,066,491,543원을 지급하고 소유권이전등기를 하면서 대금 상당액만을 사실상의 취득가격으로 신고하였다. 피고는 연체료를 합산한 금액을  -/
def «82누151-1» : Facts := { date := 19810122, kind := .scope, acqType := some .onerous, corp := some true, item := some .lateFeeInstallmentInterest, relation := some .object, beforeAcq := some true, included := some true }

/-- 83누316-1 (선고 19840710). 원고가 상가 및 지하주차장 건물의 취득에 따른 신고를 하지 않았더라도 원고 작성의 건설가계정장부에 의하여 취득가액이 입증된 이상 과세표준은 사실상의 취득가액에 의하여야 한다고 판단한 원심이 정당하다고 하였다. 원고의 법리오해·공평과세 원칙 위배 주장을 배척하였다. 취득원인(신축 여부)·취득일·금액은 판결문에 명시되어 있지 않다. -/
def «83누316-1» : Facts := { date := 19840710, kind := .method, corp := some true, basis := some .actual, proof := some .corpBooks }

/-- 83누245-2 (선고 19850226). 원심은 국가나 시 등으로부터 취득한 경우의 사실상의 취득가격은 매매계약서상 매각대금을 의미하고 연체료는 위약벌로서의 지연손해금이어서 포함되지 않는다고 판시하였다. 대법원은 연체료도 취득자가 실질적으로 그 부동산의 취득을 위하여 지급한 금액이므로 사실상의 취득가격의 일부를 이룬다고 하여(82누94, 82누151 참조) 피고의 상고를 받아들여 파기환송하였다.  -/
def «83누245-2» : Facts := { date := 19791231, kind := .scope, acqType := some .onerous, corp := some false, item := some .lateFeeInstallmentInterest, relation := some .object, included := some true }

/-- 85누23-1 (선고 19850326). 환송판결의 취지에 따라 연체료는 명목은 연체료이나 취득자인 원고가 실질적으로 토지의 취득을 위하여 지급한 금액으로서 사실상의 취득가격의 일부를 이룬다고 판단한 원심이 정당하다고 하여 원고의 상고를 기각하였다. 등록세 등 추징과세처분 사건이며, 매도인·금액·일자 등 사실관계는 이 판결문에 적혀 있지 않다. -/
def «85누23-1» : Facts := { date := 19850326, kind := .scope, acqType := some .onerous, corp := some true, item := some .lateFeeInstallmentInterest, relation := some .object, included := some true }

/-- 85누421-2 (선고 19851224). 대법원은 지방세법 제111조 제1항의 '취득당시의 가액', 제5항의 '사실상의 취득가격'이란 국유재산법 제53조의2 소정의 7할을 공제하지 아니한 원래의 매각가격을 가리킨다고 보아 같은 견해의 원심을 정당하다고 하였다. 나라로부터의 매수(1984. 4. 30. 매수, 1984. 6. 29. 등기)이며 취득시기(잔금지급일)와 금액은 판결문에 없다. cost_ -/
def «85누421-2» : Facts := { date := 19851224, kind := .scope, acqType := some .onerous, corp := some false, item := some .discount, included := some true }

/-- 85누430-1 (선고 19851224). 대법원은 제111조 제5항의 취지가 취득을 위하여 실질적으로 투자한 직접·간접의 소요금액 자체를 과세표준으로 삼는 것이므로 취득을 위한 차입금의 이자인 건설자금이자는 간접적으로 투자된 것으로서 과세표준에 합산하여야 한다고 하였다. 원심은 자료 없이 방론으로 이 사건 건설자금이자가 구체적 차입·이자지급 없이 장부상으로만 계상된 것이라 하고, 사실상의 취득가액 -/
def «85누430-1» : Facts := { date := 19851224, kind := .scope, corp := some true, item := some .constructionInterest, relation := some .unclear, included := some true }

/-- 87누953-1 (선고 19880112). 원고는 건물을 신축 취득하고 1984. 2. 28. 과세시가표준액에 의하여 산출한 취득세·등록세·방위세를 자진납부하였는데, 피고는 원고와 홍진종합건설 주식회사 사이 건물공사도급계약의 도급금액이 3억 7,400만 원임이 그 법인장부에 의하여 밝혀졌다 하여 이를 사실상의 취득가액으로 보아 추가 부과하였다. 대법원은 제111조 제2항에 의한 신고를 하였더라도 법 -/
def «87누953-1» : Facts := { date := 19840807, kind := .method, acqType := some .original, corp := some false, basis := some .actual, proof := some .corpBooks, actual := some 374000000 }

/-- 86누703-1 (선고 19881011). 원고는 1984. 12. 11. 자기 이름으로 성업공사로부터 주식회사 신탁은행 소유 부동산을 대금 1,603,000,000원에 매수하면서 계약보증금 160,300,000원을 당일 지급하고 나머지는 6개월마다 144,270,000원씩 10회 불입하기로 하는 연부 매매계약을 체결하였고, 피고는 원고가 계약보증금액 상당만큼 연부취득한 것으로 보아 취득세를 부과하 -/
def «86누703-1» : Facts := { date := 19841211, kind := .method, acqType := some .onerous, corp := some false, installment := some true, basis := some .installmentAmount, actual := some 160300000 }

/-- 87누836-1 (선고 19881220). 피고는 원고의 취득세·방위세 자진신고납부를 부인하고 원고와 현대건설 사이의 도급계약금액에서 비과세대상을 제외한 금액을 과세표준으로 하여 취득세·등록세·방위세를 추가 부과하였다. 원심은 법 제111조 제5항 제3호의 '계약서 및 기타 증서'는 시행령 제82조의2 제4호의 매도증서를 포함하는 매매계약서와 취득신고서에 한하고 공사도급계약서는 포함되지 않는다고 보 -/
def «87누836-1» : Facts := { date := 19881220, kind := .method, acqType := some .original, corp := some false, basis := some .actual, proof := some .otherEvidence }

/-- 86누811-1 (선고 19890131). 대법원은 부동산 취득을 위한 차입금이 있으면 그 이자(건설자금이자)는 취득을 위하여 간접적으로 투자된 것이어서 과세표준에 합산하여야 한다고 하면서도, 차입금이 있음이 명백히 인정되지 않고 법인의 차입금이 그 부동산 취득에 소요되었는지 분명하지 않은 경우에는 법인세법 제16조 제11호, 시행령 제33조 제6항, 시행규칙 제12조 제3항을 준용하여 계산한 건설 -/
def «86누811-1» : Facts := { date := 19841231, kind := .scope, acqType := some .onerous, corp := some true, item := some .constructionInterest, included := some true }

/-- 88누2809-1 (선고 19900710). 소외 회사는 건물 중 자기 지분은 건축주로서, 원고 지분은 수급인으로서 신축공사를 하였고, 소외 회사 장부상 신축공사비는 1,598,534,820원이나 원고로부터는 약정도급금액 602,700,000원과 부가가치세 60,270,000원 합계 662,970,000원만 수령하였다. 원심은 실제 소요공사비를 절반씩 부담하기로 한 약정이나 도급금액 증감합의가 없으므 -/
def «88누2809-1» : Facts := { date := 19900710, kind := .scope, acqType := some .original, item := some .other, included := some true }

/-- 91누12660-1 (선고 19920428). 원심은 집합건물의 구조상 공용부분은 전유부분에 대한 부가물 또는 종물의 성질을 가지므로 공용부분 공유지분 취득 비용을 별도로 산정할 수 있더라도 전유부분을 취득하기 위하여 지급하여야 할 일체의 비용에 포함되고, 분양한 건설회사의 법인장부에 나타난 분양가격 전부가 사실상의 취득가격으로서 등록세 과세표준이 된다고 하여 원고의 주장을 배척하였다. 대법원은 원심이 -/
def «91누12660-1» : Facts := { date := 19881231, kind := .scope, acqType := some .onerous, corp := some true, item := some .other, relation := some .attached, included := some true }

/-- 91누9701-1 (선고 19920508). 원심은 소외인 1인이 지배하는 원고 회사에 부동산을 현물출자하면서 매매 형식을 빌린 것이어서 장부상 가액 650,000,000원에 의한 거래가 이루어지지 않았으므로 이를 사실상 취득가액이라 할 수 없고 '그 과세표준액인 금 309,660,600원'에 의하여 취득세 등을 계산하여야 한다고 판단하였다. 대법원은 특별히 취득가액을 조작하였다고 인정되지 않는 한  -/
def «91누9701-1» : Facts := { date := 19920508, kind := .method, acqType := some .onerous, corp := some true, basis := some .actual, proof := some .corpBooks, actual := some 650000000 }

/-- 93누6690-1 (선고 19930713). 대법원은 가사용 승인을 받은 경우 가사용 승인일이 취득일이고 사실상의 취득가격은 취득시기 이전에 지급하였거나 지급하여야 할 일체의 비용이므로, 가사용 승인을 받아 사용한 건물 부분의 과세표준에는 가사용 승인일 이전에 지급한 비용만 포함시켜야 하고 그 후 준공검사일까지 그 건물 부분에 추가로 소요된 비용을 포함시켜서는 안 된다고 하였다. 같은 취지의 원심(원 -/
def «93누6690-1» : Facts := { date := 19930713, kind := .scope, acqType := some .original, corp := some true, item := some .other, relation := some .object, beforeAcq := some false, included := some true }

/-- 95누4155-1 (선고 19960126). 대법원은 취득가격에는 당해 물건 자체의 가격(직접비용)과 실제로 당해 물건 자체의 가격으로 지급되었다고 볼 수 있거나 그에 준하는 취득절차비용(간접비용)이 포함되나, 취득의 대상이 아닌 물건이나 권리에 관한 것은 취득시기 이전에 지급원인이 발생·확정되었더라도 포함되지 않는다고 하였다. 토지보상금은 직접비용으로 취득가격에 포함되나 지장물보상금 및 이주비 등  -/
def «95누4155-1» : Facts := { date := 19931231, kind := .scope, acqType := some .onerous, corp := some true, item := some .relocationCompensation, relation := some .otherObject, beforeAcq := some true, included := some true }

/-- 95누1491-1 (선고 19961206). 대법원은 법 제111조 제5항 및 제6항의 취득은 취득자의 신고에 관계없이 사실상의 취득가액을 과세표준으로 정한다는 규정이므로, 제2항에 의한 신고를 하였더라도 그 후 제5항·제6항 소정의 문서 등에 의하여 사실상의 취득가액이 입증되면 그 가액으로 과세표준이 정하여진다고 하였다. 제6항이 신고가 없거나 신고가액이 과세시가표준액에 미달한 경우에 한하여 적용된 -/
def «95누1491-1» : Facts := { date := 19951231, kind := .method, acqType := some .onerous, corp := some false, basis := some .actual, proof := some .certifiedContract }

/-- 97누10178-2 (선고 19971226). 대법원은 법 제111조 제5항 제3호, 시행령 제82조의2 제1항 제2호에 의하면 법인장부에 의하여 사실상의 취득가격이 입증되는 경우 취득자의 신고와 관계없이 그 사실상의 취득가격을 과세표준으로 정하도록 되어 있고, 원심이 확정한 바에 의하면 이 사건 부동산은 원고 법인의 원장에 의하여 사실상의 취득가격이 입증되므로 과세시가표준액을 과세표준으로 정할 수 없 -/
def «97누10178-2» : Facts := { date := 19950820, kind := .method, acqType := some .onerous, corp := some true, basis := some .actual, proof := some .corpBooks }

/-- 97누10178-3 (선고 19971226). 대법원은 취득가격에는 취득시기 이전에 지급원인이 발생·확정된 것으로서 당해 물건 자체의 가격과 그에 준하는 취득절차비용이 포함되고 다른 물건이나 권리에 관하여 지급된 것은 포함되지 않는다고 한 다음, 담합입찰비는 낙찰가격을 저감시키는 데 지급 목적이 있어 실질적으로 부동산 취득 대가의 일부이고 다른 물건이나 권리에 관하여 지급된 것이 아니므로 사실상의 취득 -/
def «97누10178-3» : Facts := { date := 19950820, kind := .scope, acqType := some .onerous, corp := some true, item := some .other, relation := some .object, included := some true }

theorem «68누208-1_fail» : calibrated «68누208-1» ≠ unlawful := by decide
theorem «68누207-1_fail» : calibrated «68누207-1» ≠ unlawful := by decide
theorem «77누172-2_ok» : calibrated «77누172-2» = lawful := by decide
theorem «80누67-1_fail» : calibrated «80누67-1» ≠ unlawful := by decide
theorem «82누72-2_ok» : calibrated «82누72-2» = unlawful := by decide
theorem «82누151-1_ok» : calibrated «82누151-1» = lawful := by decide
theorem «83누316-1_ok» : calibrated «83누316-1» = lawful := by decide
theorem «83누245-2_ok» : calibrated «83누245-2» = lawful := by decide
theorem «85누23-1_ok» : calibrated «85누23-1» = lawful := by decide
theorem «85누421-2_fail» : calibrated «85누421-2» ≠ lawful := by decide
theorem «85누430-1_ok» : calibrated «85누430-1» = undetermined := by decide
theorem «87누953-1_ok» : calibrated «87누953-1» = lawful := by decide
theorem «86누703-1_ok» : calibrated «86누703-1» = lawful := by decide
theorem «87누836-1_ok» : calibrated «87누836-1» = unlawful := by decide
theorem «86누811-1_fail» : calibrated «86누811-1» ≠ unlawful := by decide
theorem «88누2809-1_fail» : calibrated «88누2809-1» ≠ unlawful := by decide
theorem «91누12660-1_ok» : calibrated «91누12660-1» = lawful := by decide
theorem «91누9701-1_ok» : calibrated «91누9701-1» = lawful := by decide
theorem «93누6690-1_ok» : calibrated «93누6690-1» = unlawful := by decide
theorem «95누4155-1_ok» : calibrated «95누4155-1» = unlawful := by decide
theorem «95누1491-1_ok» : calibrated «95누1491-1» = lawful := by decide
theorem «97누10178-2_ok» : calibrated «97누10178-2» = lawful := by decide
theorem «97누10178-3_ok» : calibrated «97누10178-3» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «68누208-1_literal_fails» : literal «68누208-1» ≠ unlawful := by decide
theorem «68누207-1_literal_fails» : literal «68누207-1» ≠ unlawful := by decide
theorem «77누172-2_literal» : literal «77누172-2» = lawful := by decide
theorem «80누67-1_literal_fails» : literal «80누67-1» ≠ unlawful := by decide
theorem «82누72-2_literal_fails» : literal «82누72-2» ≠ unlawful := by decide
theorem «82누151-1_literal» : literal «82누151-1» = lawful := by decide
theorem «83누316-1_literal» : literal «83누316-1» = lawful := by decide
theorem «83누245-2_literal» : literal «83누245-2» = lawful := by decide
theorem «85누23-1_literal» : literal «85누23-1» = lawful := by decide
theorem «85누421-2_literal_fails» : literal «85누421-2» ≠ lawful := by decide
theorem «85누430-1_literal» : literal «85누430-1» = undetermined := by decide
theorem «87누953-1_literal» : literal «87누953-1» = lawful := by decide
theorem «86누703-1_literal» : literal «86누703-1» = lawful := by decide
theorem «87누836-1_literal» : literal «87누836-1» = unlawful := by decide
theorem «86누811-1_literal_fails» : literal «86누811-1» ≠ unlawful := by decide
theorem «88누2809-1_literal_fails» : literal «88누2809-1» ≠ unlawful := by decide
theorem «91누12660-1_literal» : literal «91누12660-1» = lawful := by decide
theorem «91누9701-1_literal» : literal «91누9701-1» = lawful := by decide
theorem «93누6690-1_literal» : literal «93누6690-1» = unlawful := by decide
theorem «95누4155-1_literal_fails» : literal «95누4155-1» ≠ unlawful := by decide
theorem «95누1491-1_literal» : literal «95누1491-1» = lawful := by decide
theorem «97누10178-2_literal» : literal «97누10178-2» = lawful := by decide
theorem «97누10178-3_literal» : literal «97누10178-3» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("68누208-1", «68누208-1», unlawful),
  ("68누207-1", «68누207-1», unlawful),
  ("77누172-2", «77누172-2», lawful),
  ("80누67-1", «80누67-1», unlawful),
  ("82누72-2", «82누72-2», unlawful),
  ("82누151-1", «82누151-1», lawful),
  ("83누316-1", «83누316-1», lawful),
  ("83누245-2", «83누245-2», lawful),
  ("85누23-1", «85누23-1», lawful),
  ("85누421-2", «85누421-2», lawful),
  ("85누430-1", «85누430-1», undetermined),
  ("87누953-1", «87누953-1», lawful),
  ("86누703-1", «86누703-1», lawful),
  ("87누836-1", «87누836-1», unlawful),
  ("86누811-1", «86누811-1», unlawful),
  ("88누2809-1", «88누2809-1», unlawful),
  ("91누12660-1", «91누12660-1», lawful),
  ("91누9701-1", «91누9701-1», lawful),
  ("93누6690-1", «93누6690-1», unlawful),
  ("95누4155-1", «95누4155-1», unlawful),
  ("95누1491-1", «95누1491-1», lawful),
  ("97누10178-2", «97누10178-2», lawful),
  ("97누10178-3", «97누10178-3», lawful)
]

end VJK.LocalTax.AcqBase.Holdout

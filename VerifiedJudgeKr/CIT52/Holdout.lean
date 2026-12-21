import VerifiedJudgeKr.CIT52.Statute

/-!
# 새 hold-out 판례 (규칙 고정 후 연 1990년대 대법원·하급심·2026년 대법원)

보정·검증이 끝난 `calibrated` 규칙을 고치지 않고 적용한다. 목록(docs/cit52/holdout.json)은 판결을 열기 전에 고정했다.
규칙이 판례 결론을 재현하면 `_pass`, 재현하지 못하면 그 불일치를 `_fail` theorem으로 남긴다.
-/

namespace VJK.CIT52
namespace Holdout

open Verdict

/-- 2002구합40514-1 (선고 20030703). [서울행정법원] 계열사 후순위사채·기업어음 매입은 업무무관 가지급금, 인정이자 익금산입 적법. 금리 비교 없이 인정이자 처분을 유지해 괴리 인정으로 적음. -/
def «2002구합40514-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := some 19970101, actDate := some 19971114,
    kind := .underpricedLending, price := .deviates }

/-- 87누332-1 (선고 19900227). [파기환송] 모회사 출연금 상환은 부당행위 대상이 될 여지. 원심이 약정·보수수준을 전혀 심리하지 않음(심리미진). -/
def «87누332-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := some 19820101, actDate := none,
    kind := .contributionBurden, actBefore := some 19830101, rationality := .unexamined }

/-- 90누5504-1 (선고 19901127). [파기환송] 국가 기탁 형식으로 98% 대주주에게 교부된 기부금은 부당행위로 보기 어렵지 않음. 원심 판단 누락. -/
def «90누5504-1» : Facts :=
  { citation := { lawBefore := some 4020, decreeBefore := none },
    fyStart := some 19850101, actDate := none,
    kind := .otherBenefit }

/-- 90누8374-1 (선고 19910528). 자력 있는 주주·전임이사의 출연약정 이행 방치, 지체배상금 미징수. -/
def «90누8374-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := none, actDate := none,
    kind := .otherBenefit }

/-- 91누8555-1 (선고 19920331). 특수관계 판매회사 상호가 들어간 광고비 전액 부담은 경제적 합리성 있음. -/
def «91누8555-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := some 19870101, actDate := none,
    kind := .otherBenefit, rationality := .present "광고비 부담을 전제로 공급가격·이윤율을 정한 독점공급 계약" }

/-- 92누114-1 (선고 19921013). 차입금을 출자자 회사에 재대여하며 변제금을 원금에 우선 충당하기로 약정. -/
def «92누114-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := none, actDate := none,
    kind := .otherBenefit }

/-- 92누6211-1 (선고 19921222). 대주주 처가 운영하는 대리점에서 제조사 직구입가보다 약 5% 높게 시멘트 매입(구 46②4). -/
def «92누6211-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := some 19890101, actDate := some 19881101,
    kind := .overpricedPurchase, price := .deviates }

/-- 94누1913-1 (선고 19950210). 대표이사 개인 차용으로 가장한 보증금 2억 5천만 원은 실질상 대표이사 무상대여. -/
def «94누1913-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 13541 },
    fyStart := none, actDate := some 19881207,
    kind := .underpricedLending, price := .deviates }

/-- 96누9966-1 (선고 19970214). 특수관계자 거래이나 신주인수권 포기에 경제적 합리성 있음. -/
def «96누9966-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 14080 },
    fyStart := some 19900101, actDate := some 19900130,
    kind := .capitalTxn, rationality := .present "신주인수 자금조달 부담·비상장 무배당 등 상관행상 상당한 사유" }

/-- 95누5301-1 (선고 19960510). 합병 시점 기준·형식상 사옥 포함 과세관청 평가 배척. 저가양도 아니면 양도 후 합병과 묶어 9호 이익분여로 볼 수 없음. -/
def «95누5301-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 14080 },
    fyStart := some 19860101, actDate := some 19860911,
    kind := .underpricedTransfer, price := .notProven }

/-- 95누5301-2 (선고 19960510). 1년 뒤 공모가는 양도 당시 시가 아님. 보충적 평가액을 넘는 가액으로 양도. -/
def «95누5301-2» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 14080 },
    fyStart := some 19880101, actDate := some 19880525,
    kind := .underpricedTransfer, price := .withinMarket }

/-- 95누5301-3 (선고 19960510). 순자산가액 평가에 상속세법 제9조 제4항 적용한 과세관청 평가 배척. -/
def «95누5301-3» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 14080 },
    fyStart := some 19880101, actDate := some 19880531,
    kind := .underpricedTransfer, price := .notProven, actBefore := some 19890101 }

/-- 95누15476-3 (선고 19970613). 외국은행 지점이 본점·런던지점과 커버거래로 스왑 이익률이 독립기업 평균(0.11%)보다 현저히 낮음. -/
def «95누15476-3» : Facts :=
  { citation := { lawBefore := some 4804, decreeBefore := some 12565 },
    fyStart := some 19860101, actDate := none,
    kind := .otherBenefit, price := .deviates, actBefore := some 19910101 }

/-- 97누15821-1 (선고 19990129). 특별부가세 부당행위(구 시행령 124조의2 ⑦). 거래 당시 배율방법 평가액보다 현저한 저가로 토지 양도. -/
def «97누15821-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 14468 },
    fyStart := some 19920101, actDate := some 19890210,
    kind := .underpricedTransfer, price := .amounts 67893000 16733000 }

/-- 2024두34641-3 (선고 20260624). 상호취득한 소외 회사 주식은 기업가치가 없다고 볼 수 없어 무수익 자산 아님. -/
def «2024두34641-3» : Facts :=
  { citation := { lawBefore := some 16008, decreeBefore := some 29529 },
    fyStart := none, actDate := none,
    kind := .unprofitableAsset, assetUnprofitable := false }

/-- 2000구4667-1 (선고 20001124). [서울행정법원] 매각 예상 프로야구단 주식을 결손 계열사에 액면가로 양도. 경제적 합리성 결여. -/
def «2000구4667-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := some 19950101, actDate := some 19950410,
    kind := .underpricedTransfer, price := .deviates }

/-- 2000구4667-2 (선고 20001124). [서울행정법원] 2~4개월 뒤 제3자 일괄매각가(주당 375,000원)를 시가로 인정. -/
def «2000구4667-2» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := some 19950101, actDate := some 19950410,
    kind := .underpricedTransfer, price := .amounts 13950000000 186000000 }

/-- 2008구합41335-1 (선고 20090311). [서울행정법원] 담보목적 감정가는 시가 아님. 개별공시지가 기준 시가보다 낮게 특수관계 회사에 토지 양도. -/
def «2008구합41335-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 18174 },
    fyStart := some 20030101, actDate := some 20031202,
    kind := .underpricedTransfer, price := .amounts 9417485000 7553837500 }

/-- 90누1014-2 (선고 19900424). [파기환송] 세무공무원 조사서 가격을 시가로 인정한 것은 위법. 시가 증명 부족 방향. -/
def «90누1014-2» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := none, actDate := none,
    kind := .underpricedTransfer, price := .notProven }

/-- 90누646-1-2 (선고 19901226). 차관 중개수수료를 원금 기준으로 신고한 것은 부당한 조세 감소 아님. 약정 수수료 증명책임은 과세관청. -/
def «90누646-1-2» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := none, actDate := none,
    kind := .underpricedLending, price := .notProven, rationality := .present "리보 변동으로 원금 기준 수수료 산정이 통상적" }

/-- 91누87-1 (선고 19910723). 시세가 있는 전기공사업면허를 사업주가 같은 회사에 대가 없이 양도. -/
def «91누87-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := none, actDate := some 19861002,
    kind := .underpricedTransfer, price := .deviates }

/-- 92누1971-1 (선고 19921027). 비상장주식을 주주에게 주당 4,985원에 양도. 2주 뒤 제3자 거래가(약 15,000원)가 시가. -/
def «92누1971-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := none, actDate := some 19880614,
    kind := .underpricedTransfer, price := .deviates }

/-- 92누9012-1 (선고 19930527). 차등배당으로 주식을 특수관계 개인주주에게 현저한 저가(주당 약 618원, 평가액 27,540원)로 넘김. -/
def «92누9012-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := some 19880101, actDate := some 19880319,
    kind := .underpricedTransfer, price := .deviates }

/-- 95누3589-1 (선고 19951226). 이자 약정이 있으면 인정이자 불가. 약정이율이 현저히 낮다는 증명 없음. -/
def «95누3589-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 14468 },
    fyStart := none, actDate := none,
    kind := .delayedCollection, price := .notProven, rationality := .present "지연이자 약정, 최대 거래처 관리를 통한 수주 확대" }

/-- 95누7260-1 (선고 19960712). 출자자에게 토지를 취득가액으로 양도. 개별공시지가가 시가. 조세회피 의도는 요건 아님. -/
def «95누7260-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 14080 },
    fyStart := some 19920101, actDate := some 19920820,
    kind := .underpricedTransfer, price := .amounts 227295000 50801575 }

/-- 95누18697-1 (선고 19970528). 영업권 대가 없이 합작법인에 영업 이전, 주주들은 주식발행초과금 납입 면제. -/
def «95누18697-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 14080 },
    fyStart := some 19910101, actDate := some 19911001,
    kind := .otherBenefit }

/-- 2001구419-1 (선고 20010724). [서울행정법원] 자본잠식(평가액 0원) 특수관계 계열사 신주를 액면가로 인수. 구법에서는 고가매입. -/
def «2001구419-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := some 19960101, actDate := some 19960723,
    kind := .newShareOverpriced, price := .amounts 0 2800000000 }

/-- 2010구합26056-1 (선고 20110401). [서울행정법원] 74% 자회사 흡수합병 시 채권 장부가 승계는 불량채권 양수·고가매입 아님. 분여이익 증명도 없음. -/
def «2010구합26056-1» : Facts :=
  { citation := { lawBefore := some 9267, decreeBefore := some 18174 },
    fyStart := some 20030101, actDate := some 20030930,
    kind := .badAsset, rationality := .present "합병에 따른 채권 포괄승계와 일시적 회계처리" }

/-- 89누8095-1 (선고 19900511). 특수관계 거래처 외상매출금 회수지연은 9호에 일응 해당하나 경제적 합리성 있음. -/
def «89누8095-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := some 19850101, actDate := none,
    kind := .delayedCollection, price := .deviates, actBefore := some 19870101, rationality := .present "유일한 대량 거래처의 효율적 관리" }

/-- 90누7432-1 (선고 19910111). 출자회사에 필요 없는 선급금을 계속 제공. 금전 무상제공으로 인정이자. -/
def «90누7432-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := some 19810101, actDate := some 19821217,
    kind := .underpricedLending, price := .deviates }

/-- 91누13205-1 (선고 19920922). 보충적 평가로 영업권 가액이 없어 공인회계사 평가액 기준 양도가액이 정당한 가액. -/
def «91누13205-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := some 19830101, actDate := some 19831231,
    kind := .underpricedTransfer, price := .withinMarket }

/-- 91누13205-2 (선고 19920922). [파기환송] 과세관청의 고가매입 주장에 대한 판단 유탈. 특수관계 여부와 초과액 범위를 심리하라. -/
def «91누13205-2» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := some 19830101, actDate := some 19820527,
    kind := .newShareOverpriced, price := .deviates, rationality := .unexamined }

/-- 95누8751-1 (선고 19960726). 감정가보다 낮은 현물출자이나 경제적 합리성 있음. -/
def «95누8751-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 12878 },
    fyStart := none, actDate := some 19881228,
    kind := .underpricedTransfer, price := .amounts 841500000 700000000, rationality := .present "합작조건 변경·50:50 합작으로 이익분여 이유 없음" }

/-- 97누19229-1 (선고 19980724). 외국계 자회사가 국외 출자자로부터 담배를 시가 초과 매입. 이익분할 방식 소득 산정 적법. -/
def «97누19229-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 14468 },
    fyStart := some 19890101, actDate := none,
    kind := .overpricedPurchase, price := .deviates, actBefore := some 19920101 }

/-- 2022두42020-4 (선고 20260812). 특수관계 회사 설계용역비. 사외협력사 단가가 시가라는 증명 부족. -/
def «2022두42020-4» : Facts :=
  { citation := { lawBefore := some 16008, decreeBefore := some 26981 },
    fyStart := none, actDate := none,
    kind := .overpricedBorrowing, price := .notProven, rationality := .present "경제적 합리성 결여 증명 부족" }

/-- 89누152-2-(3) (선고 19900213). 특수관계자 채무 변제 방편으로 그 형제에 대한 채권 양도는 이익분여 아님. -/
def «89누152-2-(3)» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := none, actDate := none,
    kind := .otherBenefit, rationality := .present "차용금 변제 방편의 3면계약" }

/-- 89누4772-1 (선고 19900724). 특수관계 회사 대여금을 우회·다단계 방식으로 회수된 것처럼 처리. -/
def «89누4772-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := some 19860101, actDate := some 19860106,
    kind := .otherBenefit }

/-- 88누7248-1 (선고 19910528). [파기환송] 납세의무자가 출자자로서 피출자법인과 거래해도 특수관계 성립. 조세부담 부당감소는 환송심 심리. -/
def «88누7248-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := none, actDate := none,
    kind := .otherBenefit, relation := .counterpartySideOnly, rationality := .unexamined }

/-- 91누5440-1 (선고 19911227). 공동연대보증인인 이사의 부담부분을 구상하지 않고 대손처리. -/
def «91누5440-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := none, actDate := none,
    kind := .otherBenefit }

/-- 91누13571-3 (선고 19920922). 무상감자·증자는 9호 요건(1~8호에 준하는 이익분여)을 갖춰야 하는데 과세관청 증명 부족. -/
def «91누13571-3» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := some 19870101, actDate := some 19870907,
    kind := .capitalTxn, price := .notProven }

/-- 94누8013-1 (선고 19941223). [파기환송] 분양계약서상 토지가액을 시가로 단정한 것은 위법. 시가 증명 부족 방향. -/
def «94누8013-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := some 19910101, actDate := some 19900827,
    kind := .overpricedPurchase, price := .notProven }

/-- 97누195-1 (선고 19971114). 보충적 평가액(주당 1,412원)보다 높은 주당 1,495원에 양도. -/
def «97누195-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := none, actDate := some 19910920,
    kind := .underpricedTransfer, price := .amounts 4704784000 4981340000 }

/-- 2002구합28095-1 (선고 20030429). [서울행정법원] 실권주를 대표이사 아들이 인수했으나 신주인수권 포기에 경제적 합리성 있음. -/
def «2002구합28095-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := some 19960101, actDate := some 19961218,
    kind := .capitalTxn, rationality := .present "과중한 부채·이자 손금불산입 부담으로 신주인수 포기" }

/-- 2004누2804-1 (선고 20070621). [대전고법] 법인 비용으로 조성한 대표이사 토지를 조성 후 가격으로 매입. 지가상승분은 시가 초과. -/
def «2004누2804-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15797 },
    fyStart := some 19960101, actDate := some 19950825,
    kind := .overpricedPurchase, price := .amounts 1930880000 8700000000 }

/-- 판례 결론(대법원이 내린 부당행위계산 부인 여부). -/
def expected : List (String × Facts × Verdict) := [
  ("2002구합40514-1", «2002구합40514-1», deny),
  ("87누332-1", «87누332-1», undetermined),
  ("90누5504-1", «90누5504-1», deny),
  ("90누8374-1", «90누8374-1», deny),
  ("91누8555-1", «91누8555-1», noDeny),
  ("92누114-1", «92누114-1», deny),
  ("92누6211-1", «92누6211-1», deny),
  ("94누1913-1", «94누1913-1», deny),
  ("96누9966-1", «96누9966-1», noDeny),
  ("95누5301-1", «95누5301-1», noDeny),
  ("95누5301-2", «95누5301-2», noDeny),
  ("95누5301-3", «95누5301-3», noDeny),
  ("95누15476-3", «95누15476-3», deny),
  ("97누15821-1", «97누15821-1», deny),
  ("2024두34641-3", «2024두34641-3», noDeny),
  ("2000구4667-1", «2000구4667-1», deny),
  ("2000구4667-2", «2000구4667-2», deny),
  ("2008구합41335-1", «2008구합41335-1», deny),
  ("90누1014-2", «90누1014-2», noDeny),
  ("90누646-1-2", «90누646-1-2», noDeny),
  ("91누87-1", «91누87-1», deny),
  ("92누1971-1", «92누1971-1», deny),
  ("92누9012-1", «92누9012-1», deny),
  ("95누3589-1", «95누3589-1», noDeny),
  ("95누7260-1", «95누7260-1», deny),
  ("95누18697-1", «95누18697-1», deny),
  ("2001구419-1", «2001구419-1», deny),
  ("2010구합26056-1", «2010구합26056-1», noDeny),
  ("89누8095-1", «89누8095-1», noDeny),
  ("90누7432-1", «90누7432-1», deny),
  ("91누13205-1", «91누13205-1», noDeny),
  ("91누13205-2", «91누13205-2», deny),
  ("95누8751-1", «95누8751-1», noDeny),
  ("97누19229-1", «97누19229-1», deny),
  ("2022두42020-4", «2022두42020-4», noDeny),
  ("89누152-2-(3)", «89누152-2-(3)», noDeny),
  ("89누4772-1", «89누4772-1», deny),
  ("88누7248-1", «88누7248-1», deny),
  ("91누5440-1", «91누5440-1», deny),
  ("91누13571-3", «91누13571-3», noDeny),
  ("94누8013-1", «94누8013-1», noDeny),
  ("97누195-1", «97누195-1», noDeny),
  ("2002구합28095-1", «2002구합28095-1», noDeny),
  ("2004누2804-1", «2004누2804-1», deny)
]

theorem «2002구합40514-1_pass» : calibrated «2002구합40514-1» = deny := by decide
theorem «87누332-1_pass» : calibrated «87누332-1» = undetermined := by decide
theorem «90누5504-1_pass» : calibrated «90누5504-1» = deny := by decide
theorem «90누8374-1_pass» : calibrated «90누8374-1» = deny := by decide
theorem «91누8555-1_pass» : calibrated «91누8555-1» = noDeny := by decide
theorem «92누114-1_pass» : calibrated «92누114-1» = deny := by decide
theorem «92누6211-1_pass» : calibrated «92누6211-1» = deny := by decide
theorem «94누1913-1_pass» : calibrated «94누1913-1» = deny := by decide
theorem «96누9966-1_pass» : calibrated «96누9966-1» = noDeny := by decide
theorem «95누5301-1_pass» : calibrated «95누5301-1» = noDeny := by decide
theorem «95누5301-2_pass» : calibrated «95누5301-2» = noDeny := by decide
theorem «95누5301-3_pass» : calibrated «95누5301-3» = noDeny := by decide
theorem «95누15476-3_pass» : calibrated «95누15476-3» = deny := by decide
theorem «97누15821-1_pass» : calibrated «97누15821-1» = deny := by decide
theorem «2024두34641-3_pass» : calibrated «2024두34641-3» = noDeny := by decide
theorem «2000구4667-1_pass» : calibrated «2000구4667-1» = deny := by decide
theorem «2000구4667-2_pass» : calibrated «2000구4667-2» = deny := by decide
theorem «2008구합41335-1_pass» : calibrated «2008구합41335-1» = deny := by decide
theorem «90누1014-2_pass» : calibrated «90누1014-2» = noDeny := by decide
theorem «90누646-1-2_pass» : calibrated «90누646-1-2» = noDeny := by decide
theorem «91누87-1_pass» : calibrated «91누87-1» = deny := by decide
theorem «92누1971-1_pass» : calibrated «92누1971-1» = deny := by decide
theorem «92누9012-1_pass» : calibrated «92누9012-1» = deny := by decide
theorem «95누3589-1_pass» : calibrated «95누3589-1» = noDeny := by decide
theorem «95누7260-1_pass» : calibrated «95누7260-1» = deny := by decide
theorem «95누18697-1_pass» : calibrated «95누18697-1» = deny := by decide
theorem «2001구419-1_pass» : calibrated «2001구419-1» = deny := by decide
theorem «2010구합26056-1_pass» : calibrated «2010구합26056-1» = noDeny := by decide
theorem «89누8095-1_pass» : calibrated «89누8095-1» = noDeny := by decide
theorem «90누7432-1_pass» : calibrated «90누7432-1» = deny := by decide
theorem «91누13205-1_pass» : calibrated «91누13205-1» = noDeny := by decide
theorem «91누13205-2_fail» : calibrated «91누13205-2» ≠ deny := by decide
theorem «95누8751-1_pass» : calibrated «95누8751-1» = noDeny := by decide
theorem «97누19229-1_pass» : calibrated «97누19229-1» = deny := by decide
theorem «2022두42020-4_pass» : calibrated «2022두42020-4» = noDeny := by decide
theorem «89누152-2-(3)_pass» : calibrated «89누152-2-(3)» = noDeny := by decide
theorem «89누4772-1_pass» : calibrated «89누4772-1» = deny := by decide
theorem «88누7248-1_fail» : calibrated «88누7248-1» ≠ deny := by decide
theorem «91누5440-1_pass» : calibrated «91누5440-1» = deny := by decide
theorem «91누13571-3_pass» : calibrated «91누13571-3» = noDeny := by decide
theorem «94누8013-1_pass» : calibrated «94누8013-1» = noDeny := by decide
theorem «97누195-1_pass» : calibrated «97누195-1» = noDeny := by decide
theorem «2002구합28095-1_pass» : calibrated «2002구합28095-1» = noDeny := by decide
theorem «2004누2804-1_pass» : calibrated «2004누2804-1» = deny := by decide

end Holdout
end VJK.CIT52

import VerifiedJudgeKr.CIT52.Statute

/-!
# 보정용 판례 (2000~2014년 선고)

이 판례들로 `calibrated` 규칙의 요건을 채웠다. 사실관계 표는 `scripts/cit52_calibration.tsv`에서 생성한다.
각 쟁점마다 `calibrated`가 판례 결론을 재현한다는 theorem을 둔다.
`literal`(문언 규칙)이 재현하지 못하는 쟁점은 그 실패도 theorem으로 남겨 보정의 효과를 보인다.
-/

namespace VJK.CIT52
namespace Calibration

open Verdict

/-- 97누13184-1 (선고 20000211). 외국법인이 국내지점 영업을 자회사에 양도하며 오퍼수수료 채권 대가를 받지 않음. 불가피한 사정 없어 경제적 합리성 결여. -/
def «97누13184-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := some 19910101, actDate := none,
    kind := .underpricedTransfer, price := .deviates }

/-- 98두12055-1 (선고 20001110). 분양 실패한 계열사 골프회원권 매입은 무수익자산 매입. -/
def «98두12055-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := none, actDate := some 19920704,
    kind := .unprofitableAsset }

/-- 2000두5494-2 (선고 20001114). 공사미수금 추심 지연에 경제적 합리성 있음. -/
def «2000두5494-2» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 14080 },
    fyStart := none, actDate := some 19950216,
    kind := .delayedCollection, price := .deviates, rationality := .present "해외 현지법인 공사미수금 미추심에 정당한 사유" }

/-- 99두3423-1 (선고 20011023). 국외 특수관계자에 정상사용료율을 넘는 영화 사용료 지급. -/
def «99두3423-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 14468 },
    fyStart := some 19890701, actDate := none,
    kind := .overpricedBorrowing, price := .deviates }

/-- 99두3423-2 (선고 20011023). 정상가격 범위를 넘는 사용료. 시가 입증됨. -/
def «99두3423-2» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 14468 },
    fyStart := some 19890701, actDate := none,
    kind := .overpricedBorrowing, price := .deviates }

/-- 99두10131-2 (선고 20011127). 합작투자회사에 영업권을 대가 없이 넘긴 것에 경제적 합리성 있음. -/
def «99두10131-2» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := some 19930101, actDate := some 19931026,
    kind := .underpricedTransfer, price := .deviates, rationality := .present "합작투자 과정의 영업권 이전" }

/-- 2001두6715-1 (선고 20020531). 특수관계자로부터 상장주식 고가매입. -/
def «2001두6715-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := none, actDate := some 19971223,
    kind := .overpricedPurchase, price := .deviates }

/-- 2002두2581-1 (선고 20020827). 모회사가 자회사로부터 시세보다 높게 주식 매수. 구법 사건. -/
def «2002두2581-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := none, actDate := none,
    kind := .overpricedPurchase, price := .deviates, actBefore := some 19990101 }

/-- 2001두7268-1 (선고 20020904). 시가 19억여 원 광업권을 540억 원에 매입. -/
def «2001두7268-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := some 19950101, actDate := none,
    kind := .overpricedPurchase, price := .deviates }

/-- 2001두7268-2 (선고 20020904). 고율 차입하면서 특수관계자에 당좌대월이자율로 대여. -/
def «2001두7268-2» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := some 19950101, actDate := none,
    kind := .underpricedLending, price := .deviates }

/-- 2001두9394-1 (선고 20030613). 경영권 프리미엄이 붙은 거래가격은 시가가 아님(저가양도 판단은 잘못). -/
def «2001두9394-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := none, actDate := some 19950410,
    kind := .underpricedTransfer, price := .notProven }

/-- 2001두9394-2 (선고 20030613). 매각 예정 구단 주식을 특수관계자에 액면가로 넘긴 일련의 행위는 이익분여. -/
def «2001두9394-2» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := none, actDate := some 19950410,
    kind := .otherBenefit }

/-- 2002두1922-1 (선고 20030923). 특수관계자에 급유용역 약 10% 할인. 경제적 합리성 있음. -/
def «2002두1922-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := some 19930101, actDate := some 19930101,
    kind := .underpricedLending, price := .deviates, rationality := .present "대량 거래처 할인은 정상적 거래관행" }

/-- 2002두9995-1 (선고 20031212). 자회사 주식·사채를 1원에 양도. 보증채무 고려 시 합리적. -/
def «2002두9995-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := none, actDate := none,
    kind := .otherBenefit, rationality := .present "보증채무 위험을 끊기 위한 처분" }

/-- 2002두11479-2 (선고 20040213). 특수관계법인에 저리 대여, 수출대금 무상 부담. -/
def «2002두11479-2» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := none, actDate := none,
    kind := .underpricedLending, price := .deviates, actBefore := some 19990101 }

/-- 2002두7005-1 (선고 20040213). 구법: 신주 인수도 고가매입으로 부인 대상. -/
def «2002두7005-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := none, actDate := none,
    kind := .newShareOverpriced, price := .deviates }

/-- 2002두7005-2 (선고 20040213). 자본잠식 특수관계법인 신주를 액면가로 인수. 경제적 합리성 결여. -/
def «2002두7005-2» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := none, actDate := none,
    kind := .newShareOverpriced, price := .deviates }

/-- 2003두1059-2 (선고 20040709). 주주들로부터 골프장 토지 고가매입(감정가 기초 시가). -/
def «2003두1059-2» : Facts :=
  { citation := { lawBefore := some 4804, decreeBefore := some 14468 },
    fyStart := some 19920101, actDate := some 19920525,
    kind := .overpricedPurchase, price := .deviates }

/-- 2002두1588-1 (선고 20040923). 계열사·현지법인에 PX제품 저가 공급. -/
def «2002두1588-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := some 19960101, actDate := some 19960221,
    kind := .underpricedTransfer, price := .deviates }

/-- 2002두1588-2 (선고 20040923). 1996. 5. 공급거래는 시가보다 현저히 낮다고 볼 수 없음. -/
def «2002두1588-2» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := some 19960101, actDate := some 19960501,
    kind := .underpricedTransfer, price := .notProven }

/-- 2003두5235-1 (선고 20041015). 무상대여라는 증명책임은 과세관청에 있고 증명 부족. -/
def «2003두5235-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := some 19970101, actDate := some 19970104,
    kind := .underpricedLending, price := .notProven }

/-- 2003두9893-1 (선고 20041027). 현지법인 감자액을 장기차입금으로 전환하고 이자 미수취. -/
def «2003두9893-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := none, actDate := some 19930101,
    kind := .underpricedLending, price := .deviates }

/-- 2003두12493-1 (선고 20041027). 과세관청이 든 거래사례는 시가가 아님(시가 증명 실패). -/
def «2003두12493-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := none, actDate := none,
    kind := .underpricedTransfer, price := .notProven }

/-- 2003두15249-1 (선고 20050429). 합병하며 회수불능 채권을 장부가로 인수. 경제적 합리성 있음. -/
def «2003두15249-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := some 19980101, actDate := some 19980701,
    kind := .otherBenefit, rationality := .present "흡수합병에 따른 채권 승계" }

/-- 2003두13267-1 (선고 20060113). 목적사업과 무관해도 경제적 이익이 있으면 무수익자산 아님. -/
def «2003두13267-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := none, actDate := some 19970523,
    kind := .unprofitableAsset, assetUnprofitable := false }

/-- 2003두13267-2-가 (선고 20060113). 매입가가 제3자 간 거래가격보다 낮음. -/
def «2003두13267-2-가» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := none, actDate := some 19970523,
    kind := .overpricedPurchase, price := .withinMarket }

/-- 2003두13267-2-나 (선고 20060113). 주식 매입·담보제공이 이익분여 아님. -/
def «2003두13267-2-나» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := none, actDate := some 19970523,
    kind := .otherBenefit, rationality := .present "계열사 연대보증채무 부담 경감과 담보주식 회수로 채무 변제" }

/-- 2004두5904-1 (선고 20060126). 파산이 예견된 특수관계 회사 어음에 배서. -/
def «2004두5904-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := none, actDate := none,
    kind := .otherBenefit, actBefore := some 19990101 }

/-- 2004두14397-1 (선고 20060224). 사용인 주택자금 저리 대출이 무주택 사용인 예외에 해당하지 않음. -/
def «2004두14397-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := none, actDate := none,
    kind := .underpricedLending, price := .deviates, actBefore := some 19990101 }

/-- 2005두10163-1 (선고 20060224). [검토 정정] 담보대출 원칙 때문에 주택을 먼저 취득한 뒤 대부받아 취득자금을 갚았으면 무주택 사용인 예외에 해당(원심 수긍). -/
def «2005두10163-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := none, actDate := none,
    kind := .underpricedLending, price := .deviates, actBefore := some 19990101, exclusions := [.employeeHousing] }

/-- 2005두10163-2 (선고 20060224). [검토 정정] 주택 취득 후 대출신청한 사용인은 대출금이 취득자금 상환에 쓰였음을 법인이 증명해야 함. 증명 없이 예외를 인정한 원심 파기. -/
def «2005두10163-2» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := none, actDate := none,
    kind := .underpricedLending, price := .deviates, actBefore := some 19990101 }

/-- 2004두7993-1 (선고 20060511). 무연고지 근무자 사택보조금 무상대여는 사택 제공 예외에 준함. -/
def «2004두7993-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := none, actDate := some 19880601,
    kind := .underpricedLending, price := .deviates, exclusions := [.employeeHousing] }

/-- 2004두6211-2 (선고 20060713). 곧 받을 손실보상금을 뺀 저가로 대주주에게 주식 양도. -/
def «2004두6211-2» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := none, actDate := none,
    kind := .underpricedTransfer, price := .deviates, actBefore := some 20000101 }

/-- 2004두3724-2 (선고 20060908). 구입대행 용역 대가가 경제적 합리성 있음. -/
def «2004두3724-2» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := none, actDate := none,
    kind := .underpricedLending, price := .deviates, rationality := .present "실제 인건비 기준 대가" }

/-- 2004두8170-1 (선고 20060908). 주주들의 주금을 회사 차입금으로 대납. -/
def «2004두8170-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := some 19920101, actDate := none,
    kind := .underpricedLending, price := .deviates }

/-- 2006두125-1 (선고 20061110). 계열사 무상 채무보증과 대위변제 등 일련의 행위. -/
def «2006두125-1» : Facts :=
  { citation := { lawBefore := some 6293, decreeBefore := some 17033 },
    fyStart := none, actDate := some 19940702,
    kind := .otherBenefit }

/-- 2005두4731-1 (선고 20061123). 분할 전 회사 보증채무 대위변제는 원고 자신의 책임 이행. -/
def «2005두4731-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := some 20000101, actDate := none,
    kind := .underpricedLending, price := .deviates, rationality := .present "원고 자신의 연대책임 이행" }

/-- 2005두4731-2 (선고 20061123). 구상권 불행사가 부당행위 아님. -/
def «2005두4731-2» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := some 20000101, actDate := none,
    kind := .otherBenefit, rationality := .present "연대책임 범위 내 변제와 구상권 불행사" }

/-- 2005두5611-1 (선고 20070208). 특수관계 소멸 시까지 미회수 대여금이라는 사정만으로 부당행위 아님. -/
def «2005두5611-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 17457 },
    fyStart := none, actDate := none,
    kind := .delayedCollection, price := .deviates, rationality := .present "특수관계 소멸 시 미회수만으로는 부족" }

/-- 2005두10545-1 (선고 20070426). 감정가의 약 95%로 부동산 매도. -/
def «2005두10545-1» : Facts :=
  { citation := { lawBefore := some 6558, decreeBefore := some 17457 },
    fyStart := none, actDate := none,
    kind := .underpricedTransfer, price := .deviates, rationality := .present "감정가 약 95% 매도는 정상 범위" }

/-- 2006두8648-2 (선고 20070517). 유상증자 발행가액은 시가가 아님(시가 증명 실패). -/
def «2006두8648-2» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 17457 },
    fyStart := none, actDate := none,
    kind := .underpricedTransfer, price := .notProven }

/-- 2006두18522-1 (선고 20070906). 특수관계자 매체사용료 채권을 평균회수기간 넘게 미회수. -/
def «2006두18522-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 17826 },
    fyStart := none, actDate := none,
    kind := .delayedCollection, price := .deviates }

/-- 2005두9415-2 (선고 20070920). 당좌대월이자율 이상 수익률 약정은 시가 범위(구 시행령 제47조 제2항 단서). -/
def «2005두9415-2» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := some 19980101, actDate := some 19971114,
    kind := .underpricedLending, price := .withinMarket }

/-- 2006두1647-2 (선고 20070920). 약정 당시 당좌대월이자율 이상(13%)이면 시가 범위. -/
def «2006두1647-2» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := some 19980101, actDate := some 19971129,
    kind := .underpricedLending, price := .withinMarket }

/-- 2005두10767-1 (선고 20071129). 임대차보증금을 주고도 통상 연수비용을 지급. -/
def «2005두10767-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := none, actDate := none,
    kind := .otherBenefit, actBefore := some 20010101 }

/-- 2005두9552-1 (선고 20071129). 계약 해제 후 위약금·사용이익을 공제하지 않고 대금 반환. -/
def «2005두9552-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := some 19980101, actDate := none,
    kind := .otherBenefit }

/-- 2005두9552-2 (선고 20071129). 계약 해제 자체는 부당행위 아님. -/
def «2005두9552-2» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := some 19980101, actDate := none,
    kind := .otherBenefit, rationality := .present "채무불이행에 따른 계약 해제" }

/-- 2005두14257-3 (선고 20071213). 권리회복을 위한 신주인수권 반환. -/
def «2005두14257-3» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 17457 },
    fyStart := none, actDate := none,
    kind := .underpricedTransfer, price := .deviates, rationality := .present "침해된 권리 회복" }

/-- 2006두13831-1 (선고 20080529). 공유 특허권 사용료를 대주주에게 과다 지급. -/
def «2006두13831-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := some 19980101, actDate := some 19980101,
    kind := .overpricedBorrowing, price := .deviates }

/-- 2006두15530-2 (선고 20080925). 당좌대월이자율보다 낮은 후순위사채 인수. -/
def «2006두15530-2» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := none, actDate := some 19980930,
    kind := .underpricedLending, price := .deviates, - (facts에 actBefore := some 19981001) }

/-- 2006두19013-1 (선고 20081009). 특수관계 새마을금고 파견 임직원 인건비 부담. -/
def «2006두19013-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 15970 },
    fyStart := none, actDate := none,
    kind := .otherBenefit }

/-- 2006두19013-2 (선고 20081009). 무연고지 직원 전세보증금 무이자 대여는 사택 예외. -/
def «2006두19013-2» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 15970 },
    fyStart := none, actDate := none,
    kind := .underpricedLending, price := .deviates, exclusions := [.employeeHousing] }

/-- 2006두19013-3 (선고 20081009). 협찬금 2개월 어음 수령은 부당행위 아님. -/
def «2006두19013-3» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 15970 },
    fyStart := none, actDate := none,
    kind := .delayedCollection, price := .deviates, rationality := .present "업계 관행상 어음 수령" }

/-- 2006두11620-1 (선고 20081211). 특수관계 임차인에 인테리어 시설 무상 양도. -/
def «2006두11620-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 17826 },
    fyStart := none, actDate := none,
    kind := .underpricedTransfer, price := .deviates }

/-- 2006두11620-2 (선고 20081211). 점포 저가 임대(감정가 기준 적정 임료). -/
def «2006두11620-2» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 17826 },
    fyStart := none, actDate := none,
    kind := .underpricedLending, price := .deviates }

/-- 2006두19037-2 (선고 20090423). 고금리 차입하며 저리 예금을 특수관계법인 대출 담보로 제공. -/
def «2006두19037-2» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 19891 },
    fyStart := some 19980101, actDate := some 19980930,
    kind := .otherBenefit }

/-- 2006두11224-1 (선고 20090514). 자본잠식 회사가 예금을 특수관계법인 대출 담보로 제공. -/
def «2006두11224-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 19891 },
    fyStart := some 19990101, actDate := none,
    kind := .otherBenefit }

/-- 2007두4049-2 (선고 20090709). 리스료 총액 일시 지급 매수는 금전 무상대여. -/
def «2007두4049-2» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := some 19970101, actDate := some 19961108,
    kind := .underpricedLending, price := .deviates }

/-- 2007두16561-1 (선고 20091029). 구상금채권을 포기했으면 보유를 전제로 한 인정이자 불가. -/
def «2007두16561-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := some 20000101, actDate := some 19990810,
    kind := .delayedCollection, price := .deviates, claimHeld := false }

/-- 2007두5363-1 (선고 20091126). 구법: 실권주 액면가 고가인수. -/
def «2007두5363-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := some 19970101, actDate := some 19971202,
    kind := .newShareOverpriced, price := .deviates }

/-- 2007두15872-1 (선고 20091210). 자회사 정리절차·파산으로 특수관계가 소멸하지 않음. -/
def «2007두15872-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 19891 },
    fyStart := some 20020101, actDate := none,
    kind := .underpricedLending, price := .deviates }

/-- 2007두15872-3 (선고 20091210). 정리절차·파산 후에도 무상대여금 인정이자 익금산입. -/
def «2007두15872-3» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 19891 },
    fyStart := some 20020101, actDate := none,
    kind := .underpricedLending, price := .deviates }

/-- 2007두5646-1 (선고 20100114). 미국 특수관계법인 물품대금을 정당한 사유 없이 4년간 미회수. -/
def «2007두5646-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 21302 },
    fyStart := some 19980101, actDate := none,
    kind := .delayedCollection, price := .deviates, actBefore := some 20020101 }

/-- 2009두12822-1 (선고 20100114). 대여금 출자전환 방식의 실권주 인수는 경제적 합리성 있음. -/
def «2009두12822-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15970 },
    fyStart := none, actDate := none,
    kind := .newShareOverpriced, price := .deviates, rationality := .present "대여금 회수 위한 출자전환" }

/-- 2007두17892-1 (선고 20100211). 순자산가액 과대평가로 과세관청 시가 증명 실패. -/
def «2007두17892-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 17826 },
    fyStart := some 20000101, actDate := some 20000225,
    kind := .underpricedTransfer, price := .notProven }

/-- 2007두18017-5-1 (선고 20100325). 임차가보다 훨씬 낮게 특수관계 회사에 전대. -/
def «2007두18017-5-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := none, actDate := none,
    kind := .underpricedLending, price := .deviates, actBefore := some 20000101 }

/-- 2007두18017-5-2 (선고 20100325). 파견 직원 인건비 부담은 부당행위 아님. -/
def «2007두18017-5-2» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := none, actDate := none,
    kind := .otherBenefit, rationality := .present "해외 현지법인 파견 직원 인건비 부담에 사업상 필요" }

/-- 2007두14978-1 (선고 20100513). 법인 비용으로 조성한 대표이사 토지를 조성 후 감정가로 매입. -/
def «2007두14978-1» : Facts :=
  { citation := { lawBefore := some 5581, decreeBefore := some 15797 },
    fyStart := some 19960101, actDate := some 19960512,
    kind := .overpricedPurchase, price := .deviates }

/-- 2007두23309-1 (선고 20100527). 특수관계 시행사 공사대금 회수 지연. -/
def «2007두23309-1» : Facts :=
  { citation := { lawBefore := some 9267, decreeBefore := some 20619 },
    fyStart := some 20000101, actDate := some 19960810,
    kind := .delayedCollection, price := .deviates }

/-- 2007두26711-2-① (선고 20100527). 거래보증금 100억 원 지급은 부당행위 아님. -/
def «2007두26711-2-①» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := some 19970101, actDate := none,
    kind := .underpricedLending, price := .deviates, rationality := .present "공익재단의 정상적 거래보증금" }

/-- 2007두26711-2-② (선고 20100527). 특수관계 회사가 간접 혜택을 받은 것만으로 부당행위 아님. -/
def «2007두26711-2-②» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := some 19970101, actDate := none,
    kind := .otherBenefit, rationality := .present "자기 건물 공용부분 예술품 설치" }

/-- 2010두1484-2 (선고 20100527). 부여 당시 시가(6,238원)보다 높은 행사가격(6,300원)의 주식매수선택권은 저가양도 아님. -/
def «2010두1484-2» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 21302 },
    fyStart := none, actDate := none,
    kind := .underpricedTransfer, price := .amounts 6238 6300, actBefore := some 20000908 }

/-- 2008두15541-1 (선고 20101028). 완전자본잠식 자회사 회사채 취득은 업무무관 가지급금·저리 대여. -/
def «2008두15541-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 17457 },
    fyStart := some 19990101, actDate := none,
    kind := .otherBenefit, price := .deviates }

/-- 2008두15541-3 (선고 20101028). 회수 지연의 정당한 사유·경제적 합리성 미심리로 파기환송. -/
def «2008두15541-3» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 17457 },
    fyStart := some 19990101, actDate := none,
    kind := .delayedCollection, price := .deviates, rationality := .unexamined }

/-- 2008두8994-1 (선고 20101111). 특수관계 법인 신주를 액면가로 고가인수, 실권주주에 이익분여. -/
def «2008두8994-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 19328 },
    fyStart := none, actDate := none,
    kind := .newShareOverpriced, price := .deviates }

/-- 2008두8994-2 (선고 20101111). 증자 전후 1주당 가액이 모두 음수라 분여이익 없음. -/
def «2008두8994-2» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 19328 },
    fyStart := some 19990101, actDate := some 19991201,
    kind := .newShareOverpriced, benefitToRelated := false }

/-- 2008두9577-1-가 (선고 20110324). 비상장주식을 시가 45,100원보다 높은 56,300원에 매수. -/
def «2008두9577-1-가» : Facts :=
  { citation := { lawBefore := some 8831, decreeBefore := some 17457 },
    fyStart := some 19990101, actDate := some 19990708,
    kind := .overpricedPurchase, price := .amounts 45100 56300 175000 }

/-- 2008두150-1 (선고 20110721). 전원합의체: 특수관계는 납세의무자 기준. 상대방 기준 관계로는 부족. -/
def «2008두150-1» : Facts :=
  { citation := { lawBefore := some 10423, decreeBefore := some 17826 },
    fyStart := some 19990101, actDate := none,
    kind := .underpricedTransfer, price := .deviates, relation := .counterpartySideOnly }

/-- 2010두19294-1-(2) (선고 20121129). 당좌대출이자율보다 낮은 8% 교환사채 인수가 부당행위 아님. -/
def «2010두19294-1-(2)» : Facts :=
  { citation := { lawBefore := some 10423, decreeBefore := some 19328 },
    fyStart := some 20010101, actDate := some 20010607,
    kind := .underpricedLending, price := .notProven, rationality := .present "교환사채 인수 조건의 합리성" }

/-- 2012두27091-1 (선고 20130509). 감자 목적 자기주식 매매일 여지. 거래 경위 미심리로 파기환송. -/
def «2012두27091-1» : Facts :=
  { citation := { lawBefore := some 10423, decreeBefore := some 22577 },
    fyStart := some 20050101, actDate := some 20040531,
    kind := .underpricedLending, price := .deviates, rationality := .unexamined }

/-- 2013두10335-1 (선고 20130927). 사업 포괄양수는 전체 시가로 봐야 하고 그 증명 부족. -/
def «2013두10335-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := none, actDate := none,
    kind := .overpricedPurchase, price := .notProven }

/-- 2010두4599-2-가 (선고 20131031). 소멸시효 완성 후에는 채권 보유 전제가 없어 인정이자 불가. -/
def «2010두4599-2-가» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 18706 },
    fyStart := some 19990101, actDate := none,
    kind := .delayedCollection, price := .deviates, claimHeld := false }

/-- 2010두4599-원고5 (선고 20131031). [검토 추가] 특수관계 학교법인에 연구개발비 명목으로 준 1억 원은 기부금이 아니라 대여금이고 인정이자 익금산입 적법. -/
def «2010두4599-원고5» : Facts :=
  { citation := { lawBefore := none, decreeBefore := some 18706 },
    fyStart := some 19990101, actDate := none,
    kind := .underpricedLending, price := .deviates }

/-- 2013두12645-2 (선고 20131128). 비영리법인 고유목적사업 거래에는 부당행위계산 부인 불가. -/
def «2013두12645-2» : Facts :=
  { citation := { lawBefore := some 10423, decreeBefore := some 21302 },
    fyStart := some 20050101, actDate := some 20040101,
    kind := .underpricedLending, price := .deviates, nonprofitOwnPurpose := true }

/-- 2011두1832-1 (선고 20131226). 주주라는 사정만으로 자회사가 특수관계인 아님(납세의무자 기준). -/
def «2011두1832-1» : Facts :=
  { citation := { lawBefore := some 7838, decreeBefore := some 17457 },
    fyStart := some 20010101, actDate := some 20010621,
    kind := .newShareOverpriced, price := .deviates, relation := .counterpartySideOnly }

/-- 2013두20127-2 (선고 20140410). 특수관계 없는 시행사로부터 분양받음. -/
def «2013두20127-2» : Facts :=
  { citation := { lawBefore := some 11128, decreeBefore := some 21302 },
    fyStart := some 20070101, actDate := some 20071210,
    kind := .unprofitableAsset, relation := .none, rationality := .present "분양받은 자산의 사업상 필요", assetUnprofitable := false }

/-- 2012두23488-1 (선고 20140626). 신주 고가인수는 제1호·제9호가 아니라 제8호 나목으로만 부인. -/
def «2012두23488-1» : Facts :=
  { citation := { lawBefore := some 7838, decreeBefore := some 19891 },
    fyStart := none, actDate := none,
    kind := .newShareOverpriced, price := .deviates, benefitToRelated := false }

/-- 2014두4719-2 (선고 20140826). 특수관계자 공사미수금을 정당한 사유 없이 회수 지연. -/
def «2014두4719-2» : Facts :=
  { citation := { lawBefore := some 10423, decreeBefore := some 22035 },
    fyStart := some 20070101, actDate := none,
    kind := .delayedCollection, price := .deviates }

/-- 2014두4719-3 (선고 20140826). 가중평균차입이자율로 이자율을 낮춘 것은 부당행위 아님. -/
def «2014두4719-3» : Facts :=
  { citation := { lawBefore := some 10423, decreeBefore := some 22035 },
    fyStart := some 20070101, actDate := some 20070102,
    kind := .underpricedLending, price := .withinMarket, rationality := .present "개정된 시가 이자율에 맞춘 조정" }

/-- 2014두40517-1 (선고 20141211). 과세관청 시가 산정 전제 증명 부족. -/
def «2014두40517-1» : Facts :=
  { citation := { lawBefore := none, decreeBefore := none },
    fyStart := none, actDate := none,
    kind := .otherBenefit, price := .notProven }

/-- 판례 결론(대법원이 내린 부당행위계산 부인 여부). -/
def expected : List (String × Facts × Verdict) := [
  ("97누13184-1", «97누13184-1», deny),
  ("98두12055-1", «98두12055-1», deny),
  ("2000두5494-2", «2000두5494-2», noDeny),
  ("99두3423-1", «99두3423-1», deny),
  ("99두3423-2", «99두3423-2», deny),
  ("99두10131-2", «99두10131-2», noDeny),
  ("2001두6715-1", «2001두6715-1», deny),
  ("2002두2581-1", «2002두2581-1», deny),
  ("2001두7268-1", «2001두7268-1», deny),
  ("2001두7268-2", «2001두7268-2», deny),
  ("2001두9394-1", «2001두9394-1», noDeny),
  ("2001두9394-2", «2001두9394-2», deny),
  ("2002두1922-1", «2002두1922-1», noDeny),
  ("2002두9995-1", «2002두9995-1», noDeny),
  ("2002두11479-2", «2002두11479-2», deny),
  ("2002두7005-1", «2002두7005-1», deny),
  ("2002두7005-2", «2002두7005-2», deny),
  ("2003두1059-2", «2003두1059-2», deny),
  ("2002두1588-1", «2002두1588-1», deny),
  ("2002두1588-2", «2002두1588-2», noDeny),
  ("2003두5235-1", «2003두5235-1», noDeny),
  ("2003두9893-1", «2003두9893-1», deny),
  ("2003두12493-1", «2003두12493-1», noDeny),
  ("2003두15249-1", «2003두15249-1», noDeny),
  ("2003두13267-1", «2003두13267-1», noDeny),
  ("2003두13267-2-가", «2003두13267-2-가», noDeny),
  ("2003두13267-2-나", «2003두13267-2-나», noDeny),
  ("2004두5904-1", «2004두5904-1», deny),
  ("2004두14397-1", «2004두14397-1», deny),
  ("2005두10163-1", «2005두10163-1», noDeny),
  ("2005두10163-2", «2005두10163-2», deny),
  ("2004두7993-1", «2004두7993-1», noDeny),
  ("2004두6211-2", «2004두6211-2», deny),
  ("2004두3724-2", «2004두3724-2», noDeny),
  ("2004두8170-1", «2004두8170-1», deny),
  ("2006두125-1", «2006두125-1», deny),
  ("2005두4731-1", «2005두4731-1», noDeny),
  ("2005두4731-2", «2005두4731-2», noDeny),
  ("2005두5611-1", «2005두5611-1», noDeny),
  ("2005두10545-1", «2005두10545-1», noDeny),
  ("2006두8648-2", «2006두8648-2», noDeny),
  ("2006두18522-1", «2006두18522-1», deny),
  ("2005두9415-2", «2005두9415-2», noDeny),
  ("2006두1647-2", «2006두1647-2», noDeny),
  ("2005두10767-1", «2005두10767-1», deny),
  ("2005두9552-1", «2005두9552-1», deny),
  ("2005두9552-2", «2005두9552-2», noDeny),
  ("2005두14257-3", «2005두14257-3», noDeny),
  ("2006두13831-1", «2006두13831-1», deny),
  ("2006두15530-2", «2006두15530-2», deny),
  ("2006두19013-1", «2006두19013-1», deny),
  ("2006두19013-2", «2006두19013-2», noDeny),
  ("2006두19013-3", «2006두19013-3», noDeny),
  ("2006두11620-1", «2006두11620-1», deny),
  ("2006두11620-2", «2006두11620-2», deny),
  ("2006두19037-2", «2006두19037-2», deny),
  ("2006두11224-1", «2006두11224-1», deny),
  ("2007두4049-2", «2007두4049-2», deny),
  ("2007두16561-1", «2007두16561-1», noDeny),
  ("2007두5363-1", «2007두5363-1», deny),
  ("2007두15872-1", «2007두15872-1», deny),
  ("2007두15872-3", «2007두15872-3», deny),
  ("2007두5646-1", «2007두5646-1», deny),
  ("2009두12822-1", «2009두12822-1», noDeny),
  ("2007두17892-1", «2007두17892-1», noDeny),
  ("2007두18017-5-1", «2007두18017-5-1», deny),
  ("2007두18017-5-2", «2007두18017-5-2», noDeny),
  ("2007두14978-1", «2007두14978-1», deny),
  ("2007두23309-1", «2007두23309-1», deny),
  ("2007두26711-2-①", «2007두26711-2-①», noDeny),
  ("2007두26711-2-②", «2007두26711-2-②», noDeny),
  ("2010두1484-2", «2010두1484-2», noDeny),
  ("2008두15541-1", «2008두15541-1», deny),
  ("2008두15541-3", «2008두15541-3», undetermined),
  ("2008두8994-1", «2008두8994-1», deny),
  ("2008두8994-2", «2008두8994-2», noDeny),
  ("2008두9577-1-가", «2008두9577-1-가», deny),
  ("2008두150-1", «2008두150-1», noDeny),
  ("2010두19294-1-(2)", «2010두19294-1-(2)», noDeny),
  ("2012두27091-1", «2012두27091-1», undetermined),
  ("2013두10335-1", «2013두10335-1», noDeny),
  ("2010두4599-2-가", «2010두4599-2-가», noDeny),
  ("2010두4599-원고5", «2010두4599-원고5», deny),
  ("2013두12645-2", «2013두12645-2», noDeny),
  ("2011두1832-1", «2011두1832-1», noDeny),
  ("2013두20127-2", «2013두20127-2», noDeny),
  ("2012두23488-1", «2012두23488-1», noDeny),
  ("2014두4719-2", «2014두4719-2», deny),
  ("2014두4719-3", «2014두4719-3», noDeny),
  ("2014두40517-1", «2014두40517-1», noDeny)
]

theorem «97누13184-1_calibrated» : calibrated «97누13184-1» = deny := by decide
theorem «98두12055-1_calibrated» : calibrated «98두12055-1» = deny := by decide
theorem «2000두5494-2_calibrated» : calibrated «2000두5494-2» = noDeny := by decide
theorem «99두3423-1_calibrated» : calibrated «99두3423-1» = deny := by decide
theorem «99두3423-2_calibrated» : calibrated «99두3423-2» = deny := by decide
theorem «99두10131-2_calibrated» : calibrated «99두10131-2» = noDeny := by decide
theorem «2001두6715-1_calibrated» : calibrated «2001두6715-1» = deny := by decide
theorem «2002두2581-1_calibrated» : calibrated «2002두2581-1» = deny := by decide
theorem «2001두7268-1_calibrated» : calibrated «2001두7268-1» = deny := by decide
theorem «2001두7268-2_calibrated» : calibrated «2001두7268-2» = deny := by decide
theorem «2001두9394-1_calibrated» : calibrated «2001두9394-1» = noDeny := by decide
theorem «2001두9394-2_calibrated» : calibrated «2001두9394-2» = deny := by decide
theorem «2002두1922-1_calibrated» : calibrated «2002두1922-1» = noDeny := by decide
theorem «2002두9995-1_calibrated» : calibrated «2002두9995-1» = noDeny := by decide
theorem «2002두11479-2_calibrated» : calibrated «2002두11479-2» = deny := by decide
theorem «2002두7005-1_calibrated» : calibrated «2002두7005-1» = deny := by decide
theorem «2002두7005-2_calibrated» : calibrated «2002두7005-2» = deny := by decide
theorem «2003두1059-2_calibrated» : calibrated «2003두1059-2» = deny := by decide
theorem «2002두1588-1_calibrated» : calibrated «2002두1588-1» = deny := by decide
theorem «2002두1588-2_calibrated» : calibrated «2002두1588-2» = noDeny := by decide
theorem «2003두5235-1_calibrated» : calibrated «2003두5235-1» = noDeny := by decide
theorem «2003두9893-1_calibrated» : calibrated «2003두9893-1» = deny := by decide
theorem «2003두12493-1_calibrated» : calibrated «2003두12493-1» = noDeny := by decide
theorem «2003두15249-1_calibrated» : calibrated «2003두15249-1» = noDeny := by decide
theorem «2003두13267-1_calibrated» : calibrated «2003두13267-1» = noDeny := by decide
theorem «2003두13267-2-가_calibrated» : calibrated «2003두13267-2-가» = noDeny := by decide
theorem «2003두13267-2-나_calibrated» : calibrated «2003두13267-2-나» = noDeny := by decide
theorem «2004두5904-1_calibrated» : calibrated «2004두5904-1» = deny := by decide
theorem «2004두14397-1_calibrated» : calibrated «2004두14397-1» = deny := by decide
theorem «2005두10163-1_calibrated» : calibrated «2005두10163-1» = noDeny := by decide
theorem «2005두10163-2_calibrated» : calibrated «2005두10163-2» = deny := by decide
theorem «2004두7993-1_calibrated» : calibrated «2004두7993-1» = noDeny := by decide
theorem «2004두6211-2_calibrated» : calibrated «2004두6211-2» = deny := by decide
theorem «2004두3724-2_calibrated» : calibrated «2004두3724-2» = noDeny := by decide
theorem «2004두8170-1_calibrated» : calibrated «2004두8170-1» = deny := by decide
theorem «2006두125-1_calibrated» : calibrated «2006두125-1» = deny := by decide
theorem «2005두4731-1_calibrated» : calibrated «2005두4731-1» = noDeny := by decide
theorem «2005두4731-2_calibrated» : calibrated «2005두4731-2» = noDeny := by decide
theorem «2005두5611-1_calibrated» : calibrated «2005두5611-1» = noDeny := by decide
theorem «2005두10545-1_calibrated» : calibrated «2005두10545-1» = noDeny := by decide
theorem «2006두8648-2_calibrated» : calibrated «2006두8648-2» = noDeny := by decide
theorem «2006두18522-1_calibrated» : calibrated «2006두18522-1» = deny := by decide
theorem «2005두9415-2_calibrated» : calibrated «2005두9415-2» = noDeny := by decide
theorem «2006두1647-2_calibrated» : calibrated «2006두1647-2» = noDeny := by decide
theorem «2005두10767-1_calibrated» : calibrated «2005두10767-1» = deny := by decide
theorem «2005두9552-1_calibrated» : calibrated «2005두9552-1» = deny := by decide
theorem «2005두9552-2_calibrated» : calibrated «2005두9552-2» = noDeny := by decide
theorem «2005두14257-3_calibrated» : calibrated «2005두14257-3» = noDeny := by decide
theorem «2006두13831-1_calibrated» : calibrated «2006두13831-1» = deny := by decide
theorem «2006두15530-2_calibrated» : calibrated «2006두15530-2» = deny := by decide
theorem «2006두19013-1_calibrated» : calibrated «2006두19013-1» = deny := by decide
theorem «2006두19013-2_calibrated» : calibrated «2006두19013-2» = noDeny := by decide
theorem «2006두19013-3_calibrated» : calibrated «2006두19013-3» = noDeny := by decide
theorem «2006두11620-1_calibrated» : calibrated «2006두11620-1» = deny := by decide
theorem «2006두11620-2_calibrated» : calibrated «2006두11620-2» = deny := by decide
theorem «2006두19037-2_calibrated» : calibrated «2006두19037-2» = deny := by decide
theorem «2006두11224-1_calibrated» : calibrated «2006두11224-1» = deny := by decide
theorem «2007두4049-2_calibrated» : calibrated «2007두4049-2» = deny := by decide
theorem «2007두16561-1_calibrated» : calibrated «2007두16561-1» = noDeny := by decide
theorem «2007두5363-1_calibrated» : calibrated «2007두5363-1» = deny := by decide
theorem «2007두15872-1_calibrated» : calibrated «2007두15872-1» = deny := by decide
theorem «2007두15872-3_calibrated» : calibrated «2007두15872-3» = deny := by decide
theorem «2007두5646-1_calibrated» : calibrated «2007두5646-1» = deny := by decide
theorem «2009두12822-1_calibrated» : calibrated «2009두12822-1» = noDeny := by decide
theorem «2007두17892-1_calibrated» : calibrated «2007두17892-1» = noDeny := by decide
theorem «2007두18017-5-1_calibrated» : calibrated «2007두18017-5-1» = deny := by decide
theorem «2007두18017-5-2_calibrated» : calibrated «2007두18017-5-2» = noDeny := by decide
theorem «2007두14978-1_calibrated» : calibrated «2007두14978-1» = deny := by decide
theorem «2007두23309-1_calibrated» : calibrated «2007두23309-1» = deny := by decide
theorem «2007두26711-2-①_calibrated» : calibrated «2007두26711-2-①» = noDeny := by decide
theorem «2007두26711-2-②_calibrated» : calibrated «2007두26711-2-②» = noDeny := by decide
theorem «2010두1484-2_calibrated» : calibrated «2010두1484-2» = noDeny := by decide
theorem «2008두15541-1_calibrated» : calibrated «2008두15541-1» = deny := by decide
theorem «2008두15541-3_calibrated» : calibrated «2008두15541-3» = undetermined := by decide
theorem «2008두8994-1_calibrated» : calibrated «2008두8994-1» = deny := by decide
theorem «2008두8994-2_calibrated» : calibrated «2008두8994-2» = noDeny := by decide
theorem «2008두9577-1-가_calibrated» : calibrated «2008두9577-1-가» = deny := by decide
theorem «2008두150-1_calibrated» : calibrated «2008두150-1» = noDeny := by decide
theorem «2010두19294-1-(2)_calibrated» : calibrated «2010두19294-1-(2)» = noDeny := by decide
theorem «2012두27091-1_calibrated» : calibrated «2012두27091-1» = undetermined := by decide
theorem «2013두10335-1_calibrated» : calibrated «2013두10335-1» = noDeny := by decide
theorem «2010두4599-2-가_calibrated» : calibrated «2010두4599-2-가» = noDeny := by decide
theorem «2010두4599-원고5_calibrated» : calibrated «2010두4599-원고5» = deny := by decide
theorem «2013두12645-2_calibrated» : calibrated «2013두12645-2» = noDeny := by decide
theorem «2011두1832-1_calibrated» : calibrated «2011두1832-1» = noDeny := by decide
theorem «2013두20127-2_calibrated» : calibrated «2013두20127-2» = noDeny := by decide
theorem «2012두23488-1_calibrated» : calibrated «2012두23488-1» = noDeny := by decide
theorem «2014두4719-2_calibrated» : calibrated «2014두4719-2» = deny := by decide
theorem «2014두4719-3_calibrated» : calibrated «2014두4719-3» = noDeny := by decide
theorem «2014두40517-1_calibrated» : calibrated «2014두40517-1» = noDeny := by decide

theorem «97누13184-1_literal» : literal «97누13184-1» = deny := by decide
theorem «98두12055-1_literal» : literal «98두12055-1» = deny := by decide
theorem «2000두5494-2_literal_fails» : literal «2000두5494-2» ≠ noDeny := by decide
theorem «99두3423-1_literal» : literal «99두3423-1» = deny := by decide
theorem «99두3423-2_literal» : literal «99두3423-2» = deny := by decide
theorem «99두10131-2_literal_fails» : literal «99두10131-2» ≠ noDeny := by decide
theorem «2001두6715-1_literal» : literal «2001두6715-1» = deny := by decide
theorem «2002두2581-1_literal» : literal «2002두2581-1» = deny := by decide
theorem «2001두7268-1_literal» : literal «2001두7268-1» = deny := by decide
theorem «2001두7268-2_literal» : literal «2001두7268-2» = deny := by decide
theorem «2001두9394-1_literal_fails» : literal «2001두9394-1» ≠ noDeny := by decide
theorem «2001두9394-2_literal» : literal «2001두9394-2» = deny := by decide
theorem «2002두1922-1_literal_fails» : literal «2002두1922-1» ≠ noDeny := by decide
theorem «2002두9995-1_literal_fails» : literal «2002두9995-1» ≠ noDeny := by decide
theorem «2002두11479-2_literal» : literal «2002두11479-2» = deny := by decide
theorem «2002두7005-1_literal» : literal «2002두7005-1» = deny := by decide
theorem «2002두7005-2_literal» : literal «2002두7005-2» = deny := by decide
theorem «2003두1059-2_literal» : literal «2003두1059-2» = deny := by decide
theorem «2002두1588-1_literal» : literal «2002두1588-1» = deny := by decide
theorem «2002두1588-2_literal_fails» : literal «2002두1588-2» ≠ noDeny := by decide
theorem «2003두5235-1_literal_fails» : literal «2003두5235-1» ≠ noDeny := by decide
theorem «2003두9893-1_literal» : literal «2003두9893-1» = deny := by decide
theorem «2003두12493-1_literal_fails» : literal «2003두12493-1» ≠ noDeny := by decide
theorem «2003두15249-1_literal_fails» : literal «2003두15249-1» ≠ noDeny := by decide
theorem «2003두13267-1_literal_fails» : literal «2003두13267-1» ≠ noDeny := by decide
theorem «2003두13267-2-가_literal» : literal «2003두13267-2-가» = noDeny := by decide
theorem «2003두13267-2-나_literal_fails» : literal «2003두13267-2-나» ≠ noDeny := by decide
theorem «2004두5904-1_literal» : literal «2004두5904-1» = deny := by decide
theorem «2004두14397-1_literal» : literal «2004두14397-1» = deny := by decide
theorem «2005두10163-1_literal» : literal «2005두10163-1» = noDeny := by decide
theorem «2005두10163-2_literal» : literal «2005두10163-2» = deny := by decide
theorem «2004두7993-1_literal» : literal «2004두7993-1» = noDeny := by decide
theorem «2004두6211-2_literal» : literal «2004두6211-2» = deny := by decide
theorem «2004두3724-2_literal_fails» : literal «2004두3724-2» ≠ noDeny := by decide
theorem «2004두8170-1_literal» : literal «2004두8170-1» = deny := by decide
theorem «2006두125-1_literal» : literal «2006두125-1» = deny := by decide
theorem «2005두4731-1_literal_fails» : literal «2005두4731-1» ≠ noDeny := by decide
theorem «2005두4731-2_literal_fails» : literal «2005두4731-2» ≠ noDeny := by decide
theorem «2005두5611-1_literal_fails» : literal «2005두5611-1» ≠ noDeny := by decide
theorem «2005두10545-1_literal_fails» : literal «2005두10545-1» ≠ noDeny := by decide
theorem «2006두8648-2_literal_fails» : literal «2006두8648-2» ≠ noDeny := by decide
theorem «2006두18522-1_literal» : literal «2006두18522-1» = deny := by decide
theorem «2005두9415-2_literal» : literal «2005두9415-2» = noDeny := by decide
theorem «2006두1647-2_literal» : literal «2006두1647-2» = noDeny := by decide
theorem «2005두10767-1_literal» : literal «2005두10767-1» = deny := by decide
theorem «2005두9552-1_literal» : literal «2005두9552-1» = deny := by decide
theorem «2005두9552-2_literal_fails» : literal «2005두9552-2» ≠ noDeny := by decide
theorem «2005두14257-3_literal_fails» : literal «2005두14257-3» ≠ noDeny := by decide
theorem «2006두13831-1_literal» : literal «2006두13831-1» = deny := by decide
theorem «2006두15530-2_literal» : literal «2006두15530-2» = deny := by decide
theorem «2006두19013-1_literal» : literal «2006두19013-1» = deny := by decide
theorem «2006두19013-2_literal» : literal «2006두19013-2» = noDeny := by decide
theorem «2006두19013-3_literal_fails» : literal «2006두19013-3» ≠ noDeny := by decide
theorem «2006두11620-1_literal» : literal «2006두11620-1» = deny := by decide
theorem «2006두11620-2_literal» : literal «2006두11620-2» = deny := by decide
theorem «2006두19037-2_literal» : literal «2006두19037-2» = deny := by decide
theorem «2006두11224-1_literal» : literal «2006두11224-1» = deny := by decide
theorem «2007두4049-2_literal» : literal «2007두4049-2» = deny := by decide
theorem «2007두16561-1_literal_fails» : literal «2007두16561-1» ≠ noDeny := by decide
theorem «2007두5363-1_literal» : literal «2007두5363-1» = deny := by decide
theorem «2007두15872-1_literal» : literal «2007두15872-1» = deny := by decide
theorem «2007두15872-3_literal» : literal «2007두15872-3» = deny := by decide
theorem «2007두5646-1_literal» : literal «2007두5646-1» = deny := by decide
theorem «2009두12822-1_literal_fails» : literal «2009두12822-1» ≠ noDeny := by decide
theorem «2007두17892-1_literal_fails» : literal «2007두17892-1» ≠ noDeny := by decide
theorem «2007두18017-5-1_literal» : literal «2007두18017-5-1» = deny := by decide
theorem «2007두18017-5-2_literal_fails» : literal «2007두18017-5-2» ≠ noDeny := by decide
theorem «2007두14978-1_literal» : literal «2007두14978-1» = deny := by decide
theorem «2007두23309-1_literal» : literal «2007두23309-1» = deny := by decide
theorem «2007두26711-2-①_literal_fails» : literal «2007두26711-2-①» ≠ noDeny := by decide
theorem «2007두26711-2-②_literal_fails» : literal «2007두26711-2-②» ≠ noDeny := by decide
theorem «2010두1484-2_literal» : literal «2010두1484-2» = noDeny := by decide
theorem «2008두15541-1_literal» : literal «2008두15541-1» = deny := by decide
theorem «2008두15541-3_literal_fails» : literal «2008두15541-3» ≠ undetermined := by decide
theorem «2008두8994-1_literal» : literal «2008두8994-1» = deny := by decide
theorem «2008두8994-2_literal_fails» : literal «2008두8994-2» ≠ noDeny := by decide
theorem «2008두9577-1-가_literal» : literal «2008두9577-1-가» = deny := by decide
theorem «2008두150-1_literal_fails» : literal «2008두150-1» ≠ noDeny := by decide
theorem «2010두19294-1-(2)_literal_fails» : literal «2010두19294-1-(2)» ≠ noDeny := by decide
theorem «2012두27091-1_literal_fails» : literal «2012두27091-1» ≠ undetermined := by decide
theorem «2013두10335-1_literal_fails» : literal «2013두10335-1» ≠ noDeny := by decide
theorem «2010두4599-2-가_literal_fails» : literal «2010두4599-2-가» ≠ noDeny := by decide
theorem «2010두4599-원고5_literal» : literal «2010두4599-원고5» = deny := by decide
theorem «2013두12645-2_literal_fails» : literal «2013두12645-2» ≠ noDeny := by decide
theorem «2011두1832-1_literal_fails» : literal «2011두1832-1» ≠ noDeny := by decide
theorem «2013두20127-2_literal» : literal «2013두20127-2» = noDeny := by decide
theorem «2012두23488-1_literal_fails» : literal «2012두23488-1» ≠ noDeny := by decide
theorem «2014두4719-2_literal» : literal «2014두4719-2» = deny := by decide
theorem «2014두4719-3_literal» : literal «2014두4719-3» = noDeny := by decide
theorem «2014두40517-1_literal_fails» : literal «2014두40517-1» ≠ noDeny := by decide

end Calibration
end VJK.CIT52

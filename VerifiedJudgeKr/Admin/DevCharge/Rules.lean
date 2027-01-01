import VerifiedJudgeKr.Basic

/-!
# 개발부담금(개발이익환수법 제5조~제14조)과 학교용지부담금(학교용지 확보 특례법 제5조) (명제 규칙)

조문 원문은 싣지 않는다. 버전과 부칙을 무엇으로 확인했는지는 `docs/devcharge5/versions.md`에 적는다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 인가일, 면적, 지목이 바뀌었는지, 준공 전에 분양했는지처럼 판결문이 직접 말하는 것.
   모르는 값은 `none`이다. `Option Bool`의 `some false`는 법원이 "아니다"라고 인정한 것이고 `none`과 다르다.
2. **평가적 원시 술어**(`World`의 `Prop` 필드): 원자 사실로 풀지 못한 판단. 판례 파일의 `Assessments`에만 쓴다.
3. **법령 규칙**(이 파일의 `def`). 판례 법리에서 온 것은 `[법리]`로 표시하고 출처를 `rules.json`에 적는다.

판례 정리는 `Findings w`를 만족하는 모든 `w`에 관한 것이라, 판결문이 말하지 않은 필드는 `none`이 아니라 임의의 값이다.
그래서 침묵에서는 `Covered`도 `¬ Covered`도 나오지 않는다. 다만 `필드 = none`을 전제로 적으면 `¬ Covered` 같은 부정이
저절로 서므로 그런 전제는 쓰지 않는다(`rules.json`의 `whole_text_fields`가 비어 있다). 요건 하나만 판단한 쟁점은
약한 목표로 따로 센다.

다루지 않는 것: 토지보상·환매, 재건축 조합의 설립·운영, 양도소득세·취득세, 가산금·체납처분, 처분의 당연무효,
표준지 선정과 비준율(지가 산정의 당부), 부담금 액수의 계산. 사람 검토 전이다.
-/

namespace VJK.Admin.DevCharge

/-! ## 원자 사실의 어휘 -/

/-- 개발부담금 처분이 근거로 삼은 사업의 종류(법 제5조 제1항, 시행령 제4조 별표 1). -/
inductive ProjectKind
  /-- 허가 등을 받아 토지의 형질을 바꾸는 대지·공장용지 조성(토지형질변경, 농지·산지 전용). -/
  | landForming
  /-- 사업계획승인을 받은 주택건설사업(제1호 택지개발사업에 포함된다). -/
  | housing
  /-- 건축물의 건축으로 사실상 또는 공부상 지목이 바뀌는 사업(구 제10호, 현행 제7호). -/
  | landCategory
  /-- 별표 1의 그 밖의 항목(산업단지, 물류시설, 골프장 등)에 해당하는지가 문제 된 사업. -/
  | otherItem
  deriving Repr, DecidableEq

/-- 사업 대상 토지가 있는 지역(시행령 제4조 제1항 각 호). -/
inductive Zone
  /-- 특별시·광역시(직할시)·특별자치시의 도시지역(도시계획구역). -/
  | metroUrban
  /-- 그 밖의 도시지역(도시계획구역). -/
  | otherUrban
  /-- 개발제한구역에서 지정 당시부터의 소유자가 시행. -/
  | greenbeltOwner
  /-- 도시지역(도시계획구역) 밖(1996. 12. 31. 전에 인가받은 사업이면 특별시·직할시 밖이기도 해야 한다. 그때 제1호는 특별시·직할시 전역이었다). -/
  | nonUrban
  deriving Repr, DecidableEq

/-- 지목변경 사업에서 건축한 건축물의 용도(시행규칙 제3조의2 제2항 별표 2의 건축물인지를 가리는 사실). -/
inductive BuildingUse
  /-- 근린생활시설. -/
  | neighborhood
  /-- 일반업무시설. -/
  | generalOffice
  /-- 주유소. -/
  | gasStation
  /-- 창고. -/
  | warehouse
  /-- 그 밖의 용도. -/
  | other
  deriving Repr, DecidableEq

/-- 부과처분의 상대방이 그 사업에서 가진 지위(사실). -/
inductive Position
  /-- 자기 토지에서 사업을 시행했다. -/
  | ownerOperator
  /-- 신탁계약에 따라 토지의 소유권이전등기를 받고 그 토지에서 사업을 시행한 수탁자다. -/
  | registeredTrustee
  /-- 남의 토지를 빌려(임차, 사용승낙) 사업을 시행했다. -/
  | borrowerOperator
  /-- 자기 토지를 남이 빌려 사업을 시행했다. -/
  | landLender
  /-- 자기 토지에 지상권을 설정해 주었고 그 지상권자가 사업을 시행했다. -/
  | superficiesGrantor
  /-- 위탁이나 도급을 받아 시행했다. -/
  | contractor
  /-- 사업을 위탁하거나 도급했다. -/
  | principal
  /-- 사업 완료 전에 사업시행자의 지위를 넘겨받았다. -/
  | successor
  /-- 사업 완료 전에 그 지위를 넘겨주었다. -/
  | predecessor
  /-- 사업계획승인을 받아 시행한 주택조합이다. -/
  | housingUnion
  /-- 그 주택조합의 조합원이다. -/
  | unionMember
  /-- 허가 명의는 가졌지만 토지소유자가 아니다. -/
  | permitHolderOnly
  /-- 허가 명의는 다른 사람이고 자신은 토지소유자다. -/
  | ownerNotPermitHolder
  deriving Repr, DecidableEq

/-- 부과 종료 시점이 될 수 있는 사건(법 제9조 제3항, 시행령 제10조). -/
inductive EndEvent
  /-- 준공인가·준공검사·사용검사. -/
  | approval
  /-- 준공 전의 임시(가)사용승인. -/
  | tempUse
  /-- 타인에 대한 분양 등 처분. -/
  | sale
  /-- 조성한 토지에서 한 건축공사의 착공. -/
  | buildStart
  /-- 사실상 개발이 끝난 날(공구별 공사준공일 포함). -/
  | workDone
  deriving Repr, DecidableEq

/-- 부과 대상이 된 개발의 내용(시행령 제10조 제1항 제1호·제2호). -/
inductive Works
  | landOnly
  | landAndBuilding
  deriving Repr, DecidableEq

/-- 분양 등 처분의 상대방. -/
inductive Buyer
  | outsiders
  /-- 사업시행자인 주택조합의 조합원. -/
  | unionMembers
  deriving Repr, DecidableEq

/-- 매입가액에 관한 법 제10조 제3항 단서의 버전. -/
inductive PriceRegime
  /-- 1993. 8. 12. 전: 매입가격을 소명하면 된다. -/
  | y1989
  /-- 1993. 8. 12.부터 1998. 9. 18.까지: "대통령령이 정하는 매입가액"으로 제한했으나 그 부분이 위헌으로 결정됐다. -/
  | y1993
  /-- 각 호 열거(제1호~제5호) 이후(1998. 9. 19. 법률 제5572호). -/
  | enumerated
  deriving Repr, DecidableEq

/-- 토지를 취득한 경위(법 제10조 제3항 단서 각 호). -/
inductive Acquisition
  /-- 사인에게서 산 것. -/
  | privateSale
  /-- 국가·지방자치단체 등 국토교통부령이 정한 기관에서 매입. -/
  | fromPublicBody
  /-- 경매·입찰. -/
  | auction
  /-- 지방자치단체나 공공기관이 매입. -/
  | byPublicBody
  /-- 공익사업법(토지수용법)에 따른 협의 또는 수용으로 취득(그 법의 절차를 거친 것. 임의 매수는 아니다). -/
  | expropriation
  deriving Repr, DecidableEq

/-- 개발비용으로 주장된 항목(법 제11조 제1항). -/
inductive CostKind
  /-- 순공사비·조사비·설계비·일반관리비(제1호). -/
  | works
  /-- 국가·지방자치단체에 기부채납한 시설·토지의 가액(제2호 가목). -/
  | donation
  /-- 납부한 부담금(제2호 나목). -/
  | levy
  /-- 개량비·세금과 공과금·보상비 등(제3호). -/
  | other
  deriving Repr, DecidableEq

/-- 학교용지부담금이 문제 된 개발사업의 근거 법률(특례법 제2조 제2호). -/
inductive SchoolAct
  /-- 주택건설촉진법·주택법, 택지개발촉진법, 산업입지 및 개발에 관한 법률. -/
  | original
  /-- 건축법, 도시재개발법·도시 및 주거환경정비법. 2002. 12. 5. 법률 제6744호로 추가. -/
  | added2002
  /-- 국민임대주택법·보금자리주택법·공공주택 특별법. 2017. 3. 21. 법률 제14604호로 추가. -/
  | publicHousing
  /-- 도시개발법 등 추가된 시기를 조문으로 확인하지 못한 법률. -/
  | unseen
  deriving Repr, DecidableEq

/-- 부담금을 부과받은 사람. -/
inductive SchoolPayer
  /-- 토지를 개발해 분양하거나 공동주택을 분양하는 자. -/
  | seller
  /-- 분양받은 사람. -/
  | buyer
  deriving Repr, DecidableEq

/-- 부담금 산정에 넣을지 문제 된 분양분. -/
inductive UnitKind
  | general
  /-- 이주용 택지·주택(제5조 제1항 제1호). -/
  | relocation
  /-- 임대주택(제2호). -/
  | rental
  /-- 정비사업 조합원 분양분. -/
  | renewalMember
  /-- 정비사업에서 분양신청을 하지 않는 등으로 현금청산된 사람의 몫. -/
  | renewalCashOut
  /-- 주택법상 지역·직장주택조합의 조합원 분양분. -/
  | housingUnionMember
  /-- 주거환경개선사업분(제4호). -/
  | improvement
  /-- 리모델링주택조합 구성원 분양분(제6호). -/
  | remodelingMember
  deriving Repr, DecidableEq

/-- 정비사업 전 가구(세대) 수를 세는 기준. -/
inductive CountBasis
  /-- 정비구역에 실제 거주하던 가구 수. -/
  | actualResidents
  /-- 구역에 있던 세입자 가구의 일부를 빼고 센 수. -/
  | tenantsPartlyExcluded
  /-- 건물이나 소유자 수 등 실제 거주와 다른 기준. -/
  | otherBasis
  deriving Repr, DecidableEq

/-- 매입가액에 드는지 다툰 금액의 명목. -/
inductive PriceItem
  /-- 매매계약에서 정한 매매대금. -/
  | salePrice
  /-- 매매대금 잔금의 지급이 늦어 매도인에게 더 치른 연체이자. -/
  | balanceLate
  /-- 매도인이 아닌 사람에게 치른 돈(중개보수, 세금 등). -/
  | toOthers
  deriving Repr, DecidableEq

/-- 공익사업에 쓸 토지 한 필지를 산 경위(구 토지수용법의 협의취득 절차에 관한 사실). `none`은 모름이다. -/
structure Plot where
  /-- 살 때 그 사업의 사업시행자(기업자)로 지정되어 있었는지. -/
  asOperator : Option Bool := none
  /-- 토지조서를 작성했는지. -/
  landReport : Option Bool := none
  /-- 보상액을 산정하기 위한 감정평가를 했는지. -/
  appraised : Option Bool := none
  deriving Repr, DecidableEq

/-- 조합의 부과금 면제를 정한 조항. -/
inductive CoopLaw
  /-- 1999. 9. 7. 법률 제6018호로 새로 제정된 농업협동조합법 제8조. -/
  | agri2000
  /-- 1970. 8. 12. 법률 제2239호로 개정된 수산업협동조합법 제9조. -/
  | fishery1970
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다. 면적의 단위는 0.01㎡다(990㎡ = 99000). -/
structure World where
  -- 개발부담금: 대상 사업
  kind : Option ProjectKind
  /-- 개발사업의 (최초) 인가·허가·승인일. -/
  permitDate : Option Date
  /-- 인가 등을 받은 사업대상 토지 전체의 면적(지분이나 실제 개발 면적이 아니다). -/
  permitArea : Option Nat
  zone : Option Zone
  /-- 수도권(서울·인천·경기)에서 시행했는지. -/
  capitalRegion : Option Bool
  /-- 절토·성토·정지 등 대지조성(형질변경) 공사를 했는지. -/
  landWork : Option Bool
  /-- 토지형질변경 등의 허가를 받았는지. -/
  landPermit : Option Bool
  /-- 주택건설사업이 사업계획승인 대상 규모이고 승인을 받았는지. -/
  planApproved : Option Bool
  /-- 건축물을 건축했는지(지목변경 사업의 요소). -/
  built : Option Bool
  /-- 그 건축물의 용도. -/
  buildingUse : Option BuildingUse
  /-- 그 건축으로 사실상 또는 공부상 지목이 바뀌었는지. -/
  categoryChanged : Option Bool
  /-- 지목이 바뀐 토지의 면적. -/
  changedArea : Option Nat
  /-- 함께 셈할지 문제 된 다른 사업(연접한 토지나 공동시행자 몫)의 면적. -/
  otherArea : Option Nat
  /-- 그 다른 사업이 법 시행 전에 끝났거나 징수하지 않는 기간에 인가받아 합산할 수 없는 것인지. -/
  otherExcluded : Option Bool
  /-- 다른 사업과 사업시행자가 동일인인지(1997. 6. 25. 이후는 배우자·직계존비속 포함). -/
  sameEntity : Option Bool
  /-- 두 사업구역이 물리적으로 맞닿아 있는지. -/
  touching : Option Bool
  /-- 앞 사업이 끝난 뒤 5년 안에 뒤 사업의 인가 등을 받았는지. -/
  within5Years : Option Bool
  /-- 이 법 시행일(1990. 1. 1.) 전에 그 사업(문제 된 토지의 개발)이 이미 끝났는지. -/
  doneBeforeAct : Option Bool
  /-- 법 시행일 전에 조성을 마치고 그 토지를 개발사업의 목적 용도로 쓰고 있었는지. -/
  usedBeforeAct : Option Bool
  /-- 5년 이상 임대하려고 임대주택법에 따라 건설한 임대주택 부분인지(2008. 6. 25. 개정 전 시행령 별표 1 제1호). -/
  rentalPart : Option Bool
  /-- [평가] 별표 1의 그 밖의 항목이 정한 사업에 해당한다. -/
  itemFits : Prop
  /-- [평가] 떨어져 있어도 사회통념상 하나의 토지다. -/
  oneLandSocially : Prop
  /-- [평가] 실질적으로 하나의 사업을 나누어 시행한 것이다(개발이익이 이미 남에게 귀속됐으면 아니다). -/
  splitInSubstance : Prop
  /-- [평가] 여러 사람이 하나의 사업을 공동으로 시행했다. -/
  jointOperation : Prop
  -- 적용 법률
  /-- 부과요건이 완성된 날(사업 종료일). -/
  projectEnd : Option Date
  /-- 법원이 1993. 6. 11. 법률 제4563호로 개정되기 전의 법률을 적용했는지. -/
  oldActApplied : Option Bool
  -- 납부 의무자
  position : Option Position
  /-- 주택조합이 해산했는지. -/
  unionDissolved : Option Bool
  /-- 조합 재산으로 충당해도 부족한지. -/
  unionShort : Option Bool
  /-- [평가] 지위에 따른 원칙과 달리 볼 특별한 사정이 있다
  (개발이익이 임차인에게 귀속되기로 했거나, 승계 때 부담금에 관한 약정이 불가능했던 경우 등). -/
  specialCircumstance : Prop
  /-- [평가] 개발이익이 처분의 상대방에게 실질적으로 귀속된다. -/
  gainAccrues : Prop
  -- 부과 종료 시점
  /-- 다툼이 된 처분(또는 주장)이 종료시점으로 삼은 사건. -/
  assumedEnd : Option EndEvent
  works : Option Works
  buyer : Option Buyer
  /-- 분양 등 처분이 `assumedEnd`(그것이 분양이면 준공인가)보다 먼저 있었는지. -/
  saleEarlier : Option Bool
  /-- 건축공사 착공이 `assumedEnd`(그것이 착공이면 준공인가)보다 먼저 있었는지. -/
  startEarlier : Option Bool
  /-- 임시사용승인이 `assumedEnd`(그것이 임시사용이면 준공인가)보다 먼저 있었는지. -/
  tempUseEarlier : Option Bool
  /-- 사실상의 공사 완료(공구별 준공 등)가 `assumedEnd`(그것이 공사 완료면 준공인가)보다 먼저 있었는지. -/
  workDoneEarlier : Option Bool
  /-- 대지조성 공사를 마친 뒤에 건축공사에 착공했는지. -/
  gradedBeforeStart : Option Bool
  /-- [평가] 그 분양·착공 때 토지의 개발이 사실상 끝나 있었다. -/
  developedThen : Prop
  -- 개시시점 지가
  priceRegime : Option PriceRegime
  /-- 실제 매입가액이 얼마인지 인정됐는지. -/
  priceShown : Option Bool
  acquisition : Option Acquisition
  /-- 매매계약을 부과 개시 시점 이전(같은 날 포함)에 맺었는지. -/
  contractBefore : Option Bool
  /-- 매매대금을 모두 부과 개시 시점 이전에 치렀는지. -/
  paidBefore : Option Bool
  /-- 계약에서 약정한 금액대로 대금이 지급됐는지. -/
  paidAsAgreed : Option Bool
  /-- 그 매입가격이 취득세(또는 등록세)의 과세표준이 됐는지. -/
  taxBase : Option Bool
  /-- 시행령이 열거한 법인 등의 장부에 기록된 매입가격인지(시행령 제11조 제5항 제2호). -/
  bookPrice : Option Bool
  /-- [평가] 그 매입가액이 개발이익이 들어 있지 않은 정상적인 거래가격이다. -/
  normalPrice : Prop
  -- 개발비용
  costKind : Option CostKind
  /-- 비용을 실제로 지출·납부하거나 기부채납을 마쳤는지. -/
  spent : Option Bool
  /-- 관계 법령이나 인가 등의 조건에 따른 것인지. -/
  byLawOrCondition : Option Bool
  /-- 행정청의 요구로 부담한 것인지. -/
  demanded : Option Bool
  /-- 국가·지방자치단체의 인가 등을 받은 분양가격으로 처분하는 사업인지(시행령 제11조 제1항 각 호). -/
  approvedSalePrice : Option Bool
  /-- 처분가격을 종료시점 지가로(매입가격을 개시시점 지가로) 산정했는지. -/
  valuedBySalePrice : Option Bool
  /-- [평가] 분양가격이 조성원가에도 못 미치는 등 기부한 시설의 가액이 분양가격에 들어 있지 않은 이례적인 사정이 있다. -/
  notPassedOn : Prop
  /-- [평가] 원래 지방자치단체 등이 설치하거나 비용을 부담할 사항이다. -/
  publicDuty : Prop
  /-- [평가] 그 개발사업의 시행과 관련하여 지출된 비용이다. -/
  related : Prop
  -- 부과의 시기·절차
  /-- 제14조 제1항의 기간(부과 종료 시점부터 3개월, 2014. 7. 15. 이후 부과는 5개월)을 넘겨 부과했는지. -/
  lateUnder14 : Option Bool
  /-- 제14조 제2항의 예정통지를 빠뜨리거나 흠 있게 했는지. -/
  preNoticeDefect : Option Bool
  /-- 부과 고지할 수 있는 날부터 5년이 지난 뒤 부과했는지(제15조 제2항). -/
  over5Years : Option Bool
  /-- 재결이나 판결이 확정된 날부터 1년 안에 한 정정 부과인지(제15조 제2항 후문). -/
  correctionAfterRuling : Option Bool
  -- 다른 법률의 부과금 면제
  /-- 조합의 부과금 면제를 정한 법률 조항의 (개정) 시행일. -/
  coopExemptionLaw : Option Date
  /-- 적용되는 개발이익환수법 감면 조항의 (개정) 시행일. -/
  levyReliefLaw : Option Date
  -- 학교용지부담금
  schoolAct : Option SchoolAct
  schoolApproval : Option Date
  /-- 분양공고 승인일. -/
  saleNotice : Option Date
  /-- 학교용지부담금 부과일. -/
  schoolImposed : Option Date
  /-- 사업으로 공급하는 세대 수. -/
  households : Option Nat
  schoolPayer : Option SchoolPayer
  unitKind : Option UnitKind
  /-- 정비사업·도시개발사업인지(제5조 제1항 제3호·제5호의 세대 수 기준이 적용되는 사업). -/
  renewalOrUrbanDev : Option Bool
  /-- 사업 결과 구역 안의 세대(가구) 수가 늘었는지. -/
  householdsIncreased : Option Bool
  countBasis : Option CountBasis
  /-- 교육감 의견으로 제시된 학교용지를 기부채납했는지(제5조 제5항 제1호, 구 제4항 제1호). -/
  schoolSiteDonated : Option Bool
  /-- [평가] `unseen` 법률이 사업 당시 제2조 제2호에 들어 있었다. -/
  actListedThen : Prop
  -- 2027-01 규칙 추가에 쓰는 사실(`none`은 모름)
  /-- 문제 된 토지가 택지개발사업의 대상에 들어 있는지. -/
  inHousingSite : Option Bool
  /-- 승계 당사자들이 개발부담금을 누가 부담할지 약정했는지. -/
  levyDeal : Option Bool
  /-- 경매로 넘겨받는 등 승계 당사자 사이에 약정을 할 수 없는 승계였는지. -/
  dealImpossible : Option Bool
  /-- 주택건설사업자 등과 합동개발방식으로 시행한 택지조성사업인지(조성이 끝나기 전에 택지를 먼저 공급하고 남은 조성공사를 계속하는 방식). -/
  jointDevelopment : Option Bool
  /-- 분양대금을 받거나 건축에 착공한 뒤에도 조성공사를 계속했는지. -/
  worksContinued : Option Bool
  /-- 종료 시점으로 삼은 날 무렵에 택지로서의 사용목적에 맞는 기반시설 공사까지 끝났는지. -/
  infraDone : Option Bool
  /-- 매입가액에 드는지 다툰 금액의 명목. -/
  priceItem : Option PriceItem
  /-- 사업시행자가 소유자와의 매매로 사들인 필지들의 경위. 수용재결을 거친 필지(그 뒤 합의·화해로 취득한 것 포함)는 넣지 않는다. -/
  plots : List Plot
  /-- 부과대상토지의 소유자가 자기 비용으로 개발사업구역 안의 타인 소유 토지에 진입로를 개설했는지. -/
  roadOnOthers : Option Bool
  /-- [평가] 그 진입로로 자기 소유 부과대상토지의 편익이 증진됐다. -/
  benefitsOwnLand : Prop
  /-- 조합의 부과금 면제를 정한 조항이 어느 것인지. -/
  coopLaw : Option CoopLaw
  /-- 학교용지·학교시설을 시·도에 무상공급(기부채납)하기로 교육청과 협약한 날. -/
  freeSupplyAgreed : Option Date
  /-- 그 무상공급을 마친 날. -/
  freeSupplyDone : Option Date
  /-- 부담금의 면제(이미 냈으면 환급) 신청에 대해 행정청이 결정한 날. -/
  exemptionDecided : Option Date

/-! ## 적용 법률의 시기

법률 제4563호와 대통령령 제13956호는 1993. 8. 12. 시행됐다(97누19328, 97누17902).
[법리] 부과요건(사업의 종료)이 완성될 당시의 법률을 적용한다(2001두4627). 대상 사업에 관한 제5조·시행령 제4조의
개정규정은 부칙에 따라 시행일 이후 인가 등을 받은 사업부터 적용한다. [법리] 인가가 여럿이면 최초의 인가로 본다(97누17902). -/

/-- 납부 의무자·종료 시점에 1993. 8. 12. 전의 법률을 적용한다. -/
def OldAct (w : World) : Prop :=
  w.oldActApplied = some true ∨ ∃ d, w.projectEnd = some d ∧ d < 19930812

/-- 납부 의무자·종료 시점에 1993. 8. 12. 이후의 법률을 적용한다. -/
def NewAct (w : World) : Prop :=
  w.oldActApplied = some false ∨ ∃ d, w.projectEnd = some d ∧ 19930812 ≤ d

/-! ## 대상 사업: 법 제5조, 시행령 제4조·별표 1 -/

/-- 상시 규정의 면적 기준(시행령 제4조 제1항 각 호, 1993. 8. 12. 이후). -/
def ordinaryThreshold : Zone → Nat
  | .metroUrban => 66000
  | .otherUrban => 99000
  | .greenbeltOwner => 165000
  | .nonUrban => 165000

/-- 임시특례의 면적 기준(시행령 제4조의2·제4조의3). -/
def specialThreshold : Zone → Nat
  | .metroUrban => 100000
  | .otherUrban => 150000
  | .greenbeltOwner => 250000
  | .nonUrban => 250000

/-- 인가일과 지역에 따른 최소 면적. 확인하지 못한 경우는 `none`이다.
* 1992. 8. 25. 전: 지역을 묻지 않고 3,300㎡ 이상(대통령령 제12936호 제4조. 93누20337, 95누10464).
* 1992. 8. 25.~1993. 8. 11.: 도시계획구역 1,650㎡ 이상(제1호), 그 밖의 지역 3,300㎡ 이상(제2호)(대통령령 제13718호 제4조. 97누17902).
* 1993. 8. 12. 이후: 제1호 660㎡, 제2호 990㎡, 그 밖 1,650㎡ 이상(대통령령 제13956호 제4조 제1항).
* 개발제한구역의 별도 기준(제2호의2)은 1997. 6. 25. 생겼고 종료일을 기준으로 적용하므로, 그 전의 인가는 `none`이다.
* 2017. 1. 1.~2019. 12. 31.: 제4조의2.
* 2023. 9. 1.~2024. 12. 31.: 제4조의3. 수도권 밖에만 적용하므로 지역을 모르면 `none`. -/
def threshold (permit : Date) (z : Zone) (capital : Option Bool) : Option Nat :=
  if permit < 19920825 then some 330000
  else if permit < 19930812 then
    match z with
    | .nonUrban => some 330000
    | _ => some 165000
  else if permit < 19970625 ∧ z = .greenbeltOwner then none
  else if 20170101 ≤ permit ∧ permit ≤ 20191231 then some (specialThreshold z)
  else if 20230901 ≤ permit ∧ permit ≤ 20241231 then
    match capital with
    | some true => some (ordinaryThreshold z)
    | some false => some (specialThreshold z)
    | none => none
  else some (ordinaryThreshold z)

/-- 그 사업에 적용되는 최소 면적이 `t`다. 1992. 8. 25. 전의 인가는 지역을 묻지 않는다. -/
def MinArea (w : World) (t : Nat) : Prop :=
  ∃ d, w.permitDate = some d ∧
    ((d < 19920825 ∧ t = 330000) ∨ ∃ z, w.zone = some z ∧ threshold d z w.capitalRegion = some t)

/-- 규모를 재는 면적. [법리] 인가 등을 받은 사업대상 토지의 면적이고(95누10464, 2007두20263), 지목변경 사업은
지목이 바뀐 토지의 면적이다(98두17326; 2008. 6. 29. 이후 부과는 시행령 제4조 제4항). -/
def baseArea (w : World) : Option Nat :=
  match w.kind with
  | some .landCategory => w.changedArea
  | _ => w.permitArea

/-- 연접한 토지다. [법리] 사회통념상 하나의 토지로 볼 만큼 맞닿은 경우를 말한다(98두2881, 2011두17318). -/
def Adjoining (w : World) : Prop := w.touching = some true ∨ w.oneLandSocially

/-- 연접한 토지에 사실상 분할하여 시행한 하나의 사업이다(법 제5조 제2항, 시행령 제4조 제1항 후단).
"5년 이내" 요건은 1996. 12. 31. 이후(대통령령 제15238호), 동일인 요건은 1997. 6. 25. 이후(대통령령 제15398호) 인가에만 묻는다. [법리] 형식이 아니라 실질로 보고, 옛 시행령에서는 사업주체가
같은지만으로 정하지 않는다(94누2459, 2000두2167). -/
def SplitProject (w : World) : Prop :=
  Adjoining w ∧ w.splitInSubstance ∧
    (∀ d, w.permitDate = some d → (19961231 ≤ d → w.within5Years = some true) ∧ (19970625 ≤ d → w.sameEntity = some true))

/-- 다른 면적과 합산한다: 분할 시행이거나, [법리] 여럿이 하나의 사업을 공동으로 시행했다(93누20337, 95누10464). -/
def Combined (w : World) : Prop := SplitProject w ∨ w.jointOperation

/-- 규모 요건을 갖췄다. [법리] 법 시행 전에 끝난 연접 사업의 면적은 합산하지 않는다(94누2459). 징수하지 않는 기간에
인가받은 사업도 같다(대통령령 제20878호 부칙 제4조). -/
def SizeMet (w : World) : Prop :=
  ∃ t a, MinArea w t ∧ baseArea w = some a ∧
    (t ≤ a ∨ (Combined w ∧ w.otherExcluded ≠ some true ∧ ∃ b, w.otherArea = some b ∧ t ≤ a + b))

/-- 그 사업만의 면적이 최소 면적에 못 미친다(합산할 사업이 있는지는 말하지 않는다). -/
def BelowAlone (w : World) : Prop :=
  ∃ t a, MinArea w t ∧ baseArea w = some a ∧ a < t

/-- 시행규칙이 정한 건축물이다(시행규칙 제3조의2 제2항 별표 2). 별표 원문을 보지 못해 판결문이 옮겨 적은 것만 넣었다: 근린생활시설과 일반업무시설(98두18619,
98두17326), 주유소(97누6872). [법리 warehouse_listed] 창고도 든다(97누2153). -/
def ListedBuilding (w : World) : Prop :=
  w.buildingUse = some .neighborhood ∨ w.buildingUse = some .generalOffice ∨ w.buildingUse = some .gasStation ∨
    w.buildingUse = some .warehouse

/-- 사업의 종류 요건을 갖췄다(법 제5조 제1항, 시행령 제4조 별표 1).
* 형질변경: [법리 land_forming_kind] 허가를 받아 형질을 바꾸는 대지·공장용지 조성공사를 했다(96누12337, 97누775. 1993. 8. 12. 이후 시행령).
  [법리 land_forming_kind_old] 1991. 9. 13. 전의 시행령에서도 공장용지 조성은 별표 1 제11호에 든다(93누20337).
* 주택건설: [법리] 사업계획승인 대상이어도 대지조성을 수반해야 한다(99두8770, 2008두3968, 2014두43349).
* 지목변경: 시행규칙이 정한 건축물의 건축으로 지목이 바뀌면 된다. 1993. 8. 12. 신설. [법리] 물리적 개발행위는 필요 없다(98두18619 전원합의체.
  반대로 본 97누3873은 이 판결로 폐기됐다). -/
def KindMet (w : World) : Prop :=
  match w.kind with
  | some .landForming => w.landPermit = some true ∧ w.landWork = some true
  | some .housing => w.planApproved = some true ∧ w.landWork = some true
  | some .landCategory => w.built = some true ∧ ListedBuilding w ∧ w.categoryChanged = some true ∧
      ∀ d, w.permitDate = some d → 19930812 ≤ d
  | some .otherItem => w.itemFits
  | none => False

/-- 법 시행(1990. 1. 1.) 전에 끝난 사업이 아니다(1989년 법률 제4175호 부칙 제2조). -/
def AfterAct (w : World) : Prop :=
  w.doneBeforeAct = some false ∨ ∃ d, w.permitDate = some d ∧ 19900101 ≤ d

/-- 법 시행 전에 끝난 사업이다(1989년 부칙 제2조). 목적 용도로 사용을 시작한 토지의 개발은 그때 끝난 것으로 보므로
(제9조 제3항 제2호), 준공인가가 시행 뒤에 있어도 시행 전에 이미 쓰고 있었으면 여기에 든다([법리 used_before_act] 97누1075, 93누7495).
개발사업은 인가 등을 받아 시행하는 사업이라(제2조 제2호) 최초의 인가가 시행 뒤이면 시행 전에 끝났을 수 없다. -/
def FinishedBeforeAct (w : World) : Prop :=
  (w.doneBeforeAct = some true ∨ w.usedBeforeAct = some true) ∧ ∀ d, w.permitDate = some d → d < 19900101

/-- 개발부담금 부과 대상 사업의 요건을 갖췄다(종류·규모·시행 시기, 임대주택 제외).
국가·지방자치단체 시행 사업의 부과 제외(제7조 제1항), 감면, 징수하지 않는 기간(`Waived`)은 여기서 말하지 않는다. -/
def Covered (w : World) : Prop :=
  KindMet w ∧ SizeMet w ∧ AfterAct w ∧ ¬ FinishedBeforeAct w ∧
    (w.kind = some .housing → w.rentalPart ≠ some true)

/-- 인가 시기에 따라 징수하지 않는 사업이다(법률 제9045호 부칙 제4조: 수도권 밖 2002. 1. 1.~2005. 12. 31.,
수도권 2004. 1. 1.~2005. 12. 31. 인가). 같은 부칙 제3조(1999. 12. 31. 이전 인가의 면제)는 제5572호 시행 당시
미부과라는 조건을 판결문이 말하지 않는 일이 많아 옮기지 않았다. -/
def Waived (w : World) : Prop :=
  ∃ d, w.permitDate = some d ∧ d ≤ 20051231 ∧
    ((w.capitalRegion = some false ∧ 20020101 ≤ d) ∨ (w.capitalRegion = some true ∧ 20040101 ≤ d))

/-! ## 납부 의무자: 법 제6조

[법리] 부과 대상자는 개발이익이 실질적으로 귀속되는 자다(93누2940, 92누19354, 2006두8020). 제6조 제1항 단서 각 호는
이를 주의적으로 밝힌 것이다(2025두35759가 인용한 2004두8262). 그래서 단서가 없던 옛 법률에서도 결론이 같다. -/

/-- 지위만으로 원칙상 납부 의무자가 되는지. `none`은 지위만으로 정해지지 않는다는 뜻이다.
* [법리 gain_accrues] 위탁이나 도급을 받아 시행한 자와 토지를 빌려 시행한 자는 토지가액의 증가분을 얻지 않으므로 원칙적으로 의무자가 아니다
  (92누19354. 1993년 개정된 제6조 제1항 제1호·제2호도 같다).
* [법리] 소유권이전등기를 받은 수탁자에게는 토지소유자로서 개발이익이 귀속된다(2013두14696, 2012두26166).
* [법리] 토지를 빌려 시행한 경우에는 지상권을 설정받아 시행한 경우도 들어간다(2025두35759). -/
def defaultLiable : Position → Option Bool
  | .ownerOperator => some true
  | .registeredTrustee => some true
  | .borrowerOperator => some false
  | .landLender => some true
  | .superficiesGrantor => some true
  | .contractor => some false
  | .principal => some true
  | .successor => some true
  | .predecessor => some false
  | .housingUnion => some true
  | .unionMember => none
  | .permitHolderOnly => none
  | .ownerNotPermitHolder => none

/-- 조합원의 의무(제6조 제2항). 1993. 8. 12. 신설된 규정이라 그 전에 요건이 완성된 부담금은 조합원에게 미치지 않는다
([법리] 93누13278, 95다28991). -/
def MemberLiable (w : World) : Prop :=
  w.position = some .unionMember ∧ NewAct w ∧ ¬ OldAct w ∧
    (w.unionDissolved = some true ∨ w.unionShort = some true)

/-- 처분의 상대방이 납부 의무자다(제6조 제1항). [법리 trustee_owner] 소유권이전등기를 받고 사업을 시행한 수탁자에게는 개발이익이 토지소유자로서 실질적으로
귀속되므로, 이익이 수익자에게 돌아간다는 사정으로 달리 보지 않는다(2013두14696, 2012두26166). -/
def Liable (w : World) : Prop :=
  w.position = some .registeredTrustee ∨
  (∃ p, w.position = some p ∧ defaultLiable p = some true ∧ ¬ w.specialCircumstance) ∨
  (∃ p, w.position = some p ∧ defaultLiable p = some false ∧ w.specialCircumstance) ∨
  ((w.position = some .permitHolderOnly ∨ w.position = some .ownerNotPermitHolder) ∧ w.gainAccrues) ∨
  MemberLiable w

/-- 지위에 따른 원칙으로는 납부 의무자다(특별한 사정의 유무는 말하지 않는다). -/
def LiableByPosition (w : World) : Prop := ∃ p, w.position = some p ∧ defaultLiable p = some true

/-- 지위에 따른 원칙으로는 납부 의무자가 아니다(특별한 사정의 유무는 말하지 않는다). -/
def NotLiableByPosition (w : World) : Prop := ∃ p, w.position = some p ∧ defaultLiable p = some false

/-! ## 부과 종료 시점: 법 제9조 제3항, 시행령 제10조(구 시행령 제8조)

원칙은 준공인가 등을 받은 날이고, 그 전에 아래 사유가 있으면 그날이다. 부칙에 따라 1993. 8. 12. 이후 끝난 사업에는
개정규정을 적용한다(97누19328). -/

/-- 사건 `e`가 준공인가보다 앞서 부과 종료 시점이 된다.
* 분양: 옛 법률은 타인에게 분양하면 되지만, [법리] 토지만을 개발하는 사업이면 그때 개발이 사실상 끝나 있어야 한다
  (99두8923이 옛 법률에도 같다고 했다). [법리] 소유권 이전을 요구한 옛 시행령 제8조 제2항은 무효이고(92누12841),
  준공 뒤의 분양은 해당하지 않으며(93누4069), 조합원에 대한 공급은 타인에 대한 분양이 아니다(97누9147).
  개정 법률은 토지만을 개발하고 사실상 개발이 끝난 토지를 양도한 경우다.
* 착공: 사실상 조성이 끝난 토지에서 건축을 시작한 경우다. [법리] 옛 법률에서는 주택건설을 위한 대지조성에도
  적용되고 건축물 사용 개시일로 늦춘 옛 시행령 제8조 제1항 제2호는 무효다. 대지조성을 마친 뒤 착공했으면 그 착공 때가 완료시점이다
  (93누7495, 98두5903, 98두6982).
* 임시사용: 개정 법률에서 토지 개발과 건축을 함께 하는 사업(시행령 제8조 제1항 제2호·제2항 제3호). 이런 사업의 준공 전 종료 시점은 이것뿐이다.
  [법리 temp_use_decree_valid] 그렇게 정한 시행령은 모법에 어긋나지 않는다(97누20946, 97누2153).
* 공사 완료: [법리] 분양·착공 때 개발이 끝나지 않았으면 그 뒤 사실상 끝난 날이다(99두8923). -/
def EndsEarlyBy (w : World) : EndEvent → Prop
  | .approval => False
  | .sale => w.buyer = some .outsiders ∧ w.saleEarlier = some true ∧
      ((OldAct w ∧ w.works = some .landAndBuilding) ∨ (w.works = some .landOnly ∧ w.developedThen))
  | .buildStart => w.startEarlier = some true ∧
      ((OldAct w ∧ (w.developedThen ∨ w.gradedBeforeStart = some true)) ∨
        (NewAct w ∧ w.works = some .landOnly ∧ w.developedThen))
  | .tempUse => NewAct w ∧ w.works = some .landAndBuilding ∧ w.tempUseEarlier = some true
  | .workDone => w.works = some .landOnly ∧ w.workDoneEarlier = some true ∧
      (w.saleEarlier = some true ∨ w.startEarlier = some true) ∧ ¬ w.developedThen ∧ w.gradedBeforeStart ≠ some true

/-- 처분이 삼은 종료 시점에 법률상 근거가 있다(준공 전의 사유로 삼은 경우). -/
def EndSupported (w : World) : Prop := ∃ e, w.assumedEnd = some e ∧ EndsEarlyBy w e

/-- 처분이 삼은 준공인가일(사용검사일)이 종료 시점으로 옳다: 제9조 제3항 본문의 원칙이고, 단서 제2호의 준공 전 사유가 하나도 서지 않는다. -/
def ApprovalEnd (w : World) : Prop := w.assumedEnd = some .approval ∧ ∀ e, ¬ EndsEarlyBy w e

/-- 처분이 삼은 종료 시점이 잘못됐다: 더 이른 사유가 있거나, 준공 전의 사유로 삼았는데 그 사유가 서지 않는다. -/
def EndWrong (w : World) : Prop :=
  ∃ a, w.assumedEnd = some a ∧
    ((∃ e, e ≠ a ∧ EndsEarlyBy w e) ∨ (a ≠ .approval ∧ ¬ EndsEarlyBy w a))

/-! ## 개시시점 지가의 매입가액 기준: 법 제10조 제3항 단서, 시행령 제11조 제5항(구 제9조 제5항) -/

/-- 부과 개시 시점 이전에 매입했다. [법리] 계약이 먼저면 대금 지급이 나중이어도 된다(2007두22382). 2008. 6. 29. 시행된
시행령부터는 약정한 금액대로 지급된 경우를 포함한다고 적으므로, 그 뒤 끝난 사업에는 약정대로 지급됐을 것을 묻는다. -/
def BoughtBefore (w : World) : Prop :=
  w.paidBefore = some true ∨ (w.contractBefore = some true ∧
    (w.paidAsAgreed = some true ∨ ∃ d, w.projectEnd = some d ∧ d < 20080629))

/-- 제5호: 개시 시점 이전에 매입해 매입가격이 취득세 과세표준이 됐거나, 열거된 법인 등의 장부에 기록된 매입가격이며,
[법리] 개발이익이 들어 있지 않은 정상적인 거래가격이다(2010두23774, 2012두18783). -/
def NormalPurchase (w : World) : Prop :=
  ((BoughtBefore w ∧ w.taxBase = some true) ∨ w.bookPrice = some true) ∧ w.normalPrice

/-- 실제 매입가액을 기준으로 개시시점 지가를 산정한다.
* 1993. 8. 12. 전: 매입가격이 소명되면 된다. [법리] 제한한 옛 시행령 제9조 제5항은 무효다(93누7518, 93누10996).
  [법리 bought_after_start] 개발사업 착수 뒤에 매입했어도 같다(93누7518).
* 그 뒤 각 호 열거 전: [법리] "대통령령이 정하는 경우"로 제한한 부분은 위헌 결정으로 효력을 잃어 매입가액이 인정되면
  된다(98두7565, 98두5859, 97누15579, 2001두4627).
* 각 호 열거 이후: 제1호~제4호의 취득이거나 제5호. -/
def ActualPriceBase (w : World) : Prop :=
  w.priceShown = some true ∧
  match w.priceRegime with
  | some .y1989 => True
  | some .y1993 => True
  | some .enumerated =>
      w.acquisition = some .fromPublicBody ∨ w.acquisition = some .auction ∨ w.acquisition = some .byPublicBody ∨
      w.acquisition = some .expropriation ∨ NormalPurchase w
  | none => False

/-! ## 개발비용: 법 제11조 -/

/-- 개발비용으로 공제한다.
* 부담금·기부채납은 관계 법령이나 인가 등의 조건에 따른 것이어야 한다. [법리] 원래 지방자치단체 등이 부담할 사항을
  행정청의 요구로 부담했으면 같다(2002두8411).
* 기부채납 가액은, 인가 등을 받은 분양가격으로 처분하는 사업이면 처분가격을 종료시점 지가로 산정한 때만 공제한다
  (1993. 8. 12. 이후 시행령, 현행 제12조 제1항 제5호 단서). [법리] 그런 사업의 분양가격에는 이례적인 사정이 없는 한 기부한 시설의
  가액이 모두 들어 있다고 본다(2016두40863).
취득·보유 세금, 벌과금, 3년이 넘은 개량비의 제외는 `related` 판단에 들어 있다. -/
def Deductible (w : World) : Prop :=
  w.spent = some true ∧
  match w.costKind with
  | some .works => w.related
  | some .other => w.related
  | some .donation => w.byLawOrCondition = some true ∧
      (OldAct w ∨ w.approvedSalePrice = some false ∨ w.valuedBySalePrice = some true ∨ w.notPassedOn)
  | some .levy => w.byLawOrCondition = some true ∨ (w.demanded = some true ∧ w.publicDuty)
  | none => False

/-! ## 결정·부과의 시기와 예정통지: 법 제14조, 제15조 제2항 -/

/-- 부과권의 제척기간이 지났다(제15조 제2항. 1993. 8. 12. 신설. [법리] 2004두9982). 재결·판결 확정 뒤 1년 안의 정정 부과를
허용한 후문은 뒤에 더해졌는데 시행일을 확인하지 못해, 그런 부과라고 인정되면 결론을 내지 않는다. -/
def PeriodBar (w : World) : Prop :=
  NewAct w ∧ ¬ OldAct w ∧ w.over5Years = some true ∧ w.correctionAfterRuling ≠ some true

/-- 제14조의 기간이나 예정통지 위반이 있지만 그것만으로 처분이 위법하지 않다.
[법리] 두 규정은 훈시규정이다(92누10562, 97누1211, 97누6636). 부과권의 제척기간이 지난 경우는 뺀다. -/
def DirectoryBreachOnly (w : World) : Prop :=
  (w.lateUnder14 = some true ∨ w.preNoticeDefect = some true) ∧ ¬ PeriodBar w

/-! ## 다른 법률의 부과금 면제와의 관계 -/

/-- 조합의 부과금 면제 조항이 개발이익환수법의 감면 조항보다 새 법이어서 면제된다.
[법리] 둘은 같은 특별규정으로 서로 모순되므로 신법이 우선한다(96누7298, 2006두13473). -/
def CoopExempt (w : World) : Prop :=
  ∃ c l, w.coopExemptionLaw = some c ∧ w.levyReliefLaw = some l ∧ l < c

/-! ## 학교용지부담금: 특례법 제2조 제2호, 제5조 -/

/-- 부담금을 부과할 수 있는 근거 법률에 따른 개발사업이다.
* 원래의 법률: 법률 제6219호(2000. 1. 28. 공포, 30일 경과 후 시행) 부칙 제2항에 따라 그 뒤 승인된 사업.
* 건축법·도시정비 관계 법률: 법률 제6744호 부칙 제3항에 따라 2002. 12. 5. 이후 허가·인가된 사업.
* 공공주택 관계 법률: 법률 제14604호 부칙 제3조에 따라 2017. 3. 21. 이후 분양공고가 승인된 사업.
  [법리] 다른 법률의 인허가가 의제된다고 그 법률에 따른 개발사업이 되지는 않는다(2014두47686). -/
def ListedProject (w : World) : Prop :=
  match w.schoolAct with
  | some .original => ∃ d, w.schoolApproval = some d ∧ 20000228 ≤ d
  | some .added2002 => ∃ d, w.schoolApproval = some d ∧ 20021205 ≤ d
  | some .publicHousing => (∃ d, w.saleNotice = some d ∧ 20170321 ≤ d) ∧
      ∀ i, w.schoolImposed = some i → 20170321 ≤ i
  | some .unseen => w.actListedThen
  | none => False

/-- 세대 수가 늘지 않은 정비사업·도시개발사업이다(제5조 제1항 제3호·제5호). 근거 법률이 주택법뿐인 사업은 아니다. -/
def NoIncreaseRenewal (w : World) : Prop :=
  (w.schoolAct = some .added2002 ∨ w.schoolAct = some .unseen) ∧ w.renewalOrUrbanDev = some true ∧
    w.householdsIncreased = some false

/-- 부과 대상에서 빠지는 개발사업분이다(제5조 제1항 단서).
* 이주용·임대주택: 제1호·제2호.
* 정비사업 조합원분과 [법리] 현금청산분: 새로 공급되는 주택이 아니다(2017두30122).
* 정비사업·도시개발사업의 결과 세대 수가 늘지 않은 경우: 제3호·제5호. 주택법만에 따른 사업에는 적용되지 않는다.
* 주거환경개선사업, 리모델링주택조합 구성원분: 제4호·제6호(신설된 때는 확인하지 못했다).
[법리] 단서는 열거 규정이라 주택법에 따른 개발사업분에는 적용되지 않는다(2023두48445). -/
def ExcludedUnits (w : World) : Prop :=
  w.unitKind = some .relocation ∨ w.unitKind = some .rental ∨ w.unitKind = some .renewalMember ∨
  w.unitKind = some .renewalCashOut ∨ w.unitKind = some .improvement ∨ w.unitKind = some .remodelingMember ∨
  NoIncreaseRenewal w

/-- 분양하는 자에게 부과했다. 2005. 3. 24. 법률 제7397호 전에는 분양받은 자가 의무자였고 그 규정은 위헌으로 결정됐다
(헌법재판소 2005. 3. 31. 선고 2003헌가20). 개정규정은 시행 뒤 분양공고가 승인된 사업분부터 적용한다. -/
def SellerCharged (w : World) : Prop :=
  w.schoolPayer = some .seller ∧ ∃ d, w.saleNotice = some d ∧ 20050324 ≤ d

/-- 분양공고 승인일과 사업 승인일에 따른 최소 세대 수.
* 2005. 3. 24. 전 승인된 사업: 300(법률 제7397호 부칙 제4항의 "종전의 규정").
* 그 뒤 승인되고 2025. 6. 20.까지 분양공고 승인: 100(2014두47686, 2023두48445가 인용한 조문).
* 2025. 6. 21. 이후 분양공고 승인: 300(현행 제2조 제2호, 법률 제20568호 부칙 제1조·제2조). -/
def minHouseholds (approval notice : Date) : Nat :=
  if approval < 20050324 then 300 else if notice < 20250621 then 100 else 300

/-- 세대 수 요건을 갖췄다. 승인일이나 분양공고 승인일을 모르면 서지 않는다. -/
def HouseholdsMet (w : World) : Prop :=
  ∃ n a d, w.households = some n ∧ w.schoolApproval = some a ∧ w.saleNotice = some d ∧ minHouseholds a d ≤ n

/-- 학교용지부담금의 부과 요건을 갖췄다. 부과는 재량이라([법리] 2023두48445) 처분이 적법하다는 뜻은 아니다.
취학 인구 감소 지역, 노인복지주택, 무상공급, 현금 납부에 따른 면제(제5조 제5항 제2호~제5호)는 옮기지 않았다. -/
def SchoolLevy (w : World) : Prop :=
  ListedProject w ∧ HouseholdsMet w ∧ SellerCharged w ∧ ¬ ExcludedUnits w ∧
    w.schoolSiteDonated ≠ some true

/-- 기존 세대 수를 이유로 부담금을 매기지 못하는 사업이다. 조문에서 기존 세대를 고려하도록 한 것은 세대 수가 늘지 않은
정비사업·도시개발사업(제3호·제5호)뿐이다. [법리] 그 밖에는 기존 세대를 반드시 빼야 하는 것은 아니다(2023두48445). -/
def MustSubtractExisting (w : World) : Prop := NoIncreaseRenewal w

/-- 정비사업에서 기존 가구 수를 센 기준이 옳다. [법리] 실제 거주하던 가구 수로 센다(2020두49041, 2023다252551). -/
def CountRight (w : World) : Prop :=
  w.renewalOrUrbanDev = some true ∧ w.countBasis = some .actualResidents

/-- 정비사업에서 기존 가구 수를 실제 거주와 다른 기준으로 세었다. [법리 actual_residents] 실제 거주하던 가구 수로 세어야 한다(2020두49041).
[법리 tenants_counted] 거기에는 세입자 가구도 넣어야 하므로 일부라도 빼면 잘못이다(2023다252551). -/
def CountWrong (w : World) : Prop :=
  w.renewalOrUrbanDev = some true ∧ (w.countBasis = some .otherBasis ∨ w.countBasis = some .tenantsPartlyExcluded)

/-! ## 2027-01에 더한 규칙

위 정의는 그대로 두고, 판결이 실제로 가른 점에 맞는 규칙을 따로 더했다. 결론의 한 부분만 말하는 것은 `rules.json`의
`weak_goals`에 있다. -/

/-- 택지개발사업에 들어 있는 임대주택용지라 개발이익을 산정할 때 뺀다. 5년 이상 임대하려고 임대주택법에 따라 임대주택을 건설하는 사업은
부과대상에서 빠진다(2008. 6. 25. 개정 전 시행령 별표 1 제1호. `rentalPart`). [법리] 택지개발사업 속의 임대주택 건설사업은 부담금에서는 별개의 사업이므로
그 토지를 뺀 나머지 토지의 지가로 개발이익을 산정한다(2014두2737). 사업 전체가 부과대상인지(`Covered`)는 말하지 않는다. -/
def RentalLandOut (w : World) : Prop :=
  w.inHousingSite = some true ∧ w.rentalPart = some true

/-- 사업 완료 전에 지위를 승계한 자가 제6조 제1항 제3호에 따라 의무를 진다. [법리] 이 규정은 승계 당사자 사이에 개발부담금의 승계에 관한 약정이
가능함을 전제로 하고, 약정이 불가능한 경우에는 적용하지 않는다(2000두2655: 경락으로 넘겨받은 경우). 실제로 약정을 했으면 이 전제가 선다.
개발이익이 귀속되지 않았다는 등 다른 특별한 사정은 말하지 않는다. 앞 사업자의 사업이 중단되어 완료가 불가능해진 경우(제9조 제3항 제3호, 2000두2655)도 보지 않는다. -/
def SuccessorBound (w : World) : Prop :=
  w.position = some .successor ∧ w.levyDeal = some true ∧ w.dealImpossible ≠ some true

/-- 합동개발방식의 택지조성사업에서 사실상 개발이 끝난 날을 종료 시점으로 삼은 것이 옳다.
[법리] 택지를 먼저 공급해 대금을 받았거나 주택건설업자가 착공했어도 특별한 사정이 없는 한 그때 개발이 사실상 끝났다고 볼 수 없고, 그때까지 끝나지 않았으면
그 뒤 사실상 끝난 날이 종료 시점이다(99두8923. 1993. 8. 12. 전후의 법률에서 같다). 그 뒤에도 조성공사를 계속했다는 사실을 요구해 특별한 사정이 있는 경우를 뺀다.
[법리] 사실상 끝났다는 것은 사용목적에 맞는 기반시설 공사까지 끝난 것이다(2022두37493). -/
def JointDevEnd (w : World) : Prop :=
  w.assumedEnd = some .workDone ∧ w.jointDevelopment = some true ∧ w.workDoneEarlier = some true ∧
    (w.saleEarlier = some true ∨ w.startEarlier = some true) ∧ w.worksContinued = some true ∧ w.infraDone = some true

/-- 시행령의 제5호 요건 가운데 매입 시기와 과세표준(시행령 제11조 제5항 제1호, 구 제9조 제5항 제1호)을 갖췄다: 부과 개시 시점 이전에 매입했고
([법리] 2007두22382, `BoughtBefore`) 매입가격이 취득세나 등록세의 과세표준이 됐다. 정상적인 거래가격인지는 말하지 않는다. -/
def TaxBasePurchase (w : World) : Prop := BoughtBefore w ∧ w.taxBase = some true

/-- 다툰 금액이 공제할 토지매입가액에 든다. [법리] 토지매입가격에는 토지를 취득하려고 매도인에게 지급한 모든 금액이 명목과 관계없이 들어간다
(93누24209, 2007두5103). 실제 매입가액을 기준으로 삼을 수 있는지(`ActualPriceBase`)는 말하지 않는다. -/
def InPurchasePrice (w : World) : Prop :=
  w.priceItem = some .salePrice ∨ w.priceItem = some .balanceLate

/-- 필지들이 모두 제10조 제3항 단서 제4호의 협의취득이 아니다. 2003. 1. 1. 전에 사업인정을 받은 사업에는 구 토지수용법을 적용하고(공익사업법 부칙(2002. 2. 4.) 제6조),
[법리] 제4호의 취득인지는 구 토지수용법령의 협의취득 절차(기업자의 토지조서 작성, 감정평가를 거친 보상액 산정, 소유자와의 협의)를 기준으로 가린다(2010두18734).
그 판결이 말한 대로 기업자가 아닐 때 샀거나, 토지조서 작성과 감정평가를 모두 하지 않고 산 필지만 넣는다(하나만 빠진 때는 말하지 않는다).
수용재결을 거친 필지에는 쓰지 않는다. 사업인정일은 최초 인가일(`permitDate`)로 본다. -/
def NoStatutoryDeal (w : World) : Prop :=
  (∃ d, w.permitDate = some d ∧ d < 20030101) ∧ w.plots ≠ [] ∧
    ∀ p ∈ w.plots, p.asOperator = some false ∨ (p.landReport = some false ∧ p.appraised = some false)

/-- 타인 소유 토지에 진입로를 낸 비용을 개발비용으로 공제한다. [법리] 개발대상 토지의 편익을 증진하려고 지출한 비용은 되도록 개발비용으로 인정하므로,
부과대상토지의 소유자가 자기 비용으로 사업구역 안의 타인 토지에 진입로를 개설해 자기 토지의 편익이 증진됐으면 그 비용을 공제한다(94누4981). -/
def OthersLandRoadCost (w : World) : Prop :=
  w.spent = some true ∧ w.roadOnOthers = some true ∧ w.benefitsOwnLand

/-- 조합 면제 조항의 시행일. [법리] 농업협동조합법 제8조는, 폐지된 옛 농업협동조합법에 같은 조항이 있었더라도 새로 제정된 법률이 시행된 2000. 7. 1.을
기준으로 신법인지를 가린다(2006두13473). 수산업협동조합법 제9조는 1970. 8. 12. 시행된 법률이다(제2239호, 96누7298). -/
def coopLawDate : CoopLaw → Date
  | .agri2000 => 20000701
  | .fishery1970 => 19700812

/-- 조합의 면제 조항이 개발이익환수법의 감면 조항보다 신법이어서 먼저 적용된다([법리] 신법 우선, 96누7298·2006두13473). `CoopExempt`와 달리 면제 조항의
시행일을 사실로 받지 않고 어느 법률인지에서 정한다. -/
def CoopLawFirst (w : World) : Prop :=
  ∃ c l, w.coopLaw = some c ∧ w.levyReliefLaw = some l ∧ l < coopLawDate c

/-- 학교용지·학교시설을 무상공급하는 경우라 부담금을 면제해야 한다(특례법 제5조 제4항 제4호, 현행 제5항 제4호. 법률 제9743호로 2009. 5. 28. 신설·시행).
[법리] 무상공급을 마친 경우뿐 아니라 무상공급 협약을 맺은 경우도 들고, 부과한 뒤에 요건을 갖췄으면 면제(납부했으면 환급)를 신청할 수 있다(2010누32534).
시행일 뒤에 한 면제·환급 결정에만 쓰고, 시행일 전에 무상공급을 이미 마친 경우에는 쓰지 않는다(판결은 이행 시기가 시행일에 걸친 사안이다).
협약만 하고 이행하지 않은 때도 법리로는 들지만, 이행한 날을 아는 경우만 규칙에 넣었다.
처음의 부과가 위법했다는 뜻은 아니다. -/
def FreeSupplyExempt (w : World) : Prop :=
  ∃ s e, (w.freeSupplyAgreed = some s ∨ w.freeSupplyDone = some s) ∧ w.exemptionDecided = some e ∧
    s ≤ e ∧ 20090528 ≤ e ∧ ∃ t, w.freeSupplyDone = some t ∧ 20090528 ≤ t

/-! ## 규칙에 관한 일반 정리 -/

theorem not_covered_of_not_kind (w : World) (h : ¬ KindMet w) : ¬ Covered w := fun c => h c.1

theorem not_covered_of_not_size (w : World) (h : ¬ SizeMet w) : ¬ Covered w := fun c => h c.2.1

/-- 대지조성을 하지 않은 주택건설사업은 대상이 아니다. -/
theorem not_covered_housing (w : World) (hk : w.kind = some .housing) (hl : w.landWork = some false) :
    ¬ Covered w :=
  not_covered_of_not_kind w (by simp [KindMet, hk, hl])

theorem not_covered_of_done (w : World) (h : FinishedBeforeAct w) : ¬ Covered w :=
  fun c => c.2.2.2.1 h

/-- 최소 면적은 하나로 정해진다. -/
theorem minArea_unique (w : World) {s t : Nat} (hs : MinArea w s) (ht : MinArea w t) : s = t := by
  obtain ⟨d, hd, hs⟩ := hs
  obtain ⟨e, he, ht⟩ := ht
  rw [hd] at he; cases he
  rcases hs with ⟨h1, h2⟩ | ⟨z, hz, h2⟩ <;> rcases ht with ⟨h3, h4⟩ | ⟨y, hy, h4⟩
  · rw [h2, h4]
  · simp [threshold, h1] at h4; omega
  · simp [threshold, h3] at h2; omega
  · rw [hz] at hy; cases hy; rw [h2] at h4; exact Option.some.inj h4

/-- 그 사업만으로 면적이 모자라고 합산할 수 없으면 규모 요건을 갖추지 못한다. -/
theorem not_size_of_below (w : World) (hb : BelowAlone w) (hc : ¬ Combined w) : ¬ SizeMet w := by
  obtain ⟨t, a, ht, ha, hlt⟩ := hb
  intro ⟨t', a', ht', ha', h⟩
  have := minArea_unique w ht ht'
  rw [ha] at ha'; cases ha'
  rcases h with h | h
  · omega
  · exact hc h.1

/-- 그 사업만으로 면적이 모자라면, 합산할 다른 사업이 없는 한 대상이 아니다. -/
theorem not_covered_of_below (w : World) (hb : BelowAlone w) : ¬ Combined w → ¬ Covered w :=
  fun hc => not_covered_of_not_size w (not_size_of_below w hb hc)

/-- 그 사업만으로 면적이 모자라고 다른 사업이 합산할 수 없는 것이면 규모 요건을 갖추지 못한다. -/
theorem not_size_of_excluded (w : World) (hb : BelowAlone w) (hx : w.otherExcluded = some true) : ¬ SizeMet w := by
  obtain ⟨t, a, ht, ha, hlt⟩ := hb
  intro ⟨t', a', ht', ha', h⟩
  have := minArea_unique w ht ht'
  rw [ha] at ha'; cases ha'
  rcases h with h | h
  · omega
  · exact h.2.1 hx

/-- 지위에 따른 원칙으로 의무자가 아니고 특별한 사정도 없으면 납부 의무자가 아니다. -/
theorem not_liable_of_position (w : World) (h : NotLiableByPosition w) (hs : ¬ w.specialCircumstance) :
    ¬ Liable w := by
  obtain ⟨p, hp, hd⟩ := h
  rintro (h1 | ⟨q, hq, h1, _⟩ | ⟨_, _, _, h1⟩ | ⟨h1 | h1, _⟩ | ⟨h1, _⟩)
  · rw [hp] at h1; cases h1; simp [defaultLiable] at hd
  · rw [hp] at hq; cases hq; rw [hd] at h1; cases h1
  · exact hs h1
  · rw [hp] at h1; cases h1; simp [defaultLiable] at hd
  · rw [hp] at h1; cases h1; simp [defaultLiable] at hd
  · rw [hp] at h1; cases h1; simp [defaultLiable] at hd

/-- 옛 법률이 적용되면 조합원은 납부 의무자가 아니다. -/
theorem not_liable_member_old (w : World) (hp : w.position = some .unionMember) (ho : OldAct w) :
    ¬ Liable w := by
  rintro (h1 | ⟨q, hq, h1, _⟩ | ⟨q, hq, h1, _⟩ | ⟨h1 | h1, _⟩ | ⟨_, _, h1, _⟩)
  · rw [hp] at h1; cases h1
  · rw [hp] at hq; cases hq; simp [defaultLiable] at h1
  · rw [hp] at hq; cases hq; simp [defaultLiable] at h1
  · rw [hp] at h1; cases h1
  · rw [hp] at h1; cases h1
  · exact h1 ho

/-- 준공 뒤의 분양은 종료 시점을 앞당기지 않는다. -/
theorem not_early_sale (w : World) (h : w.saleEarlier = some false) : ¬ EndsEarlyBy w .sale := by
  simp [EndsEarlyBy, h]

/-- 옛 법률이 적용되면 제척기간이 문제 되지 않는다. -/
theorem no_bar_old (w : World) (h : OldAct w) : ¬ PeriodBar w := fun b => b.2.1 h

theorem not_school_of_not_listed (w : World) (h : ¬ ListedProject w) : ¬ SchoolLevy w := fun s => h s.1

theorem not_school_of_excluded (w : World) (h : ExcludedUnits w) : ¬ SchoolLevy w := fun s => s.2.2.2.1 h

/-- 분양받은 사람에게 한 부과는 근거가 없다. -/
theorem not_school_of_buyer (w : World) (h : w.schoolPayer = some .buyer) : ¬ SchoolLevy w := by
  intro s
  have := s.2.2.1.1
  rw [h] at this; cases this

/-- 모델을 적을 때 쓰는 기본값. 아무 사실도 인정되지 않은 세계다. -/
def World.base : World where
  kind := none
  permitDate := none
  permitArea := none
  zone := none
  capitalRegion := none
  landWork := none
  landPermit := none
  planApproved := none
  built := none
  buildingUse := none
  categoryChanged := none
  changedArea := none
  otherArea := none
  otherExcluded := none
  sameEntity := none
  touching := none
  within5Years := none
  doneBeforeAct := none
  usedBeforeAct := none
  rentalPart := none
  itemFits := False
  oneLandSocially := False
  splitInSubstance := False
  jointOperation := False
  projectEnd := none
  oldActApplied := none
  position := none
  unionDissolved := none
  unionShort := none
  specialCircumstance := False
  gainAccrues := False
  assumedEnd := none
  works := none
  buyer := none
  saleEarlier := none
  startEarlier := none
  tempUseEarlier := none
  workDoneEarlier := none
  gradedBeforeStart := none
  developedThen := False
  priceRegime := none
  priceShown := none
  acquisition := none
  contractBefore := none
  paidBefore := none
  paidAsAgreed := none
  taxBase := none
  bookPrice := none
  normalPrice := False
  costKind := none
  spent := none
  byLawOrCondition := none
  demanded := none
  approvedSalePrice := none
  valuedBySalePrice := none
  notPassedOn := False
  publicDuty := False
  related := False
  lateUnder14 := none
  preNoticeDefect := none
  over5Years := none
  correctionAfterRuling := none
  coopExemptionLaw := none
  levyReliefLaw := none
  schoolAct := none
  schoolApproval := none
  saleNotice := none
  schoolImposed := none
  households := none
  schoolPayer := none
  unitKind := none
  renewalOrUrbanDev := none
  householdsIncreased := none
  countBasis := none
  schoolSiteDonated := none
  actListedThen := False
  inHousingSite := none
  levyDeal := none
  dealImpossible := none
  jointDevelopment := none
  worksContinued := none
  infraDone := none
  priceItem := none
  plots := []
  roadOnOthers := none
  benefitsOwnLand := False
  coopLaw := none
  freeSupplyAgreed := none
  freeSupplyDone := none
  exemptionDecided := none

/-! ## 날짜 경계와 반례 -/

example : threshold 19920824 .otherUrban none = some 330000 := by decide
example : threshold 19920825 .otherUrban none = some 165000 := by decide
example : threshold 19930811 .nonUrban none = some 330000 := by decide
example : threshold 19940516 .greenbeltOwner none = none := by decide
example : threshold 19970625 .greenbeltOwner none = some 165000 := by decide
example : threshold 19930811 .otherUrban none = some 165000 := by decide
example : threshold 19930812 .otherUrban none = some 99000 := by decide
example : threshold 19930811 .metroUrban none = some 165000 := by decide
example : threshold 20161231 .metroUrban none = some 66000 := by decide
example : threshold 20170101 .metroUrban none = some 100000 := by decide
example : threshold 20191231 .nonUrban none = some 250000 := by decide
example : threshold 20200101 .nonUrban none = some 165000 := by decide
example : threshold 20230831 .otherUrban (some false) = some 99000 := by decide
example : threshold 20230901 .otherUrban (some false) = some 150000 := by decide
example : threshold 20230901 .otherUrban (some true) = some 99000 := by decide
example : threshold 20230901 .otherUrban none = none := by decide
example : threshold 20250101 .otherUrban (some false) = some 99000 := by decide

/-- 시행일 하루 차이로 옛 법률과 개정 법률이 갈린다. -/
example : OldAct { World.base with projectEnd := some 19930811 } := Or.inr ⟨_, rfl, by decide⟩
example : NewAct { World.base with projectEnd := some 19930812 } := Or.inr ⟨_, rfl, by decide⟩
example : ¬ OldAct { World.base with projectEnd := some 19930812 } := by simp [OldAct, World.base]

/-- 아무 사실도 모르면 부정의 사유(`BelowAlone`, `Waived`, `ExcludedUnits`, `EndWrong`, `PeriodBar`)도 서지 않는다. -/
example : ¬ BelowAlone World.base := by simp [BelowAlone, MinArea, World.base]
example : ¬ Waived World.base := by simp [Waived, World.base]
example : ¬ ExcludedUnits World.base := by simp [ExcludedUnits, NoIncreaseRenewal, World.base]
example : ¬ EndWrong World.base := by simp [EndWrong, World.base]
example : ¬ NotLiableByPosition World.base := by simp [NotLiableByPosition, World.base]

/-- 면적이 모자라다는 사실만으로는 대상이 아니라고 할 수 없다: 공동시행이면 합산해서 대상이 된다. -/
example : ∃ w : World, BelowAlone w ∧ Covered w := by
  refine ⟨{ World.base with
    kind := some .landForming, permitDate := some 19910301, permitArea := some 200000, landWork := some true,
    landPermit := some true, otherArea := some 200000, jointOperation := True }, ?_, ?_⟩
  · exact ⟨330000, 200000, ⟨19910301, rfl, Or.inl ⟨by decide, rfl⟩⟩, rfl, by decide⟩
  · exact ⟨⟨rfl, rfl⟩, ⟨330000, 200000, ⟨19910301, rfl, Or.inl ⟨by decide, rfl⟩⟩, rfl,
      Or.inr ⟨Or.inr trivial, by simp [World.base], 200000, rfl, by decide⟩⟩, Or.inr ⟨19910301, rfl, by decide⟩, by simp [FinishedBeforeAct, World.base],
      by simp [World.base]⟩

/-- 징수하지 않는 기간의 경계(부칙 제4조). -/
example : ¬ Waived { World.base with permitDate := some 20031231, capitalRegion := some true } := by
  simp [Waived, World.base]
example : Waived { World.base with permitDate := some 20040101, capitalRegion := some true } :=
  ⟨_, rfl, by decide, Or.inr ⟨rfl, by decide⟩⟩
example : ¬ Waived { World.base with permitDate := some 20060101, capitalRegion := some false } := by
  simp [Waived, World.base]

/-- 세대 수 기준의 경계. -/
example : minHouseholds 20050323 20060101 = 300 := by decide
example : minHouseholds 20050324 20060101 = 100 := by decide
example : minHouseholds 20200101 20250620 = 100 := by decide
example : minHouseholds 20200101 20250621 = 300 := by decide

/-- 요건을 갖춘 사업이라도 징수하지 않는 기간에 인가받았을 수 있다. 그래서 `Covered`는 부과의 적법을 뜻하지 않는다. -/
example : ∃ w : World, Covered w ∧ Waived w := by
  refine ⟨{ World.base with
    kind := some .landForming, permitDate := some 20050101, permitArea := some 200000, landWork := some true,
    landPermit := some true, zone := some .nonUrban, capitalRegion := some false }, ?_, ?_⟩
  · exact ⟨⟨rfl, rfl⟩, ⟨165000, 200000, ⟨20050101, rfl, Or.inr ⟨.nonUrban, rfl, by decide⟩⟩,
      rfl, Or.inl (by decide)⟩, Or.inr ⟨20050101, rfl, by decide⟩, by simp [FinishedBeforeAct, World.base], by simp⟩
  · exact ⟨20050101, rfl, by decide, Or.inl ⟨rfl, by decide⟩⟩

/-- 2027-01에 더한 규칙의 반례: 요건 하나가 빠지면 서지 않는다. -/
example : ¬ SuccessorBound { World.base with position := some .successor } := by simp [SuccessorBound, World.base]
example : ¬ SuccessorBound { World.base with position := some .successor, levyDeal := some true, dealImpossible := some true } := by
  simp [SuccessorBound, World.base]
example : ¬ JointDevEnd { World.base with
    assumedEnd := some .workDone, jointDevelopment := some true, workDoneEarlier := some true, saleEarlier := some true, infraDone := some true } := by
  simp [JointDevEnd, World.base]
example : ¬ TaxBasePurchase { World.base with contractBefore := some true, taxBase := some true } := by
  simp [TaxBasePurchase, BoughtBefore, World.base]
example : ¬ InPurchasePrice { World.base with priceItem := some .toOthers } := by simp [InPurchasePrice, World.base]
/-- 절차를 모두 밟은 필지가 하나라도 있으면 서지 않고, 사실을 모르는 필지가 있어도 서지 않는다. -/
example : ¬ NoStatutoryDeal { World.base with permitDate := some 20010706, plots := [{ asOperator := some false }, {}] } := by
  simp [NoStatutoryDeal, World.base]
/-- 감정평가만 빠졌으면 서지 않는다. -/
example : ¬ NoStatutoryDeal { World.base with permitDate := some 20010706, plots := [{ asOperator := some true, landReport := some true, appraised := some false }] } := by
  simp [NoStatutoryDeal, World.base]
example : ¬ NoStatutoryDeal { World.base with permitDate := some 20030101, plots := [{ asOperator := some false }] } := by
  simp [NoStatutoryDeal, World.base]
example : ¬ OthersLandRoadCost { World.base with spent := some true, roadOnOthers := some true } := by
  simp [OthersLandRoadCost, World.base]
/-- 수산업협동조합은 신법인 개발이익환수법의 감면 조항에 밀린다(96누7298). -/
example : ¬ CoopLawFirst { World.base with coopLaw := some .fishery1970, levyReliefLaw := some 19930812 } := by
  simp [CoopLawFirst, coopLawDate, World.base]
example : CoopLawFirst { World.base with coopLaw := some .agri2000, levyReliefLaw := some 19930812 } :=
  ⟨_, _, rfl, rfl, by decide⟩
/-- 법 시행 뒤에 인가받은 사업은 시행 전에 끝난 사업이 될 수 없다. -/
example : ¬ FinishedBeforeAct { World.base with permitDate := some 19910509, usedBeforeAct := some true } := by
  simp [FinishedBeforeAct, World.base]
/-- 시행규칙이 정하지 않은 건축물이면 지목이 바뀌어도 대상이 아니다. -/
example : ¬ KindMet { World.base with kind := some .landCategory, permitDate := some 19950101, built := some true, buildingUse := some .other, categoryChanged := some true } := by
  simp [KindMet, ListedBuilding, World.base]
/-- 옛 법률에서도 조성을 마치기 전의 착공은 종료 시점이 아니다. -/
example : ¬ EndsEarlyBy { World.base with oldActApplied := some true, startEarlier := some true, gradedBeforeStart := some false } .buildStart := by
  simp [EndsEarlyBy, NewAct, World.base]

/-- 시행일 전의 결정에는 쓰지 않는다. -/
example : ¬ FreeSupplyExempt { World.base with freeSupplyAgreed := some 20080310, exemptionDecided := some 20090527 } := by
  simp [FreeSupplyExempt, World.base]
/-- 시행일 전에 무상공급을 마쳤으면 서지 않는다. -/
example : ¬ FreeSupplyExempt { World.base with freeSupplyDone := some 20080310, exemptionDecided := some 20090928 } := by
  simp [FreeSupplyExempt, World.base]

/-- 건축법·정비사업의 경계(2002. 12. 5.). -/
example : ¬ ListedProject { World.base with schoolAct := some .added2002, schoolApproval := some 20021204 } := by
  simp [ListedProject, World.base]
example : ListedProject { World.base with schoolAct := some .added2002, schoolApproval := some 20021205 } :=
  ⟨_, rfl, by decide⟩

end VJK.Admin.DevCharge

import VerifiedJudgeKr.Basic

/-!
# 국유재산·공유재산·도로·하천의 무단점유 변상금과 사용료·대부료 (명제 규칙)

조문 원문은 싣지 않는다. 참조와 확인한 범위는 `docs/stateprop72/rules.json`과 `docs/stateprop72/versions.md`에 있다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것.
2. **평가적 원시 술어**(`World`의 `Prop` 필드와 `rules.json`의 `evaluative`): 원자 사실로 풀지 못한 판단.
   판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓸 수 있다.
3. **법령 규칙**(이 파일의 `def`): 조문을 옮긴 명제. 판례 법리에서 온 것은 `[법리]`로 표시하고
   출처 판결을 `rules.json`의 `doctrines`에 적는다.

값 필드의 `none`은 "판결문이 말하지 않음"이다. 부정 결론은 `none`이 아니라 적극적으로 인정된 사실에서만 나온다.
그래서 판례 파일은 `= none`을 전제로 적지 않는다.

## 다루는 범위

* 대상: 국유재산법 제7조·제72조(옛 제5조·제51조), 공유재산 및 물품 관리법 제6조·제81조(옛 지방재정법 제87조),
  도로법 제72조(옛 제80조의2·제94조), 하천법 제37조 제3항(옛 제33조).
* 산정: 사용료·대부료의 100분의 120(옛 하천법·도로법은 점용료 상당액), 재산가액을 어느 때의 상태로 평가하는지, 사용료 조정의 배제, 점용료의 기준 토지.
* 시효: 국유재산법 제73조의3, 국가재정법 제96조(옛 예산회계법 제96조·제98조), 지방재정법 제82조·제83조의 5년.
* 다루지 않음: 점유취득시효, 세금, 점용허가의 요건 자체, 요율 구간, 분할납부.
-/

namespace VJK.Property.StateUse

/-! ## 원자 사실의 어휘 -/

/-- 처분이나 청구의 근거가 된 법(사실: 판결문이 적은 적용 법조). -/
inductive Regime
  /-- 국유재산법. -/
  | state
  /-- 공유재산 및 물품 관리법(2006. 1. 1. 전에는 지방재정법). -/
  | localGov
  /-- 도로법. -/
  | road
  /-- 하천법. -/
  | river
  deriving Repr, DecidableEq

/-- 문제 된 재산의 성격(사실). -/
inductive Property
  /-- 국유재산. -/
  | stateOwned
  /-- 지방자치단체 소유 재산. -/
  | localOwned
  /-- 도로법의 노선 지정·인정 공고와 도로구역 결정·고시 또는 도시계획법 등의 절차를 거친 도로. -/
  | designatedRoad
  /-- 도로로 실제 쓰이지만 위 절차를 거치지 않은 땅. -/
  | factualRoad
  /-- 하천구역. -/
  | riverArea
  deriving Repr, DecidableEq

/-- 점유·사용의 모습(사실). -/
inductive Use
  /-- 그 땅 위 건물·공작물·시설의 소유자다(설치해 두고 있다). -/
  | ownsStructure
  /-- 문제 된 재산 자체(땅, 또는 국·공유인 건물)를 직접 점유하거나 사용했다. -/
  | direct
  /-- 문제 된 재산은 땅이고, 남이 소유한 지상 건물을 빌려 쓸 뿐이다. -/
  | buildingTenant
  /-- 점유·사용인지가 다투어진 모습(통행과 병존하는 이용, 집회·농성 등). `fixedUse` 판단으로 정한다. -/
  | contested
  deriving Repr, DecidableEq

/-- 그 재산에 관한 허가·계약의 모습(사실). -/
inductive Permit
  /-- 허가도 대부계약도 받은 일이 없다. -/
  | never
  /-- 허가·대부로 점유를 시작했고, 기간이 끝난 뒤 새 허가·계약 없이 계속 점유했다. -/
  | expired
  /-- 그 재산에 관하여 아무 권한이 없는 사람에게서 점유만 넘겨받거나 빌렸다. 본인은 허가·대부를 받지 않았다. -/
  | fromThirdParty
  /-- 허가나 사용 허락을 받은 사람에게서 관리청의 승인 없이 점유를 넘겨받았다. 본인은 허가·대부를 받지 않았다. -/
  | fromPermittee
  /-- 허가받은 면적을 넘어 점용한 부분이다. -/
  | beyondArea
  /-- 면적 밖의 허가 내용을 넘어 점용했다. -/
  | beyondScope
  /-- 점유자 본인이 문제 된 기간에 관하여 허가·대부계약을 받았고 그 효력은 다투어지지 않았다. -/
  | valid
  deriving Repr, DecidableEq

/-- 점유를 뒷받침하는 허가·대부 밖의 사정(사실). 법적 효과는 `Justified`가 정한다. -/
inductive Ground
  /-- 국가·지방자치단체와 그 땅을 공유하는 공유자다. -/
  | coOwner
  /-- 한 사람이 갖던 땅과 지상 건물 가운데 땅만 국가·지방자치단체로 넘어갔고, 점유자는 그때의 건물 소유자이거나
  그에게서 건물을 양수했다. 지상권을 포기했다고 볼 사정은 `World.special`로 둔다. -/
  | buildingSplit
  /-- 국·공유지 위 무허가 건물이 특정건축물 정리에 관한 특별조치법에 따라 준공검사필증을 받았고, 그 부지를
  필증을 받을 때의 면적 안에서 점유한다. -/
  | legalizedBuilding
  /-- 점유자가 사업시행의 인가·승인을 받은 사업시행자이고, 그로써 땅의 점용·사용 허가가 의제되었으며, 그 땅의 소유권을
  넘겨받기로 되어 있다. -/
  | permitDeemed
  /-- 점유자가 사업시행인가를 받은 사업시행자이고, 사업시행계획에 그 일반재산이 사업시행자에게 양도되는 것으로 예정되어 있으며,
  사용관계를 달리 정한 것이 없고, 그 뒤 소유권을 넘겨받았다(또는 넘겨받는 데 상당한 기간이 지나지 않았다). -/
  | plannedTransferee
  deriving Repr, DecidableEq

/-- 부과·징수를 한 자(사실). -/
inductive Levier
  /-- 그 재산의 관리청(중앙관서의 장, 지방자치단체의 장). -/
  | manager
  /-- 부과·징수나 관리 사무를 위임받은 행정청(조례·규칙에 따른 내부 위임 포함). -/
  | delegated
  /-- 일반재산의 관리·처분 사무를 위탁받은 자(한국자산관리공사 등). -/
  | entrusted
  /-- 행정재산의 관리를 위탁받은 자. -/
  | entrustedAdmin
  /-- 도로관리청. -/
  | roadAuthority
  /-- 하천관리청. -/
  | riverAuthority
  deriving Repr, DecidableEq

/-- 부과·징수 권한을 위임한 자(사실). -/
inductive Delegator
  /-- 시·도지사(그 시·도를 관할구역으로 하는 지방자치단체의 장). -/
  | governor
  /-- 중앙행정기관의 장(그 소속기관의 장 포함). -/
  | nationalAgency
  deriving Repr, DecidableEq

/-- 위임의 형식(사실). -/
inductive DelegationForm
  /-- 그 지방자치단체의 조례·규칙으로 관할구역 안의 시장·군수·구청장에게 위임했다. -/
  | localRule
  /-- 법률·대통령령·부령이 직접 위임했다. -/
  | statute
  deriving Repr, DecidableEq

/-- 재산가액을 평가할 때 바탕으로 삼은 땅의 상태(사실). -/
inductive Condition
  /-- 점유를 시작할 당시의 이용 상태. -/
  | atStart
  /-- 점유자가 바꾼 뒤의 현재 이용 상태. -/
  | altered
  deriving Repr, DecidableEq

/-- 행사된 권리의 종류(사실). -/
inductive Claim
  /-- 변상금의 부과·징수권. -/
  | surcharge
  /-- 변상금 연체료의 부과·징수권. 날마다 따로 발생한다([법리 overdue_accrues_daily] 2012두16787). -/
  | overdue
  /-- 국유·공유 일반재산의 대부료(연체료 포함) 채권. -/
  | rent
  /-- 국가·지방자치단체가 무단점유자에게 갖는 민사상 부당이득반환채권. -/
  | ownerUnjust
  /-- 납부자가 국가·지방자치단체에 갖는 과오납금 부당이득반환채권. -/
  | refund
  deriving Repr, DecidableEq

/-- 민사채권을 최고한 뒤 이어서 한 일(사실). 민법 제174조가 적은 것(재판상의 청구, 파산절차참가, 화해를 위한 소환, 임의출석, 압류·가압류·가처분)만 센다. -/
inductive FollowUp
  /-- 판결문이 말하지 않는다. -/
  | unknown
  /-- 그런 일이 없었다고 판결문이 적었다. -/
  | nothing
  /-- 이날 했다. -/
  | action (d : Date)
  deriving Repr, DecidableEq

/-- 시효를 끊는 사유(사실). -/
inductive InterruptKind
  /-- 납입고지(납부고지, 부과처분의 고지). -/
  | paymentNotice
  /-- 재판상 청구. -/
  | suit
  /-- 압류. -/
  | seizure
  /-- 독촉(강제징수 절차의 독촉, 민사채권이면 최고). `next`는 민사채권일 때만 쓴다. -/
  | demand (next : FollowUp)
  /-- 교부청구. -/
  | distributionClaim
  /-- 채무의 승인. -/
  | acknowledgment
  deriving Repr, DecidableEq

/-- 시효중단 사유 하나. -/
structure Interrupt where
  kind : InterruptKind
  /-- 그 행위로 행사된 권리. -/
  right : Claim
  /-- 중단된 날. -/
  on : Date
  /-- 다시 진행을 시작한 날. 판결문이 말하지 않으면 `none`이다. 그때는 시효가 완성되었다는 결론을 낼 수 없다. -/
  restart : Option Date
  deriving Repr, DecidableEq

/-- 처분·행위의 종류(사실). -/
inductive Act
  /-- 변상금 부과. -/
  | levySurcharge
  /-- 행정재산의 사용·수익허가(그 거부 포함). -/
  | permitDecision
  /-- 일반(잡종)재산의 대부계약(대부 신청의 거부 포함). -/
  | leaseDecision
  /-- 일반(잡종)재산의 대부료 납부고지. -/
  | rentNotice
  /-- 사용허가·점용허가를 근거로 한 사용료·점용료 부과. -/
  | levyFee
  deriving Repr, DecidableEq

/-- 납부의 근거가 된 부과처분의 현재 상태(사실). -/
inductive LevyState
  /-- 당연무효다(판결문이 다툼 없이 전제하거나 확정된 경우). -/
  | void
  /-- 취소되었다. -/
  | revoked
  /-- 취소되지 않았고, 당연무효가 아니라는 점은 다투어지지 않았다. -/
  | standing
  deriving Repr, DecidableEq

/-- 부당이득액의 산정 방법(사실: 원고가 구하거나 원심이 쓴 방법). -/
inductive Measure
  /-- 법령이 정한 방법으로 산출한 대부료·사용료. -/
  | statutoryFee
  /-- 조정대부료: 법령대로 산출한 대부료를 증가율 상한 규정으로 감액 조정한 것. -/
  | adjustedFee
  /-- 법령의 산출 방법을 떠난 시가 임료(감정액 등). -/
  | marketRent
  deriving Repr, DecidableEq

/-- 도로점용료의 기준 토지에 관한 규칙(사실: 처분에 적용된 법령·조례). -/
inductive RefRule
  /-- 점용 부분과 닿아 있는 토지(도로부지 제외)로 정한 시행령 별표·조례. -/
  | touching
  /-- 옛 조례의 "인근(인접한) 토지". -/
  | nearby
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다. -/
structure World where
  /-- 근거 법. -/
  regime : Regime
  /-- 재산의 성격. -/
  property : Option Property
  /-- 점유·사용의 모습. -/
  use : Option Use
  /-- 허가·계약의 모습. -/
  permit : Option Permit
  /-- 허가·대부 밖의 근거. -/
  ground : Option Ground
  /-- 점유자가 사업시행인가(사업시행계획의 인가)를 받은 날. -/
  approvedOn : Option Date
  /-- 다른 법률의 인가·승인으로 그 땅의 점용·사용 허가가 의제된 날. -/
  deemedOn : Option Date
  /-- 문제 된 점유 기간의 첫날. -/
  useFrom : Option Date
  /-- 문제 된 점유 기간의 끝날. -/
  useTo : Option Date
  /-- 적용된 법조가 "기간이 만료된 뒤 다시 허가 등을 받지 않고 계속 점유한 자"를 대상으로 적고 있는지.
  판결문이 적용 법조를 적은 경우만 `some`. -/
  expiryClause : Option Bool
  /-- 점유자(국유는 피상속인·전주 포함, 공유는 피상속인·포괄승계의 전주만 포함)가 등기부 등 공부의 명의인에게서 그 재산의
  권리를 취득했는지. -/
  boughtFromRegistered : Option Bool
  /-- 그 재산이 취득한 뒤에 국·공유재산으로 밝혀져 귀속되었는지. -/
  foundPublicLater : Option Bool
  /-- 국가·지방자치단체가 그 재산을 일정 기간 점유하거나 쓰게 했는지. -/
  letByGov : Option Bool
  /-- 쓰게 한 상대방이 점유자 본인(또는 그 포괄승계인)인지. 상대방에게서 건물 등을 산 사람이면 `some false`. -/
  letToOccupant : Option Bool
  /-- 쓰게 한 일정 기간의 끝날. -/
  letUntil : Option Date
  /-- 관리청이 그 점유자(점유 부분)에게 변상금을 처음 부과한 날. -/
  firstLevy : Option Date
  /-- 도로관리청이 도로관리청으로서 도로법상 초과점용등의 사실을 점용자에게 알린 날(다른 법에 근거한 통지는 아니다). -/
  roadNotice : Option Date
  /-- 위 통보를 받은 날부터 3개월 안에 도로점용허가를 받았는지. -/
  permitAfterNotice : Option Bool
  /-- 부과한 자. -/
  levier : Option Levier
  /-- 부과한 자가 위임받은 행정청일 때(`levier = some .delegated`), 위임한 자. -/
  delegator : Option Delegator
  /-- 그 위임의 형식. -/
  delegatedBy : Option DelegationForm
  /-- 부과한 날. -/
  levyDate : Option Date
  /-- 납부고지서나 사전통지서에 산출 근거를 적었는지. -/
  basisShown : Option Bool
  /-- 그 기간의 정당한 사용료·대부료·점용료 합계(그 액수가 다투어지지 않은 때만 적는다). -/
  properFee : Option Won
  /-- 부과한 변상금. -/
  levied : Option Won
  /-- 부과·징수에서 재산가액 평가의 바탕으로 삼은 상태. -/
  valuedOn : Option Condition
  /-- 재산가액을 결정한 때(그 사용료·대부료가 대응하는 기간의 첫날). -/
  valuedDate : Option Date
  /-- 점유가 시작된 뒤 소유자가 바뀌었는지. `some true`: 다른 국가·지방자치단체 등이 바뀐 상태의 땅을 취득해 새로 대부 등을 했다.
  `some false`: 점유자가 점유를 시작하거나 땅을 바꿀 때의 소유자와 재산가액을 정할 때의 소유자가 같다고 판결문이 적었다.
  소유자가 바뀌었다는 말이 없다는 것만으로 `some false`로 적지 않는다. -/
  ownerChanged : Option Bool
  /-- 도로점용료 기준 토지에 관한 규칙. -/
  refRule : Option RefRule
  /-- 기준으로 삼은 토지가 점용 부분과 닿아 있는지. -/
  refTouches : Option Bool
  /-- 점용 부분에 닿은 도로부지 아닌 토지가 있는지. -/
  touchingExists : Option Bool
  /-- 기준으로 삼은 토지가 도로부지인지. -/
  refIsRoad : Option Bool
  /-- 행사된 권리. -/
  claim : Option Claim
  /-- 그 권리를 행사할 수 있게 된 날(판결문이 적은 기산일). -/
  accrued : Option Date
  /-- 그 권리가 행사된 날(부과, 소 제기 등). -/
  exercised : Option Date
  /-- 판결문이 인정한 중단 사유. -/
  interrupts : List Interrupt
  /-- 법원이 `interrupts` 밖의 중단·정지 사유를 인정하지 않았고 시효 완성 여부를 판단했다(그렇게 말한 구절이 있을 때만 `true`). -/
  interruptsComplete : Bool
  /-- 민사소송으로 그 권리의 이행을 구했는지. -/
  civilSuit : Option Bool
  /-- 납부의 근거가 된 부과처분의 상태. -/
  levyState : Option LevyState
  /-- 부당이득액의 산정 방법. -/
  measure : Option Measure
  /-- 처분·행위의 종류. -/
  act : Option Act
  /-- 행정재산의 용도가 폐지되어 일반재산이 된 날. -/
  converted : Option Date
  -- 평가적 원시 술어
  /-- [평가] `property`의 값만으로 정해지지 않는 경우에(`Covered`), 그 재산이 그 법의 대상이다. -/
  otherwiseCovered : Prop
  /-- [평가] 조문이 바로 정하지 않은 자에게(`Authorized`) 부과 권한이 있다. -/
  levierEmpowered : Prop
  /-- [평가] 도로 점용 사실을 알린 뒤 3개월 안의 허가 여부를 모르는 기간에도 변상금을 징수하지 않는다. -/
  afterNoticeExempt : Prop
  /-- [평가][법리] 재산의 특정 부분을 유형적·고정적으로 특정한 목적을 위해 쓴다. -/
  fixedUse : Prop
  /-- [평가][법리] `ground`에 없는 사정으로 점유나 사용·수익을 정당화할 법적 지위에 있다. -/
  otherJustified : Prop
  /-- [평가] 명의인을 정당한 소유자로 믿었고 상당한(적절한) 대가를 지급했다. -/
  goodFaithPurchase : Prop
  /-- [평가] 국가·지방자치단체가 점유하게 한 사유가 재해대책 등 불가피한 사유다. -/
  unavoidableCause : Prop
  /-- [평가] 초과점용등이 측량기관 등의 오류로 인한 것이거나 그 밖에 점용자의 고의·과실로 인한 것이 아니다. -/
  noFault : Prop
  /-- [평가] 날짜와 조문으로 정해지지 않는 경우에(`ExpiryCovered`), 기간이 끝난 뒤의 계속 점유를 허가 없는 점유로 본다. -/
  expiredAsUnpermitted : Prop
  /-- [평가] 기준으로 삼은 토지의 용도가 점용의 주된 사용 목적과 같거나 비슷하다. -/
  refSimilarUse : Prop
  -- 2027-01에 더한 원자 사실(기본값은 '판결문이 말하지 않음')
  /-- 그 점유 기간에 대한 민사상 부당이득금(지연손해금 포함)으로 실제 변제받은 금액. -/
  civilPaid : Option Won := none
  /-- 같은 기간의 변상금·연체료에서 그 변제를 이유로 뺀 금액. -/
  surchargeCredited : Option Won := none
  /-- 종래의 부과처분에 따른 변상금 가운데 위 금액을 빼고 남은 것만 독촉했다. -/
  demandsRemainder : Bool := false
  /-- 점유자가 실제로 차지한 면적(100분의 1 ㎡). -/
  occupiedArea : Option Nat := none
  /-- 변상금을 셀 때 쓴 면적(100분의 1 ㎡). -/
  chargedArea : Option Nat := none
  /-- 옛 서울특별시공유재산관리조례 제23조의2(전년도보다 10% 이상 오른 대부료·사용료·변상금의 감액조정)의 적용이 문제 되었다. -/
  seoulAdjustClause : Bool := false
  /-- 변상금을 부과한 대상 연도. -/
  chargedYear : Option Nat := none
  /-- 옛 철도청소관국유재산관리규정(1996. 7. 31. 개정 전) 제30조 제1항 제4호 (나)목 '역 재산을 다방, 휴게소로 사용하는 경우'의 요율을 적용했다. -/
  stationShopRate : Bool := false
  /-- 다방·음식점 등으로 쓰는 그 건물이 국유재산인지. -/
  shopBuildingPublic : Option Bool := none
  /-- 기댄 법리가 "(달리) 특별한 사정이 없는 한", "특단의 사정이 없는 한"이라고 남겨 둔 사정이 있는지. 규칙마다 주석에 그 유보를 적는다.
  법원이 말하지 않았으면 `none`이고, `none`이라는 것을 전제로 적지 않는다(목표 앞의 가정 `w.special ≠ some true`로 드러낸다). -/
  special : Option Bool := none
  /-- 그 재산가액으로 산정한 대부료를 대부계약에 따라 지급받았는지. -/
  rentPaid : Option Bool := none
  /-- 사용허가나 사용신고의 수리를 전제로 정한 시설별 사용료 기준(조례 별표)의 사용요율로 변상금을 셌는지. -/
  permitTableRate : Option Bool := none

/-! ## 날짜 -/

/-- 5년 뒤의 같은 날. 민법 제157조·제160조: 첫날을 빼고 세면 5년은 이날의 끝에 찬다.
2월 29일이면 `YYYY0229`가 되는데 그해 2월 28일보다 크고 3월 1일보다 작아 비교 결과가 맞다.
**다루지 않는 범위**: 기간이 오전 0시부터 시작하면 첫날도 센다(민법 제157조 단서). 날마다 생기는 변상금 부과권의 기산일이 그런지는
판결의 셈이 갈린다. 95누12804는 1986. 11. 23.분이 1991. 11. 23.의 납입고지 때 이미 소멸했다고 했고(첫날을 센 결과), 2012두16787은
2003. 7. 3.분이 2008. 7. 3.의 부과 때 소멸하지 않았다고 했다(첫날을 세지 않은 결과). 이 규칙은 첫날을 세지 않으므로, 기산일의
5년 뒤 같은 날에 행사·중단된 경우의 `InTime`은 95누12804의 셈보다 하루 길다. -/
def fiveYearsAfter (d : Date) : Date := d + 50000

/-- 6개월 뒤의 같은 날(첫날을 빼고 센다). 그 달에 없는 날이면 그달 말일보다 크고 다음 달 1일보다 작아 비교 결과가 맞다. -/
def sixMonthsAfter (d : Date) : Date := if d / 100 % 100 ≤ 6 then d + 600 else d + 9400

/-! ## 대상 재산과 점유 -/

/-- 그 법의 적용을 받는 재산이다. 소유와 도로·하천 지정은 다른 축이다. 사실상 도로인 땅도 국유재산일 수 있다. 그래서
그 법이 묻는 축의 값이 아니면 부정하지 않고 `otherwiseCovered`로 받는다.
[법리] 도로는 노선 지정·도로구역 결정 등 절차를 거쳐야 도로법의 도로다(2010두28106). -/
def Covered (w : World) : Prop :=
  match w.regime, w.property with
  | .state, some .stateOwned => True
  | .state, some .localOwned => False
  | .localGov, some .localOwned => True
  | .localGov, some .stateOwned => False
  | .road, some .designatedRoad => True
  | .road, some .factualRoad => False
  | .river, some .riverArea => True
  | _, _ => w.otherwiseCovered

/-- 그 재산을 점유하거나 사용·수익한다.
[법리 building_owner_occupies_site] 건물 부지는 건물 소유자가 점유한다. 건물 소유자가 아닌 사람은 건물을 빌려 쓰더라도 부지를 점유하는 것이 아니다
(2024두31284, 2011두10348). [법리] 점유는 독점적·배타적일 필요가 없고 유형적·고정적 특별사용이면 된다(91누8173, 94누5830, 2018두48298). -/
def Occupies (w : World) : Prop :=
  match w.use with
  | some .ownsStructure => True
  | some .direct => True
  | some .buildingTenant => False
  | some .contested => w.fixedUse
  | none => False

/-! ## 허가·대부가 없음 -/

/-- 기간이 끝난 뒤의 계속 점유도 대상으로 적은 법이 적용된다.
* 국유재산법: 1994. 1. 5. 법률 제4698호로 개정된 옛 제51조 제1항이 이를 대상에 넣었다(98두7602의 법률 인용).
  개정 전 법은 1994. 2. 28.까지의 기간에 적용되었다(2005두8375의 기간 셈, 98두7831도 1994. 3. 1.을 경계로 나눈다.
  부칙은 보지 못했다). 그 전 기간은 대상이 아니다([법리 expired_not_covered] 87다카809, 92재누14, 93누13865).
* 공유재산: 옛 지방재정법 제87조 제1항 괄호(2007다51536의 인용으로 확인, 개정 시행일은 확인하지 못함)
  → 2006. 1. 1. 시행 공유재산 및 물품 관리법.
판결문이 적용 법조를 적었으면(`expiryClause`) 그에 따르고, 없으면 점유 기간의 날짜로 정한다. 기간이 경계에 걸치거나 날짜가
없거나 시행일을 확인하지 못한 때는 `expiredAsUnpermitted`를 받는다. -/
def ExpiryCovered (w : World) : Prop :=
  match w.expiryClause with
  | some b => b = true
  | none =>
    match w.regime, w.useFrom, w.useTo with
    | .state, some a, some z =>
      if 19940301 ≤ a then True else if z < 19940301 then False else w.expiredAsUnpermitted
    | .localGov, some a, _ => if 20060101 ≤ a then True else w.expiredAsUnpermitted
    | _, _, _ => w.expiredAsUnpermitted

/-- 이 법이나 다른 법률의 허가·대부계약 등을 받지 않은 점유다(국유 제72조·제2조 제9호, 공유 제81조·제2조 제9호,
도로 제72조 제1항, 하천 제37조 제3항). 허가 범위를 넘은 부분도 허가 없는 점유다(도로법 제72조 제1항은 명문).
[법리 third_party_no_effect] 권한 없는 제3자에게서 빌린 것은 관리청에 효력이 없다(94누4318).
[법리 permittee_transfer_no_effect] 허가나 사용 허락을 받은 사람에게서 관리청의 승인 없이 점유를 넘겨받은 것도 같다(98두7831 s8. 97누8021 s7·s8은 국가가 무상으로 쓰게 한
이재민에게서 양수한 경우다). -/
def Unpermitted (w : World) : Prop :=
  match w.permit with
  | some .never => True
  | some .fromThirdParty => True
  | some .fromPermittee => True
  | some .beyondArea => True
  | some .beyondScope => True
  | some .expired => ExpiryCovered w
  | some .valid => False
  | none => False

/-- 변상금 부과 대상의 본문 요건: 그 법의 재산을 허가·대부 없이 점유·사용했다.
빠지는 사유는 `Excluded`로 따로 둔다. 따라서 `Liable w`만으로는 부과처분이 적법하다는 뜻이 아니다. -/
def Liable (w : World) : Prop := Covered w ∧ Occupies w ∧ Unpermitted w

/-! ## 대상에서 빠지는 사유 -/

/-- [법리 justified_status] 점유나 사용·수익을 정당화할 법적 지위가 있으면 변상금 조항이 적용되지 않는다(91누5211, 92누18412, 2007다51536).
* [법리 co_owner] 공유자의 점유는 지분권에 기한 것이다(98두7732, 민법 제263조).
* [법리 building_split] 땅만 국가에 넘어간 건물의 소유자·양수인은 법정지상권의 부담 때문에 철거·명도를 청구받지 않는다(91누5211 s10·s11. 철거를
  구할 수 없다는 데까지는 84다카1131 전원합의체). "특별한 사정이 없는 한"이라는 유보가 있다(`special`: 지상권을 넘기지 않기로 했다거나 땅의 대부계약을 맺어 지상권을 포기했다고 볼 사정 등).
* 특정건축물 정리에 관한 특별조치법의 준공검사필증을 받은 건물의 부지는 사용이 승낙된 것이지만, 그 승낙은 변상금을 처음
  부과한 때 철회된다(2005두8375). 그래서 처음 부과한 날까지의 기간만 빠진다.
* [법리 project_acquirer] 점용이 의제된 사업시행자의 지위는 용도가 폐지되어도 "특단의 사정이 없는 한"(`special`) 소유권을 취득할 때까지 유지된다
  (2007다51536 s9, 2023다210991 s20). 의제된 날(`deemedOn`) 뒤에 시작한 기간만 빠진다.
* [법리 planned_transferee] 양도가 예정된 일반재산은 사용관계를 달리 정했다는 등의 "특별한 사정이 없는 한"(`special`) 사업시행인가 때부터 취득에
  상당한 기간 동안 사용할 지위가 있다(2023다210991 s14). 인가일(`approvedOn`) 뒤에 시작한 기간만 빠진다. 일반재산에 관한 법리라 국유·공유재산에만 둔다.
공유자·건물 소유자·특정건축물 부지의 사정은 땅의 소유에 관한 것이라 국유·공유재산에만 둔다. 도로·하천의 점용허가를 대신한다는
근거가 없다. 인가일·의제일에 걸친 기간은 그 날 전후로 쟁점을 나눈다. -/
def Justified (w : World) : Prop :=
  (match w.ground with
   | some .coOwner => w.regime = .state ∨ w.regime = .localGov
   | some .buildingSplit => (w.regime = .state ∨ w.regime = .localGov) ∧ w.special ≠ some true
   | some .permitDeemed => w.special ≠ some true ∧ ∃ a d, w.deemedOn = some a ∧ w.useFrom = some d ∧ a ≤ d
   | some .plannedTransferee => (w.regime = .state ∨ w.regime = .localGov) ∧ w.special ≠ some true ∧
       ∃ a d, w.approvedOn = some a ∧ w.useFrom = some d ∧ a ≤ d
   | some .legalizedBuilding => (w.regime = .state ∨ w.regime = .localGov) ∧
       ∃ z l, w.useTo = some z ∧ w.firstLevy = some l ∧ z ≤ l
   | none => False) ∨ w.otherJustified

/-- 공부의 명의인을 정당한 소유자로 믿고 상당한 대가로 권리를 취득했는데 뒤에 국·공유재산으로 밝혀졌다
(국유 제72조 제1항 제1호, 공유 제81조 제1항 제1호). 도로·하천에는 이 예외가 없다. -/
def BonaFideBuyer (w : World) : Prop :=
  (w.regime = .state ∨ w.regime = .localGov) ∧ w.boughtFromRegistered = some true ∧
    w.foundPublicLater = some true ∧ w.goodFaithPurchase

/-- 국가나 지방자치단체가 재해대책 등 불가피한 사유로 일정 기간 점유하게 했고, 문제 된 기간이 그 안이다
(국유 제72조 제1항 제2호, 공유 제81조 제1항 제2호). [법리] 쓰게 한 상대방에게서 양수한 사람에게는 미치지 않는다(97누8021). -/
def LetForDisaster (w : World) : Prop :=
  (w.regime = .state ∨ w.regime = .localGov) ∧ w.letByGov = some true ∧ w.letToOccupant = some true ∧
    w.unavoidableCause ∧ ∃ z u, w.useTo = some z ∧ w.letUntil = some u ∧ z ≤ u

/-- 고의·과실 없는 초과점용등(도로법 제72조 제2항·제3항).
* 2014. 7. 15. 시행 법률 제12248호. 부칙 제9조: 시행 뒤 초과점용등의 사실을 알리는 경우부터 적용한다.
  알리기 전의 점용 기간이면 시행 전 기간이라도 변상금을 징수하지 않는다([법리] 2017두56339).
* 제3항: 통보받은 날부터 3개월 안에 허가를 받지 않으면 통보한 날부터의 변상금을 징수할 수 있다. 허가 여부를 모르면 정하지 않는다.
* 옛 제94조 단서(2010. 9. 23. 시행 법률 제10156호가 넣음. 2014. 7. 14.까지): 허가 면적을 넘은 점용만 빠졌다. 허가가 아예
  없으면 과실이 없어도 대상이다. 이 단서에는 통보 요건이 없으므로 통보와 상관없이 점용한 때로 적용한다. 법률 제10156호 부칙에는
  이 단서의 적용례가 없어, 시행 전 점용분을 시행 뒤에 부과하는 경우는 빠지지 않는 것으로 두었다(점용한 때 기준).
통보일이나 2010. 9. 23.·2014. 7. 15.에 걸친 기간은 그 날 전후로 쟁점을 나눈다. -/
def RoadNoFault (w : World) : Prop :=
  w.regime = .road ∧ w.noFault ∧
    ((∃ n, w.roadNotice = some n ∧ 20140715 ≤ n ∧ ((∃ e, w.useTo = some e ∧ e < n) ∨
        (match w.permitAfterNotice with
         | some b => b = true
         | none => w.afterNoticeExempt))) ∨
      (w.permit = some .beyondArea ∧ ∃ a z, w.useFrom = some a ∧ w.useTo = some z ∧ 20100923 ≤ a ∧ z < 20140715))

/-- 변상금 부과 대상에서 빠진다. -/
def Excluded (w : World) : Prop :=
  Justified w ∨ BonaFideBuyer w ∨ LetForDisaster w ∨ RoadNoFault w

/-- 변상금을 부과했는데 그 사람이 대상에서 빠진다. 조항이 적용되지 않는 사람에 대한 부과이므로 근거가 없어 위법하다(91누5211 s8·s12).
당연무효인지는 `LevyVoid`로 따로 본다. -/
def LevyUnlawful (w : World) : Prop := w.act = some .levySurcharge ∧ Excluded w

/-- [법리 justified_levy_void] 점유나 사용·수익을 정당화할 법적 지위에 있는 사람에 대한 변상금 부과처분은 당연무효다
(2007다51536 s8, 2023두42584 s23, 2023다210991 s13). 그 지위가 아닌 다른 사유(단서 제1호·제2호 등)로 빠지는 경우는 말하지 않는다. -/
def LevyVoid (w : World) : Prop := w.act = some .levySurcharge ∧ Justified w

/-! ## 부과권자와 절차 -/

/-- 부과·징수가 위임한 지방자치단체 자체의 사무(자치사무)다. 사무의 성격은 판결문이 적은 값으로 받지 않고 법령에서 끌어낸다.
하천(1999. 8. 9. 전부개정 시행 전): 옛 하천법 제33조 제2항은 직할하천에서도 유지·관리하는 도지사를 점용료 등을 징수하는
관리청으로 보고, 제64조 제2항은 그 돈을 도의 수입으로 한다. [법리 delegated_levy] 그래서 도지사의 징수는 국가기관의 지위에서 하는 사무가
아니라 지방자치단체의 사무다(2004두947). 그 밖의 법과 시기는 보지 않아 정하지 않는다. -/
def OwnAffair (w : World) : Prop :=
  w.regime = .river ∧ w.delegator = some .governor ∧ ∃ d, w.levyDate = some d ∧ d < 19990809

/-- 위임받은 행정청의 권한이 법으로 정해진다: 자치사무를 조례·규칙으로 관할 시장·군수에게 위임했다(옛 지방자치법 제95조 제2항,
현행 제117조 제2항, [법리] 2004두947). 국가에서 위임받은 사무(기관위임사무)를 다시 위임할 때는 조례·규칙만으로 되지 않고 위임한
기관의 장의 승인이 있어야 하므로(옛 제95조 제4항) 여기에 들지 않는다. -/
def DelegationValid (w : World) : Prop :=
  w.levier = some .delegated ∧ w.delegatedBy = some .localRule ∧ OwnAffair w

/-- 부과한 자에게 그 법의 부과 권한이 있다.
* 국유: 중앙관서의 장과 일반재산의 사무를 위임·위탁받은 자(제2조 제11호, 제42조 제1항).
* 공유: 지방자치단체의 장. 일반재산의 사무를 위탁받은 자는 법률 제18086호(부칙 제1조: 2021. 4. 20. 공포 뒤 1년이 지난 날 시행,
  제8조: 그 뒤 위탁받은 자가 징수하는 경우부터)로 들어왔다.
* 위임받은 행정청: 위임이 유효해야 한다(`DelegationValid`). 위임받았다는 사실만으로 권한을 인정하지 않는다. 사무의 성격이나
  위임의 형식이 그 규칙에 들지 않으면(국유재산 사무의 위임, 기관위임사무 등) `levierEmpowered`로 받는다.
* [법리] 도로의 변상금은 도로 관리의 권한이라 부지의 소유와 무관하다(2003두7194).
* 행정재산의 관리수탁자 등 조문이 정하지 않은 경우는 `levierEmpowered`로 받는다. -/
def Authorized (w : World) : Prop :=
  match w.regime, w.levier with
  | .state, some .manager => True
  | .state, some .entrusted => True
  | .localGov, some .manager => True
  | .localGov, some .entrusted => (∃ d, w.levyDate = some d ∧ 20220421 ≤ d) ∨ w.levierEmpowered
  | .road, some .roadAuthority => True
  | .river, some .riverAuthority => True
  | _, some .delegated => DelegationValid w ∨ w.levierEmpowered
  | _, _ => w.levierEmpowered

/-- 산출 근거를 적지 않은 변상금 고지. 국유: 옛 시행령 제56조 제4항·제31조 제2항, 현행 시행령 제71조 제5항·제36조 제3항.
공유: 시행령 제81조 제2항. [법리 notice_basis] 고지서나 사전통지서에 산출 근거가 없으면 위법하다(99두2239, 2000두86). -/
def NoticeDefect (w : World) : Prop :=
  (w.regime = .state ∨ w.regime = .localGov) ∧ w.basisShown = some false

/-! ## 산정 -/

/-- 정당한 사용료·대부료·점용료에 대한 변상금(옛 하천법·도로법에서는 부당이득금)의 비율(100분의 몇). 부과한 날로 정한다.
* 하천: 1999. 8. 9. 시행 법률 제5893호가 점용료 등 상당액(옛 제33조 제3항, 2004두947)을 100분의 120으로 올렸다.
  부칙 제2조: 시행 뒤 처음 부과·징수하는 변상금부터.
* 도로: 같은 날 시행 법률 제5894호가 점용료 상당액(옛 제80조의2)을 100분의 120으로 올렸다. 부칙 제6조가 같은 꼴이다.
* 국유: 1982. 4. 1. 시행 법률 제3482호부터 100분의 120(그 전은 대부료 상당액). 공유: 1988. 5. 1. 시행 지방재정법 전부개정부터.
  그 전에 부과한 것은 적용례를 확인하지 못해 정하지 않는다.
부과한 날을 모르면 정하지 않는다. 그때는 `AmountWithin`도 `AmountOver`도 나오지 않는다. -/
def surchargeRate (w : World) : Option Int :=
  match w.regime, w.levyDate with
  | .river, some d => if d < 19990809 then some 100 else some 120
  | .road, some d => if d < 19990809 then some 100 else some 120
  | .state, some d => if d < 19820401 then none else some 120
  | .localGov, some d => if d < 19880501 then none else some 120
  | _, none => none

/-- 부과액이 정당한 사용료·대부료·점용료에 그때의 비율(`surchargeRate`)을 곱한 금액을 넘지 않는다(끝수를 버린 금액도 든다). -/
def AmountWithin (w : World) : Prop :=
  ∃ f s r, w.properFee = some f ∧ w.levied = some s ∧ surchargeRate w = some r ∧ s * 100 ≤ f * r

/-- 부과액이 정당한 사용료·대부료·점용료에 그때의 비율을 곱한 금액을 넘는다. -/
def AmountOver (w : World) : Prop :=
  ∃ f s r, w.properFee = some f ∧ w.levied = some s ∧ surchargeRate w = some r ∧ f * r < s * 100

/-- 재산가액을 평가할 때 바탕으로 삼아야 할 상태.
* 국유: 2009. 7. 31. 전에는 [법리 value_at_start] 점유를 시작할 당시의 상태(94누2510, 97누4098, 2002다20995). 그날 시행된 시행령(대통령령 제21641호)
  제29조 제2항 제1호의 "재산가액 결정 당시의 개별공시지가"부터는 현재 이용 상태([법리 value_current_2009] 2011다83431). 이 판결은 대부료
  사건이다. 변상금에는 시행령 제71조 제1항이 제29조 제1항부터 제4항까지를 쓰게 하므로 같다고 보았다(추론).
  2009. 7. 31. 전의 해석은 개발 전후에 소유자가 같은 경우에 관한 것이고(2012다23818 "국·공유재산을 대부받은"), 소유자가
  바뀌었거나 모르면 정하지 않는다. 그날부터는 소유자와 상관없이 현재 상태다.
* 공유: [법리 value_at_start_local] 점유를 시작할 당시의 상태(96누3951, 2012다23818, 2012다87010). 소유자가 바뀌고 새 대부계약을 맺었으면 그때의 상태다(2012다23818).
  소유자가 그대로라는 사실이 있을 때만 정한다. 시행령 제31조 제2항도 지금은 국유와 같은 꼴이다. 산출방법을
  바꾼 부칙이 2013. 6. 21. 대통령령 제24631호로 보이지만 그 영이 이 문언을 넣었는지 확인하지 못해, 그날부터는 정하지 않는다.
* 도로·하천: 정하지 않는다(기준 토지는 `RefProper`).
이 법리들은 "(달리) 특별한 사정이 없는 한"이라고 유보한다(94누2510 s7, 2011다83431 s23, 2012다23818 s24). 그 사정(`special`)은
`ValuationRight`·`ValuationWrong`에 조건으로 둔다. -/
def properCondition (w : World) : Option Condition :=
  match w.regime, w.valuedDate with
  | .state, some d =>
    if 20090731 ≤ d then some .altered else if w.ownerChanged = some false then some .atStart else none
  | .localGov, some d => if d < 20130621 ∧ w.ownerChanged = some false then some .atStart else none
  | _, _ => none

/-- 재산가액을 올바른 상태로 평가했다(특별한 사정이 있으면 정하지 않는다). -/
def ValuationRight (w : World) : Prop :=
  w.special ≠ some true ∧ ∃ c, w.valuedOn = some c ∧ properCondition w = some c

/-- 재산가액을 잘못된 상태로 평가했다(특별한 사정이 있으면 정하지 않는다). -/
def ValuationWrong (w : World) : Prop :=
  w.special ≠ some true ∧ ∃ c p, w.valuedOn = some c ∧ properCondition w = some p ∧ c ≠ p

/-- [법리 excess_rent_unjust] 점유를 시작할 당시의 상태로 평가해야 하는데 점유자가 가치를 증가시켜 바뀐 상태로 평가해 산정한 대부료를 지급받았으면,
지급받은 대부료에서 바르게 산정한 대부료를 뺀 나머지는 법률상 원인이 없는 부당이득이다(국유: 2011다83431 s21, 2012다23818 s17, 2011다109333,
2011다83349). [법리 excess_rent_unjust_local] 공유 대부료도 같다는 것은 2011다83431 s21만 말한다. 나머지가 얼마인지는 말하지 않는다. -/
def ExcessRentUnjust (w : World) : Prop :=
  w.rentPaid = some true ∧ w.special ≠ some true ∧ w.valuedOn = some .altered ∧ properCondition w = some .atStart

/-- [법리 proper_rent_kept] 바른 상태로 평가해 산정한 대부료를 대부계약에 따라 지급받았으면 계약상 의무의 이행을 받은 것이어서 부당이득이 아니다
(2011다83431 s23, 2012다23818 s19, 2011다79784). -/
def RentRightful (w : World) : Prop :=
  w.rentPaid = some true ∧ ValuationRight w

/-- 변상금에는 사용료·대부료 조정을 하지 않는다.
* 국유 제72조 제3항: 2009. 7. 31. 시행. 법률 제9401호 부칙 제5조 — 시행 뒤의 무단점유 기간분부터.
* 공유 제81조 제3항(제정 때 제5항): 2006. 1. 1. 시행. 법률 제7665호 부칙 제2항 — 시행 뒤 처음 부과하는 변상금분부터. -/
def AdjustmentBarred (w : World) : Prop :=
  match w.regime with
  | .state => ∃ d, w.useFrom = some d ∧ 20090731 ≤ d
  | .localGov => ∃ d, w.levyDate = some d ∧ 20060101 ≤ d
  | _ => False

/-- 도로점용료의 기준 토지를 바르게 골랐다.
* `touching`(시행령 별표와 그에 맞춘 조례. 닿은 토지가 있는 경우만 다룬다. 여러 필지일 때 고르는 법은 옮기지 않았다. 도로법 시행령 제42조 [별표 2]): [법리 ref_touching] 점용 부분과 물리적으로 닿은 토지 가운데 도로부지를 뺀 것이고,
  사용 목적이 비슷할 필요는 없다(2012두10833).
* `nearby`(옛 조례): [법리] 인근의 도로 아닌 토지로서 점용의 주된 사용 목적과 용도가 같거나 비슷한 것(92누14021, 2009두12730). -/
def RefProper (w : World) : Prop :=
  match w.refRule with
  | some .touching => w.refTouches = some true ∧ w.refIsRoad = some false
  | some .nearby => w.refIsRoad = some false ∧ w.refSimilarUse
  | none => False

/-- 도로점용료의 기준 토지를 잘못 골랐다. -/
def RefWrong (w : World) : Prop :=
  match w.refRule with
  | some .touching => (w.refTouches = some false ∧ w.touchingExists = some true) ∨ w.refIsRoad = some true
  | some .nearby => w.refIsRoad = some true ∨ ¬ w.refSimilarUse
  | none => False

/-! ## 소멸시효 5년 -/

/-- 민법에 따른 채권이다(강제징수의 독촉이 없다). 대부료 채권은 국유재산법·공유재산법의 독촉이 있어 넣지 않았다. -/
def CivilClaim (c : Claim) : Prop := c = .ownerUnjust ∨ c = .refund

/-- 그 종류의 행위가 그 권리의 시효를 끊는 힘이 있다.
* 납입고지: 과오납금 채권은 납부자의 권리여서 끊지 못한다.
* 민사채권의 최고: 6개월 안에 재판상의 청구 등을 해야 한다(민법 제174조). -/
def KindWorks (i : Interrupt) : Prop :=
  match i.kind with
  | .paymentNotice => i.right ≠ .refund
  | .demand next => CivilClaim i.right → ∃ d, next = .action d ∧ i.on ≤ d ∧ d ≤ sixMonthsAfter i.on
  | _ => True

/-- 민사채권을 최고했는데 그 뒤 6개월 안에 재판상의 청구 등을 했는지 판결문이 말하지 않는다. -/
def DemandOpen (w : World) (i : Interrupt) : Prop :=
  w.claim = some i.right ∧ CivilClaim i.right ∧ i.kind = .demand .unknown

/-- 중단 사유 `i`가 행사된 권리의 시효를 끊는다. 국가·지방자치단체의 납입고지는 채권이 공법상의 것이든 사법상의 것이든 그 채권의
시효를 끊는다([법리] 2001다45539). 행위의 종류에 따른 제한은 `KindWorks`에 있다. 소가 각하·기각·취하된 경우(민법 제170조)와
압류가 취소된 경우(제175조)는 옮기지 않았다.
[법리 surcharge_no_interrupt_civil] 변상금 부과는 다른 권리인 민사상 부당이득반환채권의 시효를 끊지 못한다(2013다3576, 2014다44932).
[법리 notice_interrupts] 납입고지에 의한 중단은 그 부과처분이 취소되어도 사라지지 않는다(95누12804, 2012두16787). -/
def Interrupts (w : World) (i : Interrupt) : Prop :=
  w.claim = some i.right ∧ KindWorks i

/-- 날짜 `s`는 시효가 (다시) 진행하기 시작한 날이다. 중단은 그때까지의 시효가 차기 전에 있어야 한다.
다시 진행한 날을 모르면 가장 이른 날인 중단된 날로 센다(기간 안이라는 결론에는 안전하다. `Extinct`는 그 경우를 뺀다). -/
inductive RunsFrom (w : World) : Date → Prop
  | start (d : Date) : w.accrued = some d → RunsFrom w d
  | again (s : Date) (i : Interrupt) : RunsFrom w s → i ∈ w.interrupts → Interrupts w i →
      s ≤ i.on → i.on ≤ fiveYearsAfter s → i.on ≤ i.restart.getD i.on → RunsFrom w (i.restart.getD i.on)

/-- 권리가 시효 기간 안에 행사되었다. 변상금 연체료의 부과권은 날마다 발생하고 시효도 각 발생일부터 따로 진행하므로
([법리 overdue_accrues_daily] 2012두16787 s10) 그날그날을 기산일(`accrued`)로 본다. -/
def InTime (w : World) : Prop :=
  ∃ s e, RunsFrom w s ∧ w.exercised = some e ∧ s ≤ e ∧ e ≤ fiveYearsAfter s

/-- 권리가 행사되기 전에 시효가 완성되었다: 어느 기산일로 보아도 5년이 지났다.
* 법원이 인정한 중단 사유가 `interrupts`에 모두 들어 있어야 한다.
* 이미 완성된 뒤의 것이 아닌 중단마다 다시 진행한 날을 알아야 하고, 재판상 청구가 있으면 정하지 않는다(확정판결의 시효는 5년이 아니다).
* 민사채권의 최고가 있는데 그 뒤 6개월 안에 재판상의 청구 등을 했는지 모르면 정하지 않는다(`DemandOpen`).
* 기간의 말일이 공휴일인 경우(민법 제161조)는 옮기지 않았다.
취소소송이 계속 중이라는 사정은 진행을 막지 않는다([법리] 2003두5686).
기산일이 여러 날에 걸친 권리는 날짜(기간)마다 쟁점을 나눈다. -/
def Extinct (w : World) : Prop :=
  w.interruptsComplete = true ∧ (∃ s, RunsFrom w s) ∧
    (∀ i ∈ w.interrupts, Interrupts w i ∨ DemandOpen w i → (∃ s, RunsFrom w s ∧ i.on ≤ fiveYearsAfter s) →
      i.restart.isSome ∧ i.kind ≠ .suit ∧ ¬ DemandOpen w i) ∧
    ∃ e, w.exercised = some e ∧ ∀ s, RunsFrom w s → fiveYearsAfter s < e

/-- 변상금의 부과·징수가 있었고, 변상금 부과·징수권의 행사는 (어느 것이든) 행사된 권리의 시효를 끊지 못한다.
변상금 아닌 다른 중단 사유가 있는지는 말하지 않는다. 따라서 시효가 완성되었다는 뜻이 아니다. -/
def NoInterruption (w : World) : Prop :=
  (∃ i ∈ w.interrupts, i.right = .surcharge) ∧ ∀ i : Interrupt, i.right = .surcharge → ¬ Interrupts w i

/-! ## 권리 실현의 길 -/

/-- 강제징수의 특별 절차가 있는 채권은 민사소송으로 이행을 구할 수 없다.
* [법리 special_collection] 국유재산의 변상금: 구 국유재산법 제51조(현행 제73조 제2항)가 국세징수법의 체납처분에 따른 징수를 정했다(2000다28568 s10).
* [법리 rent_collection_state] 국유 일반재산의 대부료: 국유재산법 제73조 제2항 제2호(2014다203588 s10, 2013다207941 s18).
* [법리 rent_collection_local] 공유 일반재산의 대부료: 공유재산 및 물품 관리법 제97조 제2항(2013다207941 s20).
대부료에 관한 판결은 "특별한 사정이 없는 한"이라고 유보한다(`special`). 공유재산의 변상금, 도로·하천의 징수는 근거를 찾지 않아 넣지 않았다. -/
def CivilBarred (w : World) : Prop :=
  w.civilSuit = some true ∧
    ((w.regime = .state ∧ w.claim = some .surcharge) ∨
     (w.regime = .state ∧ w.claim = some .rent ∧ w.special ≠ some true) ∨
     (w.regime = .localGov ∧ w.claim = some .rent ∧ w.special ≠ some true))

/-- [법리 separate_civil_claim] 국유재산의 소유자인 국가(관리·처분 사무를 위탁받은 자 포함)의 민사상 부당이득반환채권은 변상금 부과·징수권과 별개여서
민사소송으로 구할 수 있다(2011다76402 s8·s9, 2013다3576 s14, 2012두5688 s8). 공유재산은 말한 판결을 찾지 못해 넣지 않았다. -/
def CivilAllowed (w : World) : Prop :=
  w.regime = .state ∧ w.civilSuit = some true ∧ w.claim = some .ownerUnjust

/-- [법리] 부과처분이 당연무효이거나 취소되어야 낸 돈을 부당이득으로 돌려받는다(2012다79828, 2004다50143). -/
def RefundBarred (w : World) : Prop :=
  w.claim = some .refund ∧ w.levyState = some .standing

/-- 부과처분이 당연무효이거나 취소되어 낸 돈을 돌려받을 수 있다. -/
def RefundAllowed (w : World) : Prop :=
  w.claim = some .refund ∧ (w.levyState = some .void ∨ w.levyState = some .revoked)

/-- [법리 unjust_measure] 국유 일반재산의 무단점유자가 돌려줄 부당이득은 "특별한 사정이 없는 한"(`special`) 법령이 정한 방법으로 산출한 대부료다.
대부계약의 조정 규정을 적용한 조정대부료가 아니라는 데에는 유보가 없다(2011다76402 s12·s13, 2011다59605, 2014다44932).
공유재산은 말한 판결이 없어 넣지 않았다. -/
def MeasureRight (w : World) : Prop :=
  w.regime = .state ∧ w.claim = some .ownerUnjust ∧ w.measure = some .statutoryFee ∧ w.special ≠ some true

/-- 부당이득을 조정대부료로 산정했거나, 특별한 사정이 없는데 시가 임료로 산정했다([법리 unjust_measure]). -/
def MeasureWrong (w : World) : Prop :=
  w.regime = .state ∧ w.claim = some .ownerUnjust ∧
    (w.measure = some .adjustedFee ∨ (w.measure = some .marketRent ∧ w.special ≠ some true))

/-! ## 처분의 성질과 사용료 부과 -/

/-- [법리 levy_is_disposition] 공권력 행사인 행정처분이다: 변상금 부과(87누1046), 행정재산의 사용·수익허가와 그 사용료 부과. -/
def AdminAct (w : World) : Prop :=
  w.act = some .levySurcharge ∨ w.act = some .permitDecision ∨ w.act = some .levyFee

/-- 사경제 주체의 사법상 행위여서 행정처분이 아니다.
* [법리 lease_is_private] 일반(잡종)재산의 대부와 그 신청의 거부(98두7602 s7, 83누291).
* [법리 rent_notice_private] 일반(잡종)재산의 대부료 납부고지(99다61675 s19, 94누5281). -/
def PrivateAct (w : World) : Prop :=
  w.act = some .leaseDecision ∨ w.act = some .rentNotice

/-- 부과 대상의 본문 요건(`Liable`)에 해당하는 사람에 대한 변상금 부과이고, 부과 여부에 재량이 없다. 대상이 아니면 징수할 의무도
없으므로 그때는 서지 않는다. `Liable`처럼 빠지는 사유(`Excluded`)는 따로 본다. 그 사유가 있으면 징수하지 않는다. 국유·공유는 "징수한다"고 적는다([법리 levy_mandatory] 97누4098, 98두7602, 지방재정법은 99두9735, 공유재산법은 2012추152). 도로·하천은 "징수할 수 있다"고 적는다. -/
def Mandatory (w : World) : Prop :=
  (w.regime = .state ∨ w.regime = .localGov) ∧ w.act = some .levySurcharge ∧ Liable w

/-- 용도가 폐지된 뒤의 기간에 대해 옛 사용허가·점용허가를 근거로 사용료·점용료를 부과했다.
[법리 permit_ends_on_conversion] 용도폐지로 일반재산이 되면 허가의 효력이 소멸한다(2012두6612, 2014두5903, 2019다269385). 사용료와 점용료는 그 허가를
받은 자에게서 징수하는 것이어서(공유재산 및 물품 관리법 제20조 제1항·제22조 제1항, 구 도로법 제43조 제1항) 허가가 소멸한 뒤의 부과는 근거가 없다.
사업시행자가 점유할 지위를 잃어 무단점유자가 된다는 뜻은 아니다(그 점은 `Justified`의 `permitDeemed`). -/
def FeeWithoutPermit (w : World) : Prop :=
  w.act = some .levyFee ∧ ∃ c d, w.converted = some c ∧ w.useFrom = some d ∧ c ≤ d

/-- 도로점용허가를 가진 사람에게 점용료를 부과했고, 용도폐지 뒤의 부과가 아니다. [법리] 실제로 점용하지 않아도 허가를 받아
점용할 권리가 있으면 점용료를 낸다(2011두8901: 도로법). -/
def FeeFromHolder (w : World) : Prop :=
  w.regime = .road ∧ w.act = some .levyFee ∧ w.permit = some .valid ∧ ¬ FeeWithoutPermit w

/-! ## 2027-01에 더한 규칙 -/

/-- 도로의 무허가 점용에 대한 변상금은 감면하기 전의 점용료를 바탕으로 센다. 점용허가를 받은 사람에게 점용료를 감면할 사유(공익사업 등,
옛 도로법 제44조)가 있어도 허가 없이 점용한 사람의 변상금은 감면하지 않는다.
[법리 unreduced_fee] 옛 도로법(2008. 3. 21. 전부개정 전) 제80조의2의 '점용료'는 제43조의 점용료, 곧 제44조로 감면되기 전의 점용료다
(2007두21853 s15). 2008년 전부개정법(제41조·제42조·제94조)과 2014년 전부개정법(제66조·제68조·제72조 제1항)도 감면은 점용허가를 받은 점용료에
대해 정하고 변상금은 "점용료의 100분의 120"으로 적어 시기를 나누지 않았다. -/
def FeeReductionBarred (w : World) : Prop :=
  w.regime = .road ∧ w.act = some .levySurcharge ∧ Unpermitted w

/-- 부당이득금을 변제받은 뒤에도 나머지 변상금을 독촉할 수 있다.
[법리 concurrent_claims] 변상금 부과·징수권과 민사상 부당이득반환청구권은 동일한 금액 범위 안에서 경합하여 병존하고, 부당이득반환청구권이 만족을
얻어 소멸하면 그 범위 안에서만 변상금 부과·징수권도 소멸한다(2012두5688 s9. 경합·병존은 2015두41371도 같다).
그래서 변제받은 금액을 모두 뺀 나머지는 남는다. 신뢰보호 등 다른 다툼은 말하지 않는다. -/
def RemainderDue (w : World) : Prop :=
  w.regime = .state ∧ w.demandsRemainder = true ∧
    ∃ p c, w.civilPaid = some p ∧ w.surchargeCredited = some c ∧ p ≤ c

/-- 실제로 무단점유한 면적보다 넓은 면적으로 변상금을 셌다.
공유재산법 제81조 제1항과 시행령 제81조 제1항: 변상금은 "그 재산을 무단으로 점유한 기간에 대하여" 제14조로 산정한 사용료의
100분의 120이다. [법리 actual_area] 변상금은 무단점유면적에 비례하고(s47) 그 면적은 실제 무단점유면적이다. 허가나 신고 수리를 전제로 최소 사용면적을 정한 조례의 사용료 기준으로 그보다
넓은 면적을 점유한 것으로 의제하지 못한다(2018두48298 s47, s60, s67). 요율의 기준은 `PermitRateMisused`가 말한다. 국유·도로·하천은 보지 않아 넣지 않았다. -/
def AreaOvercharged (w : World) : Prop :=
  w.regime = .localGov ∧ w.act = some .levySurcharge ∧
    ∃ o c, w.occupiedArea = some o ∧ w.chargedArea = some c ∧ o < c

/-- 허가를 전제로 정한 시설별 사용료 기준의 사용요율을 변상금에 썼다.
[법리 permit_rate] 사용허가나 사용신고의 수리를 전제로 특별히 정한 사용료 기준(시행령 제14조 제2항의 위임에 따른 조례 별표)은 변상금에 적용할 수 없고,
시행령 제14조 제1항의 위임에 따른 공유재산 조례의 사용요율을 써야 한다(2018두48298 s59, s60, s77, s78). -/
def PermitRateMisused (w : World) : Prop :=
  w.regime = .localGov ∧ w.act = some .levySurcharge ∧ w.permitTableRate = some true

/-- 점유를 시작한 해의 변상금에는 옛 서울특별시공유재산관리조례 제23조의2의 감액조정을 하지 않는다.
[법리 first_year] 그 조례는 2개년도 이상 계속 점유하는 경우에 전년도에 납부하였거나 납부하여야 할 금액과 견주어 조정한다. '전년도에
납부하여야 할 변상금'은 전년도분의 납부의무가 생긴 경우를 뜻하고, 그해에 비로소 점유를 시작한 경우는 들지 않는다(94누7249 s8). -/
def FirstYearUnadjusted (w : World) : Prop :=
  w.seoulAdjustClause = true ∧ ∃ d y, w.useFrom = some d ∧ w.chargedYear = some y ∧ d / 10000 = y

/-- 국유지 위의 사유 건물에 역 재산을 다방·휴게소로 쓰는 경우의 요율을 적용하여 그르다.
[법리 station_rate] 그 요율은 국유재산인 건물을 그 부지와 함께 그런 용도로 쓰는 경우의 것이고, 국유 토지 위에 사인이 지은 건물을 그렇게 쓰는
경우는 들지 않는다(98두7831 s10). -/
def StationRateWrong (w : World) : Prop :=
  w.regime = .state ∧ w.stationShopRate = true ∧ w.shopBuildingPublic = some false

/-! ## 규칙에 관한 일반 정리 -/

/-- 허가·계약이 유효하면 대상이 아니다. -/
theorem not_liable_of_valid (w : World) (h : w.permit = some .valid) : ¬ Liable w := by
  simp [Liable, Unpermitted, h]

/-- 남의 건물을 빌려 쓰는 사람은 부지의 무단점유자가 아니다. -/
theorem not_liable_of_tenant (w : World) (h : w.use = some .buildingTenant) : ¬ Liable w := by
  simp [Liable, Occupies, h]

/-- 만료 뒤 계속 점유를 대상으로 적지 않은 법에서는 기간이 끝난 점유자가 대상이 아니다. -/
theorem not_liable_of_expired_old (w : World) 
    (hp : w.permit = some .expired) (hc : w.expiryClause = some false) : ¬ Liable w := by
  intro ⟨_, _, hu⟩
  simp [Unpermitted, hp, ExpiryCovered, hc] at hu

/-- 국유재산: 1994. 2. 28.까지의 기간에는 기간이 끝난 점유자가 대상이 아니다. -/
theorem not_liable_of_expired_before1994 (w : World) (hr : w.regime = .state)
    (hp : w.permit = some .expired) (hc : w.expiryClause ≠ some true) {a z : Date}
    (ha : w.useFrom = some a) (hz : w.useTo = some z) (h : a ≤ z) (hlt : z < 19940301) : ¬ Liable w := by
  intro ⟨_, _, hu⟩
  have h1 : ¬ 19940301 ≤ a := fun h2 => absurd (Nat.le_trans h2 h) (Nat.not_le.mpr hlt)
  match hb : w.expiryClause with
  | none => simp [Unpermitted, hp, ExpiryCovered, hb, hr, ha, hz, h1, hlt] at hu
  | some true => exact hc hb
  | some false => simp [Unpermitted, hp, ExpiryCovered, hb] at hu

/-- 절차를 거치지 않은 사실상의 도로에는 도로법의 변상금을 매길 수 없다. -/
theorem not_liable_of_factual_road (w : World) (hr : w.regime = .road)
    (h : w.property = some .factualRoad) : ¬ Liable w := by
  simp [Liable, Covered, hr, h]

/-- 공유자의 점유는 기간의 제한 없이 빠진다. -/
theorem justified_of_coOwner (w : World) (h : w.ground = some .coOwner)
    (hr : w.regime = .state ∨ w.regime = .localGov) : Justified w := by
  refine Or.inl ?_
  simp [h, hr]

/-- 땅만 넘어간 건물의 소유자·양수인의 점유는 특별한 사정이 없는 한 기간의 제한 없이 빠진다. -/
theorem justified_of_split (w : World) (h : w.ground = some .buildingSplit) (hs : w.special ≠ some true)
    (hr : w.regime = .state ∨ w.regime = .localGov) : Justified w := by
  refine Or.inl ?_
  simp only [h]
  exact ⟨hr, hs⟩

/-- 점용허가가 의제된 날 뒤의 점유는 특별한 사정이 없는 한 정당화된다. -/
theorem justified_of_deemed (w : World) (h : w.ground = some .permitDeemed) (hs : w.special ≠ some true) {a d : Date}
    (ha : w.deemedOn = some a) (hd : w.useFrom = some d) (hle : a ≤ d) : Justified w := by
  refine Or.inl ?_
  simp only [h]
  exact ⟨hs, a, d, ha, hd, hle⟩

/-- 양도가 예정된 일반재산을 사업시행인가 뒤에 점유한 것은 특별한 사정이 없는 한 정당화된다. -/
theorem justified_of_planned (w : World) (h : w.ground = some .plannedTransferee) (hs : w.special ≠ some true)
    (hr : w.regime = .state ∨ w.regime = .localGov) {a d : Date}
    (ha : w.approvedOn = some a) (hd : w.useFrom = some d) (hle : a ≤ d) : Justified w := by
  refine Or.inl ?_
  simp only [h]
  exact ⟨hr, hs, a, d, ha, hd, hle⟩

/-- 당연무효인 부과처분은 위법하다. -/
theorem levyUnlawful_of_void (w : World) (h : LevyVoid w) : LevyUnlawful w := ⟨h.1, Or.inl h.2⟩

/-- 명의인에게서 권리를 취득한 일이 없으면 제1호 예외가 아니다(2002두1465). -/
theorem not_bonaFide_of_no_purchase (w : World) (h : w.boughtFromRegistered = some false) :
    ¬ BonaFideBuyer w := by
  simp [BonaFideBuyer, h]

/-- 쓰게 한 상대방에게서 양수한 사람은 제2호 예외가 아니다(97누8021). -/
theorem not_let_of_transferee (w : World) (h : w.letToOccupant = some false) : ¬ LetForDisaster w := by
  simp [LetForDisaster, h]

/-- 시효 기간 안의 행사와 시효 완성은 함께 서지 않는다. -/
theorem not_extinct_of_inTime (w : World) (h : InTime w) : ¬ Extinct w := by
  obtain ⟨s, e, hs, he, _, hle⟩ := h
  rintro ⟨_, _, _, e', he', hall⟩
  have : e = e' := by rw [he] at he'; exact Option.some.inj he'
  subst this
  exact absurd (hall s hs) (Nat.not_lt.mpr hle)

/-- 중단 사유가 없으면 기산일은 하나다. -/
theorem runsFrom_nil (w : World) (h : w.interrupts = []) {s : Date} (hs : RunsFrom w s) :
    w.accrued = some s := by
  cases hs with
  | start _ h' => exact h'
  | again _ i _ hi _ _ _ _ => rw [h] at hi; cases hi

/-- 중단 사유가 하나뿐이면 기산일은 처음의 것이거나 그 중단 뒤의 것이다. -/
theorem runsFrom_single (w : World) {i : Interrupt} (h : w.interrupts = [i]) {s : Date}
    (hs : RunsFrom w s) : w.accrued = some s ∨ s = i.restart.getD i.on := by
  cases hs with
  | start _ h' => exact Or.inl h'
  | again _ j _ hj _ _ _ _ =>
    rw [h] at hj
    simp at hj
    exact Or.inr (by rw [hj])

/-- 평가 상태가 옳으면서 그를 수는 없다. -/
theorem not_valuationWrong_of_right (w : World) (h : ValuationRight w) : ¬ ValuationWrong w := by
  obtain ⟨_, c, hc, hp⟩ := h
  rintro ⟨_, c', p, hc', hp', hne⟩
  rw [hc] at hc'; rw [hp] at hp'
  cases hc'; cases hp'; exact hne rfl

/-- 정당한 금액 안이면서 넘을 수는 없다. -/
theorem not_over_of_within (w : World) (h : AmountWithin w) : ¬ AmountOver w := by
  obtain ⟨f, s, r, hf, hs, hr, hle⟩ := h
  rintro ⟨f', s', r', hf', hs', hr', hlt⟩
  rw [hf] at hf'; rw [hs] at hs'; rw [hr] at hr'
  cases hf'; cases hs'; cases hr'; exact absurd hlt (Int.not_lt.mpr hle)

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  regime := .state
  property := none
  use := none
  permit := none
  ground := none
  approvedOn := none
  deemedOn := none
  useFrom := none
  useTo := none
  expiryClause := none
  boughtFromRegistered := none
  foundPublicLater := none
  letByGov := none
  letToOccupant := none
  letUntil := none
  firstLevy := none
  roadNotice := none
  permitAfterNotice := none
  levier := none
  delegator := none
  delegatedBy := none
  levyDate := none
  basisShown := none
  properFee := none
  levied := none
  valuedOn := none
  valuedDate := none
  ownerChanged := none
  refRule := none
  refTouches := none
  touchingExists := none
  refIsRoad := none
  claim := none
  accrued := none
  exercised := none
  interrupts := []
  interruptsComplete := false
  civilSuit := none
  levyState := none
  measure := none
  act := none
  converted := none
  otherwiseCovered := False
  levierEmpowered := False
  afterNoticeExempt := False
  fixedUse := False
  otherJustified := False
  goodFaithPurchase := False
  unavoidableCause := False
  noFault := False
  expiredAsUnpermitted := False
  refSimilarUse := False

/-! ## 날짜 경계와 반례 -/

/-- 아무것도 인정되지 않은 세계에서는 대상도, 제외도, 시효 완성도 나오지 않는다. -/
example : ¬ Liable World.base ∧ ¬ Excluded World.base ∧ ¬ Extinct World.base ∧ ¬ InTime World.base := by
  refine ⟨by simp [Liable, Covered, World.base], ?_, by simp [Extinct, World.base], ?_⟩
  · simp [Excluded, Justified, BonaFideBuyer, LetForDisaster, RoadNoFault, World.base]
  · rintro ⟨_, _, _, h, _⟩; simp [World.base] at h

/-- 국유: 재산가액을 2009. 7. 30.에 정했으면 점유를 시작할 당시, 7. 31.부터는 현재 상태다. -/
example : properCondition { World.base with ownerChanged := some false, valuedDate := some 20090730 } = some .atStart ∧
    properCondition { World.base with ownerChanged := some false, valuedDate := some 20090731 } = some .altered := by
  constructor <;> rfl

/-- 국유: 소유자가 바뀌었거나 바뀌었는지 모르면, 현재 상태로 평가한 2009. 7. 30. 대부료를 그르다고 하지 않는다
(고치기 전에는 그르다고 했다. 새 소유자는 새 대부계약 때의 상태로 평가한다). -/
example (o : Option Bool) (h : o ≠ some false) :
    ¬ ValuationWrong { World.base with ownerChanged := o, valuedDate := some 20090730, valuedOn := some .altered } := by
  rintro ⟨_, c, p, _, hp, _⟩
  simp [properCondition, World.base, h] at hp

/-- 공유: 2009. 7. 31. 뒤에도 점유를 시작할 당시의 상태다. 2013. 6. 21.부터는 정하지 않는다. -/
example : properCondition { World.base with regime := .localGov, ownerChanged := some false, valuedDate := some 20090731 } = some .atStart ∧
    properCondition { World.base with regime := .localGov, ownerChanged := some false, valuedDate := some 20130621 } = none := by
  constructor <;> rfl

/-- 조정 배제(국유)는 2009. 7. 31. 시작한 기간분부터다. -/
example : ¬ AdjustmentBarred { World.base with useFrom := some 20090730 } ∧
    AdjustmentBarred { World.base with useFrom := some 20090731 } := by
  constructor <;> simp [AdjustmentBarred, World.base]

/-- 조정 배제(공유)는 부과한 날이 기준이다. -/
example : ¬ AdjustmentBarred { World.base with regime := .localGov, levyDate := some 20051231 } ∧
    AdjustmentBarred { World.base with regime := .localGov, levyDate := some 20060101 } := by
  constructor <;> simp [AdjustmentBarred, World.base]

/-- 허가가 전혀 없던 과실 없는 도로 점용: 2014. 7. 14. 통보면 빠지지 않고 7. 15. 통보면 빠진다. -/
example :
    ¬ RoadNoFault { World.base with regime := .road, permit := some .never, noFault := True, useTo := some 20110903, roadNotice := some 20140714 } ∧
    RoadNoFault { World.base with regime := .road, permit := some .never, noFault := True, useTo := some 20110903, roadNotice := some 20140715 } := by
  constructor <;> simp [RoadNoFault, World.base]

/-- 옛 제94조 단서: 통보가 없어도 과실 없이 허가 면적을 넘은 점용은 빠진다(고치기 전에는 통보가 있어야 했다). 단서가 시행되기 전의
점용과 허가가 전혀 없던 점용은 이 단서로 빠지지 않는다. -/
example :
    RoadNoFault { World.base with regime := .road, permit := some .beyondArea, noFault := True, useFrom := some 20110101, useTo := some 20111231 } ∧
    ¬ RoadNoFault { World.base with regime := .road, permit := some .beyondArea, noFault := True, useFrom := some 20090101, useTo := some 20091231 } ∧
    ¬ RoadNoFault { World.base with regime := .road, permit := some .never, noFault := True, useFrom := some 20110101, useTo := some 20111231 } := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [RoadNoFault, World.base]

/-- 옛 법 때 통보했더라도 2014. 7. 15. 뒤의 점용에는 옛 단서가 없다(고치기 전에는 옛 단서로 빠졌다). -/
example : ¬ RoadNoFault { World.base with regime := .road, permit := some .beyondArea, noFault := True, roadNotice := some 20140101, useFrom := some 20150101, useTo := some 20151231 } := by
  simp [RoadNoFault, World.base]

/-- 국유, 허가 기간이 끝난 점유: 1994. 2. 28.까지는 대상이 아니고 1994. 3. 1.부터는 대상이다. -/
example :
    ¬ Liable { World.base with property := some .stateOwned, use := some .direct, permit := some .expired, useFrom := some 19930101, useTo := some 19940228 } ∧
    Liable { World.base with property := some .stateOwned, use := some .direct, permit := some .expired, useFrom := some 19940301, useTo := some 19941231 } := by
  constructor <;> simp [Liable, Covered, Occupies, Unpermitted, ExpiryCovered, World.base]

/-- 특정건축물의 부지: 처음 부과한 날까지는 빠지고 그 뒤의 기간은 빠지지 않는다. -/
example :
    Justified { World.base with ground := some .legalizedBuilding, useTo := some 19931120, firstLevy := some 19931120 } ∧
    ¬ Justified { World.base with ground := some .legalizedBuilding, useTo := some 19931121, firstLevy := some 19931120 } := by
  constructor <;> simp [Justified, World.base]

/-- 사업시행인가나 허가 의제가 있기 전의 점유는 빠지지 않는다(고치기 전에는 빠졌다). 그날부터의 점유는 빠진다. -/
example :
    ¬ Justified { World.base with ground := some .plannedTransferee, approvedOn := some 20150601, useFrom := some 20140101, useTo := some 20141231 } ∧
    Justified { World.base with ground := some .plannedTransferee, approvedOn := some 20150601, useFrom := some 20150601 } ∧
    ¬ Justified { World.base with regime := .localGov, ground := some .permitDeemed, deemedOn := some 20030621, useFrom := some 20030101, useTo := some 20030620 } ∧
    Justified { World.base with regime := .localGov, ground := some .permitDeemed, deemedOn := some 20030621, useFrom := some 20030621 } := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [Justified, World.base]

/-- 특정건축물의 부지라는 사유는 도로·하천의 점용에는 미치지 않는다(고치기 전에는 미쳤다). -/
example (r : Regime) (h : r = .road ∨ r = .river) :
    ¬ Justified { World.base with regime := r, ground := some .legalizedBuilding, useTo := some 19931120, firstLevy := some 19931120 } := by
  rcases h with rfl | rfl <;> simp [Justified, World.base]

/-- 5년째 되는 날의 행사는 기간 안이고 다음 날은 시효가 완성된 뒤다. -/
example :
    InTime { World.base with claim := some .surcharge, accrued := some 19970213, exercised := some 20020213 } ∧
    Extinct { World.base with claim := some .surcharge, accrued := some 19970213, exercised := some 20020214, interruptsComplete := true } := by
  constructor
  · exact ⟨19970213, 20020213, .start _ rfl, rfl, by decide, by decide⟩
  · refine ⟨rfl, ⟨_, .start _ rfl⟩, by simp [World.base], 20020214, rfl, fun s hs => ?_⟩
    have := runsFrom_nil _ rfl hs
    simp at this; subst this; decide

/-- 변상금 납입고지는 민사상 부당이득반환채권의 시효를 끊지 못한다. -/
example : NoInterruption { World.base with claim := some .ownerUnjust, interrupts := [⟨.paymentNotice, .surcharge, 20000101, none⟩] } := by
  refine ⟨by simp, fun i hr h => ?_⟩
  have h1 := h.1
  simp [hr] at h1

/-- 변상금 부과가 시효를 끊지 못한다는 결론은 다른 중단 사유가 없다는 뜻이 아니다. 소 제기로 끊긴 세계에서도 그 결론은 선다
(고치기 전에는 중단 사유가 변상금 부과뿐이라고 받아야만 섰다). -/
example :
    let w : World := { World.base with claim := some .ownerUnjust, interrupts := [⟨.paymentNotice, .surcharge, 20000101, none⟩, ⟨.suit, .ownerUnjust, 20010101, none⟩] }
    NoInterruption w ∧ ∃ i ∈ w.interrupts, Interrupts w i := by
  refine ⟨⟨by simp, fun i hr h => ?_⟩, ⟨.suit, .ownerUnjust, 20010101, none⟩, by simp, by simp [Interrupts, KindWorks]⟩
  have h1 := h.1
  simp [hr] at h1

/-- 국가가 민사채권 자체를 납입고지했으면 그 시효는 끊긴다. -/
example : Interrupts { World.base with claim := some .ownerUnjust } ⟨.paymentNotice, .ownerUnjust, 20000101, none⟩ := by
  simp [Interrupts, KindWorks]

/-- 민사채권의 최고: 6개월 안에 소를 내지 않았거나 냈는지 모르면 시효를 끊지 못한다(고치기 전에는 최고만으로 끊겼다).
6개월째 날의 소 제기까지 유효하다. 변상금의 독촉에는 이 조건이 없다. -/
example :
    ¬ Interrupts { World.base with claim := some .ownerUnjust } ⟨.demand .nothing, .ownerUnjust, 20041201, none⟩ ∧
    ¬ Interrupts { World.base with claim := some .ownerUnjust } ⟨.demand .unknown, .ownerUnjust, 20041201, none⟩ ∧
    Interrupts { World.base with claim := some .ownerUnjust } ⟨.demand (.action 20050601), .ownerUnjust, 20041201, none⟩ ∧
    ¬ Interrupts { World.base with claim := some .ownerUnjust } ⟨.demand (.action 20050602), .ownerUnjust, 20041201, none⟩ ∧
    Interrupts { World.base with claim := some .surcharge } ⟨.demand .unknown, .surcharge, 20041201, none⟩ := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [Interrupts, KindWorks, CivilClaim, sixMonthsAfter]

/-- 최고 뒤에 소를 냈는지 모르면 시효가 완성되었다고도 하지 않는다. -/
example : ¬ Extinct { World.base with claim := some .ownerUnjust, accrued := some 20000101, interrupts := [⟨.demand .unknown, .ownerUnjust, 20041201, some 20041201⟩], interruptsComplete := true, exercised := some 20060101 } := by
  rintro ⟨_, _, h, _⟩
  exact (h _ (List.mem_singleton.mpr rfl) (Or.inr ⟨rfl, Or.inl rfl, rfl⟩) ⟨20000101, .start _ rfl, (by decide : 20041201 ≤ 20000101 + 50000)⟩).2.2 ⟨rfl, Or.inl rfl, rfl⟩

/-- 대부계약이 유효한 사람에 대한 변상금 부과는 기속행위라고 하지 않는다(고치기 전에는 했다). -/
example : ¬ Mandatory { World.base with property := some .stateOwned, use := some .direct, permit := some .valid, act := some .levySurcharge } := by
  simp [Mandatory, Liable, Unpermitted, World.base]

/-- 다시 진행한 날을 모르거나 확정판결이 있었을 수 있으면 시효 완성이 나오지 않는다. -/
example (k : InterruptKind) : ¬ Extinct { World.base with claim := some .surcharge, accrued := some 20000101, interrupts := [⟨k, .surcharge, 20010101, none⟩], interruptsComplete := true, exercised := some 20200101 } := by
  rintro ⟨_, _, h, _⟩
  have hi : Interrupts { World.base with claim := some .surcharge, accrued := some 20000101, interrupts := [⟨k, .surcharge, 20010101, none⟩], interruptsComplete := true, exercised := some 20200101 } ⟨k, .surcharge, 20010101, none⟩ :=
    ⟨rfl, by cases k <;> simp [KindWorks, CivilClaim]⟩
  have := h _ (List.mem_singleton.mpr rfl) (Or.inl hi) ⟨20000101, .start _ rfl, (by decide : 20010101 ≤ 20000101 + 50000)⟩
  simp at this

/-- 국유재산법에서 사실상 도로라는 사정만으로 대상이 아니라고 하지 않는다. -/
example : Covered { World.base with property := some .factualRoad, otherwiseCovered := True } := by
  simp [Covered, World.base]

/-- 위임받았다는 사실만으로, 또는 중앙행정기관의 사무를 조례·규칙으로 넘겨받았다는 사실로는 부과 권한이 나오지 않는다
(고치기 전에는 둘 다 권한이 있었다). 도지사가 자치사무를 조례·규칙으로 위임했으면 권한이 있다. -/
example :
    ¬ Authorized { World.base with regime := .river, levier := some .delegated, levyDate := some 19990206 } ∧
    ¬ Authorized { World.base with regime := .river, levier := some .delegated, delegator := some .nationalAgency, delegatedBy := some .localRule, levyDate := some 19990206 } ∧
    Authorized { World.base with regime := .river, levier := some .delegated, delegator := some .governor, delegatedBy := some .localRule, levyDate := some 19990206 } := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [Authorized, DelegationValid, OwnAffair, World.base]

/-- 100원의 사용료에는 120원까지다. -/
example : AmountWithin { World.base with levyDate := some 20100101, properFee := some 100, levied := some 120 } ∧
    AmountOver { World.base with levyDate := some 20100101, properFee := some 100, levied := some 121 } :=
  ⟨⟨100, 120, 120, rfl, rfl, rfl, by decide⟩, ⟨100, 121, 120, rfl, rfl, rfl, by decide⟩⟩

/-- 하천·도로: 1999. 8. 8.까지 부과한 것은 점용료 100원에 120원이면 넘고(고치기 전에는 적법했다), 8. 9.부터는 넘지 않는다. -/
example :
    AmountOver { World.base with regime := .river, levyDate := some 19990808, properFee := some 100, levied := some 120 } ∧
    AmountWithin { World.base with regime := .river, levyDate := some 19990808, properFee := some 100, levied := some 100 } ∧
    AmountWithin { World.base with regime := .river, levyDate := some 19990809, properFee := some 100, levied := some 120 } ∧
    AmountOver { World.base with regime := .road, levyDate := some 19990808, properFee := some 100, levied := some 120 } :=
  ⟨⟨100, 120, 100, rfl, rfl, rfl, by decide⟩, ⟨100, 100, 100, rfl, rfl, rfl, by decide⟩,
    ⟨100, 120, 120, rfl, rfl, rfl, by decide⟩, ⟨100, 120, 100, rfl, rfl, rfl, by decide⟩⟩

/-- 부과한 날을 모르면 넘는다고도 넘지 않는다고도 하지 않는다. -/
example (r : Regime) :
    ¬ AmountWithin { World.base with regime := r, properFee := some 100, levied := some 110 } ∧
    ¬ AmountOver { World.base with regime := r, properFee := some 100, levied := some 110 } := by
  constructor <;> rintro ⟨_, _, _, _, _, h, _⟩ <;> cases r <;> simp [surchargeRate, World.base] at h

/-- 점용허가를 받은 사람의 점용료에는 감면 배제가 서지 않는다. -/
example : ¬ FeeReductionBarred { World.base with regime := .road, act := some .levySurcharge, permit := some .valid } ∧
    ¬ FeeReductionBarred { World.base with regime := .road, act := some .levyFee, permit := some .never } := by
  constructor <;> simp [FeeReductionBarred, Unpermitted, World.base]

/-- 변제받은 금액보다 적게 뺐으면 나머지 독촉이 옳다고 하지 않는다. -/
example : ¬ RemainderDue { World.base with demandsRemainder := true, civilPaid := some 100, surchargeCredited := some 99 } := by
  rintro ⟨_, _, p, c, hp, hc, hle⟩
  simp at hp hc; subst hp; subst hc; exact absurd hle (by decide)

/-- 실제 점유면적대로 셌으면 넓게 셌다고 하지 않는다. -/
example (n : Nat) : ¬ AreaOvercharged { World.base with regime := .localGov, act := some .levySurcharge, occupiedArea := some n, chargedArea := some n } := by
  rintro ⟨_, _, o, c, ho, hc, hlt⟩
  simp at ho hc; subst ho; subst hc; exact absurd hlt (Nat.lt_irrefl _)

/-- 점유를 시작한 다음 해의 변상금에는 첫해의 규칙이 서지 않는다. -/
example : ¬ FirstYearUnadjusted { World.base with seoulAdjustClause := true, useFrom := some 19910601, chargedYear := some 1992 } := by
  rintro ⟨_, d, y, hd, hy, h⟩
  simp at hd hy; subst hd; subst hy; exact absurd h (by decide)

/-- 국유 건물을 다방으로 썼으면 그 요율이 그르다고 하지 않는다. -/
example : ¬ StationRateWrong { World.base with stationShopRate := true, shopBuildingPublic := some true } := by
  simp [StationRateWrong, World.base]

/-- 법리가 유보한 특별한 사정이 있으면 땅만 넘어간 건물의 소유자도, 점용이 의제된 사업시행자도, 양도가 예정된 사업시행자도 빠진다고 하지 않는다
(고치기 전에는 유보를 드러내지 않았다). 공유자에는 그런 유보가 없다. -/
example (g : Ground) (h : g = .buildingSplit ∨ g = .permitDeemed ∨ g = .plannedTransferee) :
    ¬ Justified { World.base with ground := some g, special := some true, approvedOn := some 20150601, deemedOn := some 20150601, useFrom := some 20150601 } := by
  rcases h with rfl | rfl | rfl <;> simp [Justified, World.base]

example : Justified { World.base with ground := some .coOwner, special := some true } := by simp [Justified, World.base]

/-- 대부료 청구도 특별한 사정이 있으면 민사소송이 막힌다고 하지 않는다. 공유재산의 변상금과 부당이득에는 국유재산의 법리를 넓히지 않는다
(고치기 전에는 넓혔다). -/
example :
    ¬ CivilBarred { World.base with civilSuit := some true, claim := some .rent, special := some true } ∧
    ¬ CivilBarred { World.base with regime := .localGov, civilSuit := some true, claim := some .surcharge } ∧
    ¬ CivilAllowed { World.base with regime := .localGov, civilSuit := some true, claim := some .ownerUnjust } ∧
    ¬ MeasureWrong { World.base with regime := .localGov, claim := some .ownerUnjust, measure := some .adjustedFee } := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [CivilBarred, CivilAllowed, MeasureWrong, World.base]

/-- 바뀐 상태로 평가한 대부료를 지급받지 않았거나, 2009. 7. 31.부터의 국유 대부료이면 부당이득이 나오지 않는다. -/
example :
    ¬ ExcessRentUnjust { World.base with valuedOn := some .altered, ownerChanged := some false, valuedDate := some 20080101 } ∧
    ¬ ExcessRentUnjust { World.base with rentPaid := some true, valuedOn := some .altered, ownerChanged := some false, valuedDate := some 20090731 } := by
  constructor <;> simp [ExcessRentUnjust, properCondition, World.base]

end VJK.Property.StateUse

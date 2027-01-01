import VerifiedJudgeKr.Basic

/-!
# 부가가치세 재화의 공급 — 어휘와 규칙

구 부가가치세법(법률 제2934호~제11608호) 제6조, 2013. 7. 1. 이후(법률 제11873호) 제9조·제10조와 각 시행령.
조문 원문은 싣지 않는다. 참조와 버전은 `docs/vat6/rules.json`, 설계 이유는 `docs/vat6/rules_notes.md`.

값 필드는 법원이 인정할 수 있는 원자 사실이다. 판결문이 적지 않을 수 있으면 `none`이다.
`Prop` 필드는 사실로 풀지 않은 평가적 판단이다.
사업의 양도의 "동일성 유지"는 평가(`identityKept`)로만 받는다. 그 판단은 결론과 거의 겹치므로 그것으로 선 증명은 순환 표시를 한다.
-/

namespace VJK.VAT.Supply

/-- 목적물의 종류. -/
inductive Obj
  | realEstate          -- 토지·건물을 나누지 않은 '부동산'
  | building | land | movable | electricity | facilityRight | intangible
  deriving DecidableEq, Repr

/-- 인도·양도의 원인(계약 유형·법률상 원인). -/
inductive Cause
  | sale
  | transfer                     -- 계약 유형을 특정하지 않은 양도
  | exchange | inKind | auction | expropriation | loanReturn
  | processingOwnMaterial      -- 자기가 주요자재를 부담하는 가공계약
  | processingClientMaterial   -- 상대방이 주요자재를 부담하는 임가공
  | materialsToProcessor       -- 임가공을 맡기며 원자재를 내줌
  | securityProvision          -- 질권·저당권·양도담보 목적의 제공
  | taxInKind                  -- 조세 물납
  | trustForCreditor           -- 채무의 담보·변제를 위해 채권자를 수익자로 지정한 신탁 설정
  | donation                   -- 자기가 설치한 시설을 국가·지방자치단체에 기부채납
  | unfinishedShare            -- 공사를 도급 준 건축주가 신축 중인 건물(지분)을 남에게 넘김
  | saleGuaranteeRefund        -- 주택분양보증회사가 분양계약자에게 분양대금을 환급(위탁자의 공급이라고 지목된 거래)
  | gratuitous                 -- 대가 없이(무상으로) 인도
  | trustDisposal              -- 위탁자(지목된 공급자)가 신탁해 수탁자 앞으로 소유권을 넘긴 재산이 그 신탁의 환가 절차로 남에게 넘어감
  | interSite                  -- 자기의 한 사업장에서 다른 사업장으로 옮김(남에게 넘긴 것이 아님)
  deriving DecidableEq, Repr

/-- 경매·공매의 종류. 2006. 2. 9.~2008. 2. 21.의 거래는 종류에 따라 공급 여부가 갈린다. -/
inductive AuctionKind
  | taxPublicSale   -- 국세징수법에 따른 공매(수의계약 매각 포함)
  | forced          -- 민사집행법에 따른 강제경매
  | otherCivil      -- 담보권 실행 경매 등 그 밖의 민사집행법상 경매
  deriving DecidableEq, Repr

/-- 그 인도·양도(처분)를 한 사람. `supplier`는 쟁점에서 공급자로 지목된 사람이다(원고가 양수인일 수도 있다).
`trustee`는 2017. 12. 31.까지의 신탁재산 처분에만 쓴다(`Transferred` 참조). -/
inductive Actor
  | supplier | trustee | other
  deriving DecidableEq, Repr

/-- 납세의무자가 영위한 과세사업. -/
inductive Biz
  | rental | manufacture | retail | construction | lodging | realEstateDealing | otherTaxable
  deriving DecidableEq, Repr

/-- 사업 관련 재화를 인도 대신 사용·소비·반출한 모습. -/
inductive Use
  | exemptBusiness     -- 면세사업에 사용·소비
  | nonBusinessCar     -- 영업용이 아닌 용도의 소형승용차 사용
  | otherSiteForSale   -- 직접 판매할 목적으로 다른 사업장에 반출
  | otherSiteMaterial  -- 원료로 쓰려고 다른 사업장에 반출
  | employeePersonal   -- 사업자·사용인 등이 개인 목적으로 사용
  | giftToCustomers    -- 고객·불특정다수인에게 무상 제공
  | sampleToBusiness   -- 다른 사업자에게 견본품 무상 인도
  deriving DecidableEq, Repr

/-- 사업양도에서 승계하지 않은 것. -/
inductive Item
  | receivables | payables | unrelatedRealEstate | employees | debts | contracts | stock | facilities
  deriving DecidableEq, Repr

/-- 시설을 설치할 때 받은 사업시행자 지위(행정청이 아닌 자). -/
inductive PublicProject
  | noPermit         -- 도시계획사업시행허가 등을 받지 않았다
  | urbanPlan        -- 도시계획법 제24조의 도시계획사업시행허가를 받은 시행자
  | industrialBase   -- 산업기지개발촉진법 제7조 제2항의 산업기지개발사업시행자
  deriving DecidableEq, Repr

structure World where
  date : Date                       -- 거래(공급·사용) 시점
  object : Option Obj
  cause : Option Cause
  auctionKind : Option AuctionKind  -- `cause = .auction`일 때의 종류
  demolitionCompensation : Option Bool  -- `cause = .expropriation`일 때, 소유자가 철거하는 조건으로 대가를 받았는가
  actor : Option Actor
  business : Option Biz             -- 법원이 인정한, 공급자가 영위한 과세사업
  usedInBusiness : Option Bool      -- 목적물이 그 사업에 쓰이거나 그 사업의 거래 대상이었는가
  acquisitionsInPeriod : Option Nat -- 한 과세기간의 부동산 취득 횟수(이상)
  salesInPeriod : Option Nat        -- 같은 과세기간의 부동산 판매 횟수(이상)
  closedOn : Option Date            -- 사업 폐지일
  contractedOn : Option Date        -- 공급의 상대방·시기·가액을 확정할 수 있는 계약 등이 성립한 날
  heldAtClosure : Option Bool       -- 폐업 때 남아 있던 재화인가
  inputDeducted : Option Bool       -- 취득 때 매입세액이 공제되었는가
  use : Option Use
  paid : Option Bool                -- 대가를 받았는가
  excluded : Option (List Item)     -- 사업양도에서 승계하지 않은 것의 전부
  transfereeSimplified : Option Bool     -- 양수인이 간이과세자(과세특례자)
  transfereeSameBusiness : Option Bool   -- 양수인이 양도인의 사업을 이어서 했는가
  sellingExpenseDeducted : Option Bool    -- 구입비를 판매부대비용으로 전액 손금산입
  vatCollectedAndPaid : Option Bool      -- 양도인이 세액을 거래징수해 신고·납부
  -- 시설·건물의 소유권 귀속을 정하는 사실 (2027-01)
  publicProject : Option PublicProject   -- 시설 설치자의 사업시행자 지위
  newPublicFacility : Option Bool        -- 그 사업의 시행으로 새로 설치한 공공시설인가
  ownBuildCost : Option Bool             -- 설치자가 자기의 비용과 책임으로 완공했는가
  vestingClause : Option Bool            -- 기부 전의 시설 소유권 귀속을 따로 정한 약정이 있는가
  contractPriceSettled : Option Bool     -- 수급인이 자기의 노력과 출재로 지은 부분의 공사비(기성고)를 도급인이 청산했는가. `some false`면 수급인이 들인 공사비가 남아 있다
  ownerVestingClause : Option Bool       -- 신축 건물의 소유권을 도급인에게 귀속시키기로 한 특약·합의가 있는가
  frameAndWallsDone : Option Bool        -- 신축 중인 건물의 골조와 외벽 공사가 끝났는가
  guarantorHoldsTrust : Option Bool      -- 분양보증회사가 사업주체에게서 그 부동산을 신탁받아 소유권을 이전받았는가
  saleTrustUnfinished : Option Bool      -- 위탁자(지목된 공급자)의 토지 위에 수탁자가 지어 분양하는 신탁에서, 신탁이 끝날 때 건물이 완공 전이었는가
  trustTermExpiredOn : Option Date       -- 그 신탁의 기간이 연장 없이 만료된 날
  reversionClause : Option Bool          -- 완공 전 건물의 귀속을 정한 약정이 있는가
  -- 평가적 원시 술어
  ownerBySpecialReason : Prop    -- 특약 말고 "기타 특별한 사정"이 있어 신축 건물이 도급인의 소유다. 법리의 예외라서 목표의 가정으로 드러낸다
  exemptBeforeCompletion : Bool  -- 건물의 준공취득 전에 그 부분을 면세사업용으로 쓰기로 확정했다
  leasedPendingSale : Prop          -- 분양 목적 건물을 분양될 때까지 일시적·잠정적으로 임대한 것이다
  businessPurpose : Prop            -- 사업상의 목적(시행규칙 제1조①)
  unrelatedToBusiness : Prop        -- 사업과 직접 관계없는 사용·소비
  priceInMainSupply : Prop          -- 증여 재화의 대가가 주된 공급대가에 포함
  propertyValue : Prop              -- 무체물의 재산적 가치
  identityKept : Prop               -- 사업장별 물적·인적 시설과 권리의무를 포괄 양도해 사업의 동일성을 유지하며 경영주체만 교체

def World.base : World where
  date := 19900101
  object := none
  cause := none
  auctionKind := none
  demolitionCompensation := none
  actor := none
  business := none
  usedInBusiness := none
  acquisitionsInPeriod := none
  salesInPeriod := none
  closedOn := none
  contractedOn := none
  heldAtClosure := none
  inputDeducted := none
  use := none
  paid := none
  excluded := none
  transfereeSimplified := none
  transfereeSameBusiness := none
  sellingExpenseDeducted := none
  vatCollectedAndPaid := none
  publicProject := none
  newPublicFacility := none
  ownBuildCost := none
  vestingClause := none
  contractPriceSettled := none
  ownerVestingClause := none
  frameAndWallsDone := none
  ownerBySpecialReason := False
  guarantorHoldsTrust := none
  saleTrustUnfinished := none
  trustTermExpiredOn := none
  reversionClause := none
  exemptBeforeCompletion := false
  leasedPendingSale := False
  businessPurpose := True
  unrelatedToBusiness := True
  priceInMainSupply := False
  propertyValue := True
  identityKept := False

/-! ## 재화 (법 제1조②, 시행령 제1조; 2013. 7. 1. 이후 법 제2조 제1호) -/

/-- 유체물과 동력은 재화다. 시설이용권·무체물은 재산적 가치가 있어야 한다. -/
def Goods (w : World) : Prop :=
  w.object = some .building ∨ w.object = some .land ∨ w.object = some .realEstate ∨
  w.object = some .movable ∨
  w.object = some .electricity ∨
  ((w.object = some .facilityRight ∨ w.object = some .intangible) ∧ w.propertyValue)

/-! ## 사업자 (법 제2조; 시행규칙 제1조①) -/

/-- 시행규칙 제1조① 후단: 사업상의 목적으로 1과세기간에 1회 이상 취득하고 2회 이상 판매. -/
def DealerByCount (w : World) : Prop :=
  w.businessPurpose ∧ (∃ a, w.acquisitionsInPeriod = some a ∧ 1 ≤ a) ∧
  (∃ s, w.salesInPeriod = some s ∧ 2 ≤ s)

/-- 사업자로서 그 목적물을 공급: 영위하던 과세사업의 재화이거나, 횟수 기준의 부동산매매업.
첫째 갈래는 조문(법 제2조 제1항)에 [법리 business_asset_disposal]을 더한 것이다. 자기 과세사업에 쓰던 재화를 넘기면 주된 사업으로 하는
거래가 아니라 우발적·일시적인 것이든, 사업의 청산·폐지를 위한 것이든 사업자의 공급이다(95누12132, 98두16644, 91누6221).
90누4785는 임대업을 끝내며 한 건물 양도에 과세근거가 없다고 했으나 뒤 판결들이 사안이 다르다고 하며 따르지 않았다.
언제 폐업했는지는 여기서 보지 않는다(`CausedBeforeClosure`, `OpenAtSupply`). -/
def AsBusiness (w : World) : Prop :=
  ((∃ b, w.business = some b) ∧ w.usedInBusiness = some true) ∨
  (DealerByCount w ∧ (w.object = some .building ∨ w.object = some .land ∨ w.object = some .realEstate))

/-! ## 공급 (법 제6조①·제9조①, 시행령 제14조①·제18조①) -/

/-- 인도·양도가 되는 원인(시행령 제14조①). 임가공(같은 항 제2호의 반대해석)·원자재 반출·담보·물납은 뺀다.
* [법리 beneficiary_no_supply] 채무를 담보하려고 신탁을 설정하며 채권자를 수익자로 지정해도 위탁자의 수익자에 대한 별도의 공급은
  없다(2014두47099, 2015두36959). [법리 beneficiary_no_supply_payment] 채무의 이행에 갈음해 한 신탁도 같다(2014두6111).
* [법리 consignment_no_transfer] 임가공업자에게 원자재를 내주는 것은 사용·소비할 권한을 넘기는 것이 아니다(90누3157, 87누694).
  [법리 consigned_goods_consumed] 임가공업자가 맡은 원자재를 임의로 써 버렸어도 같다(90누3157).
* [법리 loan_return] 원료를 빌려 쓰고 동종의 것으로 갚는 것은 공급이다(85누286).
* [법리 inter_site_not_supply] 사업장 사이의 이동은 본래 의미의 공급이 아니다(91누13229, 2010두23170). 직접 판매할 목적의 반출을 공급으로
  의제하는 것은 `SelfSupply`(시행령 제15조 제2항)에 있다. -/
def TransferCause : Cause → Prop
  -- 아래 다섯은 공급이 되는 조건이 `TransferredBy`에 있다(경매·수용과 같다).
  | .donation | .unfinishedShare | .saleGuaranteeRefund | .gratuitous | .trustDisposal => True
  | .sale | .transfer | .exchange | .inKind | .auction | .expropriation | .loanReturn | .processingOwnMaterial => True
  | .processingClientMaterial | .materialsToProcessor | .securityProvision | .taxInKind | .trustForCreditor | .interSite => False

/-- 경매가 공급이 되는 때. 시행령 제14조③(대통령령 제19330호, 2006. 2. 9. 신설)이 국세징수법 공매와 강제경매를,
대통령령 제20626호(2008. 2. 22.)가 담보권 실행 경매 등까지 공급에서 뺐다. 두 영 모두 부칙 제2조에 따라 시행 뒤 공급분부터 적용한다.
그 사이의 거래는 `otherCivil`임이 인정되어야 공급으로 증명된다. -/
def AuctionSupplies (w : World) : Prop :=
  w.date < 20060209 ∨ (w.date < 20080222 ∧ w.auctionKind = some .otherCivil)

/-- 수용이 공급이 되는 때. 시행령 제14조④(대통령령 제19892호, 2007. 2. 28. 신설, 부칙 제2조)는 수용절차에서 소유자가
재화를 철거하는 조건으로 대가를 받는 경우를 공급에서 뺐다. 대통령령 제24359호(2013. 2. 15. 시행, 부칙 제2조: 시행 후
공급분부터)가 "철거하는 조건"을 없애 그 뒤에는 대가를 받는 수용이 모두 공급이 아니다. -/
def ExpropriationSupplies (w : World) : Prop :=
  w.date < 20070228 ∨ (w.date < 20130215 ∧ w.demolitionCompensation = some false)

/-- 뒤 개정 때문에 이 규칙이 결론을 모르는 부분. 값이 감춰져 있어 긍정도 부정도 증명되지 않는다(공리가 아니다).
`amendment`는 그 개정의 공포번호다. 사건의 가정으로 받지 않는다. -/
opaque Undetermined (amendment : String) (w : World) : Prop

/-! ### 인도·양도할 소유권이 있었는가 (2027-01)

[법리 supply_presupposes_ownership] 재화의 인도·양도는 재화를 사용·소비할 수 있도록 소유권을 이전하는 행위를 전제로 한다(2012두22485).
근거가 말하는 쪽만 적고, 나머지는 `Undetermined`로 둔다. -/

/-- 새 공공시설은 준공과 동시에 관리청(국가·지방자치단체)이 원시취득한다. 설치자가 넘긴 것이 아니다
([법리 supply_presupposes_ownership], [법리 public_facility_vesting], [법리 industrial_facility_vesting]).
* 구 도시계획법 제83조 제2항: 행정청이 아닌 시행자가 도시계획사업을 시행하여 새로 설치한 공공시설은 관리할 국가·지방자치단체에
  무상으로 귀속된다(84누131, 89누1797, 96다24897, 2001두9950). 기간은 그 조문이 제83조로 있던 때로 좁혔다.
* 구 산업기지개발촉진법 제21조의5 제2항·제4항: 산업기지개발사업의 시행으로 새로 설치한 공공시설도 같다(90누7272).
  같은 법이 산업입지및개발에관한법률로 바뀌기 전으로 좁혔고, 시작일은 그 판결이 적용한 시행자 지정일로 잡았다. -/
def VestedOnCompletion (w : World) : Prop :=
  w.newPublicFacility = some true ∧
  ((w.publicProject = some .urbanPlan ∧ 19710720 ≤ w.date ∧ w.date < 20000701) ∨
   (w.publicProject = some .industrialBase ∧ 19840227 ≤ w.date ∧ w.date < 19900113))

/-- [법리 donor_owned_without_permit] 도시계획사업시행허가 등을 받지 않고 시설을 완성했으면, 특약이 없는 한 그 소유권은 일단 설치자에게 속하고
기부채납(증여)으로 국가·지방자치단체에 이전된다(89누1797. 도시공원시설 사안이고, 다른 시설에도 같게 본 것은 94누15752). -/
def DonorOwned (w : World) : Prop :=
  w.publicProject = some .noPermit ∧ w.ownBuildCost = some true ∧ w.vestingClause = some false

/-- 신축 건물이 수급인의 소유여서 도급인이 넘길 소유권이 없다([법리 supply_presupposes_ownership]).
* [법리 contractor_owns_until_settled] 수급인이 자기의 노력과 출재로 지은 건물은, 도급인에게 귀속시키기로 한 특약이나 그 밖의 특별한
  사정이 없는 한 도급인이 공사비를 청산하기 전에는 수급인의 소유다(72다2204, 89다카11401. 세법에는 96누16834, 98두16675).
* [법리 unfinished_building_owned] 완성 전의 기성부분도 독립한 건물에 해당하면 같다(91다14116). 그래서 골조와 외벽이 선 건물에만 건다.
특별한 사정은 `ownerBySpecialReason`으로 드러낸다. 청산했거나 귀속 특약이 있는 쪽은 정하지 않는다(특약이 있어도 도급인의 공급이 아닐
수 있다. 98두16675). -/
def ContractorOwned (w : World) : Prop :=
  w.contractPriceSettled = some false ∧ w.ownerVestingClause = some false ∧ w.frameAndWallsDone = some true ∧
  ¬ w.ownerBySpecialReason

/-- 원인 `c`에 의한 인도·양도가 그 거래 시점에 공급의 원인이 된다.
* 경매·수용: 시행령 제14조(제1항 제4호)가 공급의 원인으로 든다. [법리 collection_not_required] 사업자가 공급받는 사람에게서 세액을 거래징수했는지,
  거래징수를 할 수 있었는지는 묻지 않는다(90누10209, 90누6873).
* 신탁재산의 환가: [법리 trustee_supplier] 수탁자가 이전받은 신탁재산을 처분하면 공급자는 수탁자이고 위탁자·수익자의 공급이 아니다
  (2012두22485, 2018두33005). 판결은 "원칙적으로"라고도 말하는데, 예외로 든 것은 위탁매매·대리처럼 법에 따로 규정이 있는 경우다(2012두22485 s13).
  신탁에 그런 규정(법 제10조⑧, 법률 제15223호)이 생긴 2018. 1. 1. 전의 거래에만 건다.
* 기부채납: 설치자가 가진 시설을 넘긴 것이면 공급이고, 준공과 동시에 국가 등에 귀속된 것이면 아니다. 긍정 쪽은 시행령 제14조
  4호에 "대가를 받고"가 없어진 1981. 1. 1.부터의 거래에만 건다(무상 인도 항 참조). 89누1797은 관리권 취득과 대가관계가 있던 사안이다.
  대가관계가 없으면 면세(법 제12조)인지는 여기서 말하지 않는다.
* 신축 중 건물의 양도: 수급인의 소유면 도급인의 공급이 아니다. 그 밖은 정하지 않는다.
* [법리 sale_guarantee_refund] 주택분양보증회사가 신탁받은 부동산에 관해 분양대금을 환급한 것만으로는 신탁재산의 이전과 구별되는 별도의 공급이
  없다(2014두13393). 신탁의 납세의무자를 바꾼 법률 제15223호(2018. 1. 1.) 전의 거래에만 건다.
* 무상 인도: 1980. 12. 31.까지의 시행령 제14조는 매매(1호)·가공(2호)·교환(3호)이 아닌 원인이면 "대가를 받고" 한 것만 공급으로
  열거했다(4호). 대통령령 제10121호(1981. 1. 1. 시행, 부칙 제2조: 시행 후 공급분부터)가 그 말을 지웠고, 그 뒤는 정하지 않는다. -/
def TransferredBy (w : World) : Cause → Prop
  | .auction => AuctionSupplies w
  | .expropriation => ExpropriationSupplies w
  | .donation => (DonorOwned w ∧ 19810101 ≤ w.date) ∨ (¬ VestedOnCompletion w ∧ Undetermined "기부 시설의 귀속" w)
  | .unfinishedShare => ¬ ContractorOwned w ∧ Undetermined "신축 건물의 귀속" w
  | .saleGuaranteeRefund =>
      ¬ (w.guarantorHoldsTrust = some true ∧ w.date < 20180101) ∧ Undetermined "15223" w
  | .gratuitous => 19810101 ≤ w.date ∧ Undetermined "10121" w
  | .trustDisposal => ¬ w.date < 20180101 ∧ Undetermined "15223" w
  | c => TransferCause c

/-- 지목된 공급자가 인도·양도했다(법 제6조 제1항). 수탁자가 처분한 신탁재산은 위탁자·수익자의 양도가 아니다
([법리 trustee_supplier] 신탁재산 처분의 공급자는 수탁자, 2012두22485). 이 법리는 2017. 12. 31.까지의 거래에만 맞다. 2018. 1. 1.부터는
법 제10조⑧(법률 제15223호)이 원칙적으로 위탁자를 공급자로 본다. 그 뒤 거래는 이 어휘의 범위 밖이다. -/
def Transferred (w : World) : Prop :=
  w.actor = some .supplier ∧ ∃ c, w.cause = some c ∧ TransferredBy w c

/-- 사업자의 재화 공급(법 제6조① 본문 요건). 제6조⑥의 제외는 `Excluded`로 따로 둔다.
[법리 supply_after_deemed] 앞서 자가공급으로 의제되어 과세됐다는 사정은 따지지 않는다(2014두1956). -/
def Supplied (w : World) : Prop := Goods w ∧ AsBusiness w ∧ Transferred w

/-- 공급 시점까지 폐업하지 않았다(폐업일이 거래일보다 뒤이거나 같다). -/
def OpenAtSupply (w : World) : Prop := ∃ d, w.closedOn = some d ∧ w.date ≤ d

/-- [법리 cause_before_closure] 공급의 원인(상대방·시기·가액을 확정할 수 있는 계약 등)이 폐업 전에 생겼으면 인도가 폐업 뒤여도
폐업 전에 공급한 것이다(구 시행령 제21조① 단서의 해석, 2005두10453). -/
def CausedBeforeClosure (w : World) : Prop :=
  ∃ c d, w.contractedOn = some c ∧ w.closedOn = some d ∧ c ≤ d

/-! ## 사업의 양도 (법 제6조⑥ 제2호·제10조⑧ 제2호, 시행령 제17조②·제23조) -/

/-- 승계에서 빼도 되는 것. 사업과 무관한 토지·건물은 1999. 1. 1.(대통령령 제15973호)부터. -/
def Omissible (d : Date) : Item → Prop
  | .receivables | .payables => True
  | .unrelatedRealEstate => 19990101 ≤ d
  | _ => False

/-- 사업양도. 승계하지 않은 것이 모두 문언상 빼도 되는 것이거나,
[법리] business_identity: 사업의 동일성을 유지하며 경영주체만 교체했다(종업원 등이 승계되지 않아도 된다, 2006두17895).
둘째 갈래 때문에 승계 목록만으로는 `¬ BusinessTransfer`가 나오지 않는다. 부정 결론은 `NotBusinessTransfer`로 말한다.
일반과세자→간이과세자 양도는 2000. 1. 1.~2006. 2. 8. 제외(대통령령 제16661호, 제19330호가 삭제).
1999. 1. 1.~2006. 12. 31.에는 양도인이 세액을 신고·납부하면 공급으로 본다(법 제6조⑥ 단서).
2014. 1. 1. 이후 양도는 대리납부 단서(법률 제12167호 부칙 제5조)를 말할 필드가 없어 사업양도라는 결론도 그 부정도 내지 않는다.
마지막 두 항은 `NotBusinessTransfer`의 셋째·넷째 갈래를 배제해 두 결론이 함께 서지 않게 한다. -/
def BusinessTransfer (w : World) : Prop :=
  ((∃ l, w.excluded = some l ∧ ∀ i ∈ l, Omissible w.date i) ∨ w.identityKept) ∧
  (20000101 ≤ w.date ∧ w.date < 20060209 → w.transfereeSimplified = some false) ∧
  (19990101 ≤ w.date ∧ w.date < 20070101 → w.vatCollectedAndPaid = some false) ∧
  (20140101 ≤ w.date → Undetermined "12167" w) ∧
  ¬ (w.date < 20060209 ∧ w.transfereeSameBusiness = some false) ∧
  ¬ (DealerByCount w ∧ (w.object = some .building ∨ w.object = some .realEstate))

/-- 사업양도가 아니라고 사실에서 말할 수 있는 경우. 간이과세자 양수(시행령 제17조② 괄호), 단서(법 제6조⑥ 제2호),
[법리 business_identity] 사업양도는 사업의 동일성을 유지하며 경영주체만 바꾸는 것이므로 양수인이 그 사업을 이어서 하지 않으면 아니다
(2002두8800, 85누763, 85누517), [법리 dealer_not_transfer] 매매업자의 건물(95누92, 2010두29192). -/
def NotBusinessTransfer (w : World) : Prop :=
  -- 시행령 제17조② 괄호(대통령령 제16661호): 간이과세자 양수
  (20000101 ≤ w.date ∧ w.date < 20060209 ∧ w.transfereeSimplified = some true) ∨
  -- 법 제6조⑥ 제2호 단서(법률 제5585호~제8142호 전)
  (19990101 ≤ w.date ∧ w.date < 20070101 ∧ w.vatCollectedAndPaid = some true) ∨
  -- 동일성을 유지하며 경영주체만 바꾸는 것이어야 한다. 2006. 2. 9. 전에는 업종 변경 허용 조문이 없다.
  (w.date < 20060209 ∧ w.transfereeSameBusiness = some false) ∨
  -- 임대업 등록 뒤 일시 임대한 건물이라도 부동산매매업자의 사업활동으로 양도하면 사업양도가 아니다
  -- (95누92, 2010두29192). 부동산매매업은 횟수 기준(시행규칙 제1조①)으로만 끌어낸다.
  (DealerByCount w ∧ (w.object = some .building ∨ w.object = some .realEstate))

/-- 공급으로 보지 않는 것(법 제6조⑥ 각호). -/
def Excluded (w : World) : Prop :=
  BusinessTransfer w ∨ w.cause = some .securityProvision ∨
  (20000101 ≤ w.date ∧ w.cause = some .taxInKind)

/-- 사업양도의 예외(법 제6조⑥ 제2호 단서, 시행령 제17조③. 1999. 1. 1.~2006. 12. 31.): 양도인이 세금계산서를 교부하고
거래징수한 세액을 신고·납부했으면 공급으로 본다. 세금계산서를 주고받거나 거래징수한 것만으로는 모자란다.
세금계산서 교부는 필드가 없어 묻지 않으므로 이 술어는 부정으로만 쓴다. -/
def TransferTaxedByOption (w : World) : Prop :=
  19990101 ≤ w.date ∧ w.date < 20070101 ∧ w.vatCollectedAndPaid = some true

/-! ## 공급 의제 (법 제6조②~④·제10조, 시행령 제15조·제16조) -/

/-- 매입세액 불공제 재화를 빼는 요건. `since` 전에는 조문에 요건이 없다. -/
def InputOk (since : Date) (w : World) : Prop := since ≤ w.date → w.inputDeducted = some true

/-- 분양형 토지신탁이 건물 신축 도중에 끝나 완공 전 건물이 위탁자에게 귀속됐고, 위탁자가 폐업할 때까지 처분되지 않았다.
신탁기간의 만료는 신탁의 종료 사유고(구 신탁법 제55조), 귀속권리자를 정하지 않았으면 신탁재산은 위탁자에게 귀속한다
(구 신탁법 제60조. 법률 제10924호로 전부개정되어 2012. 7. 26. 시행되기 전). [법리 trust_reversion] 완공 전 건물도 신탁재산이다(2003두13427, 2005다9685). -/
def RevertedAtClosure (w : World) : Prop :=
  w.saleTrustUnfinished = some true ∧ w.reversionClause = some false ∧
  ∃ e c s, w.trustTermExpiredOn = some e ∧ w.closedOn = some c ∧ w.contractedOn = some s ∧ e ≤ c ∧ c < s ∧ e < 20120726

/-- 폐업 때 남아 있던 재화: 법원이 그렇게 인정했거나(`heldAtClosure`), 신탁 종료로 되돌아와 있었다. -/
def HeldAtClosure (w : World) : Prop := w.heldAtClosure = some true ∨ RevertedAtClosure w

/-- 전에는 `heldAtClosure = some true`만 요구했다. 그 사실로 쓴 증명을 그대로 받는다. -/
instance (w : World) : Coe (w.heldAtClosure = some true) (HeldAtClosure w) := ⟨Or.inl⟩

/-- 폐업 시 잔존재화(법 제6조④). 조문이 "잔존하는 재화"라 하므로 재화여야 한다(`Goods`). 공제 요건은 2007. 1. 1.(법률 제8142호)부터.
폐업 전에 공급한 재화는 공급시기가 폐업 뒤여도 폐업일에 공급한 것이므로(법 제9조④, 시행령 제21조① 단서)
잔존재화가 아니다([법리 cause_before_closure] 95누12132, 91누6221, 2005두10453). -/
def ClosureSupply (w : World) : Prop :=
  Goods w ∧ (∃ b, w.business = some b) ∧ (∃ d, w.closedOn = some d) ∧ HeldAtClosure w ∧
  InputOk 20070101 w ∧ ¬ CausedBeforeClosure w

/-- 자기 사업과 관련하여 생산·취득한 재화(법 제6조②③). 자가·개인적 공급과 사업상 증여의 공통 요건. -/
def OwnBusinessGoods (w : World) : Prop :=
  (∃ b, w.business = some b) ∧ w.usedInBusiness = some true

/-- 건물(토지와 나누지 않은 '부동산'을 포함). -/
def IsBuilding (w : World) : Prop := w.object = some .building ∨ w.object = some .realEstate

/-- 면세사업 사용이어도 자가공급이 아닌 건물.
* [법리] 분양될 때까지의 일시적·잠정적 임대(83누30, 90누2383).
* [법리] 준공취득 전에 면세사업용으로 확정했으면 과세사업용으로 취득해 전용한 것이 아니다(86누422. 제도가 과세사업을
  위해 취득한 재화의 전용을 겨냥한다는 점은 91누13229).
두 법리 모두 건물 사안에서 나와 건물에만 건다. 다른 재화의 취득 목적은 이 규칙이 묻지 않는다. -/
def NoConversion (w : World) : Prop := IsBuilding w ∧ (w.leasedPendingSale ∨ w.exemptBeforeCompletion = true)

/-- 자가공급. 면세사업 사용(시행령 제15조① 제1호, 공제 요건 2008. 2. 22.부터), 비영업용 소형승용차
(같은 항 제2호, 1979. 1. 1.부터 공제 요건), 판매목적 타사업장 반출(같은 조 ②). -/
def SelfSupply (w : World) : Prop :=
  OwnBusinessGoods w ∧
  ((w.use = some .exemptBusiness ∧ ¬ NoConversion w ∧ InputOk 20080222 w) ∨
   (w.use = some .nonBusinessCar ∧ InputOk 19790101 w) ∨
   (w.use = some .otherSiteForSale ∧ (19840101 ≤ w.date → Undetermined "11285" w)))

/-- 개인적 공급(시행령 제16조①). 공제 요건은 2002. 1. 1.(대통령령 제17460호)부터. 대가가 낮은 경우는
시가를 어휘에 두지 않아 무상만 다룬다. -/
def PersonalSupply (w : World) : Prop :=
  OwnBusinessGoods w ∧ w.use = some .employeePersonal ∧ w.unrelatedToBusiness ∧ w.paid = some false ∧ InputOk 20020101 w ∧
  (20190101 ≤ w.date → Undetermined "16101" w)

/-- 사업상 증여(시행령 제16조②). 주된 대가에 포함된 것과 견본품은 아니다. 공제 요건은 1983. 1. 1.부터.
[법리 selling_expense_in_price] 법인의 손금에 전액 산입되는 판매부대비용은 공급대가에 포함된다(96누5063, 92누8293). -/
def BusinessGift (w : World) : Prop :=
  OwnBusinessGoods w ∧ w.use = some .giftToCustomers ∧ ¬ w.priceInMainSupply ∧
  w.sellingExpenseDeducted ≠ some true ∧ InputOk 19830101 w ∧ (20120202 ≤ w.date → Undetermined "23595" w)

/-! ## 부정 결론에 쓰는 보조 정리 -/

theorem not_supplied_of_cause {w : World} {c : Cause} (h : w.cause = some c) (hc : ¬ TransferCause c) :
    ¬ Supplied w := by
  intro ⟨_, _, _, c', h', hc'⟩
  rw [h] at h'
  cases h'
  apply hc
  cases c <;> first | exact hc' | trivial

/-- 수탁자 처분(`a = .trustee`)은 법 제10조⑧ 시행(2018. 1. 1.) 전이어야 한다. -/
theorem not_supplied_of_actor {w : World} {a : Actor} (h : w.actor = some a) (ha : a ≠ .supplier)
    (_hd : a = .trustee → w.date < 20180101) : ¬ Supplied w := by
  intro ⟨_, _, h', _⟩
  rw [h] at h'
  exact ha (Option.some.inj h')

/-- 원인이 그 거래에서 공급의 원인이 되지 못하면 공급이 아니다. -/
theorem not_supplied_of_by {w : World} {c : Cause} (h : w.cause = some c) (hc : ¬ TransferredBy w c) : ¬ Supplied w := by
  intro ⟨_, _, _, c', h', hc'⟩
  rw [h] at h'
  cases h'
  exact hc hc'

/-- 원인이 그 거래에서 공급의 원인이 되지 못하면 인도·양도도 아니다. -/
theorem not_transferred_of_by {w : World} {c : Cause} (h : w.cause = some c) (hc : ¬ TransferredBy w c) : ¬ Transferred w := by
  intro ⟨_, c', h', hc'⟩
  rw [h] at h'
  cases h'
  exact hc hc'

/-- 기부채납의 두 귀속 규칙은 함께 서지 않는다. -/
theorem not_donorOwned_of_vested {w : World} (h : VestedOnCompletion w) : ¬ DonorOwned w := by
  intro ⟨hp, _, _⟩
  rcases h with ⟨_, ⟨h, _⟩ | ⟨h, _⟩⟩ <;> simp [hp] at h

theorem not_supplied_of_vested {w : World} (hc : w.cause = some .donation) (h : VestedOnCompletion w) : ¬ Supplied w :=
  not_supplied_of_by hc fun hb => hb.elim (fun hd => not_donorOwned_of_vested h hd.1) fun hu => hu.1 h

theorem not_supplied_of_contractor {w : World} (hc : w.cause = some .unfinishedShare) (h : ContractorOwned w) :
    ¬ Supplied w :=
  not_supplied_of_by hc fun hb => hb.1 h

/-! ## 시기 조건의 경계 (전날과 시행일) -/

private def auctionSale (d : Date) (k : AuctionKind) : World :=
  { World.base with date := d, object := some .building, business := some .rental, usedInBusiness := some true,
                    cause := some .auction, auctionKind := some k, actor := some .supplier }

private def expropriated (d : Date) : World :=
  { auctionSale d .otherCivil with cause := some .expropriation, demolitionCompensation := some true }

private theorem sold_of (w : World) (ho : w.object = some .building) (hb : w.business = some .rental)
    (hu : w.usedInBusiness = some true) (ha : w.actor = some .supplier) {c : Cause} (hc : w.cause = some c)
    (h : TransferredBy w c) : Supplied w :=
  ⟨Or.inl ho, Or.inl ⟨⟨_, hb⟩, hu⟩, ha, c, hc, h⟩

example : Supplied (auctionSale 20060208 .forced) :=
  sold_of _ rfl rfl rfl rfl rfl (Or.inl (show (20060208 : Nat) < 20060209 by decide))
example : ¬ Supplied (auctionSale 20060209 .forced) := by
  intro ⟨_, _, _, c, hc, h⟩; cases hc
  simp [TransferredBy, AuctionSupplies, auctionSale, World.base] at h
example : Supplied (auctionSale 20080221 .otherCivil) :=
  sold_of _ rfl rfl rfl rfl rfl (Or.inr ⟨show (20080221 : Nat) < 20080222 by decide, rfl⟩)
example : ¬ Supplied (auctionSale 20080222 .otherCivil) := by
  intro ⟨_, _, _, c, hc, h⟩; cases hc
  simp [TransferredBy, AuctionSupplies, auctionSale, World.base] at h
example : Supplied (expropriated 20070227) :=
  sold_of _ rfl rfl rfl rfl rfl (Or.inl (show (20070227 : Nat) < 20070228 by decide))
example : ¬ Supplied (expropriated 20070228) := by
  intro ⟨_, _, _, c, hc, h⟩; cases hc
  simp [TransferredBy, ExpropriationSupplies, expropriated, auctionSale, World.base] at h
example : Supplied { expropriated 20130214 with demolitionCompensation := some false } :=
  sold_of _ rfl rfl rfl rfl rfl (Or.inr ⟨show (20130214 : Nat) < 20130215 by decide, rfl⟩)
example : ¬ Supplied { expropriated 20130215 with demolitionCompensation := some false } := by
  intro ⟨_, _, _, c, hc, h⟩; cases hc
  rcases h with h | ⟨h, _⟩
  · exact absurd h (show ¬ (20130215 : Nat) < 20070228 by decide)
  · exact absurd h (show ¬ (20130215 : Nat) < 20130215 by decide)

/-! ## 2027-01 규칙의 반례 시험

요건 하나를 빼면 결론이 규칙에서 나오지 않는지(그 갈래가 거짓이거나 `Undetermined`만 남는지) 본다. -/

private def facility (d : Date) (p : PublicProject) (own noClause pub : Bool) : World :=
  { World.base with date := d, object := some .building, business := some .manufacture, usedInBusiness := some true,
                    cause := some .donation, actor := some .supplier, publicProject := some p,
                    ownBuildCost := some own, vestingClause := some (!noClause), newPublicFacility := some pub }

-- 허가 없이 자기 비용으로 지어 기부: 공급. 시행자가 새로 설치한 공공시설: 공급이 아님.
example : Supplied (facility 19890831 .noPermit true true false) :=
  ⟨Or.inl rfl, Or.inl ⟨⟨_, rfl⟩, rfl⟩, rfl, _, rfl, Or.inl ⟨⟨rfl, rfl, rfl⟩, show (19810101 : Nat) ≤ 19890831 by decide⟩⟩
example : ¬ Supplied (facility 19890831 .urbanPlan true true true) :=
  not_supplied_of_vested rfl ⟨rfl, Or.inl ⟨rfl, by decide, by decide⟩⟩
-- 귀속 약정이 있거나, 자기 비용이 아니면 설치자 소유가 나오지 않는다.
example : ¬ DonorOwned (facility 19890831 .noPermit true false false) := by simp [DonorOwned, facility]
example : ¬ DonorOwned (facility 19890831 .noPermit false true false) := by simp [DonorOwned, facility]
-- 공공시설이 아니거나, 허가를 받지 않았거나, 조문이 옮겨진 뒤면 원시귀속이 나오지 않는다.
example : ¬ VestedOnCompletion (facility 19890831 .urbanPlan true true false) := by simp [VestedOnCompletion, facility]
example : ¬ VestedOnCompletion (facility 19890831 .noPermit true true true) := by simp [VestedOnCompletion, facility]
example : ¬ VestedOnCompletion (facility 20000701 .urbanPlan true true true) := by
  intro ⟨_, h⟩
  rcases h with ⟨_, _, h⟩ | ⟨h, _⟩
  · exact absurd h (show ¬ (20000701 : Nat) < 20000701 by decide)
  · cases h

private def unfinished (settled clause : Bool) : World :=
  { facility 19921204 .noPermit true true false with
      cause := some .unfinishedShare, contractPriceSettled := some settled, ownerVestingClause := some clause,
      frameAndWallsDone := some true }
example : ¬ Supplied (unfinished false false) := not_supplied_of_contractor rfl ⟨rfl, rfl, rfl, id⟩
-- 특별한 사정이 있거나 골조·외벽이 서지 않았으면 수급인 소유가 나오지 않는다.
example : ¬ ContractorOwned { unfinished false false with ownerBySpecialReason := True } := fun h => h.2.2.2 trivial
example : ¬ ContractorOwned { unfinished false false with frameAndWallsDone := some false } := by simp [ContractorOwned]
-- 공사비를 청산했거나 귀속 특약이 있으면 수급인 소유가 나오지 않는다(그때 공급인지는 정하지 않는다).
example : ¬ ContractorOwned (unfinished true false) := by simp [ContractorOwned, unfinished]
example : ¬ ContractorOwned (unfinished false true) := by simp [ContractorOwned, unfinished]

private def refunded (d : Date) (t : Bool) : World :=
  { facility d .noPermit true true false with cause := some .saleGuaranteeRefund, guarantorHoldsTrust := some t }
example : ¬ Supplied (refunded 20171231 true) := not_supplied_of_by rfl fun h => h.1 ⟨rfl, show (20171231 : Nat) < 20180101 by decide⟩
-- 신탁이 없거나 2018. 1. 1. 이후면 부정 갈래가 서지 않는다.
example : ¬ ((refunded 20171231 false).guarantorHoldsTrust = some true) := by simp [refunded]
example : ¬ ((refunded 20180101 true).date < 20180101) := show ¬ (20180101 : Nat) < 20180101 by decide

private def trustSold (d : Date) : World := { facility d .noPermit true true false with cause := some .trustDisposal }
example : ¬ Supplied (trustSold 20171231) :=
  not_supplied_of_by rfl fun h => h.1 (show (20171231 : Nat) < 20180101 by decide)
-- 2018. 1. 1.부터는 부정 갈래가 서지 않는다.
example : ¬ ((trustSold 20180101).date < 20180101) := show ¬ (20180101 : Nat) < 20180101 by decide

-- 사업장 사이의 이동: 본래의 공급은 아니고, 직접 판매할 목적이면 의제된다.
private def moved (u : Use) : World :=
  { facility 19830601 .noPermit true true false with object := some .movable, cause := some .interSite, use := some u }
example : ¬ Supplied (moved .otherSiteForSale) := not_supplied_of_cause (c := .interSite) rfl id
example : SelfSupply (moved .otherSiteForSale) :=
  ⟨⟨⟨_, rfl⟩, rfl⟩, Or.inr (Or.inr ⟨rfl, fun h => absurd h (show ¬ (19840101 : Nat) ≤ 19830601 by decide)⟩)⟩

private def free (d : Date) : World := { facility d .noPermit true true false with cause := some .gratuitous }
example : ¬ Supplied (free 19801231) :=
  not_supplied_of_by rfl fun h => absurd h.1 (show ¬ (19810101 : Nat) ≤ 19801231 by decide)

private def reverted (e : Date) (clause : Bool) : World :=
  { World.base with date := 20010630, object := some .building, business := some .otherTaxable, closedOn := some 20010630,
                    contractedOn := some 20040617, saleTrustUnfinished := some true, trustTermExpiredOn := some e,
                    reversionClause := some clause }
example : RevertedAtClosure (reverted 19981231 false) :=
  ⟨rfl, rfl, _, _, _, rfl, rfl, rfl, by decide, by decide, by decide⟩
-- 귀속 약정이 따로 있거나 폐업 뒤에 신탁이 끝났으면 잔존재화가 나오지 않는다.
example : ¬ HeldAtClosure (reverted 19981231 true) := by simp [HeldAtClosure, RevertedAtClosure, reverted, World.base]
example : ¬ HeldAtClosure (reverted 20020101 false) := by
  intro h
  rcases h with h | ⟨_, _, e, c, s, he, hc, _, h, _⟩
  · simp [reverted, World.base] at h
  · cases he; cases hc; exact absurd h (by decide)

end VJK.VAT.Supply

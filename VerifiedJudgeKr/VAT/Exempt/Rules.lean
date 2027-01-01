import VerifiedJudgeKr.Basic

/-!
# 부가가치세 면세 (구 부가가치세법 제12조, 2013. 7. 1.부터 제26조·제27조) — 명제 규칙

조문 원문은 싣지 않는다. 참조는 `data/statutes/부가가치세법/`과 `docs/vat26/rules.json`에,
설계 이유와 다루지 못한 것은 `docs/vat26/rules_notes.md`에 있다.

* `World`의 값 필드는 판결문의 인정사실 구절이 직접 말하는 원자 사실이다.
* `World`의 `Prop` 필드는 원자 사실로 풀지 못한 평가적 요소이고 `Assessments`에서만 쓴다.
* 면세 사유(호)마다 `...Exempt` 명제를 두고 `Exempt`는 그 논리합이다.
  `¬ ...Exempt`를 끌어낸 증명은 그 사유 하나만 부정한다(`rules.json`의 `weak_goals`).
* 판례 법리에서 온 요건은 `[법리]`로 표시하고 출처를 `rules.json`의 `doctrines`에 적는다.
-/

namespace VJK.VAT.Exempt

/-! ## 원자 사실의 어휘 -/

/-- 식료품 등에 한 가공. 시행령 제28조 제1항이 1차 가공의 예로 든 것과 그 밖. -/
inductive Processing
  | unprocessed
  | threshingOrMilling
  | butchering
  | drying
  | freezing
  | salting
  | cutting
  | other
  deriving Repr, DecidableEq

/-- 정부업무를 한다고 주장하는 단체의 종류. -/
inductive OrgKind
  /-- 인삼경작조합과 그 연합회. -/
  | ginsengGrowersCoop
  /-- 인삼제품 제조업자의 동업자조합. -/
  | ginsengMakersAssociation
  deriving Repr, DecidableEq

/-- 임차인이 건물을 실제로 쓴 용도. -/
inductive Use
  | residence
  | businessOffice
  deriving Repr, DecidableEq

/-- 단체의 고유 목적이 향하는 대상. -/
inductive Purpose
  /-- 사회 일반의 복리 증진(공익). -/
  | generalPublic
  /-- 특정 계층·자격자·업종 종사자의 이익 증진이나 권리 보호. -/
  | specificGroup
  deriving Repr, DecidableEq

/-- 누구의 명의와 계산으로 공급하는가. -/
inductive Account
  | state
  | own
  deriving Repr, DecidableEq

/-- 공급하는 자의 형태. -/
inductive Form
  | individual
  | corporation
  | unincorporatedBody
  deriving Repr, DecidableEq

/-- 공급자가 실제로 한 일(사실). 어느 호에 해당하는지는 아래 규칙이 정한다. -/
inductive Activity
  /-- 대가를 받고 일정 기간 숙박할 방을 빌려주었다. -/
  | roomRental
  /-- 시설에 들어오게 하였다(입장). -/
  | admission
  /-- 여객을 실어 날랐다. -/
  | passengerTransport
  /-- 보험계약을 인수하였다. -/
  | insuranceUnderwriting
  /-- 보험계약이나 보험사고를 조사하였다. -/
  | insuranceInvestigation
  /-- 예금을 받거나 자금을 대출하거나 환업무를 하였다. -/
  | coreBanking
  /-- 저작권 사용을 허락하고 사용료를 받았다. -/
  | copyrightRoyalty
  /-- 남이 발행한 복권을 대신 팔아 수수료를 받았다. -/
  | lotterySalesAgency
  /-- 복권을 사서 되팔거나 자기 복권을 팔았다. -/
  | lotterySale
  /-- 국민주택기금 조성을 위해 스스로 발행 주체가 되어 주택복권을 발행하였다. -/
  | housingFundLotteryIssue
  /-- 발행권자의 위탁을 받아 복권 발행업무를 대행하고 수수료를 받았다. -/
  | lotteryIssueAgency
  /-- 국제공인자격시험을 교육과정과 별개로 시행하였다. -/
  | certificationExam
  /-- 학술연구·기술연구 용역을 하였다. -/
  | academicResearch
  /-- 학생·수강생에게 지식·기술을 가르쳤다. -/
  | teaching
  /-- 시설대여(리스) 용역을 공급하였다. -/
  | facilityLeasing
  /-- 주차장을 운영하였다. -/
  | parkingOperation
  /-- 피부관리를 하였다. -/
  | skinCare
  /-- 현금자동지급기를 설치·관리하며 은행의 현금인출 등 서비스를 보조하였다. -/
  | atmAssistance
  /-- 폐기물을 처리하였다. -/
  | wasteTreatment
  /-- 재화를 팔았다. -/
  | goodsSale
  /-- 재화를 수입하였다. -/
  | goodsImport
  /-- 안마를 하였다. -/
  | massage
  /-- 장의용역(시신 보관·염습·빈소·장례식장 임대 등)을 하였다. -/
  | funeral
  /-- 장례식장에서 음식물을 제공하였다. -/
  | funeralFood
  /-- 의뢰를 받아 직원의 인성·적성검사를 하였다. -/
  | aptitudeTesting
  /-- 빌린 객실을 투숙객에게 다시 빌려주었다. -/
  | residenceSublet
  /-- 일할 사람을 다른 사업체에 보냈다(직업소개인지 인력공급인지 정해지지 않음). -/
  | manpowerProvision
  /-- 면세판매자를 대신해 외국인관광객에게 세액을 환급하고 나중에 정산받았다. -/
  | taxRefundAgency
  /-- 예술창작품의 선정·심의통과·제작·설치를 한 계약으로 맡았다. -/
  | artworkPackage
  /-- 생화 꽃 장식을 예식장에 설치해 공급하였다. -/
  | flowerDecoration
  /-- 식료품을 팔면서, 산 사람이 그것을 먹을 수 있는 접객시설도 함께 운영하였다. -/
  | foodSaleWithDining
  /-- 양수시설을 갖추고 농업용수를 퍼 올려 공급하였다. -/
  | irrigation
  /-- 도서를 편집·인쇄·제책하여 팔았다(출판). -/
  | bookPublishing
  /-- 묘지를 관리하고 관리비를 받았다. -/
  | graveManagement
  /-- 농지 환지업무를 수행하였다. -/
  | landReallocation
  /-- 인삼제품 검사업무를 하였다. -/
  | productInspection
  /-- 공중전화 이용자에게 통화용역을 직접 공급하였다(체신부). -/
  | publicPhoneCall
  /-- 공중전화기·통화실을 설치·보수하고 요금을 거두어 체신관서에 관리용역을 공급하였다. -/
  | publicPhoneMaintenance
  /-- 운동기구·샤워시설을 이용하게 하였다. -/
  | facilityUse
  /-- 시설물의 결함 유무를 검사·판정하고 검사계획을 검토·감독하였다. -/
  | facilityInspection
  /-- 외상 판매대금을 대여한 것으로 하기로 한 약정에 따라 이자를 받았다. -/
  | quasiLoanInterest
  /-- 남의 광고를 모집해 주고 광고료를 수금해 주었다. -/
  | adSolicitation
  /-- 시시력표·색각검사표를 만들어 팔았다. -/
  | visionChartSale
  /-- 기술분야 법인이 기술용역을 제공하였다. -/
  | technicalService
  /-- 시설물을 만들어 국가·지방자치단체에 기부채납하였다. -/
  | facilityDonation
  /-- 건물을 임대하였다. -/
  | buildingLease
  /-- 토지를 공급하였다. -/
  | landSupply
  /-- 바둑대회의 집행을 위임받아 주관하였다. -/
  | tournamentHosting
  /-- 상대방의 주요 자재를 받아 가공해 납품하였다(시행령 제18조 제2항: 주요 자재를 부담하지 않는 가공은 용역). -/
  | materialsProcessing
  /-- 신탁받은 음악저작권을 관리하고 수수료를 받았다. -/
  | copyrightTrust
  /-- 테이프·음반과 해설도서를 한 단위로 팔았다. -/
  | recordingBookSet
  /-- 기자재를 공급하면서 기술감독도 함께 하였다. -/
  | supervisionWithPlant
  /-- 기계·건축 등의 설계용역을 하였다. -/
  | engineeringDesign
  /-- 방송을 하였다(프로그램 진행 중의 고지 포함). -/
  | broadcasting
  /-- 고속철도로 여객을 실어 날랐다. -/
  | highSpeedRail
  /-- 무도학원에서 가르쳤다. -/
  | danceSchool
  /-- 자동차운전학원에서 가르쳤다. -/
  | drivingSchool
  /-- 동물을 진료했는데, 그 용역을 제공할 당시 영 제29조 제5호의 면세 진료에 들지 않는다. 그 목록은
  2011. 7. 1.(가축·수산동물), 2011. 9. 29.(장애인 보조견·고시한 예방 진료), 2012. 2. 2.(수급자의 동물)에 달라진다.
  목록은 옮기지 않았으므로 이 값을 적는 쪽이 정한다. -/
  | taxableAnimalCare
  /-- 미용 목적의 성형수술(쌍꺼풀·코성형·유방확대축소·지방흡인·주름살제거)을 하였다. -/
  | cosmeticSurgery
  /-- 우정사업조직이 소포우편물을 방문접수하여 배달하였다. -/
  | parcelPickup
  /-- 골프장·스키장 등 운동시설을 운영하였다. -/
  | sportsFacilityOperation
  /-- 그 밖. -/
  | other
  deriving Repr, DecidableEq

/-- 날짜를 모르는 공급이 어느 기준일 전인지. 속이 가려져 있어 참도 거짓도 증명되지 않는다. -/
opaque unknownBefore : Date → Prop

/-- 국가 등이 하는 과세 업종의 단서 예외(군 복지, 구내식당 등)에 드는지 모를 때의 값. -/
opaque unknownStateException : Prop

/-- 개시일을 모르는 용역이 어느 기준일 전에 개시되었는지. 속이 가려져 있다. -/
opaque unknownStartBeforeAt : Date → Prop

/-- 계약 체결일을 모르는 계약이 어느 기준일 전에 체결되었는지. 속이 가려져 있다. -/
opaque unknownContractBefore : Date → Prop

structure World where
  /-- 공급자가 한 일. -/
  activity : Activity := .other
  /-- 이 공급이 딸렸다고 하는 주된 재화·용역도 이 공급자가 공급한다. -/
  suppliesMain : Bool := false
  /-- [평가] 거래 관행상 주된 거래에 통상적으로 부수하여 공급된다. -/
  customarilyIncidental : Prop := False
  /-- [평가] 주된 거래에 필수적으로 부수하여 공급된다. -/
  necessarilyIncidental : Prop := False
  /-- [평가] 주된 사업에 부수하여 우연히 또는 일시적으로 생기거나 주산물의 생산에 필수적으로 생긴다. -/
  byproductOfMain : Prop := False
  /-- 여객선에 자동차도 싣는다. -/
  carriesVehicles : Bool := false
  /-- 선박의 차량 탑재구역이 구분되어 일반 승객의 출입이 제한된다. `none`은 판결문에 없음. -/
  vehicleDeckRestricted : Option Bool := none
  /-- 비교적 원거리를 운항한다. `none`은 판결문에 없음. -/
  longDistance : Option Bool := none
  /-- 그 용역을 공급하고 대가가 귀속되는 자. `none`은 판결문에 없음. -/
  supplierForm : Option Form := none
  /-- 팔리지 않은 물건의 위험을 공급자가 진다. `none`은 판결문에 없음. -/
  bearsSalesRisk : Option Bool := none
  /-- 공급일. `none`은 판결문에 없음. -/
  supplyDate : Option Date := none
  /-- 교육시설의 기준을 정한 법률에 따른 허가·인가·등록·신고를 받았다. `none`은 판결문에 없음. -/
  facilityLawApproval : Option Bool := none
  /-- 여신전문금융업(시설대여업) 등록을 하였었다. -/
  creditRegistered : Bool := false
  /-- 그 등록이 취소되었다. -/
  registrationCancelled : Bool := false
  /-- 공급의 바탕이 된 계약이 등록 취소 전에 체결되었다. -/
  contractBeforeCancellation : Bool := false
  /-- [평가] 등록 취소 뒤의 공급이 청산의 목적 범위 안에서 제한적으로 이루어진다. -/
  withinLiquidationPurpose : Prop := False
  /-- 공급자가 의료인이거나 의료기관을 개설한 의료인이다. `none`은 판결문에 없음. -/
  medicalSupplier : Option Bool := none
  /-- [평가] 질병의 예방·치료행위다. -/
  treatsOrPrevents : Prop := False
  /-- [평가] 의료인이 하지 않으면 생명·신체나 공중위생에 위해가 생길 우려가 있다. -/
  hazardousWithoutExpert : Prop := False
  /-- 공급의 명의·계산 주체. `none`은 판결문에 없음. -/
  account : Option Account := none
  /-- 조세특례제한법의 정부업무대행단체다. -/
  govAgentBody : Bool := false
  /-- 식용에 공하는 것이다. `none`은 판결문에 없음. -/
  edible : Option Bool := none
  /-- 시행규칙 별표의 미가공식료품 분류표에 있는 품목이다. `none`은 판결문에 없음. -/
  listedFood : Option Bool := none
  /-- 국내에서 생산되었다. `none`은 판결문에 없음. -/
  domestic : Option Bool := none
  /-- 한 가공. `none`은 판결문에 없음. -/
  processing : Option Processing := none
  /-- [평가] 원생산물의 본래의 성질이 변하지 아니하는 정도의 1차 가공이다. -/
  natureUnchanged : Prop := False
  /-- 공급자가 조리해서 음식으로 제공하였다. `none`은 판결문에 없음. -/
  cookedBySupplier : Option Bool := none
  /-- 자격 없는 사람이 시설을 (공동) 개설하였다. -/
  unqualifiedOpener : Bool := false
  /-- 7일 이하 일회성 투숙객이 가장 많고 나머지도 대부분 1년 미만 묵었다. -/
  mostlyShortStay : Bool := false
  /-- 침구·가구·세탁·청소 등 생활편의서비스를 함께 제공하였다. -/
  lodgingServices : Bool := false
  /-- 다수의 같은 업종 사업장이 주된 용역과 함께 그것을 공급하고 있다. -/
  widespreadPractice : Bool := false
  /-- 보낸 사람들의 임금과 수수료를 합친 금액을 받았다. -/
  receivesWagesAndFee : Bool := false
  /-- 시설의 관리를 다른 단체에 위탁하였다. -/
  facilityEntrusted : Bool := false
  /-- 수탁 단체가 자기 책임과 계산으로 운영한다. -/
  operatorOwnAccount : Bool := false
  /-- 일의 성과에 따라 그에 대응하는 수당·대가를 받는다(계속 받는 경우도 포함). -/
  payPerResult : Bool := false
  /-- [평가] 독립된 자격(자유직업)으로 용역을 공급한다. -/
  independentCapacity : Prop := False
  /-- 용역에 기계·시설 같은 물적 설비가 쓰인다. -/
  usesPhysicalFacilities : Bool := false
  /-- 단체의 종류. `none`은 판결문에 없음. -/
  orgKind : Option OrgKind := none
  /-- 주무관청의 허가·인가를 받아 설립되었거나 주무관청에 등록되었다. -/
  authorityApproved : Bool := false
  /-- 단체의 고유 목적의 대상. `none`은 판결문에 없음. -/
  purpose : Option Purpose := none
  /-- 그 단체의 고유 사업목적으로 공급한다. -/
  forOwnPurpose : Bool := false
  /-- 이익을 남기지 않고 실비로 공급한다. -/
  atCost : Bool := false
  /-- 무상으로 공급한다. -/
  freeOfCharge : Bool := false
  /-- 일시적으로 공급한다. -/
  temporarily : Bool := false
  /-- 시행규칙 별표 1 구분 12의 품목(김치·젓갈류 등)이다. -/
  brinedListItem : Bool := false
  /-- [평가] 소비자가 바로 먹을 수 있는 포장이 아니라 운반·보관만을 위한 포장이다. -/
  transportPackagingOnly : Prop := False
  /-- 그 사업자가 신용(금융)사업도 하고 있다. -/
  runsFinanceBusiness : Bool := false
  /-- [평가] 고도의 과학기술을 응용한다. -/
  highTechApplied : Prop := False
  /-- 외국 법률에 따라 세워진 기술분야 법인이다. -/
  foreignTechCorporation : Bool := false
  /-- 과학기술처장관의 승인(기술도입 승인)을 얻었다. -/
  scienceMinisterApproval : Bool := false
  /-- 무상으로 받았다고 하는 상대방이 국가·지방자치단체다. -/
  recipientIsState : Bool := false
  /-- 기부채납하면 무상사용(점용)하게 하기로 하는 협약·계약·허가조건이 있다. -/
  useRightByAgreement : Bool := false
  /-- 사용료를 기부재산 가액에 이를 때까지 면제받았다. -/
  feeWaivedUpToValue : Bool := false
  /-- 임차인의 실제 사용 용도. `none`은 판결문에 없음. -/
  actualUse : Option Use := none
  /-- 법령상 기술사·건축사 등의 자격 또는 그와 동급 이상의 자격이 인정된다. `none`은 판결문에 없음. -/
  technicalQualification : Option Bool := none
  /-- 남에게 종속되지 않고 직접 의뢰를 받아 자기 책임으로 용역을 제공하였다. -/
  orderedDirectly : Bool := false
  /-- [평가] 광고다. -/
  isAdvertisement : Prop := False
  /-- 국외에서 유상으로 구입한 물품이 수입 전에 국가·지방자치단체에 기증되었다. `none`은 판결문에 없음. -/
  boughtThenDonatedBeforeImport : Option Bool := none
  /-- 처리한 폐기물이 생활폐기물 또는 감염성폐기물이다. `none`은 판결문에 없음. -/
  domesticOrInfectiousWaste : Option Bool := none
  /-- 그 폐기물의 처리업 허가를 받았다. `none`은 판결문에 없음. -/
  wasteLicensed : Option Bool := none
  /-- 이 공급이 딸렸다고 하는 주된 재화·용역의 공급이 무엇인지. `none`은 판결문에 없음. -/
  mainActivity : Option Activity := none
  /-- 그 용역의 제공을 개시한 날(또는 그 무렵). `none`은 판결문에 없음. -/
  serviceStartDate : Option Date := none
  /-- 그 용역을 보험회사에 제공하였다. `none`은 판결문에 없음. -/
  providedToInsurer : Option Bool := none
  /-- 공급자가 근로자를 고용하였다. `none`은 판결문에 없음. -/
  employsWorkers : Option Bool := none
  /-- [평가] 개시일이 판결에 없는 그 용역의 제공이 1999. 1. 1. 전에 개시되었다. -/
  unknownStartBefore1999 : Prop := False
  /-- [평가] 개시일이 판결에 없는 그 용역의 제공이 2002. 1. 1. 이후에 개시되었다. -/
  unknownStartFrom2002 : Prop := False
  /-- [평가] 공급일이 판결에 없는 그 공급이 2006. 7. 1. 전에 있었다. -/
  unknownSupplyBeforeJuly2006 : Prop := False
  /-- [평가] 공급일이 판결에 없는 공급이 그 기준일 전이다. 말하지 않으면 정해지지 않는다. -/
  undatedBefore : Date → Prop := unknownBefore
  /-- [평가] 국가 등의 부동산임대·도소매·음식숙박·운동시설 운영 가운데 영 제38조 제3호 단서의 예외다. -/
  stateException : Prop := unknownStateException
  /-- [평가] 개시일이 판결에 없는 그 용역의 제공이 그 기준일 전에 개시되었다. -/
  undatedStartBefore : Date → Prop := unknownStartBeforeAt
  /-- 그 부동산임대 계약을 체결한 날. -/
  contractDate : Option Date := none
  /-- [평가] 체결일이 판결에 없는 그 임대 계약이 그 기준일 전에 체결되었다. -/
  undatedContractBefore : Date → Prop := unknownContractBefore
  /-- 시행령 제31조가 카페리 말고 면세에서 빼는 운송수단(항공기·고속버스·전세버스·택시·대여자동차·수중익선·
  에어쿠션선·항해시속 20노트 이상의 여객선)으로 실어 날랐다. `none`은 판결문에 없음. -/
  otherExcludedCarrier : Option Bool := none
  /-- 금융·보험업이 아닌 주된 사업에 부수하여 이 용역을 제공하였다. `some false`는 이 용역이 바로 주된 사업이다. -/
  sideOfMainBusiness : Option Bool := none
  /-- [평가] 금융·보험용역과 동일하거나 유사한 용역이다. -/
  similarToFinance : Prop := False
  /-- 다른 법령에 따라 설립된 비영리단체로서 평생교육을 주된 목적으로 하는 평생교육기관이고 주무관청의
  지도·감독을 받는다. `none`은 판결문에 없음. -/
  lifelongEducationBody : Option Bool := none
  /-- 영업인가가 취소되었다(법률이 그때 회사가 해산한다고 정한 경우). -/
  businessLicenceCancelled : Bool := false
  /-- 등록이 취소된 뒤의 시설대여를 당초 등록의 효력범위 밖으로 볼 특별한 사정이 있다. `none`은 판결문에 없음. -/
  leaseSpecialCircumstance : Option Bool := none
  /-- 그 용역의 사용료를 이용자에게서 공급하는 단체가 직접 걷는다. -/
  collectsFeesItself : Bool := false
  /-- 그 사용료 수익이 전부 공급하는 단체에 귀속된다. -/
  keepsAllRevenue : Bool := false
  /-- 식료품을 식당과 구분된 매장에서 팔고 그 매장의 계산대에서 따로 계산한다. `none`은 판결문에 없음. -/
  soldAtSeparateShop : Option Bool := none
  /-- 판 물건이 쇠고기다. -/
  isBeef : Bool := false
  /-- 이 용역이 딸렸다고 하는 주된 재화가, 상대방이 준 주요 자재를 이 공급자가 가공한 바로 그 물건이다. -/
  mainIsProcessedGoods : Bool := false
  /-- 공급자가 건설업자로서 건설자재의 전부 또는 일부를 부담하여 그 시설물을 지었다. -/
  builderWithMaterials : Bool := false

def World.base : World := {}

/-! ## 적용례의 기준일

부칙이 "용역의 제공이 개시되는 분"부터 적용하는 개정의 기준(대통령령 제15973호 부칙 제4조, 제17460호 부칙
제3조 제4항). 개시는 공급보다 늦지 않으므로, 공급일이 기준일 전이면 개시도 전이다. 반대 방향은 성립하지 않아
개시일을 모르고 공급일로도 정해지지 않으면 불투명한 평가 술어에 맡긴다. -/

/-- 제공 개시가 1999. 1. 1. 전이다. -/
def StartedBefore1999 (w : World) : Prop :=
  (∃ d, w.supplyDate = some d ∧ d < 19990101) ∨ (∃ d, w.serviceStartDate = some d ∧ d < 19990101) ∨
    (w.serviceStartDate = none ∧ w.unknownStartBefore1999)

/-- 제공 개시가 2002. 1. 1. 이후다. -/
def StartedFrom2002 (w : World) : Prop :=
  (¬ ∃ d, w.supplyDate = some d ∧ d < 20020101) ∧
    ((∃ d, w.serviceStartDate = some d ∧ 20020101 ≤ d) ∨ (w.serviceStartDate = none ∧ w.unknownStartFrom2002))

/-- 공급일이 기준일 전이다. 공급일이 없으면 평가 술어에 맡긴다. -/
def SuppliedBefore (w : World) (c : Date) : Prop :=
  (∃ d, w.supplyDate = some d ∧ d < c) ∨ (w.supplyDate = none ∧ w.undatedBefore c)

/-- 용역의 제공이 기준일 전에 개시되었다. 개시는 공급보다 늦지 않으므로 공급일이 전이면 개시도 전이다. -/
def ServiceStartedBefore (w : World) (c : Date) : Prop :=
  (∃ d, w.supplyDate = some d ∧ d < c) ∨ (∃ d, w.serviceStartDate = some d ∧ d < c) ∨
    (w.serviceStartDate = none ∧ w.undatedStartBefore c)

/-- 임대 계약이 기준일 전에 체결되었다. 체결일이 없으면 평가 술어에 맡긴다. -/
def ContractedBefore (w : World) (c : Date) : Prop :=
  (∃ d, w.contractDate = some d ∧ d < c) ∨ (w.contractDate = none ∧ w.undatedContractBefore c)

/-! ## 법 제12조 제1항 제6호: 여객운송용역 -/

/-- [법리 carFerry: 2001두10011] 시행령 제31조의 '자동차운송겸용여객선': 차량 탑재구역이 구분되어 승객 출입이
제한되고 원거리를 운항하는 카페리선 형태. -/
def CarFerry (w : World) : Prop :=
  w.carriesVehicles = true ∧ w.vehicleDeckRestricted = some true ∧ w.longDistance = some true

/-- 법 제12조 제1항 제6호: 여객운송용역. 시행령 제31조가 빼는 운송수단은 카페리(`CarFerry`)와 그 밖의 것
(`otherExcludedCarrier`)이다. 고속철도는 대통령령 제18175호(2004. 1. 1. 시행, 부칙 제2조: 시행 후 공급분)부터 과세다. -/
def TransportExempt (w : World) : Prop :=
  (w.activity = .passengerTransport ∧ ¬ CarFerry w ∧ w.otherExcludedCarrier ≠ some true) ∨
    (w.activity = .highSpeedRail ∧ SuppliedBefore w 20040101)

/-! ## 법 제12조 제1항 제10호: 금융·보험용역 -/

/-- 시행령 제33조 제1항. [법리 coreInsurance: 98두1192, coreBank: 2002두10384] 면세 금융·보험업은 본질적 요소가 있는
본래의 업무를 말한다. 조사 같은 관련 업무, 남의 복권 발행의 대행은 들지 않는다. 다만 대통령령 제17460호(2002. 1. 1. 이후 제공이 개시되는 분)부터 보험회사에 제공하는 보험조사·보고용역은
보험업에 든다. 같은 개정의 손해사정·보험계리용역은 옮기지 않았다. -/
def CoreFinance (w : World) : Prop :=
  w.activity = .insuranceUnderwriting ∨ w.activity = .coreBanking ∨
    w.activity = .housingFundLotteryIssue ∨ -- [법리 housingLotteryFinance: 2003두13632] 스스로 주체가 된 주택복권 발행
    (w.activity = .insuranceInvestigation ∧ w.providedToInsurer = some true ∧
      StartedFrom2002 w)

/-- 시행령 제33조 제2항: 금융·보험업이 아닌 사업을 하는 자가 주된 사업에 부수하여 금융·보험용역과 동일 또는
유사한 용역을 제공하는 경우. 그 용역이 바로 주된 사업이면 들지 않는다. -/
def SideFinance (w : World) : Prop := w.sideOfMainBusiness = some true ∧ w.similarToFinance

/-! ## 법 제12조 제1항 제15호: 도서관 등 입장 -/

/-- 법 제12조 제1항 제15호: 도서관 등에의 입장이어야 한다. 시설 종류 요건은 `rules_notes.md` 참조. -/
def AdmissionService (w : World) : Prop := w.activity = .admission

/-! ## 법 제12조 제3항(2013. 7. 1.부터 제14조·제26조 제2항): 부수 재화·용역 -/

/-- [법리 incidentalOwnMain: 2000두7131] 주된 면세 재화·용역을 공급하는 사업자 자신의 거래에 한한다.
시행령 제3조의 통상 부수·우발적 부수·부산물과 법 제12조 제3항의 필수적 부수를 함께 적는다. -/
def Incidental (w : World) : Prop :=
  w.suppliesMain = true ∧ (w.necessarilyIncidental ∨ w.customarilyIncidental ∨ w.byproductOfMain)

/-! ## 법 제12조 제1항 제8호: 복권 -/

/-- 법 제12조 제1항 제8호의 '복권': 복권이라는 재화의 공급. 발행·판매의 대행은 용역이라 들지 않는다. -/
def LotterySupply (w : World) : Prop := w.activity = .lotterySale ∨ w.activity = .housingFundLotteryIssue

/-! ## 법 제12조 제1항 제13호: 인적용역 (시행령 제35조)

제1호 (타)목(일의 성과에 따라 일시적으로 수당을 받는 용역)은 1990. 12. 31. 삭제되었다.
판결문에 공급일이 없는 사건이 많아, 공급일이 1991년 이후로 알려진 경우만 뺀다.
[법리 82누312] (타)목은 기계시설 등 물적용역과 관계없는 순수한 노동용역이다.
[법리] '일시적'은 한 가지 일의 성과에 대응한 일회적 대가라는 뜻이고 계속 받아도 된다. -/

/-- 시행령 제35조 제1호 (타)목(1990. 12. 31. 삭제). [법리 pureLabor: 82누312] 기계시설 등 물적용역과 관계없는
순수한 노동용역이어야 한다. -/
def OccasionalService (w : World) : Prop :=
  w.supplierForm = some .individual ∧ w.independentCapacity ∧ w.payPerResult = true ∧
    w.usesPhysicalFacilities = false ∧ ¬ (∃ d, w.supplyDate = some d ∧ 19910101 ≤ d)

/-- 대통령령 제17460호가 다시 넣은 시행령 제35조 제1호 (타)목(2004년부터 (파)목): 개인이 물적시설 없이
근로자를 고용하지 아니하고 독립적으로 일의 성과에 따라 수당 또는 이와 유사한 성질의 대가를 받는 용역.
2002. 1. 1. 이후 제공이 개시되는 분(부칙 제3조 제4항). -/
def PerformancePayService (w : World) : Prop :=
  w.supplierForm = some .individual ∧ w.independentCapacity ∧ w.usesPhysicalFacilities = false ∧
    w.employsWorkers = some false ∧ w.payPerResult = true ∧ StartedFrom2002 w

/-- 법 제12조 제1항 제13호. 시행령 제35조 제1호(개인이 독립된 자격으로 공급하고 대가를 받는 경우)와 제2호(법인 등도
가능) 가운데 옮긴 것. (아)목의 저작권 사용료는 제1호라서, 공급하고 대가를 받는 자가 법인이면 들지 않는다. -/
def PersonalService (w : World) : Prop :=
  (w.supplierForm = some .individual ∧ w.activity = .copyrightRoyalty) ∨
  w.activity = .academicResearch ∨
  OccasionalService w ∨
  PerformancePayService w

/-! ## 법 제12조 제1항 제4호: 의료보건용역 -/

/-- [법리] 의료인이 제공하는 모든 용역이 아니라 의료행위만이다. -/
def MedicalAct (w : World) : Prop := w.treatsOrPrevents ∨ w.hazardousWithoutExpert

/-- [법리 qualifiedSubject: 2011두5834, 2026두30111] 자격자(개설자 포함)가 공급의 주체여야 한다. 자격 없는 사람이
개설한 곳에서 자격자를 고용해 제공한 것은 아니다. [법리 jointOpening: 2011두5834] 자격자와 공동으로 개설했어도 같다. -/
def QualifiedSupplier (w : World) : Prop := w.medicalSupplier = some true ∧ w.unqualifiedOpener = false

/-- 시행령 제29조 제1호(의료행위)·제2호(안마사 등). 미용 목적 성형수술은 대통령령 제22578호(부칙 제1조 단서·제4조:
2011. 7. 1. 이후 제공이 개시되는 분부터)로 빠졌다. -/
def MedicalExempt (w : World) : Prop :=
  QualifiedSupplier w ∧ (MedicalAct w ∨ w.activity = .massage) ∧
    (w.activity = .cosmeticSurgery → ServiceStartedBefore w 20110701)

/-- 시행령 제29조의 장의업자가 제공하는 장의용역. -/
def FuneralExempt (w : World) : Prop := w.activity = .funeral

/-- 시행령 제29조 제11호: 생활폐기물·감염성폐기물 처리업 허가를 받은 사업자의 처리용역.
같은 호의 재활용용역(2006. 2. 9. 추가)은 옮기지 않았다. -/
def WasteExempt (w : World) : Prop :=
  w.activity = .wasteTreatment ∧ w.domesticOrInfectiousWaste = some true ∧ w.wasteLicensed = some true

/-! ## 법 제12조 제1항 제5호: 교육용역 (시행령 제30조) -/

/-- 시행령 제30조. [법리 facilityApproval: 2007두23255, 2016두57472] '그 밖의 비영리단체'도 원칙적으로 교육시설관련법의
허가·인가 등을 받은 곳이어야 한다. 예외로, 다른 법령에 따라 설립됐어도 평생교육을 주된 목적으로 하고 주무관청의
지도·감독을 받는 평생교육기관은 든다(2016두57472). 청소년수련시설은 옮기지 않았다.
대통령령 제22578호: 무도학원(제30조 제1호)은 2011. 7. 1., 자동차운전학원(제2호)은 2012. 7. 1.부터 빠졌다
(부칙 제1조 단서). 둘 다 그날 이후 제공이 개시되는 분부터다(부칙 제4조). -/
def EducationExempt (w : World) : Prop :=
  (w.activity = .teaching ∧ (w.facilityLawApproval = some true ∨ w.lifelongEducationBody = some true)) ∨
    (w.facilityLawApproval = some true ∧
      ((w.activity = .danceSchool ∧ ServiceStartedBefore w 20110701) ∨
       (w.activity = .drivingSchool ∧ ServiceStartedBefore w 20120701)))

/-! ## 시행령 제33조 제1항 제11호: 여신전문금융업 -/

/-- [법리 liquidationScope: 2007두15926] 영업인가가 취소되어 해산한 회사가 취소 전에 체결된 계약을 이행하는 것은
현존사무의 종결(상법 제254조 제1항 제1호)이라서 청산의 목적 범위(상법 제245조) 안이다.
그 밖의 경우는 평가(`withinLiquidationPurpose`)에 맡긴다. -/
def WithinLiquidation (w : World) : Prop :=
  (w.businessLicenceCancelled = true ∧ w.contractBeforeCancellation = true) ∨ w.withinLiquidationPurpose

/-- [법리 leaseAfterRevocation: 2007두15926] 등록이 취소된 뒤에도, 취소 전 계약을 청산의 목적 범위에서 이행하는 것은
특별한 사정이 없는 한 당초 등록의 효력범위 안이다. -/
def LeaseFinance (w : World) : Prop :=
  w.activity = .facilityLeasing ∧ w.creditRegistered = true ∧
    (w.registrationCancelled = true → w.contractBeforeCancellation = true ∧ WithinLiquidation w ∧
      w.leaseSpecialCircumstance ≠ some true)

/-! ## 법 제12조 제1항 제17호·제18호: 국가 등이 공급하는 재화·용역 -/

/-- [법리 ownAccountByRevenue: 2010두3527] 시설의 관리를 위탁받은 단체가 사용료를 직접 걷고 그 수익이 전부 그 단체에
귀속되면, 그 단체가 자기 명의와 계산으로 공급하는 것이다. -/
def OwnNameAndAccount (w : World) : Prop := w.collectsFeesItself = true ∧ w.keepsAllRevenue = true

/-- 법 제12조 제1항 제17호. [법리 stateNameAccount: 2010두3527, 2015두48754] 국가 등이 공급주체가 되어 그 명의와 계산으로
공급하는 것이다. [법리 entrustmentIsLease: 2015두48754] 시설을 위탁해 수탁 단체가 자기 계산으로 운영하면 그 단체에
부동산임대를 한 것이고, 국가 등의 부동산임대업은 시행령 제38조 제3호가 면세에서 뺀다. 그 밖의 제외 업종은 옮기지 않았다. -/
def GovernmentSupply (w : World) : Prop :=
  w.account = some .state ∧ ¬ OwnNameAndAccount w ∧
    ¬ (w.facilityEntrusted = true ∧ w.operatorOwnAccount = true) ∧
    -- 영 제38조의 제외 업종: 제18175호(고속철도 2004. 1. 1., 방문접수 소포 2005. 1. 1.), 제19330호(제3호 2007. 1. 1.)
    -- 제4호(제22932호 부칙 제1조 단서·제2조): 2011. 7. 1. 이후 제공이 개시되는 의료보건용역
    (w.activity = .cosmeticSurgery ∨ w.activity = .taxableAnimalCare → ServiceStartedBefore w 20110701) ∧
    (w.activity = .highSpeedRail → SuppliedBefore w 20040101) ∧
    (w.activity = .parcelPickup → SuppliedBefore w 20050101) ∧
    (w.activity = .goodsSale ∨ w.activity = .roomRental ∨
      w.activity = .foodSaleWithDining ∨ w.activity = .sportsFacilityOperation →
        SuppliedBefore w 20070101 ∨ w.stateException) ∧
    -- 부동산임대는 2007. 1. 1. 이후 계약을 체결하는 분부터(제19330호 부칙 제2조 단서, 제19892호로 개정)
    (w.activity = .buildingLease →
      SuppliedBefore w 20070101 ∨ ContractedBefore w 20070101 ∨ w.stateException)

/-! ## 조세특례제한법 제106조 제1항 제6호: 정부업무대행단체 -/

/-- 조세특례제한법 시행령 제106조 제8항 단서 제7호(대통령령 제19329호): 주차장운영업은 2006. 7. 1.부터 제외
(같은 영 부칙 제1조 단서). 고유목적사업 요건과 다른 제외 업종은 옮기지 않았다.
주차장운영업은 공급일을 모르면 `unknownSupplyBeforeJuly2006`에 달려 어느 쪽도 증명되지 않는다. -/
def AgentBodyExempt (w : World) : Prop :=
  w.govAgentBody = true ∧ (w.activity = .parkingOperation →
    (∃ d, w.supplyDate = some d ∧ d < 20060701) ∨ (w.supplyDate = none ∧ w.unknownSupplyBeforeJuly2006))

/-! ## 법 제12조 제1항 제1호: 미가공식료품과 비식용 국산 농·축·수·임산물 (시행령 제28조) -/

/-- 가공되지 않았거나 시행령이 예로 든 1차 가공이거나, 본래의 성질이 변하지 않는 1차 가공이다. -/
def PrimaryOnly (w : World) : Prop :=
  w.processing = some .unprocessed ∨ w.processing = some .threshingOrMilling ∨
    w.processing = some .butchering ∨ w.processing = some .drying ∨ w.processing = some .freezing ∨
    w.processing = some .salting ∨ w.natureUnchanged

/-- 시행규칙 별표 1의 미가공식료품분류표에 있는 품목. 쇠고기는 수육류의 하나로 올라 있다(2012두28636 s10이 옮겨 적음). -/
def ListedFood (w : World) : Prop := w.listedFood = some true ∨ w.isBeef = true

/-- 식료품이라는 재화의 공급(또는 수입). 음식점업(영 제2조 제1항·제3항, 한국표준산업분류: 접객시설을 갖추고 조리된
음식을 제공)은 용역이다. [법리 separateFoodShop: 2012두28636] 접객시설을 함께 운영해도, 식당과 구분된 매장에서 팔아
그 매장에서 계산을 마쳤고 식당에서 조리해 주지도 않았으면 식료품의 공급이다. 식당 안에서 날고기를 내어 손님이
굽게 하는 보통의 음식점은 여기에 들지 않는다. -/
def FoodGoodsSupply (w : World) : Prop :=
  w.activity = .goodsSale ∨ w.activity = .goodsImport ∨
    (w.activity = .foodSaleWithDining ∧ w.cookedBySupplier = some false ∧ w.soldAtSeparateShop = some true)

/-- 법 제12조 제1항 제1호·제2항 제1호, 시행령 제28조. 재화의 공급·수입만이다. 상대방의 주요 자재를 받아 가공만 해
주는 것은 시행령 제18조 제2항에 따라 용역의 공급이라 들지 않는다. -/
def FoodExempt (w : World) : Prop :=
  FoodGoodsSupply w ∧
    ((w.edible = some true ∧ ListedFood w ∧ PrimaryOnly w) ∨
      (w.edible = some false ∧ w.domestic = some true ∧ (w.processing = some .unprocessed ∨ w.natureUnchanged)))

/-! ## 법 제12조 제1항 제7호: 도서 -/

/-- 법 제12조 제1항 제7호의 '도서'. [법리 publishing: 83누172] 도서를 인쇄·제책해 판매하는 출판은 도서라는 재화의
공급이다(인쇄만 해 주는 용역은 아니다). -/
def BookExempt (w : World) : Prop := w.activity = .bookPublishing

/-! ## 법 제12조 제1항 제16호: 공익단체 (시행령 제37조) -/

/-- 시행령 제37조 제1호. [법리 publicPurpose: 95누14428, 98두9301] 공익 목적 단체는 사회 일반의 복리 증진을 고유의 직접
목적으로 하는 단체다. [법리 approvedIsRegistered: 96누17769] 주무관청의 허가·인가로 설립된 단체도 '주무관청에
등록된' 단체로 본다. 일시적 공급이거나 실비 또는 무상 공급이면 된다. -/
def PublicOrgExempt (w : World) : Prop :=
  w.authorityApproved = true ∧ w.purpose = some .generalPublic ∧ w.forOwnPurpose = true ∧
    (w.temporarily = true ∨ w.atCost = true ∨ w.freeOfCharge = true)

/-! ## 구 시행령 제38조: 정부업무를 대행하는 단체(열거) -/

/-- 구 시행령 제38조 제5호: 열거된 단체 가운데 이 영역의 판결에서 다툰 것만 옮겼다.
대통령령 제9233호 부칙 ①②: 1979. 1. 1. 이후 거래분부터 목록에 인삼경작조합이 들었다.
대통령령 제12568호 부칙 ①②: 1989. 1. 1. 이후 공급분부터 목록에 인삼경작조합이 없다. -/
def ListedGovAgent (w : World) : Prop :=
  w.orgKind = some .ginsengGrowersCoop ∧ ¬ SuppliedBefore w 19790101 ∧ SuppliedBefore w 19890101

/-! ## 법 제12조 제1항 제8호: 공중전화 -/

/-- [법리 phoneCallOnly: 83누616] 체신부가 이용자에게 직접 공급하는 사용(통화)용역만이다. -/
def PublicPhoneExempt (w : World) : Prop := w.activity = .publicPhoneCall

/-! ## 별표 1 구분 12: 김치·젓갈류 등 -/

/-- 관입·병입 등으로 포장한 것은 제외한다. [법리 84누478] 제외되는 것은 소비자가 바로 먹을 수 있게 한 포장이다. -/
def BrinedFoodExempt (w : World) : Prop :=
  w.activity = .goodsSale ∧ w.brinedListItem = true ∧ w.transportPackagingOnly

/-! ## 시행령 제33조 제2항과 제1항: 금전 대여의 이자 -/

/-- [법리 quasiLoanFinance: 86누707] 외상 판매대금을 대여금으로 바꾸기로 한 준소비대차(민법 제605조)는 소비대차이므로, 금융업(시행령 제33조 제1항)을 하는 자가 받는 그 이자는 대출의 대가다. -/
def QuasiLoanInterestExempt (w : World) : Prop :=
  w.activity = .quasiLoanInterest ∧ w.runsFinanceBusiness = true

/-! ## 시행령 제35조 제2호 (다)목: 기술용역 -/

/-- 구 기술용역육성법의 기술용역(고도의 과학기술을 응용한 검사 등)만 옮겼다. 공급자가 외국법인이어도 된다.

제2호 (다)목과 제1호 (다)목의 설계·기술용역은 대통령령 제15973호로 삭제되었다. 같은 영 부칙 제4조에 따라
1999. 1. 1. 이후 제공이 개시되는 분부터 과세다. 아래 네 규칙은 개시(`StartedBefore1999`)가 그 전인 것이 알려진
경우만 담는다. -/
def TechServiceExempt (w : World) : Prop :=
  w.activity = .facilityInspection ∧ w.highTechApplied ∧ StartedBefore1999 w

/-! ## 시행령 제35조 제2호 (다)목: 외국 기술사업자 -/

/-- 시행령 제35조 제2호 (다)목. [법리 foreignTechIncluded: 89누4123] 과학기술처장관의 승인을 얻은 외국단체도 기술사업 또는 유사한 업을 영위하는 자다. 제35조 본문에 따라
과세사업에 부수되지 않아야 한다[법리 98두2713]. -/
def ForeignTechExempt (w : World) : Prop :=
  w.activity = .technicalService ∧ w.foreignTechCorporation = true ∧ w.scienceMinisterApproval = true ∧
    ¬ Incidental w ∧ StartedBefore1999 w

/-! ## 법 제12조 제1항 제18호: 국가 등에 무상으로 공급하는 재화·용역 -/

/-- [법리 returnBenefit: 89누7863, 90누2017] 시설을 지어 바치면서 그 시설의 무상사용권을 받기로 하거나 기부가액(공사비)에
이를 때까지 사용료를 면제받기로 하면 둘은 경제적 대가관계에 있어, 국가 등에 대한 무상 공급이 아니다. -/
def ReturnBenefit (w : World) : Prop := w.useRightByAgreement = true ∨ w.feeWaivedUpToValue = true

/-- 법 제12조 제1항 제18호는 국가 등에 무상으로 하는 국내 공급의 면세다. 대가를 받는 납품·위탁수수료는 상대방이 국가여도 들지 않는다.
수입은 법 제12조 제2항이 따로 정하므로 뺀다(`DonatedImportExempt`). -/
def GratisToStateExempt (w : World) : Prop :=
  w.activity ≠ .goodsImport ∧ w.recipientIsState = true ∧ ¬ ReturnBenefit w ∧ w.freeOfCharge = true

/-- 부가가치세가 부과되는 건설용역의 공급: 건설업자가 건설자재의 전부 또는 일부를 부담해 지어 준 것은 용역의
공급이고(시행령 제18조 제1항), 대가를 받지 않는 용역만 용역의 공급이 아니다(법 제7조 제3항). 시설이 법률에 따라
국가 등에 원시적으로 귀속되어도 같다(89누3496). 면세 사유가 없다는 것까지 말하지는 않는다. -/
def PaidConstruction (w : World) : Prop :=
  w.activity = .facilityDonation ∧ w.builderWithMaterials = true ∧ ReturnBenefit w

/-! ## 법 제12조 제1항: 토지의 공급 -/

/-- 법 제12조 제1항 제12호의 '토지': 토지라는 재화의 공급. [법리 facilityNotLand: 90누7272] 시설을 지어 바치는 것은 건설업자가 아닌 자가
도급을 주어 했어도 용역의 공급이라 토지의 공급이 아니다. -/
def LandExempt (w : World) : Prop := w.activity = .landSupply

/-! ## 법 제12조 제1항: 주택 임대 (시행령 제34조) -/

/-- 시행령 제34조. [법리 actualUse: 91누12707] 임차인이 실제로 상시주거용으로 쓰는지로 판단한다. 부수토지 면적 한도는 옮기지 않았다. -/
def HousingExempt (w : World) : Prop := w.activity = .buildingLease ∧ w.actualUse = some .residence

/-! ## 시행령 제35조 제1호 (다)목·제2호 (다)목: 설계·기술용역 -/

/-- 개인이 독립된 자격으로 하는 설계·기술용역. 자격을 요구하지 않는다[법리 95누9877, 95누17793].
기술용역은 고도의 과학기술을 응용한 것이어야 한다[법리 98두2119]. 겸영 사업자의 부수 용역 판단은
옮기지 못해, 주된 재화·용역을 함께 공급하지 않는 경우만 담는다. -/
def IndividualTechService (w : World) : Prop :=
  w.supplierForm = some .individual ∧ w.orderedDirectly = true ∧ w.suppliesMain = false ∧
    (w.activity = .engineeringDesign ∨ (w.activity = .technicalService ∧ w.highTechApplied)) ∧
    StartedBefore1999 w

/-- 시행령 제35조 제2호 (다)목: 기술사업·설계제도사업 등. [법리 designQualification: 95누7376, 98두2119] 기술사·건축사 또는 동급 이상의 자격이 있어야 하고,
[법리 98두2713] 과세사업에 부수되지 않아야 한다. -/
def QualifiedTechBusiness (w : World) : Prop :=
  (w.activity = .engineeringDesign ∨ w.activity = .technicalService) ∧
    w.technicalQualification = some true ∧ ¬ Incidental w ∧ StartedBefore1999 w

/-! ## 법 제12조 제1항 제7호: 방송 (광고 제외) -/

def BroadcastExempt (w : World) : Prop := w.activity = .broadcasting ∧ ¬ w.isAdvertisement

/-! ## 법 제12조 제2항 제5호: 외국으로부터 국가 등에 기증되는 재화의 수입 -/

/-- 법 제12조 제2항 제5호. [법리 donationFromAbroad: 98두10158] 국외에서 유상으로 구입해 들여온 물품을 수입 전에 기증한 것은 외국으로부터의 기증이 아니다. -/
def DonatedImportExempt (w : World) : Prop :=
  w.activity = .goodsImport ∧ w.recipientIsState = true ∧ w.boughtThenDonatedBeforeImport = some false

/-! ## 면세 -/

/-- 제1항 각 호 가운데 옮긴 것. -/
def MainExempt (w : World) : Prop := SideFinance w ∨ DonatedImportExempt w ∨ BroadcastExempt w ∨ QualifiedTechBusiness w ∨ IndividualTechService w ∨ HousingExempt w ∨ LandExempt w ∨ GratisToStateExempt w ∨ ForeignTechExempt w ∨ TechServiceExempt w ∨ QuasiLoanInterestExempt w ∨ BrinedFoodExempt w ∨ PublicPhoneExempt w ∨ ListedGovAgent w ∨ PublicOrgExempt w ∨ BookExempt w ∨ FoodExempt w ∨ FuneralExempt w ∨ AgentBodyExempt w ∨ GovernmentSupply w ∨ LeaseFinance w ∨ EducationExempt w ∨ MedicalExempt w ∨ PersonalService w ∨ LotterySupply w ∨ TransportExempt w ∨ CoreFinance w ∨ WasteExempt w

/-- 법 제12조 제3항: 부수 재화·용역으로서의 면세. 면세 여부는 이 공급이 아니라 주된 공급(`mainActivity`)을 본다.
부수성 규정은 공급에 관한 것이라 재화의 수입은 뺀다. 상대방의 주요 자재를 받아 가공만 해 준 물건은 그 상대방에게
재화로 공급한 것이 아니므로(시행령 제18조 제2항), 그 물건의 공급을 주된 공급으로 삼을 수 없다. -/
def IncidentalExempt (w : World) : Prop :=
  w.activity ≠ .goodsImport ∧ Incidental w ∧
    ¬ (w.activity = .materialsProcessing ∧ w.mainIsProcessedGoods = true) ∧ ∃ a, w.mainActivity = some a ∧ MainExempt { w with activity := a }

def Exempt (w : World) : Prop := MainExempt w ∨ IncidentalExempt w

end VJK.VAT.Exempt

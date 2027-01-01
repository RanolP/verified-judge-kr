import VerifiedJudgeKr.Basic

/-!
# 취득세 납세의무의 성립 (구 지방세법 제105조·제110조, 현행 제7조·제9조, 시행령의 취득시기) — 명제 규칙

조문 원문은 싣지 않는다. 참조는 `docs/acq7/rules.json`, 연혁은 `docs/acq7/versions.md`,
설계 이유는 `docs/acq7/rules_notes.md`에 있다.

* 원자 사실(`World`의 값·명제 필드): 판결문의 인정사실이 직접 말하는 것.
* 평가적 원시 술어(`rules.json`의 `evaluative`): 판례 파일에서 `Assessments`에만 쓴다.
* 법령 규칙(이 파일의 `def`): 판례 법리에서 온 요건은 `[법리]`와 출처를 적는다.

`Liable w`는 다툼이 된 **그 과세대상 행위**(`subject`, `cause`)로 원고에게 취득세 납세의무가 성립하는가이다.
가산세, 세액, 제척기간은 다루지 않는다. 사람 검토 전이다.
-/

namespace VJK.LocalTax.Acquisition

/-- 처분이 과세대상으로 삼은 것. -/
inductive Subject
  /-- 부동산·차량·기계장비·회원권 등 물건 자체의 취득 -/
  | property
  /-- 건축(신축)에 따른 원시취득 -/
  | newBuilding
  /-- 도시재개발 분양 대상 아파트 -/
  | redevelopment
  /-- 과점주주의 간주취득 -/
  | shares
  /-- 지목변경 등에 따른 간주취득 -/
  | landCategory
  /-- 신탁 위탁자 지위의 이전 -/
  | trustorChange

/-- 물건 취득의 원인(등기원인 또는 약정의 형태). -/
inductive Cause
  /-- 매매·교환·경매 등 유상승계 -/
  | sale
  /-- 증여 등 무상승계 -/
  | gift
  /-- 상속 -/
  | inheritance
  /-- 점유취득시효 -/
  | prescription
  /-- 대물변제 (이혼 위자료 명목의 이전 포함) -/
  | paymentInKind
  /-- 채권 담보(가등기·양도담보) -/
  | security
  /-- 양도담보 해제·변제에 따른 환원 -/
  | securityReturn
  /-- 명의신탁 약정에 따라 수탁자가 받은 등기 -/
  | nomineeReceipt
  /-- 명의신탁 해지 -/
  | nomineeRecovery
  /-- 「민법」 제839조의2 이혼 재산분할 -/
  | propertyDivision
  /-- 공유물 분할 -/
  | partition
  /-- 「신탁법」에 따른 신탁(신탁등기 병행) -/
  | statutoryTrust
  /-- 매매계약을 해제(합의해제 포함)하고 원상회복하기로 하여 매도인이 소유권을 되돌려받음(등기의 방식은 묻지 않는다) -/
  | rescissionRestore
  /-- 신탁 수익권의 승계(위탁자 사망 등) -/
  | beneficiary
  /-- 연부 취득 -/
  | installment
  /-- 토지구획정리사업 시행자로부터 체비지를 양수함(공사대금에 갈음해 넘겨받은 것을 포함한다) -/
  | replotLand
  /-- 차량의 수입 -/
  | vehicleImport

/-- 취득 뒤에 생긴 일. -/
inductive PostEvent
  /-- 합의해제: 계약을 없던 것으로 하고 취득한 것을 포기하거나 되돌려주기로 한 약정 -/
  | agreedRescission
  /-- 해제조건의 성취 또는 해제권의 행사 -/
  | conditionOrRight
  /-- 계약에서 정한 조건의 사후 성취에 따른 대금 감액 -/
  | priceCut
  /-- 취득한 물건의 멸실 -/
  | loss

/-- 취득 시기를 조문·판례가 따로 정한 취득 유형. 판결문이 적은 취득 경위에서 옮긴다. -/
inductive TimingKind
  /-- 발기설립되는 회사가 발기인의 현물출자로 받는 부동산 -/
  | promoterContribution
  /-- 「도시 및 주거환경정비법」의 정비사업으로 용도폐지되어 사업시행자가 무상으로 양도받는 정비기반시설 -/
  | renewalFacility
  /-- 점유취득시효 -/
  | prescription
  /-- 토지구획정리사업 시행자로부터 양수한 체비지 -/
  | replotLand

/-- 주식 소유자로 합산할지가 문제된 사람과 그 주주의 관계(구 시행령 제6조). -/
inductive HolderTie
  /-- 제1호~제8호의 친족 -/
  | kin
  /-- 그 주주의 사용인 그 밖의 고용관계(제9호) -/
  | employeeOfHolder
  /-- 그 주주의 재산으로 생계를 유지하거나 생계를 함께 함(제10호) -/
  | livelihood
  /-- 제11호~제13호의 출자·지배 관계 -/
  | control
  /-- 주식 발행회사의 직원이다(그 주주의 사용인인지는 뜻하지 않는다) -/
  | employeeOfIssuer

/-- 신탁 수익권의 내용. -/
inductive BenefitKind
  /-- 수탁자에게 신탁 부동산의 소유권이전을 청구할 수 있다 -/
  | conveyance
  /-- 신탁 부동산의 처분대금 등 금전의 지급을 청구할 수 있다 -/
  | money

/-- 취득자(원고)가 누구인가. -/
inductive AcquirerKind
  /-- 국가·도·시·군·지방자치단체조합·외국정부 -/
  | state
  /-- 시설대여회사 -/
  | leasingCompany

/-- 취득한 물건의 종류(중과기준세율 특례를 가를 만큼만). -/
inductive AssetKind
  | house
  /-- 레저시설 등 시행령 제5조의 시설 -/
  | facility
  /-- 지목이 묘지인 토지 -/
  | cemetery
  /-- 임시건축물 -/
  | temporaryBuilding
  /-- 선박·차량·기계장비 -/
  | vehicleOrMachine

/-- 계약의 효력이 없다고 다툰 까닭이 된 사실. -/
inductive DefectFact
  /-- 농지를 넘겨받기로 한 사람이 농지취득자격증명을 발급받지 못했다 -/
  | noFarmCertificate

/-- 고급오락장을 설치한 사람. -/
inductive Installer
  | acquirer
  /-- 취득자에게서 사용승낙을 받은 제3자 -/
  | thirdWithConsent
  /-- 취득자의 의사에 기하지 않은 제3자(불법점유자 등) -/
  | thirdWithoutConsent

/-- 조합의 종류. -/
inductive UnionKind
  /-- 주택건설촉진법 제44조(주택법 제32조)의 주택조합, 도시정비법의 주택재건축조합 -/
  | housing
  /-- 중소기업협동조합법의 협동조합 -/
  | smallBusinessCoop

/-- 주택조합 등이 비조합원용 토지를 얻은 방법. -/
inductive UnionSource
  /-- 조합원에게서 그 토지를 신탁받았다(신탁등기 병행) -/
  | trustedLand
  /-- 조합원에게서 신탁받은 금전으로 제3자에게서 매수해 조합 명의로 등기했다 -/
  | boughtWithTrustedMoney

/-- 토지거래허가구역 안 토지 매매계약의 상태. -/
inductive PermitState
  /-- 허가가 필요 없는 토지다 -/
  | notNeeded
  /-- 허가받을 것을 전제로 계약해 대금을 지급했고, 그 뒤에 허가를 받았거나 허가구역에서 해제되었다 -/
  | laterCured
  /-- 허가도 해제도 없다 -/
  | pending

/-- 차량을 취득한 목적. -/
inductive VehicleUse
  /-- 제조회사가 팔려고 제조했다 -/
  | madeForSale
  /-- 판매회사가 되팔려고, 또는 실수요자에게 공급하려고 취득했다 -/
  | resale
  /-- 판매가 아닌 자기 용도(시험·연구·운행 등) -/
  | ownUse

structure World where
  subject : Subject
  cause : Cause
  /-- 다툼이 된 취득(성립)일 -/
  date : Date
  -- 물건 취득
  /-- 원고 명의로 소유권이전·보존 등기(등록)를 마쳤다 -/
  registeredOwn : Prop
  /-- 상속 개시 때 그 물건이 피상속인의 것이었다(소유하거나 사실상 취득). 등기 명의만 있고 그 등기가 무효면(부동산실명법
  제4조의 명의신탁 등) 아니다(평가) -/
  decedentOwned : Prop
  /-- 매매·증여계약의 매수인·수증자가 원고로 되어 있다(원고 이름으로 계약했다). 다른 사람과의 내부 약정이나 돈을 낸 사람은 뜻하지 않는다 -/
  buyerParty : Prop
  /-- 그 매수인 명의로 매매대금(연부금)이 전부 지급되었다(실제로 누구의 돈인지는 뜻하지 않는다) -/
  paidInFull : Prop
  /-- 거래 관념상 대금의 거의 전부를 지급했다고 볼 만하다(평가) -/
  almostAllPaid : Prop
  /-- 매수인인 원고가 다툼이 된 행위(등기 등) 전에 그 물건의 매매대금을 모두 지급했다 -/
  paidEarlier : Prop
  /-- 원고가 다툼이 된 시점 전에 이미 같은 물건을 사서 자기 명의로 소유권이전등기를 마쳤다. 그 뒤 남에게 넘어갔다가 되찾은 경우
  (양도담보의 환원, 경락인에게서 다시 산 것)는 들지 않는다. 그것은 새 취득이다(87누581, 90누5016) -/
  registeredEarlier : Prop
  /-- 원고에게 판(넘긴) 사람이 그 물건의 소유자가 아니면서 소유자인 것처럼 꾸며 등기를 넘겼다 -/
  sellerNoTitle : Prop
  /-- 계약이 무효이거나 취소되었다(평가) -/
  contractVoid : Prop
  /-- 원고는 시설대여를 받은 이용자이고, 편의상 원고(이용자) 명의로 등기·등록했다(원고가 시설대여회사인 경우가 아니다) -/
  leaseConvenienceName : Prop
  /-- 등기 없이 취득일부터 법정 기간 안에 해제된 사실이 법정 서류로 입증된다 -/
  timelyRescissionProven : Prop
  /-- 양수한 체비지를 인도받았거나 체비지대장에 등재되었다([법리] 2003두7453) -/
  replotLandDelivered : Prop
  /-- 점유취득시효가 완성되었다 -/
  prescriptionDone : Prop
  /-- 연부금을 지급했다 -/
  installmentPaid : Prop
  -- 건축·재개발
  /-- 원고가 건축(건조)해 원시취득했다 -/
  builder : Prop
  /-- 사용승인·임시사용승인 또는 사실상 사용 -/
  usable : Prop
  /-- 법률에 따라 시설이 준공과 동시에 국가·지방자치단체에 직접 귀속된다 -/
  vestsInState : Prop
  /-- 분양처분 고시가 있었다 -/
  allotmentNotified : Prop
  -- 과점주주
  /-- 원고(과점주주 집단 구성원)가 주식을 취득했다 -/
  sharesAcquired : Prop
  /-- 기존 주주로부터 취득했다(증자 신주 인수가 아니다) -/
  fromShareholder : Prop
  /-- 법인 설립 시 발행 주식의 취득이다 -/
  atIncorporation : Prop
  /-- 실질주주가 명의를 회복한 것에 불과하다(평가) -/
  nameRecoveryOnly : Prop
  /-- 주주권을 실질적으로 행사할 수 있는 지위에 있다(평가) -/
  canExercise : Prop
  /-- 과점주주 집단 지분율(0.01% 단위). 취득 전과 후 -/
  ratioBefore : Nat
  ratioAfter : Nat
  /-- 취득 당시 시행령 제78조가 비교 기준으로 정한 집단의 이전 지분율(0.01% 단위). 1999년까지의 문언은 과점주주가 된 당시의
  비율, 그 뒤의 문언은 이전 5년 안(2016년부터는 기간 제한 없음)의 최고 비율이다. 명의신탁한 주식도 실질 주주의 것으로 센다([법리 real_shares]) -/
  priorMax : Nat
  /-- 간주취득 대상인 법인 부동산등이 있다(수탁자 명의 신탁재산은 따로) -/
  corpHasProperty : Prop
  /-- 그 법인 부동산이 수탁자 명의로 신탁등기되어 있다 -/
  corpPropertyInTrust : Prop
  /-- 과점주주의 간주취득 자체가 비과세·감면 요건에 해당한다 -/
  holderExempt : Prop
  /-- 법인의 대상 부동산이 국가 등 기부채납 조건 취득이어서 비과세되었다 -/
  corpPropertyDonation : Prop
  /-- 과점주주가 그 기부채납 등의 효력을 부인할 수 없다(평가) -/
  donationBinding : Prop
  -- 지목변경
  /-- 지목이 사실상 변경되어 가액이 증가했다 -/
  valueIncreased : Prop
  /-- 원고가 변경 당시 대내외적 소유자이다(신탁등기된 경우 수탁자) -/
  ownsLand : Prop
  /-- 환지계획에 따른 환지·지목변경이다 -/
  byReplotting : Prop
  -- 위탁자 지위 이전
  /-- 원고가 위탁자 지위를 이전받았다 -/
  trustorStatusTransferred : Prop
  /-- 수탁자의 관리·처분권이 전부 박탈되었다 -/
  trusteeStripped : Prop
  /-- 위탁자가 언제든 신탁재산을 회수·처분할 수 있다 -/
  trustorFreeRecall : Prop
  -- 비과세
  /-- 원고가 주택조합이고 대상이 조합원용 부동산(조합원이 취득한 것으로 보는 부분)이다 -/
  memberShare : Prop
  /-- 원고가 주택조합 등이고 대상이 비조합원용 부동산이다 -/
  nonMemberShare : Prop
  /-- 국가 등에 귀속 또는 기부채납을 조건으로 취득한 부동산이다 -/
  donationConditioned : Prop
  -- 2027-01 규칙 추가. 기본값은 "모름"이다.
  /-- 취득일(대금 완납일·등기일 등 판결문이 취득한 날로 적은 사실의 날) -/
  acqDay : Option Date := none
  /-- 소유권이전등기를 마친 날 -/
  regDay : Option Date := none
  /-- 취득 뒤에 생긴 일 -/
  postEvent : Option PostEvent := none
  /-- 그 일이 취득(대금 완납·등기·준공) 뒤에 있었다 -/
  postAfter : Option Bool := none
  /-- 그 일이 있은 날 -/
  postDay : Option Date := none
  /-- 취득 시기를 따로 정한 취득 유형 -/
  timing : Option TimingKind := none
  /-- 회사의 설립등기일 -/
  incorporationDay : Option Date := none
  /-- 정비사업이 준공인가되어 관리청에 준공인가통지를 한 날 -/
  completionNoticeDay : Option Date := none
  /-- 점유 개시부터 20년이 된 날 -/
  prescriptionDay : Option Date := none
  /-- 다툰 처분(또는 신고)을 한 날 -/
  assessedDay : Option Date := none
  /-- 합산할 근거로 문제된 관계 하나(그 밖의 관계가 없다는 뜻은 아니다) -/
  holderTie : Option HolderTie := none
  /-- 주식 발행회사의 정리절차개시결정일 -/
  reorgDay : Option Date := none
  /-- 비로소 과점주주가 된(지분을 더 취득한) 날 -/
  shareDay : Option Date := none
  /-- 과세관청이 고급오락장으로 본 시설이 설치된 날과 설치한 사람. 그 시설이 고급오락장인지는 뜻하지 않는다 -/
  luxuryDay : Option Date := none
  luxuryInstaller : Option Installer := none
  /-- 법인이 그 부동산의 매매대금을 다 지급한 날 -/
  corpPaidDay : Option Date := none
  corpPermit : Option PermitState := none
  /-- 농지인지 -/
  farmland : Option Bool := none
  unionKind : Option UnionKind := none
  unionSource : Option UnionSource := none
  /-- 제3자에게서 매입하며 이미 취득세를 낸 토지 면적, 조합원 외의 자에게 귀속된 토지 면적(0.01㎡ 단위) -/
  thirdPartyArea : Option Nat := none
  nonMemberArea : Option Nat := none
  /-- 신탁받은 토지와 매입한 토지가 하나의 사업부지로 쓰여 1필지로 되었다 -/
  singleSite : Option Bool := none
  vehicleUse : Option VehicleUse := none
  /-- 나무들이 지상에 집단으로 심겨 밀집한 숲을 이룬다 -/
  denseStand : Option Bool := none
  /-- 나무만 토지와 따로 사고팔았다 -/
  treesSoldApart : Option Bool := none
  -- 2027-01 강도 점검에서 더한 것
  /-- 판례 법리가 "특별한 사정이 없는 한"으로 남겨 둔 사정이 있다 -/
  special : Option Bool := none
  /-- 「가등기담보 등에 관한 법률」 제3조·제4조의 청산절차를 모두 거쳤다 -/
  securitySettled : Option Bool := none
  /-- 다툼이 된 등기가 대금을 지급한 당초 매매에 따른 것이다(새로 산 것이 아니다) -/
  sameDeal : Option Bool := none
  /-- 분양보증회사인 원고가 그 토지를 분양보증을 위한 신탁계약을 원인으로 위탁자에게서 이전받았다 -/
  trustTransferred : Option Bool := none
  /-- 처분이 새 취득으로 본 것이 분양보증의 이행으로 수분양자들에게 분양대금을 환급한 것이다 -/
  guaranteeRefund : Option Bool := none
  /-- 법인이 매수인으로 등기를 넘겨받은 부동산의 매매계약을 매도인과 합의해제한 날 -/
  corpRescindDay : Option Date := none
  /-- 그 합의해제에서 법인 앞으로 된 소유권이전등기를 말소하기로(원상회복하기로) 했다 -/
  corpReturnAgreed : Option Bool := none
  /-- 상속받은 과세대상 주택마다 (대지면적 ㎡, 건물 시가표준액 원) -/
  houses : List (Nat × Nat) := []
  /-- 상속인 가구가 국내에 1개의 주택을 소유하게 된 것이다(고급주택인지는 따로 본다) -/
  oneHouse : Prop := False
  /-- 구 지방세법 제261조 제1항의 감면대상 농지에 해당한다 -/
  farmExempt : Prop := False
  /-- 피상속인은 소유자의 명의신탁으로 그 건물의 보존등기 명의만 받았다 -/
  decedentNominee : Option Bool := none
  /-- 그 등기에 「부동산 실권리자명의 등기에 관한 법률」이 적용되었다 -/
  registryActApplies : Option Bool := none
  /-- 수입한 차량을 인도받았다 -/
  vehicleDelivered : Option Bool := none
  /-- 양수한 체비지를 인도받거나 체비지대장에 등재된 날 -/
  replotDay : Option Date := none
  /-- 매매대금 전체와, 계약이 해제되기까지(또는 다툼이 된 날까지) 실제로 지급한 돈(원) -/
  price : Option Nat := none
  paidSum : Option Nat := none
  /-- 원고가 얻은 신탁 수익권의 내용 -/
  benefit : Option BenefitKind := none
  acquirer : Option AcquirerKind := none
  defect : Option DefectFact := none
  asset : Option AssetKind := none
  /-- 그 지분을 취득할 때 정리절차가 개시되어 진행 중이었다 -/
  reorgOngoing : Option Bool := none
  /-- 신축 건축물의 사용승인일(사용승인서를 내준 날) -/
  approvalDay : Option Date := none
  /-- 사용승인 전에 이미 사실상 사용했다 -/
  usedEarlier : Option Bool := none
  /-- 넘겨받은 건축물을 사용승인일 전에 다시 남에게 넘겼다 -/
  passedOnBefore : Option Bool := none

/-! ## 물건의 취득 -/

/-- 취득의 효력을 없애는 사유. [법리 void_title] 소유자가 아닌 사람에게서 받은 원인 없는 무효의 등기는 취득이 아니다(64누84).
    계약이 무효이거나 취소된 경우에도 처음부터 취득이 없다(2013두2778). [법리 lease_name] 시설대여에서 편의상 이용자 명의로 한 등기·등록은
    이용자의 취득이 아니다(94누12241, 95누1385). -/
def Void (w : World) : Prop := w.sellerNoTitle ∨ w.contractVoid ∨ w.leaseConvenienceName

/-- 소유권이전 형식에 의한 취득 (구 제105조 제1항, 제7조 제1항).
    [법리] 실질적·완전한 소유권을 얻었는지와 관계없다(84누52, 87누22 계열).
    [법리 rescission_reverts] 매매계약을 합의해제하고 원상회복하기로 했으면 소유권은 당연히 매도인에게 복귀하고, [법리 restore] 그 원상회복을
    말소등기가 아니라 소유권이전등기의 방식으로 했어도 특별한 사정이 없는 한 새 취득이 아니다(85누1008, 93누11319, 2018두32927).
    [법리] 이미 사실상 취득한 사람의 뒤 등기는 새 취득이 아니다(2010두28151, 2014두43110).
    [법리] 시설대여회사가 취득한 물건의 편의상 이용자 명의 등록은 이용자의 취득이 아니다(94누12241). -/
def ByTitle (w : World) : Prop :=
  w.registeredOwn ∧ (w.cause = .rescissionRestore → w.special = some true)

/-- 대금의 거의 전부를 지급했다. [법리 substance] "사회통념상 대금의 거의 전부가 지급되었다고 볼 만한 정도"의 지급이라야 하므로
(2013두18018), 지급한 돈이 대금의 절반에도 못 미치면 어떤 평가로도 그렇게 말할 수 없다. -/
def NearlyPaid (w : World) : Prop :=
  w.almostAllPaid ∧ ¬ ∃ p t, w.paidSum = some p ∧ w.price = some t ∧ 2 * p < t

/-- 등기 없는 유상승계의 사실상 취득 (구 제105조 제2항, 제7조 제2항; 시행령의 사실상 잔금지급).
    [법리 substance] 대금 지급과 같은 실질적 요건을 갖추어야 하고, 매수인이 대금을 다 지급하면 그때 취득한다(99두5955, 2002두5115, 2013두18018).
    [법리 named_buyer] 자기 이름으로 매매계약을 하고 그 이름으로 대금을 지급한 사람이 취득자다. 매수인 지위를 맡긴 사람과의 내부 약정이나
    돈을 실제로 낸 사람이 누구인지는 묻지 않는다(87누22, 94누10627).
    [법리 lessor_buyer] 시설대여회사가 제조자와 매매계약을 하고 대금을 지급했으면, 이용자가 물건을 고르고 인도받았거나 이용자 명의로 등록했거나
    금융리스라 해도 시설대여회사가 취득자다(92누16843, 96누17486).
    취득 뒤의 합의해제·처분·멸실은 이 정의에 들어오지 않는다(87누377, 98두14228). 예외는 `Undone`. -/
def ByPayment (w : World) : Prop :=
  w.buyerParty ∧ (w.paidInFull ∨ NearlyPaid w)

/-- 시행령 단서(2001. 1. 1.부터): 등기 없이 법정 기간 안에 해제가 입증되면 취득이 아니다. -/
def Undone (w : World) : Prop :=
  20010101 ≤ w.date ∧ ¬ w.registeredOwn ∧ w.timelyRescissionProven

/-- 전에 이미 취득한 물건은 다시 취득하지 않는다.
* [법리 later_registration] 매매대금을 모두 지급하면 그때 사실상 취득하고, 그 매매에 따른 등기를 뒤에 마쳐도 새 취득이 아니다
  (2010두28151, 2014두43110).
* [법리 union_money_land] 자기 명의로 사서 등기한 토지를 사용검사일에 다시 취득하는 것이 아니다(2011두532).
* [법리 trust_refund] 분양보증회사가 신탁계약을 원인으로 토지를 이전받는 것이 이미 취득이고, 뒤에 분양대금을 환급한 것은 별도의
  취득이 아니다(2014두43554, 2015두44363, 2015두49696, 2015두60808). -/
def AlreadyAcquired (w : World) : Prop :=
  (w.paidEarlier ∧ w.sameDeal = some true) ∨ w.registeredEarlier ∨
    (w.trustTransferred = some true ∧ w.guaranteeRefund = some true)

/-- 상속 개시 때 그 물건이 피상속인의 것이었다. 소유자의 명의신탁으로 보존등기 명의만 받은 사람은, 부동산실명법 제4조 제1항·제2항에 따라
명의신탁약정과 그 등기에 의한 물권변동이 무효이므로 소유자가 아니다(같은 항 단서는 계약의 상대방이 있는 계약명의신탁에 관한 것이다).
같은 법 제8조의 특례(종교단체 명의로 산하 조직이 보유한 부동산 등)는 다루지 않는다. -/
def DecedentHeld (w : World) : Prop :=
  w.decedentOwned ∧ ¬ (w.decedentNominee = some true ∧ w.registryActApplies = some true)

/-- 원인별 취득 경로. 유상승계 밖의 등기 필요 원인은 등기로만 취득한다.
    [법리 gift_contract] 증여는 계약이 성립하면 그 자체로 사실상의 취득이 있다(시행령 제73조 제2항: 무상승계취득은 계약일; 98두14228, 2013두2778).
    [법리 kind_registration] 대물변제는 소유권이전등기를 마쳐야 성립하고 그때 채무가 소멸하므로, 그 전에는 소유권 취득의 실질적 요건이 없다(98두17067).
    [법리 security_settlement] 채권 담보로 가등기를 하고 본등기 서류를 받아 두었어도 「가등기담보 등에 관한 법률」 제3조·제4조의 청산절차를
    모두 거치기 전에는 사실상 취득이 없다(2000두499).
    [법리] 명의신탁 해지는 승소판결만으로는 취득이 아니다(2000두9311).
    [법리 replot] 시행자로부터 체비지를 양수한 사람은 인도받거나 체비지대장에 등재된 때 취득한다(2003두7453).
    차량은 승계취득에 한해 과세하고(제105조 제2항 단서), 수입한 차량은 실수요자가 인도받는 날(또는 계약상 잔금지급일)에 처음 승계취득한다
    (시행령 제73조 제9항). [법리 vehicle_end_user] 실수요자란 제조자·판매회사에 대응하는 수요자다(2004두6426, 2011두22198).
    [법리 beneficiary] 유언대용신탁의 수익권이 신탁 부동산의 이전을 청구할 권리가 아니라 금전을 청구할 권리이면 부동산을 취득한 것이 아니다(2025두33790).
    상속인은 상속받는 물건을 취득한 것으로 본다(제105조 제9항, 제7조 제7항). -/
def Acquired (w : World) : Prop :=
  match w.cause with
  | .sale => ByTitle w ∨ ByPayment w
  | .gift => ByTitle w ∨ w.buyerParty
  | .security => ByTitle w ∨ w.securitySettled = some true
  -- 상속인은 "상속받는 물건"을 취득한 것으로 본다(제105조 제9항, 제7조 제7항). 피상속인의 것이 아니면 상속받는 물건이 아니다.
  -- 상속등기를 마쳤으면 소유권이전의 형식에 의한 취득이다([법리] 84누52, 2005두9491).
  | .inheritance => ByTitle w ∨ DecedentHeld w
  | .prescription => ByTitle w ∨ w.prescriptionDone
  | .beneficiary => ByTitle w ∨ w.benefit = some .conveyance
  -- 연부 취득은 연부금 지급일에 지급분만큼 취득한다(시행령 제73조 제5항, 85누10).
  | .installment => ByTitle w ∨ w.installmentPaid
  | .replotLand => ByTitle w ∨ w.replotLandDelivered
  | .vehicleImport => w.vehicleUse = some .ownUse ∧ w.vehicleDelivered = some true
  | _ => ByTitle w

/-- 상속받은 과세대상 주택이 모두 고급주택이다: 대지면적 662㎡ 초과이고 건물 시가표준액 2,500만원 초과(시행령 제84조의3 제2항 제2호,
대통령령 제16673호~제16928호, 2000. 1. 1.~2000. 12. 31.의 문언만 확인했다). 주거용이 아니면 애초에 주택이 아니다. -/
def AllLuxuryHouses (w : World) : Prop :=
  20000101 ≤ w.date ∧ w.date < 20010101 ∧ w.houses ≠ [] ∧ ∀ h ∈ w.houses, 662 < h.1 ∧ 25000000 < h.2

/-- 1995년부터 2010년까지의 상속 비과세(제110조 제3호): 1가구 1주택(시행령 제79조의5: 고급주택은 뺀다)과 제261조 제1항의 감면대상 농지. -/
def InheritExempt (w : World) : Prop :=
  19950101 ≤ w.date ∧ w.date < 20110101 ∧
    ((w.oneHouse ∧ ¬ AllLuxuryHouses w) ∨ (w.farmExempt ∧ w.farmland ≠ some false))

/-- 비과세 (구 제110조, 현행 제9조). [법리 exempt_limited] 조문에 열거된 것만이고, 신탁 비과세는 명의신탁에 넓히지 않는다(84누52, 91누10411). `Cause`로 가를 수 있는 것만 담는다.
    * 신탁: 「신탁법」 신탁에만 적용하고 명의신탁에는 넓히지 않는다(84누52, 88누919). 주택조합의 조합원 취득 간주분은
      빠진다(제110조 제1호 단서, 2006두15929). 2009. 1. 1. 이후 성립분은 비조합원용 부동산 취득도 빠진다
      (제9302호 부칙 제3조).
      [법리 union_trust] 주택조합의 신탁취득 가운데 조합원용이 아닌 부분은 단서(조합원 간의 신탁재산 취득)에 들지 않는다(2006두9320, 2006두15929, 2011두532).
    * 상속: 1994. 12. 31.까지 전부 비과세. 1995년부터 2010년까지는 1가구 1주택(고급주택 제외)과 감면대상 농지만 비과세다(제110조 제3호).
    * 공유물 분할: 2010. 12. 31.까지. 2011년부터는 세율특례(제15조)라 과세다. [법리 partition_literal] 구분소유적 공유관계를
      풀려고 명의신탁 해지를 원인으로 마친 지분이전등기는 "공유권의 분할로 인한 취득"이 아니다(91누10411, 2002두2079).
    * 재산분할: 2008. 1. 1.(제8835호)부터 2010. 12. 31.까지. 2011년부터는 세율특례다.
    환매·합병·건축물 이전·토지 환매권 비과세는 해당 `Cause`가 없어 담지 않았다. -/
def NonTaxed (w : World) : Prop :=
  (w.cause = .inheritance ∧ InheritExempt w) ∨
  (w.cause = .statutoryTrust ∧ ¬ w.memberShare ∧ ¬ (20090101 ≤ w.date ∧ w.nonMemberShare))
    ∨ (w.cause = .inheritance ∧ w.date < 19950101)
    ∨ (w.cause = .partition ∧ w.date < 20110101)
    ∨ (w.cause = .propertyDivision ∧ 20080101 ≤ w.date ∧ w.date < 20110101)

/-- 국가 등의 취득이다(제106조 제1항, 현행 제9조 제1항: "국…의 취득에 대하여는 취득세를 부과하지 아니한다"). 취득자 자신이 국가 등이어야
한다. [법리 strict_exempt] 비과세 조문은 엄격하게 해석하고 넓히거나 유추하지 않으므로, 국가가 빌려 쓸 물건을 시설대여회사가 산 것은 국가의 취득이 아니다(96누17486). -/
def StateAcquirer (w : World) : Prop := w.acquirer = some .state

/-- 주택조합의 조합원용 부동산은 조합원이 취득한 것으로 본다(제105조 제10항, 제7조 제8항).
    국가 등의 취득은 비과세다(`StateAcquirer`). -/
def PropertyLiable (w : World) : Prop :=
  ¬ AlreadyAcquired w ∧ Acquired w ∧ ¬ Void w ∧ ¬ Undone w ∧ ¬ NonTaxed w ∧ ¬ w.donationConditioned ∧ ¬ w.memberShare ∧
  ¬ StateAcquirer w

/-- 취득이 있어도 그 취득에 취득세를 매기지 못하게 하는 그 밖의 사정(이미 취득함, 등기·계약의 무효, 법정 기간 안의 해제, 기부채납 조건,
조합원 취득 간주, 국가 등의 취득). `¬ Excepted w → Liable w`는 이런 사정이 없으면 납세의무가 성립한다는 뜻이다. -/
def Excepted (w : World) : Prop :=
  AlreadyAcquired w ∨ Void w ∨ Undone w ∨ w.donationConditioned ∨ w.memberShare ∨ StateAcquirer w

/-! ## 건축·재개발 -/

/-- 사용승인일의 소유자이다: 그날까지 소유권이전등기를 받았고, 그 전에 다시 넘기지 않았다. 사용승인 전에 사실상 사용한 건축물은 취득일이
더 빠르므로 말하지 않는다. -/
def OwnerAtApproval (w : World) : Prop :=
  (∃ r u, w.regDay = some r ∧ w.approvalDay = some u ∧ r ≤ u) ∧ w.usedEarlier ≠ some true ∧ w.passedOnBefore ≠ some true

/-- 건축에 의한 취득 (시행령 제73조 제4항, 제20조 제6항).
    [법리 building_owner] 취득일은 사용승인일과 사실상 사용일 중 빠른 날이고 그때의 소유자가 납세의무자다. 그 전에 누가 건물을 지었는지,
    보존등기를 했는지는 묻지 않는다(2020두49997).
    [법리 post_loss] 취득 뒤의 멸실은 이 정의에 들어오지 않는다(78누204). -/
def BuildingLiable (w : World) : Prop :=
  (w.builder ∨ OwnerAtApproval w) ∧ w.usable ∧ ¬ w.vestsInState ∧ ¬ w.donationConditioned

/-- 신축 취득에 취득세를 매기지 못하게 하거나 취득일·소유자를 달리 보게 하는 사정. -/
def BuildingExcepted (w : World) : Prop :=
  w.vestsInState ∨ w.donationConditioned ∨ w.usedEarlier = some true ∨ w.passedOnBefore = some true

/-- [법리 redevelopment] 재개발 아파트는 분양처분 고시 전에는 취득 대상이 아니다(2001두11090, 2002두12762, 2003두4515). -/
def RedevelopmentLiable (w : World) : Prop := w.allotmentNotified

/-! ## 과점주주 -/

/-- 과점주주 지분 기준: 2007년까지 51% 이상, 2008년부터 50% 초과(제8835호 부칙 제2조). -/
def Majority (d : Date) (r : Nat) : Prop :=
  if d < 20080101 then 5100 ≤ r else 5000 < r

/-- 새로 과점주주가 되었거나 비율이 늘었고, 어느 쪽이든 이전 최고비율을 넘는다
    (시행령 제78조 제2항·제3항, 현행 제11조; [법리 group_ratio] 집단 전체 비율로 판단한다, 2002두1144·2007두10297·2012두12495).
    [법리 real_shares] 비율은 명의가 아니라 주주권을 실질적으로 행사하는 주식으로 센다(2011두26046, 2014두13706).
    제3항(다시 과점주주가 된 경우) 때문에 새로 과점주주가 된 쪽에도 `priorMax` 요건이 붙는다. -/
def Increased (w : World) : Prop :=
  w.priorMax < w.ratioAfter ∧ (¬ Majority w.date w.ratioBefore ∨ w.ratioBefore < w.ratioAfter)

/-- 1977. 1. 1.~1997. 9. 30.의 "주주 또는 사원으로부터" 요건(94누4356). -/
def SourceOk (w : World) : Prop :=
  19770101 ≤ w.date → w.date < 19971001 → w.fromShareholder

/-- 설립 시 발행 주식 제외(1997. 10. 1.부터). -/
def IncorporationExcluded (w : World) : Prop := 19971001 ≤ w.date ∧ w.atIncorporation

/-- 과점주주가 지분을 취득하기 전에 법인 앞으로 된 부동산이 매도인에게 복귀했다. [법리 rescission_reverts] 매수인 앞으로 등기한 뒤 매매계약을
합의해제하고 원상회복하기로 했으면 계약의 소급적 소멸을 목적으로 한 것이고, 소유권은 말소등기를 하지 않았어도 당연히 매도인에게 복귀한다
(85누1008, 2011두28714). -/
def Reverted (w : World) : Prop :=
  w.corpReturnAgreed = some true ∧ ∃ r s, w.corpRescindDay = some r ∧ w.shareDay = some s ∧ r < s

/-- 간주취득의 대상인 "당해 법인의 부동산"(구 제105조 제6항).
    [법리 trust_property] 수탁자에게 소유권이 이전된 신탁 부동산은 특별한 사정이 없는 한 법인이 보유하는 부동산이 아니다(2014두36266, 2011두28714).
    2016. 1. 1.부터는 포함(제13636호). 매도인에게 복귀한 부동산은 법인의 것이 아니다(`Reverted`). -/
def CountedProperty (w : World) : Prop :=
  w.corpHasProperty ∧ (w.date < 20160101 → w.corpPropertyInTrust → w.special = some true) ∧ ¬ Reverted w

/-- 과점주주가 되거나 비율이 늘어난 사건 자체(구 제105조 제6항). `ShareLiable`에서 실질 행사·명의회복·과세대상 재산·비과세를 뺀 것. -/
def ShareEvent (w : World) : Prop :=
  w.sharesAcquired ∧ Majority w.date w.ratioAfter ∧ Increased w ∧ SourceOk w ∧ ¬ IncorporationExcluded w

/-- 정리절차가 개시되어 진행 중인 회사의 지분을 그 뒤에 취득해 비로소 과점주주가 되었다.
[법리 reorg_control] 회사정리법의 정리절차개시결정이 있으면 경영과 재산의 관리·처분권이 관리인에게 전속하여(회사정리법 제53조) 그 회사의
주주는 주주권을 행사할 수 없다(88누10961, 92누11138). -/
def ReorgBlocked (w : World) : Prop :=
  w.reorgOngoing = some true ∧ ∃ r s, w.reorgDay = some r ∧ w.shareDay = some s ∧ r < s

/-- [법리 control] 주주권을 실질적으로 행사해 법인을 지배할 지위가 있어야 한다(78누333, 92누11138, 2018두44753). 정리절차 중인 회사에서
    비로소 과점주주가 된 사람에게는 그 지위가 없다(`ReorgBlocked`).
    [법리 donation_deemed] 기부채납 조건으로 비과세된 법인 부동산은, 과점주주가 기부채납의 효력을 부인할 수 없는 이상 간주취득도 비과세다(2009두20816). -/
def ShareLiable (w : World) : Prop :=
  w.sharesAcquired ∧ ¬ w.nameRecoveryOnly ∧ (w.canExercise ∧ ¬ ReorgBlocked w) ∧ Majority w.date w.ratioAfter ∧
    Increased w ∧ SourceOk w ∧ ¬ IncorporationExcluded w ∧ CountedProperty w ∧ ¬ w.holderExempt ∧
    ¬ (w.corpPropertyDonation ∧ w.donationBinding)

/-! ## 지목변경 -/

def CategoryLiable (w : World) : Prop :=
  w.valueIncreased ∧ w.ownsLand ∧ ¬ w.byReplotting

/-! ## 위탁자 지위 이전 -/

/-- 제7조 제15항(2016. 1. 1. 신설). [법리] 신설 전에는 위탁자 지위 이전은 취득이 아니다(2017두67810).
    [법리] 수탁자의 관리·처분권이 박탈되고 위탁자가 언제든 회수할 수 있으면 「신탁법」상 신탁이 아니라
    명의신탁이어서 위탁자 지위가 유효하게 이전되지 않는다(2025두34929 계열). -/
def TrustorLiable (w : World) : Prop :=
  20160101 ≤ w.date ∧ w.trustorStatusTransferred ∧ ¬ (w.trusteeStripped ∧ w.trustorFreeRecall)

/-! ## 취득 시기·효력과 개별 요건 (2027-01 규칙 추가)

`Liable`의 뜻은 바꾸지 않고, 다툼이 된 요건 하나를 판단하는 술어를 따로 둔다. -/

/-- 날짜가 속하는 달의 일련번호(해가 바뀌어도 이어진다). -/
def monthNo (d : Date) : Nat := d / 10000 * 12 + d / 100 % 100

/-- 취득 뒤의 일이 이미 성립한 취득세 조세채권에 영향을 주지 않는다.
[법리] 취득세는 취득행위에 매기는 행위세이므로 일단 적법하게 취득하면 그 뒤의 합의해제, 해제조건의 성취·해제권의 행사는
영향이 없다(87누377, 98두14228, 99두6651). [법리 post_price_cut] 계약에서 정한 조건이 사후에 성취되어 대금이 감액된 것도 특별한 사정이 없는 한 같고(2015두57345 s10),
[법리 post_loss] 취득 물건이 멸실된 것(78누204 s14)도 같다.
등기 없는 취득은 2001. 1. 1.부터 시행령 단서(취득 후 법정 기간 안의 해제가 법정 서류로 입증되면 취득이 아니다)가 있다. 그 기간은 30일에서
60일, 취득일이 속하는 달의 말일부터 3개월로 늘었고 해제권에 의한 해제도 든다. 그래서 합의해제·해제권 행사는 그 전이거나, 등기를 했거나, 해제가 취득한 달부터
넉 달째 달 이후여서 어느 기간도 지난 것이 분명할 때만 말한다. 대금 감액은 판결이 말한 대로 등기를 마친 뒤의 것만 말한다. -/
def ClaimStands (w : World) : Prop :=
  w.postAfter = some true ∧
    match w.postEvent with
    | some .agreedRescission | some .conditionOrRight =>
        w.date < 20010101 ∨ w.registeredOwn ∨
          ∃ a p, w.acqDay = some a ∧ w.postDay = some p ∧ monthNo a + 4 ≤ monthNo p
    | some .priceCut => w.registeredOwn ∧ w.special ≠ some true
    | some .loss => True
    | none => False

/-- 그 사실(`defect`) 때문에 계약의 효력이 없다. [법리 farm_certificate] 농지취득자격증명은 소유권이전등기를 신청할 때 내는 서류일 뿐 농지취득의
원인이 되는 법률행위의 효력을 발생시키는 요건이 아니다(97다49251, 98두14228). -/
def DefectVoids (w : World) : Prop :=
  match w.defect with
  | some .noFarmCertificate => False
  | none => w.contractVoid

/-- 조문·판례가 시기를 따로 정한 취득의 취득일이 `d`다.
* 발기인의 현물출자: [법리 promoter_contribution] 발기설립에서 주주 지위를 얻는 설립등기 때 반대급부가 전부 이행되므로(98두7558) 그 부동산을 받는
  회사는 설립등기를 마친 때 사실상 취득한다(2025두33508 s23). 그 전에 등기했으면 등기일이므로(시행령 제20조) 등기가 뒤인 경우만 말한다.
* 정비기반시설의 무상양도: 준공인가되어 관리청에 준공인가통지를 한 때 양도된 것으로 본다(구 도시정비법 제65조 제2항·제4항).
  [법리 renewal_facility_time] 계약일을 상정할 수 없는 무상승계취득이라 그 소유권변동 때가 취득 시기다(2019두53075 s18, s25~s27).
* 점유취득시효: [법리] 시효가 완성되면 그 자체로 사실상의 취득이 있다(2003두13342 s7). 2022. 1. 1.부터는 등기일·등록일이 취득일이므로
  (시행령 제20조 제12항, 2021. 12. 31. 신설) 그 전에 완성된 것만 말한다.
* 시행자로부터 양수한 체비지: [법리 replot] 인도받거나 체비지대장에 등재된 때 취득행위가 있다(2003두7453 s14). -/
def AcquiredOn (w : World) (d : Date) : Prop :=
  match w.timing with
  | some .promoterContribution => w.incorporationDay = some d ∧ ∃ r, w.regDay = some r ∧ d ≤ r
  | some .renewalFacility => w.completionNoticeDay = some d
  | some .prescription => w.prescriptionDone ∧ w.prescriptionDay = some d ∧ d < 20220101
  | some .replotLand => w.replotDay = some d
  | none => False

/-- 부과제척기간(부과할 수 있는 날부터 5년, 부정행위는 10년. 구 지방세법 제30조의2 1987~, 제30조의4)이 지났다.
부과할 수 있는 날은 신고납부기한(취득일부터 30일, 제120조 제1항)의 다음 날이다. 날짜 계산을 넓게 잡아 취득일부터
11년이 지난 경우에만 말한다(그러면 어느 기간으로도 지났다). 상속(6월)과 불복 결정·판결 뒤 1년의 특례는 다루지 않는다. -/
def TimeBarred (w : World) : Prop :=
  ∃ d a, AcquiredOn w d ∧ w.assessedDay = some a ∧ w.cause ≠ .inheritance ∧ d + 110000 < a

/-- 취득일부터 5년이 지나기 전에 처분(신고)했다. 부과제척기간의 어느 기산일로도 기간 안이다. -/
def WithinPeriod (w : World) : Prop :=
  ∃ d a, AcquiredOn w d ∧ w.assessedDay = some a ∧ d ≤ a ∧ a < d + 50000

/-- 문제된 그 관계(`holderTie`)는 주주와의 특수관계에 든다(그 관계로 과점주주 집단에 합산한다). 구 지방세법 제22조 제2호·시행령 제6조는 "주주 또는 사원 1인과"의
관계를 말하므로 발행회사와의 고용관계는 들지 않는다(1981. 12. 31. 개정본, 1986. 12. 31. 개정본). -/
def GroupedWithHolder (w : World) : Prop :=
  match w.holderTie with
  | some .kin | some .employeeOfHolder | some .livelihood | some .control => True
  | _ => False

/-- 토지를 취득한 뒤 2년 안에 취득자의 책임으로 고급오락장이 설치되었다(구 지방세법 제112조의2 제1항, 1984. 12. 24. 개정 전.
개정 뒤에는 5년이다). [법리] 취득자가 직접 설치한 경우뿐 아니라 사용승낙을 받은 제3자가 설치한 경우도 같고, 불법점유자가 취득자의
의사에 기하지 않고 설치한 경우는 아니다(85누10 s15, 87누823, 92누5621). 그 시설이 고급오락장인지는 말하지 않는다. -/
def LuxuryAttributed (w : World) : Prop :=
  (∃ a p, w.acqDay = some a ∧ w.luxuryDay = some p ∧ a ≤ p ∧ p ≤ a + 20000 ∧ p < 19841224) ∧
    (w.luxuryInstaller = some .acquirer ∨ w.luxuryInstaller = some .thirdWithConsent)

/-- 과점주주가 지분을 취득할 때 법인이 이미 그 토지를 사실상 취득하고 있었다. [법리] 토지거래허가구역의 토지를 허가받을 것을 전제로 사서
대금을 다 지급하고 그 뒤 허가를 받거나 구역에서 해제되면 계약이 소급해 유효하므로 취득 시기는 잔금지급일이다
(2012두19229 s7, 2015두60259). -/
def CorpHeldAtShareDay (w : World) : Prop :=
  (∃ c s, w.corpPaidDay = some c ∧ w.shareDay = some s ∧ c ≤ s) ∧
    (w.corpPermit = some .notNeeded ∨ w.corpPermit = some .laterCured)

/-- 상속으로 취득한 부동산의 표준세율(천분율)이 `r`이다(지방세법 제11조 제1항 제1호, 2011. 1. 1.~: 농지 23, 농지 외 28).
[법리 inherit_unregistered] 등기를 마치지 않은 상속에도 같다(2017두74672). 1가구 1주택 등의 특례(제15조 제1항 제2호)는 다루지 않는다. -/
def InheritanceRate (w : World) (r : Nat) : Prop :=
  w.subject = .property ∧ w.cause = .inheritance ∧ 20110101 ≤ w.date ∧
    ((w.farmland = some false ∧ r = 28) ∨ (w.farmland = some true ∧ r = 23))

/-- 중과기준세율(1천분의 20) 특례의 취득일 수 있다(지방세법 제15조 제2항, 시행령 제30조. 2013. 3. 23. 문언). 조문이 든 것은 개수, 가액 증가,
과점주주의 취득, 건설기계·차량 등(외국인 소유 물건의 수입, 시설대여, 지입), 시행령 제5조의 시설, 묘지, 임시건축물, 등록면허세를 낸 뒤의 건축이다.
물건의 종류로 가르는 것은 넓게 잡았다. 상속을 따로 든 호는 없다. 개수와 건축은 상속이 원인인 취득이 아니라서 적지 않았으므로 그런 사건에는 쓰지 않는다. -/
def BaseRateSpecial (w : World) : Prop :=
  w.subject = .landCategory ∨ w.subject = .shares ∨ w.asset = some .vehicleOrMachine ∨ w.asset = some .facility ∨
    w.asset = some .cemetery ∨ w.asset = some .temporaryBuilding

/-- 조합원이 취득한 것으로 보는 부동산이다: 주택조합 등이 조합원용으로 취득하는 조합주택용 부동산(구 지방세법 제105조 제10항, 1997. 10. 1.~).
중소기업협동조합법의 협동조합은 조문의 조합이 아니다. -/
def DeemedMembers (w : World) : Prop := w.unionKind = some .housing ∧ w.memberShare

/-- 비조합원용 토지의 취득 시기를 사용검사일(재건축은 이전고시 다음 날)로 보는 규정이 적용된다(구 시행령 제73조 제5항,
대통령령 제21217호, 2009. 1. 1.~). [법리] 조합원에게서 신탁받아 취득하고 신탁등기를 병행한 토지에만 적용되고, 신탁받은 금전으로 사서
조합 명의로 등기한 토지는 잔금지급일·등기일에 이미 취득했다(2011두532 s16·s17, [법리 union_money_land]). -/
def InspectionTiming (w : World) : Prop :=
  20090101 ≤ w.date ∧ w.unionSource = some .trustedLand

/-- 제3자에게서 매입하며 이미 취득세를 낸 토지의 면적 전부가 조합원 외의 자에게 귀속된 토지에 든다(그 부분을 다시 신고한 것은 이중이다).
[법리] 신탁받은 토지와 매입한 토지가 하나의 사업부지로 쓰여 실지귀속을 가릴 수 없으면 매입한 토지가 먼저 조합원 외의 자에게
귀속된 것으로 본다. 특별한 사정이 있으면 그렇지 않다(2010두1804 s13). 매입 면적이 귀속 면적을 넘으면 넘는 만큼은 들지 않는다. -/
def PurchasedAllNonMember (w : World) : Prop :=
  w.singleSite = some true ∧ w.special ≠ some true ∧ ∃ t n, w.thirdPartyArea = some t ∧ w.nonMemberArea = some n ∧ t ≤ n

/-- 실수요자의 취득이 아니어서 과세대상에서 빠지는 차량 취득이다(시행령 제73조 제6항·제9항). [법리] 제조회사의 제조와 판매회사의
판매용 취득만 빠진다. 판매 목적이 아니면 용도와 관계없이 실수요자다(2004두6426 s7, 2011두22198). -/
def VehicleNotEndUser (w : World) : Prop :=
  w.vehicleUse = some .madeForSale ∨ w.vehicleUse = some .resale

/-- 취득세 과세대상인 입목이다(구 지방세법 제104조 제2호의3: 지상의 과수·임목과 죽목). [법리] 집단으로 심겨 밀집한 숲을 이룬
수목이 토지와 따로 거래되면 입목이다(2002두5955, 82누515, 2017두43999). -/
def TaxableTrees (w : World) : Prop := w.denseStand = some true ∧ w.treesSoldApart = some true

/-! ## 결론 -/

def Liable (w : World) : Prop :=
  match w.subject with
  | .property => PropertyLiable w
  | .newBuilding => BuildingLiable w
  | .redevelopment => RedevelopmentLiable w
  | .shares => ShareLiable w
  | .landCategory => CategoryLiable w
  | .trustorChange => TrustorLiable w

/-- 과세물건을 취득했고 비과세가 아니면, 그 밖의 사정이 없는 한 납세의무가 성립한다. -/
theorem liable_of_acquired {w : World} (hs : w.subject = .property) (ha : Acquired w) (hn : ¬ NonTaxed w)
    (he : ¬ Excepted w) : Liable w := by
  simp only [Excepted, not_or] at he
  simp only [Liable, hs]
  exact ⟨he.1, ha, he.2.1, he.2.2.1, hn, he.2.2.2.1, he.2.2.2.2.1, he.2.2.2.2.2⟩

/-- 모델의 출발점. 판례 파일의 `consistent`가 필요한 필드만 바꾼다. -/
def World.base : World where
  subject := .property
  cause := .sale
  date := 19900101
  registeredOwn := False
  decedentOwned := False
  buyerParty := False
  paidInFull := False
  almostAllPaid := False
  paidEarlier := False
  registeredEarlier := False
  sellerNoTitle := False
  contractVoid := False
  leaseConvenienceName := False
  timelyRescissionProven := False
  replotLandDelivered := False
  prescriptionDone := False
  installmentPaid := False
  builder := False
  usable := False
  vestsInState := False
  allotmentNotified := False
  sharesAcquired := False
  fromShareholder := False
  atIncorporation := False
  nameRecoveryOnly := False
  canExercise := False
  ratioBefore := 0
  ratioAfter := 0
  priorMax := 0
  corpHasProperty := False
  corpPropertyInTrust := False
  holderExempt := False
  corpPropertyDonation := False
  donationBinding := False
  valueIncreased := False
  ownsLand := False
  byReplotting := False
  trustorStatusTransferred := False
  trusteeStripped := False
  trustorFreeRecall := False
  memberShare := False
  nonMemberShare := False
  donationConditioned := False

end VJK.LocalTax.Acquisition

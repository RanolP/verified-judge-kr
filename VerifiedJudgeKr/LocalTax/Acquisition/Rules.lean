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
  /-- 매매계약의 소급적 합의해제에 따른 원상회복 -/
  | rescissionRestore
  /-- 신탁 수익권의 승계(위탁자 사망 등) -/
  | beneficiary
  /-- 연부 취득 -/
  | installment

/-- 취득 뒤에 생긴 일. -/
inductive PostEvent
  /-- 매매·증여계약의 합의해제 -/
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
  /-- 대금 지급 뒤에 허가를 받았거나 허가구역에서 해제되었다 -/
  | laterCured
  /-- 허가도 해제도 없다 -/
  | pending

/-- 차량을 취득한 목적. -/
inductive VehicleUse
  /-- 제조회사가 팔려고 제조했다 -/
  | madeForSale
  /-- 판매회사가 되팔려고 취득했다 -/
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
  /-- 원고가 매수인·수증자(계약당사자)이다 -/
  buyerParty : Prop
  /-- 원고가 매매대금(연부금)을 전부 지급했다 -/
  paidInFull : Prop
  /-- 거래 관념상 대금의 거의 전부를 지급했다고 볼 만하다(평가) -/
  almostAllPaid : Prop
  /-- 원고가 다툼이 된 행위 전에 대금 지급으로 이미 같은 물건을 사실상 취득했다 -/
  paidEarlier : Prop
  /-- 원고가 다툼이 된 시점 전에 다른 원인(신탁 이전 등)으로 이미 같은 물건을 넘겨받아 취득했다 -/
  registeredEarlier : Prop
  /-- 상대방(전 등기명의자)이 무권리자여서 등기가 원인 없이 마쳐졌다 -/
  sellerNoTitle : Prop
  /-- 계약이 무효이거나 취소되었다(평가) -/
  contractVoid : Prop
  /-- 시설대여에서 편의상 대여시설이용자 명의로 등록했다 -/
  leaseConvenienceName : Prop
  /-- 등기 없이 취득일부터 법정 기간 안에 해제된 사실이 법정 서류로 입증된다 -/
  timelyRescissionProven : Prop
  /-- 양수한 체비지를 인도받았거나 체비지대장에 등재되었다([법리] 2003두7453) -/
  replotLandDelivered : Prop
  /-- 점유취득시효가 완성되었다 -/
  prescriptionDone : Prop
  /-- 수익권의 내용이 신탁 부동산의 이전을 청구할 수 있는 것이다 -/
  canClaimConveyance : Prop
  /-- 연부금을 지급했다 -/
  installmentPaid : Prop
  -- 건축·재개발
  /-- 건축물의 취득일 당시 원고가 소유자이다 -/
  ownerAtUsable : Prop
  /-- 원고가 자기 비용과 재료로 건축한 원시취득자이다 -/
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
  /-- 이전 일정 기간의 집단 최고 지분율(0.01% 단위) -/
  priorMax : Nat
  /-- 간주취득 대상인 법인 부동산등이 있다(수탁자 명의 신탁재산은 따로) -/
  corpHasProperty : Prop
  /-- 그 법인 부동산이 수탁자 명의로 신탁등기되어 있다 -/
  corpPropertyInTrust : Prop
  /-- 과점주주의 간주취득 자체가 비과세·감면 요건에 해당한다 -/
  holderExempt : Prop
  /-- 법인의 대상 부동산이 국가 등 기부채납 조건 취득이어서 비과세되었다 -/
  corpPropertyDonation : Prop
  /-- 법인의 대상 부동산 매수계약이 소급적 소멸을 목적으로 합의해제되었다(평가) -/
  corpPropertyRescinded : Prop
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
  /-- 국가·지방자치단체·외국정부 등 비과세 주체의 취득이거나 그와 같이 보아야 한다(제106조 제1항, 현행 제9조 제1항) -/
  stateAcquirer : Prop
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

/-! ## 물건의 취득 -/

/-- 취득의 효력을 없애는 사유: 무권리자로부터의 등기(64누84), 계약의 무효·취소,
    시설대여의 편의상 이용자 명의 등록(94누12241). -/
def Void (w : World) : Prop := w.sellerNoTitle ∨ w.contractVoid ∨ w.leaseConvenienceName

/-- 소유권이전 형식에 의한 취득 (구 제105조 제1항, 제7조 제1항).
    [법리] 실질적·완전한 소유권을 얻었는지와 관계없다(84누52, 87누22 계열).
    [법리] 소급적 합의해제에 따른 원상회복 등기는 새 취득이 아니다(85누1008).
    [법리] 이미 사실상 취득한 사람의 뒤 등기는 새 취득이 아니다(2010두28151, 2014두43110).
    [법리] 시설대여회사가 취득한 물건의 편의상 이용자 명의 등록은 이용자의 취득이 아니다(94누12241). -/
def ByTitle (w : World) : Prop :=
  w.registeredOwn ∧ w.cause ≠ .rescissionRestore

/-- 등기 없는 유상승계의 사실상 취득 (구 제105조 제2항, 제7조 제2항; 시행령의 사실상 잔금지급).
    [법리] 대금 지급과 같은 실질적 요건을 갖추어야 한다(99두5955, 2002두5115, 2013두18018).
    취득 뒤의 합의해제·처분·멸실은 이 정의에 들어오지 않는다(87누377, 98두14228). 예외는 `Undone`. -/
def ByPayment (w : World) : Prop :=
  w.buyerParty ∧ (w.paidInFull ∨ w.almostAllPaid)

/-- 시행령 단서(2001. 1. 1.부터): 등기 없이 법정 기간 안에 해제가 입증되면 취득이 아니다. -/
def Undone (w : World) : Prop :=
  20010101 ≤ w.date ∧ ¬ w.registeredOwn ∧ w.timelyRescissionProven

/-- [법리] 전에 이미 취득한 물건은 다시 취득하지 않는다(2010두28151, 2014두43110, 2014두43554). -/
def AlreadyAcquired (w : World) : Prop := w.paidEarlier ∨ w.registeredEarlier

/-- 원인별 취득 경로. 유상승계 밖의 등기 필요 원인은 등기로만 취득한다.
    [법리] 대물변제는 등기를 마쳐야 한다(98두17067). 담보 목적은 청산 전 등기 없이는 취득이 아니다(2000두499).
    [법리] 명의신탁 해지는 승소판결만으로는 취득이 아니다(2000두9311). -/
def Acquired (w : World) : Prop :=
  match w.cause with
  | .sale => ByTitle w ∨ ByPayment w ∨ w.replotLandDelivered
  | .gift => ByTitle w ∨ w.buyerParty
  -- 상속인은 "상속받는 물건"을 취득한 것으로 본다(제105조 제9항, 제7조 제7항). 피상속인의 것이 아니면 상속받는 물건이 아니다.
  | .inheritance => w.decedentOwned
  | .prescription => ByTitle w ∨ w.prescriptionDone
  -- [법리] 2025두33790: 수익권이 부동산 이전청구권이 아니라 금전청구권이면 부동산을 취득한 것이 아니다.
  | .beneficiary => ByTitle w ∨ w.canClaimConveyance
  -- 연부 취득은 연부금 지급일에 지급분만큼 취득한다(시행령 제73조 제5항, 85누10).
  | .installment => ByTitle w ∨ w.installmentPaid
  | _ => ByTitle w

/-- 비과세 (구 제110조, 현행 제9조). 조문에 열거된 것만이다(91누10411). `Cause`로 가를 수 있는 것만 담는다.
    * 신탁: 「신탁법」 신탁에만 적용하고 명의신탁에는 넓히지 않는다(84누52, 88누919). 주택조합의 조합원 취득 간주분은
      빠진다(제110조 제1호 단서, 2006두15929). 2009. 1. 1. 이후 성립분은 비조합원용 부동산 취득도 빠진다
      (제9302호 부칙 제3조).
    * 상속: 1994. 12. 31.까지 전부 비과세. 1995년부터의 1가구 1주택·자경농지 한정 비과세는 담지 않았다.
    * 공유물 분할: 2010. 12. 31.까지. 2011년부터는 세율특례(제15조)라 과세다.
    * 재산분할: 2008. 1. 1.(제8835호)부터 2010. 12. 31.까지. 2011년부터는 세율특례다.
    환매·합병·건축물 이전·토지 환매권 비과세는 해당 `Cause`가 없어 담지 않았다. -/
def NonTaxed (w : World) : Prop :=
  (w.cause = .statutoryTrust ∧ ¬ w.memberShare ∧ ¬ (20090101 ≤ w.date ∧ w.nonMemberShare))
    ∨ (w.cause = .inheritance ∧ w.date < 19950101)
    ∨ (w.cause = .partition ∧ w.date < 20110101)
    ∨ (w.cause = .propertyDivision ∧ 20080101 ≤ w.date ∧ w.date < 20110101)

/-- 주택조합의 조합원용 부동산은 조합원이 취득한 것으로 본다(제105조 제10항, 제7조 제8항).
    국가 등의 취득은 비과세다(제106조 제1항). -/
def PropertyLiable (w : World) : Prop :=
  ¬ AlreadyAcquired w ∧ Acquired w ∧ ¬ Void w ∧ ¬ Undone w ∧ ¬ NonTaxed w ∧ ¬ w.donationConditioned ∧ ¬ w.memberShare ∧
  ¬ w.stateAcquirer

/-! ## 건축·재개발 -/

/-- 건축에 의한 취득 (시행령 제73조 제4항, 제20조 제6항).
    [법리] 취득일은 사용승인일과 사실상 사용일 중 빠른 날이고 그때의 소유자가 납세의무자다(2020두49997). -/
def BuildingLiable (w : World) : Prop :=
  (w.builder ∨ w.ownerAtUsable) ∧ w.usable ∧ ¬ w.vestsInState ∧ ¬ w.donationConditioned

/-- [법리] 재개발 아파트는 분양처분 고시 전에는 취득 대상이 아니다(2001두11090, 2002두12762). -/
def RedevelopmentLiable (w : World) : Prop := w.allotmentNotified

/-! ## 과점주주 -/

/-- 과점주주 지분 기준: 2007년까지 51% 이상, 2008년부터 50% 초과(제8835호 부칙 제2조). -/
def Majority (d : Date) (r : Nat) : Prop :=
  if d < 20080101 then 5100 ≤ r else 5000 < r

/-- 새로 과점주주가 되었거나 비율이 늘었고, 어느 쪽이든 이전 최고비율을 넘는다
    (시행령 제78조 제2항·제3항, 현행 제11조; [법리] 집단 전체 비율로 판단한다, 2002두1144·2007두10297).
    제3항(다시 과점주주가 된 경우) 때문에 새로 과점주주가 된 쪽에도 `priorMax` 요건이 붙는다. -/
def Increased (w : World) : Prop :=
  w.priorMax < w.ratioAfter ∧ (¬ Majority w.date w.ratioBefore ∨ w.ratioBefore < w.ratioAfter)

/-- 1977. 1. 1.~1997. 9. 30.의 "주주 또는 사원으로부터" 요건(94누4356). -/
def SourceOk (w : World) : Prop :=
  19770101 ≤ w.date → w.date < 19971001 → w.fromShareholder

/-- 설립 시 발행 주식 제외(1997. 10. 1.부터). -/
def IncorporationExcluded (w : World) : Prop := 19971001 ≤ w.date ∧ w.atIncorporation

/-- [법리] 과점주주가 되기 전에 소급 해제된 부동산은 소유권이 매도인에게 돌아가 법인 재산이 아니다(85누1008, 2011두28714).
    [법리] 신탁한 부동산은 법인 보유 부동산이 아니다(2014두36266, 2011두28714). 2016. 1. 1.부터는 포함(제13636호). -/
def CountedProperty (w : World) : Prop :=
  w.corpHasProperty ∧ (w.date < 20160101 → ¬ w.corpPropertyInTrust) ∧ ¬ w.corpPropertyRescinded

/-- 과점주주가 되거나 비율이 늘어난 사건 자체. `ShareLiable`에서 실질 행사·명의회복·과세대상 재산·비과세를 뺀 것. -/
def ShareEvent (w : World) : Prop :=
  w.sharesAcquired ∧ Majority w.date w.ratioAfter ∧ Increased w ∧ SourceOk w ∧ ¬ IncorporationExcluded w

/-- [법리] 주주권을 실질적으로 행사할 지위가 있어야 한다(78누333, 92누11138).
    [법리] 기부채납 조건으로 비과세된 법인 부동산은 간주취득도 비과세다(2009두20816). -/
def ShareLiable (w : World) : Prop :=
  w.sharesAcquired ∧ ¬ w.nameRecoveryOnly ∧ w.canExercise ∧ Majority w.date w.ratioAfter ∧
    Increased w ∧ SourceOk w ∧ ¬ IncorporationExcluded w ∧ CountedProperty w ∧ ¬ w.holderExempt ∧ ¬ w.corpPropertyDonation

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
영향이 없다(87누377, 98두14228, 99두6651). 계약에서 정한 조건이 사후에 성취되어 대금이 감액된 것(2015두57345 s10),
취득 물건이 멸실된 것(78누204 s14)도 같다.
등기 없는 취득은 2001. 1. 1.부터 시행령 단서(취득 후 법정 기간 안의 해제가 법정 서류로 입증되면 취득이 아니다)가 있다. 그 기간은 30일에서
60일, 취득일이 속하는 달의 말일부터 3개월로 늘었고 해제권에 의한 해제도 든다. 그래서 합의해제·해제권 행사는 그 전이거나, 등기를 했거나, 해제가 취득한 달부터
넉 달째 달 이후여서 어느 기간도 지난 것이 분명할 때만 말한다. 대금 감액은 판결이 말한 대로 등기를 마친 뒤의 것만 말한다. -/
def ClaimStands (w : World) : Prop :=
  w.postAfter = some true ∧
    match w.postEvent with
    | some .agreedRescission | some .conditionOrRight =>
        w.date < 20010101 ∨ w.registeredOwn ∨
          ∃ a p, w.acqDay = some a ∧ w.postDay = some p ∧ monthNo a + 4 ≤ monthNo p
    | some .priceCut => w.registeredOwn
    | some .loss => True
    | none => False

/-- 조문·판례가 시기를 따로 정한 취득의 취득일이 `d`다.
* 발기인의 현물출자: [법리] 발기설립에서 주주 지위를 얻는 설립등기 때 반대급부가 전부 이행되므로(98두7558) 그 부동산을 받는
  회사는 설립등기를 마친 때 사실상 취득한다(2025두33508 s23). 그 전에 등기했으면 등기일이므로(시행령 제20조) 등기가 뒤인 경우만 말한다.
* 정비기반시설의 무상양도: 준공인가되어 관리청에 준공인가통지를 한 때 양도된 것으로 본다(구 도시정비법 제65조 제2항·제4항).
  [법리] 계약일을 상정할 수 없는 무상승계취득이라 그 소유권변동 때가 취득 시기다(2019두53075 s18, s25~s27).
* 점유취득시효: [법리] 시효가 완성되면 그 자체로 사실상의 취득이 있다(2003두13342 s7). 2022. 1. 1.부터는 등기일·등록일이 취득일이므로
  (시행령 제20조 제12항, 2021. 12. 31. 신설) 그 전에 완성된 것만 말한다. -/
def AcquiredOn (w : World) (d : Date) : Prop :=
  match w.timing with
  | some .promoterContribution => w.incorporationDay = some d ∧ ∃ r, w.regDay = some r ∧ d ≤ r
  | some .renewalFacility => w.completionNoticeDay = some d
  | some .prescription => w.prescriptionDone ∧ w.prescriptionDay = some d ∧ d < 20220101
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

/-- [법리] 회사정리법의 정리절차개시결정이 있으면 경영과 재산의 관리·처분권이 관리인에게 전속하여(회사정리법 제53조) 주주권을 행사할
수 없으므로(88누10961), 그 뒤에 비로소 과점주주가 된 사람은 법인을 실질적으로 지배할 지위에 있지 않아 간주취득을 하지 않는다
(92누11138 s8은 사건에 이어 적은 문장이고, 대구지방법원 2013구합10764가 같은 말을 일반 법리로 옮겼다; 지배 요건은 78누333). -/
def ReorgBlocked (w : World) : Prop :=
  w.subject = .shares ∧ ∃ r s, w.reorgDay = some r ∧ w.shareDay = some s ∧ r < s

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
조문은 등기를 마쳤는지를 요건으로 두지 않는다. 1가구 1주택 등의 특례(제15조 제1항 제2호)는 다루지 않는다. -/
def InheritanceRate (w : World) (r : Nat) : Prop :=
  w.subject = .property ∧ w.cause = .inheritance ∧ 20110101 ≤ w.date ∧
    ((w.farmland = some false ∧ r = 28) ∨ (w.farmland = some true ∧ r = 23))

/-- 중과기준세율(1천분의 20) 특례의 취득이다(지방세법 제15조 제2항). 조문이 든 취득 가운데 `Subject`로 가를 수 있는
가액 증가(제2호)와 과점주주(제3호)만 담았다. 나머지 각 호(개수, 외국인 소유 물건, 시설대여 등)는 담지 않았고, 어느 호도 상속을 원인으로 든 것은 없다. -/
def BaseRateSpecial (w : World) : Prop := w.subject = .landCategory ∨ w.subject = .shares

/-- 조합원이 취득한 것으로 보는 부동산이다: 주택조합 등이 조합원용으로 취득하는 조합주택용 부동산(구 지방세법 제105조 제10항, 1997. 10. 1.~).
중소기업협동조합법의 협동조합은 조문의 조합이 아니다. -/
def DeemedMembers (w : World) : Prop := w.unionKind = some .housing ∧ w.memberShare

/-- 비조합원용 토지의 취득 시기를 사용검사일(재건축은 이전고시 다음 날)로 보는 규정이 적용된다(구 시행령 제73조 제5항,
대통령령 제21217호, 2009. 1. 1.~). [법리] 조합원에게서 신탁받아 취득하고 신탁등기를 병행한 토지에만 적용되고, 신탁받은 금전으로 사서
조합 명의로 등기한 토지는 잔금지급일·등기일에 이미 취득했다(2011두532 s16·s17). -/
def InspectionTiming (w : World) : Prop :=
  20090101 ≤ w.date ∧ w.unionSource = some .trustedLand

/-- 제3자에게서 매입하며 이미 취득세를 낸 토지의 면적 전부가 조합원 외의 자에게 귀속된 토지에 든다(그 부분을 다시 신고한 것은 이중이다).
[법리] 신탁받은 토지와 매입한 토지가 하나의 사업부지로 쓰여 실지귀속을 가릴 수 없으면 매입한 토지가 먼저 조합원 외의 자에게
귀속된 것으로 본다(2010두1804 s13). 매입 면적이 귀속 면적을 넘으면 넘는 만큼은 들지 않는다. -/
def PurchasedAllNonMember (w : World) : Prop :=
  w.singleSite = some true ∧ ∃ t n, w.thirdPartyArea = some t ∧ w.nonMemberArea = some n ∧ t ≤ n

/-- 실수요자의 취득이 아니어서 과세대상에서 빠지는 차량 취득이다(시행령 제73조 제6항·제9항). [법리] 제조회사의 제조와 판매회사의
판매용 취득만 빠진다. 판매 목적이 아니면 용도와 관계없이 실수요자다(2004두6426 s7). -/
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
  canClaimConveyance := False
  installmentPaid := False
  ownerAtUsable := False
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
  corpPropertyRescinded := False
  valueIncreased := False
  ownsLand := False
  byReplotting := False
  trustorStatusTransferred := False
  trusteeStripped := False
  trustorFreeRecall := False
  memberShare := False
  nonMemberShare := False
  donationConditioned := False
  stateAcquirer := False

end VJK.LocalTax.Acquisition

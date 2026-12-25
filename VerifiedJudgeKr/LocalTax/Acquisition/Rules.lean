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

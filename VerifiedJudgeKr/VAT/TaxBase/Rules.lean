import VerifiedJudgeKr.Basic

/-!
# 부가가치세 과세표준(구 법 제13조, 현행 제29조): 명제 규칙

조문 원문은 싣지 않는다. 참조(경로·공포번호·sha256)는 `data/statutes/부가가치세법/`의 `index.tsv`,
개정 연혁은 `docs/vat29/versions.md`에 있다. 설계 이유는 `docs/vat29/rules_notes.md`.

세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 판결문의 문장이 직접 말하는 것. 금액의 지급 형태, 날짜, 누가 냈는지 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드, `rules.json`의 `evaluative`): 원자 사실로 풀지 못한 판단.
   판례 파일에서는 `Assessments`에만 쓴다.
3. **법령 규칙**(이 파일의 `def`): 조문을 옮긴 명제. 판례 법리에서 온 요건은 `[법리]`로 표시하고
   출처 판결을 `rules.json`의 `doctrines`에 적는다.

판례 파일은 `¬ Included w`(과세표준에 넣지 않는다), `Included w`(넣는다),
`MethodAllowed w`(과세관청이나 납세자가 쓴 산정 방법이 허용된다) 가운데 하나를 증명한다. 사람 검토 전이다.
-/

namespace VJK.VAT.TaxBase

/-! ## 다툼이 된 금액의 사실상 형태 -/

/-- 금액이 **어떻게 생겼는지**를 적는다. 그 금액이 대가·에누리·장려금 가운데 무엇인지(성격 규정)는 적지 않는다. -/
inductive Item
  /-- 공급받는 자가 그 공급의 값으로 약정한 금액을 냈다. -/
  | agreedPrice
  /-- 공급받는 자가 대금을 제때 내지 않아 덧붙여 낸 돈. -/
  | latePaymentCharge
  /-- 공급자와 상대방 사이의 약정에 따라 대금에서 뺀 금액. -/
  | deductedUnderTerms
  /-- 공급 뒤에 생긴 사유(공급 불이행에 따른 감면 합의 등)로 당초 공급가액에서 뺀 금액. -/
  | reducedByLaterEvent
  /-- 약정 기간을 채우지 않은 상대방에게서, 앞서 깎아 준 금액만큼 받은 돈. -/
  | discountClawback
  /-- 상대방의 의무(원상회복 등) 이행에 갈음해 받은 돈. -/
  | inLieuOfObligation
  /-- 상대방이 넘겨준 원자재를 써서 공급했고, 그 원자재 가액을 총 계약대금에서 빼기로 한 금액. -/
  | materialFromCounterparty
  /-- 공급자가 상대방에게서 공공요금 등을 걷은 돈. -/
  | utilityCharge
  /-- 국가·지방자치단체가 준 보조금. -/
  | publicGrant
  /-- 대금과 함께 받은 종업원 몫의 돈(봉사료). -/
  | tip
  /-- 제3자가 자기 부담으로 고객에게 준 포인트를 고객이 쓰고, 그 금액을 제3자가 공급자에게 냈다.
  공급자가 앞선 거래에서 적립해 주고 비용을 댄 점수는 `deductedUnderTerms`다. -/
  | paidByThirdPartyForCustomer
  /-- 다른 사업자가 적립해 준 점수를 고객이 쓰고, 공급자가 그 금액을 제3자에게서 보전받았다. -/
  | reimbursedThirdPartyPoints
  /-- 보세구역에서 공급한 재화를 공급받는 자가 수입해, 수입 과세표준에 들어간 금액. -/
  | bondedImportBase
  /-- 특수관계자에게 공급한 대가와 시가의 차액. -/
  | gapToRelatedParty
  /-- 고객이 점수(포인트)를 쓰고 그만큼 덜 낸 금액. 누가 언제 적립해 준 점수인지는 `accruedInFirstTrade`가 말한다. -/
  | redeemedPoints
  /-- 골프회원권 등 시설이용권을 넘기고 받은 대금 가운데 일정기간 뒤 발행회사에서 돌려받을 입회보증금에 상당하는 금액. -/
  | depositPartOfMembershipPrice
  /-- 공급받는 자가 낸 대금 가운데, 공급자의 부탁으로 수금을 대행한 제3자가 공급자와의 약정에 따라 가진 금액. -/
  | keptByCollector
  /-- 공급자가 이용객에게서 시설 이용료와 함께 받은, 그 시설에서 일하는 사람(캐디 등) 몫의 돈.
  그 사람이 공급자의 종업원인지 독립한 사업자인지는 적지 않는다. -/
  | collectedForWorkers
  /-- 공급자가 부담금 등에 상당하는 금액을 판매대금에 덧붙여 받은 돈. 누가 낼 부담금인지는 `levyOwedBySupplier`가 말한다. -/
  | levyAddedToPrice
  /-- 임대하면서 미리 한꺼번에 받은 돈에서 다달이 떼어 내는 금액. 임대가 끝나면 남은 돈을 돌려주는지는
  `refundedAtEnd`가 말한다. -/
  | monthlyOffsetOfLumpSum
  deriving Repr, DecidableEq

/-! ## 산정 방법 -/

/-- 산정 방법이 문제되는 국면. -/
inductive Setting
  /-- 금전 외의 대가를 받았다(교환·현물). -/
  | nonMoneyConsideration
  /-- 토지와 그 위의 건물을 함께 공급했다. -/
  | landWithBuilding
  /-- 특수관계자에게 토지 등을 낮은 대가로 또는 거저 빌려주어 시가를 정해야 한다. -/
  | relatedLease
  /-- 특수관계자에게 부동산을 팔아(분양해) 시가를 정해야 한다. -/
  | relatedSale
  deriving Repr, DecidableEq

/-- 과세관청 또는 납세자가 쓴 산정 방법. -/
inductive Basis
  /-- 공급한 재화·용역의 시가. -/
  | suppliedValue
  /-- 대가로 받은 물건·용역의 가액. -/
  | receivedValue
  /-- 공급한 건설용역의 공사비 총액. -/
  | constructionCostOfSupplied
  /-- 지방세법상 과세시가표준액에 비례한 안분. -/
  | apportionByStandardValue
  /-- 지상 건물의 임대료에 건물·토지 시가표준액의 비율을 곱해 토지 임대료를 계산하는 산식. -/
  | buildingRentFormula
  /-- 감정평가법인의 감정가액. -/
  | appraisal
  /-- 다른 거래(다른 점포의 분양, 전대차 등) 하나의 가격을 그대로 가져온 것. -/
  | otherDealPrice
  deriving Repr, DecidableEq

/-! ## 사실 -/

structure World where
  /-- 공급(또는 과세기간)의 날짜. 판결문에 없으면 0. -/
  date : Date
  item : Item
  -- 약정 차감
  /-- 공급가액에서 직접 빼고 나머지만 받았다. -/
  directlyDeducted : Option Bool
  /-- 그 공급의 조건(가입·이용 약정, 결제 방법, 약정대로 공급하지 못한 사정 등)을 이유로 뺐다. -/
  tiedToSupplyTerms : Option Bool
  /-- 공급 뒤에 외상 대금의 미수금을 결제받거나 약정기일 전에 영수하면서 깎아 준 금액이다. -/
  settlementDiscount : Option Bool
  /-- 차감 사유(감면 합의 등)가 생긴 과세기간. `연도 * 10 + 기`. -/
  reasonPeriod : Nat
  /-- 다투는 처분의 과세기간. -/
  taxPeriod : Nat
  -- 위약·할인 회수
  /-- 돈을 받은 사업자가 앞서 할인한 그 공급을 한 사업자다. -/
  claimantSuppliedDiscounted : Option Bool
  /-- 돈을 받은 사업자가 상대방에게 그 돈에 해당하는 용역·재화를 주었다. -/
  renderedForIt : Option Bool
  -- 공공요금
  /-- 임료·대가와 구분해 함께 받았다. -/
  billedApartFromPrice : Option Bool
  /-- 걷은 금액이 상대방 몫의 실제 요금이다(사용량·안분. 정액·자체 기준이면 `false`). -/
  collectedIsActualCharge : Option Bool
  -- 국고보조금
  /-- 공급자가 그 보조사업의 수행자다. -/
  supplierRunsSubsidizedProject : Option Bool
  /-- 보조금이 공급과 직접 관련되지 아니한다. -/
  notTiedToSupply : Option Bool
  -- 봉사료
  /-- 세금계산서 등에 대가와 구분해 적었다. -/
  statedSeparately : Option Bool
  /-- 공급자가 자기 수입금액으로 계상했다. -/
  bookedAsRevenue : Option Bool
  /-- 봉사료를 종업원에게 지급한 사실이 확인된다. -/
  paidToStaffConfirmed : Option Bool
  -- 연체료
  /-- 연체료가 공급가액 × 1만분의 5 × 지연일수 이내다. -/
  lateChargeWithinLimit : Option Bool
  -- 보세구역
  /-- 공급받는 자가 그 재화를 수입했다. -/
  recipientImports : Option Bool
  /-- 세관장이 그 수입에 대해 부가가치세를 징수했다. -/
  customsCollected : Option Bool
  -- 산정 방법
  setting : Setting
  basis : Basis
  /-- 토지와 건물의 가액을 계약서·세금계산서·장부에 구분해 적었다. -/
  recordedSeparately : Option Bool
  /-- 그 감정이 부동산의 위치·주위환경·이용상황·인접 지역의 사례 등을 참작해 산정되었다. -/
  appraisalUsedLocalFactors : Option Bool
  /-- [평가] 그 감정가액이 객관적이고 합리적인 방법으로 산정되었다. -/
  appraisalReasonable : Prop
  -- 평가적 원시 술어
  /-- [평가] 약정으로 깎아 준 금액에 상당하는 재화의 사용·소비가 영이 재화의 공급으로 보는 자가공급이다
  (구 법 제6조 제2항, 시행령 제15조 제1항: 면세사업에 쓰는 재화, 비영업용 소형승용차와 그 유지 재화). -/
  selfUsedDiscountedGoods : Prop
  /-- [평가] 특수관계 없는 자 사이의 정상적인 거래 실례가 없다. -/
  noComparable : Prop
  /-- [평가] 그 구분 기재가 허위이거나 누락이 있다고 과세관청이 밝혔다. -/
  recordShownFalse : Prop
  /-- [평가] 조세 부담을 부당하게 감소시킬 것으로 인정되는, 시가보다 낮은 대가다(영 제52조 제1항, 2002-01-01 전에는 "현저하게 낮은"; 현행 법 제29조 제4항). -/
  unfairlyLow : Prop
  -- 2027-01 규칙 추가에서 더한 사실
  /-- 그 점수는 공급자 또는 공급자와 업무제휴를 맺은 사업자가 앞선(1차) 거래에서 고객에게 적립해 준 것이고, 그 약정에 따라
  다음(2차) 거래의 결제대금에서 뺐다. 거래와 상관없이 준 점수면 `some false`. -/
  accruedInFirstTrade : Option Bool := none
  /-- 시설이용권을 넘긴 사람이 그것을 분양받거나 사들였던 사람이다(시설을 운영하는 발행회사가 아니다). -/
  resoldByHolder : Option Bool := none
  /-- 공급자와 공급받는 자가 그 금액을 대금에 넣어 값을 정했다. -/
  agreedInPrice : Option Bool := none
  /-- 그 부담금을 법령상 내야 하는 사람이 공급자다(`some true`) / 공급받는 자다(`some false`). -/
  levyOwedBySupplier : Option Bool := none
  /-- 임대가 끝나면 미리 받은 돈(의 남은 부분)을 돌려준다. -/
  refundedAtEnd : Option Bool := none
  /-- 가격을 가져온 다른 거래가 위치·구조·면적·용도·시기 또는 임차인이 지는 비용과 책임에서 문제된 거래와 다르다
  (구체적인 차이가 있다는 인정). -/
  otherDealDiffers : Option Bool := none
  /-- 다른 거래의 가격을 가져오면서 그 차이를 반영해 고쳤다. 가격을 그대로 썼으면 `some false`. -/
  differenceAdjusted : Option Bool := none

/-- 뒤 개정 때문에 이 규칙이 결론을 모르는 부분. 값이 감춰져 있어 긍정도 부정도 증명되지 않는다(공리가 아니다).
`amendment`는 그 개정의 공포번호다. 사건의 가정으로 받지 않는다. -/
opaque Undetermined (amendment : String) (w : World) : Prop

/-! ## 과세표준에 넣는가 (구 법 제13조 제1항·제2항, 영 제48조; 현행 법 제29조) -/

/-- [법리 `passThrough`] 상대방이 낼 공공요금을 대가와 구분해 함께 받아 납부를 대행했을 뿐이다. -/
def PassThrough (w : World) : Prop :=
  w.billedApartFromPrice = some true ∧ w.collectedIsActualCharge = some true

/-- 에누리액(법 제13조 제2항 제1호, 영 제52조 제2항; 현행 법 제29조 제5항 제1호).
공급조건에 따라 통상의 대가에서 직접 깎은 금액. [법리 `discountAnyTime`] 깎는 사유가 공급 뒤에 생겨도 같고,
사유가 생긴 과세기간의 공급가액에서 뺀다(`Included`의 `reducedByLaterEvent`).
2006-12-31까지는 공급 후 할인액을 과세표준에서 공제하지 않았다(법 제13조 제3항, 영 제52조 제3항: 미수금 결제나
약정기일 전 영수에 따른 할인). 2007-01-01부터는(법률 8142호) 그 할인액도 뺀다(법 제13조 제2항 제6호). -/
def DiscountExcluded (w : World) : Prop :=
  w.directlyDeducted = some true ∧ w.tiedToSupplyTerms = some true ∧
    (w.settlementDiscount = some false ∨ 20070101 ≤ w.date)

/-- 연체료를 과세표준에 넣는 유일한 구간: 1999년 공급분의 한도 초과액.
법 제13조 제2항 제5호(법률 5585호, 1999-01-01 시행)는 "대통령령이 정하는" 연체이자를 빼고, 영 제48조 제9항
(대통령령 15973호)은 공급가액 × 1만분의 5 × 지연일수 이내로 정했다. 2000-01-01부터는(법률 6049호,
대통령령 16661호) 한도가 없다. 1999년 전에는 [법리 `notConsideration`]으로 넣지 않는다. -/
def LateChargeInBase (w : World) : Prop :=
  19990101 ≤ w.date ∧ w.date < 20000101 ∧ w.lateChargeWithinLimit = some false

/-- 국고보조금 제외(법 제13조 제2항 제4호). [법리 `grantNeedsPerformer`] 공급자가 보조사업의 수행자여야 한다.
2013-07-01부터는 "공급과 직접 관련되지 아니하는" 것만 뺀다(법 제29조 제5항 제4호). -/
def GrantExcluded (w : World) : Prop :=
  w.supplierRunsSubsidizedProject = some true ∧ (w.date < 20130701 ∨ w.notTiedToSupply = some true)

/-- 봉사료 제외(영 제48조의 봉사료 항, 1984-10-05 대통령령 11522호부터): 구분 기재하고 수입에 넣지 않았다.
2001-01-01부터(대통령령 17041호)는 종업원에게 지급한 사실이 확인되어야 한다. -/
def TipExcluded (w : World) : Prop :=
  19841005 ≤ w.date ∧ w.statedSeparately = some true ∧ w.bookedAsRevenue = some false ∧
    (w.date < 20010101 ∨ w.paidToStaffConfirmed = some true)

/-- 제3자적립 점수의 보전금액을 넣는 영 제61조 제1항 제9호 나목(2017-04-01 시행)의 위임 근거.
[법리 `mileageDelegation`] 2018-01-01 시행 법률 15223호의 제29조 제3항 제6호부터 있다. -/
def MileageRuleInForce (w : World) : Prop :=
  20180101 ≤ w.date

/-- 구분해 대신 받은 돈: 거래상대방이 낼 돈을 대가와 구분해 받았다. [법리 `passThrough`]는 공공요금에 관한 것이고
"그가 부담하는" 공공요금일 것과 "대가와 구분하여" 받을 것을 요구한다. 다른 돈에도 이 두 요건은 적어도 필요하다고 본다
(포함 여부의 원칙은 영 제48조 제1항: 명목 여하에 불구하고 대가관계에 있는 모든 금전적 가치). -/
def SeparatelyCollected (w : World) : Prop := w.billedApartFromPrice = some true

/-- 다툼이 된 금액을 과세표준(공급가액)에 넣는다. 각 갈래의 근거:
* 약정한 값: 법 제13조 제1항 제1호, 영 제48조 제1항(명목 여하에 불구하고).
  공급자가 그 값에서 따로 쓴 비용(경품 등)은 빼지 않는다: 비용 공제 규정이 없고, 장려금 등은
  과세표준에서 공제하지 않는다(법 제13조 제3항).
* 약정 차감: 에누리액이면 넣지 않는다. [법리 `pointDiscount`] 1차 거래에서 적립해 준 점수만큼 2차 거래 대금에서
  공제한 금액은 제휴사 사이의 정산금이 있어도 에누리액이다. 다만 깎아 준 몫을 공급자가 자기 사업에 직접
  사용·소비한 것(법 제6조 제2항 자가공급)이면 그 몫은 다시 과세표준에 든다. 영이 정하는 자가공급의 범위(영 제15조 제1항)는 판단
  술어 안에서 본다. 마일리지 상당액을 과세표준에 넣는다는 영 제48조
  제13항(→ 제61조 제4항)은 법률의 에누리 범위를 바꾸지 못한다.
* 연체료: 위 `LateChargeInBase`.
* 상대방이 넘긴 원자재 [법리 `suppliedMaterial`], 의무 이행에 갈음한 돈 [법리 `notConsideration`].
* 할인 회수 [법리 `clawback`], 공공요금 [법리 `passThrough`].
* 수입 과세표준: 영 제48조 제7항(→ 제8항). 2001-01-01 시행 대통령령 17041호부터 세관장의 징수를 요건으로 한다.
* 특수관계 저가 공급의 차액: 부당하게 낮은 대가면 시가가 과세표준이다(법 제13조 제1항 제3호).
* 제3자가 고객 대신 낸 돈: 공급의 대가로 받은 금전이다(제13조 제1항 제1호).
* 점수를 써서 덜 낸 금액 [법리 `pointDiscount`]: 1차 거래에서 적립해 준 점수면 에누리액이다. 2018-01-01부터의 공급에는
  쓰지 않는다(법률 15223호의 제3자적립 마일리지). 그 밖의 점수(복지포인트 등)는 이 규칙이 정하지 않는다.
* 회원권 대금 속 입회보증금 [법리 `membershipResale`]: 분양받거나 양수한 자가 다시 넘기면 대금 총액이 과세표준이다.
  발행회사가 받는 입회보증금은 정하지 않는다.
* 수금 대행자가 가진 금액 [법리 `collectorFee`]: 대금에 넣어 값을 정했으면 공급자가 받을 대가다. 대행자가 가진 것은 공급자가
  수금 용역의 값을 치른 것이다. 대금에 넣지 않은 돈은 정하지 않는다.
* 일하는 사람 몫의 돈: 영 제48조 제1항이 원칙이다. 봉사료 제외(`TipExcluded`)도, 구분해 대신 받은 것(`SeparatelyCollected`)도
  아니면 넣는다. 구분해 받았으면 넣지 않는다는 뜻이 아니라 넣는다고 말하지 않는 것이어서, 그때는 정하지 않는다.
* 덧붙여 받은 부담금: [법리 `passThrough`]의 예외는 상대방이 낼 돈을 대신 받은 때다. 공급자 자신이 낼 부담금이면 영 제48조
  제1항에 따라 넣는다. 상대방이 낼 부담금은 정하지 않는다.
* 한꺼번에 받은 돈에서 다달이 떼는 금액: 돌려주지 않으면 전세금·임대보증금이 아니어서 영 제49조의2 제1항(건설비 상당액을
  보증금으로 보지 않는 후문 포함)이 아니라 법 제13조 제1항 제1호에 따른다. 돌려주는 돈은 정하지 않는다. -/
def Included (w : World) : Prop :=
  match w.item with
  | .agreedPrice => True
  | .latePaymentCharge => LateChargeInBase w
  | .deductedUnderTerms => ¬ DiscountExcluded w ∨ w.selfUsedDiscountedGoods
  | .reducedByLaterEvent => ¬ (DiscountExcluded w ∧ w.reasonPeriod ≤ w.taxPeriod)
  | .discountClawback => w.claimantSuppliedDiscounted = some true
  | .inLieuOfObligation => w.renderedForIt = some true
  | .materialFromCounterparty => False
  | .utilityCharge => ¬ PassThrough w
  | .publicGrant => ¬ GrantExcluded w
  | .tip => ¬ TipExcluded w
  | .paidByThirdPartyForCustomer => True
  | .reimbursedThirdPartyPoints => MileageRuleInForce w
  | .bondedImportBase =>
      ¬ (w.recipientImports = some true ∧ (w.date < 20010101 ∨ w.customsCollected = some true))
  | .gapToRelatedParty => w.unfairlyLow
  | .redeemedPoints =>
      ¬ (w.accruedInFirstTrade = some true ∧ w.date < 20180101) ∧ Undetermined "점수" w
  | .depositPartOfMembershipPrice => w.resoldByHolder = some true ∨ Undetermined "입회보증금" w
  | .keptByCollector => w.agreedInPrice = some true ∨ Undetermined "수금 대행" w
  | .collectedForWorkers => ¬ TipExcluded w ∧ (¬ SeparatelyCollected w ∨ Undetermined "대신 받은 돈" w)
  | .levyAddedToPrice => w.levyOwedBySupplier = some true ∨ Undetermined "부담금" w
  | .monthlyOffsetOfLumpSum => w.refundedAtEnd = some false ∨ Undetermined "보증금" w

/-! ## 산정 방법이 허용되는가 -/

/-- 다른 거래의 가격을 시가로 쓸 여지가 있다(필요조건): 조건이 다른데도 차이를 반영하지 않은 것이 아니어야 한다.
이것만으로 시가가 된다고 말하지는 않는다. -/
def OtherDealUsable (w : World) : Prop :=
  ¬ (w.otherDealDiffers = some true ∧ w.differenceAdjusted = some false) ∧ Undetermined "다른 거래의 가격" w

/-- * 금전 외 대가: 공급한 것의 시가(법 제13조 제1항 제2호). 2012-02-02부터(대통령령 23595호, 영 제50조 제1항
  제2호) 공급한 것의 거래가격이 없으면 대가로 받은 것의 가격도 시가다. 그 다음 순위의 산식·감정가(제3호)는 옮기지 않았다. [법리 `constructionValue`] 대가를 금전 외로 받은
  건설용역의 시가는 공사비 총액이다.
* 토지·건물: 구분이 불분명할 때만 과세시가표준액으로 안분한다(영 제48조의2 제3항 단서).
  [법리 `separateRecord`] 구분해 적었으면 허위·누락이 밝혀지지 않는 한 불분명하지 않다.
  2019-01-01부터의 예외(구분 가액이 안분액과 30% 이상 차이 나면 안분, 법률 16101호)는 옮기지 않았다.
* 특수관계 임대: 시가는 정상거래에서 형성되는 가격이다(영 제50조 제1항, 제52조).
  [법리 `appraisalFallback`] 그런 거래 실례가 없으면 위치·환경 등을 참작해 객관적이고 합리적인 방법으로 산정한
  감정가액도 시가로 볼 수 있다.
  [법리 `rentFormula`] 건물 임대료에 비례하는 산식은 그 가격을 구하는 합리적 방법이 아니다.
* 다른 거래의 가격(특수관계 임대·매매): [법리 `otherDeal`] 시가는 위치·용도·면적·이용상황 등을 참작해 정한다. 조건이 다른
  거래의 가격을 그 차이를 전혀 반영하지 않고 그대로 쓰면 허용되지 않는다. 차이가 없거나 반영했으면 시가로 볼 수 있는지는
  정하지 않는다(다른 요건이 남는다). -/
def MethodAllowed (w : World) : Prop :=
  match w.setting with
  | .nonMoneyConsideration =>
      w.basis = .suppliedValue ∨ w.basis = .constructionCostOfSupplied ∨
      (w.basis = .receivedValue ∧ 20120202 ≤ w.date ∧ w.noComparable)
  | .landWithBuilding =>
      (w.recordedSeparately = some false ∨ w.recordShownFalse) ∧
      (w.basis = .apportionByStandardValue ∨
        (w.basis = .appraisal ∧ 19910101 ≤ w.date ∧ Undetermined "13199" w))
  | .relatedLease =>
      w.basis = .suppliedValue ∨
      (w.basis = .appraisal ∧ w.noComparable ∧ w.appraisalUsedLocalFactors = some true ∧
        w.appraisalReasonable) ∨
      (w.basis = .otherDealPrice ∧ OtherDealUsable w)
  | .relatedSale =>
      w.basis = .suppliedValue ∨ (w.basis = .otherDealPrice ∧ OtherDealUsable w) ∨
      (w.basis ≠ .suppliedValue ∧ w.basis ≠ .otherDealPrice ∧ Undetermined "특수관계 매매" w)

/-- 가정의 무모순 확인에 쓰는 바탕 모델. -/
def World.base : World where
  date := 0
  item := .agreedPrice
  directlyDeducted := none
  reasonPeriod := 0
  taxPeriod := 0
  claimantSuppliedDiscounted := none
  tiedToSupplyTerms := none
  settlementDiscount := none
  customsCollected := none
  renderedForIt := none
  billedApartFromPrice := none
  collectedIsActualCharge := none
  supplierRunsSubsidizedProject := none
  notTiedToSupply := none
  statedSeparately := none
  bookedAsRevenue := none
  paidToStaffConfirmed := none
  lateChargeWithinLimit := none
  recipientImports := none
  setting := .nonMoneyConsideration
  basis := .suppliedValue
  recordedSeparately := none
  appraisalUsedLocalFactors := none
  selfUsedDiscountedGoods := False
  noComparable := False
  recordShownFalse := False
  unfairlyLow := False
  appraisalReasonable := False

end VJK.VAT.TaxBase

import VerifiedJudgeKr.Basic

/-!
# 소득 구분: 사업·근로·기타·이자·배당·양도 (소득세법 제16조~제21조와 구법 대응 조문)

조문 원문은 싣지 않는다. 참조는 `data/statutes/소득세법/`(index.tsv의 sha256)와 `docs/pit20/rules.json`,
버전 경계는 `docs/pit20/versions.md`, 설계 이유는 `docs/pit20/rules_notes.md`에 있다.

1. 원자 사실(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것.
2. 평가적 원시 술어(`Prop` 필드): 원자 사실로 풀지 못한 판단. 판례 파일의 `Assessments`에만 쓴다.
3. 법령 규칙과 판례 법리(`[법리]`)를 옮긴 `def`.

`laborConsideration`·`closelyTied`는 근로소득의 정의 그 자체다. 규칙 구조를 위해 두지만
(이것이 없으면 다른 경로가 모두 막힌 것만으로 `¬ EmploymentIncome`이 나온다), 판례 파일에서 전제로 받지 않는다.
사례금(제21조 제1항 제17호)은 요건이 정의 하나뿐이라 규칙을 두지 않는다.
-/

namespace VJK.PIT.IncomeClass

/-! ## 원자 사실의 어휘 -/

/-- 귀속 시기가 속하는 법 체계. -/
inductive Era
  /-- 법률 제2705호(1975. 1. 1.)부터 1995년까지. -/
  | y1975
  /-- 법률 제4803호(1996. 1. 1.)부터 2000년까지. -/
  | y1996
  /-- 법률 제6292호(2001. 1. 1.) 이후. -/
  | y2001
  deriving Repr, DecidableEq

/-- 영위하는 사업 또는 문제 된 활동의 업종(사실). -/
inductive Industry
  | finance
  | publishing
  | retail
  | rental
  | livestock
  | entertainment
  | professional
  | brokerage
  deriving Repr, DecidableEq

/-- 문제 된 양도의 목적물(사실). -/
inductive Asset
  | landBuilding
  /-- 대금 청산 전의 부동산 매수인 지위. -/
  | buyerPosition
  /-- 임지와 그 지상 임목. -/
  | landWithTimber
  deriving Repr, DecidableEq

/-- 문제 된 사행행위의 수단(사실). -/
inductive Game
  | slotMachine
  | other
  deriving Repr, DecidableEq

/-- 지급받은 돈·이익의 내용(사실). -/
inductive Payment
  /-- 채권·증권의 이자나 예금의 이자. -/
  | bondOrDepositInterest
  /-- 이자부 소비대차의 변제기 이내 약정이율에 의한 돈. -/
  | agreedInterestWithinMaturity
  /-- 금전채무의 이행지체로 인한 지연손해금. -/
  | delayDamages
  /-- 계약 해제에 따라 손해배상 명목으로 받기로 한 돈. -/
  | terminationSettlement
  /-- 수탁보증인 구상권 등의 법정이자. -/
  | statutoryInterest
  /-- 사업장 수용·폐업에 따른 영업손실·폐업 보상금(자산 대가가 아닌 것). -/
  | closureCompensation
  /-- 매입 거래에 붙어 받은 장려금·적립금. -/
  | purchaseReward
  /-- 인쇄용 필름 등 사업용 물건을 복제해 넘기고 받은 대금. -/
  | copySale
  /-- 법인 자산 등을 무상·저가로 이용해 얻은 이익. -/
  | assetUseBenefit
  /-- 금원 자체(차입금 반환 명목 등)를 지급받음. -/
  | moneyItself
  /-- 주식매수선택권 행사이익. -/
  | stockOptionGain
  | gamblingGain (game : Game)
  deriving Repr, DecidableEq

/-- 의무가 생긴 원인(사실). -/
inductive Origin
  | contract
  | litigationSettlement
  deriving Repr, DecidableEq

/-- 지체된 본래 채권의 내용(사실). -/
inductive Claim
  | retirementPay
  | salePrice
  deriving Repr, DecidableEq

/-- 법인세법에 따른 소득처분(사실). -/
inductive Disposition
  | bonus
  | dividend
  deriving Repr, DecidableEq

/-- 업무에 쓰라고 준 돈의 이름(사실). -/
inductive ExpenseName
  /-- 기밀비 -/
  | confidential
  /-- 판공비 또는 업무추진비 -/
  | businessPromotion
  /-- 교제비 -/
  | entertainment
  | other
  deriving Repr, DecidableEq

structure World where
  era : Option Era := none
  -- 지급받은 사람이 지급 법인에 근로를 제공했는가
  laborProvided : Option Bool := none
  -- 법인의 대표이사 또는 실질적 경영자인가
  insider : Option Bool := none
  -- 법인의 돈을 유출·횡령해 자신에게 귀속시켰는가(자신에게 지급되게 한 것 포함)
  divertedToSelf : Option Bool := none
  -- 업무에 쓰라고 받은 돈의 이름들(여러 이름으로 받았으면 모두 적는다)
  expenseNames : List ExpenseName := []
  -- 업무를 위해 사용한 것을 보이는 자료가 있는가
  workUseShown : Option Bool := none
  disposition : Option Disposition := none
  optionGrantedInService : Option Bool := none
  exercisedInService : Option Bool := none
  exercisedAfterRetirement : Option Bool := none
  exerciseYear : Option Nat := none
  industry : Option Industry := none
  transferred : Option Asset := none
  payment : Option Payment := none
  -- 물건이 영위하는 사업에 제공되던 것인가
  usedInBusiness : Option Bool := none
  -- 장려금·적립금이 그 사업에서 파는 물건을 사들이면서 매입대금에 비례해 붙은 것인가
  rewardOnBusinessPurchase : Option Bool := none
  -- 물건을 판 거래상대방이 제3자(카드회사 등)에게 수수료를 내고, 그 제3자가 장려금·적립금을 주었는가
  paidThroughThirdParty : Option Bool := none
  shareholder : Option Bool := none
  -- 거래가 가장행위라는 과세관청의 주장이 증거가 없어 받아들여지지 않았다(소송상 사실)
  shamNotProven : Bool := false
  -- 사외유출된 법인 소득이 그 사람에게 현실적으로 귀속되었는가(법원의 사실인정)
  outflowAttributed : Option Bool := none
  origin : Option Origin := none
  claim : Option Claim := none
  -- 지급 법인과의 관계가 주주일 뿐이라고 적혀 있는가(판결문 표현 "주주에 불과한")
  onlyShareholder : Option Bool := none
  -- 그 계약이 깨져 현실적으로 입은 손해의 액수. 무엇이 현실적인 손해인지는 법원의 평가여서 전제로 받을 때는 판단으로 받는다
  creditedLoss : Option Won := none
  -- 그 계약이 깨져 손해배상으로 받은 금액
  received : Option Won := none
  returned : Option Won := none
  paidInTotal : Option Won := none
  specialRelation : Option Bool := none
  -- 평가적 원시 술어
  laborConsideration : Prop := False
  closelyTied : Prop := False
  profitPurpose : Prop := False
  continuity : Prop := False
  silvicultureBusiness : Prop := False
  separateTradeObject : Prop := False
  fixedAssetTransfer : Prop := False
  providedByCounterparty : Prop := False
  beyondPerformanceLoss : Prop := False
  rootedInPropertyContract : Prop := False
  clearlyForBusiness : Prop := False
  specialCircumstance : Prop := False

def World.base : World := {}

variable (w : World)

/-! ## 근로소득 (구 제21조 제1항, 제20조 제1항) -/

/-- 일반 경로. 법 제20조 제1항(구 제21조 제1항 제1호 (가)목) "근로의 제공으로 인하여 받는" 급여.
[법리 labor_scope] 근로와 대가관계 있는 경제적 이익, 또는 근로를 전제로 밀접히 관련된 급여(2007두1941).
두 갈래 모두 근로가 전제다. 지급 법인의 주주일 뿐인 사람이 받은 것은 근로의 제공으로 인하여 받는 것이 아니다. -/
def PaidForLabor : Prop :=
  w.laborProvided = some true ∧ w.onlyShareholder ≠ some true ∧ (w.laborConsideration ∨ w.closelyTied)

/-- 「법인세법」에 따라 상여로 처분된 금액. 구 법 제21조 제1항 제1호 (다)목(1975~), 법 제20조 제1항. -/
def BonusDisposed : Prop := w.disposition = some .bonus

/-- 시행령 제38조 제1항 제1호의 "기밀비(판공비를 포함한다)·교제비 기타 이와 유사한 명목"에 드는 이름.
[법리 expense_title] 업무추진비는 판공비의 다른 이름이다: 임직원에게 업무를 수행하는 데 드는 비용 명목으로 주는
"이른바 판공비 또는 업무추진비"(2007도5899, 2011도524, 2014도3112). -/
def OfficialExpense : ExpenseName → Prop
  | .confidential | .businessPromotion | .entertainment => True
  | .other => False

/-- 받은 돈이 모두 기밀비·교제비 기타 이와 유사한 명목이다. -/
def ExpenseTitled : Prop :=
  w.expenseNames ≠ [] ∧ ∀ n ∈ w.expenseNames, OfficialExpense n

/-- 기밀비·교제비 기타 이와 유사한 명목으로 받고 업무 사용이 분명하지 아니한 급여.
시행령 제38조 제1항 제1호(1996~), 구 시행령 제43조 제1호(1975~1995). -/
def UnaccountedExpense : Prop :=
  w.era.isSome = true ∧ w.laborProvided = some true ∧ ExpenseTitled w ∧ w.workUseShown = some false

/-- [법리] 대표이사·실질적 경영자가 사외유출해 자신에게 귀속시킨 금원 중 법인 사업에 쓴 것이 분명하지
아니한 것은 상여 내지 임시적 급여다. "특별한 사정이 없는 한"은 담지 않는다. -/
def DivertedByInsider : Prop :=
  w.insider = some true ∧ w.divertedToSelf = some true ∧ ¬ w.clearlyForBusiness

/-- 임원등의 재직 중 주식매수선택권 행사이익. 시행령 제38조 제1항 제17호(대통령령 제17825호, 2003. 1. 1.). -/
def InServiceOption : Prop :=
  w.laborProvided = some true ∧ w.payment = some .stockOptionGain ∧ w.exercisedInService = some true ∧
  ∃ y, w.exerciseYear = some y ∧ 2003 ≤ y

def EmploymentIncome : Prop :=
  PaidForLabor w ∨ BonusDisposed w ∨ UnaccountedExpense w ∨ DivertedByInsider w ∨ InServiceOption w

/-! ## 사업소득 (구 제20조 제1항, 제19조 제1항) -/

/-- 업종이 정해질 수 있는 활동: 영위 업종이 있거나, 부동산을 판매했다.
부동산매매업은 구 시행령 제36조 제3호(~1995), 시행령 제34조(한국표준산업분류).
[법리 buyer_position] 대금 청산 전의 매수인 지위 양도도 부동산공급업에 든다(2010두29192). -/
def Trade : Prop :=
  w.industry.isSome = true ∨ w.transferred = some .landBuilding ∨ w.transferred = some .buyerPosition

/-- [법리 business_test] 영리 목적과 사업활동으로 볼 수 있는 계속성·반복성(2009. 12. 31. 개정 전 판례,
2010년 이후 법 제19조 제1항 제20호의 문언). 두 요건을 모두 요구한다. -/
def BusinessActivity : Prop := Trade w ∧ w.profitPurpose ∧ w.continuity

/-- [법리 finance_interest] 금융업을 영위하는 법인이 받는 채권·증권·예금의 이자는 사업소득이다
(구 법 제17조 제1항, 제20조 제1항 제8호, 구 시행령 제36조·제39조). -/
def FinanceInterest : Prop := w.industry = some .finance ∧ w.payment = some .bondOrDepositInterest

/-- [법리 closure_compensation] 사업장 수용·폐업으로 받는 보상금 중 자산 대가가 아닌 손실보상금은 그 사업의 사업소득이다. -/
def ClosureIncome : Prop := w.industry.isSome = true ∧ w.payment = some .closureCompensation

/-- 거래상대방으로부터 받는 장려금 기타 이와 유사한 금액. 시행령 제51조 제3항 제2호.
[법리] 제3자를 통해 간접으로 받는 것도 사업 관련이면 포함한다. -/
def CounterpartyIncentive : Prop :=
  w.industry.isSome = true ∧ w.payment = some .purchaseReward ∧ w.providedByCounterparty

/-- [법리 indirect_incentive_scope] 2014두205 s16: 시행령 제51조 제3항 제2호는 사업과 관련된 수입금액(제5호)의 한 경우를 정한 것이므로,
거래상대방에게서 직접 받는 장려금뿐 아니라 제3자를 통하여 간접으로 받는 것도 그 사업과 관련된 것인 이상 든다.
"사업과 관련된 것"은 그 사업에서 파는 물건을 사들이면서 매입대금에 비례해 받은 때에만 인정한다. -/
def IndirectIncentive : Prop :=
  w.industry.isSome = true ∧ w.payment = some .purchaseReward ∧ w.rewardOnBusinessPurchase = some true ∧
  w.paidThroughThirdParty = some true

def BusinessIncome : Prop :=
  BusinessActivity w ∨ FinanceInterest w ∨ ClosureIncome w ∨ CounterpartyIncentive w ∨ IndirectIncentive w

/-! ## 이자·배당·양도 -/

/-- 구 제17조 제1항(~1995), 제16조 제1항. 금융업의 금융업 소득은 제외한다(`FinanceInterest`).
[법리 agreed_interest] 이자부 소비대차의 변제기 이내 약정이율에 의한 돈은 지연손해금이 아니라 이자다.
약정이 가장행위이면 이 갈래는 서지 않는다. 가장행위는 그것을 주장하는 과세관청이 증명한다(99두11936).
그래서 ¬가장행위를 사실로 받지 않고, 주장이 증명되지 않았다는 것을 받는다. -/
def InterestIncome : Prop :=
  (w.payment = some .bondOrDepositInterest ∧ w.industry ≠ some .finance) ∨
  (w.payment = some .agreedInterestWithinMaturity ∧ w.shamNotProven = true)

/-- [법리 outflow_dividend] 출자자가 사외유출된 법인 소득을 확정적으로 귀속시켰으면 특별한 사정이 없는 한
배당소득으로 추인한다(2018두128). "특별한 사정"은 `specialCircumstance`이고, 없다는 말이 판결문에 없으면
목표의 가정으로 드러낸다. 법인세법상 배당처분액(구 제18조, 제17조)도 포함한다. -/
def DividendIncome : Prop :=
  (w.shareholder = some true ∧ w.outflowAttributed = some true ∧ ¬ w.specialCircumstance) ∨ w.disposition = some .dividend

/-- 임지와 임목의 양도 전부가 양도소득인 경우. 법 제19조 제1항(임업), 시행령 제51조 제8항, 법 제94조 제1항.
[법리 timber_with_land] 사업성 있는 육림활동이 없고 임목이 별도 거래대상이 아니면 전부 양도소득이다. -/
def CapitalGain : Prop :=
  w.transferred = some .landWithTimber ∧ ¬ w.silvicultureBusiness ∧ ¬ w.separateTradeObject

/-! ## 기타소득 (구 제25조 제1항, 제21조 제1항) -/

/-- 재산권에 관한 계약.
[법리 property_claim] "재산권에 관한"은 생명·신체·가족권 같은 비재산적 이익의 배상을 빼려는 말이다. 그 자체가 과세되는
금전채권(퇴직금, 매매대금)을 낳는 계약은 근로계약이라도 든다(2006다31672, 2026다202200).
[법리 litigation_settlement] 소송상 화해는 재산권에 관한 계약을 원인으로 한 것이 아니면 포함하지 않는다(2012두3446). -/
def PropertyContract : Prop :=
  (w.origin = some .contract ∧ w.claim.isSome = true) ∨
  (w.origin = some .litigationSettlement ∧ w.rootedInPropertyContract)

/-- 시행령 제41조 제3항 후단(대통령령 제17032호, 2001. 1. 1.): 반환받은 금액이 당초 지급한 총액을
넘지 않으면 초과 손해로 보지 않는다. -/
def ReturnedWithinPaid : Prop :=
  w.era = some .y2001 ∧ ∃ r p, w.returned = some r ∧ w.paidInTotal = some p ∧ r ≤ p

/-- [법리 actual_loss] 계약이 해제되어 받은 돈이 그 계약으로 현실적으로 입은 손해를 메우는 범위 안이면
"지급 자체에 대한 손해를 넘는" 배상이 아니다(2017두48482, 2002두3942, 2006두12692). 잃은 것의 액수와 받은 액수를 견준다. -/
def WithinActualLoss : Prop :=
  ∃ l r, w.creditedLoss = some l ∧ w.received = some r ∧ r ≤ l

/-- 본래의 계약 내용이 되는 지급 자체에 대한 손해를 넘는 손해의 배상.
[법리 money_delay] 금전채무의 지연손해금은 지급 자체에 대한 손해가 아니다(넘는 손해다). 94다3070.
해제로 받은 배상은 현실적 손해를 메우는 범위 안이면 들지 않는다(`WithinActualLoss`). -/
def BeyondPerformance : Prop :=
  w.payment = some .delayDamages ∨
  (w.payment = some .terminationSettlement ∧ w.beyondPerformanceLoss ∧ ¬ ReturnedWithinPaid w ∧
    ¬ WithinActualLoss w)

/-- 위약 또는 해약으로 받는 위약금·배상금. 구 법 제25조 제1항 제9호·구 시행령 제49조 제3항(1975~1995),
법 제21조 제1항 제10호·시행령 제41조 제3항(이후 제7항·제8항). -/
def ContractDamages : Prop := w.era.isSome = true ∧ PropertyContract w ∧ BeyondPerformance w

/-- 퇴직 전에 부여받은 주식매수선택권을 퇴직 후 행사해 얻은 이익.
법 제21조 제1항 제22호(법률 제6292호, 2001. 1. 1. ~).
제21조 제1항 본문의 "근로소득 외의 소득" 요건은 담지 않으므로 목표로 쓰지 않는다(부분 증명용). -/
def StockOptionOther : Prop :=
  w.era = some .y2001 ∧ w.payment = some .stockOptionGain ∧ w.optionGrantedInService = some true ∧
  w.exercisedAfterRetirement = some true

/-- 사행행위 참가로 얻은 재산상 이익. 법 제21조 제1항 제3호.
[법리 slot_machine] 투전기(슬롯머신)는 사행행위특례법의 행위이며 적법 여부·장소를 묻지 않는다. -/
def GamblingGain : Prop := w.era.isSome = true ∧ w.payment = some (.gamblingGain .slotMachine)

/-- 특수관계로 받는 경제적 이익. 구 법 제25조 제1항 제12호, 구 시행령 제49조 제4항:
자산을 무상·저가로 이용한 이익에 한한다. -/
def RelatedPartyBenefit : Prop :=
  w.era = some .y1975 ∧ w.specialRelation = some true ∧ w.payment = some .assetUseBenefit

end VJK.PIT.IncomeClass

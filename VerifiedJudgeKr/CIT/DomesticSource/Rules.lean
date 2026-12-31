import VerifiedJudgeKr.Basic

/-!
# 외국법인·비거주자의 국내원천소득 (법인세법 §93, 구 법인세법 §55)

과세 적법 = 국내원천(`Source`) ∧ 조세조약이 막지 않음(`¬ Shielded`) ∧ 납세의무자가 맞음(`ProperTaxpayer`).
값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다. 조문 원문은 싣지 않고 위치만 적는다.
'[법리]'는 판결문이 일반 법리로 적은 것이다. 설계 이유와 확인하지 못한 점은 `docs/cit93/rules_notes.md`.
-/

namespace VJK.CIT.DomesticSource

/-- 과세관청이 든 소득 구분. -/
inductive Category
  | interest | dividend | business | seaTransport | securities | realEstateShare
  | royalty | intangibleSale | penalty | capitalIncrease
  | assetDamages     -- 국내 자산 관련 손해배상금·경제적 이익
  | businessBenefit  -- 국내에서 행하는 사업 관련 경제적 이익
  | other            -- 구 §93 10호(2008~2010년 11호) 차목의 포괄 구분. 2000~2007년 판은 11호 자목
  deriving Repr, DecidableEq

/-- 사용료의 대상(구 §55① 9호 가·나·다목, §93 8호(구 9호)). -/
inductive Object
  | right        -- 가목: 저작권·상표권 등(특허권 제외)
  | patent       -- 가목: 특허권 등 특허기술
  | knowhow      -- 나목: 지식·경험에 관한 정보, 노하우
  | equipment    -- 다목: 기계·설비·장치·용구
  | software     -- 소프트웨어(상품인지 노하우인지가 다투어진다)
  | service      -- 사람이 수행하는 용역
  deriving Repr, DecidableEq

/-- 손해배상금이 관련된다고 볼 수 있는 자산(시행령 구 §122, 법 §93 기타소득). -/
inductive AssetRel
  | domestic       -- 국내에 있는 부동산·자산
  | abroad         -- 국외에 있는 자산·물건
  | damagesClaim   -- 내국법인에 대한 손해배상청구권뿐이다
  | unknown
  deriving Repr, DecidableEq

/-- 주식 등이 옮겨간 방식. -/
inductive Transfer
  | none | sale | merger
  deriving Repr, DecidableEq

/-- 자본거래의 모습(법 §93 기타소득 자목, 구 §55·§93 11호). -/
inductive CapitalTx
  | none | rightsWaiver | highPriceSubscription | thirdPartyLowPriceIssue
  deriving Repr, DecidableEq

/-- 조세조약 상대국(또는 거주지국). -/
inductive State
  | us | uk | japan | germany | belgium | netherlands | ireland | italy | luxembourg | malaysia | hungary | australia | other
  deriving Repr, DecidableEq

/-- 과세관청이 누구를 납세의무자로 삼았는가. -/
inductive TaxedAs
  | recipient        -- 지급받은 명의자
  | owner            -- 명의자 뒤의 실질귀속자
  | oneResident      -- 단체를 1거주자·1비거주자로 보아 소득세
  | entity           -- 단체를 외국법인으로 보아 법인세
  | members          -- 단체의 구성원
  deriving Repr, DecidableEq

/-- 국내 미등록 특허의 '사용'에 관한 해석. 대법원 2025. 9. 18. 2021두59908 전원합의체가 종전 해석을 바꾸었다.
어느 해석으로 증명했는지는 theorem의 목표에 드러난다. -/
inductive PatentView
  | territorial   -- [법리] 종전: 등록국 밖에서는 특허의 사용을 관념할 수 없다(91누6887, 2005두8641, 2012두18356 등)
  | factualUse    -- [법리] 변경: 특허기술의 국내 사실상 사용도 사용이다(2021두59908)
  deriving Repr, DecidableEq

structure World where
  -- 조문 버전
  -- 판결문이 "구 법인세법(… 법률 제n호로 개정되기 전의 것)"이라고 적은 n
  lawBefore : Option Nat
  -- 지급일·양도일. 조문 버전을 고를 때만 본다
  payDate : Option Date
  asserted : Category
  -- 외국법인이 국내사업장을 가진다
  hasKRPE : Option Bool
  -- 이자·배당
  payerIsKorean : Bool          -- 지급자가 국가·거주자·내국법인·국내사업장
  ownForeignBranchLoan : Option Bool  -- 거주자·내국법인의 국외사업장이 직접 차용한 차입금
  borrowerSeparateCorp : Bool   -- 차용한 자가 거주자·내국법인과 별개의 법인(해외 자회사 등)이다
  excessShareholderDebtInterest : Bool -- 국외지배주주 차입금이 출자지분의 법정 배수를 넘는 부분의 지급이자다
  -- 사용료
  object : Object
  usedInKR : Bool               -- 대상(특허는 그 특허기술)을 국내에서 사용했다
  paidInKR : Bool               -- 대가를 국내에서 지급했다
  patentUnregisteredInKR : Bool -- 국외에만 등록된 특허권
  swSourceCode : Option Bool    -- 비공개 원시코드를 받았다
  swCustomMade : Option Bool    -- 개별 주문에 따라 제작·개작했다
  swUsageBasedFee : Option Bool -- 대가가 사용형태·재생산량에 따라 정해진다
  swOwnCopiesAsIs : Bool        -- 외국 공급자가 스스로 복제한 것을 그대로 수입했다
  leasedAndUsed : Bool          -- 장비·용구를 빌려 지급자가 썼다
  -- 사업·해운
  workDoneInKR : Bool           -- 계약은 국외, 건설·설치·조립 작업은 국내에서 했다
  shipsForeignCargo : Bool      -- 국외에서 선적한 화물·탑승객도 운송한다
  allDomesticProven : Bool      -- 과세표준 전부가 국내 선적분임을 과세관청이 주장·증명했다
  -- 기타소득·위약금·자본거래
  relatedAsset : AssetRel
  contractBreachDamages : Bool  -- 재산권에 관한 계약의 위약·해약으로 받는 손해배상
  relatedHolder : Bool          -- 국외특수관계인이 가진 내국법인 주식
  capitalTx : CapitalTx
  benefitDate : Option Date     -- 그 자본거래로 이익을 분여받은 날(증자일 등). 지급일과 다르다
  -- 주식 양도
  krShares : Bool               -- 내국법인이 발행한 주식
  transfer : Transfer
  transferDate : Option Date    -- 주식을 양도한 날. 지급일과 다르다
  marketTrade : Option Bool     -- 증권시장을 통해 양도했다
  holdingPct : Option Nat       -- 양도 연도와 직전 5년의 최대 지분율(%)
  realEstatePct : Option Nat    -- 자산총액 중 부동산 등 비율(%)
  listed : Option Bool          -- 그 주식이 국내 증권시장에 상장되어 있다
  -- 조세조약
  claimed : Option State        -- 적용이 다투어지는 조약의 상대국
  recipientState : Option State -- 지급받은 명의자의 거주지·설립지국
  ownerState : Option State     -- 법원이 실질귀속자로 지목한 자의 거주지·설립지국
  usCorporation : Bool          -- 미국법에 따라 설립된 법인(한·미 협약 제2조 제1항 (e))
  contingentPrice : Option Bool -- 대가가 장래의 불확정 조건에 달려 있다
  usedInBusiness : Bool         -- 양도한 재산을 양도인이 사업에 사용했다
  trademarkSold : Bool          -- 양도한 것이 상표
  delayDamages : Bool           -- 지급금이 지연손해금
  -- 납세의무자
  taxedAs : TaxedAs
  distributes : Bool            -- 단체가 얻은 이익을 구성원에게 분배하는 영리단체
  -- 2027-01에 더한 원자 사실. 기본값은 모두 '그런 인정이 없다'다
  rightFee : Bool               -- 계약이 그 지급금을 `object`의 권리를 쓰게 하거나 넘기는 대가로 정했다
  shippingIncome : Bool         -- 그 소득이 선박에 의한 국제운송업에서 생겼다
  carryingCharge : Bool         -- 국내 수입업자가 수입계약의 약정에 따라 신용장 개설 지연일수로 셈해 외국법인 판매자에게 준 돈(캐링차지)
  soldGoodsInKR : Option Bool   -- 그 매매의 목적물이 국내에 있다
  branchBorrower : Bool         -- 차입한 곳이 외국법인의 국내사업장(지점)이다
  lenderHeadOffice : Bool       -- 빌려준 곳이 그 외국법인의 본점이다
  overDebtMultiple : Bool       -- 지급이자가 그 차입금 중 본점 출자지분의 법정 배수(금융업 6배)를 넘는 부분의 것이다
  interestPaidByPE : Bool       -- 그 국내사업장이 자기 차입금의 이자로 지급했다
  -- 평가적 원시 술어
  inEarlierItem : Prop          -- [평가] 소득이 §93의 앞선 호(사용료 등 따로 열거한 구분)에 든다
  domesticBenefit : Prop        -- [평가] 국내 사업·국내 제공 인적용역·국내 자산과 관련해 받은 경제적 이익이다(외화표시채권 상환차익은 제외)
  similarDecreeIncome : Prop    -- [평가] 그와 유사한 소득으로서 시행령이 정하는 소득이다
  loanInSubstance : Prop        -- [평가] 거래의 실질이 금전 차입이다
  secretInfo : Prop             -- [평가] 대상이 비공개 기술정보다
  ordinaryService : Prop        -- [평가] 동종 용역수행자가 통상 가진 지식·기능으로 하는 용역이다
  isImplement : Prop            -- [평가] 대상이 시행령의 '용구'다
  recipientBizInKR : Prop       -- [평가] 소득자 자신이 국내에서 하는 사업에 관련된 것이다
  coreServiceInKR : Prop        -- [평가] 용역의 중요하고 본질적인 부분이 국내에서 이루어졌다
  beyondActualLoss : Prop       -- [평가] 배상이 본래 지급 자체의 손해를 넘는다
  nominalLacksControl : Prop    -- [평가] 명의자에게 소득을 지배·관리할 능력이 없다(형식상 당사자)
  otherControls : Prop          -- [평가] 다른 자가 지배력으로 실질적으로 지배·관리한다
  avoidancePurpose : Prop       -- [평가] 명의와 실질의 괴리가 조세회피 목적에서 비롯되었다
  obligedToPass : Prop          -- [평가] 받은 소득을 타인에게 이전할 법적·계약상 의무가 있다
  liable : Prop                 -- [평가] 조약 혜택을 주장하는 자가 거주지국에서 포괄적 납세의무를 진다
  separateSubject : Prop        -- [평가] 단체가 구성원과 별개의 권리·의무 귀속주체다
  excludedHolding : Prop        -- [평가] 한·룩 협약 제28조가 적용을 배제하는 지주회사다
  mainPurposeTreatyUse : Prop   -- [평가] 적정한 경제적 이유 없이 조약 이용이 주요 목적이다(한·독 제27조 제2항)

def World.base : World :=
  { lawBefore := none, payDate := none, asserted := .other, hasKRPE := none,
    payerIsKorean := false, ownForeignBranchLoan := none, borrowerSeparateCorp := false,
    excessShareholderDebtInterest := false,
    object := .right, usedInKR := false, paidInKR := false, patentUnregisteredInKR := false,
    swSourceCode := none, swCustomMade := none, swUsageBasedFee := none, swOwnCopiesAsIs := false,
    leasedAndUsed := false,
    workDoneInKR := false, shipsForeignCargo := false, allDomesticProven := false,
    relatedAsset := .unknown, contractBreachDamages := false, relatedHolder := false, capitalTx := .none, benefitDate := none,
    krShares := false, transfer := .none, transferDate := none, marketTrade := none, holdingPct := none,
    realEstatePct := none, listed := none,
    claimed := none, recipientState := none, ownerState := none, usCorporation := false,
    contingentPrice := none, usedInBusiness := false, trademarkSold := false, delayDamages := false,
    taxedAs := .recipient, distributes := false,
    rightFee := false, shippingIncome := false, carryingCharge := false, soldGoodsInKR := none,
    branchBorrower := false, lenderHeadOffice := false, overDebtMultiple := false, interestPaidByPE := false,
    inEarlierItem := False, domesticBenefit := False, similarDecreeIncome := False,
    loanInSubstance := False, recipientBizInKR := False, secretInfo := False, ordinaryService := False, isImplement := False,
    coreServiceInKR := False, beyondActualLoss := False, nominalLacksControl := False,
    otherControls := False, avoidancePurpose := False, obligedToPass := False, liable := False,
    separateSubject := False, excludedHolding := False, mainPurposeTreatyUse := False }

/-! ## 버전

개정 법률의 공포번호 `amend`, 적용 시작일 `from_`. 판결문의 "개정되기 전" 표기가 있으면 그것으로,
없으면 지급일·양도일로 고른다. 둘 다 없으면 어느 쪽도 증명되지 않는다. -/

def Has (w : World) (amend : Nat) (from_ : Date) : Prop :=
  match w.lawBefore with
  | some n => amend < n
  | none => match w.payDate with
    | some d => from_ ≤ d
    | none => False

/-! ## 사용료: 구 §55① 9호(1998년까지), §93 9호(1999~2010), 8호(2011~) -/

/-- 사용지를 기준으로 원천을 정하는 조약. [법리] 한·미 협약 제6조 제3항(91누6887, 2021두59908). -/
def UsePlaceTreaty (w : World) : Prop := w.claimed = some .us

/-- 국내에서 사용했다. 국외에만 등록된 특허는 해석에 따라 갈린다. 2009년 이후의 후문(법률 제9267호)을
사용지 조약 아래에서 어떻게 읽는지가 바로 `PatentView`다. -/
def UsedInKorea (v : PatentView) (w : World) : Prop :=
  w.usedInKR = true ∧
    (w.object ≠ .patent ∨ v = .factualUse ∨ w.patentUnregisteredInKR = false ∨ ¬ UsePlaceTreaty w)

/-- [법리] 외국 공급자가 스스로 복제한 소프트웨어를 그대로 수입한 것은, 원시코드 제공·개별 주문 제작·
사용 기준 대가가 없으면 상품 수입이다(97누4005가 수긍한 원심 기준). -/
def MerchandiseSoftware (w : World) : Prop :=
  w.swOwnCopiesAsIs = true ∧ w.swSourceCode = some false ∧ w.swCustomMade = some false ∧
    w.swUsageBasedFee = some false

/-- 사용료의 대상이 된다. -/
def RoyaltyObject (w : World) : Prop :=
  match w.object with
  | .right | .patent => True
  -- 나목. [법리] 노하우는 비공개 기술정보다(94누15653, 97누11065)
  | .knowhow => w.secretInfo ∧ ¬ w.ordinaryService
  -- 다목. 2004. 1. 1.(법률 제7005호)부터 삭제. 삭제는 그 개정을 포함한 판이라고 확인될 때만 적용한다.
  | .equipment => w.leasedAndUsed = true ∧ w.isImplement ∧ ¬ Has w 7005 20040101
  | .software => ¬ MerchandiseSoftware w ∧ w.secretInfo
  -- [법리] 통상의 지식·기능으로 하는 용역은 인적용역이지 노하우 사용료가 아니다(86누212, 86누225)
  | .service => ¬ w.ordinaryService ∧ w.secretInfo

/-- 사용료의 국내원천. 1988년까지는 국내 사용, 1989. 1. 1.(법률 제4020호)부터 국내 지급도,
사용지 기준 조약이면 지급지와 상관없이 국내 사용분만이다. [법리] 조약의 사용지 기준이 국내법의 지급지에 앞선다
(91누6887은 1989년 지급분에 적용했다. 1997. 1. 1. 시행 법률 제5192호의 단서는 이를 국내법에 적은 것으로 읽었다). -/
def RoyaltySource (v : PatentView) (w : World) : Prop :=
  RoyaltyObject w ∧
    (UsedInKorea v w ∨
      (w.paidInKR = true ∧ Has w 4020 19890101 ∧ ¬ UsePlaceTreaty w))

/-! ## 그 밖의 소득 구분 -/

/-- §93 1호(구 §55① 1호). 거주자·내국법인의 국외사업장이 직접 차용한 것은 뺀다.
[법리] 해외 자회사는 별개의 법인이지 국외사업장이 아니다(2013두10267).
[법리] 거래의 실질이 차입이면 그 대가는 이자다(2008두9959는 원심 판단을 지지). -/
def InterestSource (w : World) : Prop :=
  w.payerIsKorean = true ∧
    (w.ownForeignBranchLoan = some false ∨ w.borrowerSeparateCorp = true ∨ w.loanInSubstance)

/-- §93 2호(구 §55① 2호): 내국법인 배당. 국제조세조정법 제14조: 국외지배주주 차입금의 배수 초과분 이자는 배당으로 본다. -/
def DividendSource (w : World) : Prop := w.payerIsKorean = true ∨ w.excessShareholderDebtInterest = true

/-- §93 5호, 시행령 §132① 4호(국외 계약·국내 작업). [법리] 용역의 중요하고 본질적인 부분이 국내에서
이루어지면 국내원천이다(95누8904). -/
def BusinessSource (w : World) : Prop := w.workDoneInKR = true ∨ w.coreServiceInKR

/-- 시행령 §132① 7호: 국제 선박운송업은 국내 승선·선적분만. 과세표준 전부가 국내원천인가. -/
def TransportSource (w : World) : Prop := w.shipsForeignCargo = false ∨ w.allDomesticProven = true

/-- §93 10호(구 §55① 10호): 내국법인 발행 주식 양도. 국내사업장 없는 법인의 증권시장 양도로 지분 25% 미만이면
제외(시행령 §132⑦ 2호). [법리] 합병에 따른 이전도 양도다(2010두7208).
2001. 1. 1.(법률 제6293호, 부칙 §11①: 그 뒤 양도분)부터 국내 증권시장에 상장된 외국법인 주식도 든다(현행 9호 나목). -/
def SecuritiesSource (w : World) : Prop :=
  (w.krShares = true ∨ (w.listed = some true ∧ ∃ d, w.transferDate = some d ∧ 20010101 ≤ d)) ∧ w.transfer ≠ .none ∧
    (w.marketTrade = some false ∨ w.hasKRPE = some true ∨ (∃ p, w.holdingPct = some p ∧ 25 ≤ p))

/-- 부동산주식: 사업연도 개시일 현재 부동산 등 50% 이상, 상장 제외(구 시행령 §132⑩, 2009년부터 법 §93 7호 나목). -/
def RealEstateShareSource (w : World) : Prop :=
  w.krShares = true ∧ w.transfer ≠ .none ∧ w.listed = some false ∧ ∃ p, w.realEstatePct = some p ∧ 50 ≤ p

/-- 위약금·배상금: 2001. 1. 1.(법률 제6293호)부터 §93 11호(2011년부터 10호) 나목, 시행령 §132⑨(⑩):
본래 지급 자체의 손해를 넘는 부분. -/
def PenaltySource (w : World) : Prop := w.contractBreachDamages = true ∧ w.beyondActualLoss

/-- 캐링차지로서 국내원천이 아닌 것. [법리] 판매자인 외국법인에게 국내사업장이 없고 판매한 물건도 국내에 있지 않으면,
수입계약의 약정에 따라 받은 캐링차지는 구 시행령 §122⑤ 1호(국내 자산·국내 영위 사업 관련 배상금)에도
7호(국내 사업·인적용역·자산 관련 경제적 이익)에도 들지 않는다(85누880 [s9-s12]. 95누15438이 참조로 인용). -/
def CarryingChargeAbroad (w : World) : Prop :=
  w.carryingCharge = true ∧ w.hasKRPE = some false ∧ w.soldGoodsInKR = some false

/-- 국내 자산 관련 손해배상금·경제적 이익(구 시행령 §122④·⑦·⑧, 법 §93 기타소득 가목·카목).
[법리] 내국법인에 대한 손해배상청구권은 국내에 있는 자산이 아니다(95누15438, 97누966). -/
def AssetDamagesSource (w : World) : Prop := w.relatedAsset = .domestic ∧ ¬ CarryingChargeAbroad w

/-- 국내에서 행하는 사업 관련 경제적 이익. [법리] 사업은 소득자 자신의 것이다(2004두2059). -/
def BusinessBenefitSource (w : World) : Prop := w.recipientBizInKR ∧ ¬ CarryingChargeAbroad w

/-- 자본거래로 인한 주식가치 증가(기타소득 자목). [법리] 시행령이 든 자본거래만이고, 제3자 직접배정
저가발행은 들어 있지 않았다(2015두50085). 2009. 2. 4. 시행령 제21302호가 §88① 8의2호 거래를 더해,
그 뒤 이익을 분여받는 분(부칙 §23)부터는 제3자 직접배정 저가발행도 든다. -/
def CapitalIncreaseSource (w : World) : Prop :=
  w.relatedHolder = true ∧ (w.capitalTx = .rightsWaiver ∨ w.capitalTx = .highPriceSubscription ∨
    (w.capitalTx = .thirdPartyLowPriceIssue ∧ ∃ d, w.benefitDate = some d ∧ 20090204 ≤ d))

/-- 양도소득이 사용료로 취급되는 것: [법리] 한·미 협약 제14조 제4항 (b)의 조건부 변동대가만(2022두33507 등).
국내법으로는 권리의 양도도 사용료 호에 든다. -/
def IntangibleSaleSource (w : World) : Prop :=
  RoyaltyObject w ∧ (w.usedInKR = true ∨ w.paidInKR = true)

/-- §93 8호(구 9호) 가목이 이름을 들어 정한 권리를 쓰거나 넘기는 대가. 국내원천인지와 상관없이
소득의 구분은 사용료 호에 속한다. 국외에만 등록된 특허권은 그 호 후문(법률 제9267호, 2009. 1. 1. 이후 발생 소득)이 그 호의 권리로
다루므로 그 뒤의 것만 넣는다. 그 전의 미등록 특허권은 이 정의로 정하지 않는다. -/
def ListedRightFee (w : World) : Prop :=
  w.rightFee = true ∧
    (w.object = .right ∨ (w.object = .patent ∧ (w.patentUnregisteredInKR = false ∨ Has w 9267 20090101)))

/-- §93 10호(구 11호)의 "앞선 호의 소득 외의 소득"에서 빠지는 것. 법원의 판단으로 받거나, 권리의 대가(위) 또는
국제운송업 소득에서 끌어낸다. [법리] 선박 국제운송업의 소득은 5호와 시행령 §132②7호의 사업소득으로만 국내원천을 가리고,
기타소득 (차)목으로 그 소득 전부를 국내원천으로 넓힐 수 없다(2022두51031 [s25-s26]). -/
def InEarlierItem (w : World) : Prop := w.inEarlierItem ∨ ListedRightFee w ∨ w.shippingIncome = true

/-- 포괄 기타소득(§93 10호 차목): 앞선 호에 들지 않고, 국내 사업·인적용역·자산 관련 경제적 이익이거나 시행령이 정한
유사 소득이다. 같은 문언을 2000-12-29 ~ 2015-12-15 판에서 확인했다. -/
def OtherSource (w : World) : Prop := ¬ InEarlierItem w ∧ (w.domesticBenefit ∨ w.similarDecreeIncome)

/-- 선박 국제운송업의 매출 전부가 국내원천소득이다: 사업소득(5호)으로든 포괄 기타소득((차)목)으로든. -/
def ShippingAllSource (w : World) : Prop := w.shippingIncome = true ∧ (TransportSource w ∨ OtherSource w)

/-- 과소자본세제가 외국법인의 국내지점과 본점 사이의 차입에도 적용된다. 구 국제조세조정에 관한 법률 §14①은 내국법인에
외국법인의 국내사업장을 넣고, §2① 11호 나목은 그 본점을 국외지배주주로 든다. 배수를 넘는 부분의 이자는 배당으로
처분된 것으로 보아 법인세법 §93 2호의 국내원천소득이 된다(2015두2710). 2004~2012년 판(제6779호, 제8860호, 제11126호)의
문언을 확인했다. §14③(통상의 차입 조건임을 납세자가 증명한 경우)의 예외는 여기에 넣지 않았다. -/
def BranchThinCap (w : World) : Prop :=
  w.branchBorrower = true ∧ w.lenderHeadOffice = true ∧ w.overDebtMultiple = true

/-- 한·호주 조약 §11⑥ 단서: 국내 고정사업장이 부담하는 이자는 국내에서 발생한 것으로 본다. 배당으로 간주된 이자도
조약에서 이자이면 이자의 규정으로 과세권을 정한다(2015두2710). [법리] '부담'은 경제적 관점의 부담이어서, 고정사업장이 자기
차입금의 이자로 지급했으면 손금에 산입되지 않았더라도 든다(2018두58332 [s21-s22]). -/
def PEBearsInterest (w : World) : Prop := w.claimed = some .australia ∧ w.interestPaidByPE = true

/-- 국내지점이 본점에 준 배수 초과 이자가 국내법과 조약 어느 쪽으로도 국내원천이다. -/
def HeadOfficeInterestSource (w : World) : Prop := BranchThinCap w ∧ PEBearsInterest w

def Source (v : PatentView) (w : World) : Prop :=
  match w.asserted with
  | .interest => InterestSource w
  | .dividend => DividendSource w
  | .business => BusinessSource w
  | .seaTransport => TransportSource w
  | .securities => SecuritiesSource w
  | .realEstateShare => RealEstateShareSource w
  | .royalty => RoyaltySource v w
  | .intangibleSale => IntangibleSaleSource w
  | .penalty => PenaltySource w
  | .capitalIncrease => CapitalIncreaseSource w
  | .assetDamages => AssetDamagesSource w
  | .businessBenefit => BusinessBenefitSource w
  | .other => OtherSource w

/-! ## 조세조약 -/

/-- [법리] 실질과세: 명의자에게 지배·관리 능력이 없고, 다른 자가 지배력으로 실질적으로 지배·관리하며, 그 괴리가
조세회피 목적에서 비롯되면 그 다른 자에게 귀속된다. 조약 적용에도 같다(2010두11948 등). -/
def Disregarded (w : World) : Prop := w.nominalLacksControl ∧ w.otherControls ∧ w.avoidancePurpose

/-- 양도한 무형자산이 한·미 협약 제16조의 자본적 자산이다. [법리] 1976년 미국 내국세법 §1221 기준:
사업에 쓰는 감가상각 대상 재산(특허·노하우)은 아니고, 상표는 감가상각 대상이 아니어서 맞다(2022두33507 등). -/
def CapitalAssetUS (w : World) : Prop := w.trademarkSold = true ∨ w.usedInBusiness = false

/-- 조약 자체의 배제 조항. -/
def TreatyExcluded (s : State) (w : World) : Prop :=
  (s = .luxembourg ∧ w.excludedHolding) ∨ (s = .germany ∧ w.mainPurposeTreatyUse)

/-- 조약이 그 소득 구분에 혜택(면제·제한세율)을 주는 것. 조약 문언은 저장소에 없어 판결이 적거나 그 사건에서
혜택이 다투어진 (나라, 구분)만 옮겼다. 목록에서 빠진 조합은 `¬ Shielded`가 공허해지므로, 다투어진 조합은 넣는다. -/
def Relief (s : State) (w : World) : Prop :=
  ¬ TreatyExcluded s w ∧
  match w.asserted with
  -- 한·미 협약 제16조 제1항
  | .intangibleSale => s = .us ∧ w.contingentPrice = some false ∧ CapitalAssetUS w
  -- 주식 양도소득은 거주지국 과세(한·벨 제13조 제3항: 2010두11948 등, 한·미 제16조 제1항: 2015두55134)
  | .securities => s = .belgium ∨ s = .malaysia ∨ s = .us
  -- 부동산주식. 한·미는 1999년 상호합의로 소재지국이 과세하므로 넣지 않는다(2015두2611)
  | .realEstateShare => s = .belgium ∨ s = .malaysia
  -- 배당 제한세율
  | .dividend => s = .belgium ∨ s = .germany ∨ s = .netherlands ∨ s = .us ∨ s = .malaysia ∨ s = .luxembourg ∨
      s = .hungary
  -- 이자 제한세율. [법리] 지연손해금은 조약의 이자가 아니다(2014두39784)
  | .interest => w.delayDamages = false
  -- 사용료 면제·제한세율(한·아일랜드 제12조, 한·헝가리 제12조 등)
  | .royalty => s = .ireland ∨ s = .netherlands ∨ s = .hungary
  -- 국내 고정사업장 없는 사업·용역소득(한·미 제8조)
  | .business => w.hasKRPE = some false
  | _ => False

/-- 수익적 소유자 요건이 붙는 소득(배당·이자·사용료). -/
def PassiveIncome (w : World) : Prop :=
  w.asserted = .dividend ∨ w.asserted = .interest ∨ w.asserted = .royalty

/-- `s`국과의 조약 혜택을 받을 자가 있다. 소득은 명의대로 귀속되고, 과세관청이 다른 자를 납세의무자로 삼아
실질과세가 인정될 때만 그 자에게 옮아간다(과세관청 스스로 명의자에게 과세했으면 명의자가 귀속자다).
[법리] 거주자는 포괄적 납세의무자(2013두7711), 미국법인은 거주자(한·미 제3조), 수익적 소유자는 이전 의무가
없는 자(2016두30132 등). 실질과세로 인정된 실질귀속자는 지배·관리자이므로 이전 의무를 따로 묻지 않는다. -/
def Entitled (s : State) (w : World) : Prop :=
  (((¬ Disregarded w ∨ w.taxedAs = .recipient) ∧ w.recipientState = some s ∧
        (PassiveIncome w → ¬ w.obligedToPass)) ∨
      (Disregarded w ∧ w.ownerState = some s)) ∧
    (w.liable ∨ (s = .us ∧ w.usCorporation = true))

/-- 다투어지는 조약이 과세를 (그만큼) 막는다. -/
def Shielded (w : World) : Prop := ∃ s, w.claimed = some s ∧ Entitled s w ∧ Relief s w

/-! ## 납세의무자 -/

/-- [법리] 구성원에게 이익을 분배하는 영리단체에는 1거주자로 소득세를 매길 수 없고, 구성원과 별개의 주체면
외국법인으로 단체에, 아니면 구성원에게 과세한다(2010두5950). -/
def ProperTaxpayer (w : World) : Prop :=
  match w.taxedAs with
  | .recipient => ¬ Disregarded w
  | .owner => Disregarded w
  | .oneResident => w.distributes = false
  | .entity => w.separateSubject
  | .members => ¬ w.separateSubject

/-- 과세(원천징수 포함)가 적법하기 위한 세 요건. -/
def Taxable (v : PatentView) (w : World) : Prop := Source v w ∧ ¬ Shielded w ∧ ProperTaxpayer w

theorem not_taxable_of_source {v : PatentView} {w : World} (h : ¬ Source v w) : ¬ Taxable v w :=
  fun t => h t.1

theorem not_taxable_of_shield {v : PatentView} {w : World} (h : Shielded w) : ¬ Taxable v w :=
  fun t => t.2.1 h

theorem not_taxable_of_taxpayer {v : PatentView} {w : World} (h : ¬ ProperTaxpayer w) : ¬ Taxable v w :=
  fun t => h t.2.2

/-- 조약 혜택을 주장하는 나라가 명의자의 나라도 실질귀속자의 나라도 아니면 혜택이 없다. -/
theorem not_shielded_of_states {w : World} {s : State} (hc : w.claimed = some s)
    (hr : w.recipientState ≠ some s ∨ (Disregarded w ∧ w.taxedAs ≠ .recipient)) (ho : w.ownerState ≠ some s ∨ ¬ Disregarded w) :
    ¬ Shielded w := by
  intro ⟨s', hc', ⟨he, _⟩, _⟩
  have hs : s' = s := Option.some.inj (hc'.symm.trans hc)
  subst hs
  cases he with
  | inl h => exact hr.elim (fun a => a h.2.1) (fun d => h.1.elim (fun n => n d.1) d.2)
  | inr h => exact ho.elim (fun a => a h.2) (fun d => d h.1)

end VJK.CIT.DomesticSource

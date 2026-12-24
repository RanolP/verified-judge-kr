import VerifiedJudgeKr.Basic

/-!
# 법인세 손금 (법인세법 제19조, 구 법인세법 제9조 제3항, 손금불산입 규정): 명제 규칙

조문 원문은 싣지 않는다. 참조는 `docs/cit19/rules.json`의 `statutes`와 `docs/cit19/versions.md`에 있다.

1. **원자 사실**(`World`의 `Bool`·`Option` 필드): 법원이 인정한 사실.
2. **평가적 원시 술어**(`Prop` 필드): 조문·법리가 효과를 붙이는 성격 규정. 판례 파일의 `Assessments`에만 쓴다.
3. **규칙**: `Deductible`(손금에 든다)과 `NotDeductible`(손금에 넣지 않는다)는 근거를 하나씩 든 귀납 술어다.
   단서·예외가 '없음'은 전제로 삼지 않으므로 둘은 서로의 부정이 아니다. `[법리]`는 판례 법리다.

"손금 아님"이나 "대손 아님"처럼 결론을 되풀이하는 말은 평가적 술어로 두지 않는다. 사람 검토 전이다.
-/

namespace VJK.CIT.Deduction

/-- 한 쟁점의 세계. 값 필드의 `false`·`none`은 '판결문이 말하지 않음'이다. -/
structure World where
  -- 지출·채권의 사실
  /-- 그 금액을 실제로 지급했다(`some false`: 지급하지 않았다). -/
  paid : Option Bool := none
  /-- 지급할 채무를 부담한다. -/
  owes : Option Bool := none
  /-- 납세의무자가 누락·별도 비용의 손금 산입을 구한다. -/
  claimsExtraCost : Bool := false
  /-- 그 비용을 지출했다는 장부·증빙 기타 증거가 없다(사실심의 인정). -/
  noEvidence : Bool := false
  /-- 신고한 비용의 증빙(세금계산서)이 실물거래 없이 발행한 자료상의 것이다. -/
  shamInvoice : Bool := false
  /-- 대손금으로 처리한 채권이다. -/
  writeOff : Bool := false
  /-- 그 채권이 실제로 있었다(`some false`: 처음부터 없는 가공의 채권). -/
  claimExisted : Option Bool := none
  /-- 강제적으로 부과되는 공과금(부담금 등)이다. -/
  publicCharge : Bool := false
  /-- 구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것)이 적용된다. -/
  oldLaw : Bool := false
  -- 보증채무 이행(대위변제)
  /-- 보증인으로서 보증채무를 대신 갚아 구상채권을 얻었다. -/
  guaranteePaid : Bool := false
  /-- 대위변제 당시 주채무자에게 구상권을 행사할 수 없는 상태였다(부도, 결손처분, 무자력, 행방불명 등). -/
  principalNoRecourse : Bool := false
  /-- 다른 연대보증인에 대해서도 구상할 수 없다(부담부분 미달, 도산·무자력 등). -/
  noCosuretyClaim : Bool := false
  /-- 그 구상권은 행사할 수 있는 상태다(화의·정리계획에 따른 장래 행사 포함). -/
  recourseAvailable : Bool := false
  /-- [평가] 남이 부담할 비용을 대신 지급했다. -/
  othersBurden : Prop := False
  -- 접대비와 판매부대비용
  /-- 지출의 상대방이 사업에 관련이 있는 자들이다. -/
  toBusinessContacts : Bool := false
  /-- [평가] 지출 목적이 접대 등으로 친목을 두텁게 하여 거래관계를 원활히 하는 데 있다. -/
  aimGoodwill : Prop := False
  -- 대손 사유
  /-- 수표·어음상의 채권이 부도발생일부터 6월 이상 지났다. -/
  billDishonoredSixMonths : Bool := false
  /-- 채무자가 사업을 폐지했거나 폐업 상태다. -/
  debtorClosed : Bool := false
  /-- 채무자에게 채권집행의 목적이 될 자산이 없다. -/
  debtorNoAssets : Bool := false
  /-- 가압류 등 담보에서도 배당받을 수 없다. -/
  noRecoveryFromSeizure : Bool := false
  -- 가지급금
  /-- 선급금·대여금 등 자금을 상대방에게 지급하고 회수하지 않았다. -/
  advanceOutstanding : Bool := false
  /-- [평가] 상대방이 특수관계에 있는 자다. -/
  related : Prop := False
  /-- [평가] 그 자금은 업무와 관련 없이 지급한 것이다. -/
  businessUnrelated : Prop := False
  -- 접대비 한도의 기준 수입금액, 차입금과다법인 지급이자
  /-- 유가증권(채권 등)을 매입하여 매각한 대금이다. -/
  securitiesSale : Bool := false
  /-- 주가지수선물 등 유가증권지수 선물거래의 대금이다. -/
  indexFutures : Bool := false
  /-- 재평가적립금 자본전입 무상주를 보유하던 중 다시 재평가했다. -/
  bonusShareRevalued : Bool := false
  /-- 산업합리화기준에 따라 합리화대상기업의 보증채무를 인수했다(예정 시기보다 일찍 인수한 것 포함). -/
  assumedPerRationalization : Bool := false
  -- 자산과 감가상각
  /-- 다른 회사의 채무를 인수하는 조건으로 사업(판매점 등)을 개시했다. -/
  assumedDebtToStart : Bool := false
  /-- [평가] 그 채무를 인수하면서 구상권 등을 포기한 것으로 볼 수 있다. -/
  recourseWaived : Prop := False
  /-- 대가를 지급하고 물건을 구입했다. -/
  boughtForPrice : Bool := false
  /-- 그 물건을 인도받아 제품생산 등 사업에 실제로 사용했다. -/
  usedInBusiness : Bool := false
  /-- 사업권 취득 등 특정 사업을 추진하는 조직의 인건비를 지급했다. -/
  projectWages : Bool := false
  /-- 그 사업권은 끝내 취득하지 못했다. -/
  licenseNotAcquired : Bool := false
  -- 합병, 접대 방식
  /-- 보유하던 피합병회사 주식에 갈음하여 합병으로 존속·신설회사 주식을 받았다(그 시가가 취득가액에 못 미친다). -/
  mergerShareSwap : Bool := false
  /-- 접대·향응·오락·답례 등의 방식으로 지출한 것이 아니다(사실심의 인정). -/
  notByHospitality : Bool := false
  -- 자본거래, 리베이트, 매입채무, 계약상 지출
  /-- 주식소각에 의한 감자를 위하여 자기주식을 취득하고 그 대가를 지급했다. -/
  buybackForCancellation : Bool := false
  /-- 의약품 도매상이 약국 등 개설자에게 의약품 판매 촉진의 목적으로 금전을 지급했다. -/
  pharmacyRebate : Bool := false
  /-- 판매할 상품·제품(분양할 부동산 포함)을 만들려고 매입한 것의 대금이다. -/
  goodsPurchase : Bool := false
  /-- 지급 약정이 상대방과의 도급 등 계약의 일부를 이룬다. -/
  partOfContract : Bool := false
  /-- [평가] 그 지출은 그 계약의 대금과 대가관계에 있다. -/
  quidProQuo : Prop := False
  -- 사회질서 위반 지출
  /-- 동종 업체에 입찰 포기의 대가(담합사례금)를 지급했다. -/
  bidRiggingPayoff : Bool := false
  /-- 대표자 등의 주도로 분식회계가 이루어졌다. -/
  accountingFraudByHead : Bool := false
  /-- 분식한 당기순이익을 기초로 성과급을 지급했다. -/
  bonusOnFraud : Bool := false
  /-- 그 성과급 지급이 배임으로 처벌되었다(배임적인 것으로 평가된다). -/
  bonusBreachOfTrust : Bool := false
  /-- 보험회사 등이 다른 보험회사 등에 소속된 설계사 등 모집할 수 없는 자에게 모집 대가를 지급했다. -/
  unlawfulRecruiterFee : Bool := false
  /-- [평가] 대부중개업자에게 중개수수료 상한을 넘겨 지급한 중개수수료다. -/
  overCapBrokerFee : Prop := False
  -- 이월결손금, 미확정 비용, 사채 긴급명령
  /-- 공제하려는 사업연도의 개시일. -/
  fyStart : Option Date := none
  /-- 결손금이 발생한 사업연도의 개시일과 종료일. -/
  lossFyStart : Option Date := none
  lossFyEnd : Option Date := none
  /-- 그 결손금 가운데 손금에 넣지 않고 남은 금액이다. -/
  lossRemaining : Bool := false
  /-- [평가] 아직 확정되지 않은 금액(장래 지출의 추산액)이다. -/
  unfixedAmount : Prop := False
  /-- 경제의안정과성장에관한긴급명령 제18조로 변제의무가 면책된 사채다. -/
  dischargedPrivateLoan : Bool := false
  /-- 면책 뒤 그 사채를 사채권자에게 변제했다. -/
  repaidAfterDischarge : Bool := false
  -- 비영리법인, 인건비, 제2차 납세의무, 연불이자, 강제집행
  /-- 자신이 주최한 행사의 경비로 지급했다(지급 사무만 남에게 맡겼다). -/
  ownEventCost : Bool := false
  /-- 비영리법인의 수익사업이 아닌 고유목적사업의 경비로 지급했다. -/
  purposeBusinessCost : Bool := false
  /-- 사용인(운전기사 등)에게 지급한 일당·급료 등 인건비다. -/
  wages : Bool := false
  /-- 그 비용을 납세의무자가 사실심까지 증명하지 않았다. -/
  taxpayerNoProof : Bool := false
  /-- 그 법인 자신의 소득에 대한 법인세를 납부했다. -/
  ownCorpTax : Bool := false
  /-- 제2차 납세의무를 이행해 다른 법인의 법인세를 납부했다. -/
  secondaryTaxPaid : Bool := false
  /-- 매매대금을 뒤에 치르기로 하면서 그 대금과 별도로 이자를 주었다. -/
  deferredPaymentInterest : Bool := false
  /-- 확정판결에 기한 강제집행이 불능이 되었다. -/
  executionFailed : Bool := false
  /-- 어음채권의 소멸시효가 완성되었다. -/
  billLimitationExpired : Bool := false
  /-- 청산기간 중 자산 양도에 대한 자기의 특별부가세다. -/
  liquidationSurtax : Bool := false

def World.base : World := {}

/-- 가공경비가 아니다(실제로 지급한 비용이다). 손금 요건 하나만 말한다. -/
def Incurred (w : World) : Prop := w.paid = some true

/-- 접대비에 해당한다(구 법 제18조의2 제3항, 법 제25조 제4항 및 [법리]). 해당하면 한도 안에서만 손금이다.
한도를 넘었는지는 이 술어가 말하지 않는다. -/
def Entertainment (w : World) : Prop := w.toBusinessContacts = true ∧ w.aimGoodwill

/-- 접대비 한도의 기준이 되는 '유가증권매각대금'이다(법 제25조 제1항 제2호, 구 시행령 제40조 제1항).
[법리] 매매수익 목적이 아닌 매매의 대금도 든다. -/
def InRevenueBase (w : World) : Prop := w.securitiesSale = true

/-- [법리] 유가증권지수 선물거래의 대금은 '유가증권매각대금'이 아니다. -/
def OutsideRevenueBase (w : World) : Prop := w.indexFutures = true

/-- [법리] 다시 재평가한 무상주는 차입금과다법인 지급이자 손금불산입의 '다른 법인의 주식'이다
(구 법 제18조의3 제2항 제1호). -/
def OtherCorpShare (w : World) : Prop := w.bonusShareRevalued = true

/-- [법리] 접대비는 접대 등의 행위로 지출한 것이다. 그런 방식이 아니면 접대비가 아니다. -/
def NotEntertainment (w : World) : Prop := w.notByHospitality = true

/-- [법리] 계약의 일부로 약정하여 그 계약 대금과 대가관계에 있는 지출은 접대비가 아니다. -/
def ContractConsideration (w : World) : Prop := w.partOfContract = true ∧ w.quidProQuo

/-- [법리] 자기 행사의 경비를 남에게 맡겨 지급한 것은 무상 증여가 아니어서 기부금이 아니다
(구 법 제18조). -/
def NotGift (w : World) : Prop := w.ownEventCost = true

/-- 손금불산입되는 '법인세'는 그 법인 자신의 법인세다. 제2차 납세의무로 낸 다른 법인의 법인세는 아니다
(구 법 제16조 제3호, [법리]). 손금 요건 하나만 말한다. -/
def NotOwnCorporateTax (w : World) : Prop := w.secondaryTaxPaid = true

/-- 손금에 넣지 않는 근거. -/
inductive NotDeductible (w : World) : Prop
  /-- 순자산을 감소시키는 손비가 없다: 지급하지도 않았고 지급채무도 없다
  (구 법 제9조 제3항, 법 제19조 제1항). -/
  | noOutlay : w.paid = some false → w.owes = some false → NotDeductible w
  /-- [법리] 누락수입에 대응하는 비용 등 별도 비용은 납세의무자가 증명한다. 증거가 없으면 넣지 않는다. -/
  | unprovedExtra : w.claimsExtraCost = true → w.noEvidence = true → NotDeductible w
  /-- [법리] 신고한 비용의 증빙이 허위이고 같은 금액의 다른 지출을 주장하면 납세의무자가 증명한다. -/
  | shamCost : w.shamInvoice = true → w.claimsExtraCost = true → w.noEvidence = true → NotDeductible w
  /-- [법리] 대손금은 법인의 채권을 전제한다. 처음부터 없는 가공의 채권은 대손금이 아니다
  (구 시행령 제12조 제2항 제8호, 제21조). -/
  | noClaim : w.writeOff = true → w.claimExisted = some false → NotDeductible w
  /-- [법리] 남이 부담할 비용을 대신 지급하면 특별한 사정이 없는 한 손비가 아니다(구상채권이 생길 뿐이다). -/
  | paidForOthers : w.paid = some true → w.othersBurden → NotDeductible w
  /-- [법리] 보증채무 이행은 구상채권을 생기게 할 뿐이다. 구상권을 행사할 수 있으면 대손이 아니다. -/
  | recourseLeft : w.guaranteePaid = true → w.recourseAvailable = true → NotDeductible w
  /-- 특수관계자에게 업무와 관련 없이 지급한 가지급금 상당의 지급이자는 손금에 넣지 않는다
  (구 법 제18조의3 제1항 제3호, 법 제28조 제1항 제4호 나목). -/
  | unrelatedAdvance : w.advanceOutstanding = true → w.related → w.businessUnrelated → NotDeductible w
  /-- [법리] 합병구주가 합병신주로 바뀌는 것은 자산의 대체일 뿐이고 그 차액은 평가차손이다.
  자산의 평가차손은 손금이 아니다(구 법 제16조 제6호, 법 제22조). -/
  | mergerLoss : w.mergerShareSwap = true → NotDeductible w
  /-- 자본감소절차의 일환인 자기주식 취득 대가는 자본의 환급이다(법 제19조 제1항, 구 법 제9조 제3항). -/
  | capitalReturn : w.buybackForCancellation = true → NotDeductible w
  /-- [법리] 의약품 도매상이 약국 등에 판매촉진 목적으로 준 금전은 법령이 명시적으로 금지하지 않아도
  사회질서에 위반하여 지출한 비용이어서 손금이 아니다(법 제19조 제2항). -/
  | pharmacyRebate : w.pharmacyRebate = true → NotDeductible w
  /-- [법리] 입찰 담합사례금은 지출 자체가 사회질서에 반한다(공정거래법 제19조 제1항 제8호 위반). -/
  | bidRigging : w.bidRiggingPayoff = true → NotDeductible w
  /-- [법리] 대표자 등이 주도한 분식회계를 기초로 한 배임적 성과급은 사회질서에 위반한 지출이다. -/
  | fraudBonus : w.accountingFraudByHead = true → w.bonusOnFraud = true → w.bonusBreachOfTrust = true →
      NotDeductible w
  /-- [법리] 모집할 수 없는 자에게 준 보험 모집 대가는 사회질서에 위반한 지출이다(보험업법 제83조, 제85조). -/
  | insuranceFee : w.unlawfulRecruiterFee = true → NotDeductible w
  /-- [법리] 대부중개수수료 상한을 넘긴 중개수수료는 사회질서에 위반한 지출이다(대부업법 제11조의2). -/
  | brokerFee : w.overCapBrokerFee → NotDeductible w
  /-- [법리] 확정되지 않은 금액은 손금으로 처리할 수 없다(구 법인세법 제9조 제3항). -/
  | unfixed : w.unfixedAmount → NotDeductible w
  /-- 면책된 사채를 변제한 금액은 손금으로 보지 않는다(긴급명령 제25조 제7항 후단). -/
  | dischargedLoan : w.dischargedPrivateLoan = true → w.repaidAfterDischarge = true → NotDeductible w
  /-- 수익사업의 소득을 계산할 때 고유목적사업의 경비는 손금이 아니다. -/
  | purposeCost : w.purposeBusinessCost = true → NotDeductible w
  /-- [법리] 증거가 없고 납세의무자가 증명하지 않는 필요경비는 없는 것으로 추정한다. -/
  | absentCost : w.noEvidence = true → w.taxpayerNoProof = true → NotDeductible w
  /-- [법리] 청산소득을 계산할 때 특별부가세는 법인세와 구별할 필요가 없어 자산총액에서 공제하지 않는다
  (구 법 제43조 제7항, 제16조 제3호). -/
  | liquidationTax : w.liquidationSurtax = true → NotDeductible w

/-- 손금에 넣는 근거. -/
inductive Deductible (w : World) : Prop
  /-- [법리] 구법의 공과금은 법률이 정한 경우가 아니면 손금이다. 손금 산입 공과금을 열거한
  구 시행령 제25조 제1항은 위임 범위를 벗어나 무효다(구 법 제9조 제3항, 제16조 제5호). -/
  | publicCharge : w.oldLaw = true → w.publicCharge = true → w.paid = some true → Deductible w
  /-- [법리] 대위변제 당시 주채무자와 다른 연대보증인에게 구상할 수 없으면 구상채권은 대손금이다.
  1999년 이후 법 제34조 제3항 제1호(채무보증 구상채권의 대손 배제)는 이 규칙에 담지 않은 별도의 예외다. -/
  | guaranteeLoss : w.guaranteePaid = true → w.principalNoRecourse = true → w.noCosuretyClaim = true →
      Deductible w
  /-- 부도발생일부터 6월 이상 지난 수표·어음상의 채권은 대손금이다(법 제34조 제2항, 시행령 제62조 제1항 제9호;
  구 시행령 제21조 제3호, 구 시행규칙 제9조 제2항 제8호). 저당권을 설정한 경우의 제외는 별도 예외다. 손금으로 계상해야 한다는 시기 요건은 담지 않는다. -/
  | dishonoredBill : w.billDishonoredSixMonths = true → Deductible w
  /-- 채무자의 사업 폐지로 회수할 수 없는 채권은 대손금이다(구 시행령 제21조 제1호).
  [법리] 그 사업연도에 채권 전부의 회수불능이 객관적으로 확정되어야 한다. -/
  | closedDebtor : w.writeOff = true → w.debtorClosed = true → w.debtorNoAssets = true →
      w.noRecoveryFromSeizure = true → Deductible w
  /-- [법리] 합리화기준에 따른 보증채무 인수액은 손금이다. 일찍 초과 인수한 금액은 기준의 시기와
  인수예정액에 따라 차례로 넣는다(구 조세감면규제법 제36조 제1항). -/
  | rationalization : w.assumedPerRationalization = true → Deductible w
  /-- [법리] 사업 개시의 조건으로 타인의 채무를 면책적으로 인수하며 구상권을 포기한 금액은 영업권이고
  감가상각비가 손금이다(법 제23조, 시행령 제24조 제1항 제2호 가목, 시행규칙 제12조 제1항 제2호). -/
  | goodwill : w.assumedDebtToStart = true → w.recourseWaived → Deductible w
  /-- [법리] 사업에 실질적으로 제공한 자산은 취득 원인에 흠이 있어도 감가상각 대상이다
  (구 시행령 제12조 제2항 제5호). -/
  | depreciation : w.boughtForPrice = true → w.usedInBusiness = true → Deductible w
  /-- [법리] 취득하지 못한 사업권을 위한 인건비는 무형고정자산의 취득가액이 아니라 당기 비용이다
  (구 시행규칙 제27조 제1항 제2호 별표 4). -/
  | projectWage : w.projectWages = true → w.licenseNotAcquired = true → Deductible w
  /-- [법리] 판매하는 상품의 매입가액은 확정되면 현실로 지급하지 않았어도 그 양도금액이 익금인
  사업연도의 손금이다(시행령 제19조 제1호). -/
  | goodsPayable : w.goodsPurchase = true → w.owes = some true → Deductible w
  /-- 각 사업연도 개시일 전 2년 안에 개시한 사업연도의 이월결손금은 손금이다(1961. 12. 8. 법률 제823호
  법인세법 제9조 제5항, 1962. 1. 1. 이후 종료하는 사업연도에서 생긴 것: 부칙 제3항, 시행령 부칙 제2조). -/
  | carryover (s l e : Date) : w.fyStart = some s → w.lossFyStart = some l → w.lossFyEnd = some e →
      w.lossRemaining = true → l < s → s ≤ l + 20000 → 19620101 ≤ e → Deductible w
  /-- 인건비는 손비다(구 시행령 제12조 제2항, 시행령 제19조 제3호). -/
  | wages : w.wages = true → Deductible w
  /-- [법리] 제2차 납세의무를 이행해 얻은 구상채권을 주된 납세의무자에게 행사할 수 없으면 대손금이다. -/
  | secondaryLoss : w.secondaryTaxPaid = true → w.principalNoRecourse = true → Deductible w
  /-- [법리] 연불조건의 대가로 준 이자는 매입자의 자금사정 때문에 든 금융비용이어서 그 해의 손금이다. -/
  | deferredInterest : w.deferredPaymentInterest = true → w.paid = some true → Deductible w
  /-- 강제집행·사업폐지로 회수할 수 없는 채권은 대손금이다(구 시행령 제21조 제1호). -/
  | executionLoss : w.executionFailed = true → w.debtorClosed = true → w.debtorNoAssets = true →
      Deductible w
  /-- [법리] 소멸시효가 완성된 어음채권은 대손금이다(구 시행규칙 제9조 제2항 제2호). 다른 호의 요건을
  겹쳐 갖출 필요는 없다. -/
  | limitationLoss : w.billLimitationExpired = true → Deductible w

end VJK.CIT.Deduction

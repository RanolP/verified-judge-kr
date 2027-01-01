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
  /-- 신고한 그 비용이 신고한 대로의 지출이 아님이 드러났다(실물거래 없는 자료상의 세금계산서, 납세의무자 스스로의 확인서 등). -/
  reportedFalse : Bool := false
  /-- 일한 사람에게 보수를 주기로 하는 약정이 있었다(`some false`: 약정 없이 무보수로 일했다). -/
  wageAgreed : Option Bool := none
  /-- 대손금으로 처리한 채권이다. -/
  writeOff : Bool := false
  /-- 그 채권이 실제로 있었다(`some false`: 처음부터 없는 가공의 채권). -/
  claimExisted : Option Bool := none
  /-- 가공의 채권(그 인정이자 포함)을 장부에 마지막으로 올린 사업연도. -/
  lastEntryYear : Option Nat := none
  /-- 그 금액을 손금으로 처리한(손금에 넣으려는) 사업연도. -/
  claimYear : Option Nat := none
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
  /-- [평가] 그 보증이 법인의 업무·거래와 무관하다. -/
  unrelatedGuarantee : Prop := False
  -- 적용 시점
  /-- 채무를 보증했거나 보증기간을 연장한 날. -/
  guaranteeDate : Option Date := none
  /-- 구 법인세법 제14조 제1항(채무보증 구상채권을 대손충당금 대상에서 뺌)을 적용받던 법인이다. -/
  underOldSection14 : Bool := false
  /-- 가지급금을 지급한 날. -/
  advanceDate : Option Date := none
  -- 접대비와 판매부대비용
  /-- 지출의 상대방이 사업에 관련이 있는 자들이다. -/
  toBusinessContacts : Bool := false
  /-- [평가] 지출 목적이 접대 등으로 친목을 두텁게 하여 거래관계를 원활히 하는 데 있다. -/
  aimGoodwill : Prop := False
  -- 대손 사유
  /-- 수표·어음상의 채권이 부도발생일부터 6월 이상 지났다. -/
  billDishonoredSixMonths : Bool := false
  /-- 법인이 그 채무자의 재산에 저당권을 설정하고 있다. 판결문에 말이 없으면 `none`. -/
  debtorMortgaged : Option Bool := none
  /-- 채무자가 사업을 폐지했거나 폐업 상태다. -/
  debtorClosed : Bool := false
  /-- 채무자가 부도를 내고 사실상 폐업한 때가 속한 해. -/
  debtorClosedYear : Option Nat := none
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
  /-- 합리화대상기업에 대한 보증채무를 산업합리화기준이 정한 시기에 앞서 인수예정액을 넘겨 인수했고, 그 초과액을 아직 손금에 넣지 못했다. -/
  assumedEarlyExcess : Bool := false
  -- 자산과 감가상각
  /-- 다른 회사의 채무를 인수하는 조건으로 사업(판매점 등)을 개시했다. -/
  assumedDebtToStart : Bool := false
  /-- [평가] 그 채무를 인수하면서 구상권 등을 포기한 것으로 볼 수 있다. -/
  recourseWaived : Prop := False
  /-- 대가를 지급하고 물건을 구입했다. -/
  boughtForPrice : Bool := false
  /-- 그 물건을 인도받아 제품생산 등 사업에 실제로 사용했다. -/
  usedInBusiness : Bool := false
  -- 합병
  /-- 보유하던 피합병회사 주식에 갈음하여 합병으로 존속·신설회사 주식을 받았다(그 시가가 취득가액에 못 미친다). -/
  mergerShareSwap : Bool := false
  -- 자본거래, 리베이트, 매입채무
  /-- 주식소각에 의한 감자를 위하여 자기주식을 취득하고 그 대가를 지급했다. -/
  buybackForCancellation : Bool := false
  /-- [평가] 다툼이 된 지급액이 그 자기주식 취득의 대가다(손해배상 따위의 별개 명목이 아니다). -/
  paidAsBuybackPrice : Prop := False
  /-- 의약품 도매상이 약국 등 소매상에게 금전을 지급했다. -/
  paidPharmacy : Bool := false
  /-- 그 금전은 의약품 판매촉진을 위한 것이다. -/
  drugPromotion : Bool := false
  /-- 판매할 상품·제품(분양할 부동산 포함)을 만들려고 매입한 것의 대금이다. -/
  goodsPurchase : Bool := false
  /-- 매매계약으로 정한 그 대금 가운데 아직 지급하지 않은 금액이다. -/
  unpaidPrice : Bool := false
  /-- 그 상품·제품의 양도금액을 익금에 넣은 사업연도. -/
  revenueYear : Option Nat := none
  -- 사회질서 위반 지출
  /-- 대표자 등의 주도로 분식회계가 이루어졌다. -/
  accountingFraudByHead : Bool := false
  /-- 분식한 당기순이익을 기초로 성과급을 지급했다. -/
  bonusOnFraud : Bool := false
  /-- 그 성과급을 지급한 행위로 배임죄로 처벌받았다. -/
  bonusBreachOfTrust : Bool := false
  /-- 보험대리점 등이 다른 회사에 소속된 보험설계사에게 보험 모집의 대가를 지급했다. -/
  otherFirmRecruiterFee : Bool := false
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
  /-- 경제의안정과성장에관한긴급명령 제18조로 변제의무가 면책된 사채다. -/
  dischargedPrivateLoan : Bool := false
  /-- 면책 뒤 그 사채를 사채권자에게 변제했다. -/
  repaidAfterDischarge : Bool := false
  -- 비영리법인, 인건비, 제2차 납세의무, 연불이자, 강제집행
  /-- 자신이 주최한 행사의 경비로 지급했다(지급 사무만 남에게 맡겼다). -/
  ownEventCost : Bool := false
  /-- 비영리법인이 고유목적사업인 행사를 주최하는 데 든 경비로 지급했다. -/
  purposeBusinessCost : Bool := false
  /-- 사용인(운전기사 등)에게 지급한 일당·급료 등 인건비다. -/
  wages : Bool := false
  /-- 그 비용을 납세의무자가 사실심까지 증명하지 않았다(장부·증빙을 내지 못했거나 낸 증거로 인정되지 않는다). -/
  taxpayerNoProof : Bool := false
  /-- 그 법인 자신의 소득에 대한 법인세를 납부했다. -/
  ownCorpTax : Bool := false
  /-- 제2차 납세의무를 이행해 다른 법인의 법인세를 납부했다. -/
  secondaryTaxPaid : Bool := false
  /-- 주식의 매매대금을 뒤에 나누어 치르기로 하면서 그 대금과 별도로 이자를 주기로 했다. -/
  deferredPaymentInterest : Bool := false
  /-- 확정판결에 기한 강제집행이 불능이 되었다. -/
  executionFailed : Bool := false
  /-- 강제집행을 마지막으로 시도해 불능이 된 해. -/
  executionFailedYear : Option Nat := none
  /-- 어음채권의 소멸시효가 완성되었다. -/
  billLimitationExpired : Bool := false
  /-- 어음채권의 소멸시효가 완성된 해. -/
  billExpiredYear : Option Nat := none
  /-- 청산기간 중 자산 양도에 대한 자기의 특별부가세다. -/
  liquidationSurtax : Bool := false
  /-- 법리가 "특별한 사정이 없는 한"이라고 남겨 둔 예외 사정이 있다. 판결문에 말이 없으면 `none`. -/
  specialCircumstance : Option Bool := none

def World.base : World := {}

/-- 접대비에 해당한다(구 법 제18조의2 제3항, 법 제25조 제4항 및 [법리]). 해당하면 한도 안에서만 손금이다.
한도를 넘었는지는 이 술어가 말하지 않는다. -/
def Entertainment (w : World) : Prop := w.toBusinessContacts = true ∧ w.aimGoodwill

/-- 접대비 한도의 기준이 되는 '유가증권매각대금'이다(법 제25조 제1항 제2호, 구 시행령 제40조 제1항).
[법리 securities_sale] 매매수익 목적이 아닌 매매의 대금도 든다(2005두8924 s19). -/
def InRevenueBase (w : World) : Prop := w.securitiesSale = true

/-- [법리 index_futures] 유가증권지수 선물거래의 대금은 구 시행령 제40조 제1항의 '유가증권매각대금'이 아니다(2005두8924 s11). -/
def OutsideRevenueBase (w : World) : Prop := w.indexFutures = true

/-- [법리 revalued_share] 다시 재평가한 무상주는 재평가차액이 장부가액이 되므로(구 시행령 제12조 제1항 제5호, 제43조의2 제8항) 차입금과다법인 지급이자 손금불산입의 '다른 법인의 주식'이다
(구 법 제18조의3 제2항 제1호, 2005두9552 s17·s20). 이 제도는 1999년부터 조세특례제한법 제135조로 옮겨졌고 법률 제7839호(2005. 12. 31.)로
삭제되어, 2006. 1. 1. 이후 개시하는 사업연도에는 없다. -/
def OtherCorpShare (w : World) : Prop :=
  w.bonusShareRevalued = true ∧ (w.oldLaw = true ∨ ∃ s, w.fyStart = some s ∧ s < 20060101)

/-- 채무보증 구상채권의 대손 배제(법 제34조 제3항 제1호, 현행 제19조의2 제2항 제1호)가 생기기 전이다.
법률 제5581호 부칙 제6조 제3항: 1999. 1. 1. 이후 보증하거나 기간을 연장하는 분부터, 종전 제14조 제1항을 적용받던
법인은 1998. 1. 1. 이후 분부터. 시행령이 정한 예외 보증은 담지 않는다(증명하지 못하는 쪽). -/
def BeforeGuaranteeBan (w : World) : Prop :=
  w.oldLaw = true ∨ ∃ g, w.guaranteeDate = some g ∧ g < (if w.underOldSection14 then 19980101 else 19990101)

/-- 대손금으로 손금에 넣을 수 없는 업무무관 가지급금(법 제34조 제3항 제2호, 현행 제19조의2 제2항 제2호).
같은 부칙: 1999. 1. 1. 이후 지급하는 분부터. 지급일도 구법 적용도 확인되지 않으면 배제 대상으로 본다. -/
def ExcludedAdvance (w : World) : Prop :=
  w.advanceOutstanding = true ∧ w.related ∧ w.businessUnrelated ∧
    ¬ (w.oldLaw = true ∨ ∃ d, w.advanceDate = some d ∧ d < 19990101)

/-- 손금불산입되는 '법인세'는 그 법인 자신의 법인세다. 제2차 납세의무로 낸 다른 법인의 법인세는 아니다
(구 법 제16조 제3호, [법리 own_tax] 85누821 s13·s14). 손금 요건 하나만 말한다. -/
def NotOwnCorporateTax (w : World) : Prop := w.secondaryTaxPaid = true

/-- 지급할 채무가 없다. 보수를 주기로 한 약정 없이 무보수로 일한 사람에게는 임금을 줄 채무가 없다
(민법 제655조: 고용은 보수를 지급할 것을 약정해야 효력이 생긴다). -/
def NoDebt (w : World) : Prop := w.owes = some false ∨ w.wageAgreed = some false

/-- 그 사업연도에 채권 전부의 회수불능이 객관적으로 확정되었다: 채무자가 그 해에 폐업했고(또는 그 해에 강제집행이 불능이 되었고)
채무자에게 집행할 자산이 없다. 사업연도는 역년으로 본다.
[법리 closed_debtor] 대손금은 손금에 넣는 연도에 전부의 회수불능이 객관적으로 확정된 채권에 한한다. 폐업만으로는 모자라고
남은 재산이 없음이 확정되어야 한다(86누234, 2000두2181, 2024두60435, 2006두1098 s30). -/
def FixedIn (w : World) (event : Option Nat) : Prop :=
  w.debtorNoAssets = true ∧ ∃ y, event = some y ∧ w.claimYear = some y

/-- 강제집행·사업폐지로 회수할 수 없어 그 사업연도의 대손금이 되는 채권이다(구 시행령 제21조 제1호).
[법리 loss_recorded] 법으로는 소멸하지 않은 채권은 법인이 대손으로 회계처리를 한 때에만 손금이 된다(87누465, 2001두489).
강제집행불능조서 같은 서류는 요건이 아니다(88누3123 s12). -/
def ExecutionLoss (w : World) : Prop :=
  ¬ ExcludedAdvance w ∧ w.writeOff = true ∧ w.executionFailed = true ∧ w.debtorClosed = true ∧ FixedIn w w.executionFailedYear

/-- 어음법의 소멸시효가 완성되어 그 사업연도의 대손금이 되는 어음채권이다(구 시행규칙 제9조 제2항 제2호).
[법리 any_ground] 대손 사유는 하나만 갖추면 되고 다른 호의 요건을 겹쳐 갖출 필요는 없다(78누384, 88누3123 s12).
[법리 expiry_year] 청구권이 법으로 소멸한 채권은 회계처리와 관계없이 소멸한 날이 속하는 사업연도의 손금이다(87누465, 88누3123 s8). -/
def BillLimitationLoss (w : World) : Prop :=
  ¬ ExcludedAdvance w ∧ w.billLimitationExpired = true ∧ ∃ y, w.billExpiredYear = some y ∧ w.claimYear = some y

/-- 감가상각의 대상이 되는 자산이다(구 시행령 제12조 제2항 제5호).
[법리 depreciable] 사업에 실질적으로 제공한 것이면, 사실상의 소유권을 얻어 현실적으로 지배하는 자산도 들고 취득 원인이 적법·유효할
필요는 없다(2007두4049 s10). 상각액이 한도 안인지는 이 술어가 말하지 않는다. -/
def Depreciable (w : World) : Prop := w.boughtForPrice = true ∧ w.usedInBusiness = true

/-- 손금에 넣지 않는 근거. -/
inductive NotDeductible (w : World) : Prop
  /-- 순자산을 감소시키는 손비가 없다: 지급하지도 않았고 지급채무도 없다
  (구 법 제9조 제3항, 법 제19조 제1항. 임금채무는 민법 제655조의 보수 약정이 있어야 한다: `NoDebt`). -/
  | noOutlay : w.paid = some false → NoDebt w → NotDeductible w
  /-- [법리 extra_cost_burden] 누락수입에 대응하는 별도 비용은 장부·증빙으로 밝혀지지 않는 한 총손금에 이미 들어 있는 것으로 보고,
  공제를 구하는 납세의무자가 증명한다(98두328, 2002두2673 s19). 증거가 없으면 넣지 않는다. -/
  | unprovedExtra : w.claimsExtraCost = true → w.noEvidence = true → NotDeductible w
  /-- [법리 false_cost_burden] 신고한 비용이 허위임이 드러났거나 스스로 시인하면서 같은 금액의 다른 지출을 주장하면 그 존재와 액수는
  납세의무자가 증명한다(94누5816, 94누3407, 2004두14168 s10). 증거가 없으면 넣지 않는다. -/
  | shamCost : w.reportedFalse = true → w.claimsExtraCost = true → w.noEvidence = true → NotDeductible w
  /-- [법리 fictitious_claim] 대손금은 회수할 수 없는 '채권'이다(구 시행령 제12조 제2항 제8호, 제21조). 처음부터 없는 가공의 채권은
  대손금이 아니다(2003두6870 s8).
  전에 잘못 올린 것을 그 뒤의 사업연도에 바로잡는 손실(전기오류수정손실)이라 해도 그 사업연도의 손금이 아니다: 그 때문에 귀속사업연도가
  달라지면 기업회계기준을 적용하지 않는다(구 시행령 제37조의2 제1항 제5호, 구 법 제17조 제3항 단서). -/
  | noClaim (e c : Nat) : w.writeOff = true → w.claimExisted = some false → w.lastEntryYear = some e →
      w.claimYear = some c → e < c → NotDeductible w
  /-- [법리] 남이 부담할 비용을 대신 지급하면 특별한 사정이 없는 한 손비가 아니다(구상채권이 생길 뿐이다). -/
  | paidForOthers : w.paid = some true → w.othersBurden → NotDeductible w
  /-- [법리 guarantee] 보증채무 이행은 구상채권을 생기게 할 뿐이다. 구상권을 행사할 수 있으면 대손이 아니다
  (87누737 s11, 2001두489, 2005두4731 s15). -/
  | recourseLeft : w.guaranteePaid = true → w.recourseAvailable = true → NotDeductible w
  /-- 특수관계자에게 업무와 관련 없이 지급한 가지급금 상당의 지급이자는 손금에 넣지 않는다
  (구 법 제18조의3 제1항 제3호, 법 제28조 제1항 제4호 나목). -/
  | unrelatedAdvance : w.advanceOutstanding = true → w.related → w.businessUnrelated → NotDeductible w
  /-- [법리 merger_swap] 합병구주가 합병신주로 바뀌는 것은 자산의 대체일 뿐이고 그 차액은 평가차손이다(2008두2330 s13·s14).
  주식의 평가차손은 손금이 아니다: 구 법 제16조 제6호가 빼 주는 자산(구 시행령 제27조 제1항)에 유가증권은 없고, 유가증권은 원가법으로만
  평가한다(제37조의3 제6항. 제9항의 창업투자회사 주식은 다루지 않는다). 기업회계기준을 따랐다는 주장도, 세법이 자산 평가를 달리 정한
  경우여서 통하지 않는다(제37조의2 제1항 제2호·제4호). -/
  | mergerLoss : w.mergerShareSwap = true → NotDeductible w
  /-- 자본감소절차의 일환인 자기주식 취득 대가는 자본의 환급이다(법 제19조 제1항, 구 법 제9조 제3항). -/
  | capitalReturn : w.buybackForCancellation = true → w.paidAsBuybackPrice → NotDeductible w
  /-- [법리 rebate] 의약품 도매상이 약국 등에 판매촉진 목적으로 준 금전은 법령이 명시적으로 금지하지 않아도
  사회질서에 위반하여 지출한 비용이어서 손금이 아니다(법 제19조 제2항, 2012두7608 s27. 견본품처럼 상관행이 허용하는 것은 말하지 않는다). -/
  | pharmacyRebate : w.paidPharmacy = true → w.drugPromotion = true → NotDeductible w
  /-- [법리 fraud_bonus] 대표자 등이 주도한 분식회계를 기초로 한 배임적 성과급은 사회질서에 위반한 지출이다(법 제19조 제2항,
  2022두42020 s16). -/
  | fraudBonus : w.accountingFraudByHead = true → w.bonusOnFraud = true → w.bonusBreachOfTrust = true →
      NotDeductible w
  /-- [법리 insurance_fee] 다른 회사에 소속된 보험설계사에게 준 보험 모집 대가는 보험업법의 모집 질서(제85조)를 어긴 것이어서
  사회질서에 위반한 지출이다(법 제19조 제2항, 2025두36013 s16·s17). -/
  | insuranceFee : w.otherFirmRecruiterFee = true → NotDeductible w
  /-- [법리] 대부중개수수료 상한을 넘긴 중개수수료는 사회질서에 위반한 지출이다(대부업법 제11조의2). -/
  | brokerFee : w.overCapBrokerFee → NotDeductible w
  /-- 면책된 사채를 변제한 금액은 손금으로 보지 않는다(경제의안정과성장에관한긴급명령 제25조 제7항 후단). -/
  | dischargedLoan : w.dischargedPrivateLoan = true → w.repaidAfterDischarge = true → NotDeductible w
  /-- [법리 purpose_cost] 고유목적사업인 행사를 주최하는 데 든 경비는 비영리사업의 손비이므로 수익사업의 손금이 아니다
  (구 시행령 제2조 제2항의 구분경리, 88누7248). 그 행사가 수익사업의 매출을 늘리므로 광고선전비·영업비용이라는 주장이 있어도
  마찬가지라는 것은 83누4 s17뿐이다. -/
  | purposeCost : w.purposeBusinessCost = true → NotDeductible w
  /-- [법리 absent_cost] 증거가 없고 납세의무자가 증명하지 않는 필요경비는 없는 것으로 추정한다(86누121 s38, 88누9978, 93누14400,
  2002두1588). 과세관청이 손쉽게 증명할 수 있는 경우는 그렇지 않은데(86누121 s40), 조사해도 그 비용을 인정할 자료가 없다는
  `noEvidence`가 그 경우를 뺀다. -/
  | absentCost : w.noEvidence = true → w.taxpayerNoProof = true → NotDeductible w
  /-- [법리 liquidation_tax] 청산소득을 계산할 때 특별부가세는 자산총액에서 공제하지 않는다: 청산소득 계산에는 제16조를 준용하고(구 법 제43조 제7항),
  제16조 제3호는 납부할 법인세를 손금에 넣지 않으며, 특별부가세는 법인세로서 납부하는 것이다(구 법 제1조 제5항. 98두9363 s10). -/
  | liquidationTax : w.liquidationSurtax = true → NotDeductible w

/-- 면책된 사채를 갚은 금액이 손금이 아니다(경제의안정과성장에관한긴급명령 제25조 제7항 후단). 법인이 그 금액을 손금으로 처리한
셈인지와 익금 가산이 옳은지는 말하지 않는 약한 목표다. -/
def DischargedLoanBarred (w : World) : Prop :=
  w.dischargedPrivateLoan = true ∧ w.repaidAfterDischarge = true ∧ NotDeductible w

/-- 손금에 넣는 근거. -/
inductive Deductible (w : World) : Prop
  /-- [법리] 구법의 공과금은 법률이 정한 경우가 아니면 손금이다. 손금 산입 공과금을 열거한
  구 시행령 제25조 제1항은 위임 범위를 벗어나 무효다(구 법 제9조 제3항, 제16조 제5호). -/
  | publicCharge : w.oldLaw = true → w.publicCharge = true → w.paid = some true → Deductible w
  /-- [법리 guarantee] 대위변제 당시 주채무자와 다른 연대보증인에게 자력이 없어 구상할 수 없으면 구상채권은 대손금이다
  (2001두489, 85누821 s10, 87누737 s11). [법리 loss_recorded] 법인이 손금으로 처리했어야 한다(87누465, 2001두489).
  업무와 무관한 보증이면 그렇지 않다.
  법 제34조 제3항 제1호(채무보증 구상채권의 대손 배제, 법률 제5581호)가 적용되는 보증에는 쓰지 않는다
  (`BeforeGuaranteeBan`). -/
  | guaranteeLoss : BeforeGuaranteeBan w → w.writeOff = true → w.guaranteePaid = true → w.principalNoRecourse = true → w.noCosuretyClaim = true →
      ¬ w.unrelatedGuarantee → Deductible w
  /-- 부도발생일부터 6월 이상 지난 수표·어음상의 채권은 대손금이다(법 제34조 제2항, 시행령 제62조 제1항 제9호;
  구 시행령 제21조 제3호, 구 시행규칙 제9조 제2항 제8호). 법인이 채무자의 재산에 저당권을 설정하고 있으면 뺀다.
  손금으로 계상한 날의 사업연도에 넣는다는 시기 요건(시행령 제62조 제3항)은 담지 않는다. -/
  | dishonoredBill : ¬ ExcludedAdvance w → w.billDishonoredSixMonths = true → w.debtorMortgaged ≠ some true → Deductible w
  /-- 채무자의 사업 폐지로 회수할 수 없는 채권은 대손금이다(구 시행령 제21조 제1호).
  [법리 closed_debtor] 그 사업연도에 채권 전부의 회수불능이 객관적으로 확정되어야 한다(`FixedIn`). 담보에서도 배당받을 수 없어야 한다.
  [법리 loss_recorded] 법인이 대손으로 회계처리를 했어야 한다(87누465, 2001두489). -/
  | closedDebtor : ¬ ExcludedAdvance w → w.writeOff = true → w.debtorClosed = true →
      w.noRecoveryFromSeizure = true → FixedIn w w.debtorClosedYear → Deductible w
  /-- [법리 rationalization] 합리화기준에 따른 보증채무 인수액은 손금이다(구 조세감면규제법 제36조 제1항). 정한 시기에 앞서 예정액을 넘겨
  인수했어도 기준을 어긴 것이 아니고, 그 초과액은 기준의 시기와 인수예정액에 따라 차례로 넣는다(2005두9552 s9). -/
  | rationalization : w.assumedEarlyExcess = true → Deductible w
  /-- [법리] 사업 개시의 조건으로 타인의 채무를 면책적으로 인수하며 구상권을 포기한 금액은 영업권이고
  감가상각비가 손금이다(법 제23조, 시행령 제24조 제1항 제2호 가목, 시행규칙 제12조 제1항 제2호). -/
  | goodwill : w.assumedDebtToStart = true → w.recourseWaived → Deductible w
  /-- [법리 goods_payable] 판매하는 상품의 매입가액은 계약으로 확정되면 현실로 지급하지 않았어도, 특별한 사정이 없는 한 그 양도금액이
  익금인 사업연도의 손금이다(시행령 제19조 제1호, 2010두17847 s9). 나중에 확정된 대금은 그렇지 않다(s12). -/
  | goodsPayable (y : Nat) : w.goodsPurchase = true → w.unpaidPrice = true → w.revenueYear = some y → w.claimYear = some y →
      w.specialCircumstance ≠ some true → Deductible w
  /-- 각 사업연도 개시일 전 2년 안에 개시한 사업연도의 이월결손금은 손금이다(1961. 12. 8. 법률 제823호
  법인세법 제9조 제5항, 1962. 1. 1. 이후 종료하는 사업연도에서 생긴 것: 부칙 제3항, 시행령 부칙 제2조).
  [법리 decree_conflict] 같은 결손금을 개시일 전 1년 안의 것으로 줄인 시행령 부칙 제6항 단서는 법률에 저촉되어 적용하지 않는다
  (66누100 s26. 82누361은 다른 시행령 규정에 관한 것이다). -/
  | carryover (s l e : Date) : w.fyStart = some s → w.lossFyStart = some l → w.lossFyEnd = some e →
      w.lossRemaining = true → l < s → s ≤ l + 20000 → 19620101 ≤ e → Deductible w
  /-- 인건비는 손비다(구 시행령 제12조 제2항 제3호, 시행령 제19조 제3호). -/
  | wages : w.wages = true → Deductible w
  /-- [법리 deferred_interest] 주식을 연불조건으로 사면서 대금과 따로 준 이자는 매입자의 자금사정 때문에 든 금융비용이어서, 법인세법에 특별한
  제한규정이 없는 한 그 해의 손금이다(85누937 s10·s11, 86누292 s9, 92누13622). -/
  | deferredInterest : w.deferredPaymentInterest = true → w.paid = some true → w.specialCircumstance ≠ some true → Deductible w
  /-- 강제집행·사업폐지로 회수할 수 없는 채권은 대손금이다. -/
  | executionLoss : ExecutionLoss w → Deductible w
  /-- 소멸시효가 완성된 어음채권은 대손금이다. -/
  | limitationLoss : BillLimitationLoss w → Deductible w

end VJK.CIT.Deduction

import VerifiedJudgeKr.Basic

/-!
# 원천징수의무 (명제 규칙)

소득세법 제127조(구 제142조), 법인세법 제73조·제98조(구 제39조·제59조)와 그 주변 조문·조세조약·판례 법리.
조문 원문은 싣지 않는다. 버전은 `docs/pit127/versions.md`, 참조는 `docs/pit127/rules.json`의 `statutes`에 있다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것.
2. **평가적 원시 술어**(`World`의 `Prop` 필드): 원자 사실로 풀지 못한 판단. `Assessments`에만 쓴다.
3. **규칙**(`def`): 조문 또는 `[법리]`(출처는 `rules.json`의 `doctrines`).

도관·실질귀속자, 수익적 소유자, 외국법인 해당, 노하우 도입처럼 "제반 사정을 종합해" 정하는 판단은
그 판단 자체가 다툼이므로 술어를 만들지 않았다. 그런 쟁점은 미증명이다. 사람 검토 전이다.
-/

namespace VJK.PIT.Withholding

/-! ## 원자 사실의 어휘 -/

/-- 원천징수세액의 과세표준에 들어간 소득의 종류. -/
inductive Kind
  | interest | dividend | business | realEstate
  /-- 갑종 근로소득. -/
  | wageA
  /-- 을종 근로소득. -/
  | wageB
  | otherIncome | retirement
  deriving Repr, DecidableEq

/-- 원고가 그 돈을 낸 지위. -/
inductive Basis
  /-- 자기가 주채무자·매수인으로서 냈다. -/
  | principal
  /-- 자기가 선 보증채무의 이행으로 냈다. -/
  | guarantee
  /-- 다른 사람이 발행한 어음의 지급은행으로서, 발행인의 당좌계좌에서 어음금을 빼내어 냈다. -/
  | draweeBank
  deriving Repr, DecidableEq

/-- 그 소득을 실제로 낸 사람. 남에게 시켜 낸 경우(대리·위임)는 어휘에 없다. -/
inductive PaidBy
  | plaintiff
  /-- 원고가 주채무자인 채무의 보증인이 자기 보증서에 따른 채무의 이행으로 냈다. -/
  | guarantor
  /-- 제3자가 원고의 채무를 대위변제했다. -/
  | subrogator
  deriving Repr, DecidableEq

/-- 나라(거주지국). -/
inductive Country
  | usa | germany | austria | luxembourg
  deriving Repr, DecidableEq

/-- 주식을 발행한 회사의 갈래. -/
inductive StockIssuer
  | bank
  /-- 부동산을 과다 보유한 회사(2015두2611이 그 주식의 양도소득을 따로 다룬다). -/
  | realEstateHeavy
  deriving Repr, DecidableEq

/-- 양도대가를 정한 방식. -/
inductive Consideration
  /-- 계약 때 금액을 정했다(미화 달러). -/
  | fixed (usd : Nat)
  /-- 양도 뒤의 매출·사용·처분에 따라 정해진다. -/
  | contingentOnUse
  deriving Repr, DecidableEq

/-- 가집행선고부 판결 뒤에 돈을 준 까닭. -/
inductive PaymentMotive
  /-- 가집행을 면하려고. -/
  | avoidExecution
  /-- 다툼 없이 스스로 갚으려고(임의변제). -/
  | voluntary
  deriving Repr, DecidableEq

/-- 받은 이익의 모습. -/
inductive Benefit
  | cash
  /-- 자산을 무상·저가로 이용한 이익. -/
  | useOfAsset
  deriving Repr, DecidableEq

/-- 징수처분을 다투는 사유. -/
inductive Challenge
  /-- 앞선 소득금액변동통지의 내용. -/
  | noticeContent
  /-- 징수처분 자체의 하자. -/
  | ownDefect
  deriving Repr, DecidableEq

/-- 국내에서 돈을 빌린 자에게 빌려준 자. -/
inductive Lender
  /-- 국내사업장(지점)의 외국 본점. -/
  | foreignHeadOffice
  | unrelated
  deriving Repr, DecidableEq

/-- 과세관청이 한·룩 조세조약을 적용하지 않은 이유. -/
inductive DenialReason
  | notResident | notBeneficialOwner | art28Holding
  deriving Repr, DecidableEq

/-- 근로자에게 급여를 지급한 곳. -/
inductive WagePayer
  | domesticBranch
  /-- 국외에 있는 외국법인 본사·지점. -/
  | foreignOffice
  deriving Repr, DecidableEq

/-- 단체·법인의 법형식. -/
inductive Form
  | corporation
  | limitedPartnership
  deriving Repr, DecidableEq

/-- 양도·지급의 대상 자산. -/
inductive Asset
  | trademark
  | stock (issuer : StockIssuer)
  deriving Repr, DecidableEq

/-- 지주회사·펀드 등의 유일한 사업목적. -/
inductive Purpose
  /-- 자회사 지배. -/
  | controlSubsidiaries
  /-- 투자수익 획득·분배. -/
  | investmentReturns
  deriving Repr, DecidableEq

/-- 비과세·면제의 근거. -/
inductive ExemptBasis
  /-- 조세조약. -/
  | treaty
  /-- 법인세법·조세특례제한법. -/
  | domesticLaw
  deriving Repr, DecidableEq

/-- 외국법인이 국내 자산을 증여받아 생긴 소득(구 법인세법 제93조 제10호 (다)목)에 세금이 매겨졌는지. -/
inductive GiftIncomeTax
  /-- 법인세가 실제로 과세되었다. -/
  | taxed
  /-- 조세조약에 따라 과세되지 않았다(비과세·면제). -/
  | exemptByTreaty
  /-- 그 밖의 이유로 과세되지 않았다. -/
  | notTaxed
  deriving Repr, DecidableEq

/-- 과세관청이 조세특례제한법의 감면과 조약의 제한세율이 겹치는 배당의 세액을 셈한 방식. -/
inductive ReliefMethod
  /-- 전체 배당금에서 감면을 적용한 뒤 국내세율로 셈한 세액과 전체 배당금에 제한세율을 곱한 세액 가운데 적은 금액. -/
  | lesserOfWhole
  /-- 감면되지 않은 배당금에만 제한세율을 곱한 금액. -/
  | treatyRateOnTaxed
  /-- 감면결정을 받은 지분의 배당만 위의 적은 금액으로 셈하고, 나머지 지분의 배당에는 제한세율만 곱한 금액. -/
  | splitByShare
  deriving Repr, DecidableEq

structure World where
  /-- 법리가 "특별한 사정이 없는 한"이라고 유보한 사정이 있다. 판결문이 그런 사정이 없다고 따로 말하지 않으면 전제로 적지 않고,
  목표 앞의 가정 `w.special ≠ some true`로 드러낸다. -/
  special : Option Bool := none
  /-- 과세관청이 원고에게 그 소득의 원천징수세액을 징수(부과)하는 처분을 했다. -/
  collected : Bool := false
  -- 지급과 지급자
  paidBy : Option PaidBy := none
  basis : Option Basis := none
  -- 급여
  wagePayer : Option WagePayer := none
  wageExpensedAtBranch : Bool := false
  incomeYear : Option Nat := none
  -- 법인 자금의 유출
  salesOmitted : Bool := false
  /-- 누락한 매출대금을 대표이사에게서 받은 가수금으로 회계처리했다. -/
  bookedAsLoanFromRep : Bool := false
  isRepresentative : Bool := false
  embezzled : Bool := false
  /-- 횡령한 돈이 횡령한 그 사람에게 귀속되었다. -/
  embezzledKept : Bool := false
  /-- 채권자 불분명 사채이자로 손금불산입해 대표자 상여로 처분했다. -/
  unknownCreditorInterestAsRepBonus : Bool := false
  -- 지급 시기·성립·소멸
  /-- 법인이 소득금액변동통지서를 받은 날. -/
  noticeReceived : Option Date := none
  recipientDied : Option Date := none
  dispositionDate : Option Date := none
  /-- 원천납세의무자가 그 세액을 전부 납부한 날. -/
  sourceTaxPaid : Option Date := none
  /-- 원천징수의무자가 기한까지 징수세액을 납부하지 않았다. -/
  missedDueDate : Bool := false
  reorganizationStart : Option Date := none
  disputeInCourt : Bool := false
  /-- 다툼이 된 채권이 퇴직금 등 퇴직급여다. -/
  disputedRetirementPay : Bool := false
  /-- 가집행선고부 판결 뒤 불복상소하고 지급했다. -/
  paidAfterAppealUnderProvisionalExecution : Bool := false
  paymentMotive : Option PaymentMotive := none
  benefit : Option Benefit := none
  -- 처분·절차
  baseIncludes : List Kind := []
  baseIncludesTaxGrossUp : Bool := false
  /-- 처분사유를 바꿔도 소득금액이 같다. -/
  sameIncomeAmount : Bool := false
  /-- 사실심 변론종결 전에 처분사유를 바꿨다. -/
  changedBeforeFactClose : Bool := false
  /-- 바꾼 처분사유가 말하는 소득의 종류. -/
  newGroundKinds : List Kind := []
  /-- 원고가 징수처분을 다투며 든 사유 전부. -/
  challenges : Option (List Challenge) := none
  /-- 납세고지서로 고지한 세금이 걸린 소득의 종류. -/
  noticeTaxKind : Option Kind := none
  /-- 납세고지서에 과세표준·세율·산출근거를 적지 않았다. -/
  noticeOmitsBasis : Bool := false
  /-- 납세고지서에 적힌 과세표준·산출세액(원)과 세율(%). -/
  noticeBase : Option Nat := none
  noticeTax : Option Nat := none
  noticeRate : Option Nat := none
  /-- 납세고지서에 종전 세율과 그보다 늘려 경정한다는 취지가 있다. -/
  noticePriorRate : Option Nat := none
  -- 공동사업
  /-- 어떤 사업을 함께 추진했다. -/
  jointlyConducted : Bool := false
  /-- 그 세금이 그 사업의 자금을 마련하려고 한 거래에서 나왔다. -/
  taxFromJointFunding : Bool := false
  -- 조세특례
  exemptionDecidedPct : Option Nat := none
  laterAcquiredFromDomesticPct : Option Nat := none
  separateDecisionForLater : Option Bool := none
  -- 채권 이자
  soldBondDuringInterestPeriod : Bool := false
  bondIssuedByDomesticCorp : Bool := false
  sellerIsDomesticCorp : Bool := false
  -- 국내원천소득
  payerIsDomesticCorp : Bool := false
  /-- 차입자가 지급자와 별개로 설립된 외국법인이다. -/
  borrowerIsSeparateForeignCorp : Bool := false
  lenderIsForeign : Bool := false
  -- 과소자본
  lender : Option Lender := none
  financialBusiness : Bool := false
  /-- 국외지배주주 차입금이 출자지분의 이 배수를 넘었다. -/
  borrowedOverEquityTimes : Option Nat := none
  interestPaidToLender : Bool := false
  -- 위약금
  forfeitureClause : Bool := false
  depositForfeited : Bool := false
  /-- 몰취된 계약금이 국내에서 지급된 것이다. -/
  depositPaidInKorea : Bool := false
  sellerIsForeignCorp : Bool := false
  -- 조약
  payeeForm : Option Form := none
  payeeUsLaw : Bool := false
  /-- 쟁점이 다루는 몫(그 구성원에게 귀속되는 소득 부분)의 구성원이 모두 이 나라 거주자다. 단체 전체일 필요는 없다. -/
  shareResidence : Option Country := none
  /-- 단체의 구성원 가운데 이 나라들의 거주자가 있다. -/
  memberResidences : List Country := []
  /-- 문제 된 조세조약의 상대국. -/
  treatyState : Option Country := none
  /-- 룩셈부르크 법에 따라 설립된 회사다. -/
  luxIncorporated : Bool := false
  luxTaxpayer : Bool := false
  luxExemptByFundLaw : Bool := false
  solePurpose : Option Purpose := none
  denialReasons : List DenialReason := []
  asset : Option Asset := none
  consideration : Option Consideration := none
  patentUnregisteredInKorea : Bool := false
  /-- 잉여금 가운데 기업회계상 잉여금을 자본에 전입해 주주가 무상주를 받았다. -/
  accountingSurplusCapitalized : Bool := false
  bonusSharesIssued : Bool := false
  -- 외국법인의 주식 양도와 지급명세서
  /-- 외국법인이 국내 주식을 양도한 날. -/
  stockSoldOn : Option Date := none
  /-- 주식을 상장하면서 이미 발행된 주식을 외국법인이 판 것이다(구주매각). -/
  listedOldSharesSold : Bool := false
  /-- 원고가 그 주식을 발행한 내국법인이다. -/
  isIssuer : Bool := false
  /-- 쟁점이 다루는 소득이 과세되지 않거나 면제된 근거. -/
  exemptBasis : Option ExemptBasis := none
  /-- 구 법인세법 제98조의4의 비과세·면제신청을 했다. -/
  treatyExemptionApplied : Option Bool := none
  /-- 그 소득의 지급명세서를 냈다. -/
  statementFiled : Option Bool := none
  /-- 국내사업장이 없는 외국법인이 증여받은 내국법인 발행 주식을 양도했다. -/
  giftedSharesSold : Bool := false
  /-- 그 주식을 증여받아 생긴 소득에 세금이 매겨졌는지. -/
  giftIncomeTax : Option GiftIncomeTax := none
  -- 감면과 제한세율이 겹치는 배당
  /-- 감면받는 외국투자가에게 배당금을 지급한 날(여럿이면 가장 이른 날). -/
  dividendPaidOn : Option Date := none
  /-- 그 외국투자가의 배당에 조세조약의 제한세율이 적용된다. -/
  treatyRateInvestor : Bool := false
  /-- 감면을 적용해 법인세를 신고하기 시작한 사업연도. -/
  reliefTakenFrom : Option Nat := none
  reliefMethod : Option ReliefMethod := none
  -- 평가적 원시 술어
  /-- [평가] 장차 반제해야 할 채무다(반제를 예정하지 않은 명목상 가공채무가 아니다). -/
  repayableDebt : Prop
  /-- [평가] 법인의 실질적 경영자다. -/
  realManager : Prop
  /-- [평가] 소득금액변동통지의 하자가 당연무효 사유다. -/
  noticeVoid : Prop
  /-- [평가] 원천징수세액을 뺀 잔액을 지급했다는 것이 증명되었다. -/
  netPaymentProven : Prop
  /-- [평가] 구 법인세법 시행령 제162조의2 제1항 단서가 든 제1호·제6호 밖의 제출 면제 사유에 해당한다. -/
  otherStatementException : Prop

def World.base : World where
  repayableDebt := True
  realManager := True
  noticeVoid := False
  netPaymentProven := False
  otherStatementException := False

/-! ## 지급자 -/

/-- 원고가 자기 채무(주채무·보증채무)의 이행으로 실제로 냈다. 지급은행이 발행인의 계좌에서 어음금을 내준 것은 남의 채무를 낸 것이다
([법리 drawee_bank] 2017두48543. 약속어음의 채무자가 발행인이라는 것은 어음법 제78조 제1항이 말한다). -/
def PaysOwnDebt (w : World) : Prop :=
  w.paidBy = some .plaintiff ∧ (w.basis = some .principal ∨ w.basis = some .guarantee)

/-- [법리 own_obligation] 내국법인에 이자소득 등을 주는 경우(법인세법 제73조 제1항)의 "지급하는 자"는 특별한 사정이 없는 한
자신의 채무이행으로 실제 지급한 자다. 특별한 사정이 있으면 이 규칙은 어느 쪽인지 정하지 못하므로 부정하지 않는다. -/
def PayerOfIncome73 (w : World) : Prop := PaysOwnDebt w ∨ w.special = some true

/-- [법리 own_obligation_foreign] 외국법인에 국내원천 이자소득을 주는 경우(법인세법 제98조 제1항, 구 제59조 제1항)의
"지급하는 자"는 자신의 채무이행으로 실제 지급한 자다. 외국차관자금의 특칙(같은 조 제4항)은 다루지 않는다. -/
def PayerOfIncome98 (w : World) : Prop := PaysOwnDebt w

/-! ## 급여 -/

/-- 을종 근로소득: 국외의 외국법인(국내지점 제외)이 지급한 급여. 구 소득세법 제21조 제1항 제2호 (나)목(1995. 12. 31.까지).
국내사업장이 손금으로 계상한 급여를 그 사업장 지급으로 보는 규정(법률 제4019호, 1989. 1. 1.)은 그 뒤에만 적용한다. -/
def ClassBWage (w : World) : Prop :=
  w.wagePayer = some .foreignOffice ∧ ∃ y, w.incomeYear = some y ∧ y < 1989

/-! ## 사외유출과 상여 -/

/-- [법리 omitted_sales] 누락한 매출대금을 대표이사에게 갚아야 할 가수금으로 계상했으면 대표이사에게 유출된 것이다.
법리가 유보한 특별한 사정(애당초 갚을 생각이 없는 명목만의 가공채무)은 `repayableDebt`의 부정으로 들어 있다. -/
def OutflowToRepresentative (w : World) : Prop :=
  w.salesOmitted = true ∧ w.bookedAsLoanFromRep = true ∧ w.repayableDebt

/-- [법리 embezzled_salary] 대표이사·실질적 경영자가 지위를 이용해 법인 자금을 횡령해 자기에게 귀속시킨 금액은 특별한 사정이
없는 한 근로소득이다. 사후에 돌려놓아도 달라지지 않는다(그래서 반환 여부는 요건이 아니다). 법인의 사업에 쓴 것이 분명하거나,
대표이사라도 실질은 피용자여서 법인이 손해배상채권을 갖는 경우(2002두9254)는 `special`에 든다. -/
def EmbezzledSalary (w : World) : Prop :=
  (w.isRepresentative = true ∨ w.realManager) ∧ w.embezzled = true ∧ w.embezzledKept = true ∧ w.special ≠ some true

/-- [법리 unknown_creditor] 채권자 불분명 사채이자를 대표자 상여로 처분했으면 대표자에게 귀속된 것이어서
채권자에 대한 이자소득세 원천징수의무가 따로 생기지 않는다. 구 법인세법 제16조 제11호. -/
def NoSeparateInterestWithholding (w : World) : Prop := w.unknownCreditorInterestAsRepBonus = true

/-! ## 지급 의제·성립·소멸 -/

/-- 소득처분된 소득은 소득금액변동통지서를 받은 날에 지급한 것으로 본다.
구 소득세법 시행령 제198조(1975~1995), 시행령 제192조 제2항(1996~2010). -/
def DeemedPaidOn (w : World) (d : Date) : Prop := w.noticeReceived = some d

/-- [법리 recipient_alive] 지급 의제일에 소득자가 이미 죽었으면 원천납세의무가 없고 원천징수의무도 없다. -/
def RecipientDeadBeforeDeemedPayment (w : World) : Prop :=
  ∃ d n, w.recipientDied = some d ∧ DeemedPaidOn w n ∧ d < n

/-- [법리 notice_arises] 정리절차 개시 전의 원인으로 생긴 청구권만 정리채권이고(구 회사정리법 제102조), 인정상여 원천세는
통지서를 받은 날(지급 의제일)에 성립하므로 개시 뒤에 통지되었으면 정리채권이 아니다. -/
def ArisesAfterReorganization (w : World) : Prop :=
  ∃ s n, w.reorganizationStart = some s ∧ DeemedPaidOn w n ∧ s < n

/-- [법리 paid_before_disposition] 원천납세의무자가 처분 전에 그 세액을 이미 전부 납부했으면 원천징수 처분은 무효다. -/
def ExtinguishedBeforeDisposition (w : World) : Prop :=
  ∃ p d, w.sourceTaxPaid = some p ∧ w.dispositionDate = some d ∧ p < d

/-- [법리 judged_at_disposition] 처분의 당부는 처분 당시를 기준으로 하므로, 처분 뒤의 납부로 소급해 무효가 되지 않는다.
무효가 아니라는 것까지다. 처분 뒤 법정신고기한 안에 원천납세의무자가 납부하면 징수처분이 이중과세로 위법하게 된다고 본
2004두5638이 있으므로 "위법하지 않다"고 읽으면 안 된다. -/
def NotVoidedByLaterPayment (w : World) : Prop :=
  ∃ p d, w.sourceTaxPaid = some p ∧ w.dispositionDate = some d ∧ d < p

/-- [법리 penalty_survives] 기한까지 납부하지 않은 위반이 있으면 가산세는 그 뒤 본세가 소멸해도 남는다. -/
def PenaltyStands (w : World) : Prop := w.missedDueDate = true

/-- [법리 provisional_execution] 퇴직급여의 존부·범위를 다투어 소송으로 간 상태에서 가집행선고부 판결 뒤 불복하며 준 돈은,
전적으로 임의변제라고 볼 사정이 없는 한 원천징수의무가 생기는 소득의 지급이 아니다.
**주의**: 뒤의 2015다35270은 가집행선고부 판결에 따른 지연손해금의 현실 지급이 원천징수할 소득의 지급이라고 하면서
이 법리의 87누407을 사안이 다르다고 했고, 2022두47629도 수령한 때 소득이 확정된다고 했다. 그래서 퇴직급여로 좁혔다. -/
def NotIncomePayment (w : World) : Prop :=
  w.disputeInCourt = true ∧ w.disputedRetirementPay = true ∧ w.paidAfterAppealUnderProvisionalExecution = true ∧
  ∃ m, w.paymentMotive = some m ∧ m ≠ .voluntary

/-! ## 원천징수 대상 소득 -/

/-- 구 소득세법 제25조 제1항 제12호의 기타소득. 시행령 제49조 제4항: 이 호의 경제적 이익은 자산을 무상·저가로 이용한 이익이다.
그 요건 하나만 적었다(특수관계 등 다른 요건은 보지 않으므로 이 정의로 기타소득에 해당한다고 말하면 안 된다). -/
def MayBeItem12Income (w : World) : Prop := w.benefit = some .useOfAsset

/-- 구 소득세법 제142조 제1항이 원천징수 대상으로 든 소득의 종류(사업소득은 대통령령이 정하는 것만이지만 구별하지 않는다).
부동산소득과 을종 근로소득은 없다. -/
def listedKinds : List Kind := [.interest, .dividend, .business, .wageA, .otherIncome, .retirement]

/-- 열거되지 않은 소득이 원천징수세액의 과세표준에 들어갔다. -/
def BaseHasUnlistedIncome (w : World) : Prop := ∃ k ∈ w.baseIncludes, k ∉ listedKinds

/-- 법인세법 제98조 제1항: 원천징수는 지급액을 기준으로 한다("그 지급액의 100분의 25"). 세액을 빼고 지급한 것이 증명되지 않았는데
세액 상당액을 더하면 지급액을 넘어 위법하다. -/
def BaseExceedsPayment (w : World) : Prop := w.baseIncludesTaxGrossUp = true ∧ ¬ w.netPaymentProven

/-! ## 처분사유·고지 -/

/-- 합산해 과세하는 종합소득(퇴직소득은 따로 과세한다). -/
def comprehensiveKinds : List Kind := [.interest, .dividend, .business, .realEstate, .wageA, .wageB, .otherIncome]

/-- [법리 ground_change] 같은 소득금액을 두고 종합소득의 범위 안에서 소득의 원천만 달리 주장하는 처분사유 변경은
처분의 동일성 안의 것이어서 사실심 변론종결까지 허용된다. 제척기간이 지났는지는 요건이 아니다. -/
def GroundChangeAllowed (w : World) : Prop :=
  w.sameIncomeAmount = true ∧ w.changedBeforeFactClose = true ∧ w.newGroundKinds ≠ [] ∧
  ∀ k ∈ w.newGroundKinds, k ∈ comprehensiveKinds

/-- 그 사유가 징수처분을 위법하게 할 수 있다. [법리 notice_defect] 소득금액변동통지의 하자는 당연무효가 아니면 징수처분에
승계되지 않는다. 징수처분 자체의 하자는 그럴 수 있다고만 둔다(옳은지는 보지 않는다). -/
def ReachesCollection (w : World) : Challenge → Prop
  | .noticeContent => w.noticeVoid
  | .ownDefect => True

/-- 원고가 든 사유 가운데 징수처분을 위법하게 할 수 있는 것이 없다: 다툰 범위에서 징수처분은 위법하지 않다. -/
def CollectionStands (w : World) : Prop := ∃ l, w.challenges = some l ∧ ∀ c ∈ l, ¬ ReachesCollection w c

/-- [법리 notice_items] 원천징수하는 세금의 납세고지는 징수처분이고, 그 필요적 기재사항(과세표준·세율·산출근거)을 빠뜨리면
특별한 사정이 없는 한 위법하다. 국세징수법 제9조. -/
def CollectionNoticeDefective (w : World) : Prop :=
  (∃ k, w.noticeTaxKind = some k ∧ k ∈ listedKinds) ∧ w.noticeOmitsBasis = true ∧ w.special ≠ some true

/-- [법리 rate_typo] 고지서의 세율이 틀렸어도 명백한 오기임을 알 수 있고 정당한 산출근거를 쉽게 알 수 있으면
위법하지 않다. 여기서는 그 두 가지를 산술로 읽는다: 적힌 세율로는 적힌 세액이 나오지 않고,
적힌 과세표준·세액에서 정당한 세율 `r`(%)이 정확히 나오며, 종전보다 올린다는 취지가 적혀 있다. -/
def HarmlessRateError (w : World) : Prop :=
  ∃ b t s p r, w.noticeBase = some b ∧ w.noticeTax = some t ∧ w.noticeRate = some s ∧
    w.noticePriorRate = some p ∧ b * s ≠ t * 100 ∧ b * r = t * 100 ∧ p < r

/-! ## 연대 -/

/-- 국세기본법 제25조 제1항: 공동사업에 관계되는 국세는 공동사업자가 연대해 납부한다. [법리 joint_undertaking] 사업을 함께
추진하면서 그 자금을 마련하려고 거래했으면 그 거래의 세금에 관해 공동사업자다. -/
def JointLiability (w : World) : Prop := w.jointlyConducted = true ∧ w.taxFromJointFunding = true

/-! ## 조세특례 -/

/-- [법리 fdi_decision] 감면결정에 포함되지 않은 내국인 투자분 기존주식을 뒤에 취득하면, 따로 감면결정이 없는 한
그 지분의 배당에는 감면이 없다. 조세특례제한법 제121조의2 제3항·제6항·제8항. -/
def LaterSharesNotExempt (w : World) : Prop :=
  (∃ a, w.exemptionDecidedPct = some a) ∧ (∃ b, w.laterAcquiredFromDomesticPct = some b) ∧
  w.separateDecisionForLater = some false

/-! ## 채권 이자, 국내원천소득 -/

/-- 구 법인세법 제73조 제1항·제8항, 구 소득세법 제46조 제1항, 시행령 제113조: 이자 계산기간 중에 채권을 판
내국법인은 처분손익과 상관없이 보유기간 이자에 대한 원천징수를 해야 한다. -/
def SellerMustWithhold (w : World) : Prop :=
  w.sellerIsDomesticCorp = true ∧ w.bondIssuedByDomesticCorp = true ∧ w.soldBondDuringInterestPeriod = true

/-- 구 법인세법 제93조 제1호 (가)목, 제98조: 내국법인에게서 외국법인이 받는 이자는 국내원천소득이다.
[법리 guarantor_interest] 내국법인 보증인이 별개 외국법인(해외 자회사 포함)인 주채무자를 위해 지급해도 같다
(국외사업장 직접 차입의 예외에 들지 않는다). -/
def GuarantorInterestDomestic (w : World) : Prop :=
  w.payerIsDomesticCorp = true ∧ w.basis = some .guarantee ∧ w.borrowerIsSeparateForeignCorp = true ∧
  w.lenderIsForeign = true

/-! 미국법인의 국내 미등록 특허권 대가를 국내원천소득이 아니라고 보던 규칙(2016두42883, 2019두47100)은 두지 않는다.
2021두59908 전원합의체 판결(2025. 9. 18.)이 그 법리를 변경해, 특허기술이 국내 제조·판매에 사실상 쓰였는지를 보아야 한다. -/

/-! ## 과소자본 -/

/-- 국외지배주주 차입금의 허용 배수. 국제조세조정에 관한 법률 제14조 제1항·제2항, 시행령 제26조(금융업 6배).
금융업이 아니면 3배이고, 2015. 1. 1. 이후 개시하는 과세연도분은 2배다(법률 제12849호 부칙 제3조).
`y`는 과세연도가 개시한 해다. -/
def thinCapMultiple (w : World) (y : Nat) : Nat := if w.financialBusiness then 6 else if y < 2015 then 3 else 2

/-- 국외지배주주: 외국법인의 국내사업장에 대해서는 그 외국 본점이 여기에 든다. 구 국제조세조정에 관한 법률 제2조 제1항 제11호 (나)목. -/
def ForeignControllingLender (w : World) : Prop := w.lender = some .foreignHeadOffice

/-- [법리 thincap_paid] 초과분 지급이자는 배당으로 처분된 것으로 간주되므로, 원천징수의무는 이자를 지급할 때 이미
성립하고 소득금액변동통지를 기다리지 않는다. -/
def ThinCapDutyArisen (w : World) : Prop :=
  ForeignControllingLender w ∧ (∃ n y, w.borrowedOverEquityTimes = some n ∧ w.incomeYear = some y ∧ thinCapMultiple w y ≤ n) ∧
  w.interestPaidToLender = true

/-! ## 위약금 몰취 -/

/-- [법리 forfeited_deposit] 국내에서 지급한 계약금이 위약금으로 몰취되는 것도 제98조의 "지급"이다. 구 법인세법
제93조 제11호 (나)목, 시행령 제132조 제10항. 쟁점이 된 "지급" 해당성만 본다. 시행령의 "본래 지급에 대한 손해를
넘는 배상" 요건은 담지 않았다(다투어지지 않았고 인정 문장이 없다). -/
def ForfeitureIsPayment (w : World) : Prop :=
  w.sellerIsForeignCorp = true ∧ w.forfeitureClause = true ∧ w.depositForfeited = true ∧
  w.depositPaidInKorea = true

/-! ## 조세조약 -/

/-- [법리 resident_liable] 조세조약의 거주자는 그 나라에서 주소·본점 등을 기준으로 포괄적인 납세의무를 지는 자다. 거주자가 아닌 나라에서는
포괄적인 납세의무를 지지 않는다. 실제로 과세되었는지는 보지 않는다. -/
def LiableIn (residence state : Country) : Prop := residence = state

/-- [법리 transparent_resident] 미국법에 따른 투과과세 단체(여기서는 유한 파트너쉽)는 구성원이 미국에서 납세의무를 지는 범위에서
미국 거주자다. 한·미 조세조약 제3조 제1항 (b)호 (ii)목. -/
def UsResidentToMembersExtent (w : World) : Prop :=
  w.payeeForm = some .limitedPartnership ∧ w.payeeUsLaw = true ∧ ∃ r, w.shareResidence = some r ∧ LiableIn r .usa

/-- 한·미 조세조약의 미국 거주자: 미국법인(제3조 제1항 (b)호 (i)목, 제2조 제1항 (e)호 (ii)목)이거나 구성원의 범위에서 거주자인 단체. -/
def UsResident (w : World) : Prop :=
  (w.payeeForm = some .corporation ∧ w.payeeUsLaw = true) ∨ UsResidentToMembersExtent w

/-- 그 몫에는 조약의 상대국 조세조약이 적용된다(제한세율). -/
def TreatyShare (w : World) (r : Country) : Prop :=
  r ∈ w.memberResidences ∧ ∃ s, w.treatyState = some s ∧ LiableIn r s

/-- [법리 transparent_share] 투과과세 단체의 구성원이 조약상대국에서 포괄적 납세의무를 지지 않는 부분에는 조약이 적용되지 않아
국내세율을 적용한다. 한·독 조세조약 제1조, 제4조. -/
def DomesticRateShare (w : World) (r : Country) : Prop :=
  r ∈ w.memberResidences ∧ ∃ s, w.treatyState = some s ∧ ¬ LiableIn r s

/-- [법리 exempt_still_resident] 룩셈부르크에서 본점 소재지 등을 기준으로 포괄적 납세의무가 있으면 법정 면세를 받아도 거주자다.
한·룩 조세조약 제4조 제1항. 그 나라 법으로 설립된 회사이고 그 나라 법인세의 납세의무자라는 것으로 읽는다. -/
def LuxResident (w : World) : Prop := w.luxIncorporated = true ∧ w.luxTaxpayer = true

/-- [법리 art28_holding] 한·룩 조세조약 제28조의 지주회사는 자회사 지배를 유일한 목적으로 하고 과세특례를 받는 회사다. -/
def Art28Holding (w : World) : Prop := w.solePurpose = some .controlSubsidiaries ∧ w.luxExemptByFundLaw = true

/-- 과세관청이 조약을 적용하지 않은 이유 `r`이 틀렸다. 수익적 소유자가 아니라는 이유는 종합 판단이어서 여기서 말하지 않는다. -/
def DenialReasonFails (w : World) (r : DenialReason) : Prop :=
  r ∈ w.denialReasons ∧ match r with
    | .notResident => LuxResident w
    | .art28Holding => ¬ Art28Holding w
    | .notBeneficialOwner => False

/-- [법리 variable_consideration] 한·미 조세조약 제14조 제4항 (b)의 사용료는 상표 등의 양도대가 가운데 장래의 생산성·사용·처분에
좌우되는 조건부 변동대가만이다. 계약 때 정한 확정금액은 들지 않는다. -/
def TransferRoyaltyB (w : World) : Prop := w.asset = some .trademark ∧ w.consideration = some .contingentOnUse

/-- [법리 capital_asset] 한·미 조세조약 제16조 제1항의 자본적 자산은 체결 당시(1976년) 미국 내국세법의 뜻이고 상표는 여기에 든다.
판매하려고 가진 재고자산(제1221조 제1호)은 다루지 않는다. 사업에 쓰는 특허는 들지 않는다(2022두66002). -/
def TrademarkIsCapitalAsset (w : World) : Prop := w.asset = some .trademark

/-- [법리 us_stock_gain] 미국 거주자가 얻은 주식의 양도소득은 한·미 조세조약 제16조 제1항으로 우리나라의 과세에서 면제된다.
부동산을 과다 보유한 회사의 주식은 뺀다(2015두2611). 고정사업장에 관련된 소득 등 각 호의 예외는 다루지 않는다. -/
def StockGainExempt (w : World) : Prop := ∃ i, w.asset = some (.stock i) ∧ i ≠ .realEstateHeavy

/-- 미국 거주자의 양도소득이 한·미 조세조약 제16조 제1항으로 우리나라의 과세에서 면제된다. -/
def ExemptCapitalGain (w : World) : Prop := UsResident w ∧ (TrademarkIsCapitalAsset w ∨ StockGainExempt w)

/-! ## 의제배당 -/

/-- 구 소득세법 제17조 제2항 제2호 본문, 제127조 제1항 제2호. [법리 accounting_surplus] 여기의 잉여금은 기업회계상
잉여금이다(과세이연 여부와 무관). 같은 호 단서의 제외(자본준비금 등)는 이 정의에서 판단하지 않는다. -/
def DeemedDividendMain (w : World) : Prop := w.accountingSurplusCapitalized = true ∧ w.bonusSharesIssued = true

/-! ## 외국법인의 구주매각과 지급명세서 -/

/-- 원천징수의무자인 발행법인: 구 법인세법 제98조 제6항 단서(주식을 상장하는 경우로서 이미 발행된 주식을 양도하면 그 주식을
발행한 법인이 원천징수한다). -/
def IssuerWithholds (w : World) : Prop :=
  w.isIssuer = true ∧ w.listedOldSharesSold = true ∧ w.sellerIsForeignCorp = true

/-- 지급명세서 제출이 면제되는 소득: 구 법인세법 제120조의2 제1항 단서, 시행령 제162조의2 제1항 단서. 제1호는 법인세법·
조세특례제한법에 따라 과세되지 않거나 면제되는 소득, 제6호는 법 제98조의4의 비과세·면제신청을 한 소득이다.
조세조약에 따른 비과세·면제는 제1호가 아니라 신청이 있어야 하는 제6호로만 면제된다. -/
def StatementExempt (w : World) : Prop :=
  w.exemptBasis = some .domesticLaw ∨ w.treatyExemptionApplied = some true ∨ w.otherStatementException

/-- 발행법인의 지급명세서 제출의무: 구 법인세법 제120조의2 제1항, 시행령 제162조의2 제3항(제98조 제6항에 따라 원천징수하는
경우에는 그 원천징수의무자가 제출한다. 2001. 12. 31. 신설, 2002. 1. 1.부터). 모법은 원천징수의무자를 제출의무자로 보므로
시행령 제3항은 이를 명시한 것이다(2014두8650 s25). -/
def StatementDuty (w : World) : Prop :=
  IssuerWithholds w ∧ (∃ d, w.stockSoldOn = some d ∧ 20020101 ≤ d) ∧ ¬ StatementExempt w

/-- 지급명세서 미제출 가산세: 구 법인세법 제76조 제7항. 산출세액이 없는 때에도 징수하므로(같은 항 단서) 본세가 있는지는
요건이 아니다. 의무 해태를 탓할 수 없는 정당한 사유가 있으면 가산세를 매기지 않는다는 예외는 여기서 판단하지 않는다. -/
def StatementPenalty (w : World) : Prop := StatementDuty w ∧ w.statementFiled = some false

/-! ## 증여받은 주식의 취득가액 -/

/-- 증여자의 취득가액으로 양도차익을 셈한다: 구 법인세법 제92조 제2항 제1호 단서, 시행령 제129조 제3항 제2호 본문. 단서(수증
당시의 시가)는 수증소득이 "과세된 경우"에만 쓴다(2000. 12. 29. 신설, 2001. 1. 1.부터).
[법리 gift_basis] 조세조약에 따라 비과세되어 실제 과세된 바 없으면 단서를 쓸 수 없고, 본문은 원천지국에 과세권이 있는
양도소득의 범위를 정한 것이어서 수증소득을 거주지국에서만 과세하는 한·룩 조세조약 제21조 제1호에 어긋나지 않는다
(2016두39290 s12·s14). 이 정의는 국내법의 취득가액만 말하고 다른 조약과의 관계는 말하지 않는다. -/
def DonorCostBasis (w : World) : Prop :=
  w.giftedSharesSold = true ∧ (∃ d, w.stockSoldOn = some d ∧ 20010101 ≤ d) ∧
  ∃ g, w.giftIncomeTax = some g ∧ g ≠ .taxed

/-! ## 감면과 제한세율이 겹치는 배당 -/

/-- 구 조세특례제한법 시행령 제116조의2 제13항(대통령령 제24368호, 2013. 2. 15. 이후 배당분부터. 2014. 2. 21. 삭제되었으나
2014. 1. 1. 전에 감면을 신청한 분에는 계속 쓴다): 제한세율이 적용되는 외국투자가에게는 감면을 적용한 후의 전체 배당금에 대한
세액과 전체 배당금에 제한세율을 적용한 세액 가운데 적은 금액을 납부할 세액으로 한다. 두 비교 대상이 모두 "전체 배당금"이라고
적혀 있으므로 감면결정을 받지 않은 지분의 배당을 떼어 내지 않는다. 세액의 크기는 보지 않는다(판결에 과세분 금액이 없다).
감면은 신청하고 결정을 받아야 쓸 수 있으므로(법 제121조의2 제6항·제8항), 2014년보다 앞선 사업연도부터 감면을 적용받았으면
그 전에 신청한 것이다(법률 제12173호 부칙 제64조). -/
def CombinedReliefTax (w : World) : Prop :=
  (∃ a, w.exemptionDecidedPct = some a) ∧ w.treatyRateInvestor = true ∧ (∃ y, w.reliefTakenFrom = some y ∧ y < 2014) ∧
  (∃ d, w.dividendPaidOn = some d ∧ 20130215 ≤ d) ∧ w.reliefMethod = some .lesserOfWhole

/-! ## 징수처분의 위법 -/

/-- 원천징수세액의 징수처분이 위법하다. 원천징수의무가 없으면 그 의무를 전제로 한 징수처분은 위법하다(제142조·제127조, 제98조가
원천징수의무자에게서만 징수하게 한다). 의무가 없는 까닭마다 생성자 하나이고, 여기 없는 까닭으로도 위법할 수 있다. -/
inductive CollectionUnlawful (w : World) : Prop
  /-- 을종 근로소득은 구 소득세법 제142조 제1항이 든 소득이 아니다. -/
  | classB (hc : w.collected = true) (h : ClassBWage w) (hl : Kind.wageB ∉ listedKinds)
  /-- [법리 recipient_alive] 소득자가 지급 의제일 전에 죽었다. -/
  | recipientDead (hc : w.collected = true) (h : RecipientDeadBeforeDeemedPayment w)
  /-- [법리 provisional_execution] 준 돈이 원천징수할 소득의 지급이 아니다. -/
  | notIncome (hc : w.collected = true) (h : NotIncomePayment w)

/-! ## 규칙의 반례 -/

/-- 특별한 사정이 있으면 자기 채무로 내지 않았다는 것만으로 제73조의 지급자가 아니라고 하지 않는다. -/
example (w : World) (h : w.special = some true) : PayerOfIncome73 w := Or.inr h

/-- 처분 당시 거주지가 조약상대국이면 그 몫에는 국내세율을 적용하지 않는다. -/
example (w : World) (h : w.treatyState = some .germany) : ¬ DomesticRateShare w .germany := by
  rintro ⟨_, s, hs, hn⟩; rw [h] at hs; cases hs; exact hn rfl

/-- 징수처분 자체의 하자를 함께 들었으면 이 규칙으로 징수처분이 위법하지 않다고 하지 않는다. -/
example (w : World) (h : w.challenges = some [.noticeContent, .ownDefect]) : ¬ CollectionStands w := by
  rintro ⟨l, hl, ha⟩; rw [h] at hl; cases hl; exact ha .ownDefect (by simp) trivial

/-- 부동산을 과다 보유한 회사의 주식 양도소득은 이 규칙으로 면제되지 않는다. -/
example (w : World) (h : w.asset = some (.stock .realEstateHeavy)) : ¬ ExemptCapitalGain w := by
  rintro ⟨_, h' | ⟨i, hi, hn⟩⟩
  · rw [TrademarkIsCapitalAsset, h] at h'; cases h'
  · rw [h] at hi; cases hi; exact hn rfl

/-- 퇴직소득으로 바꾸는 처분사유 변경은 이 규칙이 허용하지 않는다. -/
example (w : World) (h : w.newGroundKinds = [.retirement]) : ¬ GroundChangeAllowed w := by
  rintro ⟨_, _, _, ha⟩; exact absurd (ha .retirement (by simp [h])) (by decide)

/-- 조약상 비과세라도 신청이 있었으면 제출의무가 없다. -/
example (w : World) (h : w.treatyExemptionApplied = some true) : ¬ StatementPenalty w :=
  fun ⟨⟨_, _, hn⟩, _⟩ => hn (Or.inr (Or.inl h))

/-- 국내법에 따른 비과세이면 신청이 없어도 제출의무가 없다. -/
example (w : World) (h : w.exemptBasis = some .domesticLaw) : ¬ StatementPenalty w :=
  fun ⟨⟨_, _, hn⟩, _⟩ => hn (Or.inl h)

/-- 신청 여부가 인정되지 않은 세계에서도 제출했으면 가산세가 없다. -/
example (w : World) (h : w.statementFiled = some true) : ¬ StatementPenalty w := by
  rintro ⟨_, h'⟩; rw [h] at h'; cases h'

/-- 수증소득에 실제로 과세되었으면 증여자의 취득가액을 쓰지 않는다. -/
example (w : World) (h : w.giftIncomeTax = some .taxed) : ¬ DonorCostBasis w := by
  rintro ⟨_, _, g, hg, hn⟩; rw [h] at hg; cases hg; exact hn rfl

/-- 과세 여부가 인정되지 않으면 어느 쪽 취득가액인지 말하지 않는다. -/
example (w : World) (h : w.giftIncomeTax = none) : ¬ DonorCostBasis w := by
  rintro ⟨_, _, g, hg, _⟩; rw [h] at hg; cases hg

/-- 감면되지 않은 배당에만 제한세율을 곱한 방식이나 지분별로 나눈 방식은 이 규정에 맞지 않는다. -/
example (w : World) (h : w.reliefMethod = some .treatyRateOnTaxed ∨ w.reliefMethod = some .splitByShare) :
    ¬ CombinedReliefTax w := by
  rintro ⟨_, _, _, _, hm⟩; rcases h with h | h <;> rw [h] at hm <;> cases hm

/-- 2013. 2. 15. 전의 배당에는 이 규정이 없다. -/
example (w : World) (h : w.dividendPaidOn = some 20130214) : ¬ CombinedReliefTax w := by
  rintro ⟨_, _, _, ⟨d, hd, hle⟩, _⟩; rw [h] at hd; cases hd; exact absurd hle (by decide)

end VJK.PIT.Withholding

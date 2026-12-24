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
  | interest | dividend | business | realEstate | wageA | otherIncome | retirement
  deriving Repr, DecidableEq

/-- 지급한 자가 그 돈을 낸 법률상 지위. -/
inductive Basis
  /-- 자기가 주채무자·매수인으로서 냈다. -/
  | principal
  /-- 자기 명의 보증서에 따른 보증채무의 이행으로 냈다. -/
  | guarantee
  /-- 채무자의 돈을 그를 대신해 내주었다(지급대행). -/
  | paymentAgent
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
  | trademark | stock
  deriving Repr, DecidableEq

/-- 지주회사·펀드 등의 유일한 사업목적. -/
inductive Purpose
  /-- 자회사 지배. -/
  | controlSubsidiaries
  /-- 투자수익 획득·분배. -/
  | investmentReturns
  deriving Repr, DecidableEq

structure World where
  -- 지급과 지급자
  /-- 원고가 그 소득을 지급했다(`some false`: 지급하지 않았다). -/
  paid : Option Bool := none
  basis : Basis := .principal
  /-- 소득 지급 사실이 법원에서 증명되었다(`some false`: 인정할 증거가 없다고 했다). -/
  paymentProven : Option Bool := none
  /-- 원천징수업무를 명시적으로 위임받았다. -/
  explicitDelegation : Option Bool := none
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
  /-- 가집행선고부 판결 뒤 불복상소하고 지급했다. -/
  paidAfterAppealUnderProvisionalExecution : Bool := false
  /-- 금전·자산을 그대로 받았다(자산 이용의 이익이 아니다). -/
  receivedMoneyItself : Bool := false
  -- 처분·절차
  baseIncludes : List Kind := []
  baseIncludesTaxGrossUp : Bool := false
  /-- 처분사유를 바꿔도 소득금액이 같다. -/
  sameIncomeAmount : Bool := false
  /-- 사실심 변론종결 전에 처분사유를 바꿨다. -/
  changedBeforeFactClose : Bool := false
  onlyNoticeContentDisputed : Bool := false
  /-- 납세고지서에 과세표준·세율·산출근거를 적지 않았다. -/
  noticeOmitsBasis : Bool := false
  /-- 납세고지서에 적힌 과세표준·산출세액(원)과 세율(%). -/
  noticeBase : Option Nat := none
  noticeTax : Option Nat := none
  noticeRate : Option Nat := none
  /-- 납세고지서에 종전 세율과 그보다 늘려 경정한다는 취지가 있다. -/
  noticePriorRate : Option Nat := none
  limitationReviewFiled : Bool := false
  limitationAdvanceNotice : Bool := false
  -- 공동사업
  jointlyConducted : Bool := false
  -- 조세특례
  exemptionDecidedPct : Option Nat := none
  laterAcquiredFromDomesticPct : Option Nat := none
  separateDecisionForLater : Option Bool := none
  /-- 감면 적용 후 과세분에 국내세율을 곱한 세액, 총배당액에 조약 제한세율을 곱한 세액. -/
  reducedDomesticTax : Nat := 0
  treatyCeiling : Nat := 0
  -- 채권 이자
  soldBondDuringInterestPeriod : Bool := false
  bondIssuedByDomesticCorp : Bool := false
  sellerIsDomesticCorp : Bool := false
  -- 국내원천소득
  payerIsDomesticCorp : Bool := false
  /-- 차입자가 지급자와 별개로 설립된 외국법인이다(지급자의 국외사업장이 아니다). -/
  borrowerIsSeparateForeignCorp : Bool := false
  lenderIsForeign : Bool := false
  -- 과소자본
  foreignControllingLender : Bool := false
  financialBusiness : Bool := false
  /-- 국외지배주주 차입금이 출자지분의 이 배수를 넘었다. -/
  borrowedOverEquityTimes : Option Nat := none
  interestPaidToLender : Bool := false
  -- 위약금
  forfeitureClause : Bool := false
  depositForfeited : Bool := false
  sellerIsForeignCorp : Bool := false
  -- 조약
  payeeForm : Option Form := none
  payeeUsLaw : Bool := false
  usResidentMembersOnly : Bool := false
  luxTaxpayer : Bool := false
  luxExemptByFundLaw : Bool := false
  solePurpose : Option Purpose := none
  nonGermanResidentMembers : Bool := false
  asset : Option Asset := none
  lumpSumPrice : Option Nat := none
  patentUnregisteredInKorea : Bool := false
  usedInKoreanProduction : Bool := false
  /-- 잉여금 가운데 기업회계상 잉여금을 자본에 전입해 주주가 무상주를 받았다. -/
  accountingSurplusCapitalized : Bool := false
  bonusSharesIssued : Bool := false
  -- 평가적 원시 술어
  /-- [평가] 장차 반제해야 할 채무다(반제를 예정하지 않은 명목상 가공채무가 아니다). -/
  repayableDebt : Prop
  /-- [평가] 법인의 실질적 경영자다. -/
  realManager : Prop
  /-- [평가] 소득금액변동통지의 하자가 당연무효 사유다. -/
  noticeVoid : Prop
  /-- [평가] 원천징수세액을 뺀 잔액을 지급했다는 것이 증명되었다. -/
  netPaymentProven : Prop
  /-- [평가] 과세예고통지가 채무이행을 구하는 의사의 통지다. -/
  advanceNoticeDemands : Prop
  /-- [평가] 지급자가 실질귀속자가 따로 있음을 알고 있었다. -/
  payerKnewRealOwner : Prop
  /-- [평가] 성실하게 조사해 확보한 자료로 실질귀속자를 알 수 있었다. -/
  realOwnerDiscoverable : Prop
  /-- [평가] 구성원이 거주지국에서 포괄적 납세의무를 진다. -/
  membersComprehensivelyLiable : Prop
  /-- [평가] 지급이 임의변제다. -/
  voluntaryPayment : Prop
  /-- [평가] 양도대가에 장래 생산성·사용·처분에 따라 정해지는 부분이 있다. -/
  contingentConsideration : Prop

def World.base : World where
  repayableDebt := True
  realManager := True
  noticeVoid := False
  netPaymentProven := False
  advanceNoticeDemands := False
  payerKnewRealOwner := True
  realOwnerDiscoverable := True
  membersComprehensivelyLiable := True
  voluntaryPayment := False
  contingentConsideration := False

/-! ## 지급자 -/

/-- [법리: own_obligation] 지급자는 계약 등에 따른 자신의 채무이행으로 실제 지급한 자다.
법인세법 제73조 제1항, 제98조 제1항(구 제59조 제1항). -/
def PayerOfIncome (w : World) : Prop := w.paid = some true ∧ (w.basis = .principal ∨ w.basis = .guarantee)

/-- 지급 사실이 없으면(증명되지 않으면) 지급자의 원천징수의무가 없다. 구 소득세법 제142조 제1항("지급하는 자"). -/
def NoProvenPayment (w : World) : Prop := w.paymentProven = some false

/-! ## 급여 -/

/-- 을종 근로소득: 국외의 외국법인이 지급한 급여. 구 소득세법 제21조 제1항 제2호 (나)목(1995. 12. 31.까지).
국내사업장이 손금으로 계상한 급여를 그 사업장 지급으로 보는 규정(법률 제4019호, 1989. 1. 1.)은 그 뒤에만 적용한다. -/
def ClassBWage (w : World) : Prop :=
  w.wagePayer = some .foreignOffice ∧ ∃ y, w.incomeYear = some y ∧ y < 1989

/-! ## 사외유출과 상여 -/

/-- [법리: omitted_sales] 누락한 매출대금을 대표이사에게 갚아야 할 가수금으로 계상했으면 대표이사에게 유출된 것이다. -/
def OutflowToRepresentative (w : World) : Prop :=
  w.salesOmitted = true ∧ w.bookedAsLoanFromRep = true ∧ w.repayableDebt

/-- [법리: embezzled_salary] 대표이사·실질적 경영자가 법인 자금을 횡령해 귀속시킨 금액은 근로소득이다.
사후에 돌려놓아도 달라지지 않는다(그래서 반환 여부는 요건이 아니다). -/
def EmbezzledSalary (w : World) : Prop := (w.isRepresentative = true ∨ w.realManager) ∧ w.embezzled = true

/-- [법리: unknown_creditor] 채권자 불분명 사채이자를 대표자 상여로 처분했으면 대표자에게 귀속된 것이어서
채권자에 대한 이자소득세 원천징수의무가 따로 생기지 않는다. 구 법인세법 제16조 제11호. -/
def NoSeparateInterestWithholding (w : World) : Prop := w.unknownCreditorInterestAsRepBonus = true

/-! ## 지급 의제·성립·소멸 -/

/-- 소득처분된 소득은 소득금액변동통지서를 받은 날에 지급한 것으로 본다.
구 소득세법 시행령 제198조(1975~1995), 시행령 제192조 제2항(1996~2010). -/
def DeemedPaidOn (w : World) (d : Date) : Prop := w.noticeReceived = some d

/-- 1996. 1. 1. 이후에 지급한 것으로 보는 소득에는 전부개정 소득세법(법률 제4803호)이 근거가 된다. [법리: deemed_date_law] -/
def NewActBasis (w : World) : Prop := ∃ d, DeemedPaidOn w d ∧ 19960101 ≤ d

/-- [법리: recipient_alive] 지급 의제일에 소득자가 이미 죽었으면 원천납세의무가 없고 원천징수의무도 없다. -/
def RecipientDeadBeforeDeemedPayment (w : World) : Prop :=
  ∃ d n, w.recipientDied = some d ∧ DeemedPaidOn w n ∧ d < n

/-- 회사정리절차 개시 전의 원인으로 생긴 청구권만 정리채권이다(구 회사정리법 제102조). 인정상여 원천세는
지급 의제일(통지 수령일)에 성립한다. -/
def ArisesAfterReorganization (w : World) : Prop :=
  ∃ s n, w.reorganizationStart = some s ∧ DeemedPaidOn w n ∧ s < n

/-- [법리: paid_before_disposition] 원천납세의무자가 처분 전에 이미 납부했으면 원천징수 처분은 무효다. -/
def ExtinguishedBeforeDisposition (w : World) : Prop :=
  ∃ p d, w.sourceTaxPaid = some p ∧ w.dispositionDate = some d ∧ p < d

/-- [법리: judged_at_disposition] 처분의 당부는 처분 당시를 기준으로 하므로, 처분 뒤의 납부로 소급해 무효가 되지 않는다. -/
def NotVoidedByLaterPayment (w : World) : Prop :=
  ∃ p d, w.sourceTaxPaid = some p ∧ w.dispositionDate = some d ∧ d < p

/-- [법리: penalty_survives] 기한까지 납부하지 않은 위반이 있으면 가산세는 그 뒤 본세가 소멸해도 남는다. -/
def PenaltyStands (w : World) : Prop := w.missedDueDate = true

/-- [법리: provisional_execution] 다툼이 소송으로 간 상태에서 가집행선고부 판결 뒤 불복하며 준 돈은,
임의변제가 아닌 한 원천징수의무가 생기는 소득의 지급이 아니다. -/
def NotIncomePayment (w : World) : Prop :=
  w.disputeInCourt = true ∧ w.paidAfterAppealUnderProvisionalExecution = true ∧ ¬ w.voluntaryPayment

/-! ## 원천징수 대상 소득 -/

/-- 구 소득세법 제25조 제1항 제12호, 시행령 제49조 제4항: 이 호의 경제적 이익은 자산을 무상·저가로 이용한 이익이다.
금전 자체를 받은 것은 여기에 들지 않는다. -/
def NotAssetUseBenefit (w : World) : Prop := w.receivedMoneyItself = true

/-- 구 소득세법 제142조 제1항이 열거하지 않은 소득(부동산소득)이 원천징수세액의 과세표준에 들어갔다. -/
def BaseHasUnlistedIncome (w : World) : Prop := Kind.realEstate ∈ w.baseIncludes

/-- 법인세법 제98조 제1항: 원천징수는 지급액을 기준으로 한다. 세액을 빼고 지급한 것이 증명되지 않았는데
세액 상당액을 더하면 지급액을 넘는다. -/
def BaseExceedsPayment (w : World) : Prop := w.baseIncludesTaxGrossUp = true ∧ ¬ w.netPaymentProven

/-! ## 처분사유·고지·시효 -/

/-- [법리: ground_change] 같은 소득금액을 두고 처분의 동일성 안에서 하는 처분사유 변경은 사실심 변론종결까지 허용된다. -/
def GroundChangeAllowed (w : World) : Prop := w.sameIncomeAmount = true ∧ w.changedBeforeFactClose = true

/-- [법리: notice_defect] 소득금액변동통지의 하자는 당연무효가 아니면 징수처분에 승계되지 않는다. -/
def NoticeDefectNotInherited (w : World) : Prop := w.onlyNoticeContentDisputed = true ∧ ¬ w.noticeVoid

/-- [법리: notice_items] 징수처분인 납세고지서의 필요적 기재사항(과세표준·세율·산출근거)을 빠뜨리면 위법하다.
국세징수법 제9조. -/
def CollectionNoticeDefective (w : World) : Prop := w.noticeOmitsBasis = true

/-- [법리: rate_typo] 고지서의 세율이 틀렸어도 명백한 오기임을 알 수 있고 정당한 산출근거를 쉽게 알 수 있으면
위법하지 않다. 여기서는 그 두 가지를 산술로 읽는다: 적힌 세율로는 적힌 세액이 나오지 않고,
적힌 과세표준·세액에서 정당한 세율 `r`(%)이 정확히 나오며, 종전보다 올린다는 취지가 적혀 있다. -/
def HarmlessRateError (w : World) : Prop :=
  ∃ b t s p r, w.noticeBase = some b ∧ w.noticeTax = some t ∧ w.noticeRate = some s ∧
    w.noticePriorRate = some p ∧ b * s ≠ t * 100 ∧ b * r = t * 100 ∧ p < r

/-- 국세기본법 제28조 제3항: 열거된 소멸시효 정지사유(분납·징수유예·체납처분유예·연부연납·사해행위취소소송)에
과세전 적부심사의 심리기간은 없다. -/
def ReviewDoesNotSuspend (w : World) : Prop := w.limitationReviewFiled = true

/-- 국세기본법 제28조 제1항과 민법 제174조: 과세예고통지는 열거된 중단사유가 아니고,
이행을 구하는 통지가 아니면 최고도 아니다. -/
def AdvanceNoticeDoesNotInterrupt (w : World) : Prop := w.limitationAdvanceNotice = true ∧ ¬ w.advanceNoticeDemands

/-! ## 위임, 연대, 실질귀속을 몰랐던 지급자 -/

/-- [법리: real_owner_diligence] 지급자는 성실히 조사해도 알 수 없었던 경우에만 실질귀속자 기준의 의무를 면한다. -/
def Excused (w : World) : Prop := ¬ w.payerKnewRealOwner ∧ ¬ w.realOwnerDiscoverable

/-- 국세기본법 제25조 제1항: 공동사업에 관계되는 국세는 공동사업자가 연대해 납부한다. -/
def JointLiability (w : World) : Prop := w.jointlyConducted = true

/-! ## 조세특례 -/

/-- [법리: fdi_decision] 감면결정에 포함되지 않은 내국인 투자분 기존주식을 뒤에 취득하면, 따로 감면결정이 없는 한
그 지분의 배당에는 감면이 없다. 조세특례제한법 제121조의2 제3항·제6항·제8항. -/
def LaterSharesNotExempt (w : World) : Prop :=
  (∃ a, w.exemptionDecidedPct = some a) ∧ (∃ b, w.laterAcquiredFromDomesticPct = some b) ∧
  w.separateDecisionForLater = some false

/-- 조세조약의 제한세율은 총배당액에 대한 세액의 상한이다. 국내법에 따른 감면 후 세액이 상한 이하면 그 세액을
징수한다. 국제조세조정에 관한 법률 제29조 제1항(2013. 1. 1. 개정 전). -/
def TaxDue (w : World) : Nat := min w.reducedDomesticTax w.treatyCeiling

/-! ## 채권 이자, 국내원천소득 -/

/-- 구 법인세법 제73조 제1항·제8항, 구 소득세법 제46조 제1항, 시행령 제113조: 이자 계산기간 중에 채권을 판
내국법인은 처분손익과 상관없이 보유기간 이자에 대한 원천징수를 해야 한다. -/
def SellerMustWithhold (w : World) : Prop :=
  w.sellerIsDomesticCorp = true ∧ w.bondIssuedByDomesticCorp = true ∧ w.soldBondDuringInterestPeriod = true

/-- 구 법인세법 제93조 제1호 (가)목, 제98조: 내국법인에게서 외국법인이 받는 이자는 국내원천소득이다.
[법리: guarantor_interest] 내국법인 보증인이 별개 외국법인(해외 자회사 포함)인 주채무자를 위해 지급해도 같다
(국외사업장 직접 차입의 예외에 들지 않는다). -/
def GuarantorInterestDomestic (w : World) : Prop :=
  w.payerIsDomesticCorp = true ∧ w.basis = .guarantee ∧ w.borrowerIsSeparateForeignCorp = true ∧
  w.lenderIsForeign = true

/-- [법리: us_patent] 미국법인이 국내에 등록하지 않은 특허권의 대가는, 국내 제조·판매에 쓰였어도 국내원천소득이 아니다.
한·미 조세조약 제6조 제3항, 제14조 제4항, 국제조세조정에 관한 법률 제28조. -/
def UnregisteredPatentNotDomestic (w : World) : Prop :=
  w.payeeUsLaw = true ∧ w.patentUnregisteredInKorea = true

/-! ## 과소자본 -/

/-- 국외지배주주 차입금의 허용 배수. 국제조세조정에 관한 법률 제14조 제1항·제2항, 시행령 제26조(금융업 6배). -/
def thinCapMultiple (w : World) : Nat := if w.financialBusiness then 6 else 3

/-- [법리: thincap_paid] 초과분 지급이자는 배당으로 처분된 것으로 간주되므로, 원천징수의무는 이자를 지급할 때 이미
성립하고 소득금액변동통지를 기다리지 않는다. -/
def ThinCapDutyArisen (w : World) : Prop :=
  w.foreignControllingLender = true ∧ (∃ n, w.borrowedOverEquityTimes = some n ∧ thinCapMultiple w ≤ n) ∧
  w.interestPaidToLender = true

/-! ## 위약금 몰취 -/

/-- [법리: forfeited_deposit] 국내에서 준 계약금이 위약금으로 몰취되는 것도 제98조의 "지급"이다.
구 법인세법 제93조 제11호 (나)목, 시행령 제132조 제10항. -/
def ForfeitureIsPayment (w : World) : Prop :=
  w.sellerIsForeignCorp = true ∧ w.forfeitureClause = true ∧ w.depositForfeited = true

/-! ## 조세조약 -/

/-- 한·미 조세조약은 법인(corporation)과 파트너십을 구분한다. 제12조 제2항 (b)의 법인은 법형식이 법인이어야 한다
(미국 조세목적상 법인으로 취급되는 단체라는 예외는 별도이며 여기서 부정하지 않는다). -/
def NotCorporationByForm (w : World) : Prop := w.payeeForm = some .limitedPartnership

/-- [법리: transparent_resident] 구성원이 납세의무를 지는 단체는 그 범위에서 그 나라 거주자다. 한·미 조세조약
제3조 제1항 (b)호 (ii)목. 과세가 실제로 되었는지는 보지 않는다. -/
def UsResidentToMembersExtent (w : World) : Prop :=
  w.payeeForm = some .limitedPartnership ∧ w.payeeUsLaw = true ∧ w.usResidentMembersOnly = true ∧
  w.membersComprehensivelyLiable

/-- [법리: transparent_share] 구성원이 조약상대국에서 포괄적 납세의무를 지지 않는 부분에는 조약이 적용되지 않아
국내세율을 적용한다. 한·독 조세조약 제1조, 제4조. -/
def NonMemberShareAtDomesticRate (w : World) : Prop :=
  w.nonGermanResidentMembers = true ∧ ¬ w.membersComprehensivelyLiable

/-- [법리: exempt_still_resident] 포괄적 납세의무가 있으면 법정 면세를 받아도 거주자다. 한·룩 조세조약 제4조 제1항. -/
def LuxResident (w : World) : Prop := w.luxTaxpayer = true

/-- [법리: art28_holding] 한·룩 조세조약 제28조의 지주회사는 자회사 지배를 유일한 목적으로 하고 과세특례를 받는 회사다. -/
def Art28Holding (w : World) : Prop := w.solePurpose = some .controlSubsidiaries ∧ w.luxExemptByFundLaw = true

/-- [법리: variable_consideration] 한·미 조세조약 제14조 제4항 (b)의 사용료는 조건부 변동대가만이다. -/
def TransferRoyaltyB (w : World) : Prop := w.asset = some .trademark ∧ w.contingentConsideration

/-- [법리: capital_asset] 한·미 조세조약 제16조 제1항의 자본적 자산은 체결 당시 미국 내국세법의 뜻이고 상표는 여기에 든다.
미국법인이 양도하면 국내 과세에서 면제된다. -/
def ExemptCapitalGain (w : World) : Prop := w.payeeUsLaw = true ∧ (w.asset = some .trademark ∨ w.asset = some .stock)

/-! ## 의제배당 -/

/-- 구 소득세법 제17조 제2항 제2호 본문, 제127조 제1항 제2호. [법리: accounting_surplus] 여기의 잉여금은 기업회계상
잉여금이다(과세이연 여부와 무관). 같은 호 단서의 제외(자본준비금 등)는 이 정의에서 판단하지 않는다. -/
def DeemedDividendMain (w : World) : Prop := w.accountingSurplusCapitalized = true ∧ w.bonusSharesIssued = true

end VJK.PIT.Withholding

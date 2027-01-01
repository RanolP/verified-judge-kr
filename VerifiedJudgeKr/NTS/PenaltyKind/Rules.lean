import VerifiedJudgeKr.Basic

/-!
# nts47: 신고·납부 등 가산세의 부과 규칙

조문 버전과 설계 이유는 `docs/nts47/rules_notes.md`, 규칙이 없어 옮기지 못한 곳은
`docs/nts47/ledger_gaps.txt`. 법령 원문은 옮기지 않았다(경로·공포번호는 rules.json의 statutes).

원자 사실 필드는 판결문의 사실 문장으로 채우고, 평가적 판단 필드(`Prop`)는 법원의 판단 문장이
있을 때만 `Assessments`로 받는다. 값이 `none`이면 "판결문에 그 사실이 없다"는 뜻이다.
-/

namespace VJK.NTS.PenaltyKind

/-- 가산세의 종류. -/
inductive Kind
  /-- 무신고가산세 -/
  | noReturn
  /-- 과소신고가산세 -/
  | underReport
  /-- 2007년 전 개별 세법의 신고불성실가산세(무신고와 미달신고를 함께 정함) -/
  | filingDefault
  /-- 납부(불성실)가산세 -/
  | unpaid
  /-- 관세법 제42조①의 부족세액 가산세 -/
  | customsShortfall
  /-- 지급보고서 제출 불성실 가산세 -/
  | paymentReport
  /-- 영세율과세표준 (부정)과소신고가산세(구 국세기본법 제47조의3): 과세표준신고는 했고 영세율과세표준을 적게 신고했다 -/
  | zeroRateBase
  /-- 담배소비세 반출신고 불이행 가산세(지방세법 제233조의7②2호, 100분의 30) -/
  | tobaccoRelease
  deriving DecidableEq

/-- 세액을 신고·납부할 때 쓴 이름. -/
inductive PaidName
  /-- 납세의무자 자신 -/
  | taxpayer
  /-- 명의신탁된 재산의 명의수탁자 -/
  | nominee
  deriving DecidableEq

/-- 납부가산세의 과세기간 하나: 산출세액(가산세를 뺀 본세), 거기서 공제되는 세액, 낸 세액.
고지세액에 가산세가 섞여 있으면 `computed`에 가산세를 뺀 값을 적는다. -/
structure Period where
  computed : Won
  deducted : Won
  paid : Won

/-- 기한 안에 낸 신고서에 잘못 적은 것. -/
inductive Misstated
  /-- 증여자를 다른 사람(명의수탁자)으로 적었다 -/
  | donor
  /-- 종합소득의 구분(근로소득을 사업소득으로)과 금액을 잘못 적었다 -/
  | incomeType
  deriving DecidableEq

/-- 신고·납부를 하지 않은 까닭으로 법원이 인정한 것. -/
inductive Cause
  /-- 관련 법령을 알지 못했다 -/
  | unawareOfLaw
  deriving DecidableEq

/-- 과세표준신고서의 제출 상태. 예정신고는 확정신고(법정신고)를 대신하지 않는다. -/
inductive Filing
  /-- 판결문에 없다 -/
  | unknown
  /-- 법정신고기한까지 내지 않았다 -/
  | missed
  /-- 법정신고기한 안에 냈다 -/
  | timely
  /-- 낸 날만 안다(기한은 계산한다) -/
  | on (d : Date)
  /-- 내용을 잘못 적은 신고서를 낸 날만 안다 -/
  | onMisstated (d : Date) (m : Misstated)
  /-- 내용을 잘못 적은 신고서를 법정신고기한 안에 냈다 -/
  | timelyMisstated (m : Misstated)

/-- 납부 상태. -/
inductive Payment
  /-- 판결문에 없다 -/
  | unknown
  /-- 납부기한까지 세액을 다 내지 않았다 -/
  | short
  /-- 사실과 다른 세금계산서의 매입세액을 공제해 신고·납부했다 -/
  | falseInvoiceCredit
  /-- 당초 신고한 세액을 내지 않은 채 수정신고를 했다. `corrected`는 그에 따른 감액경정이 있었는지 -/
  | shortThenAmended (corrected : Bool)
  /-- 과세기간별 세액을 안다 -/
  | periods (ps : List Period)

structure World where
  kind : Option Kind
  -- 신고
  filing : Filing
  /-- 증여일(증여세 신고기한을 계산할 때) -/
  giftOn : Option Date
  /-- 자산양도차익 예정신고를 했다 -/
  prelimFiled : Option Bool
  /-- 예정신고한 세액이 정당한 양도소득세액보다 적었다(세액이 없다고 신고한 것 포함) -/
  prelimShort : Option Bool
  /-- 판결문이 "구 소득세법(법률 제n호로 개정되기 전의 것)"이라고 적은 n -/
  incomeTaxActBefore : Option Nat
  /-- 신고한 과세표준·세액이 세법에 따라 신고할 것보다 적다(판결이 사실로 적은 때만) -/
  shortReported : Option Bool
  /-- 과세관청이 간접외국납부세액을 공제해 법인세를 경정했다 -/
  indirectCreditGranted : Option Bool
  /-- 그 간접외국납부세액을 과세표준(익금)에 넣지 않고 신고했다 -/
  indirectCreditLeftOut : Option Bool
  /-- 과소신고로 계산된 세액(과세기간별) -/
  underTaxes : Option (List Won)
  -- 재차 증여
  priorGiftOn : Option Date
  /-- 종전 증여의 합의해제일이 아니라 반환일(말소등기일). 상속세및증여세법 제31조④은 신고기한 안의 "반환"을 본다. -/
  priorGiftRescindedOn : Option Date
  priorGiftValue : Option Won
  /-- 종전 증여에 대해 낸 증여세액 -/
  priorGiftTaxPaid : Option Won
  /-- 종전 증여가액을 이번 신고의 과세가액에 가산했다 -/
  priorGiftAdded : Option Bool
  /-- 종전 증여를 이번 증여와 같은 사람에게서 받았다 -/
  priorGiftSameDonor : Option Bool
  /-- 종전 증여에 대한 증여세 신고일 -/
  priorGiftReportedOn : Option Date
  payment : Payment
  -- 본세
  /-- 본세를 부과한 부분이 소송에서 취소되어 더 다투어지지 않는다 -/
  baseCancelled : Option Bool
  /-- 과세관청이 그 물품의 본세 전액을 감면하거나 환급했다(위약물품의 재수출, 감면, 협정관세 적용).
  다른 사람이 냈거나 시효로 없어진 것은 여기에 적지 않는다 -/
  baseRefunded : Option Bool
  -- 과소신고의 예외(상속·증여 평가방법 차이)
  /-- 상속세·증여세 사건이다 -/
  inheritanceOrGift : Option Bool
  /-- 과세관청이 상증법 제60조②③·제66조의 평가방법으로 평가한 차액을 과세표준에 더했다 -/
  supplementaryValuationDiff : Option Bool
  -- 고지
  /-- 납세고지서에 가산세가 종류별 구분과 산출근거 없이 합계액만 적혔다 -/
  noticeTotalOnly : Option Bool
  -- 재차 증여 과소신고가산세의 산식
  /-- 종전 증여 합산분만 수정 산식을 쓰고 이번 증여분은 원래 산식을 써서 더했다 -/
  splitFormula : Option Bool
  -- 부당(부정) 무신고·과소신고
  /-- 명의신탁·명의위장으로 소득이나 재산을 남의 이름에 두었다 -/
  nomineeUse : Option Bool
  /-- 거래 상대와 다른 공급자 이름의 세금계산서를 받았다 -/
  falseInvoice : Option Bool
  /-- 부정한 행위를 한 사람이 대표자가 아닌 사용인이다 -/
  actorNonRepresentative : Option Bool
  /-- 그 행위가 납세자(회사)를 속여 손해를 입힌 것이다 -/
  companyVictim : Option Bool
  /-- 거래 상대방이 그 행위에 가담했다 -/
  counterpartColluded : Option Bool
  -- 면제·감면, 산출세액
  /-- 본세가 비과세가 아니라 면제·감면되었다 -/
  baseExempted : Option Bool
  computedTax : Option Won
  -- 제2차 납세의무
  /-- 양도인에 대한 가산세의 부과·고지가 사업 양도·양수보다 뒤였다 -/
  penaltyNotifiedAfterTransfer : Option Bool
  -- 부과제척기간: 가산세가 바탕 본세와 같은 세목·과세기간의 것이다
  penaltyOnSameBase : Option Bool
  /-- 본세 신고기한의 다음 날 -/
  dayAfterFilingDeadline : Option Date
  /-- 가산세 부과처분을 한 날 -/
  assessedOn : Option Date
  -- 담배소비세 반출신고
  /-- 제조자 또는 수입판매업자가 제조담배를 제조장·보세구역에서 반출했다 -/
  tobaccoReleased : Option Bool
  /-- 반출신고기한 -/
  releaseReportDue : Option Date
  /-- 반출신고를 한 날 -/
  releaseReportedOn : Option Date
  /-- 세액을 누구 이름으로 신고·납부했는가 -/
  taxPaidUnder : Option PaidName
  /-- 신고·납부하지 않은 까닭 -/
  cause : Option Cause
  -- 평가적 판단
  /-- 사실과 다른 세금계산서를 받은 자가 명의위장을 알지 못했고 알지 못한 데에 과실도 없다고 인정된다.
  증명책임은 매입세액 공제를 주장하는 쪽에 있다(2002두2277). -/
  innocentBuyerShown : Prop
  /-- 과세관청이 평가해 더한 그 재산(또는 그 처분 사실)을 상속·증여재산으로 일단 신고한 것으로 인정된다.
  재산을 있는 그대로 신고하지 않은 때(대금채권으로 넣은 때 등)에도 그런지는 법원의 판단이다. -/
  assetDeemedReported : Prop
  /-- 의무를 다하지 못한 데에 정당한 사유가 있다 -/
  justified : Prop
  /-- 신고·납부할 본세의 납세의무(부족액)가 없다 -/
  baseTaxAbsent : Prop
  /-- 납세고지의 흠이 보완·치유되었다 -/
  noticeDefectCured : Prop
  /-- 조세의 부과·징수를 못 하게 하거나 현저히 곤란하게 하는 적극적 행위가 인정된다 -/
  unjustActShown : Prop
  /-- 그 행위(명의위장 등)가 조세포탈 목적에서 비롯되었다고 인정된다 -/
  evasionPurposeShown : Prop
  /-- 발급자의 세액 면탈로 국가 조세수입이 준다는 인식이 인정된다 -/
  revenueLossAwarenessShown : Prop
  /-- 납세자가 사용인의 부정행위를 알았거나 쉽게 예상할 수 있었다고 인정된다 -/
  taxpayerCouldForesee : Prop
  /-- 사기 기타 부정한 행위로 본세를 포탈했다(본세 제척기간 10년 사유) -/
  baseFraud : Prop
  /-- 사업양수인의 제2차 납세의무에 필요한 그 밖의 요건(포괄승계, 양도인의 재산 부족, 양수재산 가액의 한도)이 인정된다 -/
  transfereeOtherwiseLiable : Prop

def World.base : World where
  kind := none
  filing := .unknown
  giftOn := none
  prelimFiled := none
  shortReported := none
  prelimShort := none
  incomeTaxActBefore := none
  indirectCreditGranted := none
  indirectCreditLeftOut := none
  underTaxes := none
  priorGiftOn := none
  priorGiftRescindedOn := none
  priorGiftValue := none
  priorGiftTaxPaid := none
  priorGiftAdded := none
  priorGiftSameDonor := none
  priorGiftReportedOn := none
  payment := .unknown
  baseCancelled := none
  baseRefunded := none
  inheritanceOrGift := none
  supplementaryValuationDiff := none
  noticeTotalOnly := none
  splitFormula := none
  nomineeUse := none
  falseInvoice := none
  actorNonRepresentative := none
  companyVictim := none
  counterpartColluded := none
  baseExempted := none
  computedTax := none
  penaltyNotifiedAfterTransfer := none
  penaltyOnSameBase := none
  dayAfterFilingDeadline := none
  assessedOn := none
  tobaccoReleased := none
  releaseReportDue := none
  releaseReportedOn := none
  taxPaidUnder := none
  cause := none
  innocentBuyerShown := False
  assetDeemedReported := False
  justified := False
  baseTaxAbsent := False
  noticeDefectCured := False
  unjustActShown := False
  evasionPurposeShown := False
  revenueLossAwarenessShown := False
  taxpayerCouldForesee := False
  baseFraud := False
  transfereeOtherwiseLiable := False

/-- 달을 더한다. 말일 보정과 공휴일 순연은 하지 않는다. -/
def addMonths (d : Date) (n : Nat) : Date :=
  let y := d / 10000
  let m := d / 100 % 100 - 1 + n
  (y + m / 12) * 10000 + (m % 12 + 1) * 100 + d % 100

/-- 그 달의 마지막 날. -/
def lastDay (y m : Nat) : Nat :=
  match m with
  | 2 => if y % 4 = 0 ∧ (y % 100 ≠ 0 ∨ y % 400 = 0) then 29 else 28
  | 4 | 6 | 9 | 11 => 30
  | _ => 31

/-- 증여세 신고기한. 말일은 그 달의 31일로 적는다(날짜 비교에는 같다).
2008년까지의 "증여받은 날부터 3월"은 다음 날부터 세어 마지막 달의 해당일 전날에, 해당일이 없으면 말일에 끝난다
(민법 제157조·제160조). 말일 증여는 석 달 뒤 말일, 그 밖에는 석 달 뒤 같은 날이다(없는 날이면 말일과 비교가 같다).
공휴일 순연은 하지 않는다. -/
def giftDeadline (g : Date) : Date :=
  addMonths (if g < 20090101 ∧ g % 100 ≠ lastDay (g / 10000) (g / 100 % 100) then g else g / 100 * 100 + 31) 3

/-- 무신고: 법정신고기한까지 과세표준신고서를 내지 않았다(국세기본법 제47조의2①). 신고일만 알면 증여세는 상속세및증여세법 제68조①
(2008년까지 증여받은 날부터 3월,
2009. 1. 1. 증여분부터 그 달의 말일부터 3월, 법률 제9269호 부칙 제2조)로 기한을 계산한다.
[법리 wrongDonorStillReturn] 증여자를 잘못 적은 신고서도(2017두68417, 2017두65159), [법리 wrongIncomeStillReturn] 종합소득의
구분과 금액을 잘못 적은 신고서도(2018두34848) 낸 신고서다. 그래서 잘못 적은 신고도 낸 날만 본다. -/
def NoReturnBreach (w : World) : Prop :=
  match w.filing with
  | .missed => True
  | .on f => ∃ g, w.giftOn = some g ∧ giftDeadline g < f
  | .onMisstated f _ => ∃ g, w.giftOn = some g ∧ giftDeadline g < f
  | .timely => False
  | .timelyMisstated _ => False
  | .unknown => False

/-- 구 소득세법 제101조①7의2호: 양도소득만 있는 거주자가 자산양도차익예정신고를 했으면 확정신고를 하지 않아도 된다.
[법리 prelimNoDischarge] 예정신고한 세액이 정당한 세액보다 적었으면 그 면제를 받지 못한다(2000두5944). -/
def PrelimDischarges (w : World) : Prop := w.prelimFiled = some true ∧ w.prelimShort ≠ some true

/-- 상속세및증여세법 제31조④·제47조②·제78조①: 신고기한(제68조①, 3월) 뒤에 합의해제해 반환한 종전 증여는 증여로 남고,
10년 안에 동일인에게서 받은 1천만원 이상은 이번 과세가액에 더한다. 더하지 않았으면 미달신고다. 종전 증여를 그때
신고했는지에 따른 예외는 조문에 없다. 다만 종전 증여에 이미 신고불성실가산세가 부과되었으면 같은 가액에 다시 부과하지
못하므로(96누15862, 96누13361) 종전 증여를 기한 안에 신고해 그럴 일이 없는 때로 좁혔다. -/
def PriorGiftOmitted (w : World) (current : Date) : Prop :=
  ∃ p r q, w.priorGiftOn = some p ∧ w.priorGiftRescindedOn = some r ∧ w.priorGiftReportedOn = some q ∧
    q ≤ giftDeadline p ∧ giftDeadline p < r ∧ current ≤ addMonths p 120 ∧
    w.priorGiftSameDonor = some true ∧ w.priorGiftAdded = some false ∧
    -- 증여세율은 100% 미만이므로 증여가액은 그 증여세액보다 작을 수 없다.
    ((∃ v, w.priorGiftValue = some v ∧ 10000000 ≤ v) ∨ (∃ t, w.priorGiftTaxPaid = some t ∧ 10000000 ≤ t))

/-- [법리 valuationException] 국세기본법 시행령 제27조의2 제2항 제2호 다목(2009-02-06 대통령령 제21316호~2012 개정 전): 상속·증여재산을 신고했는데 평가방법 차이로 적게 된 과표.
과소신고가산세만의 예외다. 그 재산을 일단 신고했을 것(`assetDeemedReported`)은 조문에 없는 조건을 더한 것이라 예외를 좁힐 뿐이다
(2015두59259). -/
def ValuationException (w : World) : Prop :=
  w.inheritanceOrGift = some true ∧ w.supplementaryValuationDiff = some true ∧ w.assetDeemedReported

/-- [법리 falseInvoiceCredit] 사실과 다른 세금계산서의 매입세액은 공급받는 자의 선의·무과실이 인정되지 않는 한 공제할 수 없다
(부가가치세법 제17조②, 2002두2277). 공제해 신고·납부했으면 과소신고이자 미납이다. -/
def FalseCreditDenied (w : World) : Prop :=
  w.payment = .falseInvoiceCredit ∧ ¬ w.innocentBuyerShown

/-- [법리 omittedDeemedDividend] 구 법인세법 제19조 6호·제24조의3④·제41조①2호: 간접외국납부세액을 세액공제받으면 그 금액은
배당받은 것으로 보아 익금에 든다. '신고하여야 할 과세표준금액'은 과세관청이 법령에 따라 더하고 뺀 정당한 금액이므로(2002두10643 s7),
경정 과정에서 비로소 공제가 적용되었어도 그 금액을 넣지 않은 신고는 과소신고다. -/
def IndirectCreditOmitted (w : World) : Prop :=
  w.indirectCreditGranted = some true ∧ w.indirectCreditLeftOut = some true

def UnderBreach (w : World) : Prop :=
  w.shortReported = some true ∨ IndirectCreditOmitted w ∨ FalseCreditDenied w ∨
    ∃ c, w.giftOn = some c ∧ PriorGiftOmitted w c

/-- 납부기한까지 세액을 내지 않았거나 모자라게 냈다(국세기본법 제47조의5①, 2011년까지의 판).
* [법리 amendmentKeepsDuty] 신고로 확정된 납부의무는 수정신고만으로 달라지지 않고 경정이 있어야 달라진다(91누13113, 국세기본법 제45조②).
* [법리 falseInvoiceCredit] 사실과 다른 세금계산서의 매입세액은 선의·무과실이 인정되지 않는 한 공제할 수 없다(2002두2277).
* [법리 ownNamePayment] 납세자 자신의 이름으로 낸 세액은 돈을 누가 댔든 그 납세자의 납부다(2013다212639).
  [법리 nomineePaymentNotOwn] 명의수탁자 이름으로 낸 세액은 납세자의 납부가 아니다(96누6387). -/
def UnpaidBreach (w : World) : Prop :=
  match w.payment with
  | .short => True
  | .shortThenAmended corrected => corrected = false
  | .falseInvoiceCredit => ¬ w.innocentBuyerShown
  | .periods ps =>
    match w.taxPaidUnder with
    | some .nominee => ∃ p, p ∈ ps ∧ 0 < p.computed - p.deducted
    | _ => ∃ p, p ∈ ps ∧ p.paid < p.computed - p.deducted
  | .unknown => False

/-- 지방세법 제233조(반출신고)·제233조의7②2호(법률 제5109호, 1995. 12. 29.): 제조자 또는 수입판매업자가 반출하고도
기한 안에 신고하지 않았다. 같은 조 제1항 제4호·제5호가 "고의성이 없는 때"를 빼거나 제3호·제5호가 "허위로"를 요구하는
것과 달리 제2항 제2호에는 목적·고의 요건이 없으므로 조세포탈 목적을 묻지 않는다. 신고한 날을 아는 때만 다룬다. -/
def TobaccoReleaseBreach (w : World) : Prop :=
  w.tobaccoReleased = some true ∧
    ∃ d r, w.releaseReportDue = some d ∧ w.releaseReportedOn = some r ∧ d < r

/-- 가산세의 부과요건(의무 위반). -/
def Imposable (w : World) : Prop :=
  match w.kind with
  | some .noReturn => NoReturnBreach w
  | some .underReport => UnderBreach w
  | some .filingDefault => (NoReturnBreach w ∧ ¬ PrelimDischarges w) ∨ UnderBreach w
  | some .unpaid => UnpaidBreach w
  | some .customsShortfall => w.shortReported = some true
  | some .paymentReport => False
  | some .zeroRateBase => w.shortReported = some true
  | some .tobaccoRelease => TobaccoReleaseBreach w
  | none => False

/-- 국세기본법 제48조① 등: 의무 위반에 정당한 사유가 있다.
[법리 lawIgnorance] 납세자가 법령을 알지 못한 것은 정당한 사유가 아니다(2000두3788, 2001두4689). 그래서 신고·납부하지 않은 까닭이
법령의 부지로 인정되었으면 정당한 사유가 없다. 세법 해석에 견해가 나뉘어 잘못 안 경우는 여기에 들지 않는다. -/
def Justified (w : World) : Prop := w.justified ∧ w.cause ≠ some .unawareOfLaw

/-- 부과요건이 있어도 정당한 사유가 있으면 부과하지 않는다. 본세·고지·산식·평가방법 예외까지 갖추었다는 말은 아니다(약한 목표). -/
def Upheld (w : World) : Prop := Imposable w ∧ ¬ Justified w

/-- 함께 부과한 여러 종류의 가산세 `ks`가 모두 `Upheld`다. -/
def UpheldEach (w : World) (ks : List Kind) : Prop := ∀ k ∈ ks, Upheld { w with kind := some k }

/-- 본세의 세액이 유효하게 확정되어 있을 것을 전제로 하는 가산세는 본세 납세의무가 없으면 부과할 수 없다.
* [법리 noBaseNoPenalty] 본세 전액이 감면·환급되었으면 신고·납부할 본세의 납세의무가 없으므로 무신고·과소신고·납부불성실
  가산세와 관세법 제42조①의 가산세를 따로 부과할 수 없다(2015두56120, 2016두53180, 2015두52616).
* [법리 cancelledBaseNoPenalty] 본세 부분이 소송에서 취소되어도 같다(2025두33285, 2026두30772).
본세 납세의무와 무관하게 부과되는 가산세(지급보고서, 영세율과세표준)와 담배 반출신고 가산세에는 쓰지 않는다. -/
def BaseDue (w : World) : Prop :=
  match w.kind with
  | some .noReturn | some .underReport | some .filingDefault | some .unpaid | some .customsShortfall =>
    w.baseCancelled ≠ some true ∧ w.baseRefunded ≠ some true ∧ ¬ w.baseTaxAbsent
  | _ => True

/-- [법리 noticeDetail] 가산세는 종류별 세액과 산출근거를 적어 고지해야 한다(2010두12347). 납세고지 전에 보낸 과세예고통지서 등으로
흠이 보완·치유되면 예외다(99두8039, 2014두44434). -/
def NoticeValid (w : World) : Prop :=
  w.noticeTotalOnly = some true → w.noticeDefectCured

/-- [법리 modifiedFormula] 구 국세기본법 제47조의3③·제47조의2⑧(법률 제10405호): 재차 증여의 과소신고가산세는 한 개의 수정 산식으로 계산한다
(2015두46963). -/
def MethodCorrect (w : World) : Prop := w.splitFormula ≠ some true

/-- 가산세 부과처분이 적법하기 위한 필요조건들. -/
def Lawful (w : World) : Prop :=
  Upheld w ∧ BaseDue w ∧ NoticeValid w ∧ MethodCorrect w ∧
    (w.kind = some .underReport → ¬ ValuationException w)

/-- 함께 부과한 여러 종류의 가산세 `ks`가 하나도 적법하지 않다. -/
def UnlawfulEach (w : World) (ks : List Kind) : Prop := ∀ k ∈ ks, ¬ Lawful { w with kind := some k }

/-- 처분이 위법하다는 데까지만 말한다. 법원이 당연무효라고까지 판단한 쟁점의 목표로 쓴다(약한 목표. 중대·명백은 풀지 않았다). -/
def AtLeastUnlawful (w : World) : Prop := ¬ Lawful w

/-- [법리 employeeFraud] 사용인의 배임적 부정행위를 납세자에게 돌릴 수 없는 경우(2017두38959 전원합의체). -/
def EmployeeExcuse (w : World) : Prop :=
  w.actorNonRepresentative = some true ∧ w.companyVictim = some true ∧
    w.counterpartColluded = some true ∧ ¬ w.taxpayerCouldForesee

/-- 부당(부정)한 방법의 높은 세율을 적용하기 위한 요건(국세기본법 제47조의2②·제47조의3②).
* [법리 purposeAndAct] 조세포탈의 목적에서 비롯된 적극적인 행위가 있어야 한다(2013두12362, 2015두44158, 2019두58896).
* [법리 revenueLoss] 사실과 다른 세금계산서로 매입세액을 공제받은 것이면 발급자가 그 세액을 면탈해 국가의 조세수입이 준다는
  인식이 있어야 한다(2014두11618, 2019두31730).
* [법리 employeeFraud] 사용인의 배임적 부정행위는 `EmployeeExcuse`에 들지 않아야 한다(2017두38959).
이것이 없어도 일반 세율의 가산세 부분은 남는다(`OrdinaryPartLawful`). -/
def HeavyLawful (w : World) : Prop :=
  Imposable w ∧ w.unjustActShown ∧ w.evasionPurposeShown ∧
    (w.falseInvoice = some true → w.revenueLossAwarenessShown) ∧
    ¬ EmployeeExcuse w

/-- [법리 heavyIsRate] 부당(부정)과소신고가산세는 별개의 처분이 아니라 세율만 무겁게 한 것이므로, 그 요건이 없어도 일반과소신고의
요건이 있으면 100분의 10(국세기본법 제47조의3①)으로 계산한 금액은 적법하다(2016두35335, 2019두58896). `amts`는 과세기간별 과소신고세액에
10%를 곱한 금액(원 미만 버림)이다. -/
def OrdinaryPartLawful (w : World) (amts : List Won) : Prop :=
  Imposable w ∧ ¬ HeavyLawful w ∧ ∃ l, w.underTaxes = some l ∧ amts = l.map (· * 10 / 100)

/-- 조세 감면은 가산세에 미치지 않는다(국세기본법 제47조②): 면제된 소득의 미달신고에도 가산세가 남는다. -/
def SurvivesExemption (w : World) : Prop :=
  w.baseExempted = some true ∧ Imposable w

/-- 구 소득세법 제121조①: 산출세액에 신고하지 않은 소득의 비율을 곱한 금액의 100분의 10. 제16조는 산출세액을 먼저 계산하고
거기서 세액공제와 감면세액을 빼 결정세액을 내므로, 바탕이 되는 산출세액은 감면 전의 것이다(95누14602).
소득 전부를 신고하지 않은 때(비율 1)만 계산한다. 1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 법에만 쓴다. -/
def NoFilingAmount (w : World) (a : Won) : Prop :=
  (∃ n, w.incomeTaxActBefore = some n ∧ n ≤ 4803) ∧ w.filing = .missed ∧ ∃ t, w.computedTax = some t ∧ a = t * 10 / 100

/-- 지급보고서 제출 불성실 가산세. 79누289에 따르면 부가가치세 실시에 따른 세법조정 임시조치법 제4조가
1977-07-01부터 제출의무를 면제했다(그 전 발생분은 부칙 제3조에 따라 종전 예). `d`는 의무 발생일.
폐지와 시행일은 법인세법 타법개정(법률 제2932호) 부칙에서 확인했고 제4조의 문언은 확인하지 못했다.
의무 발생일이 판결문에 없어 이 술어를 쓰는 증명은 없다. -/
def ReportPenaltyAt (w : World) (d : Date) : Prop :=
  w.kind = some .paymentReport ∧ d < 19770701

/-- 구 국세기본법 제41조의 사업양수인 제2차 납세의무.
[법리 secondTierFixed] 사업을 양도·양수한 때에 이미 양도인에게 부과되어 있던 국세에만 미치고, 그 뒤에 부과된 국세나 그 가산금에는 미치지 않는다
(82누192, 84누589, 92누10210). 납부불성실가산세는 본세를 신고했어도 부과처분이 있어야 확정되므로 그 부과·고지가 기준이다(95누15704).
"양도일 이전에 확정된" 국세라는 문구는 1993-12-31 법률 제4672호로 개정된 뒤의 제41조①에 있고, 이 법리는 그 전의 법률에 관한 것이다. -/
def SecondaryLiable (w : World) : Prop :=
  w.penaltyNotifiedAfterTransfer ≠ some true ∧ w.transfereeOtherwiseLiable

/-- [법리 penaltyFollowsBasePeriod] 구 국세기본법 제26조의2①1호의 '국세'에는 본세의 확정을 전제로 하는 무신고·과소신고·납부불성실
가산세가 든다. 그래서 본세에 부정행위의 10년 제척기간이 적용되면 그 가산세에도 10년이 적용된다(2024두54935, 2023두41314). -/
def PenaltyPeriodTen (w : World) : Prop :=
  (w.kind = some .noReturn ∨ w.kind = some .underReport ∨ w.kind = some .unpaid) ∧
    w.penaltyOnSameBase = some true ∧ w.baseFraud

/-- 함께 부과한 가산세 `ks`에, 본세에 10년이 적용되면 같은 기간이 적용된다. -/
def PenaltyPeriodFollows (w : World) (ks : List Kind) : Prop :=
  ∀ k ∈ ks, w.baseFraud → PenaltyPeriodTen { w with kind := some k }

/-- 본세 납세의무와 무관하게 부과되는 별도의 가산세. 영세율과세표준 과소신고가산세는 본세액이 아니라 과소신고분 영세율과세표준의
1천분의 5로 계산하므로(국세기본법 제47조의3②2호) 여기에 든다. 10년이 적용되는 별도의 가산세(같은 법 제26조의2①1호의2)에는 없다. -/
def BaseIndependent (k : Kind) : Prop := k = .zeroRateBase

/-- 5년의 부과제척기간(구 국세기본법 제26조의2①3호)이 지난 뒤의 부과. [법리 zeroRatePenaltyFiveYears] 본세 납세의무와 무관하게 부과되고
10년이 적용되는 별도의 가산세(같은 항 1호의2)에도 들어 있지 않은 가산세의 부과제척기간은 부정행위가 있었어도 5년이다
(2016두62726, 2017두75415, 2024두57262). 기산일은 신고기한의 다음 날이다(시행령 제12조의3①1호). 기간은 기산일부터 5년이 되는 날의
전날에 끝난다. 법률 제16841호(2019. 12. 31.)가 제26조의2를 고쳐 역외거래의 제척기간을 7년으로 늘렸으므로 기산일이 2020. 1. 1. 전인
때만 쓴다. -/
def PeriodFiveExpired (w : World) : Prop :=
  (∃ k, w.kind = some k ∧ BaseIndependent k) ∧
    ∃ s a, w.dayAfterFilingDeadline = some s ∧ w.assessedOn = some a ∧ s < 20200101 ∧ s + 50000 ≤ a

/-- 명의수탁자 이름으로 신고·납부한 양도소득세는 납세의무자(명의신탁자)의 기납부세액(국세기본법 제47조의2⑤)으로 공제하지 않는다.
[법리 nomineePaymentNotOwn] 96누6387: 명의신탁된 부동산의 양도소득세를 신고·납부해야 하는 자는 명의신탁자이므로 명의수탁자 이름으로 신고·납부했어도
납세의무자의 적법한 신고·납부가 있었다고 볼 수 없다(사업명의자에 관한 2013다212639도 같은 취지).
2020. 1. 1.부터는 국세기본법 제51조⑪(법률 제16841호)이 실질귀속자가 낸 금액의 공제를 정하므로 그 전의 처분에만 쓴다. -/
def NomineePaymentExcluded (w : World) : Prop :=
  w.taxPaidUnder = some .nominee ∧ ∃ a, w.assessedOn = some a ∧ a < 20200101

end VJK.NTS.PenaltyKind

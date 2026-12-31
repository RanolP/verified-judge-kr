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
  /-- 신고한 과세표준·세액이 세법에 따라 신고할 것보다 적다(판결이 사실로 적은 때만) -/
  shortReported : Option Bool
  /-- 과세관청이 법령에 따라 과세표준에 더한 금액을 신고에 넣지 않았다 -/
  lawAddedAmountOmitted : Option Bool
  -- 재차 증여
  priorGiftOn : Option Date
  /-- 종전 증여의 합의해제일이 아니라 반환일(말소등기일). 상속세및증여세법 제31조④은 신고기한 안의 "반환"을 본다. -/
  priorGiftRescindedOn : Option Date
  priorGiftValue : Option Won
  /-- 종전 증여에 대해 낸 증여세액 -/
  priorGiftTaxPaid : Option Won
  /-- 종전 증여가액을 이번 신고의 과세가액에 가산했다 -/
  priorGiftAdded : Option Bool
  payment : Payment
  -- 본세
  /-- 가산세의 바탕인 본세가 부과 취소되었거나, 감면·환급으로 낼 것이 없게 확정되었다 -/
  baseCancelled : Option Bool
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
  /-- 가산세의 부과·고지가 사업 양도·양수보다 뒤였다 -/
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
  /-- 명의신탁된 재산의 양도소득세를 누구 이름으로 신고·납부했는가 -/
  taxPaidUnder : Option PaidName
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

def World.base : World where
  kind := none
  filing := .unknown
  giftOn := none
  prelimFiled := none
  shortReported := none
  lawAddedAmountOmitted := none
  priorGiftOn := none
  priorGiftRescindedOn := none
  priorGiftValue := none
  priorGiftTaxPaid := none
  priorGiftAdded := none
  payment := .unknown
  baseCancelled := none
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

/-- 무신고: 법정신고기한까지 신고하지 않았다. 신고일만 알면 증여세는 상속세및증여세법 제68조①
(2008년까지 증여받은 날부터 3월,
2009. 1. 1. 증여분부터 그 달의 말일부터 3월, 법률 제9269호 부칙 제2조)로 기한을 계산한다. 기한 안에 낸 신고는 증여자·소득 종류를 잘못 적었어도 무신고가 아니다. -/
def NoReturnBreach (w : World) : Prop :=
  match w.filing with
  | .missed => True
  | .on f => ∃ g, w.giftOn = some g ∧ giftDeadline g < f
  | .timely => False
  | .unknown => False

/-- 상속세및증여세법 제31조④·제47조②: 신고기한(3월) 뒤에 합의해제해 반환한 종전 증여는 증여로 남고,
10년 안에 동일인에게서 받은 1천만원 이상은 이번 과세가액에 더한다. 더하지 않았으면 미달신고다. -/
def PriorGiftOmitted (w : World) (current : Date) : Prop :=
  ∃ p r, w.priorGiftOn = some p ∧ w.priorGiftRescindedOn = some r ∧
    giftDeadline p < r ∧ current ≤ addMonths p 120 ∧ w.priorGiftAdded = some false ∧
    -- 증여세율은 100% 미만이므로 증여가액은 그 증여세액보다 작을 수 없다.
    ((∃ v, w.priorGiftValue = some v ∧ 10000000 ≤ v) ∨ (∃ t, w.priorGiftTaxPaid = some t ∧ 10000000 ≤ t))

/-- 국세기본법 시행령 제27조의2②2다목(2009-02-06 대통령령 제21316호~2012 개정 전): 상속·증여재산을 신고했는데 평가방법 차이로 적게 된 과표.
과소신고가산세만의 예외다. -/
def ValuationException (w : World) : Prop :=
  w.inheritanceOrGift = some true ∧ w.supplementaryValuationDiff = some true ∧ w.assetDeemedReported

/-- 사실과 다른 세금계산서의 매입세액은 공급받는 자의 선의·무과실이 인정되지 않는 한 공제할 수 없다
(부가가치세법 제17조②, 2002두2277). 공제해 신고·납부했으면 과소신고이자 미납이다. -/
def FalseCreditDenied (w : World) : Prop :=
  w.payment = .falseInvoiceCredit ∧ ¬ w.innocentBuyerShown

def UnderBreach (w : World) : Prop :=
  w.shortReported = some true ∨ w.lawAddedAmountOmitted = some true ∨ FalseCreditDenied w ∨
    ∃ c, w.giftOn = some c ∧ PriorGiftOmitted w c

def UnpaidBreach (w : World) : Prop :=
  match w.payment with
  | .short => True
  -- 신고로 확정된 납부의무는 수정신고만으로 달라지지 않고 경정이 있어야 달라진다(91누13113, 국세기본법 제45조).
  | .shortThenAmended corrected => corrected = false
  | .falseInvoiceCredit => ¬ w.innocentBuyerShown
  | .periods ps => ∃ p, p ∈ ps ∧ p.paid < p.computed - p.deducted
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
  | some .filingDefault => NoReturnBreach w ∨ UnderBreach w
  | some .unpaid => UnpaidBreach w
  | some .customsShortfall => w.shortReported = some true
  | some .paymentReport => False
  | some .zeroRateBase => w.shortReported = some true
  | some .tobaccoRelease => TobaccoReleaseBreach w
  | none => False

/-- 국세기본법 제48조① 등: 부과요건이 있어도 정당한 사유가 있으면 부과하지 않는다. -/
def Upheld (w : World) : Prop := Imposable w ∧ ¬ w.justified

/-- 본세를 바탕으로 하는 가산세는 본세 납세의무가 없으면 부과할 수 없다.
영세율과세표준 과소신고가산세는 본세 납세의무와 무관하게 부과된다(2024두57262 s11). -/
def BaseDue (w : World) : Prop :=
  w.kind ≠ some .paymentReport ∧ w.kind ≠ some .zeroRateBase → w.baseCancelled ≠ some true ∧ ¬ w.baseTaxAbsent

/-- 가산세는 종류별 세액과 산출근거를 적어 고지해야 한다(흠이 치유되면 예외). -/
def NoticeValid (w : World) : Prop :=
  w.noticeTotalOnly = some true → w.noticeDefectCured

/-- 구 국세기본법 제47조의3③·제47조의2⑧: 재차 증여의 과소신고가산세는 한 개의 수정 산식으로 계산한다. -/
def MethodCorrect (w : World) : Prop := w.splitFormula ≠ some true

/-- 가산세 부과처분이 적법하기 위한 필요조건들. -/
def Lawful (w : World) : Prop :=
  Upheld w ∧ BaseDue w ∧ NoticeValid w ∧ MethodCorrect w ∧
    (w.kind = some .underReport → ¬ ValuationException w)

/-- 사용인의 배임적 부정행위를 납세자에게 돌릴 수 없는 경우(2017두38959의 법리). -/
def EmployeeExcuse (w : World) : Prop :=
  w.actorNonRepresentative = some true ∧ w.companyVictim = some true ∧
    w.counterpartColluded = some true ∧ ¬ w.taxpayerCouldForesee

/-- 부당(부정)한 방법의 높은 세율을 적용하기 위한 요건. -/
def HeavyLawful (w : World) : Prop :=
  Imposable w ∧ w.unjustActShown ∧ w.evasionPurposeShown ∧
    (w.falseInvoice = some true → w.revenueLossAwarenessShown) ∧
    ¬ EmployeeExcuse w

/-- 조세 감면은 가산세에 미치지 않는다(국세기본법 제47조②): 면제된 소득의 미달신고에도 가산세가 남는다. -/
def SurvivesExemption (w : World) : Prop :=
  w.baseExempted = some true ∧ Imposable w

/-- 구 소득세법 제121조①(1990-12-31 법률 제4281호 판): 산출세액(세액감면 전)에 신고하지 않은 소득의 비율을
곱한 금액의 100분의 10. 여기서는 소득 전부를 신고하지 않은 때(비율 1)만 계산한다. -/
def NoFilingAmount (w : World) (a : Won) : Prop :=
  w.filing = .missed ∧ ∃ t, w.computedTax = some t ∧ a = t * 10 / 100

/-- 지급보고서 제출 불성실 가산세. 79누289에 따르면 부가가치세 실시에 따른 세법조정 임시조치법 제4조가
1977-07-01부터 제출의무를 면제했다(그 전 발생분은 부칙 제3조에 따라 종전 예). `d`는 의무 발생일.
폐지와 시행일은 법인세법 타법개정(법률 제2932호) 부칙에서 확인했고 제4조의 문언은 확인하지 못했다.
의무 발생일이 판결문에 없어 이 술어를 쓰는 증명은 없다. -/
def ReportPenaltyAt (w : World) (d : Date) : Prop :=
  w.kind = some .paymentReport ∧ d < 19770701

/-- 구 국세기본법 제41조의 사업양수인 제2차 납세의무. 납부(불성실)가산세는 부과·고지로 확정되므로
양도 뒤에 고지된 것에는 미치지 않는다(95누15704의 법리). "양도일 이전에 확정된" 국세라는 문구는
1993-12-31 법률 제4672호로 개정된 뒤의 제41조①에 있고, 이 사건에 적용된 개정 전 법률·시행령 제22·23조에는 없다. -/
def SecondaryLiable (w : World) : Prop := w.penaltyNotifiedAfterTransfer = some false

/-- 본세에 부정행위의 10년 제척기간이 적용되면 그 가산세에도 10년이 적용된다. -/
def PenaltyPeriodTen (w : World) : Prop :=
  w.penaltyOnSameBase = some true ∧ w.baseFraud

/-- 5년의 부과제척기간(구 국세기본법 제26조의2①3호)이 지난 뒤의 부과. [법리] 2024두57262 s11: 영세율과세표준
(부정)과소신고가산세는 본세 납세의무와 무관한 별도의 가산세이고, 10년이 적용되는 별도의 가산세(같은 항 1호의2, 2012·2013·2018년
판에서 확인)에도 들어 있지 않으므로 부정행위로 과소신고했어도 5년이다(본세 기준은 2007두16974). 기산일은 신고기한의
다음 날이다(시행령 제12조의3①1호). 기간은 기산일부터 5년이 되는 날의 전날에 끝난다. 다른 가산세에는 쓰지 않는다.
법률 제16841호(2019. 12. 31.)가 제26조의2를 고쳐 역외거래의 제척기간을 7년으로 늘렸으므로 기산일이 2020. 1. 1. 전인 때만 쓴다. -/
def PeriodFiveExpired (w : World) : Prop :=
  w.kind = some .zeroRateBase ∧
    ∃ s a, w.dayAfterFilingDeadline = some s ∧ w.assessedOn = some a ∧ s < 20200101 ∧ s + 50000 ≤ a

/-- 명의수탁자 이름으로 신고·납부한 양도소득세는 납세의무자(명의신탁자)의 기납부세액으로 공제하지 않는다.
[법리] 96누6387: 명의신탁된 부동산의 양도소득세를 신고·납부해야 하는 자는 명의신탁자이므로 명의수탁자 이름으로 신고·납부했어도
납세의무자의 적법한 신고·납부가 있었다고 볼 수 없다(사업명의자에 관한 2013다212639도 같은 취지).
2020. 1. 1.부터는 국세기본법 제51조⑪(법률 제16841호)이 실질귀속자가 낸 금액의 공제를 정하므로 그 전의 처분에만 쓴다. -/
def NomineePaymentExcluded (w : World) : Prop :=
  w.taxPaidUnder = some .nominee ∧ ∃ a, w.assessedOn = some a ∧ a < 20200101

end VJK.NTS.PenaltyKind

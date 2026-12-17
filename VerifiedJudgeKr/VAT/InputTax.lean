import VerifiedJudgeKr.Basic

/-!
# 매입세액 공제·불공제 (부가가치세법 구법 제17조 제1항·제2항, 2013. 7. 1. 이후 제38조·제39조)

조문 원문은 `data/statutes/부가가치세법/법률/`, 버전표는 `docs/vat17/versions.md`.

한 매입 거래(또는 결론이 같은 거래 묶음)의 매입세액을 공제하는지 가린다. 결론은 `deductible`, `notDeductible`,
`undetermined`. 공통매입세액 안분 계산 자체는 다루지 않고, 면세·비과세사업 관련분이 불공제라는 점만 다룬다.
-/

namespace VJK.VAT.InputTax

/-- 세금계산서 하자 유형. -/
inductive Defect
  /-- 공급자가 실제와 다름(명의위장 사업자, 자료상). -/
  | falseSupplier
  /-- 실물거래 없음(가공 세금계산서). -/
  | noSupply
  /-- 공급가액 등 금액이 실제와 다름. -/
  | falseAmount
  /-- 필요적 기재사항 일부 누락·착오(등록번호 착오 등). -/
  | missingItem
  /-- 작성일자가 실제 공급시기와 다름. `samePeriod`: 같은 과세기간 안인가. -/
  | falseDate (samePeriod : Bool)
  /-- 작성일자가 공급시기와 다르나 교부특례(월합계 등, 공급일이 속하는 달의 다음 달 10일까지 발급)에 해당. -/
  | withinIssueSpecial
  /-- 그 밖에 사실과 다른 기재(다른 사업장 등록번호, 효력 없는 이중발행 등). -/
  | other
  deriving Repr

inductive Invoice
  | proper
  /-- 세금계산서(의제매입세액이면 증명서류)를 받지 않았거나 제출하지 않음. -/
  | missing
  | defective (d : Defect)
  deriving Repr

/-- 법률이 따로 정한 불공제 유형. -/
inductive Category
  | ordinary
  | entertainment
  | passengerCar
  /-- 면세사업(2012년부터 비과세사업 포함) 관련. 판례는 그 전에도 비과세사업에 안분 규정을 적용했다(2004두13288). -/
  | exemptBusiness
  | land
  /-- 공통매입세액이지만 면세공급가액 비율이 5% 미만이라 전액 공제(시행령 제61조 단서). -/
  | commonSmallExempt
  deriving Repr

/-- 사업자등록 상태(매입 당시). -/
inductive Registration
  | registered
  /-- 과세사업자 등록신청은 했으나 등록증을 받기 전. -/
  | applied
  /-- 면세사업자 등록증만 받음(부가가치세법상 사업자등록 아님). -/
  | exemptOnly
  | unregistered
  deriving Repr

structure Facts where
  supply : Option Date := none
  /-- 거래징수된 부가가치세가 있는가(매입세액 자체의 존재). -/
  vatCharged : Bool := true
  /-- 세금계산서의 하자. `none`이면 미정(파기환송으로 심리 남음). -/
  invoice : Option Invoice := some .proper
  /-- 명의위장 사실을 알지 못했고 알지 못한 데 과실이 없는가. -/
  goodFaith : Option Bool := none
  /-- 그 밖의 기재사항이나 제출 자료로 거래사실이 확인되는가(시행령 단서). -/
  confirmed : Option Bool := none
  /-- 세금계산서상 공급받는 자(사업장)가 실제로 공급받은 자인가. -/
  recipientMatches : Bool := true
  businessRelated : Option Bool := some true
  category : Category := .ordinary
  registration : Registration := .registered
  /-- 영세율(수출·구매확인서) 매출과 관련된 매입인가. -/
  zeroRated : Bool := false
  /-- 전단계 부정거래(폭탄업체)와 그로 인한 국고 손실을 알았거나 중대한 과실로 몰랐는가. -/
  knewUpstreamFraud : Option Bool := none
  /-- 영세율 거래 사슬에 전단계 부정거래가 있었는가. -/
  upstreamFraud : Bool := false
  deriving Repr

inductive Verdict | deductible | notDeductible | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def andAll (xs : List (Option Bool)) : Option Bool := xs.foldr and2 (some true)

def toVerdict : Option Bool → Verdict
  | some true => .deductible
  | some false => .notDeductible
  | none => .undetermined

/-- 세금계산서 요건. `literal`은 "사실과 다른 경우" 불공제에 법률·시행령 단서(필요적 기재사항 착오 등으로 거래사실 확인)만
예외로 둔다. `calibrated`는 명의위장 사업자와의 거래에서 선의·무과실 공급받는 자를 보호하고, 작성일자가 공급시기와 다른
과세기간이면 거래사실이 확인되어도 불공제한다(2002두5771 전원합의체). -/
def invoiceOk (calibrated : Bool) (f : Facts) : Option Bool :=
  match f.invoice with
  | none => none
  | some .proper => some true
  | some .missing => some false
  | some (.defective d) =>
    match d with
    | .noSupply => some false
    | .falseAmount => some false
    | .other => some false
    | .missingItem => f.confirmed
    | .falseDate same =>
      if same then f.confirmed
      else if calibrated then some false else f.confirmed
    | .falseSupplier => if calibrated then f.goodFaith else some false
    | .withinIssueSpecial => some true

/-- 등록 전 매입세액. 문언은 "등록을 하기 전"(2013. 7. 1.부터 "등록을 신청하기 전"). 판례는 구법에서도
적법한 등록신청을 기준으로 보았다(2002두318). 면세사업자 등록은 등록이 아니다(2002두5146). -/
def registrationOk (calibrated : Bool) (f : Facts) : Bool :=
  match f.registration with
  | .registered => true
  | .applied => calibrated || f.supply.any (· ≥ 20130701)
  | .exemptOnly => false
  | .unregistered => false

def categoryOk : Category → Bool
  | .ordinary => true
  | .commonSmallExempt => true
  | _ => false

/-- 신의칙에 의한 공제·환급 제한(2009두13474 전원합의체): 영세율 매출 사업자가 전단계 부정거래를 알았거나 중대한 과실로
몰랐다면 매입세액 공제·환급 주장이 허용되지 않는다. 국내 과세거래에는 적용하지 않는다(2009두22317). 문언에는 없다. -/
def goodFaithChainOk (calibrated : Bool) (f : Facts) : Option Bool :=
  if calibrated && f.zeroRated && f.upstreamFraud then f.knewUpstreamFraud.map (!·) else some true

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict <| andAll
    [ some f.vatCharged
    , some f.recipientMatches
    , f.businessRelated
    , some (categoryOk f.category)
    , some (registrationOk calibrated f)
    , invoiceOk calibrated f
    , goodFaithChainOk calibrated f ]

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.VAT.InputTax

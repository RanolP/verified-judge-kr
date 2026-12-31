import VerifiedJudgeKr.Basic

/-!
# 소득처분 (법인세법 제67조, 시행령 제106조; 구 법 제32조 제5항, 구 시행령 제94조의2): 명제 규칙

조문 원문은 싣지 않는다. 참조는 `docs/cit67/rules.json`의 `statutes`와 `data/statutes/`에 있다.

* 원자 사실: `World`의 값 필드. 판결문의 인정사실 문장이 직접 말하는 것.
* 평가적 원시 술어: `World`의 `Prop` 필드(`rules.json`의 `evaluative`). `Assessments`에만 쓴다.
* 법령 규칙과 `[법리]`: 아래 정의. 법리의 출처 판결은 `rules.json`의 `doctrines`에 있다.

"특별한 사정이 없는 한" 꼴의 예외는 본문 요건에 넣지 않고 따로 정의한다. 그 예외를 다툰 판결은
예외 부정(`¬ w.retained` 등)을 함께 담은 목표를 증명해야 한다. 사람 검토 전이다.
-/

namespace VJK.CIT.Disposition

/-! ## 원자 사실의 어휘 -/

/-- 처분(또는 처분 대상자)의 법인 안 지위(사실). -/
inductive Position
  /-- 법인등기부상 대표이사(공동대표 포함). -/
  | registeredRep
  /-- 법원이 선임한 대표이사 직무대행자. -/
  | actingRep
  /-- 회사정리절차의 관리인. -/
  | receiver
  /-- 대표이사로 등기되지 않은 채 경영을 맡은 사람(회장, 실질적 경영자 등). -/
  | unregisteredManager
  /-- 대표이사가 아닌 임원·사용인. -/
  | officer
  /-- 주주(임원·사용인이 아닌 지위로 판결에 나오는 사람). -/
  | shareholder
  /-- 위에 들지 않는 외부인. -/
  | outsider
  deriving Repr, DecidableEq

/-- 문제 된 금액의 장부 처리(사실). -/
inductive Booking
  /-- 매출·수익을 장부에 기재하지 않았다. -/
  | omittedSales
  /-- 차입해 받은 현금을 장부에 기장하지 않았다(부외부채). -/
  | omittedBorrowing
  /-- 실물거래 없는 가공의 비용·매입을 계상했다. -/
  | fakeExpense
  /-- 가공매입에 딸린 부가가치세 매입세액 상당액. -/
  | fakeInputVat
  /-- 가공비용에 대응하는 명목상 채무를 부채로 계상해 두었다. -/
  | fakeExpenseWithDebt
  /-- 법인이 받은 돈을 대표이사에게서 빌린 가수금(반제할 채무)으로 계상했다. -/
  | insiderCredit
  /-- 받은 돈을 가수금 계정에 계상하고 수입금액에는 넣지 않았다. -/
  | suspense
  /-- 내역이 밝혀지지 않은 자산·미결산계정으로 계상했다. -/
  | unexplainedAsset
  /-- 현물출자받은 재산을 높게 평가해 계상했다. -/
  | inKindContribution
  deriving Repr, DecidableEq

/-- 상대방이 얻은 모습(사실). -/
inductive Gain
  /-- 법인 자금을 횡령·유용했다. -/
  | misappropriated
  /-- 법인 수익을 개인적 용도에 썼거나 개인 계좌·손에 넣었다. -/
  | personalUse
  /-- 법인 자산을 대가 없이 취득했다. -/
  | freeAsset
  /-- 법인에 자산을 팔고 대금을 직접 받았다. -/
  | salePrice
  deriving Repr, DecidableEq

/-- 금액이 쓰인 곳(사실). -/
inductive FundUse
  /-- 법인의 사업에 썼다(사업용 자산 취득 등). -/
  | companyBusiness
  /-- 법인의 채무 변제에 썼다. -/
  | companyDebt
  deriving Repr, DecidableEq

/-- 과세관청이 한 소득처분의 종류. -/
inductive Kind
  | bonus | dividend | otherIncome | otherOutflow | retained
  deriving Repr, DecidableEq

/-- 소득세법상 기타소득(특수관계로 받는 경제적 이익)으로 주장된 것의 모습. -/
inductive Benefit
  /-- 자산을 무상·저가로 이용한 이익. -/
  | useOfAsset
  /-- 지급받은 금원 자체. -/
  | moneyItself
  deriving Repr, DecidableEq

/-- 매출누락액을 소득처분할 때 과세관청이 처분액으로 삼은 범위(사실). -/
inductive AmountBasis
  /-- 원료매입비 등 대응원가를 빼지 않은 매출누락액 전액. -/
  | gross
  /-- 대응원가를 뺀 나머지. -/
  | netOfCost
  deriving Repr, DecidableEq

/-- 납세자가 신고할 때 따른 것으로서 신뢰의 근거로 든 것(사실). -/
inductive Reliance
  /-- 신고서 서식의 작성요령(행정규칙)이나 법령의 규정 내용 자체. -/
  | formInstruction
  /-- 과세관청이 따로 한 회신·답변 등의 표시. 공적 견해 표명인지는 말하지 않는다. -/
  | statement
  deriving Repr, DecidableEq

structure World where
  position : Option Position := none
  /-- 해당 지위의 직무(경영)를 실제로 수행했는가. -/
  performed : Option Bool := none
  /-- 법원의 가처분으로 직무집행이 정지되었다. -/
  suspended : Option Bool := none
  booking : Option Booking := none
  gain : Option Gain := none
  fundUse : Option FundUse := none
  disposed : Option Kind := none
  /-- 추계조사결정으로 과세표준을 정했다. -/
  estimated : Option Bool := none
  /-- 소득처분 대상 사업연도. -/
  fiscalYear : Option Nat := none
  /-- 소득처분으로 의제한 소득을 과세했다(현실귀속을 이유로 한 것이 아니다). -/
  deemedByDisposition : Option Bool := none
  /-- 보전관리인에 의한 관리명령이 있었다. -/
  managementOrder : Option Bool := none
  /-- 익금산입액이 주식의 포괄적 교환에서 완전자회사 주식을 고가로 양수해 생겼다. -/
  shareExchange : Option Bool := none
  benefit : Option Benefit := none
  /-- 사외유출액을 회수해 수정신고하면서 익금에 산입했다. -/
  amendedWithRecovery : Option Bool := none
  /-- 추계: 수입금액에 소득표준율을 곱해 계산한 소득금액. -/
  rateIncome : Option Won := none
  /-- 상여로 처분한 금액. -/
  disposedAmount : Option Won := none
  /-- 추계: 그 법인이 대표자에게 지급한 급료(지급한 급료가 없으면 0). -/
  repSalary : Option Won := none
  /-- 추계: 대차대조표상 당기순이익(결손이면 0). -/
  netIncome : Option Won := none
  /-- 사외유출된 금액의 귀속자로 밝혀진 사람의 지위. 처분 대상자의 `position`과 다를 수 있다. -/
  attributee : Option Position := none
  /-- 매출누락액 상여처분에서 과세관청이 처분액으로 삼은 범위. -/
  amountBasis : Option AmountBasis := none
  /-- 법인 명의로 돈을 빌려(부금 수입 포함) 현금을 받았다. 그 차입이 유효한지는 말하지 않는다. -/
  borrowedInName : Option Bool := none
  /-- 그 수입의 원인행위가 법령이 정한 한도·절차를 어겼다. 사법상 무효인지는 말하지 않는다. -/
  causeBreached : Option Bool := none
  /-- 법인이 신고서(소득금액조정합계표)에서 스스로 한 처분의 종류. -/
  filedKind : Option Kind := none
  /-- 납세자가 신뢰의 근거로 든 것. -/
  reliance : Option Reliance := none
  -- 평가적 원시 술어. 판례 파일에서는 Assessments에만 쓴다.
  /-- 귀속이 분명하지 않다. -/
  unattributed : Prop := False
  /-- 사외유출이 아니라고 볼 특별한 사정이 증명되었다. -/
  retained : Prop := False
  /-- 가수금 채무가 반제를 예정하지 않은 명목만의 가공채무다. -/
  nominalDebt : Prop := False
  /-- 횡령한 경영자의 의사를 법인의 의사와 동일시하거나 경제적 이해가 사실상 일치한다. -/
  willIdentified : Prop := False
  /-- 직함과 달리 실질상 피용자의 지위에 있다. -/
  employeeInSubstance : Prop := False
  /-- 법인이 묵인·추인하거나 채권회수를 포기했다. -/
  waived : Prop := False
  /-- 대표자 간주 요건(지분 30% 이상 주주인 임원의 사실상 지배)을 갖추었다. -/
  stakeQualified : Prop := False
  /-- 괄호 요건을 갖춘 다른 임원이 있어 등기 대표이사 대신 그가 대표자가 된다. -/
  otherDeemedRep : Prop := False
  /-- 관리인이 공익적 수탁자의 지위에서 벗어났다. -/
  leftTrusteeRole : Prop := False
  /-- 현물출자에서 출자자에게 교환차익이 생겼다. -/
  exchangeGain : Prop := False
  /-- 명목상 채무가 있어도 사외유출을 인정할 다른 사정이 있다. -/
  otherOutflowShown : Prop := False
  /-- 정상시가보다 높은 가격이다. -/
  overpriced : Prop := False
  /-- 경정이 있을 것을 미리 알았다. -/
  foreknew : Prop := False
  /-- 소득세법 시행령상 특수관계에 있다. -/
  related : Prop := False
  /-- 익금에 산입한 금액이 사외에 유출되지 않았다. -/
  keptInside : Prop := False

def World.base : World := {}

/-! ## 사외유출 -/

/-- 처분 대상자가 법인 안 사람(대표자·임원·사용인·실제 경영자)이다. -/
def Insider (w : World) : Prop :=
  w.position = some .registeredRep ∨ w.position = some .actingRep ∨ w.position = some .receiver ∨
  w.position = some .officer ∨ (w.position = some .unregisteredManager ∧ w.performed = some true)

/-- 직무를 실제로 수행한 실질적 경영자. [법리] 2002두9254는 "대표이사 또는 실질적 경영자"의 유용과
법인의 피용자의 횡령을 나눈다. 그래서 `EmployeeRetention`(피용자 예외)은 이 사람에게 적용하지 않는다.
등기 대표이사는 직함이 있어도 실질상 피용자일 수 있어 여기에 들지 않는다. -/
def RealManager (w : World) : Prop :=
  w.position = some .unregisteredManager ∧ w.performed = some true

/-- [법리] 실질상 피용자의 횡령은 법인이 채권을 포기·묵인해야 사외유출이다 (employee_embezzlement). -/
def EmployeeRetention (w : World) : Prop :=
  w.gain = some .misappropriated ∧ w.employeeInSubstance ∧ ¬ w.waived ∧ ¬ RealManager w

/-- 장부 처리에서 사외유출을 끌어내는 갈래. [법리] "특별한 사정이 없는 한" 사외유출이고, 그 사정은 법인이
주장·증명한다(2000두3726). 그래서 `Outflowed`는 이 갈래에 `¬ w.retained`를 함께 요구한다. 사정의 유무를
판결이 말하지 않으면 유출도 유보도 정해지지 않는다. -/
def BookingOutflow (w : World) : Prop :=
  -- [법리] 장부에 기재하지 않은 매출·수익, 가공비용 (omitted_sales, omitted_borrowing, fake_expense, fake_input_vat)
  w.booking = some .omittedSales ∨ w.booking = some .omittedBorrowing ∨
  w.booking = some .fakeExpense ∨ w.booking = some .fakeInputVat ∨
  -- [법리] 반제할 가수금으로 계상한 매출누락액. 명목만의 가공채무면 다르다 (insider_credit)
  (w.booking = some .insiderCredit ∧ ¬ w.nominalDebt) ∨
  -- [법리] 내역 불명의 가공자산 (unexplained_asset)
  w.booking = some .unexplainedAsset ∨
  -- [법리] 현물출자 고평가는 교환차익이 있어야 (in_kind)
  (w.booking = some .inKindContribution ∧ w.exchangeGain) ∨
  -- [법리] 명목상 채무가 대응하는 가공비용은 다른 사정이 있어야 (matching_debt)
  (w.booking = some .fakeExpenseWithDebt ∧ w.otherOutflowShown)

/-- 시행령 제106조 제1항 제1호(구 시행령 제94조의2 제1항 제1호)의 '사외에 유출된 것이 분명한 경우'.
장부 처리 갈래는 `retained`, 횡령 갈래는 `EmployeeRetention`이 막는다. `RecoveryPremised`, `CompanyUse`는
본문에 걸지 않았다(`docs/cit67/rules_notes.md`). -/
def Outflowed (w : World) : Prop :=
  (BookingOutflow w ∧ ¬ w.retained) ∨
  -- [법리] 대표이사·실질 경영자의 유용은 지출 자체로 사외유출 (manager_misappropriation)
  (w.gain = some .misappropriated ∧ Insider w ∧ ¬ EmployeeRetention w) ∨
  -- [법리] 법인 안 사람이 개인적으로 쓰거나 대가 없이 취득한 것, 고가매입 대금을 받은 것
  (w.gain = some .personalUse ∧ Insider w) ∨ (w.gain = some .freeAsset ∧ Insider w) ∨
  (w.gain = some .salePrice ∧ w.overpriced)

/-- [법리] 가수금 채무가 명목만의 가공채무면 가수금 계상만으로 사외유출로 보지 않는다. -/
def NominalDebtRetention (w : World) : Prop :=
  w.booking = some .insiderCredit ∧ w.nominalDebt

/-- [법리] 경영자의 의사를 법인과 동일시할 수 없으면 유용 당시 회수를 전제하지 않았다고 볼 수 없다. -/
def RecoveryPremised (w : World) : Prop :=
  w.gain = some .misappropriated ∧ ¬ w.willIdentified

/-- [법리] 명목상 채무가 대응하는 가공비용은 다른 사정이 없으면 사외유출이 아니다 (matching_debt). -/
def DebtRetention (w : World) : Prop :=
  w.booking = some .fakeExpenseWithDebt ∧ ¬ w.otherOutflowShown

/-- [법리] 현물출자 고평가는 교환차익이 없으면 사외유출이 아니다 (in_kind). -/
def InKindRetention (w : World) : Prop :=
  w.booking = some .inKindContribution ∧ ¬ w.exchangeGain

/-! ## 대표자 -/

/-- 시행령 제106조 제1항 제1호 단서의 대표자(귀속 불분명·추계에서 귀속자로 보는 사람).
괄호의 '지분 30% 이상 임원' 경로는 구 시행령 제13195호(1991. 1. 1. 시행)부터다.
[법리] 법인등기부상 대표자가 아니고 괄호 요건도 못 갖추면 대표자가 아니다 (representative_strict).
담지 않은 것: 대표자가 2인 이상이면 '사실상의 대표자'로 한다는 부분(제10119호부터)과, 괄호 요건의
임원을 대표자로 '한다'는 문언이 등기 대표자를 배제하는지. `docs/cit67/rules_notes.md` 참조. -/
def Representative (w : World) : Prop :=
  w.position = some .registeredRep ∨ (w.position = some .unregisteredManager ∧ w.stakeQualified)

/-- 제106조 제1항 제1호 단서 괄호(구 제94조의2 제1항 제1호): 지분 요건을 갖춘 임원이 경영을 사실상 지배하면 그를 대표자로 한다.
등기 대표이사가 이 때문에 대표자에서 빠진다는 항변이다. `Representative`에는 넣지 않고, 이를 다툰 쟁점은 `¬ ReplacedRep`을 목표에 담는다. -/
def ReplacedRep (w : World) : Prop :=
  w.position = some .registeredRep ∧ w.otherDeemedRep

/-- [법리] 직무를 실제 수행하지 못했거나 직무집행이 정지된 사람은 대표자·임원으로 보지 않는다
(nominal_representative). -/
def Excluded (w : World) : Prop :=
  w.performed = some false ∨ w.suspended = some true

/-- 명목상 대표자인지를 다툰 쟁점: 대표자이면서 실제로 직무를 수행했다. -/
def ActiveRep (w : World) : Prop :=
  Representative w ∧ w.performed = some true

/-- [법리] 관리인은 대표자가 아니나, 공익적 수탁자의 지위를 벗어났으면 대표자와 달리 볼 이유가 없다
(receiver_exception). -/
def ReceiverRep (w : World) : Prop :=
  w.position = some .receiver ∧ w.leftTrusteeRole

/-! ## 처분과 과세의 적법 -/

/-- 처분 대상자가 얻은 것이 있다. -/
def Received (w : World) : Prop := w.gain ≠ none

/-- 소득처분(과 그에 따른 과세)의 본문 요건.
제106조 제2항(구 제94조의2 제2항): 추계 차액은 귀속을 묻지 않고 대표자 상여.
제106조 제1항 제1호: 사외유출된 것은 귀속자에 따라 상여(임원·사용인)·배당(주주)·기타소득(그 밖),
귀속 불분명이면 대표자 상여. 예외 `CompanyUse`는 아래. -/
def Chargeable (w : World) : Prop :=
  ((w.estimated = some true ∧ Representative w ∧ w.disposed = some .bonus) ∨
   (Outflowed w ∧
     ((w.disposed = some .bonus ∧ ((Insider w ∧ Received w) ∨ (w.unattributed ∧ Representative w))) ∨
      (w.disposed = some .dividend ∧ w.position = some .shareholder ∧ Received w) ∨
      (w.disposed = some .otherIncome ∧ w.position = some .outsider ∧ Received w))))

/-- 제106조 제1항 제1호 단서(구 제94조의2 제1항 제1호 단서)는 귀속이 불분명할 때만 대표자 귀속으로 본다.
[법리] 귀속자가 법인 밖의 제3자로 밝혀지면 상여로 처분할 수 없다 (third_party_attribution).
귀속자의 지위는 처분 대상자의 `position`이 아니라 `attributee`다. -/
def DeemingBarred (w : World) : Prop :=
  w.disposed = some .bonus ∧ w.attributee = some .outsider

/-- [법리] 법인의 사업·채무에 쓴 금액은 귀속자에게 과세하지 않는다 (company_use). `Chargeable`의 예외다. -/
def CompanyUse (w : World) : Prop := w.fundUse ≠ none


/-- [법리] 현실귀속 과세: 법인 안 사람이 법인 수익을 자기 개인 용도로 쓰거나 빼돌려 가진 것은 근로소득이다
(actual_attribution). 소득처분과 별개의 과세 근거다. 횡령은 `EmployeeRetention`이면 빠진다.
`CompanyUse`는 본문에 걸지 않았다. -/
def ActualChargeable (w : World) : Prop :=
  Insider w ∧ (w.gain = some .personalUse ∨ (w.gain = some .misappropriated ∧ ¬ EmployeeRetention w))

/-- [법리] 현실귀속 과세(배당): 출자자가 사외유출된 법인의 소득을 자신에게 귀속시켰으면 배당소득이다
(actual_dividend). 소득처분이 아니므로 `disposed`를 묻지 않는다. -/
def ActualDividend (w : World) : Prop :=
  w.position = some .shareholder ∧ Received w ∧ Outflowed w

/-- 헌법재판소 1995. 11. 30. 93헌바32 결정: 구 법 제32조 제5항(1994. 12. 22. 개정 전)에 근거한
의제소득 과세는 효력이 없다. [법리] (unconstitutional). 1995. 1. 1. 전에 개시한 사업연도
(법률 제4804호 부칙 제2조). -/
def Voided (w : World) : Prop :=
  w.deemedByDisposition = some true ∧ ∃ y, w.fiscalYear = some y ∧ y < 1995

/-- 제106조 제4항 단서(대통령령 제17033호로 신설, 제18174호로 삭제, 제18706호로 다시 신설): 회수해
수정신고해도 경정을 미리 알았으면 사내유보가 아니다. 제18706호부터는 세무조사 통지·착수 인지를 예로 든다. -/
def AmendmentRetentionBarred (w : World) : Prop :=
  w.amendedWithRecovery = some true ∧ w.foreknew

/-- 구 시행령 제93조 제2항 제1호, 제94조의2 제2항·제3항: 추계 소득처분 대상금액은
(수입금액 × 소득표준율 − 대표자 급료)인 과세표준에서 당기순이익(결손은 0)을 뺀 금액이다.
[법리] 특별손익은 가감하지 않는다 (estimate_amount). 급료가 소득금액을 넘는 경우는 다루지 않는다. -/
def EstimateAmountProper (w : World) : Prop :=
  w.estimated = some true ∧ ∃ r s n a, w.rateIncome = some r ∧ w.repSalary = some s ∧
    w.netIncome = some n ∧ w.disposedAmount = some a ∧ a + s + n = r

/-- [법리] 관리명령이 있은 뒤에는 주주에 대한 인정배당을 할 수 없다 (no_dividend_under_management). -/
def DividendAllowed (w : World) : Prop := w.managementOrder ≠ some true

/-- [법리] 주식의 포괄적 교환 고가양수분은 기타사외유출이어서 귀속자별 상여·배당·기타소득 처분을 할 수 없다
(share_exchange). -/
def PersonalDisposalAllowed (w : World) : Prop := w.shareExchange ≠ some true

/-- 구 소득세법 제25조 제1항 제12호(시행령 제49조 제4항, 제111조): 특수관계로 받는 경제적 이익.
시행령은 자산을 무상·저가로 이용한 이익으로 정한다. -/
def BenefitIncome (w : World) : Prop :=
  w.benefit = some .useOfAsset ∧ w.related

/-! ## 2027-01 규칙 추가 -/

/-- [법리] 매출누락액은 특별한 사정이 없으면 대응원가를 포함한 전액이 사외유출된 것으로 본다. 대응경비가 밝혀졌어도 같다
(82누471 상고이유 제1점, 83누381; gross_amount). 그래서 원가를 빼지 않고 전액을 처분한 것은 범위를 잘못 잡은 것이 아니다.
"특별한 사정"(`retained`)의 유무는 여기서 말하지 않는다. -/
def GrossAmountProper (w : World) : Prop :=
  w.booking = some .omittedSales ∧ w.amountBasis = some .gross

/-- 법인의 수익(익금)인 부외 차입 현금. [법리] 법인 명의로 빌려 들어온 현금은 부채를 수반해도 법인의 수익이고, 장부에
기장하지 않았으면 사외유출의 대상이 된다(89누152 2.(1); omitted_borrowing). -/
def BorrowedRevenue (w : World) : Prop :=
  w.borrowedInName = some true ∧ w.booking = some .omittedBorrowing

/-- 차입이 법령의 한도·절차를 어겼어도 그 현금은 법인의 수익이다.
[법리] 과세소득은 경제적으로 이득을 지배·관리·향수하면 족하고, 원인관계에 대한 법률적 평가가 적법·유효해야 하는 것은
아니다(81누136, 83누123; 사법상 무효인 계약의 수입에 관한 79누188; invalid_cause_income). -/
def RevenueDespiteBreach (w : World) : Prop :=
  BorrowedRevenue w ∧ w.causeBreached = some true

/-- 신고서에서 사외유출(배당·상여·기타소득·기타 사외유출)로 처분했다. -/
def FiledAsOutflow (w : World) : Prop := ∃ k, w.filedKind = some k ∧ k ≠ .retained

/-- 구 법 제22조의2(유보소득에 대한 법인세), 구 시행령 제70조 제1항 제4호: 유보소득에서 빼는 것은 구 시행령 제94조의2에 따라
배당·상여·기타소득·기타 사외유출로 처분된 금액이다. 같은 조 제1항 제1호는 사외유출이 분명한 때만, 제2호는 유출되지 않은 금액을
사내유보로 정한다. [법리] 신고서 작성요령은 행정규칙이어서, 그에 따라 기타 사외유출로 적었어도 유출되지 않은 금액은 뺄 수 없다
(2001두403 s10; form_instruction). 그 판결은 유출이 분명하지 않은 때에도 뺄 수 없다고 했으므로 이 술어는 필요조건만 말한다. 서지 않으면 뺄 수 없지만,
섰다고 해서 뺄 수 있다는 뜻은 아니다. 제1항 제3호가 유출 여부와 상관없이 기타 사외유출로 정한 각 목의 금액은 다루지 않는다. -/
def RetainedIncomeDeductible (w : World) : Prop := FiledAsOutflow w ∧ ¬ w.keptInside

/-- 신뢰의 근거가 과세관청의 개별 표시여서 공적 견해 표명인지를 따질 수 있다.
[법리] 법령의 규정 내용(88누8937)과 행정규칙 자체(2001두403 s13)는 공적 견해 표명이 아니다(rule_not_statement).
신의칙의 나머지 요건은 두지 않았으므로 이것이 서도 신의칙 위반이라는 뜻은 아니다. -/
def OfficialViewPossible (w : World) : Prop := w.reliance = some .statement

/-! ### 시험 -/

/-- 원가를 뺀 처분이거나 가공비용이면 서지 않는다. -/
example : ¬ GrossAmountProper { booking := some .omittedSales, amountBasis := some .netOfCost } ∧
    ¬ GrossAmountProper { booking := some .fakeExpense, amountBasis := some .gross } := by
  simp [GrossAmountProper]

/-- 법인 명의로 받은 현금이 아니거나 장부 누락이 아니면 서지 않고, 수익인지는 절차 위반에 기대지 않는다. -/
example : ¬ BorrowedRevenue { booking := some .omittedBorrowing } ∧ ¬ BorrowedRevenue { borrowedInName := some true } ∧
    (∀ (w : World) (b : Option Bool), BorrowedRevenue { w with causeBreached := b } ↔ BorrowedRevenue w) := by
  simp [BorrowedRevenue]

/-- 유출되지 않은 금액은 기타 사외유출로 신고했어도 빼지 않고, 유보로 신고한 금액도 빼지 않는다. -/
example : ¬ RetainedIncomeDeductible { filedKind := some .otherOutflow, keptInside := True } ∧
    ¬ RetainedIncomeDeductible { filedKind := some .retained } := by
  simp [RetainedIncomeDeductible, FiledAsOutflow]

end VJK.CIT.Disposition

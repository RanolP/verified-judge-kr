import VerifiedJudgeKr.Basic

/-!
# 매입세액 불공제 (구 부가가치세법 제17조)

대상 판결의 거래에 적용되는 구법 제17조 제2항(2013. 6. 30.까지)과 제3항, 구 시행령 제60조를 옮긴다.
조문 원문은 싣지 않는다. 버전표는 `docs/vat17/versions.md`, 설계 이유는 `docs/vat17/rules_notes.md`.

`World`는 한 매입 거래(결론이 같은 거래 묶음)다. 값 필드는 원자 사실만 담는다.
과세기간은 `연도 * 10 + 기` (예: 1995년 제1기 = 19951)로 적는다.
-/

namespace VJK.VAT.InputTax

/-- 세금계산서 기재가 실제와 어긋나는 항목. 법원이 무엇이 실제와 다른지 인정한 경우만 넣는다. -/
inductive Item
  | supplier        -- 공급자(명의)가 실제 공급자와 다름
  | amount          -- 공급가액이 실제와 다름
  | registrationNo  -- 공급받는 자의 등록번호가 실제 공급받는 자의 것이 아님(상호·성명만 다른 것은 넣지 않는다, 2016두62726)
  deriving DecidableEq, Repr

/-- 매입한 재화·용역이 쓰인 사업. -/
inductive Use
  | taxable
  | exempt          -- 면세 재화·용역을 공급하는 사업
  | nonTaxable      -- 부가가치세가 과세되지 않는 사업
  | common          -- 과세사업과 면세·비과세사업에 함께 쓰여 실지귀속을 구분할 수 없음
  deriving DecidableEq, Repr

/-- 토지에 관한 공사·지출의 종류(구 시행령 제60조 제6항 가·나목에 열거된 것). -/
inductive LandWork
  | formation        -- 토지의 취득·형질변경, 공장부지·택지의 조성
  | demolishForLand  -- 건축물이 있는 토지를 취득해 건축물을 철거하고 토지만 사용
  deriving DecidableEq, Repr

structure World where
  supplyYear : Option Nat        -- 공급시기가 속하는 연도
  supplyPeriod : Option Nat      -- 공급시기가 속하는 과세기간
  issuedPeriod : Option Nat      -- 세금계산서가 실제로 작성·교부된 때가 속하는 과세기간(소급 기재한 작성일자가 아니다)
  writtenPeriod : Option Nat      -- 세금계산서에 적힌 작성일자가 속하는 과세기간
  issuedAfterPeriod : Option Bool -- 공급시기의 과세기간이 지난 뒤에 실제로 작성·교부되었는가
  supplied : Option Bool         -- 세금계산서가 가리키는 재화·용역이 실제로 오갔는가
  invoiceReceived : Option Bool  -- 세금계산서를 (과세기간 안에) 교부받았는가
  differs : List Item
  byMistake : Option Bool        -- 다르게 적은 것이 착오였는가
  vatCharged : Option Bool       -- 지급액에 거래징수된 부가가치세가 있었는가
  deemedProof : Option Bool      -- 의제매입세액 공제 증명서류를 제출했는가
  beforeApplication : Option Bool -- 매입이 과세사업자 등록신청 전이었는가
  daysToApplication : Option Nat  -- 공급일부터 등록신청일까지의 일수
  exemptRegistrationOnly : Option Bool -- 매입이 '면세사업자'로 등록한 기간에 있었는가(과세사업자 등록을 신청했는데 관청이 면세 등록증을 잘못 내준 경우는 아니다, 2002두318)
  lawBefore : Option Nat          -- 적용 법률이 '법률 제N호로 개정되기 전의 것'이면 N
  issuedByNext10th : Option Bool  -- 공급일이 속하는 달의 다음 달 10일까지, 거래일자를 발행일자로 교부했는가
  usedFor : List Use
  landWork : List LandWork
  landValueRaised : Option Bool  -- 지출한 공사로 토지의 가격이 올랐는가
  spenderOwnsLand : Option Bool  -- 토지에 관한 지출을 한 사업자가 그 토지의 소유자인가
  directlyUses : Option Bool     -- 유지·관리·사용 지출의 대상 물건을 법인이 직접 사용하는가
  otherMainlyUses : Option Bool  -- 그 물건을 다른 사람이 주로 사용하는가
  landIsStock : Option Bool      -- 취득한 토지가 재고자산으로서 면세 공급할 것인가
  landAcquisitionCost : Option Bool -- 지출이 그 토지를 취득하면서 지출한 취득가액·부대비용인가
  zeroRatedSales : Option Bool   -- 매입한 것을 영세율 매출(수출 등)에 썼는가
  upstreamFraud : Option Bool    -- 앞 단계에 매출세액을 내지 않고 폐업한 부정거래가 있었는가
  -- 평가적 원시 술어(법원의 판단으로만 정해진다)
  confirmed : Prop        -- 그 밖의 기재사항 등으로 거래사실이 확인된다
  noFaultRecognized : Prop -- 명의위장 사실을 몰랐고 모른 데 과실이 없다는 특별한 사정이 인정된다
  knewOrGross : Prop      -- 앞 단계 부정거래를 알았거나 중대한 과실로 알지 못했다

def World.base : World :=
  { supplyYear := none, supplyPeriod := none, issuedPeriod := none, writtenPeriod := none, issuedAfterPeriod := none,
    supplied := none, invoiceReceived := none, differs := [], byMistake := none, vatCharged := none,
    deemedProof := none, beforeApplication := none, daysToApplication := none, exemptRegistrationOnly := none, lawBefore := none, issuedByNext10th := none, usedFor := [], landWork := [], landValueRaised := none, directlyUses := none, otherMainlyUses := none,
    landIsStock := none, landAcquisitionCost := none, spenderOwnsLand := none,
    zeroRatedSales := none, upstreamFraud := none,
    confirmed := False, noFaultRecognized := False, knewOrGross := False }

/-! ## 불공제 사유 -/

/-- [법리] 2002두5771 전원합의체: 실제 작성일이 속하는 과세기간이 거래시기의 과세기간과 다른 세금계산서의
매입세액은, 작성일자를 공급시기로 소급해 적고 거래사실이 확인되어도 공제하지 않는다. -/
def WrongPeriod (w : World) : Prop :=
  w.issuedAfterPeriod = some true ∨ (∃ s v, w.supplyPeriod = some s ∧ w.issuedPeriod = some v ∧ s ≠ v) ∨
    (∃ s v, w.supplyPeriod = some s ∧ w.writtenPeriod = some v ∧ s ≠ v)

/-- 실물거래 없는 세금계산서: 구법 제17조 제1항의 매입세액이 아니고 제2항의 '사실과 다른' 기재다. -/
def NoSupply (w : World) : Prop := w.supplied = some false

/-- 구법 제17조 제2항 제1호의2: 세금계산서를 교부받지 않음. -/
def NoInvoice (w : World) : Prop := w.invoiceReceived = some false

/-- [법리] 명의위장: 공급받는 자가 선의·무과실이라는 특별한 사정이 없으면 공제하지 않는다. 그 사정은 공제를
주장하는 자가 증명해야 하므로(2002두2277), 전제는 '그 사정이 인정되지 않는다'이다. -/
def FalseSupplier (w : World) : Prop := Item.supplier ∈ w.differs ∧ ¬ w.noFaultRecognized

/-- 구 시행령 제60조 제2항 제2호: 착오 기재이고 거래사실이 확인됨. -/
def MistakeExcused (w : World) : Prop := w.byMistake = some true ∧ w.confirmed ∧ w.issuedAfterPeriod ≠ some true

/-- 구법 제17조 제2항 제1호의2: 공급가액·공급받는 자의 등록번호가 사실과 다름. 같은 호 단서의 위임(구 시행령
제60조 제2항)에 따른 착오 기재 예외(`MistakeExcused`)는 사유에서 뺀다. 착오가 아니거나 거래사실이 확인되지 않는다는
전제가 없으면 이 사유는 서지 않는다. -/
def FalseItem (w : World) : Prop :=
  (Item.amount ∈ w.differs ∨ Item.registrationNo ∈ w.differs) ∧ ¬ MistakeExcused w

/-- 거래징수된 부가가치세가 없으면 매입세액이 없다(구법 제17조 제1항). -/
def NoVat (w : World) : Prop := w.vatCharged = some false

/-- 구법 제17조 제3항: 의제매입세액 증명서류를 제출하지 않음. -/
def NoDeemedProof (w : World) : Prop := w.deemedProof = some false

/-- 구법 제17조 제2항 제5호(등록 전 매입세액). 1999. 1. 1.부터 등록신청일부터 역산 20일 이내는 제외
(법률 제5585호, 구 시행령 제60조). [법리] 2002두5146: '면세사업자용' 등록만 있던 기간은 등록 전이다. -/
def PreRegistration (w : World) : Prop :=
  (w.beforeApplication = some true ∨ w.exemptRegistrationOnly = some true) ∧
    ((∃ n, w.lawBefore = some n ∧ n ≤ 5585) ∨ (∃ y, w.supplyYear = some y ∧ y < 1999) ∨
      (∃ d, w.daysToApplication = some d ∧ 20 < d))

/-- [법리] 2012두28056: 면세재화인 토지를 재고자산으로 취득하면서 지출한 취득가액·부대비용의 매입세액은
면세사업에 관련된 매입세액이다. -/
def StockLandCost (w : World) : Prop := w.landIsStock = some true ∧ w.landAcquisitionCost = some true

/-- 구법 제17조 제2항 제4호(면세사업 관련). 2012. 1. 1.부터 비과세사업 포함(법률 제11129호).
그 전의 비과세사업은 [법리] 2004두13288. 매입이 쓰인 사업이 모두 면세·비과세사업(실지귀속)일 때다.
과세사업에도 쓰였거나 공통(`common`)이면 이 사유가 아니다(안분 산식은 규칙에 없다). -/
def ExemptUse (w : World) : Prop :=
  (w.usedFor ≠ [] ∧ ∀ u ∈ w.usedFor, u = Use.exempt ∨ u = Use.nonTaxable) ∨ StockLandCost w

/-- 구법 제17조 제2항 제4호 후단(토지 관련 매입세액). 1994. 1. 1.부터(법률 제4663호).
`lawBefore = 5585`(1998. 12. 28. 개정 전의 법)는 판결이 그 버전의 제4호를 적용한 경우다.
[법리] 98두15290: 자본적 지출은 토지의 가치를 현실적으로 증가시키는 비용이다.
[법리] 2007두20744: 토지 소유자가 아닌 사업자의 지출은 특별한 사정이 없는 한 해당하지 않는다. -/
def LandCost (w : World) : Prop :=
  ((∃ y, w.supplyYear = some y ∧ 1994 ≤ y) ∨ w.lawBefore = some 5585) ∧
    (LandWork.formation ∈ w.landWork ∨ LandWork.demolishForLand ∈ w.landWork ∨ w.landValueRaised = some true)

/-- 구법 제17조 제2항 제2호(사업과 직접 관련이 없는 지출), 구 시행령 제60조 제3항이 따르는
구 법인세법 시행령 제50조 제1호: 법인이 직접 사용하지 아니하고 다른 사람이 주로 사용하는 물건의
유지비·관리비·사용료. -/
def OtherUsersExpense (w : World) : Prop := w.directlyUses = some false ∧ w.otherMainlyUses = some true

/-- [법리] 2009두13474 전원합의체: 앞 단계 부정거래를 알았거나 중대한 과실로 몰랐던 수출업자는
신의칙상 매입세액 공제·환급을 구할 수 없다. -/
def ChainBar (w : World) : Prop :=
  w.zeroRatedSales = some true ∧ w.upstreamFraud = some true ∧ w.knewOrGross

/-- 불공제 사유 가운데 하나가 있다. -/
def Barred (w : World) : Prop :=
  NoSupply w ∨ NoInvoice w ∨ WrongPeriod w ∨ FalseSupplier w ∨ FalseItem w ∨ NoVat w ∨ NoDeemedProof w ∨
    PreRegistration w ∨ ExemptUse w ∨ LandCost w ∨ OtherUsersExpense w ∨ ChainBar w

/-! ## 단서(불공제의 예외) -/

/-! 법 제17조 제2항 단서의 위임(구 시행령 제60조 제2항)에 따른 세 예외는 과세기간이 지난 뒤에 작성·교부한
세금계산서에는 적용되지 않는다. [법리] 2002두5771: 제2호도 실제 작성이 거래시기와 같은 과세기간일 때에 한한다.
제3호는 문언이 그 과세기간 안의 교부를 요구한다. 과세기간 뒤의 교부특례(`IssueSpecialExcused`)는 따로 둔다
(특례로 과세기간 뒤에 교부한 세금계산서의 다른 기재 착오는 이 조건 때문에 담지 못한다). -/

/-- 구 시행령 제60조 제2항 제3호: 공급시기 뒤에 교부받았으나 그 공급시기의 과세기간 안(2000. 1. 1.부터).
[법리] 2006두9900: 세금계산서의 기재사항으로 거래사실이 확인되어야 한다. -/
def LateIssueExcused (w : World) : Prop :=
  (∃ y, w.supplyYear = some y ∧ 2000 ≤ y) ∧ (∃ p, w.supplyPeriod = some p ∧ w.issuedPeriod = some p) ∧ w.confirmed ∧
    w.issuedAfterPeriod ≠ some true

/-- [법리] 작성일자가 공급시기와 달라도 실제 작성이 같은 과세기간이고 거래사실이 확인되면 공제한다(2002두5771). -/
def SamePeriodConfirmed (w : World) : Prop :=
  (∃ p, w.supplyPeriod = some p ∧ w.issuedPeriod = some p) ∧ w.confirmed ∧ w.issuedAfterPeriod ≠ some true

/-- [법리] 2007두20744: 토지 소유자가 아닌 사업자의 지출은 토지 관련 매입세액이 아니다. `LandCost`의 예외로 따로 둔다. -/
def NonOwnerLand (w : World) : Prop := w.spenderOwnsLand = some false ∧ w.landWork ≠ []

/-- 구 시행령 제54조 제3호(구법 제16조 제1항 단서의 교부특례): 증빙서류로 실제 거래가 확인되면 공급일이 속하는 달의
다음 달 10일까지 거래일자를 발행일자로 교부할 수 있다. [법리] 2008두5520: 과세기간이 지나 교부했어도 같다.
`WrongPeriod`와 함께 성립하면 법 제16조 제1항 단서에 따라 이 특례가 앞선다. -/
def IssueSpecialExcused (w : World) : Prop := w.issuedByNext10th = some true ∧ w.confirmed

/-- 구 시행령 제60조 제2항의 단서 예외 가운데 하나가 있다. 작성일자가 다툼인 쟁점에서 단서까지 배척한다.
대통령령 제23595호(2012. 2. 2. 시행, 그 뒤 최초 공급분부터)는 제3호·제5호에 제54조 제1항 발급분을 넣었다.
공급 연도만으로 가를 수 있는 2013년 이후 공급분에만 교부특례를 더한다(2012년 공급분은 `ledger_gaps.txt`). -/
def ProvisoExcused (w : World) : Prop :=
  MistakeExcused w ∨ LateIssueExcused w ∨ SamePeriodConfirmed w ∨
    ((∃ y, w.supplyYear = some y ∧ 2013 ≤ y) ∧ IssueSpecialExcused w)

/-- [법리] 명의위장 사실을 몰랐고 모른 데 과실이 없다는 특별한 사정이 인정되면 공제한다(2002두2277 등). -/
def GoodFaithSupplier (w : World) : Prop := Item.supplier ∈ w.differs ∧ w.noFaultRecognized

def Excused (w : World) : Prop :=
  IssueSpecialExcused w ∨
  MistakeExcused w ∨ LateIssueExcused w ∨ SamePeriodConfirmed w ∨ NonOwnerLand w ∨ GoodFaithSupplier w

end VJK.VAT.InputTax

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

/-- 사업장. 같은 사업자에게 사업장이 둘일 때만 쓴다. -/
inductive Office
  | main            -- 본점 또는 기존 사업장
  | second          -- 지점 또는 신규 사업장
  deriving DecidableEq, Repr

/-- 어떤 사람의 이름으로 냈는가. -/
inductive PaidName
  | own             -- 공제를 구하는 사업자 자신의 명의
  | other           -- 다른 사람의 명의
  deriving DecidableEq, Repr

/-- 지출의 목적(오로지 그 목적으로 지출했다고 인정된 경우만). -/
inductive SpendPurpose
  | entertainClients  -- 오로지 거래처의 접대
  | otherPurpose
  deriving DecidableEq, Repr

/-- 비출자 공동사업자 사이의 관계(사실). 구 법인세법 시행령 제87조 제1항의 호 가운데 제7호만 옮겼다. -/
inductive JointTie
  | groupAffiliate  -- 같은 기업집단에 속한 계열회사
  | unrelated
  deriving DecidableEq, Repr

/-- 공동경비 분담금액의 계산 방법. 앞은 분담 대상이 된 지출, 뒤는 매출액의 사업연도. -/
inductive JointShare
  | taxablePrior    -- 부가가치세 과세대상 지출 × 직전 사업연도 매출액 비율
  | allPrior        -- 내부비용·면세 지출까지 넣은 전체 공동경비 × 직전 사업연도 매출액 비율
  | taxableCurrent  -- 부가가치세 과세대상 지출 × 해당 사업연도 매출액 비율
  deriving DecidableEq, Repr

/-- 공통매입세액의 안분기준(구 시행령 제61조 제1항, 제4항 각 호). -/
inductive ApportionBase
  | supply          -- 제1항: 총공급가액 가운데 면세공급가액
  | purchases       -- 제4항 제1호: 공통매입가액을 뺀 총매입가액 가운데 면세사업 관련 매입가액
  | expectedSupply  -- 제4항 제2호: 총예정공급가액 가운데 면세사업 관련 예정공급가액
  | expectedArea    -- 제4항 제3호: 총예정사용면적 가운데 면세사업 관련 예정사용면적
  deriving DecidableEq, Repr

/-- 사업에서 얻는 수입의 내용(사실). -/
inductive Revenue
  | admission       -- 시설에 들어가거나 시설을 이용하는 대가
  | gamblingNet     -- 사업자와 도박을 한 고객이 건 돈에서 고객이 받아간 돈을 뺀 것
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
  -- 2027-01에 더한 필드. 모르면 none(평가는 False)이다.
  noMovement : Option Bool := none     -- 재화의 이동이 필요하지 않은가(권리 등)
  usablePeriod : Option Nat := none    -- 공급받은 자가 그 재화를 넘겨받아 실제로 쓰기 시작한 때가 속하는 과세기간
  specialTiming : Option Bool := none  -- 할부·조건부·기한부 판매, 완성도기준·중간지급조건부 등 구 시행령 제21조가 공급시기를 따로 정한 거래인가
  numberOffice : Option Office := none -- 세금계산서에 적힌 등록번호가 어느 사업장의 것인가(번호가 사업장마다 따로 있을 때만 적는다)
  importContractBy : Option Office := none -- 수입재화의 구매계약을 맺은 사업장
  importPriceBy : Option Office := none    -- 수입재화의 대금을 지급한 사업장
  importSoldBy : Option Office := none     -- 수입재화를 직접 사용·소비·판매한 사업장
  rentalSite : Option Office := none   -- 매입이 관련된 임대용 부동산이 있는 사업장
  sameProprietor : Option Bool := none -- 두 사업장의 사업자가 같은가(단독 사업장과 공동 사업장이면 다르다)
  spentFor : Option SpendPurpose := none
  jointTie : Option JointTie := none
  jointByEquity : Option Bool := none  -- 출자에 의하여 특정 사업을 공동으로 영위하는가(구 법인세법 시행령 제48조 제1항 제1호)
  excessOver : Option JointShare := none -- 이 매입이, 어느 방법으로 계산한 분담금액을 넘어 지출한 부분인가
  citDecreeBefore : Option Nat := none -- 적용한 법인세법 시행령이 '대통령령 제N호로 개정되기 전의 것'이면 N
  vatDecreeBefore : Option Nat := none -- 적용한 부가가치세법 시행령이 '대통령령 제N호로 개정되기 전의 것'이면 N
  imported : Option Bool := none       -- 수입재화인가
  importVatPaidIn : Option PaidName := none -- 수입 때 부가가치세를 누구의 명의로 냈는가
  lastImportPeriod : Option Nat := none     -- 수입신고가 수리된 때가 속하는 과세기간(여럿이면 가장 늦은 것)
  ownCreditPeriod : Option Nat := none      -- 다른 사람 명의의 납부액이 그 사업자의 납부세액으로 처리된 때가 속하는 과세기간
  earlierInvoiceStands : Option Bool := none -- 같은 거래에 먼저 교부된 세금계산서를 취소하거나 고치지 않고 그대로 두었는가
  afterDisallowance : Option Bool := none    -- 먼저 교부된 세금계산서의 매입세액이 불공제 처분(경정)된 뒤에 교부되었는가
  otherAmendReason : Option Bool := none     -- 공급가액의 증감, 환입, 계약의 해제, 내국신용장 개설 등 착오·정정이 아닌 수정사유가 생겨 교부한 것인가
  runsTaxable : Option Bool := none    -- 과세사업을 하는가
  runsExempt : Option Bool := none     -- 면세사업을 하는가
  bothSupplied : Option Bool := none   -- 그 과세기간에 과세사업과 면세사업의 공급가액이 모두 있는가(어느 한쪽이라도 없으면 some false)
  buildingAreaSplit : Option Bool := none -- 건물을 신축·취득해 과세·면세사업에 제공할 예정면적을 구분할 수 있는가
  separatePurchases : Option Bool := none -- 공통매입가액을 뺀 매입가액이 있는가
  appliedBase : Option ApportionBase := none -- (과세관청이나 원심이) 실제로 적용한 안분기준
  servesUnitOnly : Option Bool := none -- 그 매입이 사업 가운데 구분되는 한 사업단위(사업장)를 유지·운영하는 데만 쓰였는가
  unitExemptUnder5 : Option Bool := none -- 그 매입이 쓰인 범위(한 사업단위에만 쓰였으면 그 단위, 아니면 사업 전체)의 총공급가액 가운데 면세공급가액이 100분의 5 미만인가
  revenues : List Revenue := []
  numberInOtherName : Option Bool := none -- 세금계산서의 등록번호가, 그 사업장에 대하여 다른 사람의 이름으로 한 사업자등록의 번호인가
  vatFiledUnderIt : Option Bool := none   -- 실제 사업자가 그 등록에 따라 부가가치세를 신고·납부했는가
  byAuction : Option Bool := none -- 법원 경매로 낙찰받은 것인가
  appraisalIncludesVat : Option Bool := none -- 최저경매가격의 기준이 된 감정평가에 부가가치세가 고려되었는가
  apportionUnfit : Option Bool := none -- 정해진 안분기준에 따르는 것이 현저하게 불합리하다고 볼 특별한 사정이 인정되었는가
  -- 평가적 원시 술어
  indivisible : Prop := False  -- 두 사업에 공통으로 사용되어 실지 귀속을 구분할 수 없다
  ownAccount : Prop := False   -- 다른 사람 이름으로 등록한 그 사업장을 온전히 자신의 계산과 책임으로 운영했다

def World.base : World :=
  { supplyYear := none, supplyPeriod := none, issuedPeriod := none, writtenPeriod := none, issuedAfterPeriod := none,
    supplied := none, invoiceReceived := none, differs := [], byMistake := none, vatCharged := none,
    deemedProof := none, beforeApplication := none, daysToApplication := none, exemptRegistrationOnly := none, lawBefore := none, issuedByNext10th := none, usedFor := [], landWork := [], landValueRaised := none, directlyUses := none, otherMainlyUses := none,
    landIsStock := none, landAcquisitionCost := none, spenderOwnsLand := none,
    zeroRatedSales := none, upstreamFraud := none,
    confirmed := False, noFaultRecognized := False, knewOrGross := False }

/-! ## 불공제 사유 -/

/-- 공급시기가 과세기간 `p`에 속한다. 법원이 공급시기를 사실로 적었거나, [법리 usable_period] 재화의 이동이 필요하지 않아
이용가능하게 되는 때(실지로 사용할 수 있게 되는 때, 88누1745·2006두9900)가 공급시기인 경우다(구법 제9조 제1항 제2호).
구 시행령 제21조가 시기를 따로 정한 거래는 뺀다. 공급 전에 폐업하면 폐업일이 공급시기라는 같은 조 제1항 단서는 옮기지 않았다. -/
def SupplyIn (w : World) (p : Nat) : Prop :=
  w.supplyPeriod = some p ∨ (w.noMovement = some true ∧ w.specialTiming ≠ some true ∧ w.usablePeriod = some p)

/-- [법리 wrong_period] 2002두5771 전원합의체: 실제 작성일이 속하는 과세기간이 거래시기의 과세기간보다 뒤인 세금계산서의
매입세액은, 작성일자를 공급시기로 소급해 적고 거래사실이 확인되어도 공제하지 않는다. 적힌 작성일자가 아니라 실제
작성·교부한 때로 가린다. 공급시기가 오기 전에 미리 교부한 경우는 교부한 때를 공급시기로 보므로(구법 제9조 제3항) 넣지 않는다. -/
def WrongPeriod (w : World) : Prop :=
  w.issuedAfterPeriod = some true ∨ (∃ s v, SupplyIn w s ∧ w.issuedPeriod = some v ∧ s < v)

/-- 실물거래 없는(가공) 세금계산서: 구법 제17조 제1항의 매입세액(재화·용역의 공급에 대한 세액)이 아니고 제2항의 '사실과 다른' 기재다. -/
def NoSupply (w : World) : Prop := w.supplied = some false

/-- 구법 제17조 제2항 제1호의2: 세금계산서를 교부받지 않음. 공급시기 뒤라도 그 과세기간 안에 교부받았으면 공제하므로
(같은 호 단서, 구 시행령 제60조 제2항 제3호) 필드는 과세기간 안에 교부받았는지를 적는다. -/
def NoInvoice (w : World) : Prop := w.invoiceReceived = some false

/-- [법리 good_faith_supplier] 명의위장: 공급받는 자가 선의·무과실이라는 특별한 사정이 없으면 공제하지 않는다. 그 사정은 공제를
주장하는 자가 증명해야 하므로(2002두2277), 전제는 '그 사정이 인정되지 않는다'이다. -/
def FalseSupplier (w : World) : Prop := Item.supplier ∈ w.differs ∧ ¬ w.noFaultRecognized

/-- 구 시행령 제60조 제2항 제2호: 착오 기재이고 거래사실이 확인됨. -/
def MistakeExcused (w : World) : Prop := w.byMistake = some true ∧ w.confirmed ∧ w.issuedAfterPeriod ≠ some true

/-- 구법 제17조 제2항 제1호의2: 공급가액·공급받는 자의 등록번호가 사실과 다름. 같은 호 단서의 위임(구 시행령
제60조 제2항)에 따른 착오 기재 예외(`MistakeExcused`)는 사유에서 뺀다. 착오가 아니거나 거래사실이 확인되지 않는다는
전제가 없으면 이 사유는 서지 않는다. -/
def FalseItem (w : World) : Prop :=
  (Item.amount ∈ w.differs ∨ Item.registrationNo ∈ w.differs) ∧ ¬ MistakeExcused w

/-- [법리 auction_vat] 95누9136, 2002두1328 s7: 최저경매가격은 감정평가액을 참작해 정하므로 낙찰대금에 부가가치세가 들어
있는지는 평가서의 내용으로 안다. 평가액에 부가가치세가 고려되지 않았으면 낙찰대금에도 들어 있지 않다. -/
def AuctionNoVat (w : World) : Prop := w.byAuction = some true ∧ w.appraisalIncludesVat = some false

/-- 거래징수된 부가가치세가 없으면 매입세액이 없다(구법 제17조 제1항). 경매이면 `AuctionNoVat`으로도 정해진다. -/
def NoVat (w : World) : Prop := w.vatCharged = some false ∨ AuctionNoVat w

/-- 구법 제17조 제3항: 의제매입세액 증명서류를 제출하지 않음. -/
def NoDeemedProof (w : World) : Prop := w.deemedProof = some false

/-- 구법 제17조 제2항 제5호(등록 전 매입세액). 1999. 1. 1.부터 등록신청일부터 역산 20일 이내는 제외
(법률 제5585호, 구 시행령 제60조). [법리 exempt_registration] 2002두5146: '면세사업자용' 등록만 있던 기간은 등록 전이다. -/
def PreRegistration (w : World) : Prop :=
  (w.beforeApplication = some true ∨ w.exemptRegistrationOnly = some true) ∧
    ((∃ n, w.lawBefore = some n ∧ n ≤ 5585) ∨ (∃ y, w.supplyYear = some y ∧ y < 1999) ∨
      (∃ d, w.daysToApplication = some d ∧ 20 < d))

/-- [법리 stock_land] 2012두28056, 2012두22447: 면세재화인 토지를 재고자산으로 취득하면서 지출한 취득가액·부대비용의 매입세액은
면세사업에 관련된 매입세액이다. -/
def StockLandCost (w : World) : Prop := w.landIsStock = some true ∧ w.landAcquisitionCost = some true

/-- 구법 제17조 제2항 제4호(면세사업 관련). 2012. 1. 1.부터 비과세사업 포함(법률 제11129호).
그 전의 비과세사업은 [법리] 2004두13288. 매입이 쓰인 사업이 모두 면세·비과세사업(실지귀속)일 때다.
과세사업에도 쓰였거나 공통(`common`)이면 이 사유가 아니다(안분 산식은 규칙에 없다). -/
def ExemptUse (w : World) : Prop :=
  (w.usedFor ≠ [] ∧ ∀ u ∈ w.usedFor, u = Use.exempt ∨ u = Use.nonTaxable) ∨ StockLandCost w

/-- 구법 제17조 제2항 제4호 후단(토지 관련 매입세액). 1994. 1. 1.부터(법률 제4663호).
`lawBefore = 5585`(1998. 12. 28. 개정 전의 법)는 판결이 그 버전의 제4호를 적용한 경우다.
[법리 land_value] 98두15290: 자본적 지출은 토지의 가치를 현실적으로 증가시키는 비용이다.
[법리] 2007두20744: 토지 소유자가 아닌 사업자의 지출은 특별한 사정이 없는 한 해당하지 않는다. 그래서 소유자가 아니면 서지 않는다. -/
def LandCost (w : World) : Prop :=
  ((∃ y, w.supplyYear = some y ∧ 1994 ≤ y) ∨ w.lawBefore = some 5585) ∧ w.spenderOwnsLand ≠ some false ∧
    (LandWork.formation ∈ w.landWork ∨ LandWork.demolishForLand ∈ w.landWork ∨ w.landValueRaised = some true)

/-- 구법 제17조 제2항 제2호(사업과 직접 관련이 없는 지출에 대한 매입세액), 구 시행령 제60조 제3항이 따르는
구 법인세법 시행령 제50조 제1호: 법인이 직접 사용하지 아니하고 다른 사람이 주로 사용하는 물건의
유지비·관리비·사용료. -/
def OtherUsersExpense (w : World) : Prop := w.directlyUses = some false ∧ w.otherMainlyUses = some true

/-- [법리 chain_bar] 2009두13474 전원합의체: 앞 단계 부정거래를 알았거나 중대한 과실로 몰랐던 수출업자는
신의칙상 매입세액 공제·환급을 구할 수 없다. [법리 chain_bar_scope] 2009두22317 s16, 2010두7758 s25: 이 제한은 영세율 적용으로
공제·환급받는 경우에만 적용되고 국내의 과세거래에 관련된 매입세액에는 적용되지 않는다(`zeroRatedSales`). -/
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
[법리 late_confirmed] 2006두9900: 세금계산서의 기재사항으로 거래사실이 확인되어야 한다(조문의 문언에는 없는 요건이라 조문보다 좁다). -/
def LateIssueExcused (w : World) : Prop :=
  (∃ y, w.supplyYear = some y ∧ 2000 ≤ y) ∧ (∃ p, SupplyIn w p ∧ w.issuedPeriod = some p) ∧ w.confirmed ∧
    w.issuedAfterPeriod ≠ some true

/-- [법리 same_period] 작성일자가 공급시기와 달라도 실제 작성이 같은 과세기간이고 거래사실이 확인되면 공제한다(2002두5771). -/
def SamePeriodConfirmed (w : World) : Prop :=
  (∃ p, SupplyIn w p ∧ w.issuedPeriod = some p) ∧ w.confirmed ∧ w.issuedAfterPeriod ≠ some true

/-- [법리] 2007두20744: 토지 소유자가 아닌 사업자의 지출은 토지 관련 매입세액이 아니다. `LandCost`의 예외로 따로 둔다. -/
def NonOwnerLand (w : World) : Prop := w.spenderOwnsLand = some false ∧ w.landWork ≠ []

/-- 구 시행령 제54조 제3호(구법 제16조 제1항 단서의 교부특례): 증빙서류로 실제 거래가 확인되면 공급일이 속하는 달의
다음 달 10일까지 거래일자를 발행일자로 교부할 수 있다. [법리 issue_special] 2008두5520: 과세기간이 지나 교부했어도 같다.
`WrongPeriod`와 함께 성립하면 법 제16조 제1항 단서에 따라 이 특례가 앞선다. -/
def IssueSpecialExcused (w : World) : Prop := w.issuedByNext10th = some true ∧ w.confirmed

/-- 작성일자가 다툼인 쟁점에서 `WrongPeriod`를 깨는 예외 가운데 하나가 있다: 구 시행령 제60조 제2항의 단서 예외와 교부특례.
교부특례는 대통령령 제23595호(2012. 2. 2. 시행)부터 단서의 제3호·제5호에 들어갔고, 그 전 공급분에도 법 제16조 제1항 단서에
따른 교부라서 사실과 다른 세금계산서가 아니다(2008두5520). 그래서 시기를 가리지 않고 넣는다. -/
def ProvisoExcused (w : World) : Prop :=
  MistakeExcused w ∨ LateIssueExcused w ∨ SamePeriodConfirmed w ∨ IssueSpecialExcused w

/-- [법리 good_faith_supplier] 명의위장 사실을 몰랐고 모른 데 과실이 없다는 특별한 사정이 인정되면 공제한다(2002두2277 등). -/
def GoodFaithSupplier (w : World) : Prop := Item.supplier ∈ w.differs ∧ w.noFaultRecognized

def Excused (w : World) : Prop :=
  IssueSpecialExcused w ∨
  MistakeExcused w ∨ LateIssueExcused w ∨ SamePeriodConfirmed w ∨ NonOwnerLand w ∨ GoodFaithSupplier w

/-! ## 2027-01에 더한 규칙

`Barred`·`Excused`의 뜻은 바꾸지 않고 따로 둔다. 각 규칙은 다툰 점 하나만 정한다. -/

/-- [법리 usable_period] 재화의 이동이 필요하지 않으면 이용가능하게 되는 때가 공급시기다(구법 제9조 제1항 제2호. 1993년~2010년
판의 문언이 같음을 확인했다). 넘겨받아 실제로 쓰기 시작했으면 이용가능하게 된 것이다.
실제 작성·교부의 과세기간이 그보다 늦으면 공제하지 않는다([법리 wrong_period] 2002두5771 전원합의체, 90누9933). 다음 달 10일까지의
교부특례(2008두5520)는 뺀다. 공급시기 전에 미리 교부한 경우는 제9조 제3항이 따로 정하므로 넣지 않는다. 할부·조건부·중간지급조건부 등 구 시행령 제21조 제1항이 공급시기를 따로 정한
거래(제9조 제4항)는 뺀다. -/
def WrongUsablePeriod (w : World) : Prop :=
  w.noMovement = some true ∧ w.specialTiming ≠ some true ∧ w.issuedByNext10th ≠ some true ∧
    ∃ s v, w.usablePeriod = some s ∧ w.issuedPeriod = some v ∧ s < v

/-- [법리 import_office] 2013두11796 s11: 수입세금계산서를 받을 '수입자'는 수입의 효과가 실질적으로 귀속되는 자이고, 재화를 직접
사용·소비·판매할 사업장이 아니라 형식상 수입신고 명의인일 뿐인 다른 사업장의 등록번호를 적은 것은 사실과 다른 기재다.
'형식상 명의인일 뿐'은 구매계약, 대금 지급, 사용·판매를 모두 다른 사업장이 한 경우로만 옮겼다. 셋이 갈리면
제반 사정을 종합해야 하므로(2005두1497, 2007두4896) 서지 않는다. 사업자단위과세사업자는 번호가 하나라서 해당하지 않는다.
착오 기재 예외(`MistakeExcused`)는 뺀다. -/
def WrongImportOffice (w : World) : Prop :=
  w.imported = some true ∧ ¬ MistakeExcused w ∧ ∃ a b, w.importContractBy = some a ∧ w.importPriceBy = some a ∧
    w.importSoldBy = some a ∧ w.numberOffice = some b ∧ a ≠ b

/-- 부가가치세는 사업장마다 신고·납부하고 등록하며(구법 제4조 제1항, 제5조 제1항), 부동산임대업의 사업장은 그 부동산의
등기부상 소재지다(구 시행령 제4조 제1항 제4호. 같은 호 단서의 공공기관 등은 다르다).
[법리 rental_office] 2005두14608 s7·s8: 공제할 매입세액은 같은 사업장 안의 사업을 위한 것이어야 하므로, 새 임대용 부동산에 관한 매입에
다른 사업장의 등록번호를 적으면 사실과 다르다. 사업자가 같으면 기존 사업장에서 공제해 준다는 국세청 예규
(부가 46015-1722)가 있어, 두 사업장의 사업자가 다르다는 사실을 요구한다. 착오 기재 예외는 뺀다. -/
def WrongRentalOffice (w : World) : Prop :=
  w.sameProprietor = some false ∧ ¬ MistakeExcused w ∧
    ∃ a b, w.rentalSite = some a ∧ w.numberOffice = some b ∧ a ≠ b

/-- 구법 제17조 제2항 제3호의2(접대비 관련 매입세액. 1980. 12. 13. 법률 제3273호로 신설되어 1981년 공급분부터만 쓴다), 구 시행령 제60조 제5항, 구 법인세법 제25조 제5항(명목 여하에
불구하고). [법리 entertainment] 2013두14887 s11·s12: 오로지 접대를 목적으로 취득했으면 자산으로 분류해 장부에 올렸어도 같다. -/
def EntertainmentCost (w : World) : Prop :=
  (∃ y, w.supplyYear = some y ∧ 1981 ≤ y) ∧ w.spentFor = some .entertainClients

/-- 구법 제17조 제2항 제2호, 구 시행령 제60조 제3항이 따르는 구 법인세법 시행령 제48조 제1항 제2호 가목: 특수관계(제87조 제1항,
여기서는 제7호)에 있는 비출자 공동사업자는 직전 사업연도 매출액 비율에 의한 분담금액을 넘는 지출을 공제하지 못한다.
2010. 2. 18. 대통령령 제22035호부터는 해당 사업연도를 고를 수 있으므로 그 전의 영에만 쓴다(1998. 12. 31. 제15970호의
뒤. 2003년·2009년 판을 확인했다).
[법리 joint_cost_taxable] 2016두57175 s16·s17: 매입세액에 준용할 때 분담의 기준이 되는 공동경비는 부가가치세 과세대상 지출에 한정된다.
공동행사비·공동구매비 등의 단서와, 2007. 2. 28.~2008. 2. 21. 공동광고선전비를 따로 정한 제3호는 옮기지 않았다. -/
def JointCostExcess (w : World) : Prop :=
  w.jointTie = some .groupAffiliate ∧ w.jointByEquity = some false ∧
    (∃ n, w.citDecreeBefore = some n ∧ 15970 < n ∧ n ≤ 22035) ∧ w.excessOver = some .taxablePrior

/-- [법리 import_vat_date] 2016두39849 s15·s19: 수입재화의 공급시기는 수입신고수리일이고, 수입세금계산서의 '납부 연월일'은 납세의무자가
자신의 명의로 부가가치세를 낸 날이다. 그 날이 수입신고수리일과 같은 과세기간에 있지 않으면 사실과 다른 세금계산서다.
다른 사람 명의의 납부는, 뒤에 기납부세액으로 처리되었어도 당초부터 낸 것이 되지 않는다. "특별한 사정이 없는 한"이다.
납세의무자를 착오로 잘못 신고해 발급된 수정수입세금계산서(s18)는 다르므로 착오 기재 예외를 뺀다. -/
def ImportVatMismatch (w : World) : Prop :=
  w.imported = some true ∧ ¬ MistakeExcused w ∧ w.importVatPaidIn = some .other ∧
    ∃ p q, w.lastImportPeriod = some p ∧ w.ownCreditPeriod = some q ∧ p < q

/-- [법리 duplicate_invoice] 2002두1717 s7·s8: 같은 거래에는 세금계산서 하나만 교부할 수 있고, 다시 교부한 것은 수정세금계산서의 요건을 갖추지
않으면 효력이 없다. 그 요건은 구 시행령 제59조(1994. 12. 31. 대통령령 제14471호부터): 과세표준과 세액을 경정해 통지하기 전의
교부. 공급가액이 늘거나 준 경우(단서)와 2007. 2. 28. 대통령령 제19892호부터의 환입·해제·내국신용장 등은 경정 뒤에도 교부할 수 있어 뺀다. -/
def DuplicateInvoice (w : World) : Prop :=
  w.earlierInvoiceStands = some true ∧ w.afterDisallowance = some true ∧ w.otherAmendReason ≠ some true

/-- 구 시행령 제61조가 정하는 안분기준. 두 사업의 공급가액이 모두 있으면 제1항, 어느 하나라도 없으면 제4항 각 호의 순서다.
건물의 예정면적을 구분할 수 있으면 제3호가 앞선다(제4항 단서, 1995. 12. 30. 개정). 제2호·제3호로 내려가는 경우는 사실이
분명할 때만 답한다. -/
def lawfulBase (w : World) : Option ApportionBase :=
  match w.bothSupplied with
  | some true => some .supply
  | some false =>
    match w.buildingAreaSplit, w.separatePurchases with
    | some true, _ => some .expectedArea
    | _, some true => some .purchases
    | _, _ => none
  | none => none

/-- 구 시행령 제61조 제3항 제1호: 면세공급가액이 총공급가액의 100분의 5 미만이면 공통매입세액을 전액 공제한다.
2010. 2. 18. 대통령령 제22043호가 공통매입세액 500만 원 이상을 뺐으므로 그 전의 영에만 쓴다.
[법리 unit_ratio] 82누170: 어느 과세사업과 면세사업에만 관련된 공통매입세액으로 나눌 수 있으면 그 사업단위만의 비율로 계산한다. -/
def SmallExemptShare (w : World) : Prop :=
  w.runsTaxable = some true ∧ w.runsExempt = some true ∧ w.indivisible ∧ w.servesUnitOnly = some true ∧
    w.unitExemptUnder5 = some true ∧ ∃ n, w.vatDecreeBefore = some n ∧ n ≤ 22043

/-- 과세사업과 면세사업을 겸영하고 공통매입세액의 실지 귀속을 구분할 수 없어 구 시행령 제61조로 안분하며, 적용한 안분기준이
그 조항의 것과 같다. 면세사업의 몫은 공제하지 않는다. [법리 apportion_decree] 이 조항은 예시가 아니라 법규명령이라 현저히 불합리한
특별한 사정(`apportionUnfit`)이 없으면 다른 방법으로 안분하지 못한다(2010두4810, 2007두18017, 95누13319).
면세 비율이 100분의 5 미만인 경우(제3항 제1호, `SmallExemptShare`)는 뺀다. 제3항 제2호(소액)·제3호와 제5항의 특례는 옮기지 않았다.
여기서는 기준만 정한다. -/
def ApportionedBy (w : World) : Prop :=
  w.runsTaxable = some true ∧ w.runsExempt = some true ∧ w.indivisible ∧ w.unitExemptUnder5 ≠ some true ∧
    w.apportionUnfit ≠ some true ∧ ∃ b, lawfulBase w = some b ∧ w.appliedBase = some b

/-- 부가가치세 과세대상인 수입인가. 시설을 이용하게 한 대가는 용역 공급의 대가다(구법 제1조·제7조).
[법리 gambling_nontaxable] 2016도19704(2004두13288): 도박은 부가가치를 창출하는 것이 아니어서 고객이 도박에 건 판돈은 과세대상이 아니다.
사업자가 도박에 참여할 기회를 주고 받는 대가는 다르다(같은 판결). 그것은 `gamblingNet`이 아니다. -/
def TaxedRevenue : Revenue → Bool
  | .admission => true
  | .gamblingNet => false

/-- 과세대상인 수입과 아닌 수입이 함께 있는 사업에 공통으로 쓰인 매입세액: 구 시행령 제61조를 준용해 안분하고 비과세사업의 몫은
공제하지 않는다. [법리 nontaxable_apportion] 2013두19875 s11(2009두16268), 2015두45731, 2004두13288 s9. 안분기준은 정하지 않고, 비과세 몫이 작을 때 제3항을
준용하는지도 말하지 않는다. -/
def MixedNonTaxable (w : World) : Prop :=
  w.indivisible ∧ (∃ r ∈ w.revenues, TaxedRevenue r = true) ∧ (∃ r ∈ w.revenues, TaxedRevenue r = false)

/-- [법리 borrowed_number] 2016두62726 s29~s32, 2023두41314 s35: 공급받는 자의 필요적 기재사항은 등록번호뿐이다. 이름을 빌린 사업자가 어느 사업장에 대하여 그
이름으로 등록하되 온전히 자신의 계산과 책임으로 사업을 하며 부가가치세를 신고·납부했으면, 그 번호는 실제 사업자의
번호로 기능하므로 사실과 다르지 않다. 별도로 설립된 다른 회사의 기존 등록을 이용해 그 회사의 거래로 꾸민 경우는
다르다(2023두41314). 그때는 `numberInOtherName`(그 사업장에 대한 등록)과 `ownAccount`를 받지 못한다. -/
def BorrowedNumber (w : World) : Prop :=
  w.numberInOtherName = some true ∧ w.vatFiledUnderIt = some true ∧ w.ownAccount

section Tests

/-- 아무것도 모르는 세계에서는 더한 규칙 가운데 어느 것도 서지 않는다. -/
example : ¬ WrongUsablePeriod World.base ∧ ¬ WrongImportOffice World.base ∧ ¬ WrongRentalOffice World.base ∧
    ¬ EntertainmentCost World.base ∧ ¬ JointCostExcess World.base ∧ ¬ ImportVatMismatch World.base ∧
    ¬ DuplicateInvoice World.base ∧ ¬ ApportionedBy World.base ∧ ¬ MixedNonTaxable World.base ∧
    ¬ SmallExemptShare World.base ∧ ¬ BorrowedNumber World.base := by
  simp [WrongUsablePeriod, WrongImportOffice, WrongRentalOffice, EntertainmentCost, JointCostExcess, ImportVatMismatch,
    DuplicateInvoice, ApportionedBy, MixedNonTaxable, SmallExemptShare, BorrowedNumber, World.base]

/-- 같은 과세기간에 넘겨받아 썼으면 공급시기 불일치가 아니다. -/
example : ¬ WrongUsablePeriod { World.base with noMovement := some true, usablePeriod := some 19932, issuedPeriod := some 19932 } := by
  simp [WrongUsablePeriod]

/-- 중간지급조건부 등 공급시기를 따로 정한 거래에는 쓰지 않는다. -/
example : ¬ WrongUsablePeriod { World.base with noMovement := some true, specialTiming := some true,
                                                 usablePeriod := some 19932, issuedPeriod := some 19942 } := by
  simp [WrongUsablePeriod]

/-- 계약·대금은 번호가 적힌 사업장이 하고 사용만 다른 사업장이 했으면(2007두4896의 모양) 수입자를 정하지 않는다. -/
example : ¬ WrongImportOffice
    { World.base with imported := some true, importContractBy := some .main, importPriceBy := some .main,
                      importSoldBy := some .second, numberOffice := some .main } := by
  simp [WrongImportOffice]

/-- 두 사업장의 사업자가 같으면 임대용 부동산의 규칙은 서지 않는다(예규). -/
example : ¬ WrongRentalOffice { World.base with sameProprietor := some true, rentalSite := some .second, numberOffice := some .main } := by
  simp [WrongRentalOffice]

/-- 다른 목적이거나 제3호의2가 생기기 전이면 서지 않는다. -/
example : ¬ EntertainmentCost { World.base with supplyYear := some 2009, spentFor := some .otherPurpose } ∧
    ¬ EntertainmentCost { World.base with supplyYear := some 1980, spentFor := some .entertainClients } := by
  simp [EntertainmentCost]

/-- 2010. 2. 18. 개정 뒤의 영이거나 해당 사업연도 기준의 초과분이면 서지 않는다. -/
private def joint (n : Nat) (s : JointShare) : World :=
  { World.base with jointTie := some .groupAffiliate, jointByEquity := some false, citDecreeBefore := some n, excessOver := some s }
example : JointCostExcess (joint 22035 .taxablePrior) ∧ ¬ JointCostExcess (joint 22577 .taxablePrior) ∧
    ¬ JointCostExcess (joint 22035 .taxableCurrent) := by
  simp [JointCostExcess, joint]

/-- 자신의 명의로 냈으면 납부 연월일의 불일치가 아니다. -/
example : ¬ ImportVatMismatch
    { World.base with imported := some true, importVatPaidIn := some .own,
                      lastImportPeriod := some 20131, ownCreditPeriod := some 20132 } := by
  simp [ImportVatMismatch]

/-- 경정·통지 전에 다시 교부했거나 공급가액 증감 등 다른 수정사유로 교부했으면 이중 교부로 보지 않는다. -/
example : ¬ DuplicateInvoice { World.base with earlierInvoiceStands := some true, afterDisallowance := some false } ∧
    ¬ DuplicateInvoice { World.base with earlierInvoiceStands := some true, afterDisallowance := some true, otherAmendReason := some true } := by
  simp [DuplicateInvoice]

/-- 두 사업의 공급가액이 모두 있으면 매입가액이나 면적으로 안분한 것은 맞지 않는다. 한쪽이 없으면 공급가액으로 안분하지 못한다. -/
private def mixed (b : Bool) (a : ApportionBase) : World :=
  { World.base with runsTaxable := some true, runsExempt := some true, indivisible := True, bothSupplied := some b,
                    separatePurchases := some true, appliedBase := some a }
example : ApportionedBy (mixed true .supply) ∧ ¬ ApportionedBy (mixed true .purchases) ∧ ¬ ApportionedBy (mixed true .expectedArea) ∧
    ApportionedBy (mixed false .purchases) ∧ ¬ ApportionedBy (mixed false .supply) := by
  simp [ApportionedBy, lawfulBase, mixed, World.base]

/-- 전액 공제하는 경우와 안분해 면세 몫을 빼는 경우는 함께 서지 않는다(사업 전체의 비율이 100분의 5 미만인 경우도 같다). 미리 교부한 세금계산서는 공급시기 불일치가 아니다. -/
example (w : World) : ¬ (SmallExemptShare w ∧ ApportionedBy w) := fun ⟨h, a⟩ => a.2.2.2.1 h.2.2.2.2.1
example : ¬ ApportionedBy { mixed true .supply with unitExemptUnder5 := some true } := by
  simp [ApportionedBy]
example : ¬ WrongUsablePeriod { World.base with noMovement := some true, usablePeriod := some 19942, issuedPeriod := some 19932 } := by
  simp [WrongUsablePeriod]

/-- 건물의 예정면적을 구분할 수 있으면 제3호가 앞선다. -/
example : lawfulBase { mixed false .purchases with buildingAreaSplit := some true } = some .expectedArea := rfl

/-- 과세대상인 수입만 있으면 비과세 몫이 없다. -/
example : ¬ MixedNonTaxable { World.base with indivisible := True, revenues := [.admission] } := by
  simp [MixedNonTaxable, TaxedRevenue]

/-- 다른 사업에도 쓰인 매입이면 한 사업단위만의 비율로 전액 공제하지 않는다. 2010년 개정 뒤의 영에도 쓰지 않는다. -/
private def small (u : Bool) (n : Nat) : World :=
  { World.base with runsTaxable := some true, runsExempt := some true, indivisible := True, servesUnitOnly := some u,
                    unitExemptUnder5 := some true, vatDecreeBefore := some n }
example : SmallExemptShare (small true 21304) ∧ ¬ SmallExemptShare (small false 21304) ∧ ¬ SmallExemptShare (small true 22555) := by
  simp [SmallExemptShare, small]

/-- 온전히 자신의 계산과 책임으로 운영했다는 판단이 없으면 이름을 빌린 등록번호의 예외는 서지 않는다. -/
example : ¬ BorrowedNumber { World.base with numberInOtherName := some true, vatFiledUnderIt := some true } := by
  simp [BorrowedNumber, World.base]

/-- 넘겨받아 쓴 때로 정한 불일치는 일반 규칙(`WrongPeriod`)의 한 경우다. -/
example (w : World) (h : WrongUsablePeriod w) : WrongPeriod w := by
  obtain ⟨h1, h2, _, s, v, h3, h4, h5⟩ := h
  exact Or.inr ⟨s, v, Or.inr ⟨h1, h2, h3⟩, h4, h5⟩

/-- 미리 교부했거나 같은 과세기간에 교부했으면 적힌 작성일자가 어떻든 `WrongPeriod`가 아니다. -/
private def timed (s v x : Nat) : World :=
  { World.base with supplyPeriod := some s, issuedPeriod := some v, writtenPeriod := some x }
example : ¬ WrongPeriod (timed 19982 19981 19981) ∧ ¬ WrongPeriod (timed 19982 19982 19981) ∧ WrongPeriod (timed 19981 19982 19981) := by
  simp [WrongPeriod, SupplyIn, timed, World.base]

/-- 다음 달 10일까지 교부한 특례 발급분은 과세기간이 지났어도 예외다. -/
example : ProvisoExcused { World.base with issuedAfterPeriod := some true, issuedByNext10th := some true, confirmed := True } :=
  Or.inr (Or.inr (Or.inr ⟨rfl, trivial⟩))

/-- 토지 소유자가 아닌 사업자의 공사는 토지 관련 매입세액이 아니다. -/
example : ¬ LandCost { World.base with supplyYear := some 2005, landWork := [.formation], spenderOwnsLand := some false } := by
  simp [LandCost]

/-- 평가액에 부가가치세가 들어 있으면 경매라는 것만으로 매입세액이 없다고 하지 않는다. -/
example : ¬ NoVat { World.base with byAuction := some true, appraisalIncludesVat := some true } := by
  simp [NoVat, AuctionNoVat, World.base]

end Tests

end VJK.VAT.InputTax

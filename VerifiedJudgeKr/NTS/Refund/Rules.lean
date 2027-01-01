import VerifiedJudgeKr.Basic

/-!
# 국세기본법 제45조의2, 시행령 제25조의2: 경정 등의 청구 (명제 규칙)

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/국세기본법/법률/제45조의2/index.tsv`,
`data/statutes/국세기본법/시행령/제25조의2/index.tsv`와 `docs/nts45/rules.json`에 있다.
버전 표는 `docs/nts45/versions.md`(부칙 적용례 포함)를 legalize-kr `kr/국세기본법/법률.md`·`시행령.md`와 대조해 썼다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 누가 청구했는지, 신고·결정 여부, 날짜, 사유로 든 사건의 종류 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드와 `docs/nts45/rules.json`의 `evaluative` 목록):
   원자 사실로 풀지 못한 판단. 판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓸 수 있다.
3. **법령 규칙**(이 파일의 `def`): 조문을 옮긴 명제. 판례 법리에서 온 부분은 `[법리]`로 표시하고
   출처 판결을 `docs/nts45/rules.json`의 `doctrines`에 적는다.

다루는 것은 경정청구의 **적법 요건**(청구권자, 청구 대상, 청구기간, 후발적 사유)이다.
제1항 각 호의 "초과할 때", "미치지 못할 때"(세액의 당부)는 본안 문제라 여기에 없다(매매대금 감액 하나만
`OverstatedPrice`로 2027-01에 더했다).
사람 검토 전이다.
-/

namespace VJK.NTS.Refund

/-! ## 날짜 계산

기간은 초일을 넣지 않고 세므로(국세기본법 제4조, 민법 제157조·제160조) "기한이 지난 후 n년 이내",
"안 날부터 n개월 이내"의 말일은 같은 월·일의 n년·n개월 뒤다. 말일이 공휴일일 때의 연장(제5조)과
해당 월에 그 날이 없을 때의 처리(민법 제160조 제3항)는 계산하지 않는다(뒤의 경우 실제 말일보다 늦지 않은 날은
모두 이 값보다 작으므로 대소 비교 결과는 같다). -/

/-- `d`의 `y`년 뒤 같은 월·일. -/
def addYears (d : Date) (y : Nat) : Date := d + 10000 * y

/-- `d`의 `m`개월 뒤 같은 일. -/
def addMonths (d : Date) (m : Nat) : Date :=
  let t := d / 100 % 100 - 1 + m
  (d / 10000 + t / 12) * 10000 + (t % 12 + 1) * 100 + d % 100

/-! ## 원자 사실의 어휘 -/

/-- 경정청구를 한 사람(사실). -/
inductive Claimant
  /-- 그 국세의 납세의무자 본인(신고·결정·경정의 상대방). -/
  | taxpayer
  /-- 원천징수의무자. -/
  | withholdingAgent
  /-- 원천징수대상자(원천징수된 소득의 소득자). -/
  | withholdee
  /-- 납세의무자의 채권자(국세환급금채권의 전부채권자 등). -/
  | creditor
  /-- 그 밖의 사람. -/
  | other
  deriving Repr, DecidableEq

/-- 과세표준신고(사실). -/
inductive Filing
  /-- 과세표준신고서를 법정신고기한까지 제출했다. -/
  | onTime
  /-- 기한후과세표준신고서를 제출했다(제45조의3 제1항). -/
  | late
  /-- 신고하지 않았다. -/
  | notFiled
  deriving Repr, DecidableEq

/-- 경정청구로 구하는 것(제1항 각 호가 가르는 대상, 사실). -/
inductive Subject
  /-- 과세표준 및 세액의 감액(제1항 제1호). -/
  | tax
  /-- 결손금액의 증액(제1항 제2호). -/
  | loss
  /-- 환급세액의 증액(제1항 제2호). -/
  | refund
  /-- 세액공제액의 증액(제1항 제2호, 법률 제20611호). -/
  | credit
  /-- 결손금 소급공제에 따른 직전 사업연도 법인세액의 환급(구 법인세법 제38조의2, 현행 제72조). -/
  | lossCarryback
  deriving Repr, DecidableEq

/-- 판결 등의 종류(사실). -/
inductive Ruling
  /-- 소송에 대한 판결. -/
  | judgment
  /-- 판결과 같은 효력을 가지는 화해 그 밖의 행위(재판상 화해, 조정, 화해권고결정 등). -/
  | settlement
  /-- 사해행위취소 판결(채권자취소권 행사). -/
  | fraudRevocation
  /-- 국세기본법 제7장의 심사청구·심판청구, 감사원법의 심사청구에 대한 결정. -/
  | reviewDecision
  /-- 신고 당시의 사실관계는 그대로 둔 채, 과세관청이 손금의 귀속시기를 달리 본 방법이 위법하다고 판단하여
  다른 사업연도의 부과처분을 취소한 판결. -/
  | otherPeriodTiming
  deriving Repr, DecidableEq

/-- 청구인이 후발적 사유로 든 사건(사실: 무슨 일이 있었는가). 각 호에 해당하는지는 `Ground`가 정한다. -/
inductive Event
  /-- 판결 등이 확정되었다. -/
  | ruling (k : Ruling)
  /-- 소득 그 밖의 과세물건의 귀속을 제3자에게로 변경시키는 결정·경정이 있었다(제2항 제2호). -/
  | attributionChange
  /-- 조세조약에 따른 상호합의가 최초의 신고·결정·경정의 내용과 다르게 이루어졌다(제2항 제3호). -/
  | mutualAgreement
  /-- 다른 과세기간(같은 세목)의 과세표준·세액에 대한 결정·경정이 있었다(제2항 제4호). -/
  | linkedPeriod
  /-- 같은 과세기간의 다른 세목의 과세표준·세액에 대한 결정·경정이 있었다
  (제2항 제4호 가운데 법률 제19189호로 더해진 부분). -/
  | linkedLevy
  /-- 관청의 허가 그 밖의 처분이 취소되었다(시행령 제25조의2 제1호). -/
  | permitRevoked
  /-- 계약이 해제권의 행사로 해제되었다(시행령 제25조의2 제2호 전단). -/
  | rescissionByRight
  /-- 계약이 성립 후 해제권 행사 아닌 방법(합의해제 등)으로 해제되거나 취소되었다(시행령 제25조의2 제2호 후단). -/
  | rescissionLater
  /-- 장부·증거서류의 압수 등으로 과세표준·세액을 계산할 수 없었다가 그 사유가 소멸했다(시행령 제25조의2 제3호). -/
  | recordsRestored
  /-- 뇌물·알선수재·배임수재로 얻은 금품이 몰수·추징되었다(압수된 금품의 몰수 판결이 확정되었거나 추징금을 냈다). -/
  | forfeiture
  /-- 법인의 돈을 횡령한 귀속자가 형사재판에 이르러 그 횡령금 상당액을 피해법인에 지급했다. -/
  | embezzlementRepaid
  /-- 법인의 돈을 횡령한 귀속자에게서 그 횡령금이 부패재산몰수법 제6조에 따라 몰수·추징되어 피해법인에 환부되었다. -/
  | embezzlementRestored
  /-- 소득의 원인이 된 채권의 채무자가 도산(부도, 회생계획에 따른 면제, 파산 등)했다. -/
  | debtorInsolvent
  /-- 법령에 대한 해석이 최초의 신고·결정·경정 당시와 달라졌다(다른 사건의 판결, 판례 변경 등). -/
  | interpretationChange
  /-- 다른 납세자나 다른 사건의 판결에서 같은 쟁점에 관하여 다른 판단이 이루어졌다. -/
  | otherCaseRuling
  /-- 거래처의 회사정리계획 인가가 늦어져 매출채권의 대손이 늦게 확정되었다. -/
  | badDebtDelayed
  /-- 물상보증인이 담보로 제공한 부동산이 경매로 매각된 뒤 채무자가 파산했다(그 매각에 따른 양도소득세를
  다투는 경우). 구상권을 실제로 행사할 수 없게 되었는지는 말하지 않는다. -/
  | suretyDebtorBankrupt
  /-- 그 밖의 사건. -/
  | other
  deriving Repr, DecidableEq

/-- 감액경정청구 거부처분 취소소송에서 납세자가 내세우는 위법사유(사실). -/
inductive Plea
  /-- 경정청구를 할 때에는 주장하지 않았던 사유. -/
  | notRaisedAtClaim
  /-- 과세관청이 증액경정을 하면서 든 사유(증액경정사유)의 잘못. -/
  | increaseGround
  deriving Repr, DecidableEq

/-- 제2항의 기간을 어느 날부터 세었는가(사실). -/
inductive CountFrom
  /-- 해당 사유가 발생했다는 사실을 안 날. -/
  | eventKnown
  /-- 그 사유가 후발적 사유에 해당하는지에 관한 판례가 변경된 날(또는 변경을 안 날). -/
  | precedentChange
  deriving Repr, DecidableEq

/-- 세목 가운데 판례 법리가 따로 가르는 것(사실). -/
inductive Levy
  /-- 명의신탁재산의 증여의제에 따른 증여세(구 상속세 및 증여세법 제45조의2). -/
  | nominalTrustGift
  /-- 증여받은 재산을 상속재산으로 하여 수증자의 사망으로 개시된 상속의 상속세. -/
  | inheritanceOfGift
  /-- 법인세. -/
  | corporate
  /-- 위 둘이 아닌 상속세·증여세. -/
  | inheritanceOrGift
  /-- 부가가치세. -/
  | valueAdded
  /-- 그 밖의 세목. -/
  | other
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다. -/
structure World where
  -- ── 청구인과 신고
  -- 경정청구를 한 사람.
  claimant : Claimant
  -- 청구 대상 국세의 과세표준신고. 판결문에 기한 내 제출인지 적혀 있지 않으면 `none`.
  filing : Option Filing
  -- 청구 대상 국세의 과세표준 및 세액의 결정을 받았다(제2항의 "결정을 받은 자").
  determined : Bool
  -- 판결문이 "YYYY 사업연도", "YYYY년 귀속", "YYYY년 제n기"라고 적은 연도.
  taxYear : Option Nat
  -- 과세기간 개시일.
  periodStart : Option Date
  -- 과세기간 종료일.
  periodEnd : Option Date
  -- 법정신고기한. 제4항(현행 제5항) 준용 청구에서는 연말정산세액·원천징수세액의 납부기한,
  -- 제6항 준용 청구에서는 종합부동산세의 납부기한(조문이 그렇게 바꾸어 읽는다).
  due : Option Date
  -- 청구 대상이 소득처분(소득금액변동통지)에 따른 추가신고·자진납부분 또는 재연말정산분일 때
  -- 그 추가신고·자진납부 기한 또는 원천징수세액 납부기한. 해당 없으면 `none`.
  addlDue : Option Date
  -- 경정청구로 구하는 것.
  subject : Subject
  -- 경정청구일.
  claimDate : Option Date
  -- 당초 신고 뒤 증액경정처분(과세표준·세액을 증가시키는 결정·경정)이 있었으면 그 처분일.
  -- 판결문 전체에 그런 처분이 없으면 `none`.
  increaseDate : Option Date
  -- 청구 대상이 그 결정·경정으로 증가된 과세표준·세액 부분뿐이다(제1항 단서).
  increasedOnly : Bool
  -- ── 원천징수(제4항, 현행 제5항)
  -- 연말정산 또는 원천징수하여 소득세·법인세를 납부했다.
  whPaid : Bool
  -- 지급명세서(지급조서)를 제출기한까지 제출했다.
  payStatementOnTime : Bool
  -- 청구인인 원천징수대상자가 비거주자 또는 외국법인이다.
  whForeign : Bool
  -- 원천징수대상 소득의 지급일.
  whPayDate : Option Date
  -- ── 종합부동산세(제6항)
  -- 과세기준일이 속한 연도에 종합부동산세를 부과·고지받았다.
  cptBilled : Bool
  -- ── 후발적 사유(제2항)
  -- 청구인이 후발적 사유로 든 사건.
  event : Event
  -- 그 사건이 발생한 날(판결 확정일, 해제일, 추징 집행일 등).
  eventDate : Option Date
  -- 청구인이 그 사건이 발생한 것을 안 날.
  knownDate : Option Date
  -- 세목.
  levy : Levy
  -- 최초의 신고·결정·경정이 계산 근거로 삼은 거래가액.
  basisAmount : Option Int
  -- 판결 등이 그 거래에 관하여 확정한 가액.
  ruledAmount : Option Int
  -- 최초의 신고·결정·경정이 계산에 넣은(또는 공제하지 않은) 거래·채무. 판결문이 그것을 부르는 이름으로 적는다.
  taxedDeal : Option String
  -- 사유로 든 판결이 난 소송이 다룬 거래·채무. 판결문이 그것을 부르는 이름으로 적는다.
  suitDeal : Option String
  -- 그 판결이 그 계약을 무효라고 확정했다.
  dealVoided : Option Bool
  -- 상속개시 당시 변제기가 오지 않았고 주채무자에게 변제자력이 있어서, 피상속인의 연대보증채무를 공제하지 않은 채
  -- 상속세를 부과했다.
  suretyExcluded : Option Bool
  -- 그 뒤 주채무자가 변제불능의 무자력 상태가 되었다.
  principalInsolvent : Option Bool
  -- 채권자가 상속인들을 상대로 그 연대보증채무의 이행을 구하여 받은 승소판결이 확정되었다.
  heirsOrdered : Option Bool
  -- 어느 사업연도에 가공매출을 넣은 분식결산으로 법인세를 과다신고하고, 그 효과를 상쇄하려고 뒤의 사업연도에 넣은
  -- 가공비용을 과세관청이 부인하여 증액경정했다.
  windowOffset : Option Bool
  -- 횡령에 그 법인의 실질적 경영자가 가담했다(귀속자가 그 경영자이거나 경영자와 공모했다).
  controllerInvolved : Option Bool
  -- 횡령금 상당액이 사외유출되었다고 보아 귀속자에 대한 소득처분을 했다.
  incomeDisposed : Option Bool
  -- 다투는 과세처분을 한 날(경정청구 없이 부과처분의 취소를 구한 사건).
  levyDate : Option Date
  -- 양도 뒤 당사자들이 매매대금을 감액하기로 하여 정한 금액(당초 약정대금은 `basisAmount`).
  reducedAmount : Option Int
  -- 다툰 계산(원심 등)이 제2항의 기간을 세기 시작한 날.
  countedFrom : Option CountFrom
  -- ── 거부와 그 취소소송
  -- 과세관청이 그 경정청구를 받아들이지 않았다(거부하는 회신을 했다).
  refused : Option Bool
  -- 세관장이 부과·징수하는 국세(수입 주류의 주세 등)에 관한 통상의 경정청구일 때 최초로 납세신고를 한 날.
  -- 납세신고가 여럿이면 가장 늦은 날. 후발적 사유를 든 청구면 적지 않는다.
  customsDecl : Option Date
  -- 감액경정청구에 대한 거부처분의 취소를 구하는 소송이다.
  refusalSuit : Option Bool
  -- 그 소송에서 납세자가 내세우는 위법사유.
  plea : Option Plea
  -- 당초 신고한 세액.
  filedTax : Option Int
  -- 경정청구로 환급(감액)을 구한 세액.
  soughtTax : Option Int
  -- ── 종합부동산세 합산배제신고
  -- 합산배제신고서를 종합부동산세법 제8조 제3항의 신고기한(9. 16.~9. 30.)까지 제출했다.
  exclusionOnTime : Option Bool
  -- 그 신고를 반영하여 부과된 종합부동산세를 납부했다.
  exclusionTaxPaid : Option Bool
  -- ── 평가적 원시 술어
  -- [평가] 사유로 든 판결·처분·계약이 최초의 신고·결정·경정에서 과세표준 및 세액의 계산 근거가 된
  -- 거래·행위 등에 관한(그 효력과 관계되는) 것이다(제2항 제1호 "그에 관한 소송", 시행령 제1호·제2호).
  aboutBasis : Prop
  -- [평가][법리] 판결 등이 그 거래·행위 등의 존부나 법률효과를 다른 내용의 것으로 확정했다
  -- (제2항 제1호 "다른 것으로 확정", 2005두7006, 2009두22379).
  fixedOtherwise : Prop
  -- [평가] 계약의 해제·취소가 계약 성립 후 발생한 부득이한 사유에 따른 것이다(시행령 제2호 후단).
  unavoidable : Prop
  -- [평가][법리] 소득의 원인이 된 채권이 회수불능이 되어 장래 그 소득이 실현될 가능성이 전혀 없게 된 것이
  -- 객관적으로 명백하다(2013두18810).
  unrealizable : Prop
  -- [평가] 시행령 제25조의2 제1호부터 제3호까지에 준하는(유사한) 사유다(시행령 제4호).
  similar : Prop
  -- [평가] 연동된 다른 세목·과세기간의 과세표준·세액이 세법에 따라 신고하여야 할 것을 초과한다(제2항 제4호).
  linkedExcess : Prop
  -- [미환원] 원천징수된 소득이 그때 적용되는 제4항(현행 제5항)이 열거한 소득이다.
  -- 열거(소득세법 제73조 제1항, 제119조, 법인세법 제93조의 호)를 버전별로 확인하지 못해 판단 전제로 둔다.
  whListed : Prop
  -- [미환원] 청구가 그 증액 결정·경정 처분이 있음을 안 날(통지를 받았으면 받은 날)부터 90일
  -- (법률 제8830호: 이의신청·심사청구·심판청구 기간, 제10405호: 90일, 제20611호: 3개월) 이내다.
  -- `Date`가 `YYYYMMDD` 수라서 일수 계산을 옮기지 못해 판단 전제로 둔다.
  inNoticePeriod : Prop
  -- [평가] 원천징수의무자의 폐업 등 대통령령으로 정하는 사유가 발생하여 원천징수의무자가 경정을 청구하기
  -- 어렵다고 인정된다(제4항·현행 제5항 후단 괄호 단서, 법률 제16841호).
  whAgentUnable : Prop
  -- [평가][법리] 해제로 실현되지 않은 소득을 해제일이 속하는 사업연도의 소득에서 차감하도록 한 규정이 있거나
  -- 납세의무자가 그렇게 신고해 왔다는 등의 특별한 사정이 있다(2012두10611).
  laterYearOffset : Prop
  -- [평가] 판결이 "특별한 사정이 없는 한"이라고 남겨 둔 예외 사정이 있다(몰수·추징, 횡령금 반환, 제2항 기간의 기산일).
  exceptional : Prop

/-! ## 청구권자와 청구 대상: 제1항·제2항 각 호 외의 부분, 제4항(현행 제5항), 제6항 -/

/-- 제1항의 청구권자: 과세표준신고서를 법정신고기한까지 제출한 자.
기한후과세표준신고서를 제출한 자는 법률 제16841호(2020. 1. 1. 시행)로 더해졌고, 부칙 제5조에 따라
시행 전에 기한후신고를 했더라도 시행 이후 청구하면 적용한다.
[법리] 청구권은 납세의무자만 행사할 수 있다(전부채권자는 직접이든 대위해서든 행사할 수 없다, 2012두27183). -/
def Filer1 (w : World) : Prop :=
  w.claimant = .taxpayer ∧
    (w.filing = some .onTime ∨
      (w.filing = some .late ∧ ∃ c, w.claimDate = some c ∧ 20200101 ≤ c))

/-- 제2항의 청구권자: 과세표준신고서를 법정신고기한까지 제출한 자 또는 과세표준 및 세액의 결정을 받은 자. -/
def Filer2 (w : World) : Prop :=
  w.claimant = .taxpayer ∧ (w.filing = some .onTime ∨ w.determined = true)

/-- 제4항(현행 제5항) 후단 괄호의 제외: 원천징수대상자가 비거주자·외국법인이다(법률 제16841호).
부칙 제19조: 시행(2020. 1. 1.) 전에 지급한 소득분은 종전 규정에 따른다. -/
def WhForeignBar (w : World) : Prop :=
  w.claimant = .withholdee ∧ w.whForeign = true ∧ ∃ p, w.whPayDate = some p ∧ 20200101 ≤ p

/-- 제4항(법률 제7008호 신설, 현행 제5항)의 청구권자: 연말정산 또는 원천징수하여 세액을 납부하고
지급명세서를 제출기한까지 제출한 원천징수의무자 또는 원천징수대상자.
부칙(제7008호) 제4조: 시행일(2003. 12. 30.)이 속하는 과세연도분부터 적용한다.
대상 소득의 범위(제8139호, 제9263호, 제16097호로 넓어짐)는 `whListed`로 받는다.
후단 괄호: 비거주자·외국법인인 원천징수대상자는 빠진다(`WhForeignBar`). 다만 원천징수의무자의 폐업 등으로
원천징수의무자가 청구하기 어렵다고 인정되면 그렇지 않다(`whAgentUnable`). -/
def WhFiler (w : World) : Prop :=
  (w.claimant = .withholdingAgent ∨ w.claimant = .withholdee) ∧
    w.whPaid = true ∧ w.payStatementOnTime = true ∧ w.whListed ∧
    (∃ y, w.taxYear = some y ∧ 2003 ≤ y) ∧
    (¬ WhForeignBar w ∨ w.whAgentUnable)

/-- 제6항(법률 제19189호 신설)의 청구권자: 종합부동산세를 부과·고지받은 자.
부칙 제5조 제3항 제1호: 시행(2023. 1. 1.) 당시 납부기한이 지난 날부터 5년이 지나지 않은 경우. -/
def CptFiler (w : World) : Prop :=
  w.claimant = .taxpayer ∧ w.cptBilled = true ∧ ∃ d, w.due = some d ∧ 20230101 ≤ addYears d 5

/-- 제1항에 따라 청구할 수 있는 사람이다. [법리] 명문 규정이 없으면 조리상의 경정청구권은 없다
(2003두7651, 2004두7993, 2007두18284). 그래서 여기 적힌 경우가 전부다. -/
def Standing1 (w : World) : Prop := Filer1 w ∨ WhFiler w ∨ CptFiler w

/-- 제2항에 따라 청구할 수 있는 사람이다. 제6항이 제2항을 준용하는 경우는 부칙 제5조 제3항 제2호에 따라
시행 이후 사유가 발생한 경우다. -/
def Standing2 (w : World) : Prop :=
  Filer2 w ∨ WhFiler w ∨ (CptFiler w ∧ ∃ e, w.eventDate = some e ∧ 20230101 ≤ e)

/-- 제1항 각 호가 정한 청구 대상이다. 제1호: 과세표준 및 세액. 제2호: 결손금액·환급세액.
세액공제액은 법률 제20611호 부칙 제6조 제2항에 따라 2025. 1. 1. 이후 청구분부터다.
[법리] 결손금 소급공제에 따른 환급은 그 환급신청 절차에 따르는 것이고 제45조의2 경정청구의 대상이 아니다
(2001두10721). -/
def SubjectCovered (w : World) : Prop :=
  match w.subject with
  | .tax | .loss | .refund => True
  | .credit => ∃ c, w.claimDate = some c ∧ 20250101 ≤ c
  | .lossCarryback => False

/-! ## 제1항 본문의 청구기간

법정신고기한이 지난 후 1년(법률 제4810호) → 2년(제6303호) → 3년(제7582호) → 5년(제12848호). -/

/-- 기간의 기산 기준일. 원칙은 법정신고기한이다.
[법리] 소득처분에 따라 추가신고·자진납부한 경우 그 기한(구 소득세법 시행령 제134조 제1항)도 법정신고기한에
포함되어 그 다음 날부터 기산한다([법리 addl_due] 2009두20274, 2014두45246). [법리 addl_due_wh] 소득금액변동통지를 받은 법인이 다시 연말정산해 납부하고
지급조서를 낸 경우에는 그 납부기한 다음 날부터 기산한다(2009두23587). -/
def BaseDue (w : World) (d : Date) : Prop :=
  w.addlDue = some d ∨ (w.addlDue = none ∧ w.due = some d)

/-- 2년 이상의 기간이 적용되는 과세기간이다. 법률 제6303호 부칙 제2항: 시행일(2000. 12. 29.)이 속하는
과세기간분부터. 과세기간 종료일이 2000. 12. 29. 이후이거나, 판결문이 적은 연도가 2001 이상이다
(연도만 2000이면 과세기간 종료일이 있어야 한다). -/
def From2000 (w : World) : Prop :=
  (∃ e, w.periodEnd = some e ∧ 20001229 ≤ e) ∨ (∃ y, w.taxYear = some y ∧ 2001 ≤ y)

/-- 1년의 기간(법률 제4810호)이 적용되는 과세기간이다. 과세기간 종료일이 2000. 12. 29. 전이거나,
판결문이 적은 연도가 1998 이하다. -/
def Before2000 (w : World) : Prop :=
  (∃ e, w.periodEnd = some e ∧ e < 20001229) ∨ (∃ y, w.taxYear = some y ∧ y ≤ 1998)

/-- 2000. 12. 29.이 속하는 과세기간 이후분의 청구기간 말일.
* 2년(제6303호).
* 제7582호 부칙 제2항: 시행(2005. 7. 13.) 당시 종전 기간이 지나지 않았으면 3년.
* 제12848호 부칙 제7조: 시행(2015. 1. 1.) 전에 종전 기간이 지난 분은 종전대로, 아니면 5년. -/
def limit2000 (b : Date) : Date :=
  if 20150101 ≤ addYears b 3 then addYears b 5
  else if 20050713 ≤ addYears b 2 then addYears b 3
  else addYears b 2

/-- 기준일 `b`에서 센 제1항 본문의 기간 안에 날 `c`가 있다.
1년 안이면 어느 버전에서나 기간 안이다(가장 짧은 기간이 1년이다). 그보다 뒤면 2년 이상 체계여야 한다. -/
def Within (w : World) (b c : Date) : Prop :=
  c ≤ addYears b 1 ∨ (From2000 w ∧ c ≤ limit2000 b)

/-- 날 `c`가 제1항 본문의 기간이 지난 뒤다.
2년 이상 체계의 말일(`limit2000`)보다 뒤면 어느 버전에서나 기간이 지났다. 그 전이면 1년 체계가 적용되고
2년 이상 체계가 적용되지 않는 과세기간이어야 한다. -/
def Past (w : World) (b c : Date) : Prop :=
  limit2000 b < c ∨ (Before2000 w ∧ ¬ From2000 w ∧ addYears b 1 < c)

/-- 기간을 따로 정한 청구다: 결정·경정으로 증가된 과세표준·세액 부분만 다투는 청구로서 청구일이
2008. 1. 1. 이후다.
* 법률 제8830호(2008. 1. 1. 시행, 적용례 없음: 청구일로 가른다) 본문 괄호: 결정 또는 경정이 있는 경우에는
  3년 대신 이의신청·심사청구·심판청구 기간. [법리] 이 괄호가 가리키는 것은 결정·경정으로 증가된 과세표준·세액
  부분뿐이고, 당초 신고한 부분은 그대로 3년이다(2012두12822).
* 법률 제10405호(2011. 1. 1. 시행, 적용례 없음) 단서: 증가된 부분은 처분이 있음을 안 날부터 90일
  (제20611호: 3개월) 이내, 그리고 법정신고기한이 지난 후 3년(제12848호: 5년) 이내. -/
def ProvisoApplies (w : World) : Prop :=
  (∃ i, w.increaseDate = some i) ∧ w.increasedOnly = true ∧ ∃ c, w.claimDate = some c ∧ 20080101 ≤ c

/-- 제1항의 기간 안에 청구했다.
* 본문: 기준일에서 센 기간 안(`Within`).
* 증가된 부분만 다투는 2008. 1. 1. 이후 청구(`ProvisoApplies`): 안 날부터 90일(3개월) 안(`inNoticePeriod`)이고,
  2011. 1. 1. 이후 청구면 본문의 기간 안이기도 해야 한다(단서의 "…이내로 한정한다"). -/
def OrdinaryTimely (w : World) : Prop :=
  ∃ b c, BaseDue w b ∧ w.claimDate = some c ∧
    ((¬ ProvisoApplies w ∧ Within w b c) ∨
     (ProvisoApplies w ∧ w.inNoticePeriod ∧ (c < 20110101 ∨ Within w b c)))

/-- 법률 제4810호 부칙 제5조: 제45조의2는 1995. 1. 1. 이후 최초로 개시되는 과세기간분부터 적용한다.
그런 과세기간임이 확인될 때만 참이다.
* 개시일이 적혀 있으면 개시일만 본다.
* 개시일 없이 종료일이 있으면 종료일이 1995. 12. 31. 이후여야 하고, 법인세(사업연도는 1년을 넘지 못한다)이거나
  귀속연도가 1995 이상이어야 한다. 다른 세목은 과세기간이 1년 이내인지 종료일만으로 알 수 없다.
* 개시일·종료일이 없으면 귀속연도가 1995 이상이어야 한다(연도는 그 해에 개시한 과세기간으로 읽는다).
* 귀속연도가 1996 이상이면 개시일을 따지지 않는다(과세기간은 1년을 넘지 않으므로 1995. 1. 1. 이후에 개시했다).
과세기간이 없는 상속세·증여세는 적용 시점을 정하는 부칙을 확인하지 못해 참이 되지 않는다. -/
def From1995 (w : World) : Prop :=
  w.levy ≠ .nominalTrustGift ∧ w.levy ≠ .inheritanceOfGift ∧ w.levy ≠ .inheritanceOrGift ∧
    ((∃ y, w.taxYear = some y ∧ 1996 ≤ y) ∨
     match w.periodStart with
     | some s => 19950101 ≤ s
     | none =>
       match w.periodEnd with
       | some e => 19951231 ≤ e ∧ (w.levy = .corporate ∨ ∃ y, w.taxYear = some y ∧ 1995 ≤ y)
       | none => ∃ y, w.taxYear = some y ∧ 1995 ≤ y)

/-- 제1항의 요건(청구권자, 청구 대상, 기간)을 갖춘 경정청구다. 제45조의2의 적용 대상 과세기간이어야 한다.
[법리 addl_full_scope] 그 세액을 스스로 납부했을 것은 요건이 아니다. 소득처분으로 추가신고한 원천납세의무자는 실제로 납부한
세액의 한도가 아니라 추가신고의 대상이 된 전부에 대하여 청구할 수 있다(2014두45246 s11). -/
def OrdinaryOk (w : World) : Prop :=
  Standing1 w ∧ SubjectCovered w ∧ OrdinaryTimely w ∧ From1995 w

/-- [법리] 증액경정처분이 있던 날에 당초 신고분의 경정청구기간(제1항 본문의 기간)이 아직 지나지 않았다.
그러면 증액경정처분 취소소송에서 당초 신고한 세액도 다툴 수 있고, 기간이 지난 뒤였으면 증액된 세액의
범위에서만 다툴 수 있다(국세기본법 제22조의2 제1항, 2011두4855, 2011두16971, 2012두12822). -/
def OriginalOpen (w : World) : Prop :=
  ∃ b i, BaseDue w b ∧ w.increaseDate = some i ∧ Within w b i

/-! ## 제2항의 후발적 사유: 제2항 각 호, 시행령 제25조의2 -/

/-- 제2항 제5호: 사유가 해당 국세의 법정신고기한이 지난 후에 발생했다. -/
def AfterDue (w : World) : Prop :=
  ∃ d e, w.due = some d ∧ w.eventDate = some e ∧ d < e

/-- 제2항 제1호 "과세표준 및 세액의 계산근거가 된 거래 또는 행위 등이 그에 관한 소송": 과세가 계산에 넣은(또는
공제하지 않은) 바로 그 거래·채무를 소송이 다루었거나, 법원이 그렇게 판단했다(`aboutBasis`). -/
def AboutBasis (w : World) : Prop :=
  w.aboutBasis ∨ ∃ d, w.taxedDeal = some d ∧ w.suitDeal = some d

/-- [법리 surety_fixed] 상속개시 당시 확실하지 않다는 이유로 공제하지 않은 피상속인의 연대보증채무가, 그 뒤 주채무자가
변제불능의 무자력이 되고 채권자가 상속인들을 상대로 받은 승소판결이 확정됨으로써 피상속인이 종국적으로 부담할 채무로
사실상 확정되었다(2008두10133 s14). 그 법리는 상속인들이 구상권을 행사하더라도 변제받을 가능성이 없을 것도 요구한다.
주채무자에 대한 구상은 `principalInsolvent`로 본다. 다른 연대보증인에 대한 구상은 공제할 금액의 문제로 환송 뒤에
심리할 것이어서(s19) 여기서 말하지 않는다. -/
def SuretyFixed (w : World) : Prop :=
  w.suretyExcluded = some true ∧ w.principalInsolvent = some true ∧ w.heirsOrdered = some true

/-- 제2항 제1호 "다른 것으로 확정".
* [법리 ruling_meaning] 그 거래·행위 등의 존부나 법률효과 등이 다른 내용의 것으로 확정된 경우다(2009두22379, 2015두52296,
  2017두41740). 계산 근거가 된 계약이 판결로 무효라고 확정되면 여기에 든다.
* [법리 ruling_amount] 판결이 그 거래의 가액을 계산 근거로 삼은 가액과 다르게 확정한 경우도 같다(2017두41740 s17).
* [법리 surety_fixed] 연대보증채무가 종국적으로 부담할 채무로 확정된 경우(`SuretyFixed`).
* 법원이 그렇게 판단했다(`fixedOtherwise`). -/
def FixedOtherwise (w : World) : Prop :=
  w.fixedOtherwise ∨ w.dealVoided = some true ∨ SuretyFixed w ∨
    ∃ a r, w.basisAmount = some a ∧ w.ruledAmount = some r ∧ a ≠ r

/-- 제2항 제1호: 계산 근거가 된 거래·행위 등이 그에 관한 소송에 대한 판결(판결과 같은 효력을 가지는 화해
그 밖의 행위 포함)에 의하여 다른 것으로 확정되었다.
* 심사청구·심판청구·감사원 심사청구에 대한 결정은 법률 제19189호 부칙 제5조 제1항에 따라
  2023. 1. 1. 이후 결정이 확정되는 경우부터다.
* [법리] 사해행위취소 판결은 소급효가 없고 일탈재산이 채무자의 책임재산으로 소급해 회복되는 것도 아니어서,
  명의신탁 증여의제 증여세([법리 fraud_revocation] 2012두8151)와 증여받은 재산을 상속재산으로 한 수증자 사망 상속의 상속세(2014두46485)에서는
  후발적 사유가 되지 않는다. 다른 세목에 관해서는 이 영역 판결이 말한 바가 없어 일반 요건으로 본다.
* [법리 timing_ruling] 제1호의 판결은 거래·행위 등에 대하여 분쟁이 생겨 그에 관하여 난 판결이다(2005두7006). 신고 당시의
  사실관계를 바탕으로 과세관청이 손금 귀속시기를 달리 본 방법이 위법하다고 한 판결은 거기에 들지 않는다(2006두10023). -/
def Ground1 (w : World) (k : Ruling) : Prop :=
  match k with
  | .judgment | .settlement => AboutBasis w ∧ FixedOtherwise w
  | .reviewDecision =>
    AboutBasis w ∧ FixedOtherwise w ∧ ∃ e, w.eventDate = some e ∧ 20230101 ≤ e
  | .fraudRevocation =>
    match w.levy with
    | .nominalTrustGift | .inheritanceOfGift => False
    | .corporate | .inheritanceOrGift | .valueAdded | .other => AboutBasis w ∧ FixedOtherwise w
  | .otherPeriodTiming => False

/-- 시행령 제25조의2 제4호(2017. 2. 7.~2019. 2. 11.에는 제5호): 앞의 각 호에 준하는(유사한) 사유.
법 제2항 제5호에 따라 법정신고기한이 지난 후에 발생해야 한다. -/
def Decree4 (w : World) : Prop := w.similar ∧ AfterDue w

/-- [법리] 계약 해제가 후발적 사유가 되지 못하는 특별한 사정: 법인세에서, 해제로 실현되지 않은 소득을
해제일이 속하는 사업연도의 소득에서 차감하도록 한 규정이 있거나 납세의무자가 그렇게 신고해 왔다는 등의
사정이 있으면 그 해제는 당초 성립한 납세의무에 영향을 미칠 수 없어 후발적 사유가 될 수 없다
(2012두10611, 2016두59188, 2016두60201, 2017두38119). 판결들이 법인세에 관하여 말한 법리라 법인세로 한정한다. -/
def GroundBarred (w : World) : Prop :=
  w.levy = .corporate ∧ w.laterYearOffset

/-- [법리 embezzlement] 법인의 실질적 경영자와 공모하여 법인의 돈을 횡령했고 사외유출로 본 소득처분으로 귀속자에게 소득세
납세의무가 성립한 경우다. 이때 횡령금을 피해법인에 지급한 것(2021두35346, 2025두34152)과 [법리 embezzlement_restored]
부패재산몰수법에 따라 몰수·추징되어 피해법인에 환부된 것(2025두34152)은 특별한 사정이 없는 한 후발적 사유가 아니다. -/
def EmbezzlementTaxed (w : World) : Prop :=
  w.controllerInvolved = some true ∧ w.incomeDisposed = some true

/-- 청구인이 든 사건이 제2항 각 호(시행령 제25조의2 포함)의 사유에 해당한다.
판례에서 온 갈래는 본문에 표시했다: [법리 timing_ruling], [법리 window_dressing], [법리 forfeiture], [법리 interpretation],
[법리 other_case_ruling], [법리 bad_debt_period], [법리 surety_recourse](2020두53699), [법리 fraud_revocation]. -/
def Ground (w : World) : Prop :=
  match w.event with
  /- 제1호. 제1호에 해당하지 않아도 시행령 제4호에 해당할 수 있다(2006두10023은 둘 다 살폈다). -/
  | .ruling .fraudRevocation =>
    match w.levy with
    | .nominalTrustGift | .inheritanceOfGift => False
    | .corporate | .inheritanceOrGift | .valueAdded | .other => Ground1 w .fraudRevocation ∨ Decree4 w
  /- [법리 timing_ruling] 손금 귀속시기에 관한 과세관청의 방법이 위법하다고 하여 다른 사업연도의 부과처분을 취소한 판결은
     제1호뿐 아니라 제5호·시행령 제1호~제4호에도 해당하지 않는다(2006두10023 s12). -/
  | .ruling .otherPeriodTiming => False
  | .ruling k => Ground1 w k ∨ Decree4 w
  /- 제2호 -/
  | .attributionChange => True
  /- 제3호 -/
  | .mutualAgreement => True
  /- 제4호 -/
  /- 제4호. [법리 window_dressing] 분식결산의 효과를 상쇄하려고 뒤의 사업연도에 넣은 가공비용 등을 과세관청이 부인하여
     증액경정한 사정만으로는, 앞서 과다신고한 사업연도의 산정기초에 후발적인 변동이 생겨 초과하게 된 때가 아니다
     (2011두16971 s21). -/
  | .linkedPeriod => w.linkedExcess ∧ w.windowOffset ≠ some true
  /- 제4호 가운데 "연동된 다른 세목". 법률 제19189호 부칙 제5조 제2항: 시행(2023. 1. 1.) 이후
     과세표준 또는 세액이 결정 또는 경정되는 경우부터. -/
  | .linkedLevy => w.linkedExcess ∧ ∃ e, w.eventDate = some e ∧ 20230101 ≤ e
  /- 제5호, 시행령 제1호 -/
  | .permitRevoked => w.aboutBasis ∧ AfterDue w
  /- 제5호, 시행령 제2호 전단. [법리] 해제 여부가 판결로 확정될 필요는 없다(2016두59188). -/
  | .rescissionByRight => w.aboutBasis ∧ AfterDue w ∧ ¬ GroundBarred w
  /- 제5호, 시행령 제2호 후단 -/
  | .rescissionLater => w.aboutBasis ∧ w.unavoidable ∧ AfterDue w ∧ ¬ GroundBarred w
  /- 제5호, 시행령 제3호 -/
  | .recordsRestored => AfterDue w
  /- [법리 forfeiture] 뇌물 등 위법소득에 대한 몰수·추징은 특별한 사정이 없는 한 소득이 실현되지 않는 것으로 확정되는 후발적
     사유다(2014두5514 전원합의체, 2012두8885, 2017두38812). 판결이 호를 특정하지 않아 제5호의 시점 요건은 붙이지 않았다. -/
  | .forfeiture => ¬ w.exceptional
  /- `EmbezzlementTaxed`의 법리. 그 밖의 횡령금 반환이나 특별한 사정이 있는 경우는 판결이 정하지 않아 제4호로만 본다. -/
  | .embezzlementRepaid => Decree4 w ∧ (EmbezzlementTaxed w → w.exceptional)
  | .embezzlementRestored => Decree4 w ∧ (EmbezzlementTaxed w → w.exceptional)
  /- [법리] 채권이 채무자의 도산 등으로 회수불능이 되어 소득이 실현될 가능성이 전혀 없게 된 것이 객관적으로
     명백하면 시행령 제2호에 준하는 사유로서 제4호에 해당한다(2013두18810). -/
  | .debtorInsolvent => (w.unrealizable ∨ w.similar) ∧ AfterDue w
  /- [법리 interpretation] 법령 해석이 달라졌다는 사유는 후발적 사유가 아니다(2012두28254, 2017두38812). -/
  | .interpretationChange => False
  /- [법리 other_case_ruling] 다른 사건의 판결이 같은 쟁점을 달리 판단한 것은 법령 해석이 달라졌다는 사유에 불과하다
     (2012두28254). -/
  | .otherCaseRuling => False
  /- [법리 bad_debt_period] 법령이 후발적 사유가 생긴 과세기간에서 차감하도록 따로 정한 대손금 같은 사유는 당초 성립한
     납세의무에 영향이 없다(2011두1245, 2013두18810). 부가가치세의 대손세액도 대손이 확정된 날이 속하는 과세기간의
     매출세액에서 차감한다(부가가치세법 제17조의2 제1항). 그래서 대손 확정이 늦어진 사정은 후발적 사유가 아니다
     (2006두13855는 이유를 따로 적지 않고 결론만 말했다). -/
  | .badDebtDelayed => w.levy ≠ .valueAdded ∧ Decree4 w
  /- [법리] 물상보증인의 구상권은 대위변제의 효과로 생기는 것이고 경매의 대가가 아니므로, 구상권의 행사가 사실상
     불능이라도 양도소득의 성립에 아무 영향이 없다(85누968). 후발적 사유는 과세표준·세액의 산정기초에 변동이 생긴
     경우여야 한다(2009두22379). 그래서 채무자의 파산 등으로 구상권을 행사할 수 없게 되었더라도 후발적 사유가 아니라는
     것은 2020두53699 s13·s14가 처음 말했다. -/
  | .suretyDebtorBankrupt => False
  | .other => Decree4 w

/-! ## 제2항의 청구기간

사유가 발생한 날부터 2월(법률 제4810호) → 발생한 것을 안 날부터 2월(제6303호, 2000. 12. 29. 시행, 적용례 없음)
→ 3개월(제13552호, 2016. 1. 1. 시행). -/

/-- 기준일 `k`에서 센 제2항 기간의 말일. 제13552호 부칙 제2조: 시행 이후 청구분부터 3개월,
다만 시행 전에 종전 기간(2개월)이 지난 분은 종전대로. -/
def subsequentLimit (k : Date) : Date :=
  if 20160101 ≤ addMonths k 2 then addMonths k 3 else addMonths k 2

/-- 제2항의 기간 안에 청구했다.
* 안 날이 있으면 안 날부터 센다(제6303호 이후. 적용례가 없어 청구일로 가른다).
* 사유가 발생한 날부터 센 기간 안이면 어느 버전에서나 기간 안이다(제4810호는 발생일부터 세고,
  그 뒤 버전에서 안 날은 발생한 날보다 앞설 수 없다).
[법리] 안 날은 해당 사유가 발생했다는 사실을 안 날이고, 그 사유가 후발적 사유에 해당한다는 판례 변경을
안 날이 아니다(2017두38812). -/
def SubsequentTimely (w : World) : Prop :=
  ∃ c, w.claimDate = some c ∧
    ((∃ k, w.knownDate = some k ∧ 20001229 ≤ c ∧ c ≤ subsequentLimit k) ∨
     (∃ e, w.eventDate = some e ∧ c ≤ subsequentLimit e))

/-- 제2항의 요건(청구권자, 사유, 기간)을 갖춘 경정청구다. 제45조의2의 적용 대상 과세기간이어야 한다.
[법리 after_limitation] 국세부과권의 제척기간이 지났는지는 요건이 아니다. 지난 뒤에도 이 청구를 할 수 있다(2005두7006). -/
def SubsequentOk (w : World) : Prop :=
  Standing2 w ∧ Ground w ∧ SubsequentTimely w ∧ From1995 w

/-- 제45조의2에 따른 적법한 경정청구다(제1항 또는 제2항). 제2항은 "제1항에서 규정하는 기간에도 불구하고"
청구할 수 있다고 하므로 둘 중 하나면 된다. -/
def Lawful (w : World) : Prop := OrdinaryOk w ∨ SubsequentOk w

/-! ## 2027-01에 더한 규칙

위의 정의는 바꾸지 않았다(`Event`에 생성자 하나를 더하고 `Ground`에 그 갈래를 더했다). -/

/-- 제1항 제1호 "초과할 때" 가운데 매매대금 감액: 신고가 당초 약정대금을 기초로 했고 그 뒤 당사자들이 대금을 그보다
적게 감액했다. [법리] 당초 약정된 매매대금을 어떤 사정으로 일부 감액하기로 했다면 양도가액은 감액된 대금이다
(2010두7970). 그래서 신고서의 양도가액이 세법에 따른 양도가액을 넘는다. 필요경비 등 다른 항목은 보지 않고
양도가액만 견준다(약한 목표). 근거 판결이 양도소득에 관한 것이라 법인세·상속세·증여세에는 쓰지 않는다.
청구권자·기간은 말하지 않는다. -/
def OverstatedPrice (w : World) : Prop :=
  w.subject = .tax ∧ w.levy = .other ∧ ∃ a r, w.basisAmount = some a ∧ w.reducedAmount = some r ∧ r < a

/-- 구하는 것이 제45조의2(제1항이든 제2항이든)의 경정청구로 얻을 수 있는 것이고 그 청구가 적법하다.
[법리] 과세표준 및 세액의 결정·경정을 구하는 것을 내용으로 하는 제45조의2의 경정청구는 결손금 소급공제에 의한
환급에는 적용되지 않는다(2001두10721 s8. 제2항 청구를 배척하면서 조문 전체에 관하여 말했다). -/
def ClaimUnderArticle (w : World) : Prop := SubjectCovered w ∧ Lawful w

/-- 상속세·증여세(과세기간이 없는 세목)의 당초 신고분에 관하여, 증액경정처분일에 경정청구기간이 남아 있었다.
법률 제7582호(2005. 7. 13. 시행) 부칙 제2항은 시행 당시 종전 기간이 지나지 않은 청구에 3년의 개정규정을
적용한다. 가장 짧은 종전 기간(1년)도 시행일에 지나지 않았으면 과세기간을 따질 것 없이 3년(제12848호 부칙
제7조의 요건을 갖추면 5년)이다. 그래서 `From2000`(과세기간 종료일·귀속연도)을 요구하지 않는다.
[법리] 그러면 당초 신고세액도 다툴 수 있다(제22조의2 제1항, 2011두4855).
[법리] 2008. 1. 1.~2010. 12. 31.의 조문(법률 제8830호)은 결정·경정이 있으면 불복기간 안에 청구하게 했으나, 이는
증가된 부분에만 적용되고 당초 신고분은 결정이 있었어도 그대로 3년이다. 2012두12822 s19가 처음 말한 해석이다. -/
def OriginalOpenNoPeriod (w : World) : Prop :=
  (w.levy = .inheritanceOrGift ∨ w.levy = .nominalTrustGift ∨ w.levy = .inheritanceOfGift) ∧
    ∃ b i, BaseDue w b ∧ w.increaseDate = some i ∧ 20050713 ≤ addYears b 1 ∧ i ≤ limit2000 b

/-- 세관장이 부과·징수하는 국세의 통상 경정청구가 관세법의 기간을 넘겼다. 국세기본법 제3조 제2항은 관세법이
세관장이 부과·징수하는 국세에 특례규정을 두면 그에 따르게 하고, 구 관세법 제38조의3 제2항은 최초로 납세신고를
한 날부터 2년 이내에 경정을 청구하게 한다(법률 제7009호, 2004. 3. 31. 시행 ~ 3년으로 고친 법률 제12027호,
2013. 8. 13. 시행 전). 후발적 사유의 청구를 따로 정한 제3항(법률 제11121호)이 시행된 2012. 1. 1. 전의 청구만
다룬다. [법리 customs_period] 수입한 주류의 주세에 대한 경정청구에도 이 2년이 적용된다(2014두44830 s13, 구 관세법 제4조
제1항). -/
def CustomsLate (w : World) : Prop :=
  ∃ d c, w.customsDecl = some d ∧ w.claimDate = some c ∧ 20040331 ≤ c ∧ c < 20120101 ∧ addYears d 2 < c

/-- 합산배제신고를 한 종합부동산세 납세의무자의 제1항 본문에 따른 경정청구가 기간 안에 있다.
[법리] 구 종합부동산세법 제8조 제3항의 신고기한까지 합산배제신고서를 낸 납세의무자는 신고납부한 납세의무자와
마찬가지로 제1항 본문의 통상의 경정청구를 할 수 있다(2017두73068 s15).
기준일은 그 신고기한인 그해 9. 30.이다(법률 제8235호로 신설된 제3항, 2008년 귀속분부터). -/
def ExclusionFilerClaim (w : World) : Prop :=
  w.claimant = .taxpayer ∧ w.exclusionOnTime = some true ∧ w.exclusionTaxPaid = some true ∧
    SubjectCovered w ∧ ¬ ProvisoApplies w ∧
    ∃ y c, w.taxYear = some y ∧ 2008 ≤ y ∧ w.claimDate = some c ∧ c ≤ limit2000 (y * 10000 + 930)

/-- 거부하는 회신이 항고소송의 대상이 되는 거부처분이 아니다.
* [법리] 국세기본법이나 개별 세법에 경정청구권을 인정하는 명문의 규정이 없으면 조리에 의한 경정청구권은 없고,
  세법에 근거하지 않은 청구를 거부한 회신은 거부처분이 아니다(2003두7651, 2004두7993, 2012두27183).
  명문의 근거는 제45조의2의 청구권자(`Standing1`, `Standing2`)만 본다. 개별 세법의 다른 경정청구 규정은 없다고 본다.
  합산배제신고를 한 종합부동산세 납세의무자도 청구권이 인정되므로(`ExclusionFilerClaim`) 여기서 뺀다.
* [법리 expired_refusal] 경정청구기간이 지난 뒤의 청구도 같다(2014두44830 s14, 2017두38812 s7. 2014두44830이 참조한
  2012두27183은 청구권이 없는 경우를 말할 뿐 기간을 말하지 않는다). 여기서는 관세법 특례의 기간만 옮겼다. -/
def RefusalNotDisposition (w : World) : Prop :=
  w.refused = some true ∧ ((¬ Standing1 w ∧ ¬ Standing2 w ∧ ¬ ExclusionFilerClaim w) ∨ CustomsLate w)

/-- 경정청구를 거부한 것이 항고소송의 대상이 되는 거부처분이다.
[법리 loss_refusal] 법정신고기한 안에 신고한 납세자는 과세표준·세액뿐 아니라 결손금액의 증액을 내용으로 하는 경정청구도 할 수
있고(제45조의2 제1항 제2호), 과세관청은 그 청구에 대하여 경정하거나 이유가 없다는 뜻을 통지할 의무가 있으므로(제3항),
그 전부나 일부를 거부한 처분의 취소를 구할 수 있다(2007두1781, 2007두21297). -/
def RefusalReviewable (w : World) : Prop :=
  w.refused = some true ∧ SubjectCovered w ∧ Standing1 w ∧ OrdinaryTimely w

/-- 후발적 사유가 생긴 뒤에, 그 위법소득에 관한 납세의무가 성립한 적이 있다는 이유로 한 과세처분은 그 소득 부분이 위법하다.
[법리 levy_despite] 2014두5514 s13, 2012두8885 s12. 사유가 과세처분보다 앞선 경우만 말한다. -/
def LevyUnlawful (w : World) : Prop :=
  Ground w ∧ ∃ e l, w.eventDate = some e ∧ w.levyDate = some l ∧ e < l

/-- 거부처분 취소소송에서 그 위법사유를 주장할 수 있다.
[법리] 감액경정청구 거부처분 취소소송의 심판 대상은 과세표준·세액의 객관적인 존부이고 개개의 위법사유는
공격방어방법일 뿐이어서, 청구할 때 주장하지 않은 사유도 새로 주장할 수 있다(2002두9261, 2010두13425, 2017두58991).
[법리] 증액경정사유도 함께 주장할 수 있으나 당초 신고한 세액을 한도로 해서만 취소를 구할 수 있다(2021두39997).
청구권자·기간 등 청구의 적법 요건은 말하지 않는다(약한 목표). -/
def PleaOpen (w : World) : Prop :=
  w.refusalSuit = some true ∧
    (w.plea = some .notRaisedAtClaim ∨
      (w.plea = some .increaseGround ∧ ∃ f s, w.filedTax = some f ∧ w.soughtTax = some s ∧ s ≤ f))

/-- 제2항의 기간을 잘못된 날부터 세었다. [법리] 후발적 사유의 존재를 이유로 한 청구(법령 해석의 변경을 이유로 한 청구가
아니다)의 기산점은 특별한 사정이 없는 한 해당 사유가 발생했다는 사실을 안 날이고, 그 사유가 후발적 사유에
해당하는지에 관한 판례가 변경되었음을 안 날이 아니다(2017두38812 s9).
안 날부터 센 기간이 실제로 지났는지는 말하지 않는다. -/
def WrongStart (w : World) : Prop :=
  Ground w ∧ w.event ≠ .interpretationChange ∧ w.event ≠ .otherCaseRuling ∧
    w.countedFrom = some .precedentChange ∧ ¬ w.exceptional

/-- 청구 대상이 아니면 제45조의2에 따라 구할 수 없다. -/
theorem not_claim_of_not_subject (w : World) (h : ¬ SubjectCovered w) : ¬ ClaimUnderArticle w := fun c => h c.1

/-- 청구권자가 아니어서 거부처분이 아닌 경우와 적법한 경정청구는 함께 서지 않는다. -/
theorem not_lawful_of_no_standing (w : World) (h : ¬ Standing1 w ∧ ¬ Standing2 w) : ¬ Lawful w :=
  fun l => l.elim (fun o => h.1 o.1) (fun s => h.2 s.1)

/-- 새 기간 규칙이 말하는 "남아 있었다"는 `Past`의 첫째 갈래(어느 버전에서나 지남)와 함께 서지 않는다. -/
theorem not_past_limit_of_open (w : World) (h : OriginalOpenNoPeriod w) :
    ∃ b i, BaseDue w b ∧ w.increaseDate = some i ∧ ¬ limit2000 b < i := by
  obtain ⟨_, b, i, hb, hi, _, hl⟩ := h
  exact ⟨b, i, hb, hi, Nat.not_lt.mpr hl⟩

/-! ## 규칙에 관한 일반 정리 -/

/-- 1년은 어느 버전의 기간보다 길지 않다. -/
theorem oneYear_le_limit2000 (b : Date) : addYears b 1 ≤ limit2000 b := by
  unfold limit2000 addYears
  split
  · exact Nat.add_le_add_left (by decide) b
  · split <;> exact Nat.add_le_add_left (by decide) b

/-- 기간이 지난 날은 기간 안의 날이 아니다. -/
theorem not_within_of_past (w : World) (b c : Date) (h : Past w b c) : ¬ Within w b c := by
  intro hw
  have h1 := oneYear_le_limit2000 b
  rcases h with hl | ⟨_, hnf, hl⟩ <;> rcases hw with hl' | ⟨hf', hl'⟩
  · exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hl (Nat.le_trans hl' h1))
  · exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hl hl')
  · exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hl hl')
  · exact hnf hf'

/-- 기준일은 하나다. -/
theorem baseDue_unique (w : World) (b b' : Date) (h : BaseDue w b) (h' : BaseDue w b') : b = b' := by
  rcases h with h | ⟨hn, h⟩ <;> rcases h' with h' | ⟨hn', h'⟩
  · rw [h] at h'; exact Option.some.inj h'
  · rw [h] at hn'; cases hn'
  · rw [h'] at hn; cases hn
  · rw [h] at h'; exact Option.some.inj h'

/-- 기준일과 청구일이 있고 청구일이 기간 뒤면 제1항의 기간을 지키지 못했다.
다만 증가된 부분만 다투는 2008. 1. 1.~2010. 12. 31. 청구는 본문의 기간과 무관하므로 뺀다. -/
theorem not_ordinaryTimely_of_past (w : World) (b c : Date) (hb : BaseDue w b)
    (hc : w.claimDate = some c) (hp : Past w b c) (hn : 20110101 ≤ c ∨ ¬ ProvisoApplies w) :
    ¬ OrdinaryTimely w := by
  intro ⟨b', c', hb', hc', hw⟩
  have e1 := baseDue_unique w b b' hb hb'
  rw [hc] at hc'
  have e2 := Option.some.inj hc'
  subst e1; subst e2
  have nw := not_within_of_past w b c hp
  rcases hw with ⟨_, hw⟩ | ⟨hpr, _, hlt | hw⟩
  · exact nw hw
  · rcases hn with hn | hn
    · exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt hn)
    · exact hn hpr
  · exact nw hw

/-- 증액 결정·경정이 없으면 기간을 따로 정한 청구가 아니다. -/
theorem not_proviso_of_no_increase (w : World) (h : w.increaseDate = none) : ¬ ProvisoApplies w := by
  intro ⟨⟨i, hi⟩, _⟩
  rw [h] at hi; cases hi

/-- 법인세가 아니면 해제의 특별한 사정 법리는 적용되지 않는다. -/
theorem not_barred_of_levy (w : World) (h : w.levy ≠ .corporate) : ¬ GroundBarred w :=
  fun g => h g.1

/-- 특별한 사정이 있는 법인세의 계약 해제는 후발적 사유가 아니다. -/
theorem not_ground_of_barred (w : World)
    (he : w.event = .rescissionByRight ∨ w.event = .rescissionLater) (hb : GroundBarred w) :
    ¬ Ground w := by
  intro hg
  rcases he with he | he <;> simp only [Ground, he] at hg
  · exact hg.2.2 hb
  · exact hg.2.2.2 hb

/-- 증액경정처분일이 기간 뒤면 당초 신고분은 더 다툴 수 없다. -/
theorem not_originalOpen_of_past (w : World) (b i : Date) (hb : BaseDue w b)
    (hi : w.increaseDate = some i) (hp : Past w b i) : ¬ OriginalOpen w := by
  intro ⟨b', i', hb', hi', hw⟩
  have e1 := baseDue_unique w b b' hb hb'
  rw [hi] at hi'
  have e2 := Option.some.inj hi'
  subst e1; subst e2
  exact not_within_of_past w b i hp hw

/-- 청구권자가 아니면 제1항의 청구는 적법하지 않다. -/
theorem not_ordinary_of_not_standing (w : World) (h : ¬ Standing1 w) : ¬ OrdinaryOk w :=
  fun o => h o.1

/-- 청구 대상이 아니면 제1항의 청구는 적법하지 않다. -/
theorem not_ordinary_of_not_subject (w : World) (h : ¬ SubjectCovered w) : ¬ OrdinaryOk w :=
  fun o => h o.2.1

/-- 기간을 지키지 못했으면 제1항의 청구는 적법하지 않다. -/
theorem not_ordinary_of_not_timely (w : World) (h : ¬ OrdinaryTimely w) : ¬ OrdinaryOk w :=
  fun o => h o.2.2.1

/-- 청구권자가 아니면 제2항의 청구는 적법하지 않다. -/
theorem not_subsequent_of_not_standing (w : World) (h : ¬ Standing2 w) : ¬ SubsequentOk w :=
  fun o => h o.1

/-- 후발적 사유가 없으면 제2항의 청구는 적법하지 않다. -/
theorem not_subsequent_of_not_ground (w : World) (h : ¬ Ground w) : ¬ SubsequentOk w :=
  fun o => h o.2.1

/-- 기간을 지키지 못했으면 제2항의 청구는 적법하지 않다. -/
theorem not_subsequent_of_not_timely (w : World) (h : ¬ SubsequentTimely w) : ¬ SubsequentOk w :=
  fun o => h o.2.2.1

/-- 제1항으로도 제2항으로도 적법하지 않으면 적법한 경정청구가 아니다. -/
theorem not_lawful (w : World) (h1 : ¬ OrdinaryOk w) (h2 : ¬ SubsequentOk w) : ¬ Lawful w :=
  fun l => l.elim h1 h2

/-- 납세의무자 본인도 원천징수의무자·원천징수대상자도 아닌 사람은 어느 항으로도 청구권자가 아니다. -/
theorem no_standing_of_outsider (w : World)
    (h : w.claimant = .creditor ∨ w.claimant = .other) : ¬ Standing1 w ∧ ¬ Standing2 w := by
  refine ⟨?_, ?_⟩ <;> intro hs <;>
    rcases h with h | h <;>
    simp [Standing1, Standing2, Filer1, Filer2, WhFiler, CptFiler, h] at hs

/-- 기간표 점검(법정신고기한별 제1항 본문 말일). -/
example : limit2000 20030331 = 20050331 := by decide   -- 2005. 7. 13. 전에 2년이 지남
example : limit2000 20050331 = 20080331 := by decide   -- 3년
example : limit2000 20120331 = 20170331 := by decide   -- 2015. 1. 1. 당시 3년이 남아 5년
example : subsequentLimit 20140826 = 20141026 := by decide
example : subsequentLimit 20151201 = 20160301 := by decide

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  claimant := .taxpayer
  filing := none
  determined := false
  taxYear := none
  periodStart := none
  periodEnd := none
  due := none
  addlDue := none
  subject := .tax
  claimDate := none
  increaseDate := none
  increasedOnly := false
  whPaid := false
  payStatementOnTime := false
  whForeign := false
  whPayDate := none
  cptBilled := false
  event := .other
  eventDate := none
  knownDate := none
  levy := .other
  basisAmount := none
  ruledAmount := none
  taxedDeal := none
  suitDeal := none
  dealVoided := none
  suretyExcluded := none
  principalInsolvent := none
  heirsOrdered := none
  windowOffset := none
  controllerInvolved := none
  incomeDisposed := none
  levyDate := none
  reducedAmount := none
  countedFrom := none
  refused := none
  customsDecl := none
  refusalSuit := none
  plea := none
  filedTax := none
  soughtTax := none
  exclusionOnTime := none
  exclusionTaxPaid := none
  aboutBasis := False
  fixedOtherwise := False
  unavoidable := False
  unrealizable := False
  similar := False
  linkedExcess := False
  whListed := False
  inNoticePeriod := False
  whAgentUnable := False
  laterYearOffset := False
  exceptional := False

/-! ## 2027-01에 더한 규칙의 반례 시험 -/

/-- 법인세에는 쓰지 않는다. -/
example (w : World) (h : w.levy = .corporate) : ¬ OverstatedPrice w := by simp [OverstatedPrice, h]
/-- 합산배제신고자의 청구가 기간 안이면 청구권이 없다는 이유로 거부처분이 아니라고 하지 못한다. -/
example (w : World) (h : ExclusionFilerClaim w) (hc : w.customsDecl = none) : ¬ RefusalNotDisposition w := by
  rintro ⟨_, ⟨_, _, hn⟩ | ⟨d, c, hd, _⟩⟩
  · exact hn h
  · rw [hc] at hd; cases hd
/-- 대금이 줄지 않았으면 초과가 아니다. -/
example : ¬ OverstatedPrice { World.base with basisAmount := some 100, reducedAmount := some 100 } := by
  simp [OverstatedPrice, World.base]
/-- 물상보증인의 채무자가 파산한 것은 다른 판단이 모두 있어도 후발적 사유가 아니다. -/
example (w : World) (h : w.event = .suretyDebtorBankrupt) : ¬ Ground w := by simp [Ground, h]
/-- 관세법 기간의 마지막 날 청구는 기간을 넘기지 않았고 다음 날은 넘겼다. -/
example : ¬ CustomsLate { World.base with customsDecl := some 20090109, claimDate := some 20110109 } := by
  rintro ⟨d, c, hd, hc, _, _, h⟩
  cases hd; cases hc; exact absurd h (by decide)
example : CustomsLate { World.base with customsDecl := some 20090109, claimDate := some 20110110 } :=
  ⟨_, _, rfl, rfl, by decide, by decide, by decide⟩
/-- 기한 안에 신고한 납세의무자의 청구를 거부한 것만으로는 거부처분이 아니라고 하지 못한다. -/
example : ¬ RefusalNotDisposition { World.base with refused := some true, filing := some .onTime } := by
  rintro ⟨_, ⟨h, _⟩ | ⟨d, c, hd, _⟩⟩
  · exact h (Or.inl ⟨rfl, Or.inl rfl⟩)
  · cases hd
/-- 결손금 소급공제 환급을 구한 청구의 거부나, 청구권자가 아닌 사람의 청구를 거부한 것은 처분성이 나오지 않는다. -/
example (w : World) (h : w.subject = .lossCarryback) : ¬ RefusalReviewable w := by
  simp [RefusalReviewable, SubjectCovered, h]
example (w : World) (h : w.claimant = .creditor) : ¬ RefusalReviewable w :=
  fun r => (no_standing_of_outsider w (Or.inl h)).1 r.2.2.1
/-- 과세처분이 사유보다 앞섰으면 이 규칙으로 과세처분이 위법하다고 하지 못한다. -/
example : ¬ LevyUnlawful { World.base with
    event := .forfeiture, eventDate := some 20140826, levyDate := some 20130101 } := by
  rintro ⟨_, e, l, he, hl, h⟩
  cases he; cases hl; exact absurd h (by decide)
/-- 소송이 과세가 계산에 넣은 것과 다른 거래를 다루었으면 제1호의 소송이 아니다. -/
example : ¬ AboutBasis { World.base with taxedDeal := some "갑", suitDeal := some "을" } := by
  simp [AboutBasis, World.base]
/-- 실질적 경영자가 가담했다는 사실이 없으면 횡령금 반환에 관한 부정 법리는 서지 않는다. -/
example : Ground { World.base with
    event := .embezzlementRepaid, similar := True, due := some 20100531, eventDate := some 20150501 } := by
  refine ⟨⟨trivial, _, _, rfl, rfl, by decide⟩, fun h => ?_⟩
  exact absurd h.1 (by simp [World.base])
/-- 증액경정사유를 들어 당초 신고세액을 넘는 세액의 취소를 구할 수는 없다. -/
example : ¬ PleaOpen { World.base with
    refusalSuit := some true, plea := some .increaseGround, filedTax := some 100, soughtTax := some 101 } := by
  simp [PleaOpen, World.base]
/-- 2005. 7. 13.에 가장 짧은 종전 기간이 이미 지난 상속세에는 새 기간 규칙이 서지 않는다. -/
example : ¬ OriginalOpenNoPeriod { World.base with
    levy := .inheritanceOrGift, due := some 20040712, increaseDate := some 20050801 } := by
  rintro ⟨_, b, i, hb, _, h, _⟩
  rcases hb with hb | ⟨_, hb⟩ <;> cases hb
  exact absurd h (by decide)
/-- 사유가 발생한 사실을 안 날부터 세었으면 잘못이 아니다. -/
example : ¬ WrongStart { World.base with event := .forfeiture, countedFrom := some .eventKnown } := by
  simp [WrongStart, World.base]
/-- 합산배제신고를 기한까지 하지 않았으면 이 규칙으로는 청구할 수 없다. -/
example : ¬ ExclusionFilerClaim { World.base with
    exclusionOnTime := some false, exclusionTaxPaid := some true, taxYear := some 2012,
    claimDate := some 20151102 } := by
  simp [ExclusionFilerClaim, World.base]
/-- 2012년 귀속분의 마지막 날은 2017. 9. 30.이다. -/
example : limit2000 (2012 * 10000 + 930) = 20170930 := by decide

end VJK.NTS.Refund

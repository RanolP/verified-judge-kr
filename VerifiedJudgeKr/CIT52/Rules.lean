import VerifiedJudgeKr.Basic

/-!
# 법인세법 제52조, 시행령 제87조·제88조·제89조: 부당행위계산의 부인 (명제 규칙)

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/index.tsv`와
`docs/cit52/rules.json`에 있다. 각 정의 옆에 조문 번호와 개정 공포번호·부칙 적용례를 적는다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것. 날짜, 금액, 지분율, 거래 형태 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드와 `docs/cit52/rules.json`의 `evaluative` 목록):
   경제적 합리성처럼 원자 사실로 풀지 못한 판단. 판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓸 수 있다.
3. **법령 규칙**(이 파일의 `def`·`inductive`): 조문을 옮긴 명제. 판례 법리에서 온 요건은 `[법리]`로 표시하고
   출처 판결을 `docs/cit52/rules.json`의 `doctrines`에 적는다.

판례 파일(`CIT52/Cases/`)은 `Findings w`(인정사실)와 `Assessments w`(판단 전제)에서 `Denied w` 또는
`¬ Denied w`를 증명한다. 사람 검토 전이다.
-/

namespace VJK.CIT52

/-! ## 원자 사실의 어휘 -/

/-- 거래의 형태(사실). 시행령 제88조 제1항의 어느 호에 해당하는지는 `TypeMet`이 정한다. -/
inductive Form
  /-- 자산을 매입하거나 현물출자받았다. 비용을 부담했다. -/
  | purchase
  /-- 자산을 양도하거나 현물출자했다. -/
  | transfer
  /-- 금전·자산·용역을 대부하거나 제공했다. -/
  | lending
  /-- 금전·자산·용역을 차용하거나 제공받았다. -/
  | borrowing
  /-- 신주를 인수했다. -/
  | newShare
  /-- 그 밖의 자본거래(합병, 증자·감자, 신주인수권 포기 등). -/
  | capital
  /-- 채권을 회수하지 않고 두었다. -/
  | nonCollection
  /-- 자산을 차환하거나 채권을 양수했다. -/
  | swap
  /-- 출연금을 대신 부담했다. -/
  | contribution
  /-- 그 밖의 행위. -/
  | other
  deriving Repr, DecidableEq

/-- 주식·출자지분 보유. -/
structure Holding where
  /-- 지분율(천분율). 판결문에 없으면 `none`. -/
  permille : Option Nat := none
  /-- 발행법인이 주권상장법인·협회등록법인이다. -/
  listed : Bool := false
  /-- [평가] 지배주주이거나 지배주주와 특수관계에 있다(소액주주에서 빼는 단서). -/
  tiedToController : Bool := false
  deriving Repr, DecidableEq

/-- 기준 법인 B에서 본 상대방 O의 지위. 호 번호는 시행령 제87조 제1항 기준이다. -/
inductive Tie
  /-- 1호: [평가] O가 B의 경영에 사실상 영향력을 행사한다. -/
  | controller
  /-- 1호: [평가] O가 그 영향력 행사자의 친족이다. -/
  | controllerRelative
  /-- 2호: O가 B의 주주·출자자다. -/
  | shareholder (h : Holding)
  /-- 2호: O가 B의 주주·출자자의 친족이다. -/
  | shareholderRelative (h : Holding)
  /-- 3호: O가 B의 임원·사용인이다. -/
  | officerOrEmployee
  /-- 3호: O가 B의 주주의 사용인(영리법인 주주면 임원, 비영리법인 주주면 이사·설립자)이다. -/
  | shareholderStaff (h : Holding)
  /-- 3호: O가 B나 그 주주의 자산으로 생계를 유지하거나, 위 사람들과 생계를 함께하는 친족이다. -/
  | dependent
  /-- 4호: O는 법인이고, B와 제1~3호 관계에 있는 자가 `byRelated`‰, B 자신이 `byBase`‰를 출자한다.
  `deFacto`는 [평가] B 쪽이 O의 경영에 사실상 영향력을 행사한다는 판단이다. -/
  | investee (byRelated : Option Nat) (byBase : Nat := 0) (deFacto : Bool := false)
  /-- 5호: O는 법인이고, 제4호(또는 제8호) 법인이 `permille`‰를 출자한다. -/
  | subInvestee (permille : Option Nat)
  /-- 6호: O가 B에 `lower`‰를 출자한 법인에 `upper`‰를 출자한다. -/
  | upperTier (upper lower : Option Nat)
  /-- 7호: O가 B와 같은 기업집단의 계열회사다. `large`는 대규모기업집단인지다. -/
  | groupAffiliate (large : Option Bool := none)
  /-- 7호: O가 B와 같은 기업집단 계열회사의 임원이다. -/
  | groupAffiliateOfficer
  /-- 8호: O는 비영리법인이고, B와 제1~3호 관계에 있는 자(`byBaseItself`면 B 자신)가
  이사의 과반수를 차지하거나(`boardMajority`) 설립 출연금의 `contrib`‰를 출연하고 그중 1인이 설립자다. -/
  | nonprofit (boardMajority : Bool) (contrib : Option Nat := none) (founderAmong : Bool := false)
      (byBaseItself : Bool := false)
  /-- 구 시행령 제46조 제1항 제6호: O가 B의 상품·제품을 특약판매한다. -/
  | specialDealer
  deriving Repr, DecidableEq

/-- 자산의 종류(시행령 제89조 제2항 제1호 단서가 가르는 범위). -/
inductive Asset
  | listedShare
  | unlistedShare
  | crypto
  | other
  deriving Repr, DecidableEq

/-- 비교 대상 거래가격 하나(시행령 제89조 제1항). -/
structure Comparable where
  /-- 그 거래의 가격(문제된 거래가액과 같은 단위). -/
  amount : Int
  /-- 특수관계인 아닌 자 사이의 거래다. -/
  unrelated : Bool := true
  deriving Repr, DecidableEq

/-- 비상장회사의 과거 실적이 앞날의 실적을 대신하지 못하게 만드는 조직 변경(사실). -/
inductive Restructure
  /-- 합병. -/
  | merger
  /-- 완전모회사가 자회사를 청산하면서 그 모든 자산·부채를 그대로 승계했다(합병 절차는 밟지 않았다). -/
  | wholeSubAbsorbed
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다. -/
structure World where
  -- 조문 버전을 정하는 사실
  /-- 판결문이 "구 법인세법(… 법률 제n호로 개정되기 전의 것)"이라고 적은 n. 표기가 없으면 `none`. -/
  lawBefore : Option Nat
  /-- 판결문이 "구 법인세법 시행령(… 대통령령 제n호로 개정되기 전의 것)"이라고 적은 n. -/
  decreeBefore : Option Nat
  /-- 납세의무가 성립한 사업연도의 개시일. -/
  fyStart : Date
  /-- 그 사업연도의 과세표준을 최초로 신고한 날. -/
  filingDate : Date
  /-- 문제된 거래(행위)일. -/
  actDate : Date
  -- 납세의무자와 거래
  /-- 납세의무자가 비영리법인이다. -/
  nonprofit : Bool
  form : Form
  /-- 거래가액. 단가일 수 있다(그때 수량은 `qty`). 금전 대여·차용이면 약정 이자율(bp)이다. -/
  price : Int
  /-- 수량(단가가 아니면 1). -/
  qty : Nat
  /-- 상장주식을 한국거래소에서 거래했다(시행령 제88조 제4항). -/
  onExchange : Bool
  /-- 사택 제공이다(제88조 제1항 제6호 단서, 구 제46조 제2항 제7호의2 단서). -/
  employeeHousing : Bool
  /-- 무주택 사용인에 대한 주택자금 대여다(구 제46조 제2항 제7호 단서). -/
  housingLoan : Bool
  /-- 주식매수선택권 행사에 따른 양도·제공이다(제88조 제1항 제3호·제6호 단서). -/
  stockOption : Bool
  /-- 회수하지 않은 채권을 법인이 아직 보유한다(포기·소멸시효 완성 전). -/
  claimHeld : Bool
  -- 특수관계의 사실(행위 당시 기준, 시행령 제88조 제2항)
  /-- 납세의무자 법인을 기준으로 본 상대방의 지위. -/
  tiesFromTaxpayer : List Tie
  /-- 상대방을 기준으로 본 납세의무자 법인의 지위. -/
  tiesFromCounterparty : List Tie
  -- 시가의 근거 자료
  asset : Asset
  comparables : List Comparable
  /-- 상장주식의 거래일 최종시세가액. -/
  listedClose : Option Int
  /-- 문제된 거래가 경영권 이전을 수반한다. -/
  dealWithControl : Bool
  /-- 사실심이 채택한 감정가액. -/
  appraisals : List Int
  /-- 상속세 및 증여세법 보충적 평가액. -/
  supplementary : Option Int
  -- 금전 대여·차용(이자율은 bp)
  /-- 대여·차용일. 이자율을 나중에 다시 약정했을 때 어느 날로 볼지는 정하지 않는다(2014두4719는 합리성만 판단했다). -/
  loanDate : Date
  /-- 당좌대월이자율(2004년부터 당좌대출이자율). -/
  overdraftRate : Int
  /-- 가중평균차입이자율. 적용할 수 없으면 `none`. -/
  weightedAvgRate : Option Int
  /-- 당좌대월이자율보다 높은 이자율의 차입금이 있으면 그 이자율. -/
  higherBorrowingRate : Option Int
  /-- 법인 또는 사업을 하는 개인에게 대여했다. -/
  toBusiness : Bool
  /-- 상환기간을 정했다. -/
  fixedTerm : Bool
  /-- 신고와 함께 당좌대출이자율을 시가로 선택했다. -/
  electedOverdraft : Bool
  /-- 2009~2010년 체계에서 가중평균차입이자율을 선택했다. -/
  electedWeighted : Bool
  /-- 대여기간이 5년을 넘는 등 제89조 제3항 제1호의2에 해당한다. -/
  over5y : Bool
  -- 비교 단위와 평가 방법(2027-01 추가. `none`은 모름)
  /-- 그 대금·대여금에 이자에 관한 약정이 있다. -/
  interestAgreed : Option Bool
  /-- 여러 자산으로 이루어진 사업(또는 사업부문) 전체를 하나의 계약으로 한꺼번에 양도·양수했다(자산별로 가격을 나누어 정했는지는 묻지 않는다).
  자산 여럿을 한 계약서로 팔았다는 것만으로는 쓰지 않는다. -/
  bundleDeal : Option Bool
  /-- 과세관청이 그 가운데 일부 자산의 가액만 떼어 시가와 비교해 부인했다. -/
  partCompared : Option Bool
  /-- 주식 발행회사(비상장)가 거친 조직 변경과 그 날. -/
  restructure : Option Restructure
  restructureDate : Option Date
  /-- 과세관청이 주식의 가액을 1주당 순손익가치(최근 3년간 순손익액의 가중평균액을 기초로 한 것)로 평가했다. -/
  earningsValued : Option Bool
  -- 2027-01 강도 점검에서 추가(`none`은 모름)
  /-- 대여한 것이 금전이다(임대·사용허락·용역이 아니다). -/
  moneyLoan : Option Bool
  /-- 정기예금에 예치하고 그것을 상대방이 받은 대출금의 담보로 제공했으며, 상대방이 대출금을 갚을 때까지 그 예금을 쓰지 못하고
  갚지 못하면 잃게 된다. -/
  depositPledge : Option Bool
  /-- 연고가 없는 지역(출퇴근할 수 없는 곳)으로 전보된 직원에게 살 집의 전세금·사택보조금을 무이자로 대여했다. -/
  relocationHousingLoan : Option Bool
  /-- 그 대여금의 지급과 회수를 미리 정한 규정(지침)으로 통제했다. -/
  housingLoanControlled : Option Bool
  /-- 문제된 행위가 상대방의 채무불이행 때문에 계약을 해제한 것 자체다(해제 뒤의 정산은 따로 본다). -/
  defaultRescission : Option Bool
  /-- 신주 발행 전과 뒤에, 신주인수를 포기한 주주가 가진 주식의 1주당 평가액(음수일 수 있다). -/
  unitValueBefore : Option Int
  unitValueAfter : Option Int
  -- 평가적 원시 술어
  /-- [평가][법리] 거래에 경제적 합리성이 있다(건전한 사회통념·상관행에 비추어 비정상적이지 않다). -/
  rational : Prop
  /-- [평가] 비영리법인의 고유목적사업을 위한 거래다(수익사업이 아니다). -/
  ownPurpose : Prop
  /-- [평가] 매입한 자산이 법인의 수익 파생에 공헌하지 못한다(무수익 자산, 제88조 제1항 제2호). -/
  noYield : Prop
  /-- [평가] 차환·양수한 자산·채권이 불량자산·불량채권이다(제4호). -/
  badAsset : Prop
  /-- [평가] 특수관계인인 다른 주주 등에게 이익을 분여했다(제8호·제8호의2). -/
  benefitToRelated : Prop
  /-- [평가] 그 밖에 법인의 이익을 분여했다(제9호). -/
  benefitConferred : Prop
  /-- [평가][법리] 비교 거래가 유사한 상황에서 이루어진 정상적인 거래다(제89조 제1항, 2003두12493). -/
  comparableFit : Comparable → Prop
  /-- [평가] 보충적 평가가 상속세 및 증여세법이 정한 방법에 맞다(2007두17892). -/
  supplementaryLawful : Prop

/-! ## 조문 버전

결정(docs/handoff.md, 2026-12-18): 판결문에 "제n호로 개정되기 전의 것" 표기가 있으면 그 공포번호로,
없으면 납세의무 성립 사업연도·거래일과 부칙 적용례로 버전을 고른다. 선고일은 쓰지 않는다. -/

/-- 판결문 표기상 시행령이 개정 `amend`(대통령령 공포번호)를 포함한다(표기가 없으면 날짜 조건만 본다). -/
def decreeHas (w : World) (amend : Nat) : Prop :=
  match w.decreeBefore with
  | some n => amend < n
  | none => True

/-- 판결문 표기상 시행령이 개정 `amend` 전의 것이다. -/
def decreeLacks (w : World) (amend : Nat) : Prop :=
  match w.decreeBefore with
  | some n => n ≤ amend
  | none => False

/-- 구 법인세법 제20조 체계(법률 제5581호 전문개정 전). 부칙 제2조: 1999. 1. 1. 이후 개시 사업연도부터 새 법. -/
def OldLaw (w : World) : Prop :=
  match w.lawBefore with
  | some n => n ≤ 5581
  | none => w.fyStart < 19990101

/-- 법인세법 제52조 체계. -/
def NewLaw (w : World) : Prop :=
  match w.lawBefore with
  | some n => 5581 < n
  | none => 19990101 ≤ w.fyStart

/-- 구 시행령 제46조·제47조 체계(대통령령 제15970호 전문개정 전). 부칙 제4조 제1항: 1999. 1. 1. 이후 거래분부터 새 영. -/
def OldDecree (w : World) : Prop :=
  match w.decreeBefore with
  | some n => n ≤ 15970
  | none => w.actDate < 19990101

/-- 시행령 제87조~제89조 체계. -/
def NewDecree (w : World) : Prop :=
  match w.decreeBefore with
  | some n => 15970 < n
  | none => 19990101 ≤ w.actDate

/-- 특수관계인을 법 제2조 제12호·시행령 제2조가 정하는 체계(대통령령 제29529호 부칙 제2조:
2019. 1. 1. 이후 개시 사업연도). -/
def Art2 (w : World) : Prop :=
  match w.decreeBefore with
  | some n => 29529 < n
  | none => 20190101 ≤ w.fyStart ∧ 19990101 ≤ w.actDate

def Art2Off (w : World) : Prop :=
  match w.decreeBefore with
  | some n => n ≤ 29529
  | none => w.fyStart < 20190101

/-- 제87조 제1항 제4·5호 지배적 영향력, 제6호 30%, 제8호 삭제(대통령령 제23589호 부칙 제21조:
2012. 2. 2. 이후 거래분). -/
def NewControl (w : World) : Prop :=
  Art2 w ∨ (NewDecree w ∧ decreeHas w 23589 ∧ 20120202 ≤ w.actDate)

/-- 제7호가 "대규모"를 요구하지 않고 계열회사 임원을 포함한다(제17457호 부칙 제2조: 2002. 1. 1. 이후 개시 사업연도). -/
def AnyGroup (w : World) : Prop := decreeHas w 17457 ∧ 20020101 ≤ w.fyStart

/-- 소액주주에 비상장법인 주주가 포함된다(제17826호 부칙 제2조: 2003. 1. 1. 이후 개시 사업연도). -/
def UnlistedSmall (w : World) : Prop := Art2 w ∨ (decreeHas w 17826 ∧ 20030101 ≤ w.fyStart)

def UnlistedSmallOff (w : World) : Prop := Art2Off w ∧ (decreeLacks w 17826 ∨ w.fyStart < 20030101)

/-- 제87조 제1항 후단 쌍방관계(제23589호 부칙 제2조: 2012. 1. 1. 이후 개시 사업연도). -/
def Bidirectional (w : World) : Prop := decreeHas w 23589 ∧ 20120101 ≤ w.fyStart

/-- 제88조 제3항 차액 기준(제19891호 부칙 제17조: 2007. 2. 28. 이후 최초 거래분). -/
def ThresholdOn (w : World) : Prop := decreeHas w 19891 ∧ 20070228 ≤ w.actDate

def ThresholdOff (w : World) : Prop := decreeLacks w 19891 ∨ w.actDate < 20070228

/-- 제46조 제1항 제3호 출자 비율이 35%에서 30%가 된다(대통령령 제13195호 부칙 제2조: 1991. 1. 1. 이후 최초 개시
사업연도). 행위일만 있으면, 사업연도가 1년을 넘지 않으므로 1992. 1. 1. 이후 행위는 그 뒤의 사업연도다. -/
def Investee30 (w : World) : Prop := decreeHas w 13195 ∧ (19910101 ≤ w.fyStart ∨ 19920101 ≤ w.actDate)

/-- 출자 35% 이상이면 제46조 제1항 제3호에 해당하는 시기. 35% 기준은 대통령령 제9230호 부칙 제2조(1979. 1. 1. 이후
최초 종료 사업연도)부터이고, 그 전 1965. 3. 4.까지는 비율 없이 출자만으로 해당하므로(`InvesteeNoRatio`), 판결문에
표기가 없으면 1965. 3. 4. 이후는 어느 사업연도든 35% 이상이 해당한다. -/
def Investee35 (w : World) : Prop :=
  match w.decreeBefore with
  | some n => 9230 < n
  | none => 19650304 ≤ w.fyStart ∨ 19650304 ≤ w.actDate

/-- 제3호에 비율 기준이 없어 "출자하고 있는 다른 법인"이면 되는 시기(1965. 3. 4. 제2066호부터 제9230호 적용 전까지).
사업연도가 1년을 넘지 않으므로 개시일이나 거래일이 1978. 1. 1. 이전이면 그 사업연도는 1979. 1. 1. 전에 끝난다. -/
def InvesteeNoRatio (w : World) : Prop :=
  match w.decreeBefore with
  | some n => 2066 < n ∧ n ≤ 9230
  | none => (19650304 ≤ w.actDate ∧ w.actDate ≤ 19780101) ∨ (19650304 ≤ w.fyStart ∧ w.fyStart ≤ 19780101)

/-! ## 특수관계인: 구 시행령 제46조 제1항, 시행령 제87조, 법 제2조 제12호 -/

/-- 소액주주가 아니다(구 제46조·제87조 제2항). 상장·협회등록법인의 1% 미만 주주가 소액주주이고,
2003년 이후 개시 사업연도부터는 비상장법인 주주도 포함한다. 지배주주와 특수관계면 소액주주가 아니다. -/
def NotSmall (w : World) (h : Holding) : Prop :=
  h.tiedToController = true ∨ (h.listed = false ∧ UnlistedSmallOff w) ∨
    (match h.permille with
     | some p => 10 ≤ p
     | none => False)

/-- 기준 법인에서 본 지위 하나가 적용 버전의 각 호에 해당한다. -/
def TieQualifies (w : World) : Tie → Prop
  | .controller | .controllerRelative => NewDecree w
  | .shareholder h | .shareholderRelative h | .shareholderStaff h => NotSmall w h
  | .officerOrEmployee | .dependent => True
  | .investee byRelated byBase deFacto =>
    (match byRelated with
     | some r => (350 ≤ r ∧ Investee35 w) ∨ (300 ≤ r ∧ Investee30 w) ∨ (0 < r ∧ InvesteeNoRatio w)
     | none => False) ∨
    (NewControl w ∧ (deFacto = true ∨ 300 ≤ byBase ∨
      (match byRelated with
       | some r => 300 ≤ r + byBase
       | none => False)))
  | .subInvestee p =>
    (match p with
     | some p => 500 ≤ p ∨ (300 ≤ p ∧ NewControl w)
     | none => False)
  | .upperTier u l =>
    (match u, l with
     | some u, some l => (500 ≤ u ∧ 500 ≤ l) ∨ (300 ≤ u ∧ 300 ≤ l ∧ NewControl w)
     | _, _ => False)
  | .groupAffiliate large => Art2 w ∨ (NewDecree w ∧ (AnyGroup w ∨ large = some true))
  | .groupAffiliateOfficer => Art2 w ∨ (NewDecree w ∧ AnyGroup w)
  | .nonprofit boardMajority contrib founderAmong byBaseItself =>
    (NewControl w ∧ (boardMajority = true ∨ (founderAmong = true ∧
      (match contrib with
       | some c => 300 ≤ c
       | none => False)))) ∨
    ((byBaseItself = false ∨ (NewDecree w ∧ decreeHas w 17826 ∧ 20030101 ≤ w.fyStart)) ∧
      (boardMajority = true ∨ (founderAmong = true ∧
        (match contrib with
         | some c => 500 ≤ c
         | none => False))))
  | .specialDealer => OldDecree w ∧ (decreeLacks w 13541 ∨ w.fyStart < 19920101)

/-- 특수관계인과의 거래다.
[법리] 특수관계인은 납세의무자 법인을 기준으로 각 호에 해당하는 자다(2008두150 전원합의체, 2011두1832).
쌍방관계 규정이 적용되는 사업연도에는 상대방 기준 관계도 포함한다. -/
def Related (w : World) : Prop :=
  (∃ t, t ∈ w.tiesFromTaxpayer ∧ TieQualifies w t) ∨
  (Bidirectional w ∧ ∃ t, t ∈ w.tiesFromCounterparty ∧ TieQualifies w t)

/-! ## 시가: 시행령 제89조 (구 시행령 제47조) -/

/-- 제89조 제1항의 비교 거래가격으로 쓸 수 있다. -/
def ComparableOk (w : World) (c : Comparable) : Prop :=
  c ∈ w.comparables ∧ c.unrelated = true ∧ w.comparableFit c

/-- 제89조 제2항 제1호의 감정가액을 쓸 수 있는 자산이다. 주식은 제외(비상장주식 제외는 제15970호 부칙 제4조
제1항: 1999. 1. 1. 이후 거래분, 상장주식 제외는 제18174호 부칙 제2조: 2004. 1. 1. 이후 개시 사업연도),
가상자산 제외는 제31443호 부칙 제10조(2022. 1. 1. 이후 거래분).
제15970호 전에는 시행령이 아니라 시행규칙 제16조의2가 시가 불분명 때의 방법을 정했고, 그 단서는 비상장주식을
상속세법 평가 규정의 준용액에 의하게 했다(97누195, 95누5301). 이 규칙은 그 전 거래의 감정가액을 시가 불분명 전 단계의
자료로 보아 허용한다(95누5301이 감정가격 자료가 없음을 시가 불분명의 사정으로 든다). 단서가 감정가액까지 배제하는지는
정해지지 않았다(docs/independent_review_cit52_prop107_defamation.md). -/
def AppraisalAllowed (w : World) : Prop :=
  match w.asset with
  | .unlistedShare => OldDecree w
  | .listedShare => decreeLacks w 18174 ∨ w.fyStart < 20040101
  | .crypto => decreeLacks w 31443 ∨ w.actDate < 20220101
  | .other => True

/-- 제89조 제3항 가중평균차입이자율 원칙(제19891호 부칙 제18조 제2항: 2007. 2. 28. 이후 대여·차용분). -/
def Rate2007On (w : World) : Prop := decreeHas w 19891 ∧ 20070228 ≤ w.loanDate
def Rate2007Off (w : World) : Prop := decreeLacks w 19891 ∨ w.loanDate < 20070228

/-- 당좌대출이자율 기본, 가중평균차입이자율 선택(제21302호 부칙 제16조: 2009. 2. 4. 이후 최초 신고 사업연도).
"최초로 신고하는 사업연도"는 사업연도 개시일로 근사한다(2008. 1. 1. 이후 개시면 적용, 2007. 11. 1. 이전 개시면 미적용). -/
def Rate2009On (w : World) : Prop := decreeHas w 21302 ∧ 20080101 ≤ w.fyStart
def Rate2009Off (w : World) : Prop := decreeLacks w 21302 ∨ w.fyStart ≤ 20071101

/-- 가중평균차입이자율 원칙, 당좌대출이자율 선택(제22577호 부칙 제11조: 2011. 1. 1. 이후 최초 신고 사업연도). -/
def Rate2011On (w : World) : Prop := decreeHas w 22577 ∧ 20100101 ≤ w.fyStart
def Rate2011Off (w : World) : Prop := decreeLacks w 22577 ∨ w.fyStart ≤ 20091001

/-- 제3항 제1호의2(대여기간 5년 초과 등, 제23589호 부칙 제22조: 2012. 2. 2. 이후 최초 신고분). -/
def Over5yOn (w : World) : Prop := decreeHas w 23589 ∧ 20110101 ≤ w.fyStart
def Over5yOff (w : World) : Prop := decreeLacks w 23589 ∨ w.fyStart ≤ 20101101

/-- 무주택 사용인 주택자금은 당좌대출이자율(제18174호 부칙 제2조: 2004. 1. 1. 이후 개시 사업연도). -/
def Housing2004On (w : World) : Prop := decreeHas w 18174 ∧ 20040101 ≤ w.fyStart

/-- 제3항 단서(구 제47조 제2항 단서): 법인·사업자에게 상환기간을 정해 당좌대월이자율로 약정.
[법리 overdraft_agreed] 당좌대월이자율 이상의 약정도 포함한다(2005두9415, 2006두1647).
[법리 loan_proviso] 당좌대월이자율은 대여할 때의 것이고, 그 뒤 올라도 같다(2006두1647).
단서는 대통령령 제13541호가 넣었다(부칙 제2조: 1992. 1. 1. 이후 최초 개시 사업연도). 대여일만 있으면, 사업연도가
1년을 넘지 않으므로 1993. 1. 1. 이후 대여는 그 뒤의 사업연도에 속한다. -/
def OverdraftAgreed (w : World) : Prop :=
  decreeHas w 13541 ∧ (19920101 ≤ w.fyStart ∨ 19930101 ≤ w.loanDate) ∧ w.toBusiness = true ∧ w.fixedTerm = true ∧ w.overdraftRate ≤ w.price

/-- 금전 대여·차용의 시가 이자율(제89조 제3항, 구 제47조). -/
inductive MarketRate (w : World) : Int → Prop
  /-- 2011년 체계: 당좌대출이자율을 선택했다. -/
  | electedOverdraft : Rate2011On w → w.electedOverdraft = true → MarketRate w w.overdraftRate
  /-- 2011년 체계: 대여기간 5년 초과 등. -/
  | over5y : Rate2011On w → Over5yOn w → w.over5y = true → MarketRate w w.overdraftRate
  /-- 2011년 체계 원칙: 가중평균차입이자율. -/
  | weighted2011 (r : Int) : Rate2011On w → w.electedOverdraft = false →
      (w.over5y = false ∨ Over5yOff w) → w.weightedAvgRate = some r → MarketRate w r
  /-- 2011년 체계: 가중평균차입이자율을 적용할 수 없다. -/
  | fallback2011 : Rate2011On w → w.weightedAvgRate = none → MarketRate w w.overdraftRate
  /-- 2009~2010년 체계: 가중평균차입이자율을 선택했다. -/
  | weighted2009 (r : Int) : Rate2011Off w → Rate2009On w → w.electedWeighted = true →
      w.weightedAvgRate = some r → MarketRate w r
  /-- 2009~2010년 체계 기본: 당좌대출이자율. -/
  | overdraft2009 : Rate2011Off w → Rate2009On w →
      (w.electedWeighted = false ∨ w.weightedAvgRate = none) → MarketRate w w.overdraftRate
  /-- 2007~2008년 체계: 가중평균차입이자율. -/
  | weighted2007 (r : Int) : Rate2011Off w → Rate2009Off w → Rate2007On w →
      w.weightedAvgRate = some r → MarketRate w r
  /-- 2007~2008년 체계: 가중평균차입이자율을 적용할 수 없다. -/
  | fallback2007 : Rate2011Off w → Rate2009Off w → Rate2007On w →
      w.weightedAvgRate = none → MarketRate w w.overdraftRate
  /-- 2007년 전: 당좌대월이자율보다 높은 이자율의 차입금이 있으면 그 이자율. -/
  | higher (h : Int) : Rate2011Off w → Rate2009Off w → Rate2007Off w →
      w.higherBorrowingRate = some h → w.overdraftRate ≤ h → ¬ OverdraftAgreed w →
      ¬ (Housing2004On w ∧ w.housingLoan = true) → MarketRate w h
  /-- 2007년 전 원칙: 당좌대월이자율. 그보다 높은 이자율의 차입금이 있을 때만 위 `higher`로 간다(구 제47조 제2항 본문,
  제89조 제3항 단서). 차입금 이자율이 당좌대월이자율보다 낮으면 원칙대로다. -/
  | overdraft : Rate2011Off w → Rate2009Off w → Rate2007Off w →
      (w.higherBorrowingRate = none ∨ OverdraftAgreed w ∨
        (Housing2004On w ∧ w.housingLoan = true) ∨
        (∃ h, w.higherBorrowingRate = some h ∧ h < w.overdraftRate)) → MarketRate w w.overdraftRate

/-- 차용에도 제3항의 이자율을 시가로 쓴다(대통령령 제15970호가 "대여 또는 차용"으로 정했다. 부칙 제4조 제1항:
1999. 1. 1. 이후 거래분). 그 전 구 제47조는 대여만 정했다. -/
def BorrowingRate (w : World) : Prop := NewDecree w ∨ (w.decreeBefore = none ∧ 19990101 ≤ w.loanDate)

/-- `m`이 그 거래의 시가다(제89조가 정한 방법 가운데 하나로 정해진다).
제2항은 "시가가 불분명한 경우"에 적용하므로 쓸 수 있는 비교가격이 없어야 한다. -/
inductive Market (w : World) : Int → Prop
  /-- 제1항 본문: 유사한 상황에서 특수관계인 아닌 자와 거래한 가격. [법리 comparable_fit] 시가는 일반적이고 정상적인 거래에 의하여 형성된
  객관적 교환가치이므로 그런 거래의 실례가 있으면 그 가격이 시가다(2003두12493). -/
  | comparable (c : Comparable) : ComparableOk w c → Market w c.amount
  /-- 제1항 괄호: 상장주식의 거래일 최종시세가액.
  [법리] 2007년 개정 전에도 상장주식의 시가는 특별한 사정이 없으면 거래일 종가다(2001두6715). -/
  | listedClose (v : Int) : w.asset = .listedShare → w.listedClose = some v →
      (w.dealWithControl = false ∨ decreeLacks w 31443 ∨ w.actDate < 20210217) → Market w v
  /-- 제1항 괄호 단서: 경영권 이전을 수반하면 20% 가산(제31443호 부칙 제13조: 2021. 2. 17. 이후 거래분). -/
  | listedCloseControl (v : Int) : w.asset = .listedShare → w.listedClose = some v →
      w.dealWithControl = true → decreeHas w 31443 → 20210217 ≤ w.actDate → NewDecree w →
      Market w (v * 120 / 100)
  /-- 제2항 제1호: 감정가액. -/
  | appraisal (v : Int) : (∀ c, ¬ ComparableOk w c) → AppraisalAllowed w →
      w.appraisals = [v] → Market w v
  /-- 제2항 제1호 괄호: 감정가액이 둘이면 평균(제18706호 부칙 제6조: 2005. 2. 19. 이후 거래분). -/
  | appraisalAvg (v₁ v₂ : Int) : (∀ c, ¬ ComparableOk w c) → AppraisalAllowed w →
      w.appraisals = [v₁, v₂] → decreeHas w 18706 → 20050219 ≤ w.actDate → NewDecree w →
      Market w ((v₁ + v₂) / 2)
  /-- 제2항 제2호: 상속세 및 증여세법 보충적 평가액. -/
  | supplementary (v : Int) : (∀ c, ¬ ComparableOk w c) →
      (w.appraisals = [] ∨ ¬ AppraisalAllowed w) → w.supplementary = some v →
      w.supplementaryLawful → Market w v
  /-- 제3항: 금전 대여·차용의 시가 이자율. [법리 long_loan_recheck] 변제기가 장기인 차용은 높은 이율을 유지할 특별한 사정이 없는 한
  이자를 지급할 때의 이자율과도 비교할 수 있다(2016두39573). 그때는 `overdraftRate`에 이자를 지급할 때의 이자율을 적는다. -/
  | rate (r : Int) :
      (w.form = .lending ∨ (w.form = .borrowing ∧ BorrowingRate w) ∨ w.form = .nonCollection) →
      MarketRate w r → Market w r

/-- 제88조 제3항·제4항: 차액이 3억원 이상이거나 시가의 5% 이상이어야 한다.
기준 시행 전 거래이거나 상장주식을 거래소에서 거래했으면 요구하지 않는다. -/
def GapOk (w : World) (market diff : Int) : Prop :=
  ThresholdOff w ∨ w.onExchange = true ∨ 300000000 ≤ diff * w.qty ∨ market * 5 ≤ diff * 100

/-- 거래가액이 시가보다 낮고 차액 기준을 채운다.
[법리 deal_time] 시가는 대금을 확정짓는 거래 당시의 것이다(97누15821, 2007두14978). 주식매수선택권이면 행사한 때가 아니라 부여한 때다(2010두1484).
주가가 단기간에 오를 것이 예상되는데도 행사가격에 반영하지 않은 특별한 사정이 있으면 달리 볼 수 있으나 그 예외는 나타내지 않았다. -/
def Below (w : World) : Prop := ∃ m, Market w m ∧ w.price < m ∧ GapOk w m (m - w.price)

/-- 거래가액이 시가보다 높고 차액 기준을 채운다. -/
def Above (w : World) : Prop := ∃ m, Market w m ∧ m < w.price ∧ GapOk w m (w.price - m)

/-- 거래가액이 시가보다 높다(차액 기준이 없는 호). -/
def AboveAny (w : World) : Prop := ∃ m, Market w m ∧ m < w.price

/-- 금전 대여의 약정 이자율이 제89조 제3항(구 제47조)의 이자율보다 낮고 차액 기준을 채운다. 금전 대여의 시가는 이 이자율이고
비교가격·감정가액은 쓰지 않는다(제89조 제3항 "제1항 및 제2항의 규정에 불구하고", 구 제47조 제1항·제2항). -/
def BelowRate (w : World) : Prop :=
  ∃ r, MarketRate w r ∧ w.price < r ∧ GapOk w r (r - w.price)

/-- 특수관계인에게 이익을 분여했다(제88조 제1항 제9호, 구 제46조 제2항 제9호 "기타 출자자등에게 법인의 이익을 분여하였다고 인정되는 것").
보통은 평가(`benefitConferred`)로 받는다. [법리 deposit_pledge] 정기예금을 특수관계인의 대출금 담보로 제공한 것은 이익 분여다
(2006두11224, 2006두19037). -/
def Benefit (w : World) : Prop := w.benefitConferred ∨ w.depositPledge = some true

/-- 신주의 고가인수로 실권주주에게 분여한 이익이 없다. [법리 forfeiter_benefit] 실권주주에게 이익을 분여했다는 것은 실권주주가 가지고 있던
주식의 1주당 가액이 올랐다는 뜻이다(2008두8994). [법리 negative_value_rise] 1주당 평가액이 거래 앞뒤로 모두 음수이면 절대치가 줄었어도
가액이 오른 것이 아니다(2003두4249). -/
def NoValueRise (w : World) : Prop :=
  ∃ b a, w.unitValueBefore = some b ∧ w.unitValueAfter = some a ∧ b < 0 ∧ a < 0

/-! ## 유형: 시행령 제88조 제1항 각 호 (구 시행령 제46조 제2항) -/

/-- 제88조 제1항 각 호(구 제46조 제2항 각 호)의 어느 하나에 해당한다.
* [법리 new_share] 1999년 이후 신주 고가인수는 제8호 나목으로만 부인한다(2012두23488).
* [법리 new_share_old] 구법에서는 신주 고가인수를 고가매입으로 의율한다(88누7255, 2002두7005, 2007두5363).
* [법리 claim_held] 채권 회수 지연은 채권 보유를 전제로 한다(2007두16561, 2010두4599, 2017두36045). -/
def TypeMet (w : World) : Prop :=
  match w.form with
  /- 제1호 고가매입(구 제46조 제2항 제4호), 제2호 무수익 자산 매입·비용 부담(구 제3호). 둘 다 아니어도 제9호의 이익 분여일 수 있다
     (2003두13267이 매입에 제9호를 따로 판단했다). -/
  | .purchase => Above w ∨ w.noYield ∨ Benefit w
  /- 제3호 무상·저가 양도 -/
  | .transfer => Below w
  /- 제6호 무상·저율 대부·제공(구 제46조 제2항 제7호 "무상 또는 낮은 이율"). 무상이면 시가를 따질 것 없이 해당하고(차액이 시가의 전부라
     제88조 제3항의 기준도 채운다), 금전이면 제89조 제3항의 이자율로만 비교한다. -/
  | .lending => BelowRate w ∨ w.price = 0 ∨ (w.moneyLoan ≠ some true ∧ Below w)
  /- 제7호 고율 차용·제공받음 -/
  | .borrowing => Above w
  /- 제8호 나목 신주 고가인수. [법리 new_share] 1999년 이후에는 제8호 나목으로만 부인하고 특수관계인인 다른 주주에게
     분여한 이익이 있어야 한다(2012두23488, 2013두6206, 2008두8994). [법리 new_share_old] 구법에는 제8호 나목이 없어
     고가매입으로 의율한다(88누7255, 2002두7005, 2007두5363). -/
  | .newShare => AboveAny w ∧ (OldLaw w ∨ (NewLaw w ∧ w.benefitToRelated ∧ ¬ NoValueRise w))
  /- 제8호(나목 외)·제8호의2 자본거래. 구 제46조 제2항에는 이 호가 없어 제9호의 이익 분여로 본다(2003두15249). -/
  | .capital => w.benefitToRelated ∨ (OldDecree w ∧ Benefit w)
  /- 제9호(제6호에 준함) 채권 회수 지연. [법리 claim_held] 채권 보유를 전제로 한다(2007두16561, 2010두4599, 2017두36045). -/
  | .nonCollection => w.claimHeld = true ∧ Below w
  /- 제4호 불량자산 차환·불량채권 양수 -/
  | .swap => w.badAsset
  /- 제5호 출연금 대신 부담 -/
  | .contribution => True
  /- 제9호 그 밖의 이익 분여 -/
  | .other => Benefit w

/-! ## 법 제52조 제1항 (구 법 제20조) -/

/-- 주식매수선택권 단서(대통령령 제21302호 부칙 제8조: 법률 제9267호 시행(2009. 1. 1.) 후 지급·양도·제공분). -/
def StockOptionOn (w : World) : Prop := decreeHas w 21302 ∧ 20090101 ≤ w.actDate

/-- 무주택 사용인 주택자금 단서. 대통령령 제10119호 부칙 제4조(1981. 1. 1. 이후 최초 신고 사업연도분. 1981. 1. 1.
이후 개시한 사업연도는 신고도 그 뒤다)부터 구 영 동안이다. 대통령령 제15970호에는 없고, 그 부칙 제13조 제3항이 1999. 1. 1. 현재의
대부자금만 2001. 12. 31.까지 종전대로 둔다. -/
def HousingLoanException (w : World) : Prop :=
  decreeHas w 10119 ∧ (19810101 ≤ w.filingDate ∨ 19810101 ≤ w.fyStart) ∧
    (OldDecree w ∨ (w.loanDate < 19990101 ∧ w.actDate ≤ 20011231))

/-- 법령·판례가 정한 적용 배제 사유(단서)에 해당한다.
* 제88조 제1항 제3호·제6호 단서: 주식매수선택권 행사에 따른 양도·제공.
* 제88조 제1항 제6호 단서(구 제46조 제2항 제7호의2 단서): 사택 제공.
* 구 제46조 제2항 제7호 단서: 무주택 사용인 주택자금.
* [법리 own_purpose] 비영리법인의 고유목적사업 거래에는 적용하지 않는다(2013두12645).
* [법리 housing_aid] 연고 없는 곳으로 전보된 직원에게 전세금·사택보조금을 무이자로 대여하고 지급·회수를 규정으로 통제했으면,
  실질이 부인 대상에서 빠지는 사택 제공과 같다(2004두7993, 2006두19013).
* [법리 default_rescission] 상대방의 채무불이행으로 계약을 해제한 것 자체는 특수관계인 사이라도 부당행위계산이 아니다(2005두9552).
  해제 뒤 위약금·사용이익을 정산하지 않은 것은 따로 부인할 수 있다. -/
def Excepted (w : World) : Prop :=
  (w.stockOption = true ∧ (w.form = .transfer ∨ w.form = .lending) ∧ StockOptionOn w) ∨
  (w.housingLoan = true ∧ w.form = .lending ∧ HousingLoanException w) ∨
  (w.employeeHousing = true ∧ w.form = .lending) ∨
  (w.nonprofit = true ∧ w.ownPurpose) ∨
  (w.form = .lending ∧ w.relocationHousingLoan = some true ∧ w.housingLoanControlled = some true) ∨
  w.defaultRescission = some true

/-- 부당행위계산 부인의 본문 요건을 갖췄다.
* 특수관계인과의 거래이고(법 제52조 제1항), 시행령 제88조 제1항 각 호 유형에 해당한다.
* [법리 rationality] 경제적 합리성이 없어야 한다(97누13184, 2002두1922, 2003두15249 등).
* [법리] 조세회피 의도는 요건이 아니다(97누13184). 그래서 이 정의에 나오지 않는다.

단서(`Excepted`)는 여기에 넣지 않는다. 단서가 없다는 것은 판결문에 문장이 없는 한 전제할 수 없기 때문이다.
법원이 부인을 인정한 쟁점은 `Denied w`를, 본문 요건이 빠져 부인하지 않은 쟁점은 `¬ Denied w`를,
단서로 부인하지 않은 쟁점은 `Excepted w`를 증명한다. -/
def Denied (w : World) : Prop :=
  Related w ∧ TypeMet w ∧ ¬ w.rational

/-! ## 부인의 근거 하나를 막는 규칙 (2027-01 추가)

모두 약한 목표다. 과세관청이 든 근거 하나가 서지 않는다는 것만 말하고, 다른 근거로도 부인할 수 없다는 것(`¬ Denied`)은 말하지 않는다. -/

/-- 구 시행령 제47조(대통령령 제13541호로 개정되기 전)의 인정이자 규정을 적용할 수 없다. [법리] 이 규정은 무상으로 금전을 대여한 것으로
볼 수 있는 경우의 것이어서 이자에 관한 약정이 있으면 적용될 여지가 없다(95누3589). 약정이율이 너무 낮아 제46조 제2항 제7호에 해당하는지는
따로 본다. 제13541호부터는 제47조가 저율 대여도 정하므로 이 규칙을 쓰지 않는다. -/
def Art47Inapplicable (w : World) : Prop :=
  decreeLacks w 13541 ∧ (w.form = .lending ∨ w.form = .nonCollection) ∧ w.interestAgreed = some true

/-- 비교 단위가 잘못됐다. [법리] 여러 자산을 포괄적으로 거래했으면 자산별로 거래가격과 시가를 비교할 것이 아니라 전체 거래가격과 전체 시가를
비교해야 하고(95누13296, 2013두10335), 자산별로 가격을 나누어 정했는지는 묻지 않는다(95누13296, 99두1731).
포괄적 거래인지는 사정을 보아 정하므로(99두1731) 사업이나 사업부문 전체를 넘긴 경우(95누13296의 "사업 일체")로 좁혔다.
2013두10335는 "원칙적으로"라고 했다. 전체로 비교하면 고가·저가인지는 말하지 않는다. -/
def UnitMismatch (w : World) : Prop :=
  (w.form = .purchase ∨ w.form = .transfer) ∧ w.bundleDeal = some true ∧ w.partCompared = some true

/-- 비상장주식을 순손익가치로 평가한 것을 시가로 쓸 수 없다. 평가기준일 전 3년 안에 합병이 있었으면 최근 3년간의 순손익액으로 평가하지 않는다
(구 상속세 및 증여세법 시행규칙 제17조의3 제1항 제3호, 2001. 4. 3. 신설. 2003. 12. 31. 개정 전까지만 옮겼다. 조문의 기간은 3년이 되는 날이 속하는
사업연도 개시일부터라 조금 더 길다). [법리] 완전모회사인 비상장회사가 자회사를 청산하여 모든 자산·부채를 그대로 승계한 때도
특별한 사정이 없는 한 같다(2014두14228). 평가기준일은 거래일(`actDate`)로 본다. -/
def EarningsValueBarred (w : World) : Prop :=
  w.asset = .unlistedShare ∧ w.earningsValued = some true ∧ 20010403 ≤ w.actDate ∧ w.actDate < 20040101 ∧
    (w.restructure = some .merger ∨ w.restructure = some .wholeSubAbsorbed) ∧
    ∃ d, w.restructureDate = some d ∧ d ≤ w.actDate ∧ w.actDate ≤ d + 30000

/-! ## 규칙에 관한 일반 정리 -/

/-- 경제적 합리성이 있으면 부인하지 않는다. -/
theorem not_denied_of_rational (w : World) (h : w.rational) : ¬ Denied w :=
  fun d => d.2.2 h

/-- 특수관계인과의 거래가 아니면 부인하지 않는다. -/
theorem not_denied_of_not_related (w : World) (h : ¬ Related w) : ¬ Denied w :=
  fun d => h d.1

/-- 유형에 해당하지 않으면 부인하지 않는다. -/
theorem not_denied_of_not_type (w : World) (h : ¬ TypeMet w) : ¬ Denied w :=
  fun d => h d.2.1

/-- 요건을 모두 갖추면 부인한다. -/
theorem denied_intro (w : World) (hr : Related w) (ht : TypeMet w) (hn : ¬ w.rational) : Denied w :=
  ⟨hr, ht, hn⟩

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  lawBefore := none
  decreeBefore := none
  fyStart := 20000101
  filingDate := 20000101
  actDate := 20000101
  nonprofit := false
  form := .other
  price := 0
  qty := 1
  onExchange := false
  employeeHousing := false
  housingLoan := false
  stockOption := false
  claimHeld := true
  tiesFromTaxpayer := []
  tiesFromCounterparty := []
  asset := .other
  comparables := []
  listedClose := none
  dealWithControl := false
  appraisals := []
  supplementary := none
  loanDate := 20000101
  overdraftRate := 0
  weightedAvgRate := none
  higherBorrowingRate := none
  toBusiness := false
  fixedTerm := false
  electedOverdraft := false
  electedWeighted := false
  over5y := false
  interestAgreed := none
  bundleDeal := none
  partCompared := none
  restructure := none
  restructureDate := none
  earningsValued := none
  moneyLoan := none
  depositPledge := none
  relocationHousingLoan := none
  housingLoanControlled := none
  defaultRescission := none
  unitValueBefore := none
  unitValueAfter := none
  rational := False
  ownPurpose := False
  noYield := False
  badAsset := False
  benefitToRelated := False
  benefitConferred := False
  comparableFit := fun _ => False
  supplementaryLawful := False

end VJK.CIT52

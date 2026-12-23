import VerifiedJudgeKr.Basic

/-!
# 자본거래 등에 따른 이익의 증여 (명제 규칙)

상속세 및 증여세법 제38조, 제39조, 제39조의2, 제39조의3, 제40조, 구 제41조(현행 제45조의5), 제41조의3, 제41조의5,
제42조, 제42조의2, 제42조의3, 제45조의3과 그 시행령. 조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는
`data/statutes/상속세및증여세법/`의 `index.tsv`와 `docs/gift38/rules.json`, 버전표는 `docs/gift38/versions.md`에 있다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것. 날짜, 금액, 지분율, 거래 형태,
   처분이 근거로 삼은 조문 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드와 `rules.json`의 `evaluative` 목록): 원자 사실로 풀지 못한 판단.
   판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓸 수 있다.
3. **법령 규칙**(이 파일의 `def`): 조문을 옮긴 명제. 판례 법리에서 온 요건은 `[법리]`로 표시하고 출처 판결을
   `rules.json`의 `doctrines`에 적는다.

판례 파일(`Gift/CapitalDeal/Cases/`)은 `Findings w`와 `Assessments w`에서 `Taxable w`(처분 근거 규정의 본문 요건을
갖췄다), `¬ Taxable w`, 또는 `Excepted w`(단서·제외 규정에 해당한다)를 증명한다. 사람 검토 전이다.

옮기지 않은 요건과 확인하지 못한 점은 `docs/gift38/rules_notes.md`에 적었다.
-/

namespace VJK.Gift.CapitalDeal

/-! ## 원자 사실의 어휘 -/

/-- 과세관청이 처분의 근거로 삼은 규정(처분의 내용이므로 사실이다). -/
inductive Basis
  /-- 법 제38조(합병). -/
  | merger
  /-- 법 제39조(증자). 1997. 11. 10.~2000. 12. 31.의 구 법 제42조·구 시행령 제31조의2(고가 발행·직접배정)를 포함한다. -/
  | increase
  /-- 법 제39조의2(감자). 2000. 12. 31.까지는 구 법 제39조 제1항 제2호. -/
  | reduction
  /-- 법 제39조의3(현물출자). -/
  | inKind
  /-- 법 제40조(전환사채 등). -/
  | convertible
  /-- 구 법 제41조, 법 제45조의5(특정법인과의 거래). -/
  | specificCorp
  /-- 법 제41조의3(주식 상장 이익). -/
  | listing
  /-- 법 제41조의5(합병에 따른 상장 이익). -/
  | mergerListing
  /-- 구 법 제42조 제1항 제1호, 법 제42조 제1항 제1호·제2호(재산 사용). -/
  | propertyUse
  /-- 구 법 제42조 제1항 제2호, 법 제42조 제1항 제3호·제4호(용역 제공). -/
  | service
  /-- 구 법 제42조 제1항 제3호, 법 제42조의2(자본 증감·조직 변경 등). -/
  | reorg
  /-- 구 법 제42조 제4항, 법 제42조의3(재산 취득 후 재산가치 증가). -/
  | valueRise
  /-- 법 제45조의3(특수관계법인과의 거래). -/
  | relatedSales
  /-- 법 제35조(저가양수·고가양도). 이 영역에서는 적용 조문 선택만 본다. -/
  | lowHighTransfer
  /-- 구 법 제2조 제3항, 법 제4조 제1항 등 일반 규정(증여 개념). -/
  | general
  deriving Repr, DecidableEq

/-- 문제된 거래의 형태(사실). 어느 규정의 거래에 해당하는지는 `Fits`가 정한다. -/
inductive Deal
  /-- 합병(분할합병 포함). -/
  | merger
  /-- 유상증자(신주 발행·인수). -/
  | paidInIncrease
  /-- 감자(주식 소각). -/
  | capReduction
  /-- 현물출자. -/
  | inKind
  /-- 전환사채·신주인수권부사채·신주인수권증권의 인수·취득. -/
  | cbAcquire
  /-- 전환사채 등에 의한 주식 전환·교환·인수(신주인수권 행사). -/
  | cbConvert
  /-- 전환사채 등의 양도. -/
  | cbTransfer
  /-- 법인이 그 주주의 상대방과 한 거래(재산 증여·무상제공, 채무 면제, 저가·고가 거래 등). 세부는 `corpAct`. -/
  | corpDeal
  /-- 취득한 주식의 상장. -/
  | shareListing
  /-- 취득한 주식 발행법인과 주권상장법인의 합병. -/
  | listedMerger
  /-- 타인 재산(부동산·금전 제외)의 사용. -/
  | propertyUse
  /-- 용역의 제공. -/
  | service
  /-- 금전의 대여. -/
  | moneyLoan
  /-- 상법상 주식의 포괄적 교환·이전. -/
  | shareExchange
  /-- 사업의 양수·양도. -/
  | bizTransfer
  /-- 사업 교환. -/
  | bizExchange
  /-- 법인의 조직 변경. -/
  | orgChange
  /-- 재산(주식 포함)의 양도·양수. -/
  | transfer
  /-- 재산 취득 뒤 그 가치를 높이는 사유의 발생. 세부는 `riseCause`. -/
  | valueRiseEvent
  /-- 법인의 특수관계법인에 대한 매출. -/
  | relatedSales
  /-- 그 밖의 거래. -/
  | other
  deriving Repr, DecidableEq

/-- 그 규정이 정한 두 당사자 사이의 관계(사실). 구 시행령 제19조 제2항, 시행령 제12조의2(2012. 2. 2.~),
시행령 제2조의2(2016. 2. 5.~). 여기 적은 것은 모든 판에서 특수관계인 것뿐이다. 그 밖의 관계는 `relatedHeld`. -/
inductive Tie
  /-- 직계존속·직계비속. -/
  | lineal
  /-- 배우자. -/
  | spouse
  /-- 형제자매. -/
  | sibling
  /-- 사용인(임원, 상업사용인, 그 밖에 고용계약관계에 있는 자). -/
  | employee
  /-- 본인과 친족·사용인이 `permille`‰를 출자한 법인. -/
  | investee (permille : Option Nat)
  deriving Repr, DecidableEq

/-- 증자에서 신주가 배정된 방식(법 제39조 제1항 각 목). -/
inductive Allot
  /-- 실권주를 배정했다(가목). -/
  | reallot
  /-- 실권주를 배정하지 않았다(나목). -/
  | noReallot
  /-- 주주가 아닌 자가 직접 배정받았다(제3자 배정, 다목). -/
  | direct
  /-- 주주가 균등한 조건으로 배정받을 수를 넘어 직접 배정받았다(2015년까지 다목, 2016년부터 라목). -/
  | excess
  deriving Repr, DecidableEq

/-- 특정법인과 한 거래의 종류(구 법 제41조 제1항 각 호, 법 제45조의5 제1항 각 호). -/
inductive CorpAct
  /-- 재산의 증여. -/
  | gift
  /-- 재산·용역의 무상 제공(금전 무상대부 포함). -/
  | freeUse
  /-- 채무의 면제·인수·변제. -/
  | debtRelief
  /-- 낮은 대가로 양도·제공. -/
  | lowPrice
  /-- 높은 대가로 양도·제공. -/
  | highPrice
  /-- 그 밖. -/
  | other
  deriving Repr, DecidableEq

/-- 상장·합병 상장 이익에서 주식을 취득한 경위(법 제41조의3 제1항·제2항·제7항, 구 제41조의3 제1항·제6항). -/
inductive Acq
  /-- 최대주주등으로부터 증여받았다. -/
  | giftFromMajor
  /-- 최대주주등으로부터 유상으로 취득했다. -/
  | boughtFromMajor
  /-- 최대주주등으로부터 증여받은 재산으로 최대주주등 아닌 자로부터 취득했다. -/
  | boughtWithGift
  /-- 위와 같이 증여받거나 취득한 주식에 기초해 배정받은 신주(무상·유상). -/
  | newOnPrior
  /-- 최대주주등으로부터 증여받은 재산으로 인수한 신주. -/
  | newWithGift
  /-- 증여받거나 취득한 주식에 기초하지 않고 증여받은 재산과도 관계없이 인수·배정받은 신주. -/
  | newUnrelated
  /-- 법인 설립 때 발기인으로서 인수했다. -/
  | incorporation
  /-- 그 밖. -/
  | other
  deriving Repr, DecidableEq

/-- 법 제40조 제1항의 목(처분이 적용했거나 그 거래를 규율하는 목). -/
inductive CbClause
  /-- 제1호 가목, 제2호 가목: 특수관계인으로부터 취득. -/
  | fromRelated
  /-- 제1호 나목, 제2호 나목: 최대주주나 그 특수관계인인 주주가 발행법인으로부터 초과 인수. -/
  | holderExcess
  /-- 제1호 다목, 제2호 다목: 최대주주의 특수관계인으로서 주주 아닌 자가 발행법인으로부터 인수. -/
  | relatedNonHolder
  /-- 제2호 라목: 교부받은 주식가액이 전환가액보다 낮아 특수관계인이 얻은 이익. -/
  | conversionLoss
  /-- 제3호: 특수관계인에게 시가보다 높게 양도. -/
  | transferHigh
  deriving Repr, DecidableEq

/-- 재산가치 증가 규정에서 재산을 취득한 경위(구 법 제42조 제4항 각 호, 법 제42조의3 제1항 각 호). -/
inductive RiseAcq
  /-- 특수관계인으로부터 증여받았다. -/
  | giftFromRelated
  /-- 특수관계인으로부터 공표되지 않은 내부 정보를 받아 유상으로 취득했다. -/
  | insiderInfo
  /-- 특수관계인으로부터 증여받거나 차입한 자금, 특수관계인 재산을 담보로 차입한 자금으로 취득했다. -/
  | fundsFromRelated
  /-- 그 밖. -/
  | other
  deriving Repr, DecidableEq

/-- 재산가치를 높인 사유(구 법 제42조 제4항, 시행령 제32조의3 제1항). -/
inductive RiseCause
  /-- 개발사업의 시행. -/
  | development
  /-- 형질변경. -/
  | landChange
  /-- 공유물 분할. -/
  | partition
  /-- 사업의 인가·허가. -/
  | permit
  /-- 그 밖(공장 건물 신축 등). -/
  | other
  deriving Repr, DecidableEq

/-- 수혜법인의 규모(법 제45조의3 제1항 제1호). -/
inductive FirmSize
  | small
  | medium
  | large
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다. -/
structure World where
  -- 조문 버전을 정하는 사실
  /-- 판결문이 "구 상속세 및 증여세법(… 법률 제n호로 개정되기 전의 것)"이라고 적은 n. 표기가 없으면 `none`. -/
  lawBefore : Option Nat
  /-- 판결문이 "구 상속세 및 증여세법 시행령(… 대통령령 제n호로 개정되기 전의 것)"이라고 적은 n. -/
  decreeBefore : Option Nat
  /-- 증여일(합병등기일, 주금납입일, 거래일, 주식전환일, 사업연도 종료일 등 그 규정이 정한 날). -/
  giftDate : Date
  -- 처분과 거래
  basis : Basis
  deal : Deal
  -- 당사자
  /-- 그 규정이 정한 두 당사자 사이의 관계. 규정별 당사자는 `Req`의 주석에 적었다. -/
  ties : List Tie
  /-- 대주주 판정: 본인과 특수관계인의 지분율(천분율). -/
  holderPermille : Option Nat
  /-- 대주주 판정: 소유 주식의 액면가액 합계(원). -/
  holderPar : Option Int
  -- 가액
  /-- 대가: 신주 1주당 인수가액, 소각·양도 대가, 재산 사용·용역의 대가, 전환가액 등. -/
  price : Option Int
  /-- 시가(법 제60조·제63조 평가액): 신주·주식 1주당 가액, 재산 사용·용역의 시가, 교부받은 주식의 1주당 가액 등. -/
  market : Option Int
  /-- 거래 전 1주당 평가가액. -/
  valueBefore : Option Int
  /-- 거래 후 1주당 평가가액. -/
  valueAfter : Option Int
  /-- 처분이 이익으로 본 1주당 가액 증가분(다투어진 부분이 따로 있으면 그 부분 포함). -/
  taxedPerShare : Option Int
  /-- 그 규정의 기준금액과 견주는 이익(원). 합병은 합병당사법인별 대주주 합병차익, 특정법인은 주주별 이익. -/
  gain : Option Int
  /-- 그 규정의 비율 기준과 견주는 비율(천분율). 예: 1주당 차액 ÷ 합병 후 1주당 평가가액. -/
  gapPermille : Option Nat
  -- 증자
  allot : Allot
  /-- 발행법인이 주권상장법인(협회등록·코스닥상장법인 포함)이다. -/
  issuerListed : Bool
  /-- 50인 이상에게 청약을 권유하는 유가증권의 모집으로 배정했다. -/
  publicOffering : Bool
  /-- 유가증권 발행규정이 정한 할인율 한도를 넘는 할인율로 발행가액을 정했다. -/
  discountOverLimit : Bool
  -- 특정법인
  corpAct : CorpAct
  /-- 증여일이 속하는 사업연도 전 2년 내 사업연도부터 계속 결손금이 있다(2년 이상 계속 결손). -/
  lossTwoYears : Bool
  /-- 휴업·폐업 중이다. -/
  dormant : Bool
  /-- 이월결손금이 있다. -/
  carryoverLoss : Bool
  /-- 증여일이 속하는 사업연도 개시일부터 증여일까지 손금이 익금(그 증여 등을 익금에 넣기 전)을 넘는다. -/
  lossToGiftDate : Bool
  /-- 지배주주와 그 친족의 주식보유비율(천분율). -/
  controlPermille : Option Nat
  -- 상장·합병 상장 이익, 재산가치 증가
  acq : Acq
  /-- 주식·재산을 증여받거나 취득한 날. -/
  acqDate : Option Date
  /-- 상장일, 합병등기일, 재산가치증가사유 발생일. -/
  eventDate : Option Date
  riseAcq : RiseAcq
  riseCause : RiseCause
  -- 전환사채 등
  cbClause : CbClause
  /-- 전환사채 등을 발행법인으로부터 직접 인수·취득했다. -/
  cbFromIssuer : Bool
  /-- 인수·취득자가 발행법인의 주주다. -/
  acquirerIsHolder : Bool
  /-- 인수·취득자가 발행법인의 최대주주다. -/
  acquirerIsLargest : Bool
  /-- 소유주식 수에 비례해 균등한 조건으로 배정받을 수를 넘어 인수·취득했다. -/
  cbExcess : Bool
  -- 특수관계법인과의 거래
  firmSize : FirmSize
  /-- 특수관계법인거래비율(천분율). -/
  tradePermille : Option Nat
  /-- 지배주주(또는 그 친족)의 수혜법인 주식보유비율(천분율). -/
  holdPermille : Option Nat
  /-- 수혜법인의 세후영업이익(원). -/
  afterTaxProfit : Option Int
  -- 평가적 원시 술어
  /-- [평가] 그 규정이 정한 두 당사자가 (`ties`에 적은 관계 밖의) 특수관계에 있다. -/
  relatedHeld : Prop
  /-- [평가] 거래의 관행상 정당한 사유가 있다(구 법 제42조 제3항, 법 제42조 제3항, 제42조의2 제2항). -/
  justCause : Prop
  /-- [평가] 간주모집(구 증권거래법 시행령 제2조의4 제4항, 자본시장법 시행령 제11조 제3항)으로 배정했다. -/
  deemedOffering : Prop
  /-- [평가] 전환사채 등을 자본시장법 제9조 제12항의 인수인으로부터 인수·취득했다. -/
  viaUnderwriter : Prop
  /-- [평가] 열거되지 않은 거래가 "사업양수도·조직변경 등"(구 법 제42조 제1항 제3호, 법 제42조의2)에 든다. -/
  reorgLike : Prop
  /-- [평가] 열거되지 않은 사유가 재산가치증가사유에 든다(시행령 제32조의3 제1항 제4호 등). -/
  riseLike : Prop
  /-- [평가] 직업·연령·소득·재산상태로 보아 자력으로 그 행위를 할 수 없다(법 제42조의3 제1항). -/
  lacksMeans : Prop
  /-- [평가] 열거되지 않은 거래가 특정법인과의 유사 거래에 든다(구 법 제41조 제1항 제4호, 법 제45조의5 제1항 제4호). -/
  similarCorpDeal : Prop
  /-- [평가] 일반 규정의 증여 개념에 들어맞는다(구 법 제2조 제3항, 법 제2조 제6호·제4조 제1항). -/
  giftConcept : Prop
  /-- [평가] 법 제35조의 요건을 갖췄다(저가양수·고가양도. `docs/gift35` 영역). -/
  art35Met : Prop
  /-- [평가] 법 제45조의3 제1항 제1호 나목 2)(정상거래비율의 3분의 2 초과와 매출액 기준)에 해당한다. -/
  largeAltMet : Prop

/-! ## 조문 버전

판결문에 "제n호로 개정되기 전의 것" 표기가 있으면 그 공포번호로, 없으면 증여일로 버전을 고른다.
각 개정 법률·시행령 부칙의 일반적 적용례는 "시행 후 최초로 증여하는 분부터"다(`docs/gift38/versions.md` §2).
선고일은 쓰지 않는다. -/

/-- 법률 개정 `n`(공포번호, 시행일 `eff`)이 적용된다. -/
def lawOn (w : World) (n : Nat) (eff : Date) : Prop :=
  match w.lawBefore with
  | some m => n < m
  | none => eff ≤ w.giftDate

/-- 법률 개정 `n` 전의 법이 적용된다. -/
def lawOff (w : World) (n : Nat) (eff : Date) : Prop :=
  match w.lawBefore with
  | some m => m ≤ n
  | none => w.giftDate < eff

/-- 시행령 개정 `n`(대통령령 공포번호, 시행일 `eff`)이 적용된다. -/
def decreeOn (w : World) (n : Nat) (eff : Date) : Prop :=
  match w.decreeBefore with
  | some m => n < m
  | none => eff ≤ w.giftDate

/-- 시행령 개정 `n` 전의 영이 적용된다. -/
def decreeOff (w : World) (n : Nat) (eff : Date) : Prop :=
  match w.decreeBefore with
  | some m => m ≤ n
  | none => w.giftDate < eff

/-! ## 공통 요건 -/

/-- 관계 하나가 특수관계에 해당한다. 친족·사용인은 모든 판에서 해당하고, 출자 법인은 30% 이상이어야 한다
(구 시행령 제19조 제2항, 시행령 제12조의2 제1항, 시행령 제2조의2 제1항 제1호·제2호·제6호). -/
def TieOk : Tie → Prop
  | .lineal | .spouse | .sibling | .employee => True
  | .investee p =>
    (match p with
     | some p => 300 ≤ p
     | none => False)

/-- 그 규정이 정한 두 당사자가 특수관계에 있다. -/
def Related (w : World) : Prop :=
  (∃ t, t ∈ w.ties ∧ TieOk t) ∨ w.relatedHeld

/-- 대주주등(시행령 제28조 제2항): 본인과 특수관계인의 지분이 1% 이상이거나 액면가액이 3억원 이상이다. -/
def Major (w : World) : Prop :=
  (∃ p, w.holderPermille = some p ∧ 10 ≤ p) ∨ (∃ a, w.holderPar = some a ∧ 300000000 ≤ a)

/-- 대가가 시가보다 낮다. -/
def Below (w : World) : Prop := ∃ p m, w.price = some p ∧ w.market = some m ∧ p < m

/-- 대가가 시가보다 높다. -/
def Above (w : World) : Prop := ∃ p m, w.price = some p ∧ w.market = some m ∧ m < p

/-- 이익이 `amt`원 이상이거나 비율이 30% 이상이다(각 시행령의 금액·비율 기준). -/
def AmountOrRatio (w : World) (amt : Int) : Prop :=
  (∃ g, w.gain = some g ∧ amt ≤ g) ∨ (∃ r, w.gapPermille = some r ∧ 300 ≤ r)

/-- 거래 전·후 1주당 가액이 모두 영 이하다. -/
def BothNonPos (w : World) : Prop :=
  ∃ b a, w.valueBefore = some b ∧ w.valueAfter = some a ∧ b ≤ 0 ∧ a ≤ 0

/-- 시가와 대가의 차액이 시가의 30% 이상이거나 3억원 이상이다(시행령 제34조의5 제7항의 "현저히 낮은·높은 대가"). -/
def MarkedGap (w : World) : Prop :=
  ∃ p m, w.price = some p ∧ w.market = some m ∧
    ((p < m ∧ (m * 30 ≤ (m - p) * 100 ∨ 300000000 ≤ m - p)) ∨
     (m < p ∧ (m * 30 ≤ (p - m) * 100 ∨ 300000000 ≤ p - m)))

/-! ## 규정이 있던 시기와 거래 형식 -/

/-- 그 규정이 증여일에 있었다(`docs/gift38/versions.md` §2).
* 합병·증자·감자·전환사채·특정법인: 1997. 1. 1.(법률 제5193호 전부개정)부터. 그 전(구 상속세법)은 이 파일 밖이다.
* 상장 이익: 2000. 1. 1.(법률 제6048호). 합병 상장 이익: 2003. 1. 1.(법률 제6780호).
* 현물출자, 재산사용·용역, 자본 증감·조직변경, 재산가치 증가: 2004. 1. 1.(법률 제7010호).
* 특수관계법인과의 거래: 2012. 1. 1.(법률 제11130호). -/
def InForce (b : Basis) (w : World) : Prop :=
  match b with
  | .merger | .increase | .reduction | .convertible | .specificCorp => lawOn w 5193 19970101
  | .listing => lawOn w 6048 20000101
  | .mergerListing => lawOn w 6780 20030101
  | .inKind | .propertyUse | .service | .reorg | .valueRise => lawOn w 7010 20040101
  | .relatedSales => lawOn w 11130 20120101
  | .lowHighTransfer | .general => True

/-- 문제된 거래가 그 규정이 정한 거래다.
* [법리] 주식의 포괄적 교환에는 제39조(증자)·제35조(고가양도)가 아니라 구 제42조 제1항 제3호(현행 제42조의2)를
  적용한다(2011두23047, 2012두6797, 2012두27787). `Deal.shareExchange`는 `increase`·`lowHighTransfer`에 맞지 않는다.
* [법리] 금전의 무상대여는 구 제42조 제1항 제2호의 용역 제공이 아니다(2014두37924). `Deal.moneyLoan`은 `service`에 맞지 않는다.
* 구 제42조 제1항 제3호 전단(2004~2015년)은 출자·감자, 합병·분할, 전환사채 등에 의한 주식 전환 등 법인의 자본을
  늘리거나 줄이는 거래도 든다. 2016년부터 제42조의2는 포괄적 교환·이전, 사업 양수도, 사업 교환, 조직 변경 "등"이다.
  열거 밖의 거래는 법원의 판단(`reorgLike`)이 있어야 한다. -/
def Fits (b : Basis) (w : World) : Prop :=
  match b with
  | .merger => w.deal = .merger
  | .increase => w.deal = .paidInIncrease
  | .reduction => w.deal = .capReduction
  | .inKind => w.deal = .inKind
  | .convertible => w.deal = .cbAcquire ∨ w.deal = .cbConvert ∨ w.deal = .cbTransfer
  | .specificCorp => w.deal = .corpDeal
  | .listing => w.deal = .shareListing
  | .mergerListing => w.deal = .listedMerger
  | .propertyUse => w.deal = .propertyUse
  | .service => w.deal = .service
  | .reorg =>
    w.deal = .shareExchange ∨ w.deal = .bizTransfer ∨ w.deal = .bizExchange ∨ w.deal = .orgChange ∨
    (lawOff w 13557 20160101 ∧
      (w.deal = .paidInIncrease ∨ w.deal = .capReduction ∨ w.deal = .merger ∨ w.deal = .inKind ∨
        w.deal = .cbConvert)) ∨
    w.reorgLike
  | .valueRise => w.deal = .valueRiseEvent
  | .relatedSales => w.deal = .relatedSales
  | .lowHighTransfer => w.deal = .transfer
  | .general => True

/-! ## 증자: 법 제39조, 시행령 제29조 -/

/-- 고가 발행·직접배정 유형이 있던 시기(구 시행령 제31조의2 신설, 대통령령 제15509호: 1997. 11. 10.). -/
def IncreaseExtOn (w : World) : Prop := decreeOn w 15509 19971110

/-- 증자 실권주 미배정·감자의 금액 기준: 1억원, 2004. 1. 1.부터 3억원(대통령령 제18177호). 비율 기준은 30%. -/
def Threshold2004 (w : World) : Prop :=
  (decreeOff w 18177 20040101 ∧ AmountOrRatio w 100000000) ∨
  (decreeOn w 18177 20040101 ∧ AmountOrRatio w 300000000)

/-- 법 제39조 제1항 각 호·목의 본문 요건. 특수관계의 당사자는 신주 인수 포기자(기존 주주)와 인수자다.
* 가목(실권주 배정): 저가면 특수관계·기준금액을 묻지 않는다. 고가(제2호 가목)는 특수관계.
* 나목(실권주 미배정): 특수관계, 30% 또는 1억원(2004년부터 3억원) 이상(시행령 제29조 제2항 제2호·제4호).
* 다목·라목(직접배정·초과배정): 저가는 2001. 1. 1.(법률 제6301호)부터 특수관계를 묻지 않고, 그 전(구 시행령
  제31조의2 제1항 제3호)에는 특수관계가 필요했다. 고가(제2호 다목·라목)는 특수관계.
모집방법 배정 제외(가목 괄호)와 "증자 전·후 1주당 가액이 모두 영 이하"(시행령 제29조 제2항 단서)는 `Excepted`에 있다. -/
def IncreaseReq (w : World) : Prop :=
  match w.allot with
  | .reallot => Below w ∨ (Above w ∧ IncreaseExtOn w ∧ Related w)
  | .noReallot => (Below w ∨ (Above w ∧ IncreaseExtOn w)) ∧ Related w ∧ Threshold2004 w
  | .direct | .excess =>
    (Below w ∧ IncreaseExtOn w ∧ (lawOn w 6301 20010101 ∨ Related w)) ∨
    (Above w ∧ IncreaseExtOn w ∧ Related w)

/-- 법 제39조 제1항 제1호 가목 괄호: 주권상장법인이 유가증권의 모집방법으로 배정하면 "배정"에서 빠진다.
실권주 배정에는 처음부터, 직접배정·초과배정에는 2001. 1. 1.(법률 제6301호 "이하 이 항에서 같다")부터 적용한다.
* [법리] 모집방법에는 간주모집도 포함된다(2011두198, 2012두25712). 2016. 2. 5.부터는 시행령 제29조 제3항
  (대통령령 제26960호)이 간주모집을 제외 대상에서 뺐으므로 그 전 증여분에만 적용한다.
* [법리] 유가증권 발행규정의 할인율 한도를 넘겨 배정했으면 간주모집 요건을 채워도 모집방법이 아니다(2014두14976). -/
def OfferingExcluded (w : World) : Prop :=
  w.basis = .increase ∧ Below w ∧
  (w.allot = .reallot ∨ ((w.allot = .direct ∨ w.allot = .excess) ∧ lawOn w 6301 20010101)) ∧
  w.issuerListed = true ∧
  (w.publicOffering = true ∨
    (decreeOff w 26960 20160205 ∧ w.deemedOffering ∧ w.discountOverLimit = false))

/-! ## 특정법인: 구 법 제41조, 법 제45조의5 -/

/-- 특정법인이다.
* 2002. 12. 31.까지: 2년 이상 계속 결손금이 있거나 휴업·폐업 중인 법인(구 시행령 제31조 제1항, 법률 제6048호).
* 2003. 1. 1.(법률 제6780호)부터: 결손금이 있거나 휴업·폐업 중인 법인.
  [법리] 이월결손금이 없으면 증여일이 속하는 사업연도 개시일부터 증여일까지 손금이 익금을 넘어야 한다(2014두5392).
  2008두6813은 증여일이 속하는 사업연도의 결손금이 있는 법인도 해당한다고만 했다.
* 2014. 1. 1.(법률 제12168호)부터: 지배주주와 그 친족의 주식보유비율이 50% 이상인 법인을 더한다.
* 2020. 1. 1.(법률 제16846호)부터: 지배주주등의 주식보유비율이 30% 이상인 법인. -/
def SpecCorp (w : World) : Prop :=
  (lawOff w 6780 20030101 ∧ (w.lossTwoYears = true ∨ w.dormant = true)) ∨
  (lawOn w 6780 20030101 ∧ lawOff w 16846 20200101 ∧
    (w.dormant = true ∨ w.carryoverLoss = true ∨ w.lossToGiftDate = true)) ∨
  (lawOn w 12168 20140101 ∧ lawOff w 16846 20200101 ∧ ∃ c, w.controlPermille = some c ∧ 500 ≤ c) ∨
  (lawOn w 16846 20200101 ∧ ∃ c, w.controlPermille = some c ∧ 300 ≤ c)

/-- 특정법인과 한 거래가 각 호의 거래다. 저가·고가는 "현저히" 낮거나 높아야 한다. -/
def SpecDeal (w : World) : Prop :=
  match w.corpAct with
  | .gift | .freeUse | .debtRelief => True
  | .lowPrice | .highPrice => MarkedGap w
  | .other => w.similarCorpDeal

/-- 주주가 얻은 이익: 처분이 본 1주당 증가분이 거래 전·후 1주당 가액의 실제 증가분 안에 있다.
* [법리] "증가된 1주당 가액"은 거래 전·후 주식가액을 비교해 산정하고, 전·후 모두 부수이면 증가분이 없다
  (2003두4249, 2006두19693 전원합의체).
* [법리] 거래 전 가액이 부수이면 0원으로 보고, 부수의 절대치가 줄어든 부분은 이익이 아니다(2004두4727, 2004두4734). -/
def ShareGain (w : World) : Prop :=
  ∃ b a t, w.valueBefore = some b ∧ w.valueAfter = some a ∧ w.taxedPerShare = some t ∧
    0 < t ∧ t ≤ a - (if b < 0 then 0 else b)

/-- 특정법인 주주의 이익 요건.
* 2009. 12. 31.까지(법률 제9916호 전): 주주가 실제로 얻은 이익(`ShareGain`). 법인이 얻은 이익에 지분율을 곱하게 한
  2003. 12. 30. 개정 시행령 제31조 제6항은 무효다(2006두19693 전원합의체, 2008두747).
* [법리] 2010. 1. 1.~2016. 2. 4.: 시행령 제31조 제6항(2014년 개정 전·후)이 무효여서 모법만으로는 과세할 수 없다
  (2015두45700 전원합의체, 2019두35695 전원합의체, 2021두33937). 2016. 2. 5. 전 증여분에는 시행령 제34조의4도
  적용되지 않는다(2019두39635). 그래서 이 기간에는 채울 수 있는 이익 요건이 없다.
* 2016. 2. 5.(대통령령 제26960호)부터: 주주별 증여의제이익이 1억원 이상(시행령 제34조의4 제5항, 제34조의5 제5항). -/
def SpecGain (w : World) : Prop :=
  (lawOff w 9916 20100101 ∧ ShareGain w) ∨
  (decreeOn w 26960 20160205 ∧ ∃ g, w.gain = some g ∧ 100000000 ≤ g)

/-! ## 상장·합병 상장 이익: 법 제41조의3, 제41조의5 -/

/-- 주식 취득 경위가 규정이 정한 것이다.
* [법리] "신주"에는 당초 증여·취득한 주식에 기초한 무상·유상 신주(2013두14559)와 증여받은 재산으로 인수한
  유상신주(2020두52405)가 들고, 그런 기초 없이 증여받은 재산과도 관계없이 인수한 신주는 들지 않는다(2016두55926).
* [법리] 법인 설립 때 발기인의 주식 인수는 규정이 정한 취득이 아니다(2015두40941, 2015두41821). -/
def AcqFits (w : World) : Prop :=
  match w.acq with
  | .giftFromMajor | .boughtFromMajor | .boughtWithGift | .newOnPrior | .newWithGift => True
  | .newUnrelated | .incorporation | .other => False

/-- 취득일부터 `years`년 안에 사건(상장, 합병등기, 재산가치증가사유)이 생겼다. -/
def Within (w : World) (years : Nat) : Prop :=
  ∃ a e, w.acqDate = some a ∧ w.eventDate = some e ∧ e ≤ a + years * 10000

/-- 기간 요건.
* 상장 이익: 2002. 12. 31.까지 취득분 3년, 2003. 1. 1. 이후 취득분 5년(법률 제6780호 부칙 제6조).
* 합병 상장 이익: 2003년 취득분 3년, 2004. 1. 1. 이후 취득분 5년(법률 제7010호 부칙 제7조).
* 재산가치 증가: 5년. -/
def Timely (w : World) : Prop :=
  match w.basis with
  | .listing => (∃ a, w.acqDate = some a ∧ a < 20030101 ∧ Within w 3) ∨
      (∃ a, w.acqDate = some a ∧ 20030101 ≤ a ∧ Within w 5)
  | .mergerListing => (∃ a, w.acqDate = some a ∧ a < 20040101 ∧ Within w 3) ∨
      (∃ a, w.acqDate = some a ∧ 20040101 ≤ a ∧ Within w 5)
  | .valueRise => Within w 5
  | _ => True

/-- 상장 이익의 금액 기준: 5억원, 2004. 1. 1.부터 3억원(시행령 제31조의6, 제31조의3 제3항). 비율 기준은 30%. -/
def ListingThreshold (w : World) : Prop :=
  (decreeOff w 18177 20040101 ∧ AmountOrRatio w 500000000) ∨
  (decreeOn w 18177 20040101 ∧ AmountOrRatio w 300000000)

/-! ## 전환사채 등: 법 제40조 -/

/-- 발행법인으로부터 인수·취득했다(인수인으로부터 인수·취득한 경우 포함: 제1호 나목 괄호).
[법리] 인수인은 자본시장법 제9조 제12항의 인수인이고, 투자자의 지위에서 취득한 자는 인수인이 아니다
(2017두52030, 2017두55268, 2017두57899 등). 그 판단은 `viaUnderwriter`로 받는다. -/
def FromIssuer (w : World) : Prop := w.cbFromIssuer = true ∨ w.viaUnderwriter

/-- 법 제40조 제1항 각 목의 본문 요건. 특수관계의 당사자는 가목·제3호는 양도인과 취득자, 나목·다목은 발행법인의
최대주주와 인수·취득자, 라목은 주식을 교부받은 자와 이익을 얻은 자다. 제2호에서 `price`는 전환가액, `market`은
교부받은 주식의 가액이다. -/
def ConvReq (w : World) : Prop :=
  match w.cbClause with
  | .fromRelated => Related w ∧ Below w
  | .holderExcess =>
    (w.acquirerIsLargest = true ∨ (Related w ∧ w.acquirerIsHolder = true)) ∧ FromIssuer w ∧
      w.cbExcess = true ∧ Below w
  | .relatedNonHolder => Related w ∧ w.acquirerIsHolder = false ∧ FromIssuer w ∧ Below w
  | .conversionLoss => Related w ∧ Above w
  | .transferHigh => Related w ∧ Above w

/-! ## 재산사용·용역, 자본 증감·조직변경, 재산가치 증가 -/

/-- 구 법 제42조 제3항, 법 제42조 제3항, 제42조의2 제2항: 특수관계인이 아닌 자 사이의 거래에는 거래의 관행상
정당한 사유가 없는 경우에만 적용한다. -/
def RelatedOrNoCause (w : World) : Prop := Related w ∨ ¬ w.justCause

/-- 재산사용·용역의 이익(구 법 제42조 제1항 제1호·제2호, 법 제42조 제1항): 시가와 대가의 차액.
[법리] 이익은 시가와 대가의 차액으로 산정해야 하고 다른 조문의 산식을 유추할 수 없다(2011두18458).
그래서 시가(`market`)가 인정되어야 한다. 무상은 2016년부터 1천만원 이상, 저가·고가는 차액이 시가의 30% 이상
(시행령 제32조 제2항, 구 시행령 제31조의9). -/
def UseGain (w : World) : Prop :=
  ∃ p m, w.price = some p ∧ w.market = some m ∧
    ((p = 0 ∧ 0 < m ∧ (lawOff w 13557 20160101 ∨ 10000000 ≤ m)) ∨
     (0 < p ∧ p < m ∧ m * 30 ≤ (m - p) * 100) ∨
     (m < p ∧ m * 30 ≤ (p - m) * 100))

/-- 자본 증감·조직변경 이익의 기준: 30% 또는 3억원 이상(구 시행령 제31조의9 제2항 제5호, 시행령 제32조의2).
전환사채 등에 의한 주식 전환은 금액 기준을 확인하지 못해 이익이 있을 것만 요구한다. -/
def ReorgGain (w : World) : Prop :=
  (w.deal ≠ .cbConvert ∧ AmountOrRatio w 300000000) ∨
  (w.deal = .cbConvert ∧ ∃ g, w.gain = some g ∧ 0 < g)

/-- 재산가치증가사유(구 법 제42조 제4항, 시행령 제32조의3 제1항). 열거 밖은 법원의 판단(`riseLike`)이 있어야 한다. -/
def RiseCauseOk (w : World) : Prop :=
  match w.riseCause with
  | .development | .landChange | .partition | .permit => True
  | .other => w.riseLike

/-! ## 특수관계법인과의 거래: 법 제45조의3, 시행령 제34조의2(현행 제34조의3) -/

/-- 정상거래비율(천분율): 30%. 2014. 1. 1.(법률 제12168호)부터 중소·중견기업 50%,
2018. 2. 13.(대통령령 제28638호)부터 중견기업 40%. -/
def RatioOver (w : World) : Prop :=
  ∃ r, w.tradePermille = some r ∧
    ((lawOff w 12168 20140101 ∧ 300 < r) ∨
     (lawOn w 12168 20140101 ∧
       ((w.firmSize = .large ∧ 300 < r) ∨ (w.firmSize = .small ∧ 500 < r) ∨
        (w.firmSize = .medium ∧ decreeOff w 28638 20180213 ∧ 500 < r) ∨
        (w.firmSize = .medium ∧ decreeOn w 28638 20180213 ∧ 400 < r))))

/-- 한계보유비율(천분율): 3%. 2014. 1. 1.부터 중소·중견기업 10%. -/
def HoldOver (w : World) : Prop :=
  ∃ h, w.holdPermille = some h ∧
    ((lawOff w 12168 20140101 ∧ 30 < h) ∨
     (lawOn w 12168 20140101 ∧ ((w.firmSize = .large ∧ 30 < h) ∨ (w.firmSize ≠ .large ∧ 100 < h))))

/-! ## 규정별 본문 요건 -/

/-- 규정 `b`의 본문 요건(거래 형식과 시기는 `Fits`, `InForce`).
특수관계(`Related`)의 당사자: 합병은 합병당사법인들, 증자·감자·현물출자는 이익을 준 주주와 얻은 자,
특정법인은 그 법인의 주주(2016년부터 지배주주)와 법인의 거래 상대방, 상장·합병 상장 이익은 최대주주등과 취득자,
재산사용·용역·자본 증감은 거래 당사자다.
* 합병(법 제38조, 시행령 제28조): 특수관계 법인 간 합병, 대주주등, 30% 또는 1억원(2000. 1. 1. 대통령령 제16660호부터
  3억원) 이상. [법리] 다자간 합병에서는 주가가 과대평가된 합병당사법인별로 판단한다(2011두18427).
  그래서 `gain`은 합병당사법인별 대주주 합병차익이다.
* 감자(법 제39조의2, 시행령 제29조의2): 저가 소각, 2004년부터 고가 소각. 특수관계, 대주주등, 30% 또는 1억원(2004년부터 3억원).
* 현물출자(법 제39조의3, 시행령 제29조의3): 저가 인수는 기준 없음. 고가 인수는 특수관계, 30% 또는 3억원.
* 재산가치 증가(법 제42조의3): 자력 없음, 특수관계인을 통한 취득, 5년 안의 재산가치증가사유, 30% 또는 3억원.
* 특수관계법인과의 거래(법 제45조의3): 특수관계법인거래비율이 정상거래비율을 넘고, 주식보유비율이 한계보유비율을
  넘고, 세후영업이익이 있다. [법리] 지배주주가 특수관계법인의 주주이기도 해도 자기증여라 하여 과세대상에서
  빠지지 않는다(2017두52795, 2017두45742, 2020두52214). 그래서 그 사정은 요건에 나오지 않는다.
* 제35조: 이 영역 밖이다. 요건 충족은 판단(`art35Met`)으로 받는다.
* [법리] 조세회피 목적, 증여의사는 요건이 아니다(2004두4727). 그래서 이 정의에 나오지 않는다. -/
def Req (b : Basis) (w : World) : Prop :=
  match b with
  | .merger => Related w ∧ Major w ∧
      ((decreeOff w 16660 20000101 ∧ AmountOrRatio w 100000000) ∨
       (decreeOn w 16660 20000101 ∧ AmountOrRatio w 300000000))
  | .increase => IncreaseReq w
  | .reduction => (Below w ∨ (Above w ∧ lawOn w 7010 20040101)) ∧ Related w ∧ Major w ∧ Threshold2004 w
  | .inKind => Below w ∨ (Above w ∧ Related w ∧ AmountOrRatio w 300000000)
  | .convertible => ConvReq w
  | .specificCorp => SpecCorp w ∧ SpecDeal w ∧ Related w ∧ SpecGain w
  | .listing => Related w ∧ AcqFits w ∧ Timely w ∧ ListingThreshold w
  | .mergerListing => Related w ∧ AcqFits w ∧ Timely w ∧ ListingThreshold w
  | .propertyUse => RelatedOrNoCause w ∧ UseGain w
  | .service => RelatedOrNoCause w ∧ UseGain w
  | .reorg => RelatedOrNoCause w ∧ ReorgGain w
  | .valueRise => w.lacksMeans ∧ w.riseAcq ≠ .other ∧ RiseCauseOk w ∧ Timely w ∧ AmountOrRatio w 300000000
  | .relatedSales => (RatioOver w ∨ (w.firmSize = .large ∧ w.largeAltMet)) ∧ HoldOver w ∧
      ∃ p, w.afterTaxProfit = some p ∧ 0 < p
  | .lowHighTransfer => w.art35Met
  | .general => False

/-- 규정 `b`의 요건을 모두 갖췄다. -/
def Meets (b : Basis) (w : World) : Prop := InForce b w ∧ Fits b w ∧ Req b w

/-- [법리] 개별 규정이 일정한 거래만 과세대상으로 한정해 과세의 범위와 한계를 정했으면, 그 규정이 규율하는 거래 가운데
과세대상에서 빠진 것은 일반 규정의 증여 개념에 맞더라도 과세할 수 없다(2013두13266, 2014두5392).
한계를 정한 것으로 판례가 본 규정: 구 제41조(특정법인. 2013두13266, 2014두5392, 2013두15224, 2013두25177),
제41조의3(상장 이익. 2015두40941, 2015두41821), 제41조의5(2016두55926), 제40조(2020두53224, 2022두62208, 2021두44951). -/
def Limits : Deal → Option Basis
  | .corpDeal => some .specificCorp
  | .shareListing => some .listing
  | .listedMerger => some .mergerListing
  | .cbAcquire | .cbConvert => some .convertible
  | _ => none

/-- 한계 법리에 걸리지 않는다: 거래를 규율하는 개별 규정이 한계를 정했으면 그 요건을 갖췄다. -/
def WithinLimits (w : World) : Prop :=
  match Limits w.deal with
  | some b => Meets b w
  | none => True

/-! ## 결론 -/

/-- 처분이 근거로 삼은 규정의 본문 요건을 갖췄다(처분이 적법하다).
일반 규정(`general`)은 증여 개념에 맞고 한계 법리에 걸리지 않아야 한다.
[법리] 제40조의 요건을 못 갖춰도 구 제42조 제1항 제3호의 요건을 갖추면 그에 따라 과세할 수 있다(2018두65538).
그래서 한계 법리는 일반 규정을 근거로 한 처분에만 건다.

단서·제외 규정(`Excepted`)은 여기에 넣지 않는다. 그것이 없다는 것은 판결문에 문장이 없는 한 전제할 수 없기 때문이다.
법원이 처분을 적법하다고 한 쟁점은 `Taxable w`를, 본문 요건이 빠져 위법하다고 한 쟁점은 `¬ Taxable w`를,
단서·제외 규정으로 위법하다고 한 쟁점은 `Excepted w`를 증명한다. -/
def Taxable (w : World) : Prop :=
  match w.basis with
  | .general => w.giftConcept ∧ WithinLimits w
  | b => Meets b w

/-- 단서·제외 규정에 해당한다.
* 법 제39조 제1항 제1호 가목 괄호: 주권상장법인의 모집방법 배정(`OfferingExcluded`).
* 시행령 제29조 제2항 단서(2003. 1. 1. 대통령령 제17828호), 제29조의3 제1항 단서: 증자·현물출자 전·후 1주당 가액이
  모두 영 이하이면 이익이 없는 것으로 본다.
  [법리] 그 단서가 생기기 전의 고가 증자에도 증자 후 1주당 가액이 영 이하인 부분은 실권주주가 이익을 얻었다고
  할 수 없다(2003두11872). -/
def Excepted (w : World) : Prop :=
  OfferingExcluded w ∨ ((w.basis = .increase ∨ w.basis = .inKind) ∧ BothNonPos w)

/-- 거래 형식이 처분 근거 규정에 맞다(요건 하나). -/
def FormFits (w : World) : Prop := Fits w.basis w

/-! ## 규칙에 관한 일반 정리 -/

/-- 거래 전·후 1주당 가액이 모두 영 이하이면 주주가 얻은 이익이 없다. -/
theorem not_shareGain_of_bothNonPos (w : World) (h : BothNonPos w) : ¬ ShareGain w := by
  intro ⟨b, a, t, hb, ha, _, ht, hle⟩
  obtain ⟨b', a', hb', ha', hb0, ha0⟩ := h
  rw [hb] at hb'; rw [ha] at ha'
  cases hb'; cases ha'
  by_cases hneg : b < 0
  · simp [hneg] at hle; omega
  · simp [hneg] at hle; omega

/-- 처분이 본 1주당 증가분이 실제 증가분(거래 전 가액이 부수이면 0원에서 잰다)을 넘으면 이익 요건을 못 갖춘다. -/
theorem not_shareGain_of_excess (w : World) (b a t : Int) (hb : w.valueBefore = some b)
    (ha : w.valueAfter = some a) (ht : w.taxedPerShare = some t)
    (h : a - (if b < 0 then 0 else b) < t) : ¬ ShareGain w := by
  intro ⟨b', a', t', hb', ha', ht', _, hle⟩
  rw [hb] at hb'; rw [ha] at ha'; rw [ht] at ht'
  cases hb'; cases ha'; cases ht'
  omega

/-- 근거 규정이 개별 규정이면 `Taxable`은 `Meets`다. -/
theorem taxable_iff_meets (w : World) (h : w.basis ≠ .general) : Taxable w ↔ Meets w.basis w := by
  unfold Taxable
  cases hb : w.basis <;> simp_all

/-- 거래 형식이 근거 규정에 맞지 않으면 처분은 요건을 갖추지 못했다. -/
theorem not_taxable_of_not_fits (w : World) (hg : w.basis ≠ .general) (h : ¬ Fits w.basis w) :
    ¬ Taxable w := by
  unfold Taxable
  cases hb : w.basis <;> simp_all [Meets]

/-- 본문 요건(`Req`)이 빠지면 처분은 요건을 갖추지 못했다. -/
theorem not_taxable_of_not_req (w : World) (hg : w.basis ≠ .general) (h : ¬ Req w.basis w) :
    ¬ Taxable w := by
  unfold Taxable
  cases hb : w.basis <;> simp_all [Meets]

/-- 한계 법리에 걸리면 일반 규정으로 과세할 수 없다. -/
theorem not_taxable_of_limits (w : World) (hb : w.basis = .general) (h : ¬ WithinLimits w) :
    ¬ Taxable w := by
  unfold Taxable
  simp [hb, h]

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  lawBefore := none
  decreeBefore := none
  giftDate := 20100101
  basis := .general
  deal := .other
  ties := []
  holderPermille := none
  holderPar := none
  price := none
  market := none
  valueBefore := none
  valueAfter := none
  taxedPerShare := none
  gain := none
  gapPermille := none
  allot := .direct
  issuerListed := false
  publicOffering := false
  discountOverLimit := false
  corpAct := .other
  lossTwoYears := false
  dormant := false
  carryoverLoss := false
  lossToGiftDate := false
  controlPermille := none
  acq := .other
  acqDate := none
  eventDate := none
  riseAcq := .other
  riseCause := .other
  cbClause := .fromRelated
  cbFromIssuer := false
  acquirerIsHolder := false
  acquirerIsLargest := false
  cbExcess := false
  firmSize := .large
  tradePermille := none
  holdPermille := none
  afterTaxProfit := none
  relatedHeld := False
  justCause := False
  deemedOffering := False
  viaUnderwriter := False
  reorgLike := False
  riseLike := False
  lacksMeans := False
  similarCorpDeal := False
  giftConcept := False
  art35Met := False
  largeAltMet := False

end VJK.Gift.CapitalDeal

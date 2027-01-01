import VerifiedJudgeKr.Basic

/-!
# 상속·증여재산의 평가: 시가와 보충적 평가방법 (명제 규칙)

상속세 및 증여세법 제60조, 시행령 제49조(구 상속세법 제9조, 구 상속세법 시행령 제5조).

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/상속세및증여세법/`의 `index.tsv`와
`docs/inh60/rules.json`에 있다. 개정 이력과 부칙 적용례는 `docs/inh60/versions.md`에 정리되어 있다.
각 정의 옆에 조문 번호와 개정 공포번호·적용 시작일을 적는다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 평가기준일, 재산의 종류, 과세관청이 쓴 평가방법, 가액 자료(매매·감정·수용·경매·공매)의
   날짜·금액·감정기관 수·평가심의위원회 심의 여부 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드와 `docs/inh60/rules.json`의 `evaluative` 목록): 가액이 객관적 교환가치를
   적정하게 반영하는지(`sound`), 가격변동이 없는지(`stable`), 다른 재산이 유사한지(`similar`), 보충적 평가방법을
   법령대로 적용했는지(`suppApplied`), 감정이 납부목적에 적합하지 않은지(`unfit`)·원형대로 하지 않은 것인지(`notAsIs`),
   물납재산의 취득자가 상속인 등이나 그 특수관계인인지(`insiderBuyer`).
   판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓸 수 있다.
3. **법령 규칙**(이 파일의 `def`·`inductive`): 조문을 옮긴 명제. 판례 법리에서 온 요건은 `[법리]`로 표시하고
   출처 판결을 `docs/inh60/rules.json`의 `doctrines`에 적는다.

결론은 "과세관청의 평가방법이 적법하다"(`Lawful w`)이다. 판례 파일(`Gift/Valuation/Cases/`)은 `Findings w`와
`Assessments w`에서 `Lawful w`, `¬ Lawful w`, `Excluded w` 또는 요건 하나(`HardToAssess w`, `¬ HardToAssess w`)를 증명한다.
사람 검토 전이다.
-/

namespace VJK.Gift.Valuation

/-! ## 원자 사실의 어휘 -/

/-- 판결문이 적용한 법률. -/
inductive Act
  /-- 구 상속세법(1996. 12. 30. 법률 제5193호로 전문개정되기 전의 법률). -/
  | old
  /-- 상속세 및 증여세법(법률 제5193호 이후). -/
  | ietga
  deriving Repr, DecidableEq

/-- 평가의 원인. 평가기준일은 상속개시일 또는 증여일이다(법 제60조 제1항). -/
inductive Cause
  | inheritance
  | gift
  deriving Repr, DecidableEq

/-- 재산의 종류. -/
inductive Asset
  | land
  | building
  /-- 공동주택가격이 있는 공동주택(시행규칙 제15조 제3항 제1호). -/
  | apartment
  /-- 상장주식, 협회등록법인·코스닥시장상장법인 주식(법 제63조 제1항 제1호 가목, 구 나목). -/
  | listedShare
  /-- 그 밖의 주식·출자지분(비상장주식). -/
  | unlistedShare
  | other
  deriving Repr, DecidableEq

/-- 주식·출자지분이다(법 제63조 제1항 제1호의 재산). -/
def Asset.isShare (a : Asset) : Prop := a = .listedShare ∨ a = .unlistedShare

/-- 가액 자료의 종류(시행령 제49조 제1항 각 호의 "매매등"). -/
inductive Kind
  /-- 제1호: 매매. -/
  | sale
  /-- 제2호: 감정. -/
  | appraisal
  /-- 제3호: 수용(보상가액). -/
  | expropriation
  /-- 제3호: 경매. -/
  | auction
  /-- 제3호: 공매. -/
  | publicSale
  deriving Repr, DecidableEq

/-- 유사한 공동주택인지 가리는 사실(시행규칙 제15조 제3항 제1호 각 목). -/
structure AptMatch where
  -- 가목: 평가대상 주택과 같은 공동주택단지 안에 있다.
  sameComplex : Bool
  -- 나목: 주거전용면적 차이(평가대상 주택 면적에 대한 천분율).
  areaDiffPermille : Nat
  -- 다목: 공동주택가격 차이(평가대상 주택 가격에 대한 천분율).
  priceDiffPermille : Nat
  deriving Repr, DecidableEq

/-- 가액 자료 하나. 판결문이 적은 매매·감정·수용·경매·공매 사실이다.
판결문이 적지 않은 값이 있으면 구조체를 통째로 적지 말고 `∃ e, e ∈ w.used ∧ e.kind = .sale ∧ …`처럼
아는 필드만 말한다(기본값이 있는 필드도 판결문에 구절이 있을 때만 말한다). -/
structure Evidence where
  kind : Kind
  -- 가액(원). 감정이 둘 이상이면 그 평균액.
  amount : Int
  -- 시행령 제49조 제2항 각 호의 날: 매매계약일, 감정가액평가서 작성일, 보상가액·경매가액·공매가액이 결정된 날.
  date : Option Date
  -- 해당 재산 자체에 대한 가액이다(`false`면 다른 재산의 가액).
  own : Bool
  -- 감정의 가격산정기준일(가격시점). 감정이 아니거나 판결문에 없으면 `none`.
  asOf : Option Date := none
  -- 감정한 감정기관의 수.
  appraisers : Nat := 0
  -- 평가심의위원회가 자문·심의를 거쳐 그 가액을 시가에 포함하기로 결정했다(제1항 단서).
  -- 위원회가 그렇게 결정했다는 사실이고, 그 결정이 옳은지는 아니다.
  committee : Bool := false
  -- 상속세·증여세 납부(신고) 목적으로 받은 감정이다. 판결문에 없으면 `none`.
  forFiling : Option Bool := none
  -- 공동주택 비교 사실.
  apt : Option AptMatch := none
  -- 거래·취득한 비상장주식의 액면가액 합계(원). 판결문에 없으면 `none`. (제1호 단서 나목, 제3호 단서 나목)
  lotPar : Option Int := none
  -- 그 법인의 발행주식총액 또는 출자총액(액면가액 합계, 원). 판결문에 없으면 `none`.
  issuedPar : Option Int := none
  -- 평가심의위원회가 심의를 거쳐 그 거래가액에 거래의 관행상 정당한 사유가 있다고 인정했다(제1호 단서 나목 괄호).
  -- 위원회가 그렇게 인정했다는 사실이다.
  lotCleared : Bool := false
  -- 감정을 의뢰한 날. 판결문에 없으면 `none`.
  commissioned : Option Date := none
  -- 감정 대상 부동산의 소득세법 제99조 제1항 제1호 기준시가(원). 판결문에 없으면 `none`.
  stdPrice : Option Int := none
  -- 물납한 재산이다(제3호 단서 가목).
  inKind : Bool := false
  -- 경매·공매 절차 개시 뒤 수의계약으로 취득했다(제3호 단서 다목).
  privateContract : Bool := false
  -- 그 주식을 회사의 경영권과 함께 양도한 거래다(거래가격에 경영권 이전의 대가가 들어 있다).
  withControl : Bool := false
  deriving Repr, DecidableEq

/-- 과세관청이 쓴 평가방법. -/
inductive Method
  /-- 매매등의 가액을 시가로 보아 평가했다(법 제60조 제1항·제2항). -/
  | market
  /-- 보충적 평가방법으로 평가했다(법 제60조 제3항, 제61조~제65조. 구 시행령 제5조 제2항 이하). -/
  | supplementary
  deriving Repr, DecidableEq

/-! ### 2027-01 규칙 추가에 쓰는 어휘 -/

/-- 그 재산 자체에 설정된 저당권·근저당권의 등기가 언제 있었는지. 판결문이 말한 꼴 그대로 적는다.
여럿이면 특례 해당 여부를 가르는 것 하나를 적는다. -/
inductive PledgeTiming
  /-- 평가기준일(상속개시, 증여를 원인으로 한 이전등기) 당시 등기가 있었다. -/
  | standing
  /-- 이 날 설정등기가 되었다(평가기준일보다 먼저 말소되지는 않은 것). -/
  | setOn (d : Date)
  /-- 증여를 원인으로 한 이전등기보다 이 날수만큼 앞서 말소되었다. 같은 날 먼저 말소되었으면 0. -/
  | goneBefore (n : Nat)
  deriving Repr, DecidableEq

/-- 비상장법인의 순자산가액에서 부채로 뺄지 다투는 장래 세금의 원인. -/
inductive FutureTax
  /-- 평가기준일까지 발생해 재산평가액에 들어 있는 소득. -/
  | accruedIncome
  /-- 손금에 넣은 준비금처럼 평가기준일까지 아직 익금에 산입되지 않은 금액. -/
  | notYetIncome
  /-- 고정자산의 평가차익. 보험업법 기타 법률의 규정에 따라 익금이 되는 평가차익(구 법인세법 제15조 제1항 제5호 단서)이라는
  말이 판결문에 있으면 쓰지 않는다. -/
  | revaluationGain
  deriving Repr, DecidableEq

/-- 보험계약상 지위의 가액으로 삼은 것. -/
inductive PolicyBasis
  /-- 납입보험료 전액(청약을 철회하면 돌려받는 금액). -/
  | premium
  /-- 약관에 따라 계산한 해지환급금. -/
  | surrender
  /-- 연금 등을 정기금으로 평가한 가액. -/
  | annuity
  deriving Repr, DecidableEq

/-- 1주당 최근 3년간 순손익액의 가중평균액으로 쓴 것(시행령 제56조 제1항). -/
inductive ProfitBasis
  /-- 제1호: 평가기준일 이전 1년·2년·3년이 되는 사업연도의 순손익액을 가중평균한 가액. -/
  | pastThreeYears
  /-- 제2호: 신용평가전문기관 등이 산출한 1주당 추정이익의 평균가액. -/
  | estimate
  /-- 조문에 없는 방법: 최근 3년에 못 미치는 기간(최근 2년 등)의 순손익액을 가중평균한 가액. -/
  | underThreeYears
  deriving Repr, DecidableEq

/-- 증여이익 산식에 넣은 "증자 전의 1주당 평가가액"(시행령 제29조 제2항 제1호). -/
inductive PreIssueValue
  /-- 증자 직전 시점을 기준으로 시행령 제54조~제56조의 보충적 평가방법으로 산정한 가액. -/
  | supplementaryJustBefore
  /-- 바로 앞에 한 다른 증자 뒤의 신주 가액. -/
  | priorIssuePrice
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다. -/
structure World where
  -- 조문 버전을 정하는 사실
  -- 판결문이 적용 법률로 적은 것(참조조문·이유의 "구 상속세법", "상속세 및 증여세법"). 표기가 없으면 none.
  act : Option Act
  -- 상속인지 증여인지.
  cause : Cause
  -- 평가기준일(상속개시일 또는 증여일).
  baseDate : Date
  -- 재산가액을 평가(신고·결정)한 날. 판결문에 없으면 none. (대통령령 제25195호 부칙 제12조의 적용 키)
  assessedOn : Option Date
  -- 상속세·증여세 과세표준 신고일. 신고하지 않았으면 none. (시행령 제49조 제4항 괄호)
  filedOn : Option Date
  -- 재산과 평가방법
  asset : Asset
  method : Method
  -- 과세관청이 시가로 본 가액 자료(method = .market일 때).
  used : List Evidence
  -- 판결문이 시가 후보로 든 가액 자료(납세자가 시가라고 주장한 것 포함).
  -- 인정사실에는 e ∈ w.evidence 꼴(그런 자료가 있다)로만 쓴다. "달리 시가로 볼 자료가 없다"는 법원의 판단이므로
  -- 닫힌 목록 등식(w.evidence = […])을 인정사실로 두지 않고, 판단 전제로
  -- `∀ e, e ∈ w.evidence → ¬ (이미 든 자료) → ¬ MarketValue w e` 꼴로 받는다.
  evidence : List Evidence
  -- 평가적 원시 술어
  -- [평가][법리] 그 가액이 일반적이고 정상적인 거래로 형성되었거나 객관적이고 합리적인 방법으로 평가되어
  -- 객관적 교환가치를 적정하게 반영한다(법 제60조 제2항 전단, 시행령 제49조 제1항 제1호 단서 가목).
  sound : Evidence → Prop
  -- [평가] 평가기준일과 그 가액의 날 사이에 가격변동(의 특별한 사정)이 없다(시행령 제49조 제1항 단서, 2000두2976).
  stable : Evidence → Prop
  -- [평가] 다른 재산이 해당 재산과 면적·위치·용도·종목(·기준시가)이 동일하거나 유사하다(시행령 제49조 제4항, 구 제5항).
  similar : Evidence → Prop
  -- [평가] 감정기관 하나의 감정으로 족한 경우다(법 제60조 제5항 괄호). 의뢰일·기준시가를 알 수 없을 때만 쓴다.
  singleAppraiserOk : Evidence → Prop
  -- [평가] 보충적 평가방법을 법령이 정한 대로 적용했다(법 제61조~제65조와 그 시행령의 산식·기준).
  suppApplied : Prop
  -- 비상장주식의 순손익액에 조세특례제한법(2005. 12. 31. 법률 제7839호 개정 전) 제4조·제9조의
  -- 준비금 환입액을 가산해 보충적 평가를 했다.
  reserveAddedBack : Bool
  -- 그 주식 자체에는 질권·양도담보가 없는데, 순자산가액을 산정하면서 구 상속세법 제9조 제4항·
  -- 시행령 제5조의2(담보재산의 평가)를 적용했다.
  netAssetPledgeRule : Bool
  -- [평가] 일정한 조건이 충족될 것을 전제로 평가하는 등 상속세·증여세의 납부목적에 적합하지 않은 감정가액이다
  -- (시행령 제49조 제1항 제2호 단서 가목).
  unfit : Evidence → Prop
  -- [평가] 평가기준일 현재 그 재산의 원형대로 감정하지 않은 감정가액이다(제2호 단서 나목).
  notAsIs : Evidence → Prop
  -- [평가] 그 재산을 경매·공매로 취득한 자가 상속인(2016. 2. 5. 전에는 증여자·수증자 포함) 또는 그 특수관계인이다
  -- (제3호 단서 가목).
  insiderBuyer : Evidence → Prop
  -- 양도 상대방이 법인이다(개인·법인 간 양도).
  toCorporation : Bool
  -- 주권상장법인 주식을 한국거래소에서 양도한 1주당 대가.
  unitPrice : Option Nat
  -- 그 거래일의 1주당 한국거래소 최종시세가액.
  closingPrice : Option Nat
  -- [평가][법리] 그 거래가 건전한 사회통념이나 상관행에 비추어 경제적 합리성이 있다(부당행위계산 부인의 예외).
  reasonableTrade : Prop
  -- 2027-01 규칙 추가: 담보 특례(구 상속세법 제9조 제4항, 상속세 및 증여세법 제66조)
  -- 그 재산 자체에 설정된 (근)저당권 등기의 시기.
  pledge : Option PledgeTiming
  -- 과세관청이 채권최고액(담보하는 채권액)을 기준으로 재산가액을 평가했다.
  claimUsed : Bool
  -- 과세관청이 그 재산이 담보하는 채권액을 기준으로 정한 그 재산의 가액(원).
  claimValue : Option Int
  -- 그 (근)저당권이 다른 재산과의 공동담보다.
  jointPledge : Bool
  -- [평가] 그 근저당권설정등기가 원인무효로 말소되어야 할 것이다.
  pledgeVoid : Prop
  -- [평가] 채권최고액이 평가기준일 당시의 실제가액(시가)보다 크게 정해졌다는 점이 증명되었다.
  claimOverstated : Prop
  -- 신고하지 않은 재산의 평가시점(구 상속세법 제9조 제2항)
  -- 과세관청이 상속·증여재산이 있음을 안 날.
  knownOn : Option Date
  -- 과세관청이 가액 평가의 기준으로 삼은 때.
  valuedAsOf : Option Date
  -- 토지 소재지가 배율방법을 쓰는 특정지역으로 고시된 날.
  zoneNoticeOn : Option Date
  -- 과세관청이 특정지역 배율방법으로 평가했다.
  zoneRatioUsed : Bool
  -- 과세관청이 소송에서 시가를 산정하기 어려운 사정을 증명하는 자료를 하나라도 냈는지.
  -- 낸 자료가 모자란다는 판단(증명 부족)은 여기에 적지 않는다.
  hardshipShown : Option Bool
  -- 보험계약상 지위
  -- 평가할 재산이 보험계약자·수익자의 지위(보험계약상 권리)다.
  insurancePolicy : Bool
  -- 과세관청이 그 가액으로 삼은 것.
  policyUsed : Option PolicyBasis
  -- 청약한 날(판결문이 계약일만 적었으면 늦어도 그날이다).
  policyAppliedOn : Option Date
  -- 약관이 정한 청약철회기간(청약한 날부터의 일수).
  withdrawDays : Option Nat
  -- 청약철회기간의 마지막 날.
  withdrawEnd : Option Date
  -- 연금 등을 정기금으로 평가한 가액이 그 날 보험료를 돌려받을 수 있는 금액보다 적은지.
  annuityLower : Option Bool
  -- 비상장주식의 보충적 평가를 이루는 요소
  -- 평가할 주식의 발행법인이 다른 비상장법인의 발행주식을 가진 비율(천분율).
  subsidiaryPermille : Option Nat
  -- 부채로 뺄지 다투는 장래 세금의 원인.
  futureTax : Option FutureTax
  -- 평가기준일 현재 그 법인의 해산이 확정되었는지.
  dissolved : Option Bool
  -- 회원의 입회금·보증금 채무를 현재가치로 할인한 가액을 부채로 뺐다.
  depositAtPresentValue : Bool
  -- 그 원금과 현재가치의 차액(선수수익)까지 따로 부채로 뺐다.
  depositGapDeducted : Bool
  -- 증자 전의 1주당 평가가액으로 쓴 것.
  preIssueValue : Option PreIssueValue
  -- 평가기준일 당시 그 법인이 다투는 권리에 관해 소송 중이었다.
  claimInSuit : Bool
  -- 그 뒤 과세처분취소소송의 변론종결 전에 판결 등으로 그 권리가 있음이 확정되었는지.
  suitConfirmed : Option Bool
  -- 1주당 순손익액의 가중평균액으로 쓴 것.
  profitBasis : Option ProfitBasis
  -- [평가] 아래 세 사실 말고 시행규칙 제17조의3 제1항이 정한 다른 사유(제1호의 가액이 불합리한 경우)에 해당한다.
  atypicalYears : Prop
  -- 발행법인이 사업을 개시한 날.
  businessStart : Option Date
  -- 발행법인의 (바뀐) 주요 업종에서는 이 날보다 앞서 매출이 전혀 없었다.
  noSalesBefore : Option Date
  -- 완전모회사인 발행법인이 자회사를 청산하면서 모든 자산·부채를 그대로 넘겨받았다.
  subsidiaryAbsorbed : Bool
  -- 그 승계가 있은 날.
  absorbedOn : Option Date
  -- 임대된 재산(법 제61조 제7항)
  -- 과세관청이 토지와 건물의 총 임대료 등을 환산한 가액을 토지와 건물의 기준시가 비율로 안분해 토지가액을 정했다.
  rentSplit : Bool
  -- 판결문이 적용한 시행령을 "대통령령 제n호로 개정되기 전의 것"이라고 적었으면 그 n.
  decreeBefore : Option Nat
  -- 과세관청이 토지를 개별공시지가로 평가했다.
  publicPriceUsed : Bool
  -- 과세관청이 쓴 개별공시지가의 공시기준연도.
  landPriceYear : Option Nat
  -- 평가기준일이 속한 해의 1월 1일을 공시기준일로 한 개별공시지가가 평가기준일 뒤에 고시되었는지.
  yearPriceNoticed : Option Bool
  -- 비상장주식의 순자산가액을 산정하면서 쓴 그 법인 재산의 가액 자료.
  netAssetUsed : List Evidence
  -- 증권업협회가 정하는 기준에 따라 매매거래가 정지되거나 투자유의종목으로 지정·고시된 날.
  otcCautionOn : Option Date
  -- 주식 상장 등에 따른 이익(법 제41조의3)
  -- 법 제41조의3의 상장이익을 계산하는 평가다.
  listingGain : Bool
  -- 상장일부터 3개월이 되는 날(그 전에 사망·증여·양도했으면 그날).
  settlementDate : Option Date
  -- 채무면제 이익(법 제41조)을 채무면제액을 발행주식총수로 나눈 금액에 주식수를 곱해 계산했다.
  forgivenPerShare : Bool
  -- 상속받은 재산의 양도소득 취득가액
  -- 과세관청이 취득 당시 실지거래가액을 확인할 수 없다고 보아 환산한 가액을 취득가액으로 삼았다.
  convertedCost : Bool
  -- 과세관청이 상속세 결정 때 정한 가액(법 제76조)을 취득가액으로 삼았다.
  determinedCost : Bool
  -- 과세관청의 감정 의뢰
  -- 과세관청이 신고를 받은 뒤 감정기관에 감정을 의뢰한 날.
  officeCommissionedOn : Option Date
  -- 그 의뢰 전에 이미 감정가액이 있었는지.
  priorAppraisal : Option Bool
  -- [평가] 그 가액의 날과 평가기준일 사이에 시가의 하락 같은 특별한 사정이 있었다.
  fallen : Evidence → Prop
  -- 기댄 법리가 "(다른) 특별한 사정이 없는 한"이라고 남겨 둔 사정이 있는지. 법원이 말하지 않았으면 none이고,
  -- none이라는 것을 전제로 적지 않는다(목표 앞의 가정 `w.special ≠ some true`로 드러낸다).
  special : Option Bool

/-! ## 조문 버전

법률·시행령 부칙의 일반 적용례는 "시행 후 최초로 상속이 개시되거나 증여하는 분부터"이므로 평가기준일로 가른다.
법률 제5193호 부칙 제13조: 1997. 1. 1. 전에 상속이 개시되거나 증여한 분은 종전 규정(구 상속세법)에 따른다.
판결문에 적용 법률 표기가 있으면 그것으로, 없으면 평가기준일로 고른다. 선고일은 쓰지 않는다. -/

/-- 구 상속세법 제9조, 구 시행령 제5조 체계. -/
def OldLaw (w : World) : Prop :=
  match w.act with
  | some a => a = .old
  | none => w.baseDate < 19970101

/-- 상속세 및 증여세법 제60조, 시행령 제49조 체계. -/
def NewLaw (w : World) : Prop :=
  match w.act with
  | some a => a = .ietga
  | none => 19970101 ≤ w.baseDate

/-- 감정가액의 평가기간 해당 여부를 가격산정기준일과 평가서 작성일 둘 다로 보는 체계가 아직 적용되지 않는다
(대통령령 제25195호 부칙 제12조: 2014. 2. 21. 이후 재산가액을 평가하는 분부터 새 규정).
평가기간 밖 매매등을 "평가기준일 전 2년 이내"로 묶는 개정도 같은 적용례를 따른다. -/
def Rule2014Off (w : World) : Prop :=
  match w.assessedOn with
  | some a => a < 20140221
  | none => False

/-! ## 기간 계산 -/

/-- `d`의 `m`개월 뒤 같은 날(없는 날짜가 나올 수 있으나 대소 비교에는 지장이 없다). -/
def monthsAfter (d : Date) (m : Nat) : Date :=
  ((d / 10000 * 12 + (d / 100 % 100 - 1) + m) / 12) * 10000 +
    ((d / 10000 * 12 + (d / 100 % 100 - 1) + m) % 12 + 1) * 100 + d % 100

/-- `d`의 `m`개월 앞 같은 날. -/
def monthsBefore (d : Date) (m : Nat) : Date :=
  ((d / 10000 * 12 + (d / 100 % 100 - 1) - m) / 12) * 10000 +
    ((d / 10000 * 12 + (d / 100 % 100 - 1) - m) % 12 + 1) * 100 + d % 100

/-- 평가기간의 앞쪽 개월 수(시행령 제49조 제1항). 상속 6개월. 증여 3개월,
대통령령 제29533호(2019. 2. 12. 시행) 이후 증여분은 6개월. -/
def monthsBack (c : Cause) (d : Date) : Nat :=
  match c with
  | .inheritance => 6
  | .gift => if 20190212 ≤ d then 6 else 3

/-- 평가기간의 뒤쪽 개월 수. 상속 6개월, 증여 3개월.
1997~1999년(대통령령 제16660호 전)에는 "신고기간 중"이었고 신고기간이 상속개시일부터 6월, 증여일부터 3월이었다. -/
def monthsFwd (c : Cause) : Nat :=
  match c with
  | .inheritance => 6
  | .gift => 3

/-- 원인 `c`, 평가기준일 `d`일 때 날 `t`가 평가기간 안에 있다. 양 끝의 응당일을 포함한다. -/
def inPeriodOf (c : Cause) (d t : Date) : Bool :=
  decide (monthsBefore d (monthsBack c d) ≤ t ∧ t ≤ monthsAfter d (monthsFwd c))

/-- 날 `t`가 평가기간 안에 있다(시행령 제49조 제1항 본문).
증명 요령: `inPeriod_of`·`not_inPeriod_of`에 원인·평가기준일 사실을 주고 `rfl`로 닫는다
(`simp`로 날짜 산술을 풀면 커널이 깊은 재귀로 실패한다). -/
def InPeriod (w : World) (t : Date) : Prop :=
  inPeriodOf w.cause w.baseDate t = true

/-- 법정결정기한이 속하는 달의 끝(시행령 제78조 제1항: 상속세 신고기한부터 9개월, 증여세 신고기한부터 6개월.
법 제67조·제68조: 신고기한은 상속개시일이 속하는 달의 말일부터 6개월, 증여받은 날이 속하는 달의 말일부터 3개월).
그 달의 어느 날짜보다도 작지 않은 수를 돌려준다. -/
def deadlineOf (c : Cause) (d : Date) : Date :=
  monthsAfter d (match c with
    | .inheritance => 15
    | .gift => 9) / 100 * 100 + 31

/-- 원인 `c`, 평가기준일 `d`일 때 날 `t`가 평가기준일 전 2년 이내(평가기준일 포함)이거나, (2019. 2. 12. 이후 상속·증여분이면)
평가기준일 뒤 법정결정기한까지다. -/
def outWindowOf (c : Cause) (d t : Date) : Bool :=
  decide ((monthsBefore d 24 ≤ t ∧ t ≤ d) ∨ (20190212 ≤ d ∧ d < t ∧ t ≤ deadlineOf c d))

/-- 날 `t`가 시행령 제49조 제1항 단서가 허용하는 평가기간 밖의 기간에 있다.
* 2005. 1. 1.~(대통령령 제18177호 부칙 제1조 단서): 기간 제한 없음.
* 대통령령 제25195호(2014. 2. 21. 이후 평가하는 분): 평가기준일 전 2년 이내.
* 대통령령 제29533호(2019. 2. 12.): 평가기간이 지난 뒤부터 법정결정기한까지도 포함.
평가기간 안의 날은 빼지 않았다. 감정의 가격산정기준일과 평가서 작성일 가운데 하나만 평가기간 안에 있으면
단서가 적용되기 때문이다(2024두54348). 평가기준일 당일도 포함한다. -/
def OutWindow (w : World) (t : Date) : Prop :=
  Rule2014Off w ∨ outWindowOf w.cause w.baseDate t = true

/-- 가액 자료의 날이 `P`를 만족한다(시행령 제49조 제2항 각 호).
매매는 매매계약일, 수용·경매·공매는 가액이 결정된 날, 감정은 감정가액평가서 작성일이고,
대통령령 제25195호 뒤에는 감정의 가격산정기준일도 함께 본다(제2항 제2호).
판단일 규정은 대통령령 제17828호(2003. 1. 1.)로 신설되었다. 그 전 평가기준일에도 같은 날로 읽었다. -/
def DatesIn (w : World) (e : Evidence) (P : Date → Prop) : Prop :=
  (∃ t, e.date = some t ∧ P t) ∧
    (e.kind = .appraisal → Rule2014Off w ∨ ∃ p, e.asOf = some p ∧ P p)

/-! ## 시가: 법 제60조 제1항·제2항, 시행령 제49조 -/

/-- 소득세법 제99조 제1항 제1호의 부동산. -/
def Asset.isRealEstate (a : Asset) : Prop := a = .land ∨ a = .building ∨ a = .apartment

/-- 감정기관이 둘 이상이어야 함이 분명하다. 평가서 작성일이 2018. 4. 1. 전이면 의뢰일도 그 전이다. -/
def TwoAppraisersRequired (w : World) (e : Evidence) : Prop :=
  (∃ d, e.date = some d ∧ d < 20180401) ∨ (∃ c, e.commissioned = some c ∧ c < 20180401) ∨
  ¬ w.asset.isRealEstate ∨ (∃ p, e.stdPrice = some p ∧ 1000000000 < p)

/-- 감정기관 하나로 족함이 분명하다. -/
def OneAppraiserEnough (w : World) (e : Evidence) : Prop :=
  (∃ c, e.commissioned = some c ∧ 20180401 ≤ c) ∧ w.asset.isRealEstate ∧
  ∃ p, e.stdPrice = some p ∧ p ≤ 1000000000

/-- 시행령 제49조 제1항 각 호 본문이 종류별로 요구하는 것.
* 제1호 매매, 제3호 수용·공매: 1997. 1. 1.부터.
* 제3호 경매: 대통령령 제15971호(1999. 1. 1.)부터.
* 제2호 감정: 둘 이상의 감정기관이 평가한 감정가액(의 평균액). 주식은 제외(제15971호, 1999. 1. 1.~).
  1999. 12. 31.까지는 상속세·증여세 납부 외의 목적으로 평가한 감정만(제16660호로 삭제).
  기준시가 10억원 이하 부동산은 감정기관 하나로 족하다(법 제60조 제5항 괄호, 법률 제15224호 부칙 §6: 2018. 4. 1. 이후
  감정 의뢰분, 영 제49조 제6항). -/
def KindOk (w : World) (e : Evidence) : Prop :=
  match e.kind with
  | .sale | .expropriation | .publicSale => True
  | .auction => 19990101 ≤ w.baseDate
  | .appraisal => (2 ≤ e.appraisers ∨ (e.appraisers = 1 ∧
        (OneAppraiserEnough w e ∨ (¬ TwoAppraisersRequired w e ∧ w.singleAppraiserOk e)))) ∧ (w.baseDate < 19990101 ∨ ¬ w.asset.isShare) ∧
      (20000101 ≤ w.baseDate ∨ e.forFiling = some false)

/-- 평가기준일 현재의 가액이다: 감정의 가격산정기준일이 평가기준일이거나, 가격변동이 없다(`stable`, 판단 전제).
[법리 price_stable] 평가기준일과 다른 날의 매매가액이나 감정가액을 시가로 보려면 그 사이에 가격변동이 없어야 한다(97누10765, 2000두2976, 90누8459).
[법리 retrospective] 소급감정이어도 시가로 볼 수 있다(2004두2356, 2004두1834, 2010두8751). -/
def Stable (w : World) (e : Evidence) : Prop :=
  (e.kind = .appraisal ∧ e.asOf = some w.baseDate) ∨ w.stable e

/-- 다른 재산이 유사 재산이다(시행령 제49조 제4항, 구 제5항).
시행규칙 제15조 제3항(2017. 3. 10. 신설, 그 뒤 상속·증여분): 공동주택가격이 있는 공동주택은 같은 단지,
주거전용면적 차이 5% 이내, 공동주택가격 차이 5% 이내. 그 밖의 재산은 판단 전제(`similar`).
해당 주택이 둘 이상이면 공동주택가격 차이가 가장 작은 주택이라는 단서(2019. 3. 20.)는 옮기지 않았다. -/
def Similar (w : World) (e : Evidence) : Prop :=
  (20170310 ≤ w.baseDate ∧ w.asset = .apartment ∧
    ∃ a, e.apt = some a ∧ a.sameComplex = true ∧ a.areaDiffPermille ≤ 50 ∧ a.priceDiffPermille ≤ 50) ∨
  ((w.baseDate < 20170310 ∨ w.asset ≠ .apartment) ∧ w.similar e)

/-- 유사 재산 가액의 기간(시행령 제49조 제4항 괄호, 대통령령 제22579호: 2011. 1. 1.~).
신고한 경우에는 신고일까지의 가액만 쓴다. -/
def FiledOk (w : World) (t : Date) : Prop :=
  w.baseDate < 20110101 ∨
    (match w.filedOn with
     | some f => t ≤ f
     | none => True)

/-- `e`의 가액이 평가기준일 현재의 시가다(본문 요건). 단서의 제외 사유는 `ExcludedValue`에 따로 둔다.

모든 생성자는 `w.sound e`를 요구한다.
[법리 objective_value] 시가는 일반적이고 정상적인 거래로 형성된 객관적 교환가격이고, 거래 실례가 있어도 그 가액이
객관적 교환가치를 적정하게 반영하지 않으면 시가가 아니다(2003두5723, 2007두23200, 97누10765). -/
inductive MarketValue (w : World) : Evidence → Prop
  /-- 법 제60조 제2항 전단(구 상속세법 시행령 제5조 제1항): 통상 성립된다고 인정되는 가액.
  [법리 illustrative] 시행령 제49조 제1항 각 호는 시가로 볼 수 있는 대표적인 경우의 예시다. 객관적이고 합리적인 방법으로
  평가한 가액(공신력 있는 감정기관의 감정가액)도 시가다(2000두5098, 2007두23200, 2013두13723, 93누2025).
  그래서 이 생성자는 시행령이 정한 감정기관의 수나 감정의 시기를 묻지 않는다. [법리 court_appraisal] 법원이 재판에서 증거조사로
  실시한 감정은 그 요건에 구속되지 않는다(2024두54348 [s70-s72], 2024두61780 [s70-s72]). 과세관청이 평가기간 뒤에 받은 감정에는
  제1항 단서가 따로 있는데, 이 생성자는 누가 의뢰한 감정인지 가르지 않는다. -/
  | general (e : Evidence) : e.own = true → w.sound e → Stable w e → MarketValue w e
  /-- 시행령 제49조 제1항 본문: 평가기간 안의 매매등으로 확인되는 가액. -/
  | decree (e : Evidence) : NewLaw w → e.own = true → KindOk w e → DatesIn w e (InPeriod w) →
      w.sound e → MarketValue w e
  /-- 시행령 제49조 제1항 단서(2005. 1. 1.~): 평가기간 밖의 매매등도 가격변동의 특별한 사정이 없다고 보아
  평가심의위원회의 자문(2016. 2. 5.부터 심의)을 거치면 포함시킬 수 있다.
  [법리 special_change] 시간의 경과에 따른 일반적인 가격변동도 가격변동의 특별한 사정에서 빠지지 않는다. 그 요건은 평가기준일부터
  가격산정기준일·감정가액평가서 작성일까지의 기간에 대해 충족되어야 한다(2024두61780, 2024두54348, 2024두31963, 2025두30615). -/
  | outOfPeriod (e : Evidence) : NewLaw w → 20050101 ≤ w.baseDate → e.own = true → KindOk w e →
      DatesIn w e (OutWindow w) → w.stable e → e.committee = true → w.sound e → MarketValue w e
  /-- 시행령 제49조 제4항(구 제5항, 대통령령 제18177호: 2004. 1. 1.~): 유사 재산의 평가기간 안 매매등 가액.
  구 제5항에 기간 문언이 없던 2004~2010년에도 제1항의 평가기간으로 읽었다. -/
  | similar (e : Evidence) : NewLaw w → 20040101 ≤ w.baseDate → e.own = false → Similar w e →
      KindOk w e → DatesIn w e (fun t => InPeriod w t ∧ FiledOk w t) → w.sound e → MarketValue w e
  /-- 시행령 제49조 제4항과 제1항 단서(2005. 1. 1.~): 유사 재산의 평가기간 밖 매매등 가액도 제1항 단서의 요건을
  갖추면 "같은 항 각 호의 어느 하나에 해당하는 가액"이다. 2011. 1. 1.부터는 과세표준을 신고한 경우 신고일까지의
  평가기간 안 가액만 쓰므로(제4항 괄호), 신고하지 않은 경우에만 열린다. -/
  | similarOut (e : Evidence) : NewLaw w → 20050101 ≤ w.baseDate → e.own = false → Similar w e →
      KindOk w e → DatesIn w e (OutWindow w) → (w.baseDate < 20110101 ∨ w.filedOn = none) →
      w.stable e → e.committee = true → w.sound e → MarketValue w e

/-- 거래·취득한 비상장주식의 액면가액 합계가 발행주식총액(액면가액 합계)의 100분의 1과 3억원 가운데 적은 금액에
못 미친다(시행령 제49조 제1항 제1호 단서 나목, 제3호 단서 나목). 두 금액 모두에 못 미쳐야 한다. -/
def SmallLot (e : Evidence) : Prop :=
  ∃ p t, e.lotPar = some p ∧ e.issuedPar = some t ∧ p * 100 < t ∧ p < 300000000

/-- 시행령 제49조 제1항 각 호 단서, 제2항 단서가 시가에서 빼는 가액이다.
* 제1호 단서 나목(대통령령 제23591호: 2012. 2. 2.~): 소액 비상장주식의 매매. 평가심의위원회 심의로 정당한 사유를
  인정받은 것은 빼지 않는다.
* 제2호 단서 가목·나목(제16660호: 2000. 1. 1.~): 납부목적에 적합하지 않은 감정가액(`unfit`, 판단 전제),
  원형대로 감정하지 않은 감정가액(`notAsIs`, 판단 전제). 가목의 "일정한 조건이 충족될 것을 전제로 평가하는 등"은
  제17039호(2001. 1. 1.)가 덧붙인 예시다.
* 제3호 단서 가목(제18177호: 2004. 1. 1.~ 공매, 제19333호: 2006. 2. 9.~ 경매 포함): 물납재산을 상속인 등이나
  그 특수관계인이 취득한 가액(`insiderBuyer`, 판단 전제).
* 제3호 단서 나·다목(제19333호: 2006. 2. 9.~): 소액 비상장주식의 경매·공매, 수의계약 취득.
  부칙의 적용 키는 취득일인데 평가기준일로 근사했다.
* 제2항 단서(제22579호: 2011. 1. 1.~): 해당 재산의 매매등 가액이 있으면 유사 재산의 가액을 쓰지 않는다.
제1호 단서 가목(특수관계인과의 거래 등으로 객관적으로 부당한 가액)은 `w.sound`의 부정으로 다룬다.
제3호 단서 라목(제30391호: 2020. 2. 11.~, 최대주주등의 비상장주식)은 옮기지 않았다. -/
def ExcludedValue (w : World) (e : Evidence) : Prop :=
  NewLaw w ∧
  ((e.kind = .sale ∧ w.asset = .unlistedShare ∧ SmallLot e ∧ e.lotCleared = false ∧ 20120202 ≤ w.baseDate) ∨
   (e.kind = .appraisal ∧ w.unfit e ∧ 20000101 ≤ w.baseDate) ∨
   (e.kind = .appraisal ∧ w.notAsIs e ∧ 20000101 ≤ w.baseDate) ∨
   (e.kind = .publicSale ∧ e.inKind = true ∧ w.insiderBuyer e ∧ 20040101 ≤ w.baseDate) ∨
   (e.kind = .auction ∧ e.inKind = true ∧ w.insiderBuyer e ∧ 20060209 ≤ w.baseDate) ∨
   ((e.kind = .auction ∨ e.kind = .publicSale) ∧
     ((w.asset = .unlistedShare ∧ SmallLot e) ∨ e.privateContract = true) ∧ 20060209 ≤ w.baseDate) ∨
   (e.own = false ∧ 20110101 ≤ w.baseDate ∧ ∃ o, o ∈ w.evidence ∧ o.own = true ∧ MarketValue w o))

/-! ## 보충적 평가: 법 제60조 제1항 후단·제3항 -/

/-- 시가를 산정하기 어려운 경우다(법 제60조 제3항, 구 시행령 제5조 제1항): 시가 후보 가운데 시가인 것이 없다.
[법리 market_proved_in_suit] 시가 후보에는 처분 뒤 취소소송의 사실심 변론종결 때까지 나온 자료도 든다. 과세관청이 시가를 평가하기
어렵다고 보아 보충적 평가를 했더라도 그때까지 시가가 증명되면 시가로 세액을 정한다(94누8402, 95누13821, 99두1595, 2004두2356). -/
def HardToAssess (w : World) : Prop :=
  ∀ e, e ∈ w.evidence → ¬ MarketValue w e

/-- 법 제60조 제1항 후단: 상장주식(협회등록·코스닥상장 주식 포함)은 법 제63조 제1항 제1호 가목(구 나목)의
평가액을 시가로 본다. 법 제63조 제2항에 해당하는 주식을 빼는 괄호는 옮기지 않았다.
[법리 listed_deemed_market] 소득세법 시행령 제167조 제5항이 이 조문을 준용하므로, 양도소득의 부당행위계산 부인에서도 상장주식의 시가는
그 평균액(최대주주 등이면 할증)이다(2008두4770, 2008두9140, 2010두4421, 2016두43411, 2016두63439). 거래일의 종가나 거래가격이 아니다. -/
def DeemedMarket (w : World) : Prop :=
  NewLaw w ∧ w.asset = .listedShare

/-! ## 결론 -/

/-- 과세관청의 평가방법이 적법하다(본문 요건).
* 시가로 평가했으면 과세관청이 쓴 가액이 모두 시가여야 한다(법 제60조 제1항·제2항).
  법 제63조 제1항 제1호 가목의 평가액을 시가로 보는 재산(상장주식)이면 매매등의 가액으로 평가할 수 없다(제1항 후단).
* 보충적 평가방법으로 평가했으면 시가를 산정하기 어려운 경우이거나(제3항) 그 평가액을 시가로 보는 재산이어야 하고
  (제1항 후단), 보충적 평가방법을 법령대로 적용했어야 한다.
  [법리 supplementary_only_if_hard] 보충적 평가방법은 시가를 산정하기 어려운 경우에 한하여 쓸 수 있다(2003두5723, 2000두406, 96누9423).

단서(`Excluded`)는 여기에 넣지 않는다. 단서가 없다는 것은 판결문에 문장이 없는 한 전제할 수 없기 때문이다.
법원이 평가를 적법하다고 한 쟁점은 `Lawful w`를, 본문 요건이 빠져 위법하다고 한 쟁점은 `¬ Lawful w`를,
단서로 위법하다고 한 쟁점은 `Excluded w`를 증명한다. -/
def Lawful (w : World) : Prop :=
  match w.method with
  | .market => ¬ DeemedMarket w ∧ w.used ≠ [] ∧ ∀ e, e ∈ w.used → MarketValue w e
  | .supplementary => (HardToAssess w ∨ DeemedMarket w) ∧ w.suppApplied

/-- 과세관청이 시가로 본 가액이 단서의 제외 사유에 해당한다. -/
def Excluded (w : World) : Prop :=
  w.method = .market ∧ ∃ e, e ∈ w.used ∧ ExcludedValue w e

/-- 보충적 평가를 법리에 어긋나게 했다. `Excluded`처럼 위법 사유이므로 `Lawful`에는 넣지 않는다.
* [법리 reserve_not_income] 조특법 제4조·제9조의 준비금 환입액은 가공의 익금이어서 순손익액에 가산할 수 없다(2011두22280).
* [법리 pledge_rule_not_for_net_asset] 구 상속세법 제9조 제4항·시행령 제5조의2는 주식 자체가 담보로 제공된 경우에만 적용하고,
  순자산가액을 산정할 때에는 적용하지 않는다(94누4783, 95누5301).
  [법리 net_asset_market_appraisal] 다만 순자산가액은 객관적이고 합리적인 방법으로 평가된 시가감정에 따라 산정할 수 있으므로, 그렇게 쓴
  가액이 시가이면 담보 특례를 들었다는 것만으로 위법하지 않다(99두8459 [s9-s10]). 그래서 쓴 가액 가운데 시가가 아닌 것이 있어야 한다. -/
def Misapplied (w : World) : Prop :=
  w.method = .supplementary ∧
    ((w.asset = .unlistedShare ∧ w.reserveAddedBack = true) ∨ (OldLaw w ∧ w.netAssetPledgeRule = true ∧ ∃ e, e ∈ w.netAssetUsed ∧ ¬ MarketValue w e))

/-- 과세관청이 경영권과 함께 양도한 거래의 가격을 주식의 시가로 보아 평가했다. `Misapplied`처럼 따로 둔 위법 사유다.
[법리 control_sale_price] 회사의 발행주식을 경영권과 함께 양도하는 경우의 거래가격은 주식만을 양도하는 경우의 객관적 교환가치를 반영하는
일반적인 시가로 볼 수 없다(88누9565, 89누558, 2001두9394, 2005두12022, 2011두198). -/
def ControlPriceMisused (w : World) : Prop :=
  w.method = .market ∧ w.asset.isShare ∧ ∃ e, e ∈ w.used ∧ e.kind = .sale ∧ e.own = true ∧ e.withControl = true

/-- 시가를 산정하기 어려운 토지를 개별공시지가로 평가했다: 법 제60조 제3항, 제61조 제1항 제1호 본문이 정한 방법이다.
단서(개별공시지가가 없는 토지, 배율방법을 쓰는 지역의 토지)에 해당하는지는 `Excluded`처럼 말하지 않는다. -/
def LandPriceRight (w : World) : Prop :=
  NewLaw w ∧ w.asset = .land ∧ w.method = .supplementary ∧ w.publicPriceUsed = true ∧ HardToAssess w

/-- 토지를 평가기준일이 속한 해가 아니라 그 전해의 개별공시지가로 평가했다. 평가방법이 틀렸다는 데까지이고 처분이 위법하다는 말이 아니다:
그 해의 것이 더 높으면 처분 세액이 정당한 세액을 넘지 않을 수 있다(98두16774 [s11]. 96누4411 [s8]은 낮아진 경우다).
[법리 current_year_land_price] 평가기준일에는 그 해의 개별공시지가가 고시되지 않았더라도, 그 뒤 공시기준일을 그 해 1월 1일로 한
개별공시지가가 고시되었으면 그것을 기준으로 토지의 가액을 평가하여야 한다(96누4411, 98두16774, 2007두16493).
구 상속세법 시행령 제5조 제8항이 "직전의" 공시지가를 쓰라고 정한 때에는 그 조항에 따른다(99두2277). 그 조항은 대통령령 제13196호
(1990. 12. 31.)로 삭제되었다가(2007두16493 [s38]) 제14862호(1995. 12. 30.)로 다시 생겼으므로 그 사이의 상속·증여로 한정했다. -/
def LandPriceYearWrong (w : World) : Prop :=
  OldLaw w ∧ 19910101 ≤ w.baseDate ∧ w.baseDate < 19951230 ∧ w.asset = .land ∧ w.method = .supplementary ∧
    w.yearPriceNoticed = some true ∧ ∃ y, w.landPriceYear = some y ∧ y < w.baseDate / 10000

/-- 개인이 법인에 상장주식을 법인세법상 시가(거래일 최종시세가액)로 양도해 소득세법의 부당행위계산 부인을
적용하지 않는 경우(소득세법 시행령 제167조 제6항 본문, 법인세법 시행령 제89조 제1항).
* 최종시세가액을 시가로 보는 문언(대통령령 제19891호, 2007. 2. 28.)은 시행 후 최초로 거래하는 분부터 적용한다
  (같은 영 부칙 제18조 제1항). 그래서 거래일(`baseDate`)이 그날 이후여야 한다.
* 제167조 제6항(대통령령 제18173호)은 2004. 1. 1. 시행 후 신고기한이 도래하는 분부터 적용한다(부칙 제18조).
  위 날짜 조건을 만족하면 충족된다.
단서(부정한 방법)는 적용 배제를 좁힐 뿐이어서 옮기지 않았다.
[법리 corp_price_only] 대가가 법인세법상 시가에 해당할 때에만 적용을 배제한다. 개인과 법인에 쓰는 시가를 하나로 맞추려는 규정이 아니다
(2016두63439). -/
def CorpPriceExempt (w : World) : Prop :=
  w.toCorporation = true ∧ 20070228 ≤ w.baseDate ∧ ∃ p, w.unitPrice = some p ∧ w.closingPrice = some p

/-! ## 2027-01 규칙 추가

`Lawful`의 뜻은 바꾸지 않는다. `Lawful`이 다루지 않는 평가 특례와 보충적 평가의 개별 요소를 따로 둔다.
요소 하나만 말하는 술어는 `docs/inh60/rules.json`의 `weak_goals`에 있다. -/

/-! ### 담보 특례 -/

/-- 담보 특례가 적용되는 법 체계다.
* 구 상속세법 제9조 제4항. 증여재산에는 제34조의5(뒤에 제34조의7)로 준용된다(91누5891 [s8]).
* 상속세 및 증여세법 제66조. 법률 제5582호(1999. 1. 1. 시행) 전에는 문언이 "상속재산"이어서 증여재산에 적용되지 않는다
  (부칙 제2항, 2000두10489 [s7]). -/
def PledgeLawCovers (w : World) : Prop :=
  OldLaw w ∨ (NewLaw w ∧ (w.cause = .inheritance ∨ 19990101 ≤ w.baseDate))

/-- 등기의 시기로 보아 "저당권 등이 설정된 재산"에 해당한다. 평가기준일 당시를 기준으로 가린다
([법리 pledge_at_base] 86누361 [s22-s28], 90누1106 [s11]).
* `standing`: 평가기준일 당시 등기가 있었다.
* `setOn d`: 평가기준일 전에 설정되었다. 상속세 및 증여세법 제66조의 증여이면 다른 특별한 사정이 없는 한 증여일 당일 설정된 것도
  넣는다([법리 pledge_same_day] 2013두1850 [s10]). 그런 사정이 있으면(`special`) 넣지 않는다.
  평가기준일 뒤에 설정된 것은 아니다(90누1106 [s13]). 상속개시일 당일이나 구 상속세법에서 당일 설정된 것은 근거를 찾지 못해 넣지 않았다.
* `goneBefore n`: 원칙은 평가기준일 당시 유효하게 존재해야 하지만, 구 상속세법에서 증여를 원인으로 한 이전등기와 같은 날 먼저
  말소된 경우([법리 pledge_gone_same_day] 89누7481 [s9])와, 특별한 사정이 없는 한 바로 전날 변제로 말소된 경우
  ([법리 pledge_gone_day_before] 91누5891 [s9])는 넣는다. 그보다 앞서 말소된 것은 넣지 않는다. -/
def PledgeCounts (w : World) : PledgeTiming → Prop
  | .standing => True
  | .setOn d => d < w.baseDate ∨ (d = w.baseDate ∧ w.cause = .gift ∧ NewLaw w ∧ w.special ≠ some true)
  | .goneBefore n => OldLaw w ∧ w.cause = .gift ∧ (n = 0 ∨ (n = 1 ∧ w.special ≠ some true))

/-- 저당권·근저당권이 설정된 재산이다(본문 요건). 근저당권도 저당권의 일종이다([법리] 87누934 [s12-s14], 98두7060).
채무자와 소유자가 같은지는 묻지 않는다(91누12585 [s8]). 원인무효 등기와 실제가액을 넘는 채권최고액은
`ClaimValueApplies`에서 뺀다. -/
def PledgedProperty (w : World) : Prop :=
  PledgeLawCovers w ∧ ∃ p, w.pledge = some p ∧ PledgeCounts w p

/-- 채권최고액을 그 재산의 가액으로 쓸 수 있다.
* [법리 void_pledge] 원인무효로 말소되었거나 말소되어야 할 근저당권의 채권최고액은 쓸 수 없다(89누6457 [s14], 92누17365).
* [법리 overstated_ceiling] 채권최고액이 실제가액보다 크게 정해졌다는 점을 납세의무자가 증명하면 특례에서 벗어난다
  (91누2137 전원합의체 [s8], 89누7481 [s8], 90누2390, 94다11835. 86누536 등 반대 판결은 폐기되었다). 모두 구 상속세법 사건이다.
  상속세 및 증여세법 제66조에서도 같은지는 확인하지 못했다. -/
def ClaimValueApplies (w : World) : Prop :=
  PledgedProperty w ∧ ¬ w.pledgeVoid ∧ ¬ w.claimOverstated

/-- 과세관청이 특례를 쓸 수 없는데도 채권최고액을 기준으로 평가했다. -/
def PledgeMisused (w : World) : Prop :=
  w.claimUsed = true ∧ ¬ ClaimValueApplies w

/-- 공동저당된 재산에 특례가 적용되어, 담보하는 채권액을 공동저당된 재산의 평가기준일 현재의 가액으로 안분한 금액이
법 제66조의 "담보하는 채권액"이 된다(시행령 제63조 제1항 제2호·제3호). 안분한 금액이 얼마인지는 말하지 않는다. -/
def ApportionedClaimApplies (w : World) : Prop :=
  NewLaw w ∧ PledgedProperty w ∧ w.jointPledge = true

/-- 저당권이 설정된 재산을 담보하는 채권액으로만 평가했는데 그 가액이 시가보다 적다. 법 제66조는 담보하는 채권액을 기준으로 한 가액과
제60조의 가액 중 "큰 금액"을 그 재산의 가액으로 하므로 위법하다. -/
def PledgeBelowMarket (w : World) : Prop :=
  NewLaw w ∧ PledgeLawCovers w ∧ w.claimUsed = true ∧
    ∃ c e, w.claimValue = some c ∧ e ∈ w.evidence ∧ MarketValue w e ∧ c < e.amount

/-! ### 신고하지 않은 재산의 평가시점 -/

/-- 상속세·증여세 "부과 당시의 가액"으로 평가하던 체계다: 구 상속세법(1988. 12. 26. 법률 제4022호로 개정되기 전의 것)
제9조 제2항(증여는 제34조의5로 준용), 신고하지 않은 경우. -/
def ImposedTimeValue (w : World) : Prop :=
  OldLaw w ∧ w.baseDate < 19890101 ∧ w.filedOn = none

/-- 날 `d`에는 과세관청이 재산이 있음을 알았고 세금을 부과할 수 있었다.
[법리 imposable_time] 신고기간(제20조: 6개월) 안에는 알았더라도 부과할 수 없다(90누6187, 91누4348 [s8]). -/
def ImposableOn (w : World) (d : Date) : Prop :=
  (∃ k, w.knownOn = some k ∧ k ≤ d) ∧ monthsAfter w.baseDate 6 < d

/-- [법리 imposable_time] "부과 당시의 가액"은 과세관청이 재산이 있음을 알고 부과할 수 있었던 때의 가액이다. 현실로 부과한 때 등
그보다 늦은 때를 골라 평가한 것은 위법하다(90누6187, 91누6931, 92누4840 [s11]). `Misapplied`처럼 따로 둔 위법 사유다.
92누4840은 "특별한 사정이 없는 한"이라는 유보를 달았으므로 그런 사정이 있으면(`special`) 이 사유가 없다. -/
def ValuedTooLate (w : World) : Prop :=
  ImposedTimeValue w ∧ w.special ≠ some true ∧ ∃ d u, ImposableOn w d ∧ w.valuedAsOf = some u ∧ d < u

/-- 특정지역 배율방법(구 시행령 제5조 제2항 제1호 가목)을 쓸 수 있는 시점이다: 과세관청이 부과할 수 있는 어느 때라도
이미 특정지역으로 고시되어 있었다. 과세관청이 재산을 안 날이 나와 있으면 그날 뒤만 보고, 나와 있지 않으면
신고기간이 지난 모든 날에 고시가 있었어야 한다. [법리 imposable_time] 신고기간(6개월) 안에는 부과할 수 없으므로 그 기간의 날은 보지
않는다(90누6187, 91누4348 [s8]). 시가를 산정하기 어렵다는 요건은 따로다. -/
def ZoneRatioTimely (w : World) : Prop :=
  ImposedTimeValue w ∧ w.zoneRatioUsed = true ∧
    ∃ n, w.zoneNoticeOn = some n ∧
      ∀ d, monthsAfter w.baseDate 6 < d → (∀ k, w.knownOn = some k → k ≤ d) → n ≤ d

/-! ### 증명책임 -/

/-- [법리 hardship_burden] 시가를 산정하기 어려워 보충적 평가방법을 쓸 수밖에 없었다는 점의 증명책임은 과세관청에 있다(86누862, 94누3032, 90누5795).
[법리 supplementary_only_if_hard] 보충적 평가방법은 시가를 산정하기 어려울 때에만 쓸 수 있다.
과세관청이 그 점에 관해 아무 증명도 하지 않았으면 보충적 평가에 따른 처분은 위법하다. 낸 증거가 넉넉한지는 다루지 않는다.
평가액을 시가로 보는 재산(`DeemedMarket`)이면 이 요건이 없다. -/
def HardshipUnproved (w : World) : Prop :=
  w.method = .supplementary ∧ ¬ DeemedMarket w ∧ w.hardshipShown = some false

/-! ### 시가가 오르던 때의 앞선 감정가액 -/

/-- [법리 rising_market_appraisal] 부동산 시가가 오르던 때에는 평가기준일에 앞서 한 감정가액이 평가기준일의 시가보다 높다고 할 수 없으므로,
그 사이에 시가의 하락 같은 특별한 사정이 없으면 그 감정가액을 평가기준일의 시가로 본다
(84누325, 85누301, 88누11544). 이 판결들이 다룬 시기(1980년대까지의 증여·상속)로 한정했다. 판결들은 "근접한" 때의 감정이라는 점을
들었으므로, 받아들인 간격 가운데 가장 긴 약 1년 9개월(88누11544) 안의 감정으로 한정했다. -/
def PriorAppraisalServes (w : World) : Prop :=
  OldLaw w ∧ w.baseDate < 19890101 ∧ w.asset.isRealEstate ∧ w.method = .market ∧
    ∃ e, e ∈ w.used ∧ e.kind = .appraisal ∧ e.own = true ∧
      (∃ t, e.date = some t ∧ monthsBefore w.baseDate 21 ≤ t ∧ t ≤ w.baseDate) ∧ ¬ w.fallen e

/-! ### 보험계약상 지위 -/

/-- 날짜의 일련번호(그레고리력). 청약철회기간의 일수를 세는 데 쓴다. -/
def dayNumber (d : Date) : Nat :=
  let y := d / 10000
  let m := d / 100 % 100
  let y' := if m ≤ 2 then y - 1 else y
  let m' := if m ≤ 2 then m + 9 else m - 3
  365 * y' + y' / 4 - y' / 100 + y' / 400 + (153 * m' + 2) / 5 + d % 100

/-- 평가기준일에 청약철회기간이 지나지 않았다. -/
def WithdrawOpen (w : World) : Prop :=
  ∃ e, w.withdrawEnd = some e ∧ w.baseDate ≤ e

/-- 평가기준일에 청약철회기간이 지났다. -/
def WithdrawClosed (w : World) : Prop :=
  (∃ e, w.withdrawEnd = some e ∧ e < w.baseDate) ∨
  (∃ a n, w.policyAppliedOn = some a ∧ w.withdrawDays = some n ∧ dayNumber a + n < dayNumber w.baseDate)

/-- 보험료 환급권의 가액은 청약철회기간 안이면 납입보험료 전액, 지났으면 해지환급금이다
(2015두49986 [s22], 2015두51613 [s22], 2015두53046 [s18]). -/
def RefundBasis (w : World) (b : PolicyBasis) : Prop :=
  (b = .premium ∧ WithdrawOpen w) ∨ (b = .surrender ∧ WithdrawClosed w)

/-- [법리 policy_highest_right] 보험계약상 지위는 그 자체의 시가를 곧바로 산정할 방법이 없으므로, 특별한 사정이 없는 한 거기서 나오는
양립할 수 없는 권리들(보험료 환급권, 연금 등을 받을 권리)의 가액 가운데 가장 높은 것을 기준으로 과세한다
(2015두49986 [s10-s11], 2015두53046 [s10], 2015두51613 [s13], 2015두59303 [s12]). `b`가 그 기준이다. -/
def PolicyValueIs (w : World) (b : PolicyBasis) : Prop :=
  w.insurancePolicy = true ∧ w.special ≠ some true ∧
    ((w.annuityLower = some true ∧ RefundBasis w b) ∨ (w.annuityLower = some false ∧ b = .annuity))

/-- 과세관청이 옳은 기준으로 보험계약상 지위를 평가했다. -/
def PolicyValuedRight (w : World) : Prop :=
  ∃ b, w.policyUsed = some b ∧ PolicyValueIs w b

/-- 과세관청이 옳은 기준과 다른 기준으로 보험계약상 지위를 평가했다. -/
def PolicyValuedWrong (w : World) : Prop :=
  ∃ b c, w.policyUsed = some b ∧ PolicyValueIs w c ∧ b ≠ c

/-! ### 비상장주식 보충적 평가의 요소 -/

/-- 평가할 비상장주식의 발행법인이 가진 다른 비상장법인 주식을 순자산가액 산식으로 평가할 때 그 법인의 영업권도 넣는다.
* 구 상속세법 시행령 제5조 제6항 제1호 (아)목: 100분의 10 이하를 가진 경우에는 장부가액으로 평가한다.
* [법리 subsidiary_over_ten_percent] 그 반대해석상 100분의 10을 넘게 가졌으면 (다)목의 산식으로 평가한다(2002두9322 [s11-s12]). 이 말은 이 판결에만 있다.
  (아)목이 언제부터 시행되었는지는 원문이 없어 확인하지 못했다.
* [법리 goodwill_in_net_asset] (다)목 산식의 순자산가액에는 그 법인의 영업권이 당연히 포함된다(91누13205. 평가할 주식의 발행법인 자신에 관한 판결이다). -/
def SubsidiaryGoodwillCounts (w : World) : Prop :=
  OldLaw w ∧ w.asset = .unlistedShare ∧ ∃ r, w.subsidiaryPermille = some r ∧ 100 < r

/-- 순자산가액에서 부채로 빼는 세금이다: 평가기준일까지 재산평가액에 들어 있는 소득에 대해 이미 부과되었거나 부과될 것이
확정적인 법인세 등([법리 tax_debt_certain] 구 상속세법 시행규칙 제5조 제3항 제1호 "상속개시일까지 발생된 소득에 대한 법인세", 90누4136, 96누16308).
* [법리 reserve_tax_uncertain] 손금에 넣은 준비금처럼 아직 익금에 산입되지 않은 금액에는 법인세가 부과될지 불확실하므로 아니다(90누4136 [s9]).
* [법리 revaluation_gain_not_debt] 고정자산 평가차익은 익금에 산입하지 않으므로(구 법인세법 제15조 제1항 제5호, 구 자산재평가법 제33조
  제1항) 아니다(96누16308, 2000두5180). 다만 평가기준일 현재 해산이 확정되었으면 청산소득이 된다. -/
def TaxIsDebt (w : World) : FutureTax → Prop
  | .accruedIncome => True
  | .notYetIncome => False
  | .revaluationGain => w.dissolved = some true

/-- 다투는 장래 세금은 구 상속세법 체계의 순자산가액에서 부채로 빼지 않는다. -/
def FutureTaxNotDebt (w : World) : Prop :=
  OldLaw w ∧ ∃ t, w.futureTax = some t ∧ ¬ TaxIsDebt w t

/-- 회원에게서 받은 입회금·보증금을 현재가치로 할인한 가액을 부채로 뺀 다음, 원금과의 차액(선수수익)까지 따로 부채로 뺄 수는
없다. 입회금·보증금 등의 채무가액은 시행령 제58조 제2항(대통령령 제22042호, 2010. 2. 18.~)과 시행규칙 제18조의2
제2항이 정한 방법으로 평가한 가액으로 하기 때문이다.
[법리 deposit_gap_not_debt] 조문은 채무가액의 평가방법만 말한다. 차액이 용역채무 같은 별개의 부채도 아니라는 것은 2020두54265와 그 하급심([a18-a19, b66])의
판단이다. -/
def DepositGapNotDebt (w : World) : Prop :=
  NewLaw w ∧ 20100218 ≤ w.baseDate ∧ w.asset = .unlistedShare ∧
    w.depositAtPresentValue = true ∧ w.depositGapDeducted = true

/-- [법리 suit_claim_confirmed] 평가기준일에 소송 중이던 권리도 그 뒤 과세처분취소소송의 변론종결 전에 판결 등으로 내용과 범위가 확정되었으면
확정된 가액으로 평가해 순자산가액에 넣는다(92누10982, 2002두110. 구 상속세법 시행령 제7조 제4호). 두 판결 모두 "다른 특별한 사정이 없는 한"이라는 유보를
달았으므로 그런 사정이 있으면(`special`) 넣지 않는다. 두 판결은 상속재산인 권리 자체에 관한 것이고, 비상장법인이 다투던 권리를 순자산가액에
넣는다는 것은 2003두6153 [s9-s10]이 말한다. -/
def SuitClaimCounts (w : World) : Prop :=
  OldLaw w ∧ w.claimInSuit = true ∧ w.suitConfirmed = some true ∧ w.special ≠ some true

/-- 시행규칙 제17조의3 제1항이 정한 사유가 있다: 1주당 최근 3년간 순손익액의 가중평균액에 의하는 것이 불합리한 경우다.
* 제1호: 사업개시 후 3년 미만(재정경제부령 제425호로 삭제된 2005. 3. 19. 전까지).
* 제3호: 평가기준일 전 3년이 되는 날이 속하는 사업연도 개시일부터 평가기준일까지 합병 등을 한 경우. 여기서는 평가기준일 전 3년 안의 것만 적었다.
  [법리 absorbed_subsidiary_as_merger] 완전모회사가 자회사를 청산해 모든 자산·부채를 그대로 승계한 경우도 특별한 사정이 없는 한 든다(2014두14228).
* 제7호(재정경제부령 제342호, 2004. 1. 1.~): 주요 업종에서 정상적인 매출발생기간이 3년 미만.
  [법리 line_change_sales_period] 주요 업종이 바뀐 뒤의 기간이 3년에 못 미치는 경우도 특별한 사정이 없는 한 든다(2011두9140).
* 그 밖의 호는 `atypicalYears`로 받는다. -/
def AtypicalGround (w : World) : Prop :=
  (w.baseDate < 20050319 ∧ ∃ s, w.businessStart = some s ∧ w.baseDate < monthsAfter s 36) ∨
  (w.subsidiaryAbsorbed = true ∧ ∃ d, w.absorbedOn = some d ∧ monthsBefore w.baseDate 36 ≤ d ∧ d ≤ w.baseDate) ∨
  (20040101 ≤ w.baseDate ∧ ∃ s, w.noSalesBefore = some s ∧ w.baseDate < monthsAfter s 36) ∨
  w.atypicalYears

/-- 비상장주식의 1주당 순손익가치를 쓸 수 없는 순손익액으로 산정했다. `Misapplied`처럼 따로 둔 위법 사유다.
* [법리 atypical_profit_barred] 시행규칙 제17조의3 제1항 각 호의 사유가 있으면 특별한 사정이 없는 한 제1호의 가액(최근 3년간 순손익액의
  가중평균액)을 기초로 산정할 수 없다. 추정이익(제2호)을 쓸 수 없는 경우에도 같다(2010두26988, 2011두9140, 2011두31253, 2021두53320).
* [법리 short_period_profit_barred] 최근 3년에 못 미치는 기간의 순손익액으로 산정하는 것도 객관적이고 합리적이라는 특별한 사정이
  없는 한 위법하다(2010두26988, 2011두9140). 여기서는 위 사유가 있는 경우로 한정했다.
기간은 시행규칙 제17조의3 제1항이 생긴 2001. 4. 3.부터 시행령 제56조가 바뀐 2014. 2. 21. 전까지로 한정했다. -/
def ProfitBasisMisused (w : World) : Prop :=
  NewLaw w ∧ 20010403 ≤ w.baseDate ∧ w.baseDate < 20140221 ∧ w.asset = .unlistedShare ∧ AtypicalGround w ∧
    (w.profitBasis = some .pastThreeYears ∨ w.profitBasis = some .underThreeYears) ∧ w.special ≠ some true

/-- 임대된 토지를 법 제61조 제7항의 방법이 아닌 방법으로 평가했다. `Misapplied`처럼 따로 둔 위법 사유다.
시행령 제50조 제7항은 1년간 임대료를 일정한 율로 나눈 금액과 임대보증금의 합계액만 말한다.
[법리 rent_split_not_statutory] 그 환산가액을 토지와 건물의 기준시가 비율로 안분하라는 기본통칙은 법 제61조 제7항의 해석방법으로
받아들일 수 없고 처분의 근거도 되지 못한다(2007두10884). 안분은 대통령령 제22042호(2010. 2. 18.)가 제50조 제8항을 신설해 정했으므로
그 개정 전의 시행령이 적용되는 경우로 한정했다. -/
def RentSplitMisused (w : World) : Prop :=
  NewLaw w ∧ w.method = .supplementary ∧ w.rentSplit = true ∧ ∃ n, w.decreeBefore = some n ∧ n ≤ 22042

/-- 1주당 순손익가치를 시행령 제56조 제1항 제1호의 가액(평가기준일 이전 3개 사업연도)으로 산정한 것이 옳다.
시행규칙 제17조의3 제1항 각 호의 사유가 있을 때에만 제2호(추정이익)로 하거나(2001년) 할 수 있고(2002년부터), 평가기준일이 속하는
사업연도의 순손익을 넣는 산식은 없다. 문언이 "제1호의 가액으로 하되 …"이던 때(대통령령 제17039호, 2001. 1. 1.부터 제25195호로
바뀐 2014. 2. 21. 전까지)로 한정했다. -/
def ProfitBasisRight (w : World) : Prop :=
  NewLaw w ∧ 20010101 ≤ w.baseDate ∧ w.baseDate < 20140221 ∧ w.asset = .unlistedShare ∧
    w.profitBasis = some .pastThreeYears ∧ ¬ AtypicalGround w

/-- 장외등록법인 주식을 증권업협회기준가격으로 평가할 수 없다: 평가기준일 전후 6개월 안에 매매거래가 정지되거나
투자유의종목으로 지정·고시되었다(구 상속세법 시행령 제5조 제6항 제1호 (나)목 단서, 구 시행규칙 제5조 제13항 제1호).
[법리 otc_rule_within_mandate] 그 시행규칙 규정은 시행령의 위임 범위 안에 있어 유효하다(2003두8838 [s16]). 이 규칙은 그 말에 기댄다. -/
def OtcPriceBarred (w : World) : Prop :=
  OldLaw w ∧ w.asset = .listedShare ∧
    ∃ d, w.otcCautionOn = some d ∧ monthsBefore w.baseDate 6 ≤ d ∧ d ≤ monthsAfter w.baseDate 6

/-! ### 증여이익을 계산할 때의 평가 -/

/-- 법 제63조(제3항의 할증과 결손법인 제외를 포함)를 적용하는 평가기준일.
상장이익(법 제41조의3)은 정산기준일을 기준으로 계산하고(제2항), 상장된 주식의 가액도 정산기준일 현재
법 제63조로 평가하므로(시행령 제31조의6 제3항 제1호) 정산기준일이다. [법리] 할증 제외 여부를 가리는 때도 법 제60조 제1항 전단에도
불구하고 정산기준일이라는 것([법리 settlement_reference_date])은 조문에 바로 적혀 있지 않고 2016두39726 [s19]의 해석이다. 그 밖에는 상속개시일·증여일(법 제60조 제1항)이다. -/
def ReferenceDate (w : World) (d : Date) : Prop :=
  (w.listingGain = true ∧ w.settlementDate = some d) ∨ (w.listingGain = false ∧ d = w.baseDate)

/-- 과세관청이 법이 정한 평가기준일로 법 제63조를 적용했다. -/
def ReferenceDateRight (w : World) : Prop :=
  NewLaw w ∧ ∃ d, w.valuedAsOf = some d ∧ ReferenceDate w d

/-- 실권주 재배정에 따른 증여이익 산식(시행령 제29조 제2항 제1호, 1997. 1. 1.~)의 "증자 전의 1주당 평가가액"을 옳게 산정했다.
[법리 pre_issue_value] 증자 직전 시점을 기준으로 시행령 제54조부터 제56조까지에 따라 산정한 금액이다. 바로 앞에 한 다른 증자 뒤의
신주 가액을 그대로 쓰는 것이 아니다(2005두2063 [s12]). -/
def PreIssueValueRight (w : World) : Prop :=
  NewLaw w ∧ w.cause = .gift ∧ w.preIssueValue = some .supplementaryJustBefore

/-- 특정법인에 대한 채무면제로 주주가 얻은 이익(법 제41조)을 잘못 계산했다.
구 시행령 제31조 제5항(뒤에 제6항)은 "증가된 주식 1주당 가액"에 주식수를 곱하도록 했다(대통령령 제18177호로 바뀌기 전,
2003. 12. 31.까지의 증여분). [법리 compare_before_after] 그 가액은 거래 전후의 주식가액을 비교해 산정해야 하고, 채무면제액을 주식수로
나눈 금액을 쓸 수 없다(2004두4727, 2004두4734, 2006두19693, 2003두4249 [s8]). 판결들이 나누는 것을 허용하지 않은 것은 거래를 전후한
1주당 가액이 부수인 경우다. 여기서는 전후를 비교하지 않은 계산방법이 틀렸다는 데까지만 말한다. -/
def ForgivenessMisvalued (w : World) : Prop :=
  NewLaw w ∧ w.cause = .gift ∧ w.baseDate < 20040101 ∧ w.forgivenPerShare = true

/-! ### 상속받은 재산의 취득가액 -/

/-- 취득 당시의 시가를 확인할 수 있다: 그 평가액을 시가로 보는 재산이거나 시가인 가액 자료가 있다. -/
def AcquisitionValueKnown (w : World) : Prop :=
  DeemedMarket w ∨ ∃ e, e ∈ w.evidence ∧ MarketValue w e

/-- 상속받은 재산의 취득가액으로 환산가액을 쓴 것이 위법하다. 매입하거나 만든 것이 아닌 자산의 취득가액은 취득 당시의
시가이고(구 소득세법 시행령 제163조 제1항 제1호, 제89조 제1항 제3호), 환산가액은 취득 당시의 실지거래가액을 확인할 수
없을 때에만 쓴다(구 소득세법 제97조 제1항 제1호 나목). [법리 inherited_cost_market] 상속세 및 증여세법이 시가로 보는 평가액을
소득세법 시행령의 취득 당시 시가로 볼 수 있다는 것은 2005두15144 [s13]의 해석이다. 구 상속세법 때의 상속에는 다른 취지의 판결(92누18481)이 있어 넣지 않았다. -/
def ConvertedCostBarred (w : World) : Prop :=
  NewLaw w ∧ w.cause = .inheritance ∧ w.convertedCost = true ∧ AcquisitionValueKnown w

/-- 상속세 결정 때 정한 가액이 취득가액으로 굳어지지 않아, 상속인이 상속개시 당시의 시가를 내세워 다툴 수 있다.
[법리 determined_value_open] 과세관청이 상속재산을 보충적 평가방법으로 평가했더라도 상속 당시의 시가가 증명되면 그 시가를 기준으로 하고,
세무서장 등이 결정한 가액이 있다는 이유(소득세법 시행령 제163조 제9항 괄호)로 달라지지 않는다. 결정 가액이 객관성과
합리성을 갖춘 시가로 인정될 때에만 그 괄호가 적용된다(2025두32147 [s22-s23, s27], 2022두67357 [s26-s27, s32]). 실제로 다른 시가가 있는지는 따로다. -/
def DeterminedValueContestable (w : World) : Prop :=
  NewLaw w ∧ w.cause = .inheritance ∧ w.determinedCost = true ∧ w.method = .supplementary

/-! ### 과세관청의 감정 의뢰 -/

/-- 과세관청이 신고를 받은 뒤 스스로 감정을 의뢰해 시가를 확인하는 것이 허용된다.
시행령 제49조 제1항 단서(대통령령 제29533호, 2019. 2. 12.)는 평가기간이 지난 뒤부터 법정결정기한까지의 감정가액도 시가에
포함할 수 있게 하면서 감정을 의뢰하는 사람을 제한하지 않는다. [법리 office_appraisal] 기존 감정가액이 없으면 과세관청이 의뢰한 감정에도
적용되고 조세법률주의·조세평등주의에 어긋나지 않는다(2024두54348 [s23, s30-s31], 2024두61780 [s25, s32-s33]).
그 감정가액이 시가인지(가격변동, 심의)는 `MarketValue`가 따로 가린다. -/
def OfficeAppraisalAllowed (w : World) : Prop :=
  NewLaw w ∧ 20190212 ≤ w.baseDate ∧ w.priorAppraisal = some false ∧
    ∃ c, w.officeCommissionedOn = some c ∧ monthsAfter w.baseDate (monthsFwd w.cause) < c ∧ c ≤ deadlineOf w.cause w.baseDate

/-! ### 추가한 규칙의 점검 -/

/-- 평가기준일 뒤에 설정된 근저당권으로는 담보 특례가 적용되지 않는다. -/
theorem not_pledged_of_later {w : World} {d : Date} (h : w.pledge = some (.setOn d)) (hd : w.baseDate < d) :
    ¬ PledgedProperty w := by
  intro ⟨_, p, hp, hc⟩
  rw [h] at hp
  cases hp
  rcases hc with h1 | ⟨h1, _⟩
  · exact absurd h1 (Nat.not_lt.mpr (Nat.le_of_lt hd))
  · exact absurd hd (h1 ▸ Nat.lt_irrefl _)

/-- 같은 청약철회기간 안에서 지났다는 것과 지나지 않았다는 것이 함께 서지 않는다. -/
theorem not_open_and_closed {w : World} (ho : WithdrawOpen w) (ha : w.policyAppliedOn = none) :
    ¬ WithdrawClosed w := by
  obtain ⟨e, he, h1⟩ := ho
  rintro (⟨e', he', h2⟩ | ⟨a, n, h3, _⟩)
  · rw [he] at he'
    cases he'
    exact absurd h1 (Nat.not_le.mpr h2)
  · rw [ha] at h3
    cases h3

/-- 신고기간이 지난 다음 날보다 앞서서는 부과할 수 없다. -/
theorem not_imposable_in_filing {w : World} {d : Date} (h : d ≤ monthsAfter w.baseDate 6) : ¬ ImposableOn w d :=
  fun hi => absurd hi.2 (Nat.not_lt.mpr h)

/-! ## 규칙에 관한 일반 정리 -/

/-- `P`가 `Q`를 함의하면 `DatesIn`도 그렇다. -/
theorem DatesIn.mono {w : World} {e : Evidence} {P Q : Date → Prop} (h : ∀ t, P t → Q t)
    (d : DatesIn w e P) : DatesIn w e Q := by
  obtain ⟨⟨t, ht, hp⟩, ha⟩ := d
  refine ⟨⟨t, ht, h t hp⟩, fun hk => ?_⟩
  cases ha hk with
  | inl h14 => exact Or.inl h14
  | inr hx =>
    obtain ⟨p, hp1, hp2⟩ := hx
    exact Or.inr ⟨p, hp1, h p hp2⟩

/-- 원인과 평가기준일을 알면 평가기간 해당 여부는 계산으로 정해진다(`h`는 `rfl`). -/
theorem inPeriod_of {w : World} {t : Date} {c : Cause} {d : Date} (hc : w.cause = c) (hd : w.baseDate = d)
    (h : inPeriodOf c d t = true) : InPeriod w t := by
  unfold InPeriod
  rw [hc, hd]
  exact h

/-- 원인과 평가기준일을 알면 평가기간 밖이라는 것도 계산으로 정해진다(`h`는 `rfl`). -/
theorem not_inPeriod_of {w : World} {t : Date} {c : Cause} {d : Date} (hc : w.cause = c) (hd : w.baseDate = d)
    (h : inPeriodOf c d t = false) : ¬ InPeriod w t := by
  unfold InPeriod
  rw [hc, hd, h]
  exact Bool.false_ne_true

/-- 가액 자료의 날이 평가기간 밖이면 `DatesIn w e (InPeriod w)`가 아니다. -/
theorem not_datesIn_of {w : World} {e : Evidence} {t : Date} (hd : e.date = some t) (hn : ¬ InPeriod w t) :
    ¬ DatesIn w e (InPeriod w) := by
  intro h
  obtain ⟨⟨t', ht, hp⟩, _⟩ := h
  rw [hd] at ht
  cases ht
  exact hn hp

/-- 구법 체계와 신법 체계는 함께 성립하지 않는다. -/
theorem not_old_and_new (w : World) (ho : OldLaw w) (hn : NewLaw w) : False := by
  unfold OldLaw at ho
  unfold NewLaw at hn
  cases h : w.act with
  | none => simp only [h] at ho hn; exact absurd ho (Nat.not_lt.mpr hn)
  | some a => simp only [h] at ho hn; rw [ho] at hn; cases hn

/-- 객관적 교환가치를 반영하지 않는 가액은 시가가 아니다. -/
theorem not_market_of_not_sound {w : World} {e : Evidence} (h : ¬ w.sound e) : ¬ MarketValue w e := by
  intro m
  cases m with
  | general _ hs _ => exact h hs
  | decree _ _ _ _ hs => exact h hs
  | outOfPeriod _ _ _ _ _ _ _ hs => exact h hs
  | similar _ _ _ _ _ _ hs => exact h hs
  | similarOut _ _ _ _ _ _ _ _ _ hs => exact h hs

/-- 해당 재산의 가액이 평가기간 밖이고 평가기준일 현재의 가액이라고 볼 수 없으면 시가가 아니다. -/
theorem not_market_of_unstable {w : World} {e : Evidence} (ho : e.own = true) (hs : ¬ Stable w e)
    (hp : ¬ DatesIn w e (InPeriod w)) : ¬ MarketValue w e := by
  intro m
  cases m with
  | general _ _ h => exact hs h
  | decree _ _ _ h _ => exact hp h
  | outOfPeriod _ _ _ _ _ h _ _ => exact hs (Or.inr h)
  | similar _ _ h _ _ _ _ => rw [ho] at h; cases h
  | similarOut _ _ h _ _ _ _ _ _ _ => rw [ho] at h; cases h

/-- 구법 체계에서는 평가기준일 현재의 가액이라고 볼 수 없는 가액은 시가가 아니다. -/
theorem not_market_old_of_unstable {w : World} {e : Evidence} (ho : OldLaw w) (hs : ¬ Stable w e) :
    ¬ MarketValue w e := by
  intro m
  cases m with
  | general _ _ h => exact hs h
  | decree hn _ _ _ _ => exact not_old_and_new w ho hn
  | outOfPeriod hn _ _ _ _ _ _ _ => exact not_old_and_new w ho hn
  | similar hn _ _ _ _ _ _ => exact not_old_and_new w ho hn
  | similarOut hn _ _ _ _ _ _ _ _ _ => exact not_old_and_new w ho hn

/-- 시가 후보가 모두 객관적 교환가치를 반영하지 않으면 시가를 산정하기 어려운 경우다. -/
theorem hard_of_all_unsound {w : World} (h : ∀ e, e ∈ w.evidence → ¬ w.sound e) : HardToAssess w :=
  fun e he => not_market_of_not_sound (h e he)

/-- 시가 후보가 하나라도 시가이면 시가를 산정하기 어려운 경우가 아니다. -/
theorem not_hard_of_market {w : World} {e : Evidence} (he : e ∈ w.evidence) (hm : MarketValue w e) :
    ¬ HardToAssess w :=
  fun h => h e he hm

/-- 시가가 있고 그 평가액을 시가로 보는 재산도 아니면 보충적 평가는 적법하지 않다. -/
theorem not_lawful_supp_of_market {w : World} (hm : w.method = .supplementary) (hh : ¬ HardToAssess w)
    (hd : ¬ DeemedMarket w) : ¬ Lawful w := by
  intro h
  simp only [Lawful, hm] at h
  cases h.1 with
  | inl a => exact hh a
  | inr a => exact hd a

/-- 보충적 평가방법을 법령대로 적용하지 않았으면 보충적 평가는 적법하지 않다. -/
theorem not_lawful_supp_of_misapplied {w : World} (hm : w.method = .supplementary) (hs : ¬ w.suppApplied) :
    ¬ Lawful w := by
  intro h
  simp only [Lawful, hm] at h
  exact hs h.2

/-- 과세관청이 시가로 본 가액 가운데 시가가 아닌 것이 있으면 그 평가는 적법하지 않다. -/
theorem not_lawful_market_of_not_market {w : World} {e : Evidence} (hm : w.method = .market)
    (he : e ∈ w.used) (hn : ¬ MarketValue w e) : ¬ Lawful w := by
  intro h
  simp only [Lawful, hm] at h
  exact hn (h.2.2 e he)

/-- 그 평가액을 시가로 보는 재산(상장주식)을 매매등의 가액으로 평가했으면 그 평가는 적법하지 않다. -/
theorem not_lawful_market_of_deemed {w : World} (hm : w.method = .market) (hd : DeemedMarket w) :
    ¬ Lawful w := by
  intro h
  simp only [Lawful, hm] at h
  exact h.1 hd

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  act := none
  cause := .inheritance
  baseDate := 20000101
  assessedOn := none
  filedOn := none
  asset := .other
  method := .supplementary
  used := []
  evidence := []
  sound := fun _ => False
  stable := fun _ => False
  similar := fun _ => False
  singleAppraiserOk := fun _ => False
  suppApplied := False
  reserveAddedBack := false
  netAssetPledgeRule := false
  unfit := fun _ => False
  notAsIs := fun _ => False
  insiderBuyer := fun _ => False
  toCorporation := false
  unitPrice := none
  closingPrice := none
  reasonableTrade := False
  pledge := none
  claimUsed := false
  pledgeVoid := False
  claimOverstated := False
  knownOn := none
  valuedAsOf := none
  zoneNoticeOn := none
  zoneRatioUsed := false
  hardshipShown := none
  insurancePolicy := false
  policyUsed := none
  policyAppliedOn := none
  withdrawDays := none
  withdrawEnd := none
  annuityLower := none
  subsidiaryPermille := none
  futureTax := none
  dissolved := none
  depositAtPresentValue := false
  depositGapDeducted := false
  preIssueValue := none
  claimInSuit := false
  suitConfirmed := none
  profitBasis := none
  atypicalYears := False
  otcCautionOn := none
  listingGain := false
  settlementDate := none
  forgivenPerShare := false
  convertedCost := false
  determinedCost := false
  officeCommissionedOn := none
  priorAppraisal := none
  fallen := fun _ => False
  businessStart := none
  noSalesBefore := none
  subsidiaryAbsorbed := false
  absorbedOn := none
  rentSplit := false
  decreeBefore := none
  publicPriceUsed := false
  landPriceYear := none
  yearPriceNoticed := none
  netAssetUsed := []
  claimValue := none
  jointPledge := false
  special := none

end VJK.Gift.Valuation

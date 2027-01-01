import VerifiedJudgeKr.Basic

/-!
# 취득세 과세표준 (명제 규칙)

지방세법 제10조~제10조의6·시행령 제18조, 구 지방세법 제111조·구 시행령 제82조의2·제82조의3·제80조의2.

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/지방세법/…/index.tsv`와
`docs/acq10/rules.json`, 버전표는 `docs/acq10/versions.md`에 있다. 각 정의 옆에 조문 위치와 공포번호·시행일을 적는다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것. 취득일, 취득 원인, 자료의 종류,
   처분이 과세표준으로 삼은 가액의 종류·금액, 비용의 이름 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드와 `docs/acq10/rules.json`의 `evaluative` 목록):
   "그 자료로 사실상의 취득가격이 입증된다", "취득 대상이 아닌 물건에 관한 비용이다"처럼 원자 사실로 풀지 못한 판단.
   판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓸 수 있다.
3. **법령 규칙**(이 파일의 `def`): 조문을 옮긴 명제. 판례 법리에서 온 요건은 `[법리]`로 표시하고
   출처 판결을 `docs/acq10/rules.json`의 `doctrines`에 적는다.

질문은 둘이다.

* 과세표준의 **종류**: 처분(또는 다투어지는 신고)이 과세표준으로 삼은 가액의 종류가 조문이 정한 것인가
  (`ActualBaseOk`, `ActualBaseBarred`, `DefaultBaseOk`, `DefaultBaseBarred`, `InstallmentOk`, `ShareholderOk`, `NewBaseOk` 등).
* 취득가격의 **범위**: 어떤 비용을 과세표준에 넣은(뺀) 것이 조문과 맞는가(`CostLawful`, `CostUnlawful`).

단서·괄호의 제외 사유(`Para5Excluded`, `CostOut`)는 본문 요건(`Para5`, `CostIn`)과 따로 둔다.
제외 사유가 "없다"는 것은 판결문에 문장이 없는 한 전제할 수 없기 때문이다. 사람 검토 전이다.
-/

namespace VJK.LocalTax.AcqBase

/-! ## 원자 사실의 어휘 -/

/-- 취득의 원인(사실). 유상·무상의 구분은 `Gratuitous`가 정한다. -/
inductive Cause
  /-- 매매(수용·협의취득, 경매·공매로 사는 것 포함). -/
  | sale
  /-- 교환. -/
  | exchange
  /-- 증여. -/
  | gift
  /-- 기부. -/
  | donation
  /-- 상속. -/
  | inheritance
  /-- 법인의 합병. -/
  | merger
  /-- 법인에 대한 현물출자. -/
  | inKind
  /-- 건축(신축·증축·개축), 공유수면 매립·간척 등 원시취득. -/
  | construction
  /-- 토지의 지목변경, 차량 등의 종류변경(간주취득). -/
  | landChange
  /-- 과점주주가 되어 법인의 부동산 등을 취득한 것으로 보는 경우(간주취득). -/
  | majorShareholder
  /-- 양쪽이 금전이 아닌 재산권을 서로 이전하기로 한 약정(한쪽이 돈을 보태는 것 포함)으로 취득한 것.
  법원이 약정의 이름이 아니라 내용을 사실로 적은 경우에 쓴다. 교환인지는 `IsExchange`가 정한다. -/
  | mutualTransfer
  /-- 그 밖. -/
  | other
  deriving Repr, DecidableEq

/-- 처분(또는 다투어지는 신고)이 과세표준으로 삼은 가액의 종류(사실). -/
inductive Basis
  /-- 사실상의 취득가격(실제 거래가격, 도급금액, 장부상 취득가격 등). -/
  | actual
  /-- 취득자가 신고한 가액. -/
  | reported
  /-- 시가표준액(과세시가표준액). -/
  | standard
  /-- 감정가액 등 시가(2023년부터는 시가인정액). -/
  | recognized
  /-- 과점주주: 법인 장부상 총가액에 지분을 곱한 금액. -/
  | bookTotal
  /-- 연부금액. -/
  | installment
  deriving Repr, DecidableEq

/-- 취득가격이 적힌 재판 서류의 종류(사실). -/
inductive JudgmentHow
  /-- 민사소송·행정소송으로 확정된 판결문(아래 셋이 아닌 것). -/
  | contested
  /-- 화해(재판상 화해, 화해조서). -/
  | settlement
  /-- 청구의 포기·인낙. -/
  | waiverOrAdmission
  /-- 의제자백에 의한 판결. -/
  | deemedConfession
  deriving Repr, DecidableEq

/-- 취득가격이 적힌 증서의 종류(사실). -/
inductive Deed
  /-- 공정증서. -/
  | notarized
  /-- 검인계약서. -/
  | sealedContract
  /-- 그 밖의 계약서(도급계약서, 증여계약서 등). -/
  | contract
  deriving Repr, DecidableEq

/-- 구 지방세법 제111조 제5항(2011년~2022년 제10조 제5항)이 든 사유. -/
inductive Ground
  /-- 제1호: 국가·지방자치단체·지방자치단체조합으로부터의 취득. -/
  | state
  /-- 제2호: 외국으로부터의 수입에 의한 취득. -/
  | imported
  /-- 제3호: 판결문에 의하여 취득가격이 입증되는 취득. -/
  | judgment
  /-- 제3호: 법인장부에 의하여 취득가격이 입증되는 취득. -/
  | corpBooks
  /-- 제4호: 공매방법에 의한 취득. -/
  | publicSale
  /-- 제5호: 부동산거래신고서를 제출하여 검증이 이루어진 취득(2006. 1. 1.~). -/
  | report
  /-- 공정증서·계약서 등 증서로 입증되는 취득(1966. 8. 3.~1988. 12. 31. 제5항, 1989. 1. 1.~1995. 12. 31. 제6항). -/
  | deed
  /-- 법인의 취득(1966. 8. 3.~1973. 3. 31.). -/
  | corpAcquirer
  deriving Repr, DecidableEq

/-- 비용의 이름(사실). 시행령이 이름을 든 항목과 그 밖. 이름만으로 정해지지 않는 성격은 평가적 원시 술어가 받는다. -/
inductive Cost
  /-- 그 물건의 대가로 약정된 금액 자체(매매대금, 도급 공사대금, 토지보상금). -/
  | price
  /-- 건설자금에 충당한 차입금의 이자(차입금 이자). -/
  | constructionInterest
  /-- 할부·연부 계약에 따른 이자 상당액. -/
  | installmentInterest
  /-- 연체료(취득 원인이 매매이면 매매대금 지급을 지체하여 매도인에게 지급한 것). -/
  | lateFee
  /-- 소개수수료, 공인중개사 중개보수. -/
  | brokerage
  /-- 설계비. -/
  | design
  /-- 농지보전부담금, 대체산림자원조성비 등 관계 법령에 따라 의무적으로 부담하는 비용. -/
  | mandatoryCharge
  /-- 용역비·수수료(신탁수수료 포함). -/
  | serviceFee
  /-- 취득대금 외에 취득자가 부담하기로 한 조건 부담액, 인수한 채무. -/
  | assumedDebt
  /-- 국민주택채권 매각차손. -/
  | bondLoss
  /-- 가구·가전·설비·시설의 설치비. -/
  | fixture
  /-- 정원·부속시설물 조성·설치비. -/
  | landscape
  /-- 광고선전비. -/
  | advertising
  /-- 전기·가스·열 등을 이용하는 자가 분담하는 비용. -/
  | utilityShare
  /-- 이주비, 지장물 보상금. -/
  | relocation
  /-- 부가가치세. -/
  | vat
  /-- 일시급 등으로 할인받은 금액. -/
  | discount
  /-- 그 밖. -/
  | other
  deriving Repr, DecidableEq

/-- 이자가 나온 차입금(사실). -/
inductive LoanUse
  /-- 그 물건을 취득(건설)할 목적으로 직접 차입한 돈이다. -/
  | direct
  /-- 그 물건의 취득 대금을 위하여 차입한 돈이 없고, 차입한 건설자금의 이자로 지급한 것도 없다.
  다른 목적의 차입금 이자를 납세의무자가 자본화하여 취득가격에 반영했는지(2014두46935의 예외)는 이 값이 말하지 않는다. -/
  | notForAcq
  deriving Repr, DecidableEq

/-- 비용이 나온 계약 가운데 분양(판매)을 위한 것(사실: 계약의 종류). -/
inductive PresaleContract
  /-- 분양보증. -/
  | guarantee
  /-- 건축물의 분양에 관한 법률에 따라 신탁회사와 맺은 대리사무계약·분양관리신탁계약. -/
  | trustAgency
  deriving Repr, DecidableEq

/-- 비용이 취득가격에 들어가는 근거. -/
inductive CostGround
  /-- 직접비용: 당해 물건 자체의 가격. -/
  | direct
  /-- [법리] 실제로(실질적으로) 당해 물건 자체의 가격으로 지급되었다고 볼 수 있는 것. -/
  | asPrice
  /-- [법리] 그에 준하는 취득절차비용. -/
  | procedure
  /-- 시행령이 이름을 들어 포함한 간접비용. -/
  | named
  /-- 시행령 각 호에 준하는 비용(2010. 1. 1.~). -/
  | equivalent
  /-- [법리] 건축물에 부합되거나 부수되는 시설물의 설치비. -/
  | attached
  /-- [법리] 취득에 필요불가결한 준비행위·수반행위에 든 비용. -/
  | prep
  /-- 지목변경 등으로 증가한 가액에 든 비용. -/
  | change
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다. -/
structure World where
  -- 조문 버전을 정하는 사실
  -- 판결문이 "구 지방세법(… 법률 제n호로 개정되기 전의 것)"이라고 적은 n. 표기가 없으면 none.
  lawBefore : Option Nat
  -- 판결문이 "구 지방세법 시행령(… 대통령령 제n호로 개정되기 전의 것)"이라고 적은 n. 표기가 없으면 none.
  decreeBefore : Option Nat
  -- 취득일(판결이 인정한 취득시기). 납세의무는 취득하는 때 성립하므로 모든 버전 경계의 기준일이다.
  acqDate : Date
  -- 취득
  -- 취득의 원인.
  cause : Option Cause
  -- 취득자가 법인이다.
  acquirerCorp : Option Bool
  -- 연부로 취득했다.
  installment : Option Bool
  -- 국가·지방자치단체·지방자치단체조합으로부터 취득했다.
  fromState : Option Bool
  -- 외국에서 수입하여 취득했다.
  imported : Option Bool
  -- 공매방법으로 취득했다.
  publicSale : Option Bool
  -- 취득가격을 드러내는 자료(자료가 있다는 사실. 그 자료로 가격이 입증되는지는 평가적 원시 술어)
  -- 취득가격이 적힌 재판 서류의 종류.
  judgmentKind : Option JudgmentHow
  -- 취득가격이 법인(취득자 또는 거래 상대방)의 장부에 적혀 있다.
  corpBooks : Option Bool
  -- 취득가격이 적힌 증서의 종류.
  deed : Option Deed
  -- 부동산거래신고서를 제출했다.
  reportFiled : Option Bool
  -- 그 신고가액에 대해 부동산거래가격 검증체계에 의한 적정성 검증이 이루어졌다.
  reportVerified : Option Bool
  -- 부동산거래신고서에 실제 거래가격으로 적은 금액.
  dealReportPrice : Option Int
  -- 교환에서 목적물의 시가감정과 그 차액의 정산절차를 거쳤다.
  exchangeAppraised : Option Bool
  -- 처분(또는 다투어지는 신고)
  -- 과세표준으로 삼은 가액의 종류.
  basis : Option Basis
  -- 과세표준으로 삼은 금액.
  basisAmount : Option Int
  -- 취득자가 취득가액 신고를 했다(신고가액의 표시가 있다).
  filed : Option Bool
  -- 취득자가 신고한 가액.
  reportedAmt : Option Int
  -- 시가표준액.
  standardAmt : Option Int
  -- 취득한 해에 적용할 개별공시지가(개별·공동주택가격)의 결정·고시일.
  thisYearNotice : Option Date
  -- 처분이 직전 연도의 공시가격을 적용했다.
  usedPriorYear : Option Bool
  -- 과점주주: 처분이 쓴 장부가액이 취득의제 당시(과점주주가 된 때)의 장부가액이다.
  bookAsOfDeemed : Option Bool
  -- 과점주주: 처분이 쓴 가액이 취득의제 당시 감가상각비가 반영되지 않은 재무제표상 취득가액이다.
  bookGrossAtDeemed : Option Bool
  -- 문제된 비용
  -- 비용의 이름.
  costKind : Option Cost
  -- 그 비용의 지급원인이 취득시기 이전에 발생·확정되었다(취득시기 이전에 지급했거나 지급해야 했다).
  costBeforeAcq : Option Bool
  -- 처분(또는 다투어지는 신고)이 그 비용을 과세표준에 넣었다.
  costInBase : Option Bool
  -- 조건 부담액·채무인수액이 당사자의 약정에 따른 것이다.
  byAgreement : Option Bool
  -- 이자가 나온 차입금.
  loanUse : Option LoanUse
  -- 비용이 나온 분양 관련 계약.
  presale : Option PresaleContract
  -- 그 금액은 계약에서 거래 상대방에게 무상으로 출연(증여)하기로 정한 돈이다.
  giftToSeller : Option Bool
  -- 평가적 원시 술어: 과세표준의 종류
  -- [평가] 판결문에 의하여 당해 물건의 사실상의 취득가격이 입증된다(구 제111조 제5항 제3호).
  judgmentProves : Prop
  -- [평가] 법인장부에 의하여 당해 물건의 사실상의 취득가격이 입증된다(구 제111조 제5항 제3호).
  booksProve : Prop
  -- [평가] 증서에 의하여 취득가격이 입증된다(구 제111조 제5항·제6항).
  deedProves : Prop
  -- [평가] 구 시행령 제82조의2가 정한 '판결문'(1979. 12. 31.까지)·'증서'(1981. 12. 31.까지)에 해당한다
  -- (조문을 확인하지 못했거나 어휘로 옮기지 않아 판단으로 받는다).
  oldDecreeDoc : Prop
  -- 그 계약서가 국가·지방자치단체(1994. 12. 31.까지는 구 법 제110조의3·제110조의4의 공공단체 포함)에 제출된
  -- 매매계약서(매도증서 포함)·신고서다(구 시행령 제82조의2 제2항 제3호). 제출 시기는 묻지 않는다(95누1491).
  deedSubmitted : Option Bool
  -- 그 계약서가 법인이 서명날인한 계약서다(같은 호).
  deedCorpSigned : Option Bool
  -- [평가] 소득세법 제101조 제1항의 거래(부당행위계산)로 인한 취득이다.
  unfairIncomeTax : Prop
  -- [평가] 법인세법 제52조 제1항의 거래(부당행위계산)로 인한 취득이다.
  unfairCorpTax : Prop
  -- [평가] 특수관계인 간의 거래로 조세부담을 부당하게 감소시켰다(제10조의3 제2항, 2023. 1. 1.~).
  unfairCalc : Prop
  -- [평가] 시가인정액을 산정하기 어렵다(제10조의2 제2항 제3호).
  hardToAppraise : Prop
  -- [평가] 사실상취득가격을 확인할 수 없다(제10조의4 제2항, 제10조의6 제2항).
  actualUnknown : Prop
  -- 평가적 원시 술어: 취득가격의 범위
  -- [평가] 그 비용이 당해 물건 자체의 가격(직접비용)이다.
  ownPrice : Prop
  -- [평가][법리] 실제로(실질적으로) 당해 물건 자체의 가격으로, 그 취득을 위하여 지급되었다고 볼 수 있다.
  paidAsPrice : Prop
  -- [평가][법리] 그에 준하는 취득절차비용이다.
  procedureCost : Prop
  -- [평가][법리] 취득에 필요불가결한 준비행위·수반행위에 든 비용이다.
  necessaryPrep : Prop
  -- [평가][법리] 건축물에 부합되거나 부수되는 시설물(부착·합체되어 일체로 효용을 이루는 설비)의 설치비다.
  attachedFacility : Prop
  -- [평가][법리] 취득의 대상이 아닌 물건이나 권리에 관한 것이어서 당해 물건 자체의 가격이라고 볼 수 없다.
  otherObject : Prop
  -- [평가] 취득하는 물건의 판매(분양)를 위한 비용이다.
  forSale : Prop
  -- [평가] 그 용역이 취득에 필요한 용역이다(시행령 제18조 제1항 제4호).
  serviceNeeded : Prop
  -- [평가][법리] 그 차입금이 당해 물건의 취득(건설)에 충당되었다(직접 차입했거나 실질적으로 투자되었다).
  loanForAcq : Prop
  -- [평가] 시행령이 든 간접비용에 준하는 비용이다(제18조 제1항 제10호, 구 제7호).
  equivIn : Prop
  -- [평가] 시행령이 든 제외 비용에 준하는 비용이다(제18조 제2항 제5호).
  equivOut : Prop
  -- [평가] 지목변경·종류변경으로 증가한 가액에 든 비용이다.
  forChange : Prop

/-! ## 조문 버전

판결문에 "제n호로 개정되기 전의 것" 표기가 있으면 그 공포번호로, 없으면 취득일로 버전을 고른다(선고일은 쓰지 않는다).
"제n호로 개정되기 전의 것"은 공포번호가 n보다 작은 개정을 모두 포함한 판이다.
시행일은 `scripts/acq10/law_dates.tsv`, 적용례는 `docs/acq10/versions.md` §5. -/

/-- 적용 법률이 개정 `amend`(법률 공포번호, 시행일 `eff`)를 포함한다. -/
def lawOn (w : World) (amend : Nat) (eff : Date) : Prop :=
  match w.lawBefore with
  | some n => amend < n
  | none => eff ≤ w.acqDate

/-- 적용 법률이 개정 `amend` 전의 것이다. -/
def lawOff (w : World) (amend : Nat) (eff : Date) : Prop :=
  match w.lawBefore with
  | some n => n ≤ amend
  | none => w.acqDate < eff

/-- 적용 시행령이 개정 `amend`(대통령령 공포번호, 시행일 `eff`)를 포함한다. -/
def decOn (w : World) (amend : Nat) (eff : Date) : Prop :=
  match w.decreeBefore with
  | some n => amend < n
  | none => eff ≤ w.acqDate

/-- 적용 시행령이 개정 `amend` 전의 것이다. -/
def decOff (w : World) (amend : Nat) (eff : Date) : Prop :=
  match w.decreeBefore with
  | some n => n ≤ amend
  | none => w.acqDate < eff

/-- 구 지방세법 제111조(2011. 1. 1.~2022. 12. 31. 제10조) 체계: 신고가액·시가표준액과 제5항.
법률 제18655호 부칙 제1조 제1호: 제10조, 제10조의2~제10조의7은 2023. 1. 1. 시행. -/
def OldRegime (w : World) : Prop := lawOff w 18655 20230101

/-- 제10조의2~제10조의6 체계(법률 제18655호, 2023. 1. 1.~). -/
def NewRegime (w : World) : Prop := lawOn w 18655 20230101

/-- 취득자가 법인이 아니다. -/
def NonCorp (w : World) : Prop := w.acquirerCorp = some false

/-! ## 과세표준의 종류: 구 지방세법 제111조 제2항·제5항·제6항 (2011년~2022년 제10조 제2항·제5항) -/

/-- 무상취득이다. 증여·기부·상속은 구 제111조 제5항 괄호("증여·기부 기타 무상취득")의 문언.
[법리] 법인의 합병으로 인한 취득은 무상취득으로 본다(98두19193). -/
def Gratuitous (w : World) : Prop :=
  w.cause = some .gift ∨ w.cause = some .donation ∨ w.cause = some .inheritance ∨ w.cause = some .merger

/-- 교환으로 취득했다. [법리 exchange_def] 당사자 쌍방이 금전이 아닌 재산권을 서로 이전하기로 약정한 것은 교환이고
(민법 제596조), 한쪽이 돈을 보태 지급하기로 해도 같다(민법 제597조). -/
def IsExchange (w : World) : Prop := w.cause = some .exchange ∨ w.cause = some .mutualTransfer

/-- [법리 simple_exchange] 시가감정과 차액 정산절차 없이 당사자 합의로 가액 차이만 정한 단순교환이다.
이 경우 사실상의 취득가격을 확인할 수 없다(2013두11680). -/
def SimpleExchange (w : World) : Prop :=
  IsExchange w ∧ w.exchangeAppraised = some false

/-- 제5항 제3호의 '판결문'이다. 구 시행령 제82조의2 제1항 제1호(2010년 구 제82조의3, 2011년~ 제18조 제3항 제1호):
민사소송·행정소송으로 확정된 판결문. 화해·포기·인낙은 제외(대통령령 제9702호, 1980. 1. 1. 판부터 문언에 있다),
의제자백에 의한 것도 제외(대통령령 제13372호, 1991. 5. 23.).
1980. 1. 1. 전 시행령에서는 이 정의를 찾지 못해 `oldDecreeDoc`(판단)으로 받는다. -/
def JudgmentOk (w : World) : Prop :=
  match w.judgmentKind with
  | some .contested => True
  | some .deemedConfession =>
    (decOn w 9702 19800101 ∧ decOff w 13372 19910523) ∨ (decOff w 9702 19800101 ∧ w.oldDecreeDoc)
  | some .settlement | some .waiverOrAdmission => decOff w 9702 19800101 ∧ w.oldDecreeDoc
  | none => False

/-- 1980. 1. 1.~1988. 12. 31. 제5항의 '계약서 및 기타증서'(구 시행령 제82조의2)에 해당한다.
* 대통령령 제10663호(1982. 1. 1.) 전: 제2호 공정증서(1980. 1. 1. 제9702호 판). 그 밖의 문언(은행에 제출된 것,
  신청서·보고서·확인서 포함)은 어휘로 옮기지 않아 `oldDecreeDoc`(판단)으로 받는다.
* 제10663호부터: 제2호 공정증서, 또는 제4호의 국가·지방자치단체·공공단체에 제출된 매매계약서(매도증서 포함)·취득신고서.
* 대통령령 제11751호(1985. 8. 26.)부터: 법인이 서명날인한 계약서도 든다. -/
def DeedKind (w : World) : Prop :=
  (decOff w 10663 19820101 ∧ ((decOn w 9702 19800101 ∧ w.deed = some .notarized) ∨ w.oldDecreeDoc)) ∨
  (decOn w 10663 19820101 ∧
    (w.deed = some .notarized ∨ w.deedSubmitted = some true ∨
      (decOn w 11751 19850826 ∧ w.deedCorpSigned = some true)))

/-- 제5항(·제6항) 각 사유가 그 시기의 조문대로 충족된다.
* 제1·2·4호(국가 등으로부터의 취득, 수입, 공매): 법률 제1514호(1964. 1. 1.).
* 판결·공정증서, 법인의 취득: 법률 제1803호(1966. 8. 3.). '법인의 취득'은 법률 제2593호(1973. 4. 1.)로 삭제되고
  법인장부로 입증되는 취득이 들어왔다.
* 제3호 "판결문·법인장부 중 대통령령이 정하는 것에 의하여 취득가격이 입증되는 취득".
  [법리] 그 자료로 입증되는 가격이 당해 물건의 사실상의 취득가격이어야 한다(95누1491, 2013두11680).
* 증서: 1980. 1. 1.(법률 제3174호)부터 "대통령령이 정하는 것", 1989. 1. 1.(법률 제4028호)부터 제6항
  (구 시행령 제82조의2 제2항: 1. 공정증서, 2. 검인계약서, 3. 기타증서), 1996. 1. 1.(법률 제4995호) 삭제.
  제3호 기타증서는 국가·지방자치단체(·1994. 12. 31.까지는 공공단체)에 제출된 매매계약서·신고서 또는 법인이
  서명날인한 계약서다(1988. 12. 31.판부터 1995. 8. 21.판까지 대조). 입증은 `deedProves`가 맡는다.
* 제5호: 법률 제7843호(2006. 1. 1., 부칙 제3조 제1항: 시행 후 최초 취득분부터).
  검증이 이루어지지 않았으면 해당하지 않는다(문언, 2009두23570). -/
def GroundMet (w : World) : Ground → Prop
  | .state => lawOn w 1514 19640101 ∧ w.fromState = some true
  | .imported => lawOn w 1514 19640101 ∧ w.imported = some true
  | .publicSale => lawOn w 1514 19640101 ∧ w.publicSale = some true
  | .corpAcquirer => lawOn w 1803 19660803 ∧ lawOff w 2593 19730401 ∧ w.acquirerCorp = some true
  | .judgment => lawOn w 1803 19660803 ∧ JudgmentOk w ∧ w.judgmentProves
  | .corpBooks => lawOn w 2593 19730401 ∧ w.corpBooks = some true ∧ w.booksProve
  | .deed =>
    (lawOn w 1803 19660803 ∧ lawOff w 3174 19800101 ∧ w.deed = some .notarized ∧ w.deedProves) ∨
    (lawOn w 3174 19800101 ∧ lawOff w 4028 19890101 ∧ (∃ d, w.deed = some d) ∧ DeedKind w ∧ w.deedProves) ∨
    (lawOn w 4028 19890101 ∧ lawOff w 4995 19960101 ∧
      (w.deed = some .notarized ∨ w.deed = some .sealedContract ∨
        (w.deed = some .contract ∧ (w.deedSubmitted = some true ∨ w.deedCorpSigned = some true))) ∧
      w.deedProves)
  | .report => lawOn w 7843 20060101 ∧ w.reportFiled = some true ∧ w.reportVerified = some true

/-- 제5항(·제6항) 본문: 사실상의 취득가격을 과세표준으로 하는 취득이다.
[법리] 제5항에 열거된 사유는 제한적·한정적 요건이다(2005두11128, 2009두23570). 그래서 사유는 `Ground`뿐이다.
[법리] 이 사유가 있으면 취득자의 신고와 관계없이 사실상의 취득가격에 의한다(87누953, 95누1491). -/
def Para5 (w : World) : Prop := OldRegime w ∧ ∃ g, GroundMet w g

/-- 제5항 괄호가 빼는 취득이다(본문과 따로 둔다).
* 증여·기부 기타 무상취득: 법률 제2593호(1973. 4. 1.).
  [법리] 무상취득에는 사실상의 취득가액이 없어 시가표준액에 의한다(98두19193, 2002두240).
* 교환: 법률 제2593호(1973. 4. 1.)~법률 제4415호(1992. 1. 1.) 전.
* 소득세법 제101조 제1항의 거래: 법률 제7843호(2006. 1. 1.). 법인세법 제52조 제1항의 거래: 법률 제9302호(2009. 1. 1.). -/
def Para5Excluded (w : World) : Prop :=
  (lawOn w 2593 19730401 ∧ Gratuitous w) ∨
  (lawOn w 2593 19730401 ∧ lawOff w 4415 19920101 ∧ IsExchange w) ∨
  (lawOn w 7843 20060101 ∧ w.unfairIncomeTax) ∨
  (lawOn w 9302 20090101 ∧ w.unfairCorpTax)

/-- [법리] 제5호는 검증체계로 적정하다고 판정된 신고가액을 사실상의 취득가격으로 본다는 뜻이고, 과세관청이 실지조사 등으로
밝혀낸 다른 가격을 과세표준으로 할 수 있다는 뜻이 아니다(2008두17783). 처분 금액이 부동산거래신고가액과 다르다.
법률 제16855호(2020. 1. 1., 제10조 제7항 신설: 통보·조사로 확인된 금액) 전까지만 쓴다. -/
def OffReport (w : World) : Prop :=
  lawOff w 16855 20200101 ∧ ∃ p a, w.dealReportPrice = some p ∧ w.basisAmount = some a ∧ a ≠ p

/-- 구 제111조 제6항 단서(법률 제4028호, 1989. 1. 1.~법률 제4995호, 1996. 1. 1. 전):
증서로 입증되는 취득가격이 시가표준액에 미달하면 시가표준액에 의한다. -/
def Para6Floor (w : World) : Prop :=
  lawOn w 4028 19890101 ∧ lawOff w 4995 19960101 ∧
    ∃ a s, w.basisAmount = some a ∧ w.standardAmt = some s ∧ a < s

/-- 구 제111조 제2항(제10조 제2항): 취득자가 신고한 가액에 의한다. 신고 또는 신고가액의 표시가 없거나
신고가액이 시가표준액에 미달하면 시가표준액에 의한다. 신고가액과 시가표준액이 같으면 어느 쪽으로 적어도 같다. -/
def Para2Base (w : World) : Basis → Prop
  | .reported => ∃ r s, w.reportedAmt = some r ∧ w.standardAmt = some s ∧ s ≤ r
  | .standard => w.filed = some false ∨ ∃ r s, w.reportedAmt = some r ∧ w.standardAmt = some s ∧ r ≤ s
  | _ => False

/-- 사실상의 취득가격을 과세표준으로 삼았고, 제5항 괄호가 빼는 취득도 단순교환도 아니며, 막히지 않은 제5항 사유가 있다(적법).
괄호("…를 제외한다")로 빠지는 취득에는 제5항이 적용되지 않으므로 괄호가 본문보다 앞선다. 단순교환은 [법리](2013두11680).
증서 사유는 제6항 단서에, 제5호 사유는 신고가액과 다른 금액에 막힌다. 그래서 `ActualBaseBarred`와 함께 서지 않는다
(`not_actualOk_and_barred`). -/
def ActualBaseOk (w : World) : Prop :=
  OldRegime w ∧ w.basis = some .actual ∧ ¬ Para5Excluded w ∧ ¬ SimpleExchange w ∧
    ∃ g, GroundMet w g ∧ (g = .deed → ¬ Para6Floor w) ∧ (g = .report → ¬ OffReport w)

/-- 사실상의 취득가격을 과세표준으로 삼았으나 그럴 수 없는 취득이다(위법).
제5항 사유가 없거나, 괄호로 빠지거나, 단순교환이거나, 제6항 단서에 걸리거나(증서 사유뿐일 때),
제5호 사유뿐인데 처분 금액이 검증된 신고가액이 아니다. -/
def ActualBaseBarred (w : World) : Prop :=
  OldRegime w ∧ w.basis = some .actual ∧
    (¬ Para5 w ∨ Para5Excluded w ∨ SimpleExchange w ∨
      (Para6Floor w ∧ ∀ g, g ≠ .deed → ¬ GroundMet w g) ∨
      (OffReport w ∧ ∀ g, g ≠ .report → ¬ GroundMet w g))

/-- 신고가액 또는 시가표준액을 제2항대로 과세표준으로 삼았고, 제5항이 적용되지 않는다(적법). -/
def DefaultBaseOk (w : World) : Prop :=
  OldRegime w ∧ (∃ b, w.basis = some b ∧ Para2Base w b) ∧
    (¬ Para5 w ∨ Para5Excluded w ∨ SimpleExchange w)

/-- 신고가액 또는 시가표준액을 과세표준으로 삼았으나 제5항 본문 사유가 있고 괄호의 제외 사유도 단순교환도 아니어서
사실상의 취득가격에 의해야 한다(위법). `DefaultBaseOk`와 함께 서지 않는다(`not_defaultOk_and_barred`).
제6항 증서(1989~1995)만으로는 서지 않는다. 증서 가액이 시가표준액에 미달하면 단서에 따라 시가표준액이 과세표준인데,
이 처분에서는 `basisAmount`가 증서 가액이 아니라 미달 여부를 알 수 없다.
신고가액이 사실상의 취득가격과 같은 경우는 가르지 않는다. -/
def DefaultBaseBarred (w : World) : Prop :=
  (w.basis = some .reported ∨ w.basis = some .standard) ∧ OldRegime w ∧ ¬ Para5Excluded w ∧ ¬ SimpleExchange w ∧
    ∃ g, GroundMet w g ∧ (g = .deed → lawOff w 4028 19890101)

/-- (요건 하나) 구 제111조·제10조 체계에서 사실상의 취득가격을 과세표준으로 삼았으나 사유 `g`로는 그럴 수 없다.
법원이 처분의 근거로 내세워진 사유 하나만 판단한 쟁점에 쓴다.
2023년 체계에는 제5항이 없으므로 `OldRegime`을 요구한다. -/
def ActualBarredOn (w : World) (g : Ground) : Prop :=
  OldRegime w ∧ w.basis = some .actual ∧ (¬ GroundMet w g ∨ (g = .report ∧ OffReport w))

/-- (요건 하나) 구 제111조·제10조 체계에서 신고가액·시가표준액을 과세표준으로 삼았고, 사유 `g`는 충족되지 않는다. -/
def DefaultKeptOn (w : World) (g : Ground) : Prop :=
  OldRegime w ∧ (w.basis = some .reported ∨ w.basis = some .standard) ∧ ¬ GroundMet w g

/-- [법리] 구 지방세법은 과세표준에 관하여 시가주의를 취하지 않으므로 감정평가액을 과세표준의 기준으로 삼을 수 없다
(2001두5316). 구 제111조·제10조 체계에서 감정가액을 과세표준으로 삼았다(위법). -/
def AppraisalBarred (w : World) : Prop := OldRegime w ∧ w.basis = some .recognized

/-! ## 연부취득, 과점주주, 시가표준액의 기준 시점 -/

/-- 구 제111조 제1항 단서(제10조 단서, 법률 제827호~현행): 연부로 취득하면 연부금액을 과세표준으로 한다. -/
def InstallmentOk (w : World) : Prop := w.installment = some true ∧ w.basis = some .installment

/-- 연부취득인데 연부금액이 아닌 가액을 과세표준으로 삼았다. -/
def InstallmentBarred (w : World) : Prop :=
  w.installment = some true ∧ ∃ b, w.basis = some b ∧ b ≠ .installment

/-- 구 제111조 제4항(제10조 제4항, 2023년~ 제10조의6 제4항): 과점주주의 과세표준은 법인의 결산서 그 밖의 장부에 따른
부동산 등의 총가액을 주식 총수로 나눈 가액에 취득한 주식 수를 곱한 금액이다.
[법리 book_at_deemed] 장부에 의할 때에는 취득의제 당시의 장부가액을 기준으로 한다(83누103, 2007두11399).
[법리 book_gross] 감가상각비가 반영되지 않은 재무제표상 취득가액도 취득의제 당시의 장부가액이다(2007두11399). -/
def ShareholderOk (w : World) : Prop :=
  w.cause = some .majorShareholder ∧ w.basis = some .bookTotal ∧
    (w.bookAsOfDeemed = some true ∨ w.bookGrossAtDeemed = some true)

/-- 과점주주 간주취득인데 장부상 총가액 기준이 아니거나, 취득의제 당시의 장부가액이 아니다. -/
def ShareholderBarred (w : World) : Prop :=
  w.cause = some .majorShareholder ∧
    ((∃ b, w.basis = some b ∧ b ≠ .bookTotal) ∨ (w.bookAsOfDeemed = some false ∧ w.bookGrossAtDeemed ≠ some true))

/-- (요건 하나) 구 시행령 제80조의2 제1항(대통령령 제14878호, 1996. 1. 1.~, 2011년~ 시행령 제2조):
시가표준액은 취득일 현재 공시된 가격으로 하고, 취득일 현재 그 해 가격이 결정·고시되지 않았으면 직전 연도 가격을 적용한다.
[법리] 납부기한 안에 그 해 가격이 고시되어도 같다(2001두5316). 처분이 이에 맞는 연도의 가격을 썼다. -/
def StdYearOk (w : World) : Prop :=
  decOn w 14878 19960101 ∧ w.basis = some .standard ∧
    ∃ n, w.thisYearNotice = some n ∧
      ((w.acqDate < n ∧ w.usedPriorYear = some true) ∨ (n ≤ w.acqDate ∧ w.usedPriorYear = some false))

/-- (요건 하나) 처분이 맞지 않는 연도의 공시가격을 썼다. -/
def StdYearBarred (w : World) : Prop :=
  decOn w 14878 19960101 ∧ w.basis = some .standard ∧
    ∃ n, w.thisYearNotice = some n ∧
      ((w.acqDate < n ∧ w.usedPriorYear = some false) ∨ (n ≤ w.acqDate ∧ w.usedPriorYear = some true))

/-! ## 과세표준의 종류: 제10조의2~제10조의6 (법률 제18655호, 2023. 1. 1.~) -/

/-- 그 가액의 종류가 2023년 체계에서 조문이 정한 것이다.
* 제10조의2 제1항: 무상취득은 시가인정액. 제2항 제1호: 상속은 시가표준액. 제2호: 시가표준액 1억원 이하(시행령 제14조의2)면
  시가인정액과 시가표준액 중 납세자가 정하는 가액. 제3호: 시가인정액을 산정하기 어려우면 시가표준액.
* 제10조의3 제1항: 유상승계취득은 사실상취득가격. 제2항: 부당행위계산이면 시가인정액으로 결정할 수 있다.
* 제10조의4 제1항: 원시취득은 사실상취득가격. 제2항: 법인 아닌 자가 건축하여 확인할 수 없으면 시가표준액.
* 제10조의6 제1항·제2항: 지목변경 등은 사실상취득가격, 확인할 수 없으면 시가표준액 기준. 제4항: 과점주주.
* 제10조 단서: 연부취득은 연부금액.
* 제10조의3 제2항 괄호: 부당행위계산에서 시가인정액을 산정하기 어려우면 시가표준액(현행 문언. 괄호가 들어온 개정 시점은 확인하지 못했다).
합병·대물변제·교환 등의 특례(제10조의5 제3항)와 차량·기계장비(제10조의5 제1항), 부담부증여(제10조의2 제6항)는 옮기지 않았다.
제10조의2 제2항 제2호의 "납세자가 정하는 가액"은 납세자가 어느 쪽을 골랐는지를 가르지 않는다(두 종류 모두 정한 것으로 본다). -/
def NewBase (w : World) : Basis → Prop
  | .recognized =>
    w.cause = some .gift ∨ w.cause = some .donation ∨ (w.cause = some .sale ∧ w.unfairCalc)
  | .standard =>
    w.cause = some .inheritance ∨
    ((w.cause = some .gift ∨ w.cause = some .donation) ∧
      ((∃ s, w.standardAmt = some s ∧ s ≤ 100000000) ∨ w.hardToAppraise)) ∨
    (w.cause = some .sale ∧ w.unfairCalc ∧ w.hardToAppraise) ∨
    (w.cause = some .construction ∧ NonCorp w ∧ w.actualUnknown) ∨
    (w.cause = some .landChange ∧ w.actualUnknown)
  | .actual => w.cause = some .sale ∨ w.cause = some .construction ∨ w.cause = some .landChange
  | .bookTotal => w.cause = some .majorShareholder
  | .installment => w.installment = some true
  | .reported => False

/-- 2023년 체계에서 처분이 삼은 가액의 종류가 조문이 정한 것이다. -/
def NewBaseOk (w : World) : Prop := NewRegime w ∧ ∃ b, w.basis = some b ∧ NewBase w b

/-- 취득 원인이 `NewBase`가 옮긴 조문(제10조의2~제10조의4, 제10조의6)의 것이다.
교환·합병·현물출자 등은 제10조의5 제3항의 특례가 따로 정하므로 들지 않는다. -/
def NewCovered (w : World) : Prop :=
  w.cause = some .sale ∨ w.cause = some .gift ∨ w.cause = some .donation ∨ w.cause = some .inheritance ∨
    w.cause = some .construction ∨ w.cause = some .landChange ∨ w.cause = some .majorShareholder

/-- 2023년 체계에서 처분이 삼은 가액의 종류가 조문이 정한 것이 아니다.
옮기지 않은 특례(제10조의5)가 정하는 취득 원인에는 쓰지 않는다(`NewCovered`). 차량·기계장비의 취득에도 쓰지 않는다
(물건의 종류를 가르는 어휘가 없다). -/
def NewBaseBarred (w : World) : Prop :=
  NewRegime w ∧ NewCovered w ∧ ∃ b, w.basis = some b ∧ ¬ NewBase w b

/-! ## 취득가격의 범위: 구 시행령 제82조의3(2010년 구 제82조의2), 시행령 제18조 제1항·제2항 -/

/-- [법리 construction_interest] 이자가 나온 차입금이 그 물건의 취득(건설)에 충당되었다. 취득할 목적으로 직접 차입한 돈이면
그 이자는 취득에 소요되는 비용이고(2014두46935), 취득을 위하여 차입한 것도 그 이자로
지급한 것도 없으면 충당된 것이 아니다(86누811). 그 사실을 알 수 없으면 "취득을 위하여 실질적으로 투자되었다"는 판단
(`loanForAcq`)으로 받는다(2014두46935).
[법리 preuse_interest] 취득할 목적으로 직접 차입한 돈을 실제로 쓰기 전에 생긴 이자도 제외하지 않는다(2013두5517). -/
def LoanForAcq (w : World) : Prop :=
  match w.loanUse with
  | some .direct => True
  | some .notForAcq => False
  | none => w.loanForAcq

/-- 취득하는 물건의 판매(분양)를 위한 비용이다.
[법리 presale_condition] 분양보증은 건물의 취득이 아니라 분양계약의 이행을 보증하는 제도이고, 착공과 동시에 분양하기 위한 요건일 뿐
그것이 없다고 건물을 취득할 수 없는 것이 아니므로, 그 수수료는 본질상 분양을 위한 비용이다(2009두12150). 분양법에 따라 신탁회사와 맺는
대리사무계약·분양관리신탁계약의 보수도 분양에 관한 비용이다(2009두22034). 그 밖의 비용은 판단(`forSale`)으로 받는다. -/
def ForSale (w : World) : Prop := w.forSale ∨ ∃ c, w.presale = some c

/-- [법리 real_payment] 명목이 취득가격이 아니어도 취득자가 실질적으로 그 취득을 위하여 지급한 금액이다.
매매대금 지급을 지체하여 매도인에게 지급한 연체료는 그런 금액이다(83누245, 82누151, 82누94). 그 밖의 금액은 판단(`paidAsPrice`)으로 받는다. -/
def PaidAsPrice (w : World) : Prop :=
  w.paidAsPrice ∨ (w.costKind = some .lateFee ∧ w.cause = some .sale)

/-- 시행령이 이름을 들어 포함한 간접비용이다.
* 건설자금에 충당한 금액의 이자, 소개수수료, 설계비: 대통령령 제13536호(1992. 1. 1.). 소개수수료·설계비는 제21975호(2010. 1. 1.)
  부터 이름이 빠지고 "취득에 필요한 용역의 대가"(용역비·수수료)가 들어왔다. 중개보수는 제29437호(2019. 1. 1.)로 다시 들어왔다.
  [법리] 차입금 이자는 그 차입금이 취득을 위하여 (직접 또는 실질적으로) 투자된 것이어야 한다(85누430, 86누811, 2014두46935).
* 연체료·할부이자: 대통령령 제14753호(1995. 8. 21.).
* 의무적 부담금(구 시행령 제82조의2 제1항 제3호, 제18조 제1항 제3호), 용역비·수수료, 약정에 따른 취득자 조건 부담액·채무인수액:
  대통령령 제21975호(2010. 1. 1.).
  [법리] 조건 부담액·채무인수액은 당사자의 약정에 따른 것만이다(문언, 2022두42402).
* 국민주택채권 매각차손: 대통령령 제22942호(2011. 5. 30., 부칙 제2조: 시행 후 최초 취득분부터).
* 붙박이 설비·시설 설치비, 정원·부속시설물 조성·설치비: 대통령령 제30318호(2020. 1. 1.).
법인 아닌 자에 대한 제외는 `NamedOut`에 따로 둔다. -/
def NamedIn (w : World) : Prop :=
  match w.costKind with
  | some .constructionInterest => decOn w 13536 19920101 ∧ LoanForAcq w
  | some .brokerage => (decOn w 13536 19920101 ∧ decOff w 21975 20100101) ∨ decOn w 29437 20190101
  | some .design => decOn w 13536 19920101 ∧ decOff w 21975 20100101
  | some .installmentInterest | some .lateFee => decOn w 14753 19950821
  | some .mandatoryCharge => decOn w 21975 20100101
  | some .serviceFee => decOn w 21975 20100101 ∧ w.serviceNeeded
  | some .assumedDebt => decOn w 21975 20100101 ∧ w.byAgreement = some true
  | some .bondLoss => decOn w 22942 20110530
  | some .fixture => decOn w 30318 20200101 ∧ w.attachedFacility
  | some .landscape => decOn w 30318 20200101
  | _ => False

/-- 시행령이 이름을 들어 뺀 비용이다.
* 할인받은 금액: 대통령령 제11751호(1985. 8. 26.).
* 법인 아닌 자의 연체료·할부이자·부가가치세: 대통령령 제14041호(1994. 1. 1.). 부가가치세 전부: 제14753호(1995. 8. 21.).
* 판매를 위한 광고선전비(이름만으로는 빠지지 않고 판매를 위한 것이어야 한다), 전기·가스·열 이용자 분담금,
  이주비·지장물 보상금: 대통령령 제21975호(2010. 1. 1.).
* 법인 아닌 자의 중개보수: 대통령령 제29437호(2019. 1. 1.). 법인 아닌 자의 건설자금이자: 제32293호(2023. 1. 1. 시행분). -/
def NamedOut (w : World) : Prop :=
  match w.costKind with
  | some .discount => decOn w 11751 19850826
  | some .vat => decOn w 14753 19950821 ∨ (decOn w 14041 19940101 ∧ NonCorp w)
  | some .installmentInterest | some .lateFee => decOn w 14041 19940101 ∧ NonCorp w
  | some .advertising => decOn w 21975 20100101 ∧ w.forSale
  | some .utilityShare | some .relocation => decOn w 21975 20100101
  | some .brokerage => decOn w 29437 20190101 ∧ NonCorp w
  | some .constructionInterest => decOn w 32293 20230101 ∧ NonCorp w
  | _ => False

/-- 비용이 취득가격에 들어가는 근거 하나가 충족된다.
[법리] 취득가격에는 당해 물건 자체의 가격(직접비용)은 물론 실제로 당해 물건 자체의 가격으로 지급되었다고 볼 수 있거나
그에 준하는 취득절차비용도 간접비용으로 포함된다(95누4155, 2009두5343, 2009두12150, 2012두1600).
[법리 contract_price] 건물 신축을 도급계약으로 한 경우 도급계약상 공사대금이 원칙이다(98두6364, 2007두17373).
[법리] 명목이 취득가격이 아니어도 취득자가 실질적으로 그 취득을 위하여 지급한 금액이면 포함된다(82누151, 85누23).
[법리] 건축물에 부합되거나 부수되는 시설물의 설치비용도 포함된다(2012두1600).
[법리] 취득에 필요불가결한 준비행위·수반행위에 든 비용은 포함된다(2009두5343, 2009두22034).
지목변경: 그 변경으로 증가한 가액(제10조의6 제1항, 구 제111조 제3항). -/
def CostGroundMet (w : World) : CostGround → Prop
  | .direct => w.costKind = some .price ∨ w.ownPrice
  | .asPrice => PaidAsPrice w
  | .procedure => w.procedureCost
  | .named => NamedIn w
  | .equivalent => decOn w 21975 20100101 ∧ w.equivIn
  | .attached => w.attachedFacility
  | .prep => w.necessaryPrep
  | .change => w.cause = some .landChange ∧ w.forChange

/-- 본문: 그 비용이 사실상의 취득가격에 들어간다. 취득시기를 기준으로 그 이전에 당해 물건을 취득하기 위하여
거래 상대방 또는 제3자에게 지급하였거나 지급하여야 할 비용이어야 한다(구 시행령 제82조의3 제1항 본문, 제18조 제1항 본문,
법 제10조의3 제1항). 제외 사유(`CostOut`)가 없다는 것까지 말하지는 않는다. -/
def CostIn (w : World) : Prop := w.costBeforeAcq = some true ∧ ∃ g, CostGroundMet w g

/-- 그 비용이 사실상의 취득가격에서 빠진다(본문과 따로 둔다).
* 취득시기 이후에 지급원인이 생긴 비용(본문의 반대, 93누6690).
* 시행령이 이름을 들어 뺀 비용, 그에 준하는 비용(제18조 제2항 제5호, 2010. 1. 1.~).
* [법리] 취득의 대상이 아닌 물건이나 권리에 관한 것이어서 당해 물건 자체의 가격이라고 볼 수 없는 것은
  취득시기 이전에 지급원인이 발생·확정된 것이라도 포함되지 않는다(95누4155, 2009두12150, 2009두22034).
* 판매를 위한 비용: 시행령 제18조 제2항 제1호(구 제82조의2 제2항 제1호, 2010. 1. 1.~).
  [법리] 그 전에도 건축물의 취득(건축)이 아니라 분양에 관한 비용은 취득가격에 포함되지 않는다
  (2009두22034, 2009두12150. 두 판결 모두 그렇게 본 원심 판단을 수긍한 것이고 일반 법리 문장은 아니다).
* [법리 construction_interest] 취득을 위한 차입금의 이자가 아닌데 건설자금이자로 계산한 금액: 과세표준에 합산할 수 없다(86누811, 2014두46935).
* [법리 gift_not_cost] 교환하면서 감정평가 차액을 상대방에게 무상으로 출연(증여)하기로 한 금액: 그 물건을 취득하는 데 든 것이
  아니어서 직접비용도 조건 부담액(제18조 제1항 제5호)도 준하는 비용(제7호)도 아니다(2019두45074). -/
def CostOut (w : World) : Prop :=
  w.costBeforeAcq = some false ∨ NamedOut w ∨ w.otherObject ∨ ForSale w ∨
    (decOn w 21975 20100101 ∧ w.equivOut) ∨
    (w.costKind = some .constructionInterest ∧ w.loanUse = some .notForAcq) ∨
    (IsExchange w ∧ w.giftToSeller = some true)

/-- 그 비용을 과세표준에 넣은(뺀) 것이 조문과 맞다(적법).
시행령이 이름을 들어 뺀 비용(`NamedOut`)은 "포함하지 아니한다"는 문언대로 본문보다 앞선다. 비용의 이름과 버전으로
정해지기 때문이다. 판단으로만 정해지는 제외 사유(`otherObject`·`forSale`·`equivOut`)가 없다는 것은 요구하지 않는다. -/
def CostLawful (w : World) : Prop :=
  (w.costInBase = some true ∧ CostIn w ∧ ¬ NamedOut w) ∨ (w.costInBase = some false ∧ (CostOut w ∨ ¬ CostIn w))

/-- 그 비용을 과세표준에 넣은(뺀) 것이 조문과 맞지 않다(위법). -/
def CostUnlawful (w : World) : Prop :=
  (w.costInBase = some true ∧ (CostOut w ∨ ¬ CostIn w)) ∨ (w.costInBase = some false ∧ CostIn w ∧ ¬ NamedOut w)

/-- (요건 하나) 과세표준에 넣은 비용에 포함 근거가 있다. 지급원인이 취득시기 이전인지는 말하지 않는다. -/
def CostGrounded (w : World) : Prop := w.costInBase = some true ∧ ∃ g, CostGroundMet w g

/-- (요건 하나) 과세표준에서 뺀 비용에 포함 근거가 있다. 지급원인이 취득시기 이전인지는 말하지 않는다. -/
def CostOmitted (w : World) : Prop := w.costInBase = some false ∧ ∃ g, CostGroundMet w g

/-- (요건 하나) 과세표준에 넣은 비용이 근거 `g`로는 취득가격에 들어가지 않는다.
법원이 내세워진 근거 하나만 판단한 쟁점에 쓴다. -/
def CostBarredOn (w : World) (g : CostGround) : Prop := w.costInBase = some true ∧ ¬ CostGroundMet w g

/-! ## 규칙에 관한 일반 정리 -/

/-- 합병으로 인한 취득은 무상취득이다. -/
theorem gratuitous_of_merger (w : World) (h : w.cause = some .merger) : Gratuitous w :=
  Or.inr (Or.inr (Or.inr h))

/-- 사유 하나가 충족되면 제5항 본문이 적용된다. -/
theorem para5_of_ground (w : World) (g : Ground) (ho : OldRegime w) (h : GroundMet w g) : Para5 w :=
  ⟨ho, g, h⟩

/-- 제외 사유·단순교환이 아니고 증서·신고 밖의 제5항 사유가 있으면 사실상의 취득가격으로 한 처분은 적법하다. -/
theorem actualBaseOk_intro (w : World) (g : Ground) (hb : w.basis = some .actual) (ho : OldRegime w)
    (h : GroundMet w g) (hx : ¬ Para5Excluded w) (hs : ¬ SimpleExchange w) (hd : g ≠ .deed) (hr : g ≠ .report) :
    ActualBaseOk w :=
  ⟨ho, hb, hx, hs, g, h, fun e => absurd e hd, fun e => absurd e hr⟩

/-- 사실상의 취득가격 처분에 대한 두 결론은 함께 서지 않는다. -/
theorem not_actualOk_and_barred (w : World) : ¬ (ActualBaseOk w ∧ ActualBaseBarred w) := by
  intro ⟨⟨ho, _, hx, hs, g, hg, hd, hr⟩, _, _, h⟩
  rcases h with h | h | h | ⟨hf, h⟩ | ⟨hf, h⟩
  · exact h ⟨ho, g, hg⟩
  · exact hx h
  · exact hs h
  · by_cases e : g = .deed
    · exact hd e hf
    · exact h g e hg
  · by_cases e : g = .report
    · exact hr e hf
    · exact h g e hg

/-- 신고가액·시가표준액 처분에 대한 두 결론은 함께 서지 않는다. -/
theorem not_defaultOk_and_barred (w : World) : ¬ (DefaultBaseOk w ∧ DefaultBaseBarred w) := by
  intro ⟨⟨_, _, h⟩, _, ho, hx, hs, g, hg, _⟩
  rcases h with h | h | h
  · exact h ⟨ho, g, hg⟩
  · exact hx h
  · exact hs h

/-- 괄호로 빠지는 취득이면 사실상의 취득가격으로 한 처분은 위법하다. -/
theorem actualBaseBarred_of_excluded (w : World) (ho : OldRegime w) (hb : w.basis = some .actual)
    (h : Para5Excluded w) : ActualBaseBarred w :=
  ⟨ho, hb, Or.inr (Or.inl h)⟩

/-- 제5항 사유가 없으면 사실상의 취득가격으로 한 처분은 위법하다. -/
theorem actualBaseBarred_of_no_ground (w : World) (ho : OldRegime w) (hb : w.basis = some .actual)
    (h : ¬ Para5 w) : ActualBaseBarred w :=
  ⟨ho, hb, Or.inl h⟩

/-- 법률 제16855호(2020. 1. 1.) 전의 법이 적용되면 구 제111조·제10조 체계다. -/
theorem oldRegime_of_lawOff_16855 (w : World) (h : lawOff w 16855 20200101) : OldRegime w := by
  unfold OldRegime
  unfold lawOff at h ⊢
  cases hb : w.lawBefore with
  | none => rw [hb] at h; exact Nat.lt_trans h (by decide)
  | some n => rw [hb] at h; exact Nat.le_trans h (by decide)

/-- 처분 금액이 검증된 부동산거래신고가액이 아니면 제5호로는 사실상의 취득가격을 과세표준으로 삼을 수 없다. -/
theorem actualBarredOn_report (w : World) (hb : w.basis = some .actual) (h : OffReport w) :
    ActualBarredOn w .report :=
  ⟨oldRegime_of_lawOff_16855 w h.1, hb, Or.inr ⟨rfl, h⟩⟩

/-- 검증이 이루어지지 않았으면 제5호 사유는 충족되지 않는다. -/
theorem report_unmet_of_unverified (w : World) (h : w.reportVerified = some false) :
    ¬ GroundMet w .report := by
  intro ⟨_, _, hv⟩
  rw [h] at hv
  cases hv

/-- 화해·포기·인낙에 의한 것은 1980. 1. 1. 이후 시행령에서 제3호의 판결문이 아니다. -/
theorem judgment_unmet_of_settlement (w : World) (hk : w.judgmentKind = some .settlement)
    (hd : decOn w 9702 19800101) : ¬ GroundMet w .judgment := by
  intro ⟨_, hj, _⟩
  simp only [JudgmentOk, hk] at hj
  have hoff := hj.1
  unfold decOn at hd
  unfold decOff at hoff
  cases hdb : w.decreeBefore with
  | none => rw [hdb] at hd hoff; exact absurd hd (Nat.not_le_of_gt hoff)
  | some n => rw [hdb] at hd hoff; exact absurd hd (Nat.not_lt_of_ge hoff)

/-- 과세표준에 넣은 비용이 제외 사유에 해당하면 위법하다. -/
theorem costUnlawful_of_out (w : World) (hi : w.costInBase = some true) (h : CostOut w) : CostUnlawful w :=
  Or.inl ⟨hi, Or.inl h⟩

/-- 과세표준에 넣은 비용이 취득시기 이전의 것이고 포함 근거가 있으며 이름을 들어 뺀 비용이 아니면 적법하다. -/
theorem costLawful_of_in (w : World) (g : CostGround) (hi : w.costInBase = some true)
    (ht : w.costBeforeAcq = some true) (h : CostGroundMet w g) (hn : ¬ NamedOut w) : CostLawful w :=
  Or.inl ⟨hi, ⟨ht, g, h⟩, hn⟩

/-- 과세표준에서 뺀 비용이 취득시기 이전의 것이고 포함 근거가 있으면 위법하다. -/
theorem costUnlawful_of_omitted (w : World) (g : CostGround) (hi : w.costInBase = some false)
    (ht : w.costBeforeAcq = some true) (h : CostGroundMet w g) (hn : ¬ NamedOut w) : CostUnlawful w :=
  Or.inr ⟨hi, ⟨ht, g, h⟩, hn⟩

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  lawBefore := none
  decreeBefore := none
  acqDate := 20000101
  cause := none
  acquirerCorp := none
  installment := none
  fromState := none
  imported := none
  publicSale := none
  judgmentKind := none
  corpBooks := none
  deed := none
  reportFiled := none
  reportVerified := none
  dealReportPrice := none
  exchangeAppraised := none
  basis := none
  basisAmount := none
  filed := none
  reportedAmt := none
  standardAmt := none
  thisYearNotice := none
  usedPriorYear := none
  bookAsOfDeemed := none
  bookGrossAtDeemed := none
  costKind := none
  costBeforeAcq := none
  costInBase := none
  byAgreement := none
  loanUse := none
  presale := none
  giftToSeller := none
  judgmentProves := False
  booksProve := False
  deedProves := False
  oldDecreeDoc := False
  deedSubmitted := none
  deedCorpSigned := none
  unfairIncomeTax := False
  unfairCorpTax := False
  unfairCalc := False
  hardToAppraise := False
  actualUnknown := False
  ownPrice := False
  paidAsPrice := False
  procedureCost := False
  necessaryPrep := False
  attachedFacility := False
  otherObject := False
  forSale := False
  serviceNeeded := False
  loanForAcq := False
  equivIn := False
  equivOut := False
  forChange := False

end VJK.LocalTax.AcqBase

import VerifiedJudgeKr.Basic

/-!
# 증여세 과세대상(포괄주의와 개별 가액산정규정) 규칙

처분이 든 근거 규정(`grounds`)마다 요건을 `Holds` 로 적는다. 판결의 결론은
`Charged`(근거 중 하나의 과세요건이 갖추어짐)나 `NotChargeable`(어느 근거도 안 됨)이다.
`Charged` 는 비과세·반환 같은 예외가 없다는 것까지는 말하지 않는다. 다툰 예외는 목표에 따로 쓴다.
[법리] 는 조문에 없고 판결이 선언한 규칙이다(괄호는 근거 사건).
-/

namespace VJK.Gift.ScopeLedger

/-- 처분이 과세근거로 든 규정. -/
inductive Ground where
  | civil          -- 증여받은 재산(법 §2①, 구 상속세법 §29의2①)
  | comprehensive  -- 법 §2③(2004~2012), §2 6호·§4①1호(2013~)
  | similar        -- 법 §4①6호(2016~)
  | reconstructed  -- 법 §2④(2004~2012), §4의2(2013~2015)
  | relativeCheap  -- 구 상속세법 §34의2(저가·고가 양도 의제)
  | divisionExcess -- 구 상속세법 §29의2①1호 중 재산분할 초과부분
  | newSharesForfeit   -- 법 §39①1호 나목
  | newSharesDirect    -- 법 §39①1호 다목
  | cbOverAllot        -- 법 §40①1호 나목·2호 나목
  | cbOutsider         -- 법 §40①1호 다목·2호 다목
  | cbFromRelated      -- 법 §40①1호 가목·2호 가목
  | cbSimilar          -- 법 §40①3호
  | specificCorp       -- 법 §41
  | listing            -- 법 §41의3
  | loan               -- 법 §41의4
  | useOfService       -- 법 §42①2호
  | capitalTxn         -- 법 §42①3호 전단(자본거래)
  | businessTransfer   -- 법 §42①3호 후단(사업양수도·조직변경)
  | publicCharity      -- 법 §48① 단서
  | politicalMoney     -- 구 조세특례제한법 §76③

/-- 문제 된 거래의 종류. 개별 규정의 과세 한계를 가릴 때만 쓴다. -/
inductive Deal where
  | moneyLoan        -- 금전 무상·저리 대부
  | assetToCompany   -- 법인에 대한 재산 증여 등 법인과의 거래로 주주가 얻는 이익
  | listingGain      -- 비상장주식 상장이익
  | convertibleBond  -- 전환사채·신주인수권부사채의 취득·전환
  | other

inductive Recipient where
  | individual
  | corporation
  | deemedCorpBody   -- 국세기본법 §13④ 법인으로 보는 단체
  | otherBody        -- 그 밖의 법인격 없는 단체

inductive Party where
  | recipient        -- 수증자
  | otherPerson      -- 수증자가 아닌 자

structure World where
  taxDate : Date
  grounds : List Ground
  deal : Deal
  recipient : Recipient
  -- 증여·귀속
  politicalMoney : Prop      -- 정치자금으로 기부받음(사실)
  forNomination : Prop       -- 그 기부가 공직선거에서 특정인을 후보자로 추천하는 일과 관련됨(사실)
  graveBetrayal : Prop        -- 납세자의 심한 배신행위(신의칙 적용 요건, 판단)
  costFromSales : Prop       -- 공유자들이 공동으로 건물을 지으면서 건축비를 그 건물의 분양대금으로 충당하기로 함(사실)
  salesOngoing : Prop        -- 처분 당시까지 분양·임대가 끝나지 않고 이후에도 계속됨(사실)
  contributionFixed : Prop   -- 그런데도 건축비의 실제 출자액이 확정되었다고 볼 특별한 사정(판단)
  freeTitle : Prop           -- 타인의 재산이 대가 없이 수증자 명의로 이전됨(증여 원인 등기·명의개서 등)
  othersMoneyDeposited : Prop -- 타인의 자금이 수증자 명의 예금계좌로 입금됨
  spouseNamedProperty : Prop -- 배우자 일방이 혼인 중 단독 명의로 취득한 재산임
  movedToOtherSpouse : Prop  -- 그 재산이 대가 없이 다른 배우자 명의로 이전됨
  presumptionRebutted : Prop -- 증여 추정·특유재산 추정을 뒤집을 사정(판단)
  fromCoheirDivision : Prop  -- 상속재산 협의분할로 취득한 것임
  guardianOfMinor : Prop     -- 취득자가 재산 소유자인 미성년자의 친권자(법정대리인)임
  wardPropertyToSelf : Prop  -- 그 친권자가 미성년자의 재산을 자기 명의로 옮김
  specialRepresentative : Prop -- 특별대리인이 선임됨
  wardRatified : Prop        -- 그 행위를 본인이 추인했다는 등의 특별한 사정(판단)
  saleWithoutPermit : Prop   -- 실제는 토지거래허가를 받지 않은 매매이고 등기원인만 증여
  -- 반환·이중과세·귀속
  isMoney : Prop
  returnedToDonor : Prop     -- 증여자에게 돌려줌(제3자 양도가 아님)
  receivedDate : Date
  returnedDate : Option Date
  reliedTaxPayer : Option Party -- 이중과세라며 내세운 소득세·법인세의 납세의무자(부과, 2004년부터는 비과세·감면 포함)
  -- 저가 거래
  price : Option Won
  marketValue : Option Won
  fromRelative : Prop        -- 친족 등 특수관계인으로부터 양수
  muchLower : Prop           -- 현저히 낮은 대가(판단)
  -- 우회거래
  multiStep : Prop           -- 제3자를 통하거나 2 이상의 거래를 거침
  onlyTaxPurpose : Prop      -- 조세 감소 말고는 그 거래형식을 택할 합당한 이유가 없음(판단)
  sameAsDirectGift : Prop    -- 재산이전의 실질·효과가 직접 증여와 같음(판단)
  -- 신주·사채
  forfeitedNotReallocated : Prop  -- 실권주를 배정하지 않음
  forfeiterHeldPct : Nat          -- 신주인수 포기자가 특수관계 판정 법인에 가진 지분(%)
  employeeOfThatCorp : Prop       -- 수증자가 그 법인의 사용인
  subscribedShares : Prop         -- 수증자가 신주를 인수함
  isShareholder : Prop            -- 발행법인의 주주임
  directFromIssuer : Prop         -- 발행법인에서 직접 배정·인수·취득
  viaIntermediary : Prop          -- 금융회사 등 중간 취득자를 거쳐 취득
  resellPurpose : Prop            -- 중간 취득자가 발행법인을 위해 제3자에게 취득시킬 목적(모집·매출)으로 취득(판단)
  relatedToMajor : Prop           -- 수증자가 발행법인 최대주주의 특수관계인
  isMajorShareholder : Prop       -- 수증자가 발행법인의 최대주주
  overAllotted : Prop             -- 소유주식수에 비례해 균등하게 배정받을 수 있는 수를 초과해 인수·취득
  relatedToCounterparty : Prop    -- 과세하는 거래(취득·전환 등) 당시 거래 상대방과 특수관계(법원이 특수관계라고만 말한 때)
  officerOfCounterparty : Prop    -- 과세하는 거래 당시 거래 상대방 법인의 임원(대표이사 등)임(사실)
  -- 특정법인·상장·대부·기타이익
  closed : Prop                   -- 휴업·폐업 중인 법인
  deficit : Option Won            -- 결손금
  freeBenefit : Prop              -- 재산·이익의 무상(현저히 저렴한 대가) 이전 또는 가치증가(판단)
  sharesFromMajor : Prop          -- 최대주주등에게서 증여·유상취득했거나, 증여받은 재산으로 최대주주등 외의 자에게서 취득
  founderSubscription : Prop      -- 증여받은 돈으로 발기인으로서 설립 시 주식을 인수
  lenderRelated : Prop
  loanAmount : Option Won         -- 대부받은 금액
  loanBenefit : Option Won        -- 금전 무상·저리 대출로 얻은 이익(영 §31의4)
  loanBenefitOverThreshold : Prop -- [평가] 그 이익이 기준금액 이상이다(금액이나 영의 기준을 알 수 없을 때만)
  serviceProvided : Prop          -- 용역의 제공(금전 대부는 재산의 사용)
  capitalChange : Prop            -- 법인의 자본을 늘리거나 줄이는 거래(주식전환 포함)
  ownershipRestructure : Prop     -- 사업양수도·사업교환·조직변경
  gain : Option Won               -- 주식전환 등의 이익
  justifiedByPractice : Prop      -- 거래의 관행상 정당한 사유(판단)
  -- 공익법인(발행주식총수 대비, 1/100 %)
  contributedBp : Nat
  heldBeforeBp : Nat
  otherCharityBp : Nat
  sincereCharity : Prop           -- 수증 공익법인이 성실공익법인등(법 §16②)
  -- 2027-01 규칙 추가
  noIncome : Prop := False        -- 소득금액을 계산하면 과세할 소득이 없어 소득세가 과세되지 않음(비과세·감면인지는 IncomeTaxBar의 법리가 답한다)

/-! ## 증여 -/

/-- 타인의 재산을 대가 없이 취득함. 둘째 갈래는 [법리 deposit_presumption] 타인의 예금이 인출되어 납세자 명의로 예치되면
증여로 추정하고, 다른 목적이라는 특별한 사정은 납세자가 입증한다(96누3272, 99두4082).
셋째는 [법리 separate_property] 부부 일방이 혼인 중 단독 명의로 취득한 재산은 그의 특유재산으로 추정되고(민법 제830조 제1항),
이를 다른 일방에게 대가 없이 넘기면 추정이 번복되지 않는 한 증여다(98두15177). -/
def CivilGift (w : World) : Prop :=
  w.freeTitle ∨
  (w.othersMoneyDeposited ∧ ¬ w.presumptionRebutted) ∨
  (w.spouseNamedProperty ∧ w.movedToOtherSpouse ∧ ¬ w.presumptionRebutted)

/-- [법리 void_gift] 증여를 원인으로 등기가 되었어도 그 증여가 부존재하거나 무효이면 증여세 과세대상이 아니다(2010두27189, 91누10404).
무효이거나 증여가 아닌 경우:
- [법리 self_dealing_parent] 친권자가 미성년 자녀의 재산을 자기에게 옮기는 행위는 민법 제921조의 이해상반행위라서 특별대리인
  없이 하면 추인 등 특별한 사정이 없는 한 무효다(2010두27189, 92다54524, 63다547).
- [법리 no_permit_void] 토지거래허가를 받지 않고 매매하면서 증여를 원인으로 등기하면 계약은 확정적으로 무효다(95누18383, 94다4806).
  [법리 good_faith] 납세자가 스스로 이를 주장하는 것은 심한 배신행위에 기인한 때에만 신의칙으로 막힌다(95누18383, 2005두6300).
- [법리 coheir_division] 상속재산 협의분할로 취득한 것(2000두9731).
- [법리 unsettled_contribution] 공동으로 지은 건물의 소유관계는 건축비 출자비율에 따르므로(95누13197) 실제 출자액이 확정되지 않은 단계에서는
  증여 여부도 단정할 수 없다. 건축비를 분양대금으로 충당하기로 했고 분양이 계속되고 있으면 특별한 사정이 없는 한 출자액은 확정되지 않았다(96누5032). -/
def NoEffectiveGift (w : World) : Prop :=
  (w.guardianOfMinor ∧ w.wardPropertyToSelf ∧ ¬ w.specialRepresentative ∧ ¬ w.wardRatified) ∨
  (w.saleWithoutPermit ∧ ¬ w.graveBetrayal) ∨
  w.fromCoheirDivision ∨
  (w.costFromSales ∧ w.salesOngoing ∧ ¬ w.contributionFixed)

/-- 2004.1.1.~2013.12.31. 법 §4⑦: 법인으로 보는 단체만 비영리법인으로 본다. 그 밖의 단체는 납세의무자가 아니다
([법리] 2012두14897). 2003년 이전 §4⑥은 법인격 없는 단체를 모두 비영리법인으로 보았고,
2014.1.1. 이후는 거주자·비거주자로 본다. -/
def NotTaxpayer (w : World) : Prop :=
  w.recipient = .otherBody ∧ 20040101 ≤ w.taxDate ∧ w.taxDate < 20140101

/-! ## 반환·이중과세 -/

/-- 법 §31④⑤(구 상속세법 §29의2④⑤): 금전이 아닌 재산을 신고기한부터 3월(구법은 6월) 안에 돌려주면
증여세를 물리지 않는다(제31조 제4항·제5항, 2016년부터 제4조 제4항). 여기서는 필요조건만 적는다: 금전이 아니고, 증여자에게,
늦어도 1년 안에 반환. 1년이라는 위쪽 한계는 구 상속세법 제29조의2 제5항이다. [법리 return_after_year](2001두10295, 97누1884)
[법리 money_return_political] 불법정치자금의 기부를 증여로 보아 과세하는 때에도 '금전 제외' 괄호가 적용된다(2013두7384). -/
def ReturnReliefPossible (w : World) : Prop :=
  ¬ w.isMoney ∧ w.returnedToDonor ∧ ∃ d, w.returnedDate = some d ∧ d ≤ w.receivedDate + 10000

/-- 법 §2②(§4의2②, 구법 §29의3③): 수증자에게 소득세·법인세가 부과되는 때에는 증여세를 물리지 않는다.
[법리 income_tax_recipient_only] 증여재산에 대해 수증자에게 물리는 소득세를 말하고, 양도인 등 다른 사람에게 물리는 양도소득세는
들지 않는다(98두11830, 2013두15224).
[법리 no_income_no_bar] 소득금액을 계산하면 과세할 소득이 없어 과세되지 않은 것은 부과도 비과세·감면도 아니다(2015두3096). -/
def IncomeTaxBar (w : World) : Prop := w.reliedTaxPayer = some .recipient ∧ ¬ w.noIncome

/-! ## 개별 규정 -/

/-- §40① 괄호의 "인수인으로부터 인수·취득". 인수인은 발행법인을 위해 제3자에게 청약을 권유해 취득시킬 목적(모집·사모·매출)으로
취득한 자다(구 증권거래법 §2⑥⑦, 자본시장법 §9⑪⑫의 정의). [법리 underwriter_meaning] 그런 목적으로 취득한 자를 "의미할 뿐"이다
(2017두49560, 2018두33449). -/
def AcquiredFromIssuer (w : World) : Prop :=
  w.directFromIssuer ∨ (w.viaIntermediary ∧ w.resellPurpose)

def CheapIssue (w : World) : Prop :=
  ∃ p m, w.price = some p ∧ w.marketValue = some m ∧ p < m

/-- 법 §40①의 이익: 시가보다 싸게 인수·취득(1호)했거나 전환 주식가액이 전환가액을 넘음(2호). -/
def CbBenefit (w : World) : Prop :=
  CheapIssue w ∨ ∃ g, w.gain = some g ∧ 0 < g

/-- 법 §41의4①: 2015.12.31. 이전 증여는 1억원 이상 대부받은 경우만 대상이다. -/
def LoanLargeEnough (w : World) : Prop :=
  (w.taxDate < 20160101 → ∃ a, w.loanAmount = some a ∧ 100000000 ≤ a) ∧
  -- 법 §41의4① 단서(법률 제13557호): 2016. 1. 1.부터 대부액이 아니라 이익이 기준금액 미만이면 제외.
  -- 영 §31의4②의 1천만원(대통령령 제26960호)은 2016. 2. 5. 이후 증여분. 그 사이는 영의 금액이 없다.
  (20160101 ≤ w.taxDate →
    (20160205 ≤ w.taxDate ∧ ∃ b, w.loanBenefit = some b ∧ 10000000 ≤ b) ∨
    ((w.taxDate < 20160205 ∨ w.loanBenefit = none) ∧ w.loanBenefitOverThreshold))

/-- 이익을 얻은 자와 거래 상대방이 특수관계에 있다. 상대방 법인의 임원(대표이사)은 그 법인의 '사용인'이고 '사용인'은 특수관계인이다:
상증세법 시행령 제31조의9 제3항, 제12조의2 제1항 제2호·제2항("사용인이란 임원, 상업사용인, 그 밖에 고용계약관계에 있는 자",
대통령령 제23591호). 그 밖의 관계는 담지 않고 법원이 특수관계라고 말한 것을 받는다. -/
def RelatedToCounterparty (w : World) : Prop := w.relatedToCounterparty ∨ w.officerOfCounterparty

/-- 법 §42③(제42조 제3항): 특수관계인이 아닌 자 사이의 관행상 정당한 거래는 §42① 제외. [법리 relatedness_at_conversion]
전환사채의 전환이익은 전환할 당시의 관계로 본다(2018두65538). -/
def PracticeException (w : World) : Prop :=
  ¬ RelatedToCounterparty w ∧ w.justifiedByPractice

/-- 정치자금법에 따르지 않은 정치자금: 공직선거에서 특정인을 후보자로 추천하는 일과 관련하여 기부하거나 받을 수 없다
(정치자금법 제32조 제1호). -/
def IllegalPoliticalMoney (w : World) : Prop := w.politicalMoney ∧ w.forNomination

/-- 법 §48① 단서: 출연 주식과 기보유분·다른 공익법인 출연분의 합계가 한도를 넘음.
한도는 발행주식총수의 5%, 성실공익법인등은 10%다. -/
def OverCharityLimit (w : World) : Prop :=
  (¬ w.sincereCharity ∧ 500 < w.contributedBp + w.heldBeforeBp + w.otherCharityBp) ∨
  (w.sincereCharity ∧ 1000 < w.contributedBp + w.heldBeforeBp + w.otherCharityBp)

/-- 법 §41①과 시행령 §31⑥: 휴업·폐업 법인이거나, 과세대상 이익 1억 원을 결손금 한도 안에서 채울 수 있는 결손법인. -/
def SpecificCorpOk (w : World) : Prop :=
  w.closed ∨ ∃ d, w.deficit = some d ∧ 100000000 ≤ d

/-! ## 개별 규정이 정한 과세 한계([법리]) -/

/-- 개별 가액산정규정이 일정한 거래만 과세대상으로 정했으면 그 밖의 것은 포괄 정의(§2③)나
§4①6호로 과세할 수 없다. 판례의 "별도의 규정이 있는 등의 특별한 사정"은 다른 `Ground`로 따로 묻는다.
갈래 차례로 [법리 limit_loan](2014두37924, 2014두40722), [법리 limit_specific_corp](2013두13266, 2013두25177),
[법리 limit_listing](2015두40941, 2015두41821), [법리 limit_cb_unrelated](2020두53224), [법리 limit_cb_source](2021두44951, 2022두62208). -/
def OutsideIndividualLimit (w : World) : Prop :=
  (w.deal = .moneyLoan ∧ ¬ w.lenderRelated) ∨          -- §41의4 (2014두37924, 2014두40722)
  (w.deal = .assetToCompany ∧ ¬ SpecificCorpOk w) ∨      -- §41 (2013두13266 등)
  (w.deal = .listingGain ∧ w.founderSubscription) ∨    -- §41의3 (2015두40941, 2015두41821)
  (w.deal = .convertibleBond ∧ ¬ w.isMajorShareholder ∧ ¬ w.relatedToMajor ∧ w.directFromIssuer) ∨ -- §40 (2020두53224)
  (w.deal = .convertibleBond ∧ ¬ AcquiredFromIssuer w)      -- §40 (2021두44951, 2022두62208)

/-! ## 근거 규정별 요건 -/

/-- 근거 규정별 과세요건. 조문 말고 기댄 법리:
[법리 recon_requirement] §2④ 재구성은 거래형식이 처음부터 조세회피의 수단에 불과하고 실질이 직접 증여와 같이 평가될 때 한다(2015두46963, 2017두41313).
[법리 unconstitutional_division] 구 상속세법 §29의2①1호의 재산분할 초과부분은 위헌이라 근거가 되지 못한다(96누4725).
[법리 loan_not_service] 금전의 무상대여는 용역의 무상제공이 아니다(2014두37924, 2014두40722).
[법리 limit_listing] 발기인으로 인수한 주식은 §41의3의 대상이 아니다(2015두41821).
[법리 art42_independent] §42①3호는 §40①의 요건을 갖추지 못해도 그 요건만으로 적용한다(2018두65538, 2022두51567).
불법정치자금은 기부받은 자가 증여받은 것으로 본다(구 조세특례제한법 제76조 제3항). -/
def Holds (w : World) : Ground → Prop
  | .civil => CivilGift w
  | .comprehensive => w.freeBenefit ∧ ¬ OutsideIndividualLimit w
  | .similar => w.freeBenefit ∧ ¬ OutsideIndividualLimit w
  | .reconstructed =>  -- "부당하게 감소". [법리] 실질이 직접 증여와 같이 평가되어야 한다(2015두3270, 2015두46963)
      w.multiStep ∧ w.onlyTaxPurpose ∧ w.sameAsDirectGift
  | .relativeCheap => w.fromRelative ∧ w.muchLower
  | .divisionExcess => False      -- [법리] 헌재 1997. 10. 30. 96헌바14 위헌(96누4725)
  | .newSharesForfeit =>          -- 시행령 §2의2①2호: 지분 30% 이상 법인의 사용인
      w.forfeitedNotReallocated ∧ 30 ≤ w.forfeiterHeldPct ∧ w.employeeOfThatCorp ∧
      w.subscribedShares ∧ CheapIssue w
  | .newSharesDirect => ¬ w.isShareholder ∧ AcquiredFromIssuer w ∧ CheapIssue w
  | .cbOverAllot =>  -- 최대주주나 그 특수관계인인 주주의 초과 인수
      w.isShareholder ∧ (w.isMajorShareholder ∨ w.relatedToMajor) ∧ w.overAllotted ∧
      AcquiredFromIssuer w ∧ CbBenefit w
  | .cbOutsider => ¬ w.isShareholder ∧ w.relatedToMajor ∧ AcquiredFromIssuer w ∧ CbBenefit w
  | .cbFromRelated => RelatedToCounterparty w ∧ CbBenefit w
  | .cbSimilar => RelatedToCounterparty w
  | .specificCorp =>   -- 법 §41은 법률 제13557호로 삭제. 부칙 §10: 2016. 1. 1. 전 거래만 종전 규정
      w.taxDate < 20160101 ∧ SpecificCorpOk w
  | .listing => w.sharesFromMajor ∧ ¬ w.founderSubscription
  | .loan => w.lenderRelated ∧ LoanLargeEnough w
  | .useOfService =>   -- [법리] 금전 대여는 재산의 사용이지 용역 제공이 아니다(2014두37924, 2014두40722)
      w.deal ≠ .moneyLoan ∧ w.serviceProvided ∧ ¬ PracticeException w
  | .capitalTxn =>     -- 시행령 §31의9①4호(2013년 판): 전환이익 1억원 이상
      -- §42①3호 전단은 법률 제13557호(2016. 1. 1.)의 §42·§42의2에 넘어오지 않았다
      w.taxDate < 20160101 ∧ w.capitalChange ∧ (∃ g, w.gain = some g ∧ 100000000 ≤ g) ∧ ¬ PracticeException w
  | .businessTransfer => w.ownershipRestructure ∧ ¬ PracticeException w
  | .publicCharity => OverCharityLimit w
  | .politicalMoney => IllegalPoliticalMoney w   -- 기부받은 자가 증여받은 것으로 본다

/-- 처분 근거 중 하나의 과세요건이 갖추어짐. -/
def Charged (w : World) : Prop := ∃ g, g ∈ w.grounds ∧ Holds w g

/-- 납세의무나 증여의 효력이 없거나, 처분이 든 근거 어느 것의 요건도 갖추어지지 않음. -/
def NotChargeable (w : World) : Prop :=
  NotTaxpayer w ∨ NoEffectiveGift w ∨ (w.grounds ≠ [] ∧ ∀ g, g ∈ w.grounds → ¬ Holds w g)

def World.base : World :=
  { politicalMoney := False, forNomination := False, graveBetrayal := False, costFromSales := False, salesOngoing := False, contributionFixed := False, taxDate := 0, grounds := [], deal := .other, recipient := .individual,
    freeTitle := False, othersMoneyDeposited := False, spouseNamedProperty := False, movedToOtherSpouse := False,
    presumptionRebutted := False, fromCoheirDivision := False,
    guardianOfMinor := False, wardPropertyToSelf := False, wardRatified := False, specialRepresentative := False, saleWithoutPermit := False,
    isMoney := False, returnedToDonor := False, receivedDate := 0, returnedDate := none,
    reliedTaxPayer := none, price := none, marketValue := none, fromRelative := False,
    muchLower := False, multiStep := False, onlyTaxPurpose := False, sameAsDirectGift := False,
    isMajorShareholder := False, overAllotted := False, loanAmount := none,
    forfeitedNotReallocated := False, forfeiterHeldPct := 0, employeeOfThatCorp := False,
    subscribedShares := False, isShareholder := False, directFromIssuer := False,
    viaIntermediary := False, resellPurpose := False, relatedToMajor := False,
    relatedToCounterparty := False, officerOfCounterparty := False, closed := False, deficit := none, freeBenefit := False, sharesFromMajor := False,
    founderSubscription := False, lenderRelated := False, loanBenefit := none, loanBenefitOverThreshold := False, serviceProvided := False,
    capitalChange := False, ownershipRestructure := False, gain := none,
    justifiedByPractice := False, contributedBp := 0, heldBeforeBp := 0, otherCharityBp := 0,
    sincereCharity := False }

/-! ## 시험(2027-01) -/

/-- 추인이 있으면 특별대리인이 없었어도 이 갈래로는 무효가 되지 않는다. -/
example : ¬ NoEffectiveGift { World.base with guardianOfMinor := True, wardPropertyToSelf := True, wardRatified := True } := by
  simp [NoEffectiveGift, World.base]

/-- 소득이 없었다는 사실이 없으면, 수증자에게 소득세가 부과된 때의 이중과세 배제는 그대로다. -/
example : IncomeTaxBar { World.base with reliedTaxPayer := some .recipient } := ⟨rfl, fun h => h⟩

end VJK.Gift.ScopeLedger

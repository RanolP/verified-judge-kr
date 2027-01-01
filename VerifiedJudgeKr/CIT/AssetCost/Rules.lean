import VerifiedJudgeKr.Basic

/-!
# 자산의 취득가액 (법인세법 제41조, 구 법 제17조②④; 시행령 제72조, 구 영 제37조①)

조문 원문은 싣지 않는다. 참조는 `data/statutes/법인세법/` 아래 index.tsv와 `docs/cit41/rules.json`,
버전표는 `docs/cit41/versions.md`, 설계 판단은 `docs/cit41/rules_notes.md`.

* 취득 방법과 적용 시기에서 법령이 정한 측정치(`basis`)를 정하고, 과세 처분(또는 처분이 유지한 신고)이 쓴
  측정치(`officeBasis`)와 견준다.
* 판결이 적지 않은 사항은 증명에 쓰지 않는다. 기본값은 모델(무모순) 확인에만 쓴다.
-/

namespace VJK.CIT.AssetCost

/-- 적용 법령 시기. -/
inductive Era
  /-- 1998. 12. 31. 전부개정 전(구 법 제17조, 구 영 제37조). -/
  | old
  /-- 1999. 1. 1.부터 2010. 6. 30.까지(영 제72조, 대통령령 제15970호 이후). -/
  | r1999
  /-- 2010. 7. 1. 이후(대통령령 제22184호: 적격 요건에 따른 장부가액·시가). -/
  | r2010
  deriving Repr, DecidableEq

/-- 취득 방법. -/
inductive Method
  | purchase
  /-- 국적취득조건부 용선: 용선 형식으로 빌려 쓰며 대금을 나누어 내고, 다 내면 선박의 소유권을 취득하기로 한 계약. -/
  | conditionalCharter
  | selfMade
  /-- 현물출자를 받아 법인이 취득한 자산. -/
  | contributedAsset
  /-- 합병·분할로 승계한 자산. -/
  | mergedAsset
  /-- 합병·분할(물적분할 제외)로 주주가 받은 주식. -/
  | mergerShare
  /-- 현물출자(신설 아님)의 대가로 받은 주식. -/
  | contributionShare
  | exchange
  | debtSwap
  /-- 임대 기간이 끝나면 임차인이 지은 건물의 소유권을 무상으로 이전받기로 한 약정. 임대의 대가인지는
  `World.transferIsRent`가 따로 정한다. -/
  | deferredRent
  | gift
  | other
  /-- 영 제15조 제1항 각 호(2019년 전에는 같은 조 제4항)의 요건을 갖춘 채무의 출자전환으로 취득한 주식등. -/
  | qualifiedDebtSwap
  /-- 공익법인 등이 특수관계인 외의 자로부터 지정기부금(2021년부터 법 제24조 제3항 제1호 기부금)으로 받은
  금전 외의 자산. 증여세가 전액 부과되게 된 출연재산(단서: 시가)과 개인의 사업 무관 자산은 뺀다. -/
  | publicInterestDonation
  /-- 외국자회사를 인수하여 취득한 주식등으로서 수입배당금액 요건을 갖춘 것. -/
  | foreignSubsidiaryShare
  /-- 「온실가스 배출권의 할당 및 거래에 관한 법률」에 따라 정부로부터 무상으로 할당받은 배출권.
  대기관리권역 배출허용총량(영 제72조 제2항 제7호)은 옮기지 않았다. -/
  | emissionPermit
  deriving Repr, DecidableEq

/-- 취득가액(또는 그 대신 수익금액)의 측정치. -/
inductive Measure
  | price
  | productionCost
  | bookedContribution
  | marketValue
  | givenMarketValue
  | givenBookValue
  | priorBook
  | priorBookPlusDividend
  | predecessorBook
  | expiryValue
  | discountedExpiryValue
  | constructionCost
  | revaluedBook
  /-- 출자전환된 채권의 장부가액(법 제19조의2 제2항 각 호의 채권은 제외). -/
  | swappedClaimBook
  /-- 기부한 자의 기부 당시 장부가액. -/
  | donorBook
  /-- 영(0)원. -/
  | zeroCost
  deriving Repr, DecidableEq

/-- 규칙이 정하지 못하는 때의 측정치 기본값. 속이 가려져 있어 어느 값과도 같다거나 다르다고 증명되지 않는다. -/
opaque unknownMeasure : Measure := .price

structure World where
  /-- 취득일. 시기 안의 경계(2001~2002, 2014~2015)를 따질 때 쓴다. -/
  acqDate : Option Date
  /-- 그 합병·출자가 속하는 사업연도의 개시일과 종료일. 부칙이 사업연도를 기준으로 할 때 쓴다. -/
  fiscalYearStart : Option Date
  fiscalYearEnd : Option Date
  /-- 규칙이 정하지 못하는 때의 법령 측정치. 값이 정해져 있지 않아 일치도 불일치도 증명되지 않는다. -/
  undeterminedMeasure : Measure
  /-- 적용 법령 시기. 판결의 법령 표기 또는 취득일(`eraOfDate`)로 정한다. -/
  era : Option Era
  method : Method
  officeBasis : Option Measure
  /-- 적격합병·적격분할·적격현물출자 요건을 갖추었다. -/
  qualified : Bool
  /-- 장부에 계상한 출자가액·승계가액이 시가를 넘는다. -/
  bookAboveMarket : Bool
  /-- 영 제61조 제2항 금융기관의 금전채권 등이다. -/
  financialClaims : Bool
  /-- `mergedAsset`이 분할로 취득한 자산이다(`some false`는 합병). `none`은 판결문에 없음.
  1998. 12. 28.~31. 취득에서만 결론이 갈린다(`DivisionWindow`). -/
  byDivision : Option Bool := none
  -- 장기할부·영업권
  /-- 대금을 나누어 내기로 한 횟수. -/
  installments : Option Nat
  /-- 나누어 내는 기간의 처음(인도일 무렵)과 마지막 지급일. -/
  installmentsFrom : Option Date
  installmentsTo : Option Date
  /-- 현재가치할인차금을 계상했다. -/
  pvDiscountBooked : Bool
  businessTransfer : Bool
  -- 원가의 범위
  /-- 그 지출액을 협약에 따라 상대방이 정산해 돌려준다. -/
  reimbursed : Bool
  /-- 법률에 따른 평가(법 제42조 제1항 단서)가 아닌 회계 전입 등으로 장부에 평가차익을 얹었다. -/
  revalued : Bool
  /-- 다른 자산의 건설을 위해서만 지은 시설이다. -/
  builtForOtherAsset : Bool
  /-- 상시 시행하는 퇴직급여 제도에 따른 지급이다. -/
  regularRetirementPay : Bool
  /-- 지급액을 건설 업무에 복무한 기간에 대응시켰다. -/
  servedOnConstruction : Bool
  /-- 자기 토지의 이용을 위해 연 진입도로다. -/
  accessRoadToOwnLand : Bool
  /-- 국가·지방자치단체에 귀속(기부)하기로 한 도로다. -/
  roadForPublicDonation : Bool
  -- 분할 양도·교환·합병
  /-- 일괄취득한 자산을 나누어 양도했다. -/
  bulkSplitSale : Bool
  /-- 과세관청이 면적비율 또는 기준시가로 일률 안분했다. -/
  officeAreaApportion : Bool
  agreementDate : Option Date
  /-- 교환으로 받는 주식의 주권을 교부받은 날(주식이 아니거나 모르면 `none`). -/
  certificateDate : Option Date
  /-- 보유 주식이 합병으로 합병신주로 대체된 것이다. -/
  replacedByMerger : Bool
  /-- 피합병법인이 그 채권에 대손충당금을 설정했다. -/
  predecessorReserved : Bool
  -- 특별부가세·감정
  transferDate : Option Date
  constructionInterest : Bool
  inventory : Bool
  /-- 감정가액(㎡당, 원). -/
  officeUnitValue : Option Nat
  /-- 증여한 해의 개별공시지가(㎡당, 원). -/
  officialUnitValue : Option Nat
  -- 평가적 원시 술어
  /-- [평가] 기간 만료 때의 무상 소유권 이전이 임대의 대가(후불 임대료)다. -/
  transferIsRent : Prop
  /-- [평가] 영업권 대가를 정하면서 초과수익력을 객관적으로 평가했다. -/
  excessPowerEvaluated : Prop
  /-- [평가] 분할 양도한 부분들의 단위 시가가 서로 다르다. -/
  unitValuesDiffer : Prop
  /-- [평가] 그 지출은 그 자산을 취득하기 위하여 한 것이다. -/
  spentToAcquire : Prop
  /-- [평가] 조세 회피 목적 외에 그 거래 단계를 거칠 합리적 이유가 없다. -/
  avoidancePurposeOnly : Prop
  /-- [평가] 평가기준일 무렵 거래량이 객관적 가치를 반영하지 못할 만큼 적었다. -/
  thinlyTraded : Prop
  /-- [평가] 평가기준일에 매매거래가 정지되어 있었다. -/
  tradingSuspended : Prop
  /-- [평가] 그 차입금 이자가 양도한 토지의 취득에 쓰인 것이다. -/
  interestForThisAsset : Prop
  /-- [평가] 시가로 볼 만한 거래가액·감정가액이 없다. -/
  noReliableMarketValue : Prop
  -- 2027-01에 더한 원자 사실(기본값은 '판결문이 말하지 않음')
  /-- 과세관청의 처분이 교환으로 받은 자산의 시가를 잰 날. -/
  officeValueDate : Option Date := none
  /-- 피합병법인이 여신전문금융업법에 따른 여신전문금융회사다. -/
  creditFinance : Bool := false
  /-- 피합병법인이 합병 때의 결산에 그 채권의 대손충당금을 설정하지 않았다(적극적으로 인정된 사실). -/
  reserveLeftOut : Bool := false
  /-- 합병법인이 합병 뒤의 결산에서 그 채권의 대손충당금을 설정하여 손금에 넣었다. -/
  acquirerReserved : Bool := false
  /-- 과세관청이 실질과세나 신의칙을 들어 그 손금산입을 부인했다. -/
  deniedAsAvoidance : Bool := false

/-- 취득일이 속하는 시기. -/
def eraOfDate (d : Date) : Era :=
  if d < 19990101 then .old else if d < 20100701 then .r1999 else .r2010

/-- 분할이면 새 조문이 적용되는데 `eraOfDate`는 구법을 돌려주는 취득일.
영 제15970호 부칙 제3조는 제72조 제1항 제3호를 "시행일이 속하는 사업연도에 분할하는 분"부터 적용한다(분할에 관한 부분은
1998. 12. 31. 시행, 부칙 제1조 단서). 회사분할은 상법 제5591호(1998. 12. 28. 시행)부터다. 합병은 시행 후 분부터라
구법이 맞다. 1998. 12. 28.에 시작하지 않는 사업연도의 더 이른 분할은 있을 수 없어 따지지 않는다. -/
def DivisionWindow (w : World) : Prop :=
  match w.acqDate with
  | some d => 19981228 ≤ d ∧ d < 19990101
  | none => False

instance (w : World) : Decidable (DivisionWindow w) := by
  unfold DivisionWindow; cases w.acqDate <;> infer_instance

/-- 법령이 정한 취득가액의 측정치. 정할 수 없으면 `none`. 방법별 근거:
* 매입·제조([법리 charter_sale] 국적취득조건부 용선은 실질이 선박의 매매다, 82누328): 법 제41조 제1항 제1호·제2호, 영 제72조 제1항(②) 제1호·제2호, 구 영 제37조 제1항 제1호·제2호.
* 현물출자·합병·분할 자산: 1999~2010.6. 장부에 계상한 출자가액·승계가액(시가를 넘으면 초과분을 뺀 시가),
  금융기관 금전채권 등은 영 제17457호 부칙 제11조(공포일 2001. 12. 31.이 속하는 사업연도의 합병·분할분부터)에 따라
  피합병법인 장부가액. 2001년 중 취득은 사업연도 종료일을 모르면 정할 수 없고, 2002. 1. 1. 이후는 장부가액이다.
  2010.7.부터 적격이면 장부가액, 아니면 시가.
* 합병·분할로 받은 주식: 종전 장부가액 + 의제배당 + 분여이익.
* 현물출자 대가 주식: 시가. 2010.7.부터 적격이면 출자 자산 장부가액이었고, 영 제25194호가 삭제했다(부칙 제2조: 2014. 1. 1.
  이후 개시하는 사업연도분부터). 2014년 중 적격 취득은 사업연도 개시일을 모르면 정할 수 없다.
* 정할 수 없는 때(시기 `era`를 모르거나 합병신주의 1998년 이전인 때 포함)는 `undeterminedMeasure`를 돌려준다. `none`이면 불일치가 증명된다.
* 교환·출자전환·증여·그 밖: 취득 당시 시가(구 영 제37조 제1항 제3호의 정상가액).
  [법리 exchange_own_value] 교환이면 대가로 준 자산의 시가가 아니라 취득한 자산 그 자체의 시가다(2011두20369).
* 후불 임대료(건물): [법리 deferred_rent_value] 기간이 끝날 때 넘겨받기로 한 건물의 그때 시가가 후불 임대료다(2008두18939, 2017두52719.
  영 제72조 제1항 제5호, 제71조 제1항 단서). [법리 no_implicit_pv] 현재가치 평가는 명문 규정이 있어야 한다(2017두51983). -/
def basis (w : World) : Option Measure :=
  match w.method with
  | .purchase => some .price
  | .conditionalCharter => some .price
  | .selfMade => some .productionCost
  | .contributedAsset =>
    match w.era with
    | some .r1999 => some (if w.bookAboveMarket then .marketValue else .bookedContribution)
    | some .r2010 => some (if w.qualified then .predecessorBook else .marketValue)
    | some .old => some .marketValue
    | none => some w.undeterminedMeasure
  | .mergedAsset =>
    match w.era with
    | some .r1999 =>
      if w.financialClaims then
        (match w.acqDate with
         | some d => if 20020101 ≤ d then some .predecessorBook
             else if d < 20010101 then some (if w.bookAboveMarket then .marketValue else .bookedContribution)
             else (match w.fiscalYearEnd with
               | some e => if 20011231 ≤ e then some .predecessorBook
                   else some (if w.bookAboveMarket then .marketValue else .bookedContribution)
               | none => some w.undeterminedMeasure)
         | none => some w.undeterminedMeasure)
      else some (if w.bookAboveMarket then .marketValue else .bookedContribution)
    | some .r2010 => some (if w.qualified then .predecessorBook else .marketValue)
    | some .old =>
      if DivisionWindow w then
        (match w.byDivision with
         | some false => some .marketValue
         | some true => some (if w.bookAboveMarket then .marketValue else .bookedContribution)
         | none => some w.undeterminedMeasure)
      else some .marketValue
    | none => some w.undeterminedMeasure
  | .mergerShare =>
    match w.era with
    | some .r1999 => some .priorBookPlusDividend
    | some .r2010 => some .priorBookPlusDividend
    | some .old => some w.undeterminedMeasure
    | none => some w.undeterminedMeasure
  | .contributionShare =>
    match w.era with
    | some .r2010 =>
      if w.qualified then
        (match w.acqDate with
         | some d => if d < 20140101 then some .givenBookValue
             else if 20150101 ≤ d then some .marketValue
             else (match w.fiscalYearStart with
               | some f => if 20140101 ≤ f then some .marketValue else some .givenBookValue
               | none => some w.undeterminedMeasure)
         | none => some w.undeterminedMeasure)
      else some .marketValue
    | some _ => some .marketValue
    | none => some w.undeterminedMeasure
  | .exchange => some .marketValue
  | .debtSwap => some .marketValue
  | .gift => some .marketValue
  | .other => some .marketValue
  | .deferredRent => some .expiryValue
  -- 영 제19328호 부칙 제17조: 2006. 2. 9. 이후 취득분. 제29529호(2019)는 인용 조항만 바꿨다.
  | .qualifiedDebtSwap =>
    (match w.acqDate with
     | some d => some (if d < 20060209 then .marketValue else .swappedClaimBook)
     | none => some w.undeterminedMeasure)
  -- 영 제22812호 부칙 제5조: 2011. 3. 31. 이후 기부받는 자산
  | .publicInterestDonation =>
    (match w.acqDate with
     | some d => some (if d < 20110331 then .marketValue else .donorBook)
     | none => some w.undeterminedMeasure)
  -- 법 제19193호 부칙 제7조: 2023. 1. 1. 이후 인수분. 사업연도 개시일이 아니라 취득일로 본다.
  -- 그 뒤의 금액(매입가액에서 수입배당금액을 뺀 금액)은 옮기지 않았다.
  | .foreignSubsidiaryShare =>
    (match w.acqDate with
     | some d => some (if d < 20230101 then .price else w.undeterminedMeasure)
     | none => some w.undeterminedMeasure)
  -- 영 제26068호 부칙 제6조: 시행(2015. 2. 3.) 전에 할당받은 배출권에도 적용한다.
  | .emissionPermit => some .zeroCost

/-- 무상이전 약정은 임대의 대가일 때에만 후불 임대료로 익금을 잰다. -/
def RentSettled (w : World) : Prop := w.method = .deferredRent → w.transferIsRent

/-- 처분이 쓴 측정치가 법령의 측정치와 같다. -/
def OfficeRight (w : World) : Prop :=
  RentSettled w ∧ ∃ m, w.officeBasis = some m ∧ basis w = some m

/-- 처분이 쓴 측정치가 법령의 측정치와 다르다.
현물출자로 넘긴 자산의 양도금액을 잰 처분이면 대가로 받은 주식의 취득가액 측정치와 견준다: [법리 contribution_value] 그 밖의 현물출자로
발생하는 익금인 자산의 양도금액은 특별한 사정이 없는 한 취득한 주식의 시가다(2024두56436). -/
def OfficeWrong (w : World) : Prop :=
  RentSettled w ∧ ∃ m m', w.officeBasis = some m ∧ basis w = some m' ∧ m ≠ m'

/-- 장기할부 조건이다: 2회 이상으로 나누어 내고 마지막 지급일까지 1년 이상이다(영 제68조 제3항. 국외거래에서는 소유권이전 조건부
약정에 의한 자산의 임대도 넣는다). 기간은 나누어 내기 시작한 날부터 센다. -/
def LongInstallment (w : World) : Prop :=
  ∃ n a b, w.installments = some n ∧ 2 ≤ n ∧ w.installmentsFrom = some a ∧ w.installmentsTo = some b ∧ a + 10000 ≤ b

/-- 장기할부 조건의 매입에서 현재가치할인차금을 계상하지 않았으면 이자 상당액도 취득가액이다.
[법리 installment_nominal] 매입가액은 장래에 낼 할부금을 모두 더한 것이 원칙이고, 기업회계기준에 따라 현재가치할인차금으로 계상한 때에만
그 차금을 뺀다(2006두18270, 영 제72조 제1항 제1호·제3항 제1호의 반대해석).
[법리 charter_sale] 국적취득조건부 용선계약은 실질이 선박의 매매다(82누328). -/
def InterestIncluded (w : World) : Prop :=
  (w.method = .purchase ∨ w.method = .conditionalCharter) ∧ LongInstallment w ∧ w.pvDiscountBooked = false

/-- [법리 goodwill_excess] 영업권은 영업을 넘겨받으며 초과수익력을 평가하여 대가를 준 때에 자산이 된다. -/
def GoodwillAcquired (w : World) : Prop := w.businessTransfer = true ∧ w.excessPowerEvaluated

/-- [법리 swap_not_disposal] 합병으로 보유 주식이 합병신주로 바뀐 것은 처분이 아니어서 손실이 실현되지 않는다(2008두2330). -/
def LossRealized (w : World) : Prop := w.replacedByMerger = false

/-- 법 제42조 제1항: 자산의 장부가액을 늘렸더라도 소득 계산에서는 평가 전 가액(매입가액)을 쓴다. -/
def RevaluationIgnored (w : World) : Prop := w.revalued = true → basis w = some .price

/-- 상장주식의 거래소 종가를 시가로 볼 수 있다: 정지·거래 희소가 없다. -/
def ClosingIsPresumptive (w : World) : Prop := ¬ w.tradingSuspended ∧ ¬ w.thinlyTraded

/-- 특별부가세의 취득가액에 드는 건설자금이자. [법리] 재고자산이라는 이유로 빼지 않는다. -/
def SurtaxInterestIncluded (w : World) : Prop := w.constructionInterest = true ∧ w.interestForThisAsset

/-- 시가가 불분명하고 객관적 감정가액도 없으면 보충적 평가방법을 쓸 수 있다(영 제89조 제2항 제2호). -/
def SupplementaryAllowed (w : World) : Prop := w.noReliableMarketValue

/-- 보충적 평가액(그해 개별공시지가)이 처분의 기초 가액 이상이면 그 가액 때문에 세액이 과다해지지 않는다. -/
def NotOverSupplementary (w : World) : Prop :=
  ∃ a b, w.officeUnitValue = some a ∧ w.officialUnitValue = some b ∧ a ≤ b

/-! ## 2027-01에 더한 규칙 -/

/-- 교환으로 취득한 자산의 시가를 취득일 아닌 날에 재어 그르다.
익금인 자산의 양도금액은 교환으로 취득한 자산의 '취득 당시의 시가'다(영 제72조 제1항 제5호, [법리 exchange_value] 2007두18017, 2011두29250).
[법리 exchange_control_date] 교환으로 취득하는 자산의 취득시기는 특별한 사정이 없는 한 그 자산에 대한 실질적인 처분권을 취득한 때다
(2008두5650 s12. 교환의 양도시기에 관한 95누7475를 이었다). 주식의 양도에는 주권을 교부하여야 하므로(상법 제336조 제1항)
주식은 주권을 교부받은 날(`certificateDate`)을 처분권을 얻은 날로 보고, 다른 자산에는 쓰지 않는다. '특별한 사정'은 옮기지 않았다. -/
def ExchangeDateWrong (w : World) : Prop :=
  w.method = .exchange ∧ ∃ c o, w.certificateDate = some c ∧ w.officeValueDate = some o ∧ o ≠ c

/-- 여신전문금융회사를 합병한 법인이 피합병법인이 설정하지 않은 대손충당금을 스스로 설정해 손금에 넣은 것을 실질과세나
신의칙으로 부인할 수 없다. 금전채권은 장부가액으로 승계한다(`basis`가 `predecessorBook`: 영 제72조 제1항 제3호 단서).
[법리 reserve_choice] 대손충당금은 결산조정사항이어서 설정할지는 법인의 선택이다(구 법 제34조 제1항 "손금으로 계상한 경우"). 설정을 강제한
다른 법령을 어겼거나 이월결손금 승계 제한을 피하려 했더라도 같다(2012두4111 s13-s16).
부당행위계산 부인(법 제52조)에 해당하는지는 말하지 않는다. -/
def ReserveDenialBarred (w : World) : Prop :=
  w.method = .mergedAsset ∧ w.creditFinance = true ∧ basis w = some .predecessorBook ∧
    w.reserveLeftOut = true ∧ w.acquirerReserved = true ∧ w.deniedAsAvoidance = true

def World.base : World :=
  { acqDate := none, fiscalYearStart := none, fiscalYearEnd := none, undeterminedMeasure := unknownMeasure, era := none, method := .other, officeBasis := none, qualified := false, bookAboveMarket := false,
    financialClaims := false, installments := none, installmentsFrom := none, installmentsTo := none, pvDiscountBooked := false, businessTransfer := false,
    reimbursed := false, revalued := false, builtForOtherAsset := false,
    regularRetirementPay := false, servedOnConstruction := false, accessRoadToOwnLand := false,
    roadForPublicDonation := false, bulkSplitSale := false, officeAreaApportion := false,
    agreementDate := none, certificateDate := none, replacedByMerger := false, predecessorReserved := false,
    transferDate := none, constructionInterest := false, inventory := false, officeUnitValue := none,
    officialUnitValue := none, unitValuesDiffer := False, spentToAcquire := False,
    avoidancePurposeOnly := False, thinlyTraded := False, tradingSuspended := False,
    interestForThisAsset := False, transferIsRent := False, excessPowerEvaluated := False, noReliableMarketValue := False }

/-! ## 새 규칙의 반례 시험 -/

/-- 한 번에 냈거나 1년이 안 되면 장기할부가 아니고, 현재가치할인차금을 계상했으면 이자 상당액은 취득가액이 아니다. -/
example :
    let w : World := { World.base with method := .conditionalCharter, installments := some 12, installmentsFrom := some 20000101, installmentsTo := some 20010101 }
    InterestIncluded w ∧ ¬ InterestIncluded { w with installments := some 1 } ∧
    ¬ InterestIncluded { w with installmentsTo := some 20001231 } ∧ ¬ InterestIncluded { w with pvDiscountBooked := true } := by
  simp [InterestIncluded, LongInstallment, World.base]

/-- 주권을 교부받은 날의 시가로 쟀으면 그르다고 하지 않는다. 매입에는 쓰지 않는다. -/
example (d : Date) :
    ¬ ExchangeDateWrong { World.base with method := .exchange, certificateDate := some d, officeValueDate := some d } ∧
    ¬ ExchangeDateWrong { World.base with method := .purchase, certificateDate := some 20000726, officeValueDate := some 20000725 } := by
  constructor
  · rintro ⟨_, c, o, hc, ho, hne⟩
    simp at hc ho; exact hne (ho ▸ hc)
  · rintro ⟨h, _⟩; simp at h

/-- 피합병법인이 대손충당금을 설정했거나, 시가로 승계하는 시기(1998년까지)이면 서지 않는다. -/
example :
    ¬ ReserveDenialBarred { World.base with method := .mergedAsset, creditFinance := true, financialClaims := true, era := some .r1999, acqDate := some 20030930, acquirerReserved := true, deniedAsAvoidance := true } ∧
    ¬ ReserveDenialBarred { World.base with method := .mergedAsset, creditFinance := true, financialClaims := true, era := some .old, reserveLeftOut := true, acquirerReserved := true, deniedAsAvoidance := true } := by
  constructor
  · simp [ReserveDenialBarred, World.base]
  · simp [ReserveDenialBarred, World.base, basis, DivisionWindow]

end VJK.CIT.AssetCost

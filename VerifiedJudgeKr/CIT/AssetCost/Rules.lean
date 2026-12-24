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
  /-- 임대료를 기간 만료 때 건물 소유권으로 받기로 한 후불 임대료. -/
  | deferredRent
  | gift
  | other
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
  deriving Repr, DecidableEq

structure World where
  /-- 취득일(판결이 적은 경우). -/
  acqDate : Option Date
  /-- 판결이 적용 법령으로 표기한 시기(취득일이 없을 때만 쓴다). -/
  citedEra : Option Era
  method : Method
  officeBasis : Option Measure
  /-- 적격합병·적격분할·적격현물출자 요건을 갖추었다. -/
  qualified : Bool
  /-- 영 제61조 제2항 금융기관의 금전채권 등이다. -/
  financialClaims : Bool
  -- 장기할부·영업권
  /-- 장기할부(국적취득조건부 용선 포함) 조건의 취득이다. -/
  deferredPayment : Bool
  /-- 현재가치할인차금을 계상했다. -/
  pvDiscountBooked : Bool
  businessTransfer : Bool
  -- 원가의 범위
  /-- 그 지출액을 협약에 따라 상대방이 정산해 돌려준다. -/
  reimbursed : Bool
  /-- 취득 후 회계 전입 등으로 장부에 평가차익을 얹었다. -/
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
  /-- 교환으로 받는 자산의 실질적 처분권을 얻은 날. -/
  controlDate : Option Date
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

/-- 취득일이 속하는 시기. -/
def eraOfDate (d : Date) : Era :=
  if d < 19990101 then .old else if d < 20100701 then .r1999 else .r2010

/-- 적용 시기. 취득일이 있으면 그것으로, 없으면 판결의 법령 표기로 정한다. -/
def era (w : World) : Option Era :=
  match w.acqDate with
  | some d => some (eraOfDate d)
  | none => w.citedEra

/-- 법령이 정한 취득가액의 측정치. 정할 수 없으면 `none`. 방법별 근거:
* 매입·제조: 법 제41조 제1항 제1호·제2호, 영 제72조 제1항(②) 제1호·제2호, 구 영 제37조 제1항 제1호·제2호.
* 현물출자·합병·분할 자산: 1999~2010.6. 장부에 계상한 출자가액·승계가액(시가 초과분 제외),
  2002. 1. 1.부터 금융기관 금전채권 등은 피합병법인 장부가액, 2010.7.부터 적격이면 장부가액, 아니면 시가.
* 합병·분할로 받은 주식: 종전 장부가액 + 의제배당 + 분여이익.
* 현물출자 대가 주식: 시가(2010.7.~ 적격이면 출자 자산 장부가액; 2014. 2. 21. 삭제 전).
* 교환·출자전환·증여·그 밖: 취득 당시 시가(구 영 제37조 제1항 제3호의 정상가액).
* 후불 임대료(건물): 만료 때의 시가. 현재가치 평가는 명문 규정이 있어야 한다. -/
def basis (w : World) : Option Measure :=
  match w.method with
  | .purchase => some .price
  | .selfMade => some .productionCost
  | .contributedAsset =>
    match era w with
    | some .r1999 => some .bookedContribution
    | some .r2010 => some (if w.qualified then .predecessorBook else .marketValue)
    | some .old => some .marketValue
    | none => none
  | .mergedAsset =>
    match era w with
    | some .r1999 =>
      if w.financialClaims then
        (match w.acqDate with
         | some d => if 20020101 ≤ d then some .predecessorBook else some .bookedContribution
         | none => none)
      else some .bookedContribution
    | some .r2010 => some (if w.qualified then .predecessorBook else .marketValue)
    | some .old => some .marketValue
    | none => none
  | .mergerShare =>
    match era w with
    | some .r1999 => some .priorBookPlusDividend
    | some .r2010 => some .priorBookPlusDividend
    | _ => none
  | .contributionShare =>
    match era w with
    | some .r2010 => some (if w.qualified then
        (match w.acqDate with
         | some d => if d < 20140221 then .givenBookValue else .marketValue
         | none => .marketValue) else .marketValue)
    | some _ => some .marketValue
    | none => none
  | .exchange => some .marketValue
  | .debtSwap => some .marketValue
  | .gift => some .marketValue
  | .other => some .marketValue
  | .deferredRent => some .expiryValue

/-- 처분이 쓴 측정치가 법령의 측정치와 같다. -/
def OfficeRight (w : World) : Prop := ∃ m, w.officeBasis = some m ∧ basis w = some m

/-- 처분이 쓴 측정치가 법령의 측정치와 다르다. -/
def OfficeWrong (w : World) : Prop :=
  ∃ m m', w.officeBasis = some m ∧ basis w = some m' ∧ m ≠ m'

/-- 장기할부 조건의 매입에서 현재가치할인차금을 계상하지 않았으면 이자 상당액도 취득가액이다(영 제72조 ③1의 반대해석). -/
def InterestIncluded (w : World) : Prop :=
  w.method = .purchase ∧ w.deferredPayment = true ∧ w.pvDiscountBooked = false

/-- [법리] 영업권은 영업을 넘겨받으며 초과수익력을 평가하여 대가를 준 때에 자산이 된다. -/
def GoodwillAcquired (w : World) : Prop := w.businessTransfer = true ∧ w.excessPowerEvaluated

/-- [법리] 합병으로 보유 주식이 합병신주로 바뀐 것은 처분이 아니어서 손실이 실현되지 않는다. -/
def LossRealized (w : World) : Prop := w.replacedByMerger = false

/-- 법 제42조 제1항: 자산의 장부가액을 늘려도 소득 계산에서는 평가 전 가액(매입가액)을 쓴다. -/
def RevaluationIgnored (w : World) : Prop := w.revalued = true ∧ basis w = some .price

/-- [법리] 상대방이 정산해 돌려주는 부분은 법인이 부담한 원가가 아니다. -/
def BorneCost (w : World) : Prop := w.reimbursed = false

/-- [법리] 다른 자산의 건설을 위해서만 지은 시설의 비용은 그 자산의 부대비용이다(영 제72조 제1항 제2호). -/
def PartOfMainAsset (w : World) : Prop := w.builtForOtherAsset = true

/-- [법리] 상시 퇴직급여는 근로의 대가이고, 건설 업무 복무분은 건설 원가의 노무비다(영 제72조 제1항 제2호). -/
def LaborCostOfConstruction (w : World) : Prop :=
  w.method = .selfMade ∧ w.regularRetirementPay = true ∧ w.servedOnConstruction = true

/-- [법리] 자기 토지의 이용을 위해 열어 국가 등에 귀속시키는 진입도로의 비용은 토지의 자본적 지출이다
(2006두5502). -/
def LandCapex (w : World) : Prop := w.accessRoadToOwnLand = true ∧ w.roadForPublicDonation = true

/-- [법리] 일괄취득 자산의 분할 양도분 원가는 시가에 비례해 나눈다. 단위 시가가 다른데 면적·기준시가로
일률 안분하면 잘못이다. -/
def AllocationDefective (w : World) : Prop :=
  w.bulkSplitSale = true ∧ w.unitValuesDiffer ∧ w.officeAreaApportion = true

/-- [법리] 교환으로 받는 자산의 취득시기는 실질적 처분권을 얻은 때이고, 약정 변경일이 아니다. -/
def ValuationNotAtAgreement (w : World) : Prop :=
  w.method = .exchange ∧ ∃ c a, w.controlDate = some c ∧ w.agreementDate = some a ∧ c ≠ a

/-- [법리] 자산 취득에 든 부대비용은 취득 방법을 가리지 않고 취득가액에 든다(법 제41조 제1항 제1호·제2호의 취지). -/
def IncidentalInCost (w : World) : Prop := w.spentToAcquire

/-- 승계 채권의 장부가액 승계. 대손충당금은 결산조정사항(법 제34조 제1항 "손금으로 계상한 경우")이라
피합병법인이 설정하지 않았으면 합병법인은 장부가액 그대로 받아 자기 판단으로 설정할 수 있다. -/
def SuccessorCarriesAndReserves (w : World) : Prop :=
  basis w = some .predecessorBook ∧ w.predecessorReserved = false

/-- 구 국세기본법 제14조 제3항: 단계 거래가 조세 회피의 수단일 뿐이면 직접 거래로 보아
원래 장부가액을 쓴다. -/
def ReconstitutedPriorBook (w : World) : Prop :=
  w.avoidancePurposeOnly ∧ w.officeBasis = some .priorBook

/-- 상장주식의 거래소 종가를 시가로 볼 수 있다: 정지·거래 희소가 없다. -/
def ClosingIsPresumptive (w : World) : Prop := ¬ w.tradingSuspended ∧ ¬ w.thinlyTraded

/-- 특별부가세의 취득가액에 드는 건설자금이자. [법리] 재고자산이라는 이유로 빼지 않는다. -/
def SurtaxInterestIncluded (w : World) : Prop := w.constructionInterest = true ∧ w.interestForThisAsset

/-- 시가가 불분명하고 객관적 감정가액도 없으면 보충적 평가방법을 쓸 수 있다(영 제89조 제2항 제2호). -/
def SupplementaryAllowed (w : World) : Prop := w.noReliableMarketValue

/-- 보충적 평가액(그해 개별공시지가)이 처분의 기초 가액 이상이면 그 가액 때문에 세액이 과다해지지 않는다. -/
def NotOverSupplementary (w : World) : Prop :=
  ∃ a b, w.officeUnitValue = some a ∧ w.officialUnitValue = some b ∧ a ≤ b

def World.base : World :=
  { acqDate := none, citedEra := none, method := .other, officeBasis := none, qualified := false,
    financialClaims := false, deferredPayment := false, pvDiscountBooked := false, businessTransfer := false,
    reimbursed := false, revalued := false, builtForOtherAsset := false,
    regularRetirementPay := false, servedOnConstruction := false, accessRoadToOwnLand := false,
    roadForPublicDonation := false, bulkSplitSale := false, officeAreaApportion := false,
    agreementDate := none, controlDate := none, replacedByMerger := false, predecessorReserved := false,
    transferDate := none, constructionInterest := false, inventory := false, officeUnitValue := none,
    officialUnitValue := none, unitValuesDiffer := False, spentToAcquire := False,
    avoidancePurposeOnly := False, thinlyTraded := False, tradingSuspended := False,
    interestForThisAsset := False, excessPowerEvaluated := False, noReliableMarketValue := False }

end VJK.CIT.AssetCost

import VerifiedJudgeKr.Basic

/-!
# 자본거래 등에 따른 이익의 증여 (구 상속세 및 증여세법 제38조~제45조의5): 명제 규칙

조문 원문은 싣지 않는다. 참조는 `data/statutes/상속세및증여세법/`와 `docs/gift38/rules.json`에 있다.

* 원자 사실: `World`의 값 필드. 판결문이 직접 말하는 것.
* 평가적 원시 술어: `World`의 `Prop` 필드. 판례 파일에서는 `Assessments`에만 쓴다.
* 규칙: 아래의 `def`. `[법리]`는 판례 법리이며 출처는 `rules.json`의 `doctrines`에 있다.

`Lawful w`는 "그 규정(`w.basis`)을 근거로 한 과세가 적법하다"는 뜻이다. 요건별 술어의 논리곱이고,
각 요건은 `w.basis`가 그 규정일 때에만 무엇을 요구한다. 따라서 `¬ Lawful w`는 근거 규정과 어긋나는 요건 하나를
사실로 보이면 된다. `Lawful w` 전체는 판결문이 모든 요건을 적지 않으므로 거의 증명되지 않고,
법원이 다툼 있는 요건 하나를 인정한 쟁점은 그 요건만 말하는 목표(약한 목표)를 쓴다.
-/

namespace VJK.Gift.CapitalDeal

/-- 과세관청이 근거로 삼은(또는 쟁점이 된) 규정. -/
inductive Basis
  /-- 법 제38조 합병. -/
  | merger
  /-- 법 제39조(구 제42조·영 제31조의2 포함) 증자. -/
  | capIncrease
  /-- 법 제40조 전환사채등. -/
  | convertible
  /-- 구 법 제41조 특정법인. -/
  | specificCorp
  /-- 법 제41조의3 상장, 제41조의5 합병 상장. -/
  | listing
  /-- 구 법 제42조 제1항 제1·2호 재산사용·용역. -/
  | useService
  /-- 구 법 제42조 제1항 제3호 조직변경·자본거래 등. -/
  | reorg
  /-- 구 법 제42조 제4항 재산가치 증가. -/
  | valueIncrease
  /-- 법 제45조의3 특수관계법인과의 거래. -/
  | relatedSales
  /-- 법 제45조의5 특정법인. -/
  | specificCorpDeemed
  /-- 법 제35조 저가·고가 양수도. -/
  | lowPrice
  /-- 개별 가액산정규정 없이 법 제2조 제3항(완전포괄주의)으로 과세했다. -/
  | general
  deriving Repr, DecidableEq

/-- 과세관청이 특정법인 주주의 이익을 산정한 방식(사실). -/
inductive Calc
  /-- 증여·면제 금액을 주식수(지분)로 나누어 산정했다. -/
  | amountOverShares
  /-- 거래 전후 1주당 가액을 비교해 산정했다. -/
  | beforeAfter
  deriving Repr, DecidableEq

/-- 과세관청이 증자·발행 주식의 가액을 잡은 기준 시점(사실). -/
inductive ValBase
  /-- 증자 뒤의 매매거래가액·후속 증자 인수가액을 '증자 전' 평가가액으로 썼다. -/
  | afterIncreaseTrade
  /-- 주금납입일(그 전날) 기준. -/
  | paymentDate
  /-- 이사회 결의일 기준. -/
  | resolutionDate
  deriving Repr, DecidableEq

/-- 상장 이익(법 제41조의3·제41조의5)에서 문제된 주식이 어떻게 취득되었는지(사실). -/
inductive ShareOrigin
  /-- 최대주주등으로부터 증여·유상취득한 주식에 기초해 유·무상으로 받은 신주. -/
  | newOnAcquired
  /-- 최대주주등으로부터 증여·유상취득한 주식 또는 증여받은 재산에 기초하지 않고 직접 인수한 신주. -/
  | ownFundsDirect
  /-- 법인 설립 단계에서 발기인으로 인수했다. -/
  | atIncorporation
  /-- 최대주주등의 특수관계인이 증여받은 재산으로 그 법인의 주식(유상신주 포함)을 인수·취득했다. -/
  | giftFunded
  deriving Repr, DecidableEq

/-- 최대주주등으로부터 받은 주식의 대가(사실). -/
inductive AcqFor
  /-- 증여(대가 없음). -/
  | gift
  /-- 금전 등 대금. -/
  | price
  /-- 근로 제공의 대가(경영성과 보상 등). -/
  | labor
  deriving Repr, DecidableEq

/-- 법인에서의 지위(사실). 영 제2조의2 제2항의 '사용인': 임원, 상업사용인, 그 밖에 고용계약관계에 있는 자. -/
inductive Office
  | director
  | commercialAgent
  | employee
  deriving Repr, DecidableEq

/-- 증여로 보는 이익(또는 그 바탕이 된 소득)에 대한 소득세의 상태(사실). -/
inductive IncomeTaxState
  /-- 소득세가 부과되었다. -/
  | imposed
  /-- 과세할 소득이 있는데 법률이 비과세·감면한다. -/
  | exempted
  /-- 소득금액을 계산하면 과세할 소득이 없어 과세되지 않았다. 이것이 비과세·감면이 아니라는 것은 사실이 아니라 `IncomeTaxBar`에 담은
  2015두3096의 법리다. -/
  | noIncome
  deriving Repr, DecidableEq

/-- 상장 종류를 모를 때의 값. 속이 가려져 있어 참도 거짓도 증명되지 않는다. -/
opaque unknownListing : Prop

/-- 지배주주와 그 친족이 지배하는 영리법인인지 모를 때의 값. 속이 가려져 있어 참도 거짓도 증명되지 않는다. -/
opaque unknownDominated : Prop

/-- 한 쟁점의 세계. -/
structure World where
  basis : Option Basis := none
  /-- 증여일(과세 대상 거래일). -/
  giftDate : Option Date := none
  -- 특정법인·증자의 주식가액
  /-- 거래 전 1주당 가액(원, 음수 가능) 또는 순자산가액. -/
  valueBefore : Option Int := none
  /-- 거래 후 1주당 가액 또는 순자산가액. -/
  valueAfter : Option Int := none
  /-- 과세 대상 부분은 거래 후에도 순자산가액이 0원에 미달한다. -/
  afterStillNegative : Bool := false
  gainCalc : Option Calc := none
  /-- 과세관청이 근거로 삼은 영 제31조 제6항의 개정 대통령령 번호. -/
  decree316 : Option Nat := none
  /-- 상법상 주식의 포괄적 교환으로 얻은 이익이다. -/
  comprehensiveExchange : Bool := false
  -- 재산 증여
  /-- 법인에 재산(부동산·주식)을 증여한 것이다. -/
  assetGiftToCorp : Bool := false
  /-- 법인이 그 자산수증이익을 익금에 산입해 법인세를 부담했다. -/
  corpTaxPaid : Bool := false
  -- 상장
  shareOrigin : Option ShareOrigin := none
  /-- 주식을 증여받거나 취득한 날. -/
  acquireDate : Option Date := none
  /-- 상장일(합병 상장이면 합병일). -/
  listDate : Option Date := none
  /-- 합병(상장법인과의 합병, 법 제41조의5)으로 상장했다. 직접 상장이면 `some false`. -/
  mergerListing : Option Bool := none
  /-- 상장 종류를 모르는 2003년 취득분의 3년 뒤 상장이 요건에 드는지. 정해지지 않는다. -/
  undeterminedListing : Prop := unknownListing
  -- 합병
  /-- 과세요건으로 삼은 영 제28조 제3항의 호(1: 가액 비율 30%, 2: 대주주 합병차익 3억원). -/
  mergerItem : Option Nat := none
  /-- 다투어진 합병당사법인 한 곳에 대하여 계산한 대주주 합병차익(원). -/
  mergerGain : Option Int := none
  /-- 용역·신용 제공 이익을 시가가 아니라 금전 저리대부 규정(법 제41조의4)을 유추해 산정했다. -/
  valuedByLoanAnalogy : Bool := false
  /-- 거래 전후 1주당 가액이 모두 부수다. -/
  bothNegative : Bool := false
  valBase : Option ValBase := none
  /-- 증여일 당시 이월결손금이 있다. -/
  carriedLoss : Option Bool := none
  /-- 증여일이 속하는 사업연도 전 2년 내의 사업연도부터 증여일이 속하는 사업연도까지 계속하여 결손금이 있다
  (2002년까지의 영 제31조 제1항 제1호). -/
  continuousLoss : Option Bool := none
  /-- 증여일이 속하는 사업연도에 결손금이 발생했다. -/
  yearLoss : Bool := false
  /-- 사업연도 개시일부터 증여일까지의 손금이 익금을 초과했다. -/
  lossUntilGift : Option Bool := none
  /-- 증자 관련 결의의 부존재확인판결이 확정되고 등기가 회복되었다. -/
  nonexistenceJudgment : Bool := false
  /-- 특수관계에 있는 자가 법인의 채무를 면제했거나 법인에 재산을 증여·무상대부했다. -/
  gaveToCorp : Bool := false
  /-- 주주가 아닌 자가 발행법인으로부터 신주를 직접 배정받았다(제3자 배정). -/
  thirdPartyAllot : Bool := false
  /-- 금전을 무상으로 빌려 준(빌린) 거래다. -/
  moneyLoanFree : Bool := false
  /-- 주주배정 증자에서 생긴 실권주를 제3자에게 배정했다. -/
  forfeitedToThird : Bool := false
  /-- 그 발행가액의 할인율(%). -/
  discountPct : Option Nat := none
  /-- 유가증권 발행규정이 제3자 배정에 둔 할인율 상한(%). -/
  discountLimitPct : Option Nat := none
  /-- 전환사채등을 발행법인으로부터 직접 인수·취득했다. -/
  acquiredFromIssuer : Option Bool := none
  /-- 과세 근거가 법 제40조 제1항 제1호·제2호의 (나)목이다. -/
  cbItemNa : Bool := false
  /-- 과세 근거가 법 제40조 제1항 제2호 (다)목(최대주주의 특수관계인인 비주주의 인수)을 준용한 것이다. -/
  cbItemDa : Bool := false
  -- 평가적 원시 술어
  /-- [평가] 재산가치증가사유(구 법 제42조 제4항: 개발사업의 시행, 형질변경, 공유물 분할, 사업의 인허가, 상장·합병 등
  시행령이 정하는 사유 또는 그와 유사한 것)가 있다. -/
  valueIncreaseCause : Prop := False
  /-- [평가] 제42조 제4항의 나머지 요건(대상자, 재산 취득 사유, 취득일부터 5년 이내, 기준 이상의 이익)을 갖추었다. -/
  valueIncreaseOtherReqs : Prop := False
  /-- [평가] 신주인수권 등을 판 자가 증권거래법·자본시장법의 '인수인'이다. -/
  sellerUnderwriter : Prop := False
  /-- 증여일이 속하는 사업연도까지의 결손금(원). 영 제31조 제1항 제1호·제6항에서 특정법인인지와 이익의 한도를 정하는 값이고,
  그 사업연도의 결손금은 증여재산을 익금에 넣기 전의 것이다. 결손금이 없으면 0이다. -/
  lossCap : Option Nat := none
  /-- [평가] 신주를 시가보다 낮은 가액으로 배정받았다. -/
  issuedBelowValue : Prop := False
  /-- [평가] 거래의 관행상 정당한 사유가 있다(법 제42조 제3항). -/
  justCause : Prop := False
  /-- [평가] 합리적 경제인이라면 그 조건으로 거래하지 않았을 객관적 사정이 상당한 정도로 증명되었다. -/
  objectivelyAbnormal : Prop := False
  /-- [평가] 정상적인 거래로 볼 특별한 사정이 증명되었다. -/
  specialCircumstance : Prop := False
  /-- [평가] 상대방(증여자 쪽)이 특수관계에 있다. -/
  related : Prop := False
  /-- [평가] 전환사채등을 인수·취득한 자가 발행법인 최대주주의 특수관계인이다. -/
  majorHolderRelated : Prop := False
  /-- 특수관계 법인이 특정법인에 돈을 빌려준 마지막 날. 변제기를 따로 정하지 않은 회사 사이의 대여금이다. -/
  lastLoanOn : Option Date := none
  /-- 과세한 기간의 첫날. -/
  taxedFrom : Option Date := none
  /-- [평가] 소멸시효가 중단·정지되었거나 채무자가 시효이익을 포기했다. 규칙은 이것이 없다고 정하지 않고 목표에 남긴다. -/
  limitationTolled : Prop := False
  /-- [평가] 제45조의3 제1항의 지배주주와 그 친족이 지배하는 영리법인이다(법률 제12168호부터 구 법 제41조의
  특정법인. 2014. 1. 1. 이후 증여분). 말하지 않으면 정해지지 않는다. -/
  dominatedCorp : Prop := unknownDominated
  /-- 특정법인에 이익을 준 사람(제41조의3·제41조의5이면 최대주주등)이 이익을 얻은 사람의 부모·자녀·형제다. -/
  giverKin : Bool := false
  /-- 상장되지 않은 법인이다. -/
  unlisted : Bool := false
  /-- 장외등록법인(구 영 제53조 제1항)이다. 규칙은 이것이 아니라고 정하지 않고 목표에 남긴다. -/
  otcRegistered : Option Bool := none
  /-- 이익을 얻은 주주와 그 친족이 가진 주식 수의 합계. -/
  groupShares : Option Nat := none
  /-- 그 밖의 주주(특수관계로 묶이는 무리가 있으면 그 합계) 가운데 가장 많은 주식 수. -/
  otherMaxShares : Option Nat := none
  -- 2027-01 규칙 추가
  /-- [평가] 법리가 남겨 둔 '특별한 사정'이 있다. 규칙은 이것이 없다고 정하지 않고 목표에 남긴다. -/
  exceptional : Prop := False
  /-- 신주 인수를 포기한 자가 그 신주를 발행한 법인에 출자한 비율의 하한(%). -/
  forfeiterPct : Option Nat := none
  /-- 신주를 인수한 자가 그 발행 법인에서 가진 지위. -/
  takerOffice : Option Office := none
  /-- 신주발행을 결의한 날. -/
  resolvedOn : Option Date := none
  /-- 처분에 적용한 법 제41조가 이 날(공포일)의 개정 전의 것이다. -/
  art41Before : Option Date := none
  /-- 납입일 전에, 실권주를 배정받은 자가 신주인수권증서를 교부받았다(영 제29조 제4항 괄호). -/
  certBefore : Prop := False
  /-- 처분에 적용한 영 제29조가 이 날(공포일)의 개정 전의 것이다. -/
  decree29Before : Option Date := none
  /-- 최대주주등에게서 받은 주식의 대가. -/
  acqFor : Option AcqFor := none
  -- 제45조의3 (특수관계법인과의 거래)
  /-- 수혜법인의 최대주주등 가운데 직접보유비율이 가장 높은 자가 법인이다. -/
  topDirectIsCorp : Option Bool := none
  /-- 과세받은 사람이 수혜법인에 대한 직접·간접보유비율의 합계가 가장 높은 개인이다. -/
  topTotalIsTaker : Option Bool := none
  /-- 과세받은 사람의 수혜법인에 대한 직접·간접보유비율 합계(1/100 %). -/
  holdingBp : Option Nat := none
  /-- 수혜법인의 사업연도 매출액 가운데 그 상대방인 국내 법인에 대한 매출액의 비율(1/100 %). -/
  relatedSalesBp : Option Nat := none
  /-- [평가] 매출 상대방이 영 제34조의2 제3항 단서(제23591호 판)가 특수관계법인에서 뺀 법인이다(수혜법인이 100분의 50 이상 출자한 법인과
  그 자회사, 지주회사인 수혜법인의 자·손자회사, 다른 상호출자제한기업집단의 소속 기업). 규칙은 이것이 없다고 정하지 않고 목표에 남긴다. -/
  counterpartyExcluded : Prop := False
  /-- 과세받은 사람이 매출 상대방 법인에 출자한 비율의 하한(%). -/
  takerPctInRelated : Option Nat := none
  -- 이익을 준 쪽과 받은 쪽
  /-- 이익을 준 쪽(주식을 판 자, 신주를 적게 배정받은 주식의 소유자)이 법인이다. -/
  giverIsCorp : Option Bool := none
  /-- 이익을 얻은 사람은 이익을 준 법인(제45조의3이면 특수관계법인)의 주주이거나 수혜법인의 지배주주다. -/
  takerIsHolder : Option Bool := none
  -- 구 법 제42조 제1항 제3호 전단 (주식전환등)
  /-- 전환사채등으로 주식을 전환·인수한 거래의 이익에 과세했다. -/
  cbConverted : Bool := false
  /-- [평가] 전환사채등을 취득할 때 이미 발행법인·양도인과 특수관계가 있었다. -/
  relatedAtAcquisition : Prop := False
  /-- 전환 당시의 1주당 주식가액, 1주당 전환가액, 전환으로 받은 주식 수. -/
  convMarket : Option Int := none
  convPrice : Option Int := none
  convShares : Option Nat := none
  -- 합병 주식 평가
  /-- 과세관청이 합병당사법인 주식의 순손익가치를 최근 3년간 순손익액의 가중평균액(영 제56조 제1항)으로 셌다. -/
  usedThreeYearAvg : Bool := false
  /-- 평가 대상 법인이 평가기준일 전에 한 다른 합병의 날. -/
  priorMergerOn : Option Date := none
  -- 반환 (법 제4조 제4항)
  /-- 증여받은 주식(이익)을 넘긴 날. -/
  passedOn : Option Date := none
  /-- 넘겨받은 사람이 증여자(증자 이익이면 기존 주주)다. -/
  passedToDonor : Option Bool := none
  -- 제45조의5 제2항 제2호
  /-- 특정법인에 재산을 양도한 거래를 그 규정으로 과세했다(대가가 현저히 낮은지는 말하지 않는다). -/
  saleToCorp : Bool := false
  /-- 그 대금을 청산한 날. -/
  settledOn : Option Date := none
  /-- 소득세의 상태. -/
  incomeTax : Option IncomeTaxState := none
  /-- 증여일 현재 휴업 중이거나 폐업한 법인이다. -/
  suspended : Prop := False

/-- 모든 필드가 기본값인 세계. -/
def World.base : World := {}

/-! ## 주식가액 비교 (구 영 제31조 제5항 '증가된 1주당 가액', 구 영 제29조·제31조의2) -/

/-- 부수(음수)인 가액은 0으로 본다. [법리 negative_floor] -/
def posPart (x : Int) : Int := if x < 0 then 0 else x

/-- [법리 negative_floor] 거래로 증가한 1주당 가액(구 영 제31조 제5·6항의 '증가된 주식 1주당 가액'). 거래 전의 가액이 부수이면 0에서 셈한다.
전후가 모두 부수일 때 이익이 없다는 것([법리 both_negative])은 2003두4249가 먼저 말했고, 부수에서 정수로 넘어간 때를 0에서 셈한다는 것은
2004두4727·2004두4734가 말한다. -/
def GainPerShare (w : World) (g : Int) : Prop :=
  ∃ a b, w.valueBefore = some a ∧ w.valueAfter = some b ∧ g = posPart b - posPart a

/-- 거래 전후 가액을 그대로 뺀 차액(부수의 절대치 감소분까지 포함). -/
def RawDiff (w : World) (g : Int) : Prop :=
  ∃ a b, w.valueBefore = some a ∧ w.valueAfter = some b ∧ g = b - a

/-- 부수의 절대치가 감소한 부분까지 더한 차액이 증가한 1주당 가액이 아니다. -/
def NegativePartExcluded (w : World) : Prop := ∃ g, RawDiff w g ∧ ¬ GainPerShare w g

theorem negativePartExcluded_of {w : World} {a b : Int} (ha : w.valueBefore = some a)
    (hb : w.valueAfter = some b) (hneg : a < 0) (hne : a ≠ b) : NegativePartExcluded w := by
  refine ⟨b - a, ⟨a, b, ha, hb, rfl⟩, ?_⟩
  rintro ⟨a', b', ha', hb', h⟩
  rw [ha] at ha'; rw [hb] at hb'
  cases ha'; cases hb'
  simp only [posPart, if_pos hneg] at h
  split at h <;> omega

/-! ## 요건 -/

/-- 특정법인(구 법 제41조): 이익은 거래 전후의 가액을 비교해 산정해야 하고, 증여·면제 금액을
주식수로 나누어(또는 지분비율을 곱해) 산정할 수 없다. [법리 before_after] -/
def CalcOk (w : World) : Prop := w.basis = some .specificCorp → w.gainCalc ≠ some .amountOverShares

/-- 증자(구 법 제42조·영 제31조의2, 법 제39조)와 특정법인(구 법 제41조): 거래 전후 1주당 가액이 모두 부수이거나,
과세 대상 부분에서 거래 전 순자산가액이 0 이하이고 거래 후에도 0에 미달하면 이익이 없다. 특정법인에서는 [법리 both_negative],
증자에서는 [법리 both_negative_increase]이다. 증자에 대해서는 2003. 1. 1.부터 영 제29조 제3항 단서(제17828호)가 같은 말을 적었다. -/
def GainExists (w : World) : Prop :=
  w.basis = some .capIncrease ∨ w.basis = some .specificCorp →
    w.bothNegative = false ∧ ¬ (w.afterStillNegative = true ∧ ∃ a, w.valueBefore = some a ∧ a ≤ 0)

/-- 증자: '증자 전 1주당 평가가액'은 증자 전 시점을 기준으로 평가한다(구 영 제29조 제2항 제1호 산식).
[법리 before_value] 증자 뒤의 거래가액이나 신주 가액을 쓸 수 없다(2005두2063, 2007두5110). -/
def BeforeValueOk (w : World) : Prop :=
  w.basis = some .capIncrease → w.valBase ≠ some .afterIncreaseTrade

/-- 구 법 제41조·영 제31조 제1항 제1호의 '결손금이 있는 법인'(영 제17828호, 2003. 1. 1.부터): 이월결손금이 있거나, 증여일이 속하는 사업연도의
결손금이 있다[법리 year_loss]. 이월결손금이 없으면 그 사업연도 개시일부터 증여일까지의 손금이 익금을 넘어야 한다
[법리 loss_until_gift](2014두5392가 더한 요건이다). -/
def LossCorp (w : World) : Prop :=
  w.carriedLoss = some true ∨ (w.yearLoss = true ∧ w.lossUntilGift = some true)

/-- 결손법인으로서의 과세: 이월결손금이 없는 법인은 증여일까지의 결손이 있어야 한다. [법리 loss_until_gift] -/
def LossCorpOk (w : World) : Prop :=
  w.basis = some .specificCorp → w.carriedLoss = some false → w.lossUntilGift = some false →
    w.dominatedCorp ∧ ¬ ∃ d, w.giftDate = some d ∧ d < 20140101

/-- 특정법인(결손법인) 요건. -/
-- 2002년까지는 여러 해 계속된 결손금(`continuousLoss`)을 요구했고, 2003. 1. 1. 이후 증여분은 `LossCorp`로 본다.
-- 구 법 제41조는 법률 제13557호로 삭제되었다(2016. 1. 1. 시행, 부칙 제10조: 시행 전 거래만 종전 규정).
def SpecificLossCorp (w : World) : Prop :=
  w.basis = some .specificCorp ∧
    ∃ d, w.giftDate = some d ∧ d < 20160101 ∧
      (if 20030101 ≤ d then LossCorp w ∨ (20140101 ≤ d ∧ w.dominatedCorp) else w.continuousLoss = some true)

/-- 구 법 제38조·영 제28조 제3항 제2호(영 제16660호, 2000. 1. 1. 이후 합병등기분. 그 전은 1억원): 대주주 합병차익이
기준 이상(2000년부터 3억원). 요건은 주가가 과대평가된 합병당사법인별로 판단한다. [법리 per_company] -/
def MergerThresholdOk (w : World) : Prop :=
  w.basis = some .merger → w.mergerItem = some 2 → ∀ d, w.giftDate = some d →
    ∀ g, w.mergerGain = some g → (if d < 20000101 then 100000000 else 300000000) ≤ g

/-- 구 법 제42조 제1항 제2호 후단·영 제31조의9 제2항 제1호: 무상 용역의 이익은 용역의 시가로 산정한다. 조문이
'시가와 대가의 차액', '시가 상당액 전체'라고 적으므로 금전 저리대부 규정(제41조의4)의 산식은 쓸 수 없다. [법리 service_market_value] -/
def ServiceValuationOk (w : World) : Prop :=
  w.basis = some .useService → w.valuedByLoanAnalogy = false

/-- 주식의 포괄적 교환으로 완전자회사 주주가 얻은 이익에는 법 제35조·제39조를 적용할 수 없고
제42조 제1항 제3호를 적용한다. [법리 exchange_reorg] -/
def ExchangeFormOk (w : World) : Prop :=
  w.comprehensiveExchange = true → w.basis ≠ some .capIncrease ∧ w.basis ≠ some .lowPrice

/-- 구 법 제42조 제1항 제3호 후단 '사업양수도·사업교환·조직변경 등': 법인에 대한 단순한 재산 증여는 들지 않는다.
[법리 gift_not_reorg] 부동산(2013두13266, 2013두15224)과 주식(2013두25177)을 증여한 사건에서 원심이 사정을 종합해 한 판단을 대법원이 수긍한 것이다. -/
def ReorgFormOk (w : World) : Prop :=
  w.basis = some .reorg → w.assetGiftToCorp = false

/-- 구 법 제42조 제1항 제2호의 용역 무상제공에는 금전 무상대여가 들지 않는다. [법리 loan_not_service] -/
def ServiceNotLoan (w : World) : Prop := w.basis = some .useService → w.moneyLoanFree = false

/-- [법리 discount_over_limit] 주주배정 증자의 실권주를 발행규정의 제한보다 높은 할인율로 제3자에게 배정하면,
간주모집 요건을 갖추어도 법 제39조 괄호의 '유가증권의 모집방법'이 아니다(비과세가 아니다). -/
def NotExemptOffering (w : World) : Prop :=
  w.basis = some .capIncrease ∧ w.forfeitedToThird = true ∧
    ∃ d l, w.discountPct = some d ∧ w.discountLimitPct = some l ∧ l < d

/-- 법 제41조의3 제1항·제6항, 제41조의5: 설립 단계에서 인수한 주식과, 최대주주등으로부터 받은 주식·재산에
기초하지 않고 인수한 신주는 과세대상이 아니다. 앞의 것은 [법리 listing_incorporation], 뒤의 것은 [법리 listing_unrelated_new]이다. -/
def ListingOriginOk (w : World) : Prop :=
  w.basis = some .listing → w.shareOrigin ≠ some .atIncorporation ∧ w.shareOrigin ≠ some .ownFundsDirect

/-- 법 제41조의3 제6항의 신주: 최대주주등으로부터 취득한 주식에 기초한 유·무상신주는 과세대상이고, 취득일부터
5년 이내에 상장(제41조의5는 상장법인과의 합병)되었다. 증여받은 재산으로 인수한 유상신주도 같다
(2003. 1. 1. 이후 취득분, 법률 제6780호 부칙 제6조). 제6780호 판의 제41조의5는 기간이 3년이었고(제7010호부터 5년),
2003년 취득분의 3년 제한은 합병 상장(제41조의5)에만 둔다. 직접 상장(제41조의3)은 처음부터 5년이다.
상장 종류를 모르면 2003년 취득분의 3년 뒤 상장은 어느 쪽도 증명되지 않는다. 취득한 주식에 기초한 신주가 드는 것은
[법리 new_share_included], 증여받은 재산으로 인수한 신주가 드는 것은 [법리 gift_funded_new_share]이다.
최대주주등의 자녀는 영 제31조의6 제1항·제19조 제2항 제1호의 친족이어서 특수관계에 있는 자다(`giverKin`).
이익이 기준 금액(영 제31조의6 제3항) 이상인지는 말하지 않는다. -/
def ListingNewShare (w : World) : Prop :=
  w.basis = some .listing ∧ (w.shareOrigin = some .newOnAcquired ∨ w.shareOrigin = some .giftFunded) ∧
    (w.related ∨ w.giverKin = true) ∧
    ∃ a l, w.acquireDate = some a ∧ w.listDate = some l ∧ 20030101 ≤ a ∧ a ≤ l ∧ l ≤ a + 50000 ∧
      (20040101 ≤ a ∨ l ≤ a + 30000 ∨ w.mergerListing = some false ∨ (w.mergerListing = none ∧ w.undeterminedListing))

/-- 구 법 제42조 제3항: 특수관계가 없는 자 사이에 거래의 관행상 정당한 사유가 있으면 적용하지 않는다. -/
def CauseOk (w : World) : Prop :=
  w.basis = some .reorg ∨ w.basis = some .useService → ¬ (¬ w.related ∧ w.justCause)

/-- 법 제40조 제1항 제1호·제2호 (나)목의 취득 경로: 발행법인으로부터 취득했거나 인수인으로부터 취득했다. -/
def UnderwriterRoute (w : World) : Prop := w.acquiredFromIssuer = some true ∨ w.sellerUnderwriter

/-- (나)목을 근거로 한 과세는 그 취득 경로를 요구한다. -/
def ConvertibleRouteOk (w : World) : Prop :=
  w.basis = some .convertible → w.cbItemNa = true → UnderwriterRoute w

theorem not_underwriterRoute_of {w : World} (h : w.acquiredFromIssuer = some false) (hu : ¬ w.sellerUnderwriter) :
    ¬ UnderwriterRoute w := by
  rintro (h' | h')
  · rw [h] at h'; cases h'
  · exact hu h'

/-- 특정법인 과세의 바깥(구 법 제41조 제1항, 영 제31조 제1항·제6항. 2004. 1. 1.~2013. 12. 31. 증여분): 휴업·폐업 법인이 아니고, 결손금이 없거나
결손금이 1억원에 못 미친다. 이익은 결손금을 한도로 셈하고 1억원 이상이어야 하므로, 결손금이 1억원 미만이면 지분비율과 관계없이 과세대상에
이르지 않는다. 결손금을 넘는 이익과 결손금이 없는 법인에서 얻은 이익을 과세하지 않는다는 한계는 [법리 limit_corp_gift]이고, 1억원에 못 미치는 범위도 한계 밖이라는 것은
[법리 limit_corp_threshold](2013두13266, 2013두15224. 같은 증여의 연작)이다. -/
def OutsideSpecificCorp (w : World) : Prop :=
  ¬ w.suspended ∧ (∃ l, w.lossCap = some l ∧ l < 100000000) ∧ ∃ d, w.giftDate = some d ∧ 20040101 ≤ d ∧ d < 20140101

/-- 법 제2조 제3항(완전포괄주의)만으로의 과세 한계. 개별 가액산정규정이 과세의 범위와 한계를 정한 거래에서 그 한계 밖의 이익은
제2조 제3항으로도 과세할 수 없다[법리 complete_limit]. 한계를 정한 규정으로 네 가지를 적었다: 법인세를 부담한 법인에 대한 재산 증여(구 법 제41조,
[법리 limit_corp_gift][법리 limit_corp_threshold]), 특수관계 없는 자 사이의 금전 무상대여(제41조의4, [법리 loan_limit]), 전환사채등의 제40조 제1항 제2호 (다)목
[법리 limit_cb_da]과 (나)목[법리 limit_cb_na]. 뒤의 둘은 제4조 제1항 제6호로도 과세할 수 없다[법리 limit_item6]. 판결들이 붙인
'별도의 규정이 있는 등의 특별한 사정'은 다른 과세규정이 있는 경우를 말하고, 그때는 `basis`가 그 규정이 된다. -/
def GeneralClauseOk (w : World) : Prop :=
  ¬ (w.assetGiftToCorp = true ∧ w.corpTaxPaid = true ∧ OutsideSpecificCorp w) ∧
  ¬ (w.moneyLoanFree = true ∧ ¬ w.related) ∧
  -- 2016. 1. 1. 이후(법률 제13557호) 제4조 제1항 제6호: 제40조 제1항 제2호 (다)목이 설정한 한계 밖의 전환이익
  ¬ (w.cbItemDa = true ∧ (∃ d, w.giftDate = some d ∧ 20160101 ≤ d) ∧ ¬ w.majorHolderRelated) ∧
  -- 같은 법리: (나)목은 발행법인·인수인으로부터의 인수·취득으로 한계를 설정했다
  ¬ (w.cbItemNa = true ∧ (∃ d, w.giftDate = some d ∧ 20160101 ≤ d) ∧ ¬ UnderwriterRoute w)

/-- 회사가 회사에 빌려준, 변제기를 정하지 않은 대여금 채권이 과세한 기간 전에 시효로 소멸했다: 상사시효 5년(상법 제64조)이 채권이 성립한 때부터
지났고 중단 등의 사정이 없다. -/
def ClaimExtinct (w : World) : Prop :=
  ¬ w.limitationTolled ∧ ∃ l d, w.lastLoanOn = some l ∧ w.taxedFrom = some d ∧ l + 50000 < d

/-- 금전 무상대부에 의한 특정법인 증여의제(제45조의5)는 대여금 채권의 존속을 전제로 한다. 시효가 완성된 뒤의 기간에는 과세할 수 없다.
[법리 extinct_claim] -/
def LoanClaimOk (w : World) : Prop :=
  w.basis = some .specificCorpDeemed → w.moneyLoanFree = true → ¬ ClaimExtinct w

/-- 무효인 영 제31조 제6항. 2003. 12. 30. 대통령령 제18177호 개정분은 2010. 1. 1. 개정 전의 법 아래에서도[법리 void_18177], 이익을 대통령령으로 정하게
한 그 개정 뒤의 법 아래에서도[법리 void_18177_2010] 무효다. 2014. 2. 21. 제25195호 개정분도 무효다[법리 void_25195]. -/
def VoidDecree (n : Nat) : Prop := n = 18177 ∨ n = 25195

/-- 특정법인: 무효인 시행령에 기초한 산정은 허용되지 않는다. -/
def DecreeOk (w : World) : Prop :=
  w.basis = some .specificCorp → ∀ n, w.decree316 = some n → ¬ VoidDecree n

/-- 법 제45조의5(2015. 12. 15. 신설)의 증여일 판단·특정법인 이익 계산을 정한 영 제34조의4는 2016. 2. 5. 시행되었고
(제26960호) 시행 뒤의 증여분부터 적용된다. 그 전의 증여분은 위임받은 시행령 없이 과세한 것이어서 위법하다. [법리 no_decree_no_tax] -/
def DeemedDecreeOk (w : World) : Prop :=
  w.basis = some .specificCorpDeemed → ∀ d, w.giftDate = some d → 20160205 ≤ d

/-- 구 법 제42조 제4항: 재산가치 증가 이익의 과세는 재산가치증가사유와 그 밖의 요건을 요구한다. -/
def ValueIncreaseOk (w : World) : Prop :=
  w.basis = some .valueIncrease → w.valueIncreaseCause ∧ w.valueIncreaseOtherReqs

/-- 구 법 제41조(특정법인)를 근거로 한 과세는 2015. 12. 31.까지의 증여분에만 설 수 있다.
법률 제13557호(2016. 1. 1. 시행)가 제41조를 삭제했고, 부칙 제10조는 시행 전 거래만 종전 규정에 따른다. -/
def SpecificPeriodOk (w : World) : Prop :=
  w.basis = some .specificCorp → ∀ d, w.giftDate = some d → d < 20160101

/-! ## 2027-01 규칙 추가 -/

/-- 상증세법 시행규칙 제17조의3 제1항 제3호(평가기준일 전 3년이 되는 날이 속하는 사업연도 개시일부터 평가기준일까지 합병)와
제4호(법 제38조의 이익을 셈하려고 합병당사법인의 주식을 평가). 평가기준일은 합병일(`giftDate`)이다. 제3호는 사업연도 개시일을
모르므로 3년 안의 합병만 센다. 호의 구성은 2016. 3. 21. 판(제557호)에서 확인했다. -/
def ThreeYearAvgBarred (w : World) : Prop :=
  w.basis = some .merger ∧ ∃ d, w.giftDate = some d ∧ 20150313 ≤ d ∧ d < 20200101 ∧
    ∃ m, w.priorMergerOn = some m ∧ d - 30000 ≤ m ∧ m ≤ d

/-- [법리 no_three_year_avg] 그런 사유가 있으면 특별한 사정이 없는 한 최근 3년간 순손익액의 가중평균액으로
순손익가치를 산정할 수 없다. 추정이익을 쓸 수 없다고 해도 같다(2010두26988, 2011두2736). -/
def ProfitBasisOk (w : World) : Prop :=
  ThreeYearAvgBarred w → w.usedThreeYearAvg = true → w.exceptional

/-- 신주 인수를 포기한 자의 특수관계인이 신주를 인수했다(법 제39조 제1항 제1호 (나)목의 관계 요건). 포기한 자가 발행주식총수의
100분의 30 이상을 출자한 법인의 임원·상업사용인·피고용인은 특수관계인이다(영 제2조의2 제1항 제2호·제6호, 제2항, 제3항 제1호.
2016. 2. 5. 시행 제26960호부터 이 조문 번호이고 2026년 판까지 이 부분은 같다). 조문은 포기의 동기나 자발성, 이해관계의 일치를 묻지 않는다.
신주가 시가보다 낮게 발행되었는지, 이익이 얼마인지는 말하지 않는다. -/
def ForfeiterRelated (w : World) : Prop :=
  w.basis = some .capIncrease ∧ (∃ p, w.forfeiterPct = some p ∧ 30 ≤ p) ∧ (∃ o, w.takerOffice = some o) ∧
    ∃ d, w.resolvedOn = some d ∧ 20160205 ≤ d

/-- 구 법 제41조 제1항(법률 제5193호~제6780호 전의 증여의제)과 영 제31조 제2항 제1호·제5항: 특정법인의 주주와 특수관계에 있는 자가
그 법인의 채무를 면제하는 등으로 주식 1주당 가액이 늘면(늘어난 뒤의 가액이 0보다 커야 한다) 그 이익을 증여받은 것으로 본다. 요건은 조문에 적힌 것뿐이고 증여의사나
조세회피 목적은 들어 있지 않다. 결손금·휴폐업으로 특정법인에 해당하는지, 그 주주가 지배주주등인지는 여기서 말하지 않는다. -/
def DeemedByRelief (w : World) : Prop :=
  w.basis = some .specificCorp ∧ w.gaveToCorp = true ∧ w.related ∧
    (∃ a b, w.valueBefore = some a ∧ w.valueAfter = some b ∧ a < b ∧ 0 < b) ∧
    ∃ d, w.art41Before = some d ∧ d ≤ 20021218

/-- 1998년 증여분의 채무면제에 의한 증여의제(구 법 제41조 제1항, 영 제31조. 영은 제15604호, 1997. 12. 31.~1998. 12. 31.)의 요건 전부:
상장되지 않은 법인(장외등록법인은 뺀다)이고 증여일 전 2년 내의 사업연도부터 계속 결손금이 있으며(제1항 제1호), 지배주주등의 친족이 그 법인의 채무를 면제하고(제2항 제1호·제4항,
영 제19조 제2항 제1호), 1주당 가액이 늘었다(제5항. 전후 가액의 어느 쪽 셈법으로도 0보다 큰 증가분이 있다). 지배주주등은 친족 등과 합한 주식이 가장 많은 주주와
그 특수관계자다(영 제13조 제5항 제1호). 이 판의 영에는 이익의 최저 금액이 없다. 조문은 이익을 '증여받은 것으로 본다'고 하고 증여의사나 증여세 회피 목적을
요건으로 적지 않았다. 이익의 액수는 말하지 않는다. -/
def DebtReliefTaxed (w : World) : Prop :=
  w.basis = some .specificCorp ∧ w.unlisted = true ∧ w.continuousLoss = some true ∧ w.gaveToCorp = true ∧ w.giverKin = true ∧
    (∃ g o, w.groupShares = some g ∧ w.otherMaxShares = some o ∧ o < g) ∧
    (∃ a b, w.valueBefore = some a ∧ w.valueAfter = some b ∧ a < b ∧ 0 < b) ∧
    (∃ d, w.giftDate = some d ∧ 19971231 ≤ d ∧ d < 19990101) ∧ w.otcRegistered ≠ some true

/-- 증자 이익(법 제39조)을 셈하는 기준일은 주식대금 납입일이다. 영 제29조 제4항(제17828호, 2002. 12. 30.)의 문언이고, 그 전의 증자도 같다
[법리 payment_date]. 그 전의 판결은 '특별한 사정이 없는 한', '원칙적으로'라고 했으므로 시행령이 기준일을 적기 전의 증자에는 그 사정(`exceptional`)이
없다는 것을 요구한다. 예외는 납입일 전에 실권주를 배정받은 자가 신주인수권증서를 교부받은 때뿐이고, 주주가 아닌 자에 대한 직접
배정에는 그 예외가 없다. 이사회 결의일이나 보호예수가 끝난 날은 기준일이 아니다
(보호예수되어 양도할 수 없는 주식에도 그대로 쓴다는 것은 [법리 lockup_no_matter]). 제26069호(2015. 2. 3.)부터는 상장법인이 주주에게 배정하는
증자의 기준일이 권리락일로 바뀌었으므로, 제3자 직접 배정이 아니면 그 개정 전의 영을 적용한 처분에만 쓴다. -/
def PaymentDateRight (w : World) : Prop :=
  w.basis = some .capIncrease ∧ w.valBase = some .paymentDate ∧
    ((w.thirdPartyAllot = true ∧ ((∃ d, (w.giftDate = some d ∨ w.resolvedOn = some d) ∧ 20030101 ≤ d) ∨ ¬ w.exceptional)) ∨ (¬ w.certBefore ∧ ∃ d, w.decree29Before = some d ∧ d ≤ 20150203))

/-- [법리 labor_is_paid] 법 제41조의3 제1항의 '유상으로 취득한 경우'는 대가관계에 있는 반대급부의 이행으로 주식을 취득한
경우다. 근로 제공의 대가로 받은 주식도 든다(2016두39726). -/
def PaidAcquisition (w : World) : Prop :=
  w.basis = some .listing ∧ (w.acqFor = some .price ∨ w.acqFor = some .labor)

/-- 구 영 제34조의2 제1항 제2호: 직접보유비율이 가장 높은 최대주주등이 법인이면 직접·간접보유비율을 합한 비율이 가장 높은 개인이
지배주주다. 직접 가진 주식이 있어야 한다는 말이 없다[법리 indirect_dominant]. 한계보유비율은 3%이고, 제25195호(2014. 2. 21.)부터 수혜법인이 중소·중견기업이면
10%다. 2013. 1. 1. 뒤의 증여분에는 어느 쪽인지 묻지 않도록 10%를 요구한다. 제2호 단서의 제외자가 아니라는 것은
`topTotalIsTaker`가 이미 반영한 것으로 본다. -/
def IndirectDominant (w : World) : Prop :=
  w.basis = some .relatedSales ∧ w.topDirectIsCorp = some true ∧ w.topTotalIsTaker = some true ∧
    ∃ d h, w.giftDate = some d ∧ 20120202 ≤ d ∧ d < 20150203 ∧ w.holdingBp = some h ∧
      (if d < 20130101 then 300 else 1000) < h

/-- 법 제45조의3 제1항의 과세요건 가운데 이익의 액수를 뺀 것: 지배주주, 특수관계법인(지배주주가 30% 이상 출자한 법인), 정상거래비율
30%를 넘는 매출(구 영 제34조의2 제4항). 상대방이 제3항 단서의 제외 법인이면 서지 않는다. 과세제외매출액이 도입되기 전인 2012년 증여분에만 쓴다. 조문이 든 요건은 이것뿐이고
일방적인 이익 제공이나 변칙증여의 의도는 들어 있지 않다. 세후영업이익이 있는지, 이익이 얼마인지는 말하지 않는다. -/
def RelatedSalesReqs (w : World) : Prop :=
  IndirectDominant w ∧ (∃ d, w.giftDate = some d ∧ d < 20130101) ∧
    (∃ p, w.takerPctInRelated = some p ∧ 30 ≤ p) ∧ (∃ r, w.relatedSalesBp = some r ∧ 3000 < r) ∧
    ¬ w.counterpartyExcluded

/-- [법리 corp_not_holder] [법리 corp_separate] 법인은 그 주주와 구별되는 별개의 법적 주체이므로, 이익을 얻은 사람이 이익을 준 법인의 주주여도 증여자와 수증자가
같다고 할 수 없다(자기증여가 아니다). 주식회사와 주주는 별개의 법인격이어서 동일인이 아니라는 일반 법리(2004도7027, 2011도5337)이고,
제45조의3에서는 법이 증여자를 특수관계법인으로 정한다(corp_not_holder: 2017두52795, 2020두52214, 2017두45742). 상장이익(2020두51181)과 합병이익
(2017두66244)에 쓴 것은 corp_separate이고, 대법원은 원심의 이유를 수긍하는 데 그쳤다.
시행령이 매출액에서 지분비율만큼을 빼는 계산(2013. 2. 15., 2014. 2. 21. 개정)은 따로이고 여기서 말하지 않는다. -/
def NotSelfGift (w : World) : Prop :=
  (w.basis = some .relatedSales ∨ w.giverIsCorp = some true) ∧ w.takerIsHolder = some true

/-- 구 법 제42조 제1항 제3호 전단·영 제31조의9(2004. 1. 1.~2015. 12. 31.): 전환사채등으로 주식을 전환·인수해 얻은 이익이 1억원 이상이면
과세한다. 이익은 (전환 당시 주식가액 − 전환가액) × 주식 수다. 제40조에 따른 증여(취득 때 이미 특수관계 등이 있는 경우)는 제외되고,
제3항은 특수관계인이 아닌 자 사이의 정당한 거래만 빼는데, 특수관계는 전환할 때를 기준으로 본다[법리 relation_at_conversion].
제40조의 요건은 이 조항의 요건이 아니다[법리 art42_independent]. -/
def ConversionTaxed (w : World) : Prop :=
  w.basis = some .reorg ∧ w.cbConverted = true ∧ (∃ d, w.giftDate = some d ∧ 20040101 ≤ d ∧ d < 20160101) ∧
    ¬ w.relatedAtAcquisition ∧
    (∃ m c n, w.convMarket = some m ∧ w.convPrice = some c ∧ w.convShares = some n ∧ 100000000 ≤ (m - c) * (n : Int)) ∧
    (w.related ∨ ¬ w.justCause)

/-- [법리 single_deal] 여러 단계의 거래를 하나로 보는 규정(법 제4조의2, 2013년 전 제2조 제4항)은 개별 거래가 증여세 과세대상이 아닐 때
쓴다. 전환사채등으로 주식을 전환·인수하는 거래는 제42조 제1항 제3호가 단일 거래로서 과세대상으로 정했으므로, 앞서 여러 단계를
거쳤어도 그 규정의 요건을 갖출 필요가 없다(2022두51567). -/
def NeedsStepDoctrine (w : World) : Prop :=
  ¬ (w.basis = some .reorg ∧ w.cbConverted = true ∧ ∃ d, w.giftDate = some d ∧ 20040101 ≤ d ∧ d < 20160101)

/-- 신고기한: 증여받은 날이 속하는 달의 말일부터 3개월. 달의 수만 견주어 넷째 달부터 지난 것으로 본다. -/
def monthNo (d : Date) : Nat := d / 10000 * 12 + d / 100 % 100

/-- 법 제4조 제4항 전단(2016. 1. 1.~): 금전이 아닌 증여재산을 신고기한(제68조 제1항) 안에 증여자에게 반환하면 처음부터 증여가 없던 것으로 본다.
증자 이익의 증여일은 주식대금 납입일이다(영 제29조 제1항 제2호). 반환 전에 세액 결정을 받지 않았어야 하고 당사자 사이의 합의가 있어야 하지만, 그 둘은 부정 결론에 필요 없어 적지 않았다(필요조건만). -/
def ReturnExempt (w : World) : Prop :=
  w.passedToDonor = some true ∧ ∃ d r, w.giftDate = some d ∧ w.passedOn = some r ∧ monthNo r ≤ monthNo d + 3

/-- [법리 settlement_date] 법 제45조의5 제2항 제2호(현저히 낮은 대가의 양도)에서 증여일로 보는 '거래를 한 날'은 그 재산의 대금을
청산한 날이다(2025두34823). 대가를 청산한 날을 증여일로 명시한 것은 저가양수의 제35조(영 제26조 제5항)뿐이다. 영 제34조의4에 증여일 규정이 없던 2020. 2. 11. 개정 전의 것만 말한다. -/
def DeemedSaleDate (w : World) (d : Date) : Prop :=
  w.basis = some .specificCorpDeemed ∧ w.saleToCorp = true ∧ w.settledOn = some d ∧ 20160101 ≤ d ∧ d < 20200211

/-- 구 법 제2조 제2항: 증여재산에 소득세가 부과되는 때에는 증여세를 물리지 않는다. 2004. 1. 1.(제7010호 단서)부터는 법률로 비과세·감면되는
때도 같다. [법리 no_income_no_bar] 소득금액을 계산하면 과세할 소득이 없어 과세되지 않은 것은 어느 쪽도 아니다(2015두3096). -/
def IncomeTaxBar (w : World) : Prop :=
  w.incomeTax = some .imposed ∨ (w.incomeTax = some .exempted ∧ ∃ d, w.giftDate = some d ∧ 20040101 ≤ d)

/-- 그 규정을 근거로 한 과세가 적법하다. -/
structure Lawful (w : World) : Prop where
  calcOk : CalcOk w
  gain : GainExists w
  beforeValue : BeforeValueOk w
  decree : DecreeOk w
  deemedDecree : DeemedDecreeOk w
  loanClaim : LoanClaimOk w
  lossCorp : LossCorpOk w
  exchangeForm : ExchangeFormOk w
  reorgForm : ReorgFormOk w
  cause : CauseOk w
  serviceNotLoan : ServiceNotLoan w
  route : ConvertibleRouteOk w
  generalLimit : w.basis = some .general → GeneralClauseOk w
  listingOrigin : ListingOriginOk w
  mergerThreshold : MergerThresholdOk w
  serviceValuation : ServiceValuationOk w
  valueIncrease : ValueIncreaseOk w
  specificPeriod : SpecificPeriodOk w
  profitBasis : ProfitBasisOk w

/-! ## 시험(2027-01): 요건이 빠지면 결론이 서지 않는다 -/

/-- 출자비율이 29%면 특수관계인이 아니다. -/
example : ¬ ForfeiterRelated { World.base with basis := some .capIncrease, forfeiterPct := some 29, takerOffice := some .director, resolvedOn := some 20181219 } := by
  rintro ⟨_, ⟨p, hp, h⟩, _⟩
  simp [World.base] at hp; omega
/-- 채무면제 뒤에도 1주당 가액이 부수이면 의제할 이익이 없다. -/
example (w : World) (hb : w.valueAfter = some (-100)) : ¬ DeemedByRelief w := by
  rintro ⟨_, _, _, ⟨a, b, h1, h2, _, h4⟩, _⟩
  rw [hb] at h2; cases h2
  omega
/-- 이사회 결의일을 기준으로 셈한 것은 옳지 않다. -/
example (w : World) (h : w.valBase = some .resolutionDate) : ¬ PaymentDateRight w := by
  rintro ⟨_, h', _⟩; rw [h] at h'; cases h'
/-- 제3자 직접 배정이 아니면 2015년 개정 전의 영을 적용했다는 사실이 있어야 한다. -/
example (w : World) (h : w.thirdPartyAllot = false) (h' : w.decree29Before = none) : ¬ PaymentDateRight w := by
  rintro ⟨_, _, ⟨h1, _⟩ | ⟨_, d, h2, _⟩⟩
  · rw [h] at h1; cases h1
  · rw [h'] at h2; cases h2
/-- 장외등록법인이면 이 규정의 특정법인이 아니다. -/
example (w : World) (h : w.otcRegistered = some true) : ¬ DebtReliefTaxed w := fun h' => h'.2.2.2.2.2.2.2.2 h
/-- 다른 주주가 더 많이 가지면 친족의 채무면제라도 지배주주등의 이익이 아니다. -/
example (w : World) (h1 : w.groupShares = some 100) (h2 : w.otherMaxShares = some 200) : ¬ DebtReliefTaxed w := by
  rintro ⟨_, _, _, _, _, ⟨g, o, a, b, c⟩, _⟩; rw [h1] at a; rw [h2] at b; cases a; cases b; revert c; decide
/-- 결손금이 1억원 이상이면 특정법인 과세의 바깥이라고 할 수 없다. -/
example (w : World) (h : w.lossCap = some 100000000) : ¬ OutsideSpecificCorp w := by
  rintro ⟨_, ⟨l, a, b⟩, _⟩; rw [h] at a; cases a; revert b; decide
/-- 마지막 대여일부터 5년이 지나기 전의 과세에는 시효 소멸이 없다. -/
example (w : World) (h1 : w.lastLoanOn = some 20130101) (h2 : w.taxedFrom = some 20170101) : ¬ ClaimExtinct w := by
  rintro ⟨_, l, d, a, b, c⟩; rw [h1] at a; rw [h2] at b; cases a; cases b; revert c; decide
/-- 증여로 받은 주식은 유상취득이 아니다. -/
example (w : World) (h : w.acqFor = some .gift) : ¬ PaidAcquisition w := by
  rintro ⟨_, h' | h'⟩ <;> rw [h] at h' <;> cases h'
/-- 매출 비율이 30%이면 넘지 않는다. -/
example (w : World) (h : w.relatedSalesBp = some 3000) : ¬ RelatedSalesReqs w := by
  rintro ⟨_, _, _, ⟨r, h', h2⟩, _⟩; rw [h] at h'; cases h'; omega
/-- 상대방이 시행령이 뺀 법인이면 과세요건이 서지 않는다. -/
example (w : World) (h : w.counterpartyExcluded) : ¬ RelatedSalesReqs w := fun h' => h'.2.2.2.2 h
/-- 전환이익이 1억원에 못 미치면 제42조 제1항 제3호로 과세할 수 없다. -/
example (w : World) (h1 : w.convMarket = some 1190) (h2 : w.convPrice = some 779) (h3 : w.convShares = some 200000) :
    ¬ ConversionTaxed w := by
  rintro ⟨_, _, _, _, ⟨m, c, n, a, b, d, e⟩, _⟩
  rw [h1] at a; rw [h2] at b; rw [h3] at d; cases a; cases b; cases d; omega
/-- 신고기한의 마지막 달에 증여자에게 돌려주면 반환 규정에 든다. 넷째 달이면 들지 않는다. -/
example : ReturnExempt { World.base with giftDate := some 20160729, passedOn := some 20161031, passedToDonor := some true } :=
  ⟨rfl, _, _, rfl, rfl, by decide⟩
example : ¬ ReturnExempt { World.base with giftDate := some 20160729, passedOn := some 20161101, passedToDonor := some true } := by
  rintro ⟨_, d, r, h1, h2, h3⟩; cases h1; cases h2; revert h3; decide
/-- 3년보다 앞선 합병은 가중평균액을 막지 않는다. -/
example (w : World) (h1 : w.giftDate = some 20161001) (h2 : w.priorMergerOn = some 20130901) : ¬ ThreeYearAvgBarred w := by
  rintro ⟨_, d, h, _, _, m, h', h3, _⟩; rw [h1] at h; rw [h2] at h'; cases h; cases h'; revert h3; decide

end VJK.Gift.CapitalDeal

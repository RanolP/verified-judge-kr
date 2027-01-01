import VerifiedJudgeKr.Basic

/-!
# 지급이자 손금불산입: 업무무관 자산·업무무관 가지급금 (법인세법 제27조·제28조, 구 법 제18조의3)

조문 원문은 싣지 않는다. 참조는 `data/statutes/법인세법/` 아래 index.tsv와 `docs/cit28/rules.json`,
부칙과 적용 시기는 `docs/cit28/versions.md`, 설계 판단은 `docs/cit28/rules_notes.md`.

묻는 것은 "그 자산(차입금)이 손금불산입의 대상 자산(차입금)에 해당하는가"다. 손금불산입액 계산과
차입금 과다 법인 요건(구 법 제18조의3 제2항)은 다투어진 쟁점이 아니면 목표에 넣지 않는다.

* 긍정 목표(`…Body`, `ProvisionalPayment`, `CountedShare`, `CountedBorrowing`)는 본문 요건이다.
  단서·제외사유는 "없음"을 전제로 삼을 수 없으므로 본문과 따로 두고, 법원이 배척한 제외사유는 목표에 `∧ ¬ …`로 붙인다.
* 부정 목표는 본문 요건에 취득·제외사유를 합친 술어(`LoanTarget`, `RealtyTarget`, `ShareTarget`)의 부정이다.
-/

namespace VJK.CIT.Interest

/-- YYYYMMDD에 개월 수를 더한다(일은 그대로 둔다). -/
def addMonths (d m : Nat) : Nat :=
  let t := (d / 10000) * 12 + ((d / 100) % 100 - 1) + m
  (t / 12) * 10000 + (t % 12 + 1) * 100 + d % 100

/-! ## 원자 사실의 어휘 -/

/-- 가지급금으로 문제된 자금 제공의 형태(사실). -/
inductive Pay
  /-- 금전을 대여했다. -/
  | lending
  /-- 상대방의 채무·대금을 대신 냈다(대납, 대위변제). -/
  | paidForAnother
  /-- 받을 채권(공사대금·매매대금 등)을 약정기일이 지나도록 받지 않았다. -/
  | uncollected
  /-- 상대방이 대출받는 데 담보를 제공했다(은행이 대출했는지는 `lentByBank`). -/
  | collateral
  /-- 상대방에게 자금을 예치했다. -/
  | deposit
  /-- 상대방이 발행한 사채·어음 등 증권을 샀다. -/
  | securities
  /-- 선급금 명목으로 돈을 건넸다. -/
  | prepayment
  /-- 자산(자기주식 등)의 대가로 돈을 건넸다. -/
  | price
  /-- 그 밖의 거래. -/
  | other
  deriving Repr, DecidableEq

/-- 과세관청이 부동산을 업무무관(비업무용)으로 본 근거 호(처분 사유). -/
inductive Ground
  /-- 업무에 직접 사용하지 않음(구 규칙 제18조 제3항 제1호, 영 제49조 제1항 제1호 가목). -/
  | unused
  /-- 매매용 부동산(구 규칙 제18조 제3항 제12호). -/
  | trading
  /-- 건축물 부속토지의 기준면적 초과(같은 항 제2호). -/
  | excessLand
  /-- 임야(같은 항 제4호). -/
  | forest
  /-- 휴양시설업용 토지(같은 항 제9호). -/
  | resort
  /-- 골프장용 토지(같은 항 제6호). -/
  | golf
  /-- 그 밖의 열거 유형(임대용 수입금액 미달, 임대전용, 주차장용 토지 등). 요건을 옮기지 않았다. -/
  | otherListed
  deriving Repr, DecidableEq

/-- 사용 금지·제한의 형태. -/
inductive Restriction
  /-- 법령 규정 자체에 의한 금지·제한. -/
  | statute
  /-- 행정청의 행정작용(건축허가 제한, 승인 거부 등)에 의한 현실적 금지·제한. -/
  | administrative
  deriving Repr, DecidableEq

/-- 건물을 다른 사람에게 쓰게 한 모습(사실). -/
inductive LetKind
  /-- 대가를 받고 임대했다. -/
  | paid
  /-- 법인의 업무와 관련하여 다른 사업자에게 무상으로 쓰게 했다. -/
  | freeForBusiness
  /-- 임대에 제공된 바 없다. -/
  | notProvided
  deriving Repr, DecidableEq

/-- 소유권 소송과 관련해 그 부동산에 붙은 법원의 조치(사실). -/
inductive CourtMeasure
  /-- 등기말소소송이 제기되었음을 알리는 예고등기. -/
  | noticeRegistration
  /-- 사용을 금지하는 가처분 등. -/
  | useBan
  deriving Repr, DecidableEq

/-- 임대차계약을 맺을 때 받아야 하는 관청의 동의(사실: 어느 법의 어느 동의인가). -/
inductive LeaseConsent
  /-- 구 공업단지관리법 제12조 제4항의 공업용지 임대에 대한 관리기관의 동의. -/
  | industrialPark
  deriving Repr, DecidableEq

structure World where
  /-- 문제된 사업연도(여럿이면 마지막 해). 결산일을 적은 판결이 드물어 연도로 담는다. -/
  fiscalYear : Option Nat
  /-- 문제된 (마지막) 사업연도의 종료일. 판결이 그 해를 특정해 적은 때만 둔다. -/
  fiscalEnd : Option Date
  /-- 같은 사업연도의 개시일. 판결이 적은 때만 둔다. -/
  fiscalStart : Option Date
  -- 가지급금
  pay : Pay
  nonprofit : Bool
  -- 부동산
  ground : Ground
  /-- 취득일(대금청산일 등). -/
  acquired : Option Date
  /-- 유상승계취득의 매매대금을 청산한(잔금을 모두 지급한) 날. -/
  settled : Option Date
  /-- 처분(양도·반환)일. -/
  disposed : Option Date
  /-- 업무에 사용하기 시작한 날(착공일 등). -/
  useStart : Option Date
  /-- 판결문이 그 부동산에 적용된다고 적은 유예기간(개월). -/
  graceMonths : Option Nat
  /-- 토지 면적(㎡, 소수점 아래 버림)과 기준면적. -/
  area : Option Nat
  baseArea : Option Nat
  /-- 당해·직전 2개 사업연도의 부동산매출액(건물 분양매출 포함 여부와 관계없이 판결이 적은 값)과 총수입금액. -/
  landSales3y : Option Nat
  buildingSales3y : Option Nat
  totalRevenue3y : Option Nat
  restriction : Option Restriction
  /-- 제한이 시작된 날. 취득 전부터 이어져 온 제한이면 처음 시작된 날이다(뒤에 강화된 날이 아니다). -/
  restrictedFrom : Option Date
  restrictedUntil : Option Date
  /-- 건축물의 신축공사에 착공한 날(업무용인지는 `constructionForBusiness`). -/
  constructionStart : Option Date
  /-- 착공한 공사를 중단 없이 계속했다. -/
  constructionContinued : Bool
  /-- 사업의 인가 등에 관한 법령에 그 사업에 필요한 최소 면적 규정이 없다. -/
  noMinimumAreaRule : Bool
  /-- 법인이 그 법인에 재직 중인 주주에게 주거로 쓰게 한 주택(사택)이다. -/
  officerHousing : Bool
  /-- 보험사업자가 보험업법령의 한도(총자산의 15%) 안에서 재산운용으로 보유한 부동산이다. -/
  insurerHolding : Bool
  /-- 지상 건축물을 멸실·철거한 날. -/
  demolishedOn : Option Date
  /-- [평가] 취득할 때 이미 철거를 예정했다(새 건물을 짓거나 토지만 쓰려고 건물 있는 토지를 취득했다). -/
  demolitionForeseen : Prop
  /-- 철거 제외 기간이 사업연도의 일부에만 겹치거나 토지 종류·자진철거 여부·부칙 경과조치에 달린 구간에서, 그것까지 보면 그
  사업연도에 제외된다. 제외의 결론 자체이므로
  전제로 받지 않는다. -/
  demolitionPeriodMet : Prop
  -- 주식
  /-- 주식의 세무상 장부가액. -/
  bookValue : Option Int
  /-- 이익잉여금(이익준비금 포함)의 자본전입으로 받은 무상주다(사실). 장부가액이 생기는지는 `CountedShare`가 정한다. -/
  taxedBonusShare : Bool
  /-- 주식을 무상으로(대가 지급 없이) 취득했다. -/
  freeShare : Bool
  -- 차입금
  /-- 특정 금융기관 등 특정인으로부터 차용하거나 특정인에게 사모 발행해 조달했다. -/
  fromSpecificLender : Bool
  -- 평가적 원시 술어
  /-- [평가] 상대방이 특수관계 있는 자다. -/
  related : Prop
  /-- [평가] 그 자금 제공이 실질적으로 자금의 대여(또는 대여금에 준하는 것)다. -/
  loanSubstance : Prop
  /-- [평가] 그 자금 제공이 법인의 업무(목적사업·영업)와 관련 있다. -/
  businessRelated : Prop
  /-- [평가] 채권 회수를 늦춘 데 정당한 사유가 있다. -/
  delayJustified : Prop
  /-- [평가] 회수를 늦췄다는 그 채권을 법인이 보유하고 있다고 볼 수 없다. -/
  claimAbsent : Prop
  /-- [평가] 비영리법인의 고유목적사업(수익사업 아님)을 위한 것이다. -/
  ownPurpose : Prop
  /-- [평가] 법인이 그 부동산을 업무에 직접 사용했다. -/
  directlyUsed : Prop
  /-- [평가] 유예기간 안에 업무에 직접 사용하지 않은 채 유예기간이 지났다. -/
  gracePassed : Prop
  /-- [평가] 업무에 사용하지 못한 데 정당한 사유가 있다. -/
  justified : Prop
  /-- [평가] 법인이 소유권을 유효하게 취득했다(취득 원인이 무효가 아니다). -/
  titleValid : Prop
  /-- [평가] 그 자산에 대응하는 업종(임업·휴양시설업 등)이 법인의 주업이다. -/
  mainLine : Prop
  /-- [평가] 골프장용 부동산의 연간 수입금액이 부동산가액의 7% 이상이다(대중(1993년 전 문언은 일반)·간이골프장은 4%, 1995. 11. 28. 총리령 제527호부터 3%). -/
  revenueMet : Prop
  /-- [평가] 사업의 인가 등에 관한 법령에 따라 의무적으로 보유해야 하는 면적(의 1.1배, 1995. 3. 30.부터 1.5배) 안의 부동산이다. -/
  mandatoryHolding : Prop
  /-- 요건을 옮기지 않은 열거 호(`Ground.otherListed`)의 요건을 갖춘다. 그 호의 결론 자체이므로 전제로 받지 않는다. 호마다
  요건이 달라(예: 구 규칙 제18조 제21항 제8호 임대전용은 직접 사용이 연면적의 10% 미만) 참·거짓 어느 쪽으로도 정하지 않는다. -/
  otherListedMet : Prop
  /-- 판결문이 "구 법인세법(… 법률 제n호로 … 개정되기 전의 것)"이라고 적은 n. 표기가 없으면 `none`. -/
  lawBefore : Option Nat
  /-- [평가] 열거 호(구 규칙 제18조 제3항 제2·4·6·9호)나 그 뒤를 이은 규정이 그 사업연도에 적용된다.
  사업연도로 정해지지 않을 때만 쓴다. -/
  listedRuleApplies : Prop
  /-- [평가] 다른 법인 주식의 지급이자 손금불산입(구 법 제18조의3, 조세특례제한법 제135조)이 그 사업연도에 적용된다.
  사업연도로 정해지지 않을 때만 쓴다. -/
  shareRuleApplies : Prop
  /-- [평가] 의무보유 최소면적의 제외(구 규칙 제18조 제4항 제14호, 1997. 12. 31. 개정부터 제5항 제14호)가 그 사업연도에 적용된다. 사업연도를 모를 때만 쓴다. -/
  mandatoryRuleApplies : Prop
  /-- [평가] 사용 금지·제한이 취득 당시의 사용 목적을 실제로 막았다. -/
  blocksPurpose : Prop
  /-- [평가] 법인이 그 주식을 (명의와 관계없이) 실질적으로 취득·보유한다. -/
  beneficialOwner : Prop
  /-- [평가] 시행령이 손금불산입 대상에서 빼는 주식이다. -/
  excludedShare : Prop
  /-- [평가] 불특정 다수인으로부터 채무를 부담해 조달한 자금(수신자금)이다. -/
  publicFunds : Prop
  -- 2027-01 규칙 추가로 넣은 원자 사실. 판결문이 말하지 않으면 `none`·`false`다.
  /-- 행정관청이 허가·지정 등을 하면서 확보(매수)할 것을 조건으로 정한 토지다. -/
  permitConditionLand : Bool := false
  /-- 자동차정류장 면허·인가에서 정한 정류장 면적에 그 토지가 들어 있다. -/
  inTerminalArea : Option Bool := none
  /-- 면허(인가)를 받은 자가 계속하여 정류장으로 쓰는 토지다. -/
  terminalInUse : Bool := false
  /-- 임대에 쓰이는 토지다. -/
  landLeased : Bool := false
  /-- 그 토지 위에 건축물이 있다. -/
  buildingOnLand : Option Bool := none
  /-- 건축물의 소유자가 토지 소유 법인이 아니다. -/
  buildingOwnerDiffers : Bool := false
  /-- 여러 동의 건물이 서로 연접해 있다 / 같은 경계 안에 있다 / 통합하여 사용·관리된다. -/
  buildingsAdjacent : Option Bool := none
  sameBoundary : Option Bool := none
  integratedUse : Option Bool := none
  /-- 차입금이 자기자본의 2배를 초과한다. -/
  debtOverTwiceEquity : Option Bool := none
  letKind : Option LetKind := none
  /-- 법인이 직접 사용한 면적과 연면적(㎡). -/
  directUseArea : Option Nat := none
  totalFloorArea : Option Nat := none
  /-- 차입금 과다법인의 부동산(구 법 제18조의3 제2항 제3호)으로 정한 용도에 들게 된 날. -/
  listedSince : Option Date := none
  /-- 부동산매매업을 주업으로 하는 법인이다(다툼 없는 사실로 적은 때만 쓴다). -/
  realtyDealer : Bool := false
  /-- 매매용부동산이다. -/
  tradingProperty : Bool := false
  /-- 임대용 부동산의 1년간 수입금액이 부동산가액의 규칙이 정한 비율에 미달한다. -/
  rentBelowRatio : Option Bool := none
  /-- 소득세법시행령의 고급주택이 아닌 주택과 그 부속토지다. -/
  ordinaryHousing : Bool := false
  leaseConsent : Option LeaseConsent := none
  /-- 관청이 받아들이지 않은 임대가격(보증금)과, 낮추어 다시 신청해 동의받은 임대가격. -/
  leasePriceRefused : Option Won := none
  leasePriceApproved : Option Won := none
  /-- 1990. 4. 4. 당시 골프장업의 자산·부채·손익을 다른 사업과 별개의 회계로 구분했다. -/
  golfAssetsSeparate : Option Bool := none
  golfDebtsSeparate : Option Bool := none
  golfProfitSeparate : Option Bool := none
  /-- 문제된 사업연도에 그 부동산에 대응하는 사업의 수입금액이 법인의 다른 사업의 수입금액보다 적었다. -/
  bizRevenueSmaller : Option Bool := none
  /-- 소유권에 관한 소송이 계속 중이다(이었다). -/
  ownershipSuit : Bool := false
  courtMeasure : Option CourtMeasure := none
  /-- 자산재평가법에 의한 재평가적립금의 자본전입으로 받은 무상주다. -/
  revaluationBonusShare : Bool := false
  /-- 그 주식을 가진 법인이 자산재평가법에 의하여 그 주식을 재평가한 가액. -/
  shareRevaluedTo : Option Won := none
  -- 2027-01 강도 점검으로 넣은 원자 사실. 판결문이 말하지 않으면 `none`·`false`다.
  /-- 가지급금: 은행이 그 담보로 상대방에게 스스로 대출했다. -/
  lentByBank : Bool := false
  /-- 소유권이전등기를 마치고 사용승낙이나 인도를 받아 부동산을 쓸 수 있었다. -/
  couldUse : Bool := false
  /-- 건물을 새로 지어 쓰거나 팔려고 취득한 토지다. -/
  boughtToBuild : Bool := false
  /-- 취득한 뒤 그 신축공사에 착공했는가(적힌 사실). -/
  buildingStarted : Option Bool := none
  /-- 취득 목적으로 적은 그 건물의 허가·승인 신청이 `restriction`의 제한 때문에 거부되었는가(적힌 사실). -/
  plannedBuildRefused : Option Bool := none
  /-- `restriction`과 따로, 취득할 때 이미 걸려 있던 앞선 제한이 풀린 날. -/
  priorRestrictionUntil : Option Date := none
  /-- 그 토지에 새로 지을 건물의 설계를 맡긴 날. -/
  newDesignOrdered : Option Date := none
  /-- 그날에도 법인이 부동산을 가지고 있었음이 적힌 날. -/
  heldOn : Option Date := none
  /-- 대금청산일이 아닌 때를 취득일로 볼 특별한 사정이 있다고 판결이 인정한 경우의 그 취득일. -/
  specialAcquisition : Option Date := none
  /-- 잔금을 청산할 때 토지거래허가를 아직 받지 못했다. -/
  permitPending : Bool := false
  /-- 잔금을 청산하면서 부동산을 인도받았다. -/
  handedOver : Bool := false
  /-- 주택신축판매업을 하는 법인이 주택을 지어 팔려고 취득한 토지다. -/
  homeBuilder : Bool := false
  /-- 법인이 그 주식을 취득해 가지고 있다. 명의신탁이나 실질 귀속이 다투어지면 쓰지 않고 `beneficialOwner`를 쓴다. -/
  sharesHeld : Bool := false
  /-- 판결문이 "구 법인세법시행령(… 대통령령 제n호로 … 개정되기 전의 것)"이라고 적은 n. -/
  decreeBefore : Option Nat := none
  /-- 착공한 건물을 법인 자신의 업무(사옥 등)에 쓰기로 정해 두었다. -/
  constructionForBusiness : Bool := false
  /-- 물적분할로 분할신설법인에 부동산을 이전한 날. -/
  splitOffOn : Option Date := none
  /-- 임대업이 법인의 주업인가(제10항 제3호: 수입금액이 큰 사업). -/
  leaseMain : Option Bool := none

/-! ## 가지급금: 법 제28조 제1항 제4호 나목·영 제53조 제1항; 구 법 제18조의3 제1항 제3호(1994~1998)·
구 영 제43조의2 제2항 제2호("명칭여하에 불구하고 당해 법인의 업무와 관련이 없는 자금의 대여액") -/

/-- 자금의 대여(또는 대여금에 준하는 것)다.
[법리] 구상금 채권처럼 성질상 대여금에 준하는 것도 포함한다(2002두4068, 2002두11479).
[법리] 정당한 사유 없이 회수를 늦춘 채권은 가지급한 것과 같다(2003두7651).
[법리] 대가 지급·증권 매입·예치·선급은 실질이 자금의 대여일 때에만 해당한다(2010두19294, 2013두20127).
[법리 collateral] 예금을 담보로 제공했어도 대출은 은행과 상대방 사이의 별개 법률행위이므로, 은행이 대출한 이상 담보 제공은 대여도
그에 준하는 것도 아니다(2006두19037, 2006두11224). 은행이 대출한 사실이 없으면 실질로 본다. -/
def LendingLike (w : World) : Prop :=
  match w.pay with
  | .lending => True
  | .paidForAnother => True
  | .uncollected => ¬ w.delayJustified
  | .collateral => ¬ (w.lentByBank = true) ∧ w.loanSubstance
  | .price | .deposit | .securities | .prepayment | .other => w.loanSubstance

/-- 업무무관 가지급금(본문): 특수관계자에게 업무와 관련 없이 지급한 가지급금. -/
def ProvisionalPayment (w : World) : Prop :=
  w.related ∧ LendingLike w ∧ ¬ w.businessRelated

/-- [법리 nonprofit] 비영리법인의 고유목적사업을 위한 대여에는 적용하지 않는다(2013두12645). -/
def NonprofitExempt (w : World) : Prop := w.nonprofit = true ∧ w.ownPurpose

/-- [법리] 회수 지연을 가지급금으로 보려면 채권을 보유하고 있어야 한다(2017두36045). -/
def NoClaim (w : World) : Prop := w.pay = .uncollected ∧ w.claimAbsent

/-- 손금불산입 대상 가지급금. -/
def LoanTarget (w : World) : Prop := ProvisionalPayment w ∧ ¬ NonprofitExempt w ∧ ¬ NoClaim w

/-! ## 부동산: 법 제27조 제1호·영 제49조 제1항 제1호·규칙 제26조; 구 법 제18조의3·구 규칙 제18조 -/

/-- 구법(1998 사업연도까지)이 적용됨이 분명하다. 영 제15970호 부칙 제2조: 1999. 1. 1. 이후 최초로 개시하는 사업연도부터
새 규정이다. 판결문이 구법(법률 제5581호 전부개정 전)을 적용한다고 적었으면 사업연도를 몰라도 구법이다. -/
def OldRules (w : World) : Prop :=
  (∃ y, w.fiscalYear = some y ∧ y ≤ 1998) ∨ (∃ n, w.lawBefore = some n ∧ n ≤ 5581)

/-- 사실만으로는 정해지지 않는 구간: 사업연도를 모르거나, 후속 규정(`last` 사업연도까지)이 다른 요건으로 이어받았다. -/
def EraOpen (w : World) (last : Nat) : Prop :=
  (¬ ∃ n, w.lawBefore = some n ∧ n ≤ 5581) ∧ (w.fiscalYear = none ∨ ∃ y, w.fiscalYear = some y ∧ 1999 ≤ y ∧ y ≤ last)


/-- 유예기간 기산에 쓰는 취득일: 판결이 취득일로 적은 날이거나 대금청산일.
[법리 settlement_acquisition] 유상승계취득의 취득시기는 원칙적으로 대금을 청산한 날이다(98두1482, 99두4310). 판결이 다른 때를
취득일로 볼 특별한 사정을 인정했으면(`specialAcquisition`) 대금청산일을 쓰지 않는다. 특별부가세의 취득시기 규정은 쓰지 않는다(94누3889).
[법리 permit_pending] 토지거래허가를 받기 전이면 잔금을 청산하고 인도받아 업무에 사실상 쓸 수 있게 된 때가 취득시점이다(97누7219). -/
def AcquiredOn (w : World) (d : Date) : Prop :=
  w.acquired = some d ∨
  (w.settled = some d ∧ (∀ x, w.specialAcquisition = some x → x = d) ∧ (w.permitPending = true → w.handedOver = true))

/-- 유예기간이 지나도록 업무에 쓰지 않았다. 법원의 판단이 있거나, 취득일·유예기간·사업연도로 계산된다.
문제된 해가 시작하기 전에 유예기간이 끝났으면 지난 것이 분명하다. 그 해 안에 끝났으면, 끝난 날보다 뒤에도 그 부동산을 가지고
있었음이 적혀 있어야 한다(유예기간 안에 처분했으면 처분할 때를 기준으로 본다. 2000두4989 s18). 유예기간이 지나면 취득한 날부터
비업무용으로 본다(구 규칙 제18조 제7항, 규칙 제26조 제9항 제1호 단서). -/
def GraceOver (w : World) : Prop :=
  w.gracePassed ∨
  (∃ a m y, AcquiredOn w a ∧ w.graceMonths = some m ∧ w.fiscalYear = some y ∧ addMonths a m < y * 10000 + 101) ∨
  ∃ a m y h, AcquiredOn w a ∧ w.graceMonths = some m ∧ w.fiscalYear = some y ∧ (w.heldOn = some h ∨ w.disposed = some h) ∧
    addMonths a m < y * 10000 + 1231 ∧ addMonths a m < h

/-- 업무에 직접 사용하지 않았다. 법원의 판단이 있거나, 신축하려고 취득한 토지에 착공하지 않은 때.
[법리 unbuilt_land] 건물을 짓는 행위 자체는 업무의 준비일 뿐 업무에 직접 사용하는 것이 아니고(96누3906 s20), 업무용 건설에 착공한 때부터
직접 사용한 것으로 볼 뿐이다(구 규칙 제18조 제6항, 규칙 제26조 제3항 제1호). 그러니 착공도 하지 않은 신축용 토지는 직접 사용한 것이 아니다. -/
def NotUsed (w : World) : Prop :=
  ¬ w.directlyUsed ∨ (w.boughtToBuild = true ∧ w.buildingStarted = some false)

/-- 부동산매매업이 주업이다: 3개 사업연도 부동산매출액이 총수입금액의 50% 초과(구 규칙 제18조 제10항 제1호).
[법리] 부동산매출액에는 신축 주택 등 건물의 분양매출액도 들어간다(2000두4873). 적히지 않은 매출은 0 이상으로만 본다. -/
def MainDealer (w : World) : Prop :=
  ∃ t, w.totalRevenue3y = some t ∧ t < 2 * (w.landSales3y.getD 0 + w.buildingSales3y.getD 0)

/-- 부동산매매업 주업 법인의 매매용 부동산이 유예기간 안에 있다. `y`는 사업연도, `a`는 취득일.
* 1998 사업연도까지(구 규칙 제18조 제3·4항 제12호 가목): 2년. 3년·5년으로 늘린 것은 나목·라목뿐이다.
* 1999 사업연도(규칙 제26조, 재정경제부령 제86호 부칙 제2조): 3년. 부칙 제15조①로 그 사업연도 개시일 현재 2년이 지난 것은 종전대로다.
* 2000 사업연도부터(제173호): 5년. 부칙 ③으로 그 사업연도 개시일 현재 3년이 지난 것은 종전대로다. -/
def WithinTradingGrace (a : Date) (y : Nat) : Prop :=
  (y ≤ 1998 ∧ y * 10000 + 1231 ≤ addMonths a 24) ∨
  (y = 1999 ∧ 19990101 ≤ addMonths a 24 ∧ y * 10000 + 1231 ≤ addMonths a 36) ∨
  (2000 ≤ y ∧ 20000101 ≤ addMonths a 36 ∧ y * 10000 + 1231 ≤ addMonths a 60)

/-- 주택신축판매업 법인의 주택신축용 토지인데 취득 후 2년 안에 착공하지 않았고 그 2년이 문제된 해 안에 지났다(구 규칙 제18조 제3항
제12호 단서의 괄호: "토지를 취득한후 2년이내에 착공한 것으로서 공사진행중에 있는 것"만 제외한다. 1990. 4. 4. 재무부령 제1818호부터
1993 사업연도까지의 문언. 1994 사업연도부터는 정당한 사유가 들어와 담지 않았다). -/
def HomeSiteIdle (w : World) : Prop :=
  w.buildingStarted = some false ∧
  ∃ a y, AcquiredOn w a ∧ w.fiscalYear = some y ∧ 1990 ≤ y ∧ y ≤ 1993 ∧ addMonths a 24 < y * 10000 + 1231

/-- 매매용 부동산의 제외를 받지 못한다. 주택신축판매업의 주택신축용 토지는 `HomeSiteIdle`로 정한다. 그 밖에는 주업 법인이 아니거나,
취득일·사업연도로 보아 유예기간이 지났다. 날짜를 모르면 법원의 판단(`gracePassed`)이 있어야 하고, 지나지 않았다는 쪽도 그 부정이 있어야 선다. -/
def TradingGraceOver (w : World) : Prop :=
  (w.homeBuilder = true ∧ HomeSiteIdle w) ∨
  (w.homeBuilder = false ∧
    (¬ MainDealer w ∨
     (∃ a y, AcquiredOn w a ∧ w.fiscalYear = some y ∧ ¬ WithinTradingGrace a y) ∨
     ((¬ ∃ a y, AcquiredOn w a ∧ w.fiscalYear = some y) ∧ w.gracePassed)))

/-- 업무용 건설에 착공한 토지는 업무에 직접 사용한 것으로 본다(구 규칙 제18조. 1990. 4. 4. 재무부령 제1818호에서는 제5항,
1990. 10. 22.부터 제6항. 제1818호 부칙 제2조: 시행 후 최초 종료 사업연도부터). "업무용으로 사용하기 위하여" 착공했어야 하므로 지을 건물을
업무에 쓰기로 정해 둔 사실이 있어야 한다. 정당한 사유 없이 중단한 기간은 빠지므로 중단 없이 계속한 때만 인정한다. 그 해가 시작하기 전의 착공만 본다. -/
def ConstructionAsUse (w : World) : Prop :=
  w.constructionForBusiness = true ∧ w.constructionContinued = true ∧ ∃ s y, w.constructionStart = some s ∧ w.fiscalYear = some y ∧ 1990 ≤ y ∧ s < y * 10000 + 101

/-- 용도·종류로 열거한 호(기준면적 초과, 임야, 휴양시설, 골프장). 새 영 제49조·규칙 제26조에는 없다. 1999 사업연도는
조세특례제한법 제135조 제1항 제2호(차입금 과다법인의 임야·농경지 등 지급이자)가 1999. 12. 31. 이전 개시분까지 있었고,
그 요건은 담지 않았으므로 정하지 않는다. -/
def ListedRule (w : World) (cond : Prop) : Prop :=
  (OldRules w ∧ cond) ∨ (EraOpen w 1999 ∧ w.listedRuleApplies ∧ (w.fiscalYear = none → cond))

/-- 처분 사유가 된 호의 본문 요건(구 규칙 제18조 제3항, 1999 사업연도부터 영 제49조 제1항 제1호 가목). 구 규칙 제18조 제3항 제2호 이하는 업무에 직접 사용해도 해당한다
(휴양시설업용 토지·임야는 그 업종이 주업이 아니면 해당). -/
def RealtyBody (w : World) : Prop :=
  match w.ground with
  | .unused => NotUsed w ∧ GraceOver w
  | .trading => TradingGraceOver w
  | .excessLand => ListedRule w (∃ a b, w.area = some a ∧ w.baseArea = some b ∧ b < a)
  | .forest | .resort => ListedRule w (¬ w.mainLine)
  | .golf => ListedRule w (¬ (w.mainLine ∧ w.revenueMet))
  | .otherListed => w.otherListedMet

/-- 사용 금지·제한이 취득 당시의 사용 목적을 실제로 막았다. 법원의 판단이 있거나, 신축하려고 취득한 토지에 바로 그 건물을 지으려는
신청이 제한 때문에 거부되었다. -/
def PurposeBlocked (w : World) : Prop :=
  w.blocksPurpose ∨ (w.boughtToBuild = true ∧ w.plannedBuildRefused = some true)

/-- 사용 금지·제한(구 규칙 제18조 제4항 제1호, 규칙 제26조 제5항 제2호 가목)이 문제된 사업연도에 미친다.
취득 후에 생긴 것이어야 한다. 1990. 4. 4.(재무부령 제1818호) 전에는 제한 기간과 해제 후 2년, 그 뒤 1995. 3. 30.(총리령
제492호) 전에는 제한된 날부터 3년, 그 뒤에는 제한 기간에 한한다.
사업연도는 연도만 알므로, 그 해의 마지막 날까지 기간 안인 경우에만 인정한다. 해제 후 2년·제한일부터 3년은 초일을 빼고
말일이 끝나야 만료하므로(국세기본법 제4조, 민법 제157·159조) 응당일도 기간 안이다.
[법리 admin_restriction] 행정청이 허가를 해 주지 않아 현실적으로 사용이 금지·제한된 경우도 포함한다(94누2503, 95누1026).
[법리 already_restricted] 취득 전에 이미 제한되어 있었으면 뒤에 강화되어도 여기에 들지 않는다(97누12068 s9, 94누4172). [법리 restriction_after_release] 취득할 때 걸려 있던 앞선
제한이 풀린 뒤에 새로 생긴 제한은(99두4310뿐이다) 조문의 "취득후 … 제한된" 것에 든다.
[법리 purpose_restriction] 사용이 금지·제한되었는지는 취득할 당시의 구체적인 목적에 비추어 정한다(94누4172, 97누12068, 2013두12324). -/
def Restricted (w : World) : Prop :=
  w.restriction.isSome = true ∧ PurposeBlocked w ∧
  ∃ a f y, w.acquired = some a ∧ w.restrictedFrom = some f ∧ w.fiscalYear = some y ∧ a ≤ f ∧
    (∀ p, w.priorRestrictionUntil = some p → p < f) ∧
    f ≤ y * 10000 + 1231 ∧
    ((y < 1990 ∧ ∀ u, w.restrictedUntil = some u → y * 10000 + 1231 ≤ u + 20000) ∨
     (1990 ≤ y ∧ y < 1995 ∧ y * 10000 + 1231 ≤ f + 30000) ∨
     (1995 ≤ y ∧ ∀ u, w.restrictedUntil = some u → y * 10000 + 1231 ≤ u))

/-- 등기를 마치고 쓸 수 있었던 부동산을 뒤에 매매계약을 합의해제하여 돌려주었다(`disposed`가 돌려준 날).
[법리 rescinded_holding] 실질적으로 사용·수익할 수 있었던 이상, 합의해제로 반환했더라도 취득한 날부터 반환할 때까지는 취득·보유한
부동산이다(2000두4989 s9·s10). 반환한 날까지의 사업연도에만 쓴다. -/
def HeldUntilReturn (w : World) : Prop :=
  w.couldUse = true ∧ ∃ a d, w.acquired = some a ∧ w.disposed = some d ∧ a < d

/-- 보유 자산이다. [법리 invalid_title] 유효하게 소유권을 취득하지 못한 부동산은 등기가 있어도 보유 자산이 아니다(99두8107). -/
def Held (w : World) : Prop := w.titleValid ∨ HeldUntilReturn w

/-- 문제된 사업연도가 모두 끝난 뒤에야 취득했다. 대금청산일로 정할 때는 다른 때를 취득일로 볼 특별한 사정이 인정되지 않았어야 한다.
[법리 settlement_acquisition] 취득시기는 원칙적으로 대금을 청산한 날이고 사용을 승낙받은 날이 아니다(98두1482, 99두4310). -/
def NotYetAcquired (w : World) : Prop :=
  ∃ a, (w.acquired = some a ∨ (w.settled = some a ∧ w.specialAcquisition = none)) ∧
    ((∃ e, w.fiscalEnd = some e ∧ e < a) ∨ ∃ y, w.fiscalYear = some y ∧ (y + 1) * 10000 + 1231 < a)

/-- '정당한 사유'는 미사용 부동산(제3항 제1호)에만 제외사유가 된다(1994. 3. 12. 재무부령 제1968호부터).
[법리 enumerated_exceptions] 구 규칙 제18조 제3항은 비업무용 부동산을, 제4항은 그 예외를 열거하므로, 정당한 사유는 규정이 없는 한
일반적 예외사유가 아니다(93누13469, 97누2641). -/
def JustifiedExcuse (w : World) : Prop :=
  w.ground = .unused ∧ w.justified ∧ ∃ y, w.fiscalYear = some y ∧ 1994 ≤ y

/-- 법령에 따라 의무적으로 보유하는 최소 면적 안의 부동산(구 규칙 제18조 제4항 제14호, 1997. 12. 31. 개정부터 제5항 제14호). 1999 사업연도부터의 규칙
제26조 제5항에는 이 제외가 없다(정당한 사유는 `JustifiedExcuse`가 따로 본다). -/
def MandatoryArea (w : World) : Prop :=
  w.noMinimumAreaRule = false ∧ w.mandatoryHolding ∧ (OldRules w ∨ (EraOpen w 1998 ∧ w.mandatoryRuleApplies))

/-- 그 사업연도에 시행되던 철거 제외 기간의 가장 긴 값(년). 1986 사업연도부터 2년(1671호), 1995. 3. 30.(492호)부터 공장용부지등
3년, 1997. 12. 31.(675호)부터 5년. 492호는 시행 후 최초 종료 사업연도부터라 1994년에 시작한 해도 3년에 넣는다. -/
def demolitionYearsMax (y : Nat) : Nat := if y < 1994 then 2 else if y < 1997 then 3 else 5

/-- 토지 종류·자진철거 여부를 몰라도 제외되는 기간(년). 모든 판에서 1년은 된다. 1997. 12. 31. 이후 철거분은 종전 2년(자진)이
1999 사업연도 개시일에 지나지 않았으므로(86호 부칙 제15조 ①) 3년을 거쳐, 2000 사업연도 개시일에도 남아 5년이다(173호 부칙 ③). -/
def demolitionYearsSure (y d : Nat) : Nat := if 2000 ≤ y ∧ 19971231 ≤ d then 5 else 1

/-- 취득할 때 이미 지상 건물의 철거를 예정했다. 법원의 판단이 있거나, 취득하기 전에 그 토지에 지을 새 건물의 설계를 맡겨 두었고
취득한 뒤 건물을 철거했다. -/
def ForeseenDemolition (w : World) : Prop :=
  w.demolitionForeseen ∨
  ∃ p a d, w.newDesignOrdered = some p ∧ w.acquired = some a ∧ w.demolishedOn = some d ∧ p < a ∧ a ≤ d

/-- 건축물이 멸실·철거된 토지의 제외(구 규칙 제18조, 1999. 5. 24.부터 규칙 제26조 제5항 제16호): 철거한 날부터의 기간이 문제된
사업연도(개시일~종료일)에 걸친다. 사업연도 전체가 확실한 기간 안이면 선다. 가장 긴 기간과 하루도 겹치지 않으면 서지 않는다. 일부만
겹치거나 확실한 기간을 넘는 구간은 토지 종류·자진철거·부칙 경과조치·기간 계산에 달려 있어 `demolitionPeriodMet`으로 남기고 참·거짓
어느 쪽으로도 정하지 않는다. 개시일·종료일이 없으면 선다고도 서지 않는다고도 하지 못한다. 1986. 1. 1. 전에 개시한 사업연도에는
조문이 없다.
[법리 foreseen_demolition] '철거'는 건물을 쓰다가 예상하지 못한 사정으로 철거한 경우이고, 처음부터 철거를 예정한 취득은 아니다(2013두12324). -/
def DemolitionExempt (w : World) : Prop :=
  w.ground = .unused ∧ ¬ ForeseenDemolition w ∧
  ∃ d s e, w.demolishedOn = some d ∧ w.fiscalStart = some s ∧ w.fiscalEnd = some e ∧ 19860101 ≤ s ∧ d ≤ e ∧
    s ≤ d + demolitionYearsMax (s / 10000) * 10000 ∧
    ((d ≤ s ∧ e ≤ d + demolitionYearsSure (s / 10000) d * 10000) ∨ w.demolitionPeriodMet)

/-- 사택. [법리 officer_housing] 법인의 사택은 업무무관지출(법 제27조 제2호, 영 제50조 제1항 제2호)의 문제이고
업무무관 부동산(법 제27조 제1호)이 아니다(2014두43301 s33, 2017두56827 s33). 두 조항이 나뉜 1999 사업연도부터만 쓴다. -/
def CompanyHousing (w : World) : Prop :=
  w.officerHousing = true ∧ ∃ y, w.fiscalYear = some y ∧ 1999 ≤ y

/-- 보험사업자의 재산운용. [법리 insurer_holding] 보험사업자가 구 보험업법령의 한도(총자산의 15%) 안에서 보유한 부동산은 제3항 제1호(미사용)의
비업무용 부동산이 아니다(92누5942, 99두11738). 구법(1998 사업연도까지)에만 쓴다. -/
def InsurerAsset (w : World) : Prop :=
  w.ground = .unused ∧ w.insurerHolding = true ∧ OldRules w

/-- 손금불산입 대상 부동산. -/
def RealtyTarget (w : World) : Prop :=
  Held w ∧ ¬ NotYetAcquired w ∧ RealtyBody w ∧ ¬ Restricted w ∧ ¬ JustifiedExcuse w ∧ ¬ MandatoryArea w ∧ ¬ CompanyHousing w ∧
  ¬ (w.ground = .unused ∧ ConstructionAsUse w) ∧
  ¬ InsurerAsset w ∧ ¬ DemolitionExempt w

/-! ## 다른 법인의 주식: 구 법 제18조의3 제1항 제1호(~1990), 제2항 제1호(1991~1998) -/

/-- 법인이 다른 법인의 주식을 가지고 있다. [법리 substantive_holding] 명의와 관계없이 실질적으로 취득·보유한 주식이어야 한다(98두13102). -/
def HoldsShare (w : World) : Prop := w.sharesHeld = true ∨ w.beneficialOwner

/-- 다른 법인의 주식가액을 장부가액으로 하는 규정(구 영 제43조의2 제2항 후단, 1990. 12. 31.부터 제8항 후단)이 적용된다. 1989. 12. 30. 대통령령
제12878호로 들어와 1990 사업연도부터 구 법 제18조의3이 끝난 1998 사업연도까지다. -/
def BookValueRule (w : World) : Prop :=
  (∃ y, w.fiscalYear = some y ∧ 1990 ≤ y ∧ y ≤ 1998) ∨ ∃ n, w.decreeBefore = some n ∧ 12878 < n ∧ n ≤ 15970

/-- 장부가액이 있는 다른 법인의 주식.
[법리 bonus_share] 장부가액이 0인 무상주는 계산할 금액이 없어 대상이 아니다(2005두9552).
[법리 book_value_income] 장부가액은 익금·손금 규정(구 법 제9조)과 내용을 같이하므로, 주식을 받아 익금이 된 금액이 장부가액이 된다
(96누17011, 2005두9552). 잉여금 자본전입으로 받은 주식의 가액은 배당으로 보아 익금이 된다(구 법 제19조 제2호 본문. 자본준비금·재평가적립금은 단서로 빠진다). -/
def CountedShare (w : World) : Prop :=
  HoldsShare w ∧ ((∃ v, w.bookValue = some v ∧ 0 < v) ∨ (w.taxedBonusShare = true ∧ BookValueRule w))

/-- [법리 free_share_pre1990] 1989. 12. 30. 영 개정(장부가액 규정) 전의 사업연도에는 주식가액이 실제 지급한 금액이므로
이익준비금 자본전입에 따른 무상주는 대상이 아니다(92누12131). -/
def FreeShareExcluded (w : World) : Prop := w.freeShare = true ∧ ∃ y, w.fiscalYear = some y ∧ y < 1990

/-- 구법 제18조의3은 법률 제5581호(1999. 1. 1. 이후 개시 사업연도)로 끝났고, 조세특례제한법 제135조가 2005. 12. 31.
법률 제7839호로 지워질 때까지(2005 사업연도) 차입금 과다법인에 한해 이어받았다. 그 요건은 담지 않았으므로 1999~2005는
정하지 않는다. -/
def ShareRule (w : World) : Prop := OldRules w ∨ (EraOpen w 2005 ∧ w.shareRuleApplies)

def ShareTarget (w : World) : Prop := CountedShare w ∧ ¬ w.excludedShare ∧ ¬ FreeShareExcluded w ∧ ShareRule w

/-! ## 차입금의 범위: 영 제53조 제4항, 구 영 제43조의2 -/

/-- 금융회사 등의 수신자금은 차입금에서 뺀다(영 제53조 제4항).
[법리 private_placement] 수신자금은 예금의 수입, 유가증권·채무증서의 발행으로 불특정 다수인에게 채무를 부담해 얻은 자금이다
(97누11812, 2007두20867). 그러니 특정 금융기관에게서 얻은 자금은 수신자금이 아니다.
[법리 interbank_borrowing] 금융기관이 다른 금융기관에서 소비대차로 빌린 돈은 수신자금과 다른 차입금이다(93누11005, 92누5416). -/
def CountedBorrowing (w : World) : Prop := w.fromSpecificLender = true ∨ ¬ w.publicFunds

/-! ## 2027-01 규칙 추가

모두 새 정의이고 앞의 정의는 바꾸지 않았다. 각 정의는 제외사유나 요건 하나만 담는다. 그것만으로 "손금불산입 대상이다"까지
말하지 않으므로 `rules.json`의 `weak_goals`에 둔다. -/

/-- 허가 등의 조건에 따라 의무적으로 확보해야 하는 토지. 비업무용 부동산이 아니다.
[법리 permit_land] 목적사업에 관한 행정관청의 허가를 받으려고 법령이나 허가관청이 정한 기준을 갖추기 위해 의무적으로 확보해야 하는 토지는
규칙 제18조 제3항에도 불구하고 전부가 비업무용 부동산이 아니다(92누4109). 허가에 준하는 입지지정 등의 조건도 같다(96누4886 s9).
두 판결 모두 구법 사건이라 구법에만 적용한다. -/
def PermitLand (w : World) : Prop := w.permitConditionLand = true ∧ OldRules w

/-- `RealtyTarget`에서 `PermitLand`를 뺀 것. `RealtyTarget`의 뜻은 그대로 두었다. -/
def RealtyTargetExceptPermit (w : World) : Prop := RealtyTarget w ∧ ¬ PermitLand w

/-- 주차장용 토지에서 빠지는 자동차정류장용 토지(구 규칙 제18조 제3항 제3호 마목. 1990. 4. 4. 재무부령 제1818호 전에는 '면허',
그 뒤에는 '면허 또는 인가'를 받은 자가 계속하여 사용하는 정류장용 토지).
[법리 terminal_area] 면허·인가에서 정한 정류장 규모 범위 안의 토지에 한한다(97누4036 s9). -/
def TerminalExempt (w : World) : Prop := w.terminalInUse = true ∧ w.inTerminalArea = some true

/-- "임대에 쓰이고 있는 건축물이 없는 토지"(구 규칙 제18조 제3항 제11호 후단). 건축물 부속토지의 기준면적 초과분은 담지 않았다.
[법리 leased_land_building] 1991. 2. 28. 재무부령 제1844호 전의 문언에서 그 건축물은 토지 소유 법인의 것일 필요가 없다(91누1950 s8).
제1844호(부칙 제4조: 시행일이 속하는 사업연도분부터)는 건축물과 부속토지의 소유자가 다른 경우의 부속토지를 새로 넣었으므로,
1990 사업연도까지임이 분명하지 않으면 그 문언을 함께 본다. -/
def LeasedBareLand (w : World) : Prop :=
  w.landLeased = true ∧
  (w.buildingOnLand = some false ∨ (w.buildingOwnerDiffers = true ∧ ∀ y, w.fiscalYear = some y → 1991 ≤ y))

/-- 임대에 쓰이는 부동산으로 1년간 수입금액이 기준 비율에 미달하는 것(구 규칙 제18조 제3항 제11호. 1991. 2. 28.부터 가목)에서
빠지는 '법령의 규정 또는 법령에 의한 주무부장관의 승인 등에 의하여 임대료가 제한된 부동산'.
[법리 rent_limited] 법령에 의한 주무부장관의 승인으로 임대차계약의 체결을 법적 강제력 있게 제한함으로써 임대료를 제한한 경우도 든다(97누10154 s12, 이 동의가 그런 승인이라는 해석은 s13).
공업용지 임대는 원칙적으로 금지되고 관리기관의 동의를 받아야 하며 어기면 처벌된다(구 공업단지관리법 제12조 제4항, 제25조 제1호).
동의를 받지 못한 가격과 낮추어 동의받은 가격이 있을 때에만 임대료가 제한되었다고 본다. -/
def RentLimited (w : World) : Prop :=
  w.leaseConsent = some .industrialPark ∧
  ∃ r a, w.leasePriceRefused = some r ∧ w.leasePriceApproved = some a ∧ a < r

/-- 수입금액 미달 임대용 부동산(위 제11호 전단·가목). -/
def LowRentRealty (w : World) : Prop :=
  w.rentBelowRatio = some true ∧ w.ordinaryHousing = false ∧ ¬ RentLimited w

/-- 여러 동의 건물을 동마다 따로 판정한다.
[법리 per_building] 임대전용 부동산인지는 원칙적으로 건물별로 판단하고, 서로 연접하고 같은 경계 안에서 통합적으로 사용·관리되어 사실상 하나로 볼 수
있을 때에만 전체를 하나로 본다(98두2539 s10, 99두3379 s10). 세 사정 가운데 하나라도 없으면 따로 판정한다. -/
def JudgedPerBuilding (w : World) : Prop :=
  w.buildingsAdjacent = some false ∨ w.sameBoundary = some false ∨ w.integratedUse = some false

/-- 임대에 제공했다. [법리 free_use_let] 업무와 관련하여 타인에게 무상으로 쓰게 한 것도 임대전용 부동산 조항의 '임대한 경우'에 든다(2007두18017 s25). -/
def LetOut (w : World) : Prop := w.letKind = some .paid ∨ w.letKind = some .freeForBusiness

/-- 임대한 법인의 직접 사용이 연면적의 10%를 넘지 않는다. 조문은 "100분의 10 이상을 직접 사용하지 아니하는 경우"이고 판례는
"10/100을 초과하지 아니하는 경우"라고 하여(98두2539 s9, 99두3379 s9) 꼭 10%인 때가 다르다. 판례를 따랐다. -/
def DirectUseSmall (w : World) : Prop :=
  ∃ u, w.directUseArea = some u ∧ (u = 0 ∨ ∃ t, w.totalFloorArea = some t ∧ 10 * u ≤ t)

/-- 임대전용 부동산(구 규칙 제18조 제21항 제8호, 1991. 2. 28. 재무부령 제1844호 신설). 1993. 2. 27. 재무부령 제1911호부터 단서가 임대업을 주업으로
하는 법인의 부동산을 뺀다. 임대업이 주업이면 그 전의 사업연도(1992까지)에만 해당한다. 단서의 사원용 주택은 담지 않았다. -/
def LeaseOnly (w : World) : Prop :=
  LetOut w ∧ DirectUseSmall w ∧ (w.leaseMain = some true → ∃ y, w.fiscalYear = some y ∧ y ≤ 1992)

/-- 구 법 제18조의3 제2항(1990. 12. 31. 법률 제4282호 신설, 1991 사업연도부터 1998 사업연도까지)이 적용된다. -/
def HeavyDebtRule (w : World) : Prop :=
  (∃ y, w.fiscalYear = some y ∧ 1991 ≤ y ∧ y ≤ 1998) ∨ (∃ n, w.lawBefore = some n ∧ 4282 < n ∧ n ≤ 5581)

/-- 차입금이 자기자본의 2배를 넘는 법인(구 영 제43조의2 제5항)이 가진 임대전용 부동산. 소비성서비스업의 기준은 담지 않았다. -/
def HeavyDebtLeaseOnly (w : World) : Prop :=
  HeavyDebtRule w ∧ w.debtOverTwiceEquity = some true ∧ LeaseOnly w

/-- 1990. 12. 31. 대통령령 제13195호 부칙 제5조 제1항의 유예: 1989. 12. 31. 이전에 구 법 제18조의3 제2항 제3호의 부동산을 취득했으면
1991. 12. 31.까지 그 부동산가액이 없는 것으로 본다.
[법리 transition_listed] 취득할 때 이미 그 규정의 부동산이었어야 한다(97누3736 s11). -/
def Transition1991 (w : World) : Prop :=
  ∃ a l, w.acquired = some a ∧ w.listedSince = some l ∧ a ≤ 19891231 ∧ l ≤ a ∧ ∀ y, w.fiscalYear = some y → y ≤ 1991

/-- 부동산을 양도했다. 물적분할로 분할신설법인에 이전한 것도 자산의 양도다(법 제47조 제1항, 2014두44342 s18). -/
def Transferred (w : World) : Prop := (∃ d, w.disposed = some d) ∨ ∃ d, w.splitOffOn = some d

/-- 부동산매매업을 주업으로 하는 법인이 매매용부동산을 양도했다.
[법리 dealer_sale] 그 양도 자체가 업무에 직접 사용한 것이다. 규칙 제26조 제3항 제2호(유예기간 안의 양도)를 들어 달리 볼 수 없다(2014두44342 s25). -/
def SoldAsBusiness (w : World) : Prop :=
  w.realtyDealer = true ∧ w.tradingProperty = true ∧ Transferred w

/-- 유예기간까지 넣어 취득일부터 양도일까지 전부를 업무와 관련 없는 기간으로 본다(규칙 제26조 제9항 제1호 단서: 취득한 후 계속하여
업무에 사용하지 아니하고 양도하는 경우). 아니면 본문에 따라 유예기간과 겹치는 기간은 빠진다. -/
def WholeHoldingCounted (w : World) : Prop :=
  Transferred w ∧ ¬ w.directlyUsed ∧ ¬ SoldAsBusiness w

/-- 1990. 4. 4. 재무부령 제1818호 부칙 제6조의 주업 간주: 시행 당시 겸영하던 골프장업과 다른 사업을 구분하여 경리했다.
[법리 separate_books] 구분경리는 자산·부채 및 손익을 사업별로 각각 별개의 회계로 구분하는 것이다(2000두5968 s13). 겸영은 필요조건으로 따로 적지 않았다
(이 술어는 부정으로만 쓴다). -/
def DeemedGolfMain (w : World) : Prop :=
  w.golfAssetsSeparate = some true ∧ w.golfDebtsSeparate = some true ∧ w.golfProfitSeparate = some true

/-- 골프장용 부동산(구 규칙 제18조 제3항 제6호 라목, 1990. 4. 4. 재무부령 제1818호부터)의 본문: 골프장업이 주업이고 수입금액 비율을 갖춘
것이 아니면 비업무용이다. 주업은 수입금액이 큰 사업이고(제10항 제3호, 제1818호에서는 제9항 제3호) 부칙 제6조의 간주가 있다.
`RealtyBody`의 `golf`는 주업을 평가(`mainLine`)로 받지만 여기서는 두 사업의 수입금액을 견준 사실로 정한다. 건설기간 중의 수입금액
간주(제10항 제4호)는 담지 않았으므로 영업을 시작한 사업연도에만 쓴다. -/
def GolfBody (w : World) : Prop :=
  w.ground = .golf ∧ OldRules w ∧ ¬ ((w.bizRevenueSmaller = some false ∨ DeemedGolfMain w) ∧ w.revenueMet)

/-- 소유권에 관한 소송이 계속 중인 부동산으로서 법원에 의하여 사용이 금지된 것(구 규칙 제18조 제4항 제4호 전단).
[법리 notice_registration] 예고등기는 소송이 제기되었음을 경고할 뿐 처분을 금지하는 효력도 없다(94다21740). 같은 호 후단(소유권확정판결일부터
2년)은 담지 않았다. -/
def CourtUseBanned (w : World) : Prop := w.ownershipSuit = true ∧ w.courtMeasure = some .useBan

/-- 재평가적립금 자본전입 무상주는 의제배당이 아니어서(구 법 제19조 제2호 단서) 장부가액이 0이다.
[법리 book_value_income] 장부가액은 익금·손금 규정과 내용을 같이하므로 익금이 된 금액이 장부가액이 된다(96누17011).
[법리 revalued_bonus_share] 그 주식을 자산재평가법으로 다시 재평가하면 재평가차액이 익금(구 영 제12조 제1항 제5호)이어서 장부가액이 된다
(2005두9552 s17). 재평가차액이 익금이라는 말은 이 판결에만 있고, 96누16308은 구 법 제15조 제1항 제5호로 익금에 넣지 않는다고 한다. -/
def RevaluedBookValue (w : World) : Prop :=
  w.revaluationBonusShare = true ∧ ∃ v, w.shareRevaluedTo = some v ∧ 0 < v

/-- 재평가로 장부가액이 생긴 다른 법인의 주식이다(시행령이 빼는 주식인지는 말하지 않는다). -/
def CountedRevaluedShare (w : World) : Prop := HoldsShare w ∧ RevaluedBookValue w ∧ ShareRule w

/-! ## 기본값 -/

def World.base : World :=
  { fiscalYear := none, fiscalStart := none, fiscalEnd := none, pay := .other, nonprofit := false, ground := .unused, acquired := none, disposed := none,
    useStart := none, settled := none, graceMonths := none, area := none, baseArea := none, landSales3y := none,
    buildingSales3y := none, totalRevenue3y := none, restriction := none, restrictedFrom := none,
    restrictedUntil := none, constructionStart := none,
    constructionContinued := false, bookValue := none, fromSpecificLender := false, freeShare := false, taxedBonusShare := false, related := True,
    loanSubstance := True, businessRelated := False, delayJustified := False, claimAbsent := False,
    ownPurpose := False, directlyUsed := False, gracePassed := True, justified := False, titleValid := True,
    mainLine := False, noMinimumAreaRule := false, officerHousing := false, insurerHolding := false, demolishedOn := none, demolitionForeseen := False, demolitionPeriodMet := False, revenueMet := False,
    mandatoryHolding := False, blocksPurpose := True, beneficialOwner := True, excludedShare := False,
    publicFunds := False, otherListedMet := False, lawBefore := none, listedRuleApplies := False, shareRuleApplies := False, mandatoryRuleApplies := False }

end VJK.CIT.Interest

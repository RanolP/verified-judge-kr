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
  /-- 상대방이 대출받도록 담보만 제공했다. -/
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
  restrictedFrom : Option Date
  restrictedUntil : Option Date
  /-- 업무용 건축물의 신축공사에 착공한 날. -/
  constructionStart : Option Date
  /-- 착공한 공사를 중단 없이 계속했다. -/
  constructionContinued : Bool
  /-- 사업의 인가 등에 관한 법령에 그 사업에 필요한 최소 면적 규정이 없다. -/
  noMinimumAreaRule : Bool
  /-- 주주인 임원에게 거주용 주택(사택)을 사용하게 한 부동산이다. -/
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
  /-- 이익잉여금 자본전입에 따른 무상주로, 액면금액이 의제배당으로 익금에 산입되어 장부가액이 된다. -/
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

/-! ## 가지급금: 법 제28조 제1항 제4호 나목·영 제53조 제1항; 구 법 제18조의3 제1항 제3호(1994~1998)·
구 영 제43조의2 제2항 제2호("명칭여하에 불구하고 당해 법인의 업무와 관련이 없는 자금의 대여액") -/

/-- 자금의 대여(또는 대여금에 준하는 것)다.
[법리] 구상금 채권처럼 성질상 대여금에 준하는 것도 포함한다(2002두4068, 2002두11479).
[법리] 정당한 사유 없이 회수를 늦춘 채권은 가지급한 것과 같다(2003두7651).
[법리] 대가 지급·증권 매입·예치·선급은 실질이 자금의 대여일 때에만 해당한다(2010두19294, 2013두20127).
[법리] 담보 제공은 대여도 그에 준하는 것도 아니다(2006두19037). -/
def LendingLike (w : World) : Prop :=
  match w.pay with
  | .lending => True
  | .paidForAnother => True
  | .uncollected => ¬ w.delayJustified
  | .collateral => False
  | .price | .deposit | .securities | .prepayment | .other => w.loanSubstance

/-- 업무무관 가지급금(본문): 특수관계자에게 업무와 관련 없이 지급한 가지급금. -/
def ProvisionalPayment (w : World) : Prop :=
  w.related ∧ LendingLike w ∧ ¬ w.businessRelated

/-- [법리] 비영리법인의 고유목적사업을 위한 대여에는 적용하지 않는다(2013두12645). -/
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


/-- 유예기간 기산과 취득 전후의 판정에 쓰는 취득일: 판결이 취득일로 적은 날이거나 대금청산일.
[법리] 유상승계취득의 취득시기는 원칙적으로 대금을 청산한 날이다(99두4310). 토지거래허가를 받기 전이라도 잔금을 청산해
업무에 사용할 수 있게 된 때가 취득시점이다(97누7219). 특별부가세의 취득시기 규정은 쓰지 않는다(94누3889). -/
def AcquiredOn (w : World) (d : Date) : Prop := w.acquired = some d ∨ w.settled = some d

/-- 유예기간이 지나도록 업무에 쓰지 않았다. 법원의 판단이 있거나, 취득일·유예기간·사업연도로 계산된다
(문제된 해가 시작하기 전에 유예기간이 끝났으면 지난 것이 분명하다). -/
def GraceOver (w : World) : Prop :=
  w.gracePassed ∨
  ∃ a m y, AcquiredOn w a ∧ w.graceMonths = some m ∧ w.fiscalYear = some y ∧ addMonths a m < y * 10000 + 101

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

/-- 매매용 부동산의 제외를 받지 못한다: 주업 법인이 아니거나, 취득일·사업연도로 보아 유예기간이 지났다.
날짜를 모르면 법원의 판단(`gracePassed`)이 있어야 하고, 지나지 않았다는 쪽도 그 부정이 있어야 선다. -/
def TradingGraceOver (w : World) : Prop :=
  ¬ MainDealer w ∨
  (∃ a y, AcquiredOn w a ∧ w.fiscalYear = some y ∧ ¬ WithinTradingGrace a y) ∨
  ((¬ ∃ a y, AcquiredOn w a ∧ w.fiscalYear = some y) ∧ w.gracePassed)

/-- 업무용 건설에 착공한 토지는 업무에 직접 사용한 것으로 본다(구 규칙 제18조. 1990. 4. 4. 재무부령 제1818호에서는 제5항,
1990. 10. 22.부터 제6항. 제1818호 부칙 제2조: 시행 후 최초 종료 사업연도부터). 정당한 사유 없이 중단한 기간은 빠지므로 중단 없이 계속한 때만 인정한다. 그 해가 시작하기 전의 착공만 본다. -/
def ConstructionAsUse (w : World) : Prop :=
  w.constructionContinued = true ∧ ∃ s y, w.constructionStart = some s ∧ w.fiscalYear = some y ∧ 1990 ≤ y ∧ s < y * 10000 + 101

/-- 용도·종류로 열거한 호(기준면적 초과, 임야, 휴양시설, 골프장). 새 영 제49조·규칙 제26조에는 없다. 1999 사업연도는
조세특례제한법 제135조 제1항 제2호(차입금 과다법인의 임야·농경지 등 지급이자)가 1999. 12. 31. 이전 개시분까지 있었고,
그 요건은 담지 않았으므로 정하지 않는다. -/
def ListedRule (w : World) (cond : Prop) : Prop :=
  (OldRules w ∧ cond) ∨ (EraOpen w 1999 ∧ w.listedRuleApplies ∧ (w.fiscalYear = none → cond))

/-- 처분 사유가 된 호의 본문 요건. 구 규칙 제18조 제3항 제2호 이하는 업무에 직접 사용해도 해당한다
(휴양시설업용 토지·임야는 그 업종이 주업이 아니면 해당). -/
def RealtyBody (w : World) : Prop :=
  match w.ground with
  | .unused => ¬ w.directlyUsed ∧ GraceOver w
  | .trading => TradingGraceOver w
  | .excessLand => ListedRule w (∃ a b, w.area = some a ∧ w.baseArea = some b ∧ b < a)
  | .forest | .resort => ListedRule w (¬ w.mainLine)
  | .golf => ListedRule w (¬ (w.mainLine ∧ w.revenueMet))
  | .otherListed => w.otherListedMet

/-- 사용 금지·제한(구 규칙 제18조 제4항 제1호, 규칙 제26조 제5항)이 문제된 사업연도에 미친다.
취득 후에 생긴 것이어야 한다. 1990. 4. 4.(재무부령 제1818호) 전에는 제한 기간과 해제 후 2년, 그 뒤 1995. 3. 30.(총리령
제492호) 전에는 제한된 날부터 3년, 그 뒤에는 제한 기간에 한한다.
사업연도는 연도만 알므로, 그 해의 마지막 날까지 기간 안인 경우에만 인정한다. 해제 후 2년·제한일부터 3년은 초일을 빼고
말일이 끝나야 만료하므로(국세기본법 제4조, 민법 제157·159조) 응당일도 기간 안이다.
[법리] 행정작용에 의한 현실적 제한도 포함한다(95누1026). 취득 당시의 사용 목적을 막은 것이어야 한다(2013두12324). -/
def Restricted (w : World) : Prop :=
  w.restriction.isSome = true ∧ w.blocksPurpose ∧
  ∃ a f y, w.acquired = some a ∧ w.restrictedFrom = some f ∧ w.fiscalYear = some y ∧ a ≤ f ∧
    f ≤ y * 10000 + 1231 ∧
    ((y < 1990 ∧ ∀ u, w.restrictedUntil = some u → y * 10000 + 1231 ≤ u + 20000) ∨
     (1990 ≤ y ∧ y < 1995 ∧ y * 10000 + 1231 ≤ f + 30000) ∨
     (1995 ≤ y ∧ ∀ u, w.restrictedUntil = some u → y * 10000 + 1231 ≤ u))

/-- [법리] 유효하게 소유권을 취득하지 못한 부동산은 등기가 있어도 보유 자산이 아니다(99두8107). -/
def Held (w : World) : Prop := w.titleValid

/-- 문제된 사업연도가 모두 끝난 뒤에야 취득했다. -/
def NotYetAcquired (w : World) : Prop :=
  ∃ a, AcquiredOn w a ∧
    ((∃ e, w.fiscalEnd = some e ∧ e < a) ∨ ∃ y, w.fiscalYear = some y ∧ (y + 1) * 10000 + 1231 < a)

/-- '정당한 사유'는 미사용 부동산(제3항 제1호)에만 제외사유가 된다(1994. 3. 12. 재무부령 제1968호부터). -/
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

/-- 건축물이 멸실·철거된 토지의 제외(구 규칙 제18조, 1999. 5. 24.부터 규칙 제26조 제5항 제16호): 철거한 날부터의 기간이 문제된
사업연도(개시일~종료일)에 걸친다. 사업연도 전체가 확실한 기간 안이면 선다. 가장 긴 기간과 하루도 겹치지 않으면 서지 않는다. 일부만
겹치거나 확실한 기간을 넘는 구간은 토지 종류·자진철거·부칙 경과조치·기간 계산에 달려 있어 `demolitionPeriodMet`으로 남기고 참·거짓
어느 쪽으로도 정하지 않는다. 개시일·종료일이 없으면 선다고도 서지 않는다고도 하지 못한다. 1986. 1. 1. 전에 개시한 사업연도에는
조문이 없다.
[법리] '철거'는 건물을 쓰다가 예상하지 못한 사정으로 철거한 경우이고, 처음부터 철거를 예정한 취득은 아니다(2013두12324). -/
def DemolitionExempt (w : World) : Prop :=
  w.ground = .unused ∧ ¬ w.demolitionForeseen ∧
  ∃ d s e, w.demolishedOn = some d ∧ w.fiscalStart = some s ∧ w.fiscalEnd = some e ∧ 19860101 ≤ s ∧ d ≤ e ∧
    s ≤ d + demolitionYearsMax (s / 10000) * 10000 ∧
    ((d ≤ s ∧ e ≤ d + demolitionYearsSure (s / 10000) d * 10000) ∨ w.demolitionPeriodMet)

/-- 손금불산입 대상 부동산.
[법리] 보험사업자가 보험업법령의 한도 안에서 보유한 부동산은 업무에 직접 사용하는 것이다(99두11738). 제1호(미사용)에만 미친다.
[법리] 주주인 임원에게 사용하게 한 사택은 업무무관지출(법 제27조 제2호, 영 제50조 제1항 제2호)의 문제이고
업무무관 부동산(제27조 제1호)이 아니다(2014두43301, 2017두56827). -/
def RealtyTarget (w : World) : Prop :=
  Held w ∧ ¬ NotYetAcquired w ∧ RealtyBody w ∧ ¬ Restricted w ∧ ¬ JustifiedExcuse w ∧ ¬ MandatoryArea w ∧ w.officerHousing = false ∧
  ¬ (w.ground = .unused ∧ ConstructionAsUse w) ∧
  ¬ (w.ground = .unused ∧ w.insurerHolding = true) ∧ ¬ DemolitionExempt w

/-! ## 다른 법인의 주식: 구 법 제18조의3 제1항 제1호(~1990), 제2항 제1호(1991~1998) -/

/-- [법리] 명의와 관계없이 실질적으로 취득·보유한 주식이어야 한다(98두13102).
[법리] 장부가액이 0인 무상주는 계산할 금액이 없어 대상이 아니다(2005두9552).
[법리] 이익잉여금 자본전입 무상주는 액면금액이 익금에 산입되어 장부가액이 된다(96누17011). -/
def CountedShare (w : World) : Prop :=
  w.beneficialOwner ∧ ((∃ v, w.bookValue = some v ∧ 0 < v) ∨ w.taxedBonusShare = true)

/-- [법리] 1989. 12. 30. 영 개정(장부가액 규정) 전의 사업연도에는 주식가액이 실제 지급한 금액이므로
이익준비금 자본전입에 따른 무상주는 대상이 아니다(92누12131). -/
def FreeShareExcluded (w : World) : Prop := w.freeShare = true ∧ ∃ y, w.fiscalYear = some y ∧ y < 1990

/-- 구법 제18조의3은 법률 제5581호(1999. 1. 1. 이후 개시 사업연도)로 끝났고, 조세특례제한법 제135조가 2005. 12. 31.
법률 제7839호로 지워질 때까지(2005 사업연도) 차입금 과다법인에 한해 이어받았다. 그 요건은 담지 않았으므로 1999~2005는
정하지 않는다. -/
def ShareRule (w : World) : Prop := OldRules w ∨ (EraOpen w 2005 ∧ w.shareRuleApplies)

def ShareTarget (w : World) : Prop := CountedShare w ∧ ¬ w.excludedShare ∧ ¬ FreeShareExcluded w ∧ ShareRule w

/-! ## 차입금의 범위: 영 제53조 제4항, 구 영 제43조의2 -/

/-- 금융회사 등의 수신자금은 차입금에서 뺀다. [법리] 수신자금은 불특정 다수인으로부터 조달한 자금이고,
특정 금융기관에 사모 발행한 사채 자금은 이에 해당하지 않는다(2007두20867). -/
def CountedBorrowing (w : World) : Prop := w.fromSpecificLender = true ∨ ¬ w.publicFunds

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

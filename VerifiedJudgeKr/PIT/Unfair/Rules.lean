import VerifiedJudgeKr.Basic

/-!
# 소득세법 부당행위계산 부인 (구 제55조, 제41조, 제101조) 명제 규칙

조문 원문은 싣지 않는다. 참조(경로·공포번호·sha256)는 `docs/pit101/rules.json`의 `statutes`에 있다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것.
2. **평가적 원시 술어**(`World`의 `Prop` 필드): 원자 사실로 풀지 못한 판단. `Assessments`에만 쓴다.
3. **법령 규칙**(`def`·`inductive`): 조문을 옮긴 명제. 판례에서 온 요건은 `[법리]`로 표시한다.

사람 검토 전이다.
-/

namespace VJK.PIT.Unfair

/-! ## 원자 사실의 어휘 -/

/-- 판결이 적용한 부당행위계산 조문 체계. -/
inductive Basis
  /-- 구 소득세법 제55조(1995. 12. 31.까지). 시행령 제111조. 1982. 1. 1. 이후 발생 소득. -/
  | art55
  /-- 구 소득세법 제55조, 시행령 제111조가 대통령령 제10665호로 개정되기 전(1981. 12. 31.까지 발생 소득,
  부칙 제2조). 영에 부당성으로 보는 거래 유형의 목록(제2항)이 없다. -/
  | art55Pre1982
  /-- 소득세법 제41조(종합소득, 1996. 1. 1.부터). 시행령 제98조. -/
  | art41
  /-- 소득세법 제101조(양도소득, 1996. 1. 1.부터). 시행령 제98조, 제167조. -/
  | art101
  deriving Repr, DecidableEq

/-- 문제된 소득의 종류(사실). -/
inductive Income
  | realEstateRent
  | business
  | temporaryAsset
  | otherIncome
  | forestry
  | transfer
  /-- 지상권을 설정하고 받기로 약정한 지료. -/
  | superficiesRent
  /-- 소비대차의 변제기까지의 약정이율에 의한 돈. -/
  | agreedRateBeforeMaturity
  /-- 금전채무 이행지체의 약정 지연손해금(변제기 후의 약정이율에 의한 돈 포함). -/
  | delayDamages
  deriving Repr, DecidableEq

/-- 거래의 형태(사실). -/
inductive Deal
  /-- 자산을 양도했다. -/
  | sale
  /-- 자산을 매입했다. -/
  | purchase
  /-- 금전·자산·용역을 대부하거나 제공했다(임대, 무상사용, 이자 면제 포함). -/
  | provide
  /-- 금전·자산·용역을 차용하거나 제공받았다. -/
  | borrow
  /-- 자산을 증여했고 수증자가 다시 타인에게 양도했다. -/
  | giftThenResale
  /-- 자산을 양도했고 상대방이 다시 타인에게 양도했는데, 앞의 양도는 상속세법 제34조 제1항으로 증여가 의제될 뿐이다. -/
  | saleDeemedGift
  /-- 그 밖의 거래(수수료 지급 등). -/
  | otherDeal
  deriving Repr, DecidableEq

/-- 상대방이 납세자의 친족인 경우의 촌수 관계(사실). -/
inductive Kin
  /-- 직계비속(아들·딸, 차남 등). -/
  | child
  /-- 형제자매(형, 동생, 여동생). -/
  | sibling
  /-- 부계혈족. `degree`는 촌수. -/
  | paternal (degree : Nat)
  deriving Repr, DecidableEq

/-- 문제된 자산의 종류. -/
inductive Asset
  | realEstate
  | listedShare
  | unlistedShare
  | other
  deriving Repr, DecidableEq

/-- 과세관청이 시가(또는 임대료)를 산정한 방법(사실). -/
inductive Method
  /-- 국세청 업무지시·예규의 산식. -/
  | instructionFormula
  /-- 지상건물 임대료를 시가표준액 비율로 안분. -/
  | buildingApportion
  /-- 과거 경락가격에 지가상승지수를 곱한 금액을 기초로 산정. -/
  | indexedAuctionPrice
  /-- 상속세및증여세법의 보충적 평가방법. -/
  | supplementary
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다. -/
structure World where
  basis : Basis
  /-- 판결문이 "구 소득세법(… 법률 제n호로 개정되기 전의 것)"이라고 적은 n. -/
  lawBefore : Option Nat
  /-- 문제된 거래일(종합소득은 과세기간 안의 날). 판결문에 없으면 `none`. -/
  actDate : Option Date
  income : Income
  deal : Deal
  /-- 거래가액(대가). 무상이면 0. 단가일 수 있다. -/
  price : Int
  -- 특수관계의 사실
  kin : Option Kin
  /-- 상대방이 납세자의 종업원이거나 납세자의 금전·자산으로 생계를 유지하는 자(또는 그와 생계를 같이하는 친족)다. -/
  employeeOrDependent : Bool
  /-- 납세자가 상대방 법인의 대표자(대표이사)다. -/
  taxpayerRepresents : Bool
  /-- 납세자 본인이 상대방 법인의 주식·출자지분을 가지고 있다(명의신탁분 포함). -/
  taxpayerHolds : Bool
  /-- 납세자와 친족 등의 상대방 법인 지분 합계(만분율). -/
  groupBp : Option Nat
  -- 예외의 사실
  /-- 직계존비속에게 주택을 무상 사용하게 했고 그 직계존비속이 실제 거주한다. -/
  familyHome : Bool
  /-- 상대방과 공동으로 경영하는 사업장(1거주자로 보는 공동사업장)에 자산을 제공했다. -/
  jointBusiness : Bool
  /-- 사업자가 무주택 사용인에게 국민주택규모 이하 주택의 취득·임차자금을 대부했다. -/
  employeeHousingLoan : Bool
  /-- 과세관청이 문제된 거래 당시 상태의 시가를 주장·입증하지 않았다(소송 절차의 사실). -/
  marketNotAsserted : Bool
  /-- 상대방 법인에게 적용되는 법인세법 시행령 제89조의 시가(상장주식은 거래일 종가). -/
  corpMarketPrice : Option Int
  -- 시가의 근거 자료
  asset : Asset
  /-- 특수관계 없는 자 사이의 거래 실례 가액. -/
  comparables : List Int
  /-- 공신력 있는 감정기관의 감정가액(임대료 감정 포함). -/
  appraisals : List Int
  /-- 상속세및증여세법 제63조 제1항 제1호·제3항의 상장주식 평가액(2월 평균에 할증 가산). -/
  listedValuation : Option Int
  /-- 상속세및증여세법의 보충적 평가액. -/
  supplementaryValue : Option Int
  /-- 과세관청의 산정 방법. -/
  usedMethod : Option Method
  -- 증여 후 양도
  /-- 증여일부터 수증자의 양도일까지의 개월 수(판결문이 말하는 상한). -/
  resaleMonths : Option Nat
  -- 평가적 원시 술어
  /-- [평가][법리] 거래에 경제적 합리성이 있다. 시행령 제111조 제2항·제98조 제2항 제5호(그 밖의 거래)와
  거래 유형 목록이 없던 `art55Pre1982`에 쓴다. -/
  rational : Prop
  /-- [평가] 상대방이 특수관계 있는 자라고 법원이 인정했으나 그 관계를 이루는 사실은 적지 않았다. -/
  relatedFound : Prop
  /-- [평가] 거래 실례가 정상적인 거래로 형성된 객관적 교환가격이다. -/
  comparableFit : Int → Prop
  /-- [평가] 다른 방법으로는 시가를 산정하기 어렵다. -/
  marketHardToFind : Prop
  /-- [평가] 과세관청의 산정 방법이 합리적이다. -/
  methodReasonable : Prop
  /-- [평가] 양도소득세를 부당하게 감소시키기 위한 증여다. -/
  giftToAvoid : Prop
  -- 평가의 기준시점(2027-01에 더함)
  /-- 매매계약을 맺은 날. 매매계약에 앞서 "나중에 계약하자"고 한 약정의 날이 아니다. -/
  contractDate : Option Date := none
  /-- `appraisals`의 감정가액이 어느 날 현재의 가격인지. -/
  appraisedAsOf : Option Date := none
  /-- 자산의 현황(개발 제한의 해제, 대지 조성 등)이 바뀐 뒤에 매매계약을 맺었다. `some false`는 계약 뒤에 바뀐 것이다. -/
  changedBeforeContract : Option Bool := none
  /-- 그 감정이 바뀐 뒤의 현황을 대상으로 했다. `some false`는 바뀌기 전의 현황을 대상으로 한 것이다. -/
  appraisedChanged : Option Bool := none
  /-- 비상장주식의 보충적 평가에서 그 법인의 순자산가액이 부수(-)이고, 그것을 0원으로 볼 수 있는지가 문제 됐다. -/
  negativeNetAsset : Option Bool := none

/-! ## 대상 소득: 구 법 제55조 제1항, 법 제41조 제1항, 제101조 제1항 -/

/-- 거래일이 `d` 전이라고 알려져 있다. -/
def Before (w : World) (d : Date) : Prop :=
  match w.actDate with
  | some a => a < d
  | none => False

/-- 지료는 기타소득이다. [법리 2007두7505] 지상권을 설정하고 받는 지료는 법 제21조 제1항 제9호의 기타소득.
금전채무의 지연손해금도 기타소득이다. [법리 95누7406·99두11936]
변제기 안의 약정이율에 의한 돈은 이자소득이라 어느 시기에도 열거되지 않는다. [법리 99두11936] -/
def IncomeCovered (w : World) : Prop :=
  match w.basis, w.income with
  -- 법 제55조 제1항(법률 제3175호 판으로 대조): 부동산·사업·기타·양도·산림소득
  | .art55, .realEstateRent | .art55, .business | .art55, .otherIncome | .art55, .superficiesRent
  | .art55, .delayDamages | .art55, .transfer | .art55, .forestry => True
  | .art55Pre1982, .realEstateRent | .art55Pre1982, .business | .art55Pre1982, .otherIncome
  | .art55Pre1982, .superficiesRent | .art55Pre1982, .delayDamages | .art55Pre1982, .transfer
  | .art55Pre1982, .forestry => True
  -- 제41조 제1항: 사업·기타는 전 기간
  | .art41, .business | .art41, .otherIncome | .art41, .superficiesRent | .art41, .delayDamages => True
  -- 부동산임대소득은 2009. 12. 31.까지(법률 제9897호로 사업소득에 통합)
  | .art41, .realEstateRent => Before w 20100101
  -- 일시재산·산림소득은 2006. 12. 31.까지(법률 제8144호)
  | .art41, .temporaryAsset | .art41, .forestry => Before w 20070101
  | .art101, .transfer => True
  | _, _ => False

/-! ## 특수관계: 구 시행령 제111조 제1항, 시행령 제98조 제1항 -/

/-- 친족. 직계비속·형제자매는 어느 시기의 친족 범위에도 든다.
부계혈족은 6촌까지(국세기본법 시행령 구 제20조 제1호, 대통령령 제18849호 판). -/
def IsKin : Kin → Prop
  | .child | .sibling => True
  | .paternal d => d ≤ 6

/-- 출자관계에 의한 특수관계. 구 시행령 제111조 제1항 제5호, 시행령 제98조 제1항 제4호:
대표자이거나, 본인이 주식을 가지고 친족 등과 합해 50%(2003. 1. 1.부터 30%, 대통령령 제17825호) 이상.
[법리 2009두4746] 본인이 주식을 가지지 않으면 친족 등의 지분만으로는 해당하지 않는다.
2012. 2. 2. 이후(국세기본법 시행령 제1조의2의 지배적 영향력)는 담지 않는다. -/
def CorpRelated (w : World) : Prop :=
  w.taxpayerRepresents = true ∨
    (w.taxpayerHolds = true ∧
      match w.groupBp with
      | some p => 5000 ≤ p ∨ (3000 ≤ p ∧ ∃ d, w.actDate = some d ∧ 20030101 ≤ d ∧ d < 20120202)
      | none => False)

def Related (w : World) : Prop :=
  (∃ k, w.kin = some k ∧ IsKin k) ∨ w.employeeOrDependent = true ∨ CorpRelated w ∨ w.relatedFound

/-! ## 시가: 구 시행령 제170조 제8항, 시행령 제98조 제3항, 제167조 제5항 -/

/-- `m`이 시가(적정 대가)다. -/
inductive Market (w : World) : Int → Prop
  /-- [법리 87누136·91누7637] 특수관계 없는 자와의 정상적인 거래의 가격. -/
  | comparable (m : Int) : m ∈ w.comparables → w.comparableFit m → Market w m
  /-- [법리 99두1731] 공신력 있는 감정기관의 감정가격. 비상장주식은 제외한다
  (상속세및증여세법 시행령 제49조 제1항 제2호, 2008두1849). -/
  | appraisal (m : Int) : m ∈ w.appraisals → w.asset ≠ .unlistedShare → Market w m
  /-- 상장주식: 시행령 제167조 제5항이 준용하는 상속세및증여세법 제60조 제1항 후문, 제63조. -/
  | listed (m : Int) : w.asset = .listedShare → w.listedValuation = some m → Market w m
  /-- 비상장주식: 상속세및증여세법 제60조 제3항, 제63조 제1항 제1호 다목의 보충적 평가. 시가를 산정하기 어려울 때만. -/
  | supplementary (m : Int) : w.asset = .unlistedShare → w.supplementaryValue = some m → w.marketHardToFind →
      Market w m

def Below (w : World) : Prop := ∃ m, Market w m ∧ w.price < m

def Above (w : World) : Prop := ∃ m, Market w m ∧ m < w.price

/-! ## 차액 기준: 시행령 제98조 제2항 단서, 제167조 제3항 단서(대통령령 제19890호) -/

/-- 차액 기준이 없는 시기. 구 제55조, 종합소득은 2007 과세기간 전, 양도는 2007. 2. 28. 전. -/
def NoThreshold (w : World) : Prop :=
  w.basis = .art55 ∨ w.basis = .art55Pre1982 ∨ (w.basis = .art41 ∧ Before w 20070101) ∨ Before w 20070228

/-- 시가와 거래가액의 차액이 3억원 이상이거나 시가의 5% 이상이다. -/
def GapOk (w : World) (m : Int) : Prop :=
  NoThreshold w ∨ 300000000 ≤ (w.price - m).natAbs ∨ m ≤ 20 * ((w.price - m).natAbs : Int)

/-! ## 거래 유형: 구 시행령 제111조 제2항, 시행령 제98조 제2항, 제167조 제3항 -/

def TypeMet (w : World) : Prop :=
  match w.basis, w.deal with
  -- 거래 유형 목록이 없던 때에는 부당하게 감소시킨 것 자체가 요건이다.
  | .art55Pre1982, _ => ¬ w.rational
  | _, .sale => ∃ m, Market w m ∧ w.price < m ∧ GapOk w m
  | _, .purchase => ∃ m, Market w m ∧ m < w.price ∧ GapOk w m
  | _, .provide => w.price = 0 ∨ ∃ m, Market w m ∧ w.price < m ∧ GapOk w m
  | _, .borrow => ∃ m, Market w m ∧ m < w.price ∧ GapOk w m
  -- 제5호(그 밖의 거래): 조세의 부담을 부당하게 감소시킨 것 자체가 요건이다.
  | _, .otherDeal => ¬ w.rational
  -- 증여 후 양도는 법 제101조 제2항(`GiftDenied`).
  | _, .giftThenResale => False
  -- 앞의 거래는 양도다. 저가양도 여부가 다툼이면 `.sale`로 적는다.
  | _, .saleDeemedGift => False

/-- 부당행위계산 부인(법 제55조 제1항, 제41조 제1항, 제101조 제1항)의 요건.
시행령(구 제111조 제2항, 제98조 제2항, 제167조 제3항)은 `TypeMet`의 거래에 해당하는 때를 곧
"조세의 부담을 부당하게 감소시킨 것으로 인정되는 때"로 정의하므로 부당성을 따로 전제로 받지 않는다.
조세회피 목적이나 경제적 손실은 요건이 아니다(91누7637, 2000두1799).
`art55Pre1982`에는 이 정의가 없어 부당성(`¬ rational`)이 따로 필요하다.
[법리] "경제적 합리성을 무시한 경우에 한한다"는 제한(95누8751, 2016두50686)은 담지 않는다. 합리성 자체가 다툼인
쟁점은 이 목표로 증명하지 않는다(rules_notes.md). -/
def Denied (w : World) : Prop := IncomeCovered w ∧ Related w ∧ TypeMet w

/-- 시행령 제167조 제6항(대통령령 제18173호부터): 개인과 법인 사이의 양도 대가가 법인세법 시행령 제89조의
시가이면 법 제101조 제1항을 적용하지 않는다. -/
def CorpPriceExempt (w : World) : Prop := ∃ c, w.corpMarketPrice = some c ∧ w.price = c

/-- 부인하지 못하는 사유. 본문 요건과 따로 둔다('없음'을 전제로 삼지 않는다). -/
def Excepted (w : World) : Prop :=
  -- 시행령 제98조 제2항 제2호 단서
  w.familyHome = true ∨
  -- 구 시행령 제111조 제2항 제2호 단서
  w.employeeHousingLoan = true ∨
  -- [법리 2004두1261] 공동사업장은 1거주자로 소득금액을 계산해 분배한다(법 제43조, 제87조)
  w.jointBusiness = true ∨
  -- [법리 2003두15287] 시가의 증명책임은 과세관청에 있다
  w.marketNotAsserted = true

/-! ## 증여 후 양도: 구 법 제55조 제2항, 법 제101조 제2항 (법률 제9897호 전) -/

/-- 증여일부터 재양도까지의 기간 요건(개월). 구 제55조 제2항·제101조 제2항: 2년(법률 제5191호 전),
3년(제5191호부터), 5년(제7837호, 2007. 1. 1. 이후 양도분). -/
def Window (w : World) (months : Nat) : Prop :=
  if w.basis = .art55 ∨ w.basis = .art55Pre1982 then months ≤ 24
  else match w.lawBefore with
    | some n => (n ≤ 5191 ∧ months ≤ 24) ∨
        (5191 < n ∧ n ≤ 9897 ∧ Before w 20070101 ∧ months ≤ 36) ∨
        (5191 < n ∧ n ≤ 9897 ∧ (∃ d, w.actDate = some d ∧ 20070101 ≤ d) ∧ months ≤ 60)
    | none => False

def GiftDenied (w : World) : Prop :=
  -- `.giftThenResale`은 실제 증여다. 증여의제만으로는 부족하다[법리 88누5228].
  w.deal = .giftThenResale ∧ Related w ∧
    (∃ n, w.resaleMonths = some n ∧ Window w n) ∧ w.giftToAvoid

/-! ## 산정 방법의 위법 -/

/-- 과세관청의 시가(임대료) 산정이 위법하다. -/
def ValuationDefective (w : World) : Prop :=
  -- [법리 87누136·87누499] 실제·적정 거래가격에 의하지 않고 곧바로 업무지시 산식으로 산출할 수 없다
  w.usedMethod = some .instructionFormula ∨
  -- [법리 85누353·86누863] 추계는 합리적인 방법에 따라야 한다
  ((w.usedMethod = some .buildingApportion ∨ w.usedMethod = some .indexedAuctionPrice) ∧
    ¬ w.methodReasonable) ∨
  -- 시행령 제167조 제5항 → 상속세및증여세법 제60조 제3항: 보충적 평가는 시가를 산정하기 어려울 때만
  (w.usedMethod = some .supplementary ∧ ∃ m ∈ w.comparables, w.comparableFit m)

/-! ## 평가의 기준시점 (2027-01에 더함) -/

/-- 감정가액이 거래 당시의 현황을 반영한다: 감정이 매매계약을 맺을 때와 같은 현황을 대상으로 했고, 계약일보다 늦지 않은 날의 가격이다.
[법리] 정상적인 거래인지는 거래 당시를 기준으로 판단한다(88누5273 s11). 그래서 현황이 바뀌기 전의 가격도, 대금을 확정한 뒤의 가격도 바로 쓸 수 없다
(같은 판결 s12는 대금 확정 뒤의 감정을 가격변동이 없었다는 증명 없이 쓴 것을 잘못이라고 했다).
현황이 언제 바뀌었는지 모르면 이 술어는 서지 않는다. 감정한 날과 계약한 날 사이의 시세 변동은 말하지 않는다. -/
def AppraisalFitsDeal (w : World) : Prop :=
  (∃ a c, w.appraisedAsOf = some a ∧ w.contractDate = some c ∧ a ≤ c) ∧
  ∃ b, w.changedBeforeContract = some b ∧ w.appraisedChanged = some b

/-- 순자산가액이 0원 이하이면 0원으로 본다는 규정(상속세및증여세법 시행령 제55조 제1항, 대통령령 제21292호)이 적용된다.
2009. 2. 4. 시행이고 부칙 제3조는 "이 영 시행 후 최초로 비상장주식을 평가하는 분부터" 적용한다고 정한다.
[법리] 평가기준일(양도일)이 시행 뒤인 경우를 말한다. 그 전의 양도에 대한 과세처분이 시행 뒤에 있었어도 적용되지 않는다(2014두44847 s62·s66).
규정이 없던 때에는 부수를 0원으로 볼 수 없다(같은 판결 s61). -/
def NetAssetFloor (w : World) : Prop := ∃ d, w.actDate = some d ∧ 20090204 ≤ d

/-! ## 기본값 -/

def World.base : World where
  basis := .art41
  lawBefore := none
  actDate := none
  income := .business
  deal := .otherDeal
  price := 0
  kin := none
  employeeOrDependent := false
  taxpayerRepresents := false
  taxpayerHolds := false
  groupBp := none
  familyHome := false
  jointBusiness := false
  employeeHousingLoan := false
  marketNotAsserted := false
  corpMarketPrice := none
  asset := .realEstate
  comparables := []
  appraisals := []
  listedValuation := none
  supplementaryValue := none
  usedMethod := none
  resaleMonths := none
  rational := True
  relatedFound := False
  comparableFit := fun _ => True
  marketHardToFind := False
  methodReasonable := True
  giftToAvoid := False

/-! ## 2027-01에 더한 규칙의 반례 시험 -/

/-- 대지가 된 뒤 1982. 7. 3.에 계약한 땅: 대지를 대상으로 한 6. 23. 현재의 감정은 맞고, 대지가 되기 전의 임야를 대상으로 한 감정이나 계약
뒤의 감정은 맞지 않는다. -/
def landDeal (a : Date) (changed : Bool) : World :=
  { World.base with
    contractDate := some 19820703, changedBeforeContract := some true, appraisedAsOf := some a, appraisedChanged := some changed }
example : AppraisalFitsDeal (landDeal 19820623 true) := ⟨⟨19820623, 19820703, rfl, rfl, by decide⟩, true, rfl, rfl⟩
example : ¬ AppraisalFitsDeal (landDeal 19820623 false) := by
  rintro ⟨-, b, h, k⟩; cases h; cases k
example : ¬ AppraisalFitsDeal (landDeal 19840614 true) := by
  rintro ⟨⟨a, c, ha, hc, h⟩, -⟩
  cases ha; cases hc; exact absurd h (by decide)
/-- 시행일 앞뒤. -/
example : NetAssetFloor { World.base with actDate := some 20090204 } := ⟨20090204, rfl, by decide⟩
example : ¬ NetAssetFloor { World.base with actDate := some 20090203 } := by
  rintro ⟨d, hd, h⟩; cases hd; exact absurd h (by decide)

end VJK.PIT.Unfair

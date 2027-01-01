import VerifiedJudgeKr.Basic

/-!
# 양도소득세 세율 구분의 적용 (명제 규칙)
소득세법 제104조(구 소득세법 제70조 제3항·제6항·제7항), 제104조의3, 제118조의5,
시행령 제168조(구 시행령 제121조의2), 제167조의3, 제168조의6, 제168조의14.

조문 원문은 싣지 않는다. 참조(경로·조문·시행일·sha256)는 `data/statutes/소득세법/` 아래 `index.tsv`와
`docs/pit104/rules.json`에, 개정 이력 표는 `docs/pit104/versions.md`에 있다.

질문: 과세관청이 적용한 세율 구분(`World.applied`)의 요건이 갖춰졌는가.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 날짜, 등기 명의, 주택 수 등 판결문의 인정사실 문장이 직접 말하는 것.
2. **평가적 원시 술어**(`World`의 `Prop` 필드와 `docs/pit104/rules.json`의 `evaluative` 목록):
   원자 사실로 풀지 못한 판단. 판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓸 수 있다.
3. **법령 규칙**(이 파일의 `def`): 조문을 옮긴 명제. 판례 법리에서 온 요건은 `[법리]`로 표시하고
   출처 판결을 `docs/pit104/rules.json`의 `doctrines`에 적는다.

판례 파일(`PIT/Rate/Cases/`)은 `Findings w`(인정사실)와 `Assessments w`(판단 전제)에서
`Applies w`(본문 요건 충족), `¬ Applies w`(본문 요건 불충족), `Excepted w`(단서·예외 해당)를 증명한다.
단서·예외가 없다는 것은 전제할 수 없으므로 `Applies`에는 넣지 않았다. 사람 검토 전이다.

날짜 계산: `Date`는 `YYYYMMDD` 자연수이고 n년 뒤 같은 날은 `+ n * 10000`, 다음 날은 달력 함수 `nextDay`로 센다.
조문 버전은 양도일(`transferDate`)과 부칙 적용례("시행 후 양도하는 분부터")로 고른다. 선고일은 쓰지 않는다.
-/

namespace VJK.PIT.Rate

/-! ## 원자 사실의 어휘 -/

/-- 단기보유 세율의 보유기간 구간(처분이 전제한 구간). -/
inductive Band
  /-- 1년 미만(제104조 제1항 제3호, 구 제2호). 따로 구간이 된 2002. 1. 1. 이후 양도분에만 쓴다. -/
  | under1y
  /-- 1년 이상 2년 미만(제104조 제1항 제2호, 구 제2호의2). -/
  | y1to2
  /-- 2년 미만 한 구간(구 제70조 제3항 제2호·제3호, 2001년까지의 제104조 제1항 제2호). -/
  | under2y
  deriving Repr, DecidableEq

/-- 처분(또는 경정청구 거부처분이 유지한 신고)이 적용한 세율 구분(사실). -/
inductive Applied
  /-- 미등기양도자산(제104조 제1항 제10호·제3항, 구 제1항 제3호, 구 제70조 제3항·제7항). -/
  | unregistered
  /-- 단기보유(제104조 제1항 제2호·제3호, 구 제70조 제3항). -/
  | shortTerm (b : Band)
  /-- 비사업용 토지(제104조 제1항 제8호, 구 제2호의7). -/
  | nonBusinessLand
  /-- 1세대 `n`주택 이상 중과(구 제104조 제1항 제2호의3·제2호의5, 제4항, 현행 제7항). `n`은 2 또는 3. -/
  | multiHouse (n : Nat)
  /-- 중소기업 주식의 낮은 세율이 아닌 주식 일반세율(제104조 제1항 제11호, 구 제4호). -/
  | shareGeneral
  /-- 국외자산인 주식의 세율(제118조의5 제1항 제3호). -/
  | foreignAsset
  deriving Repr, DecidableEq

/-- 양도자가 보유하다가 내놓은 자산(사실). -/
inductive Asset
  /-- 토지 또는 건물(제94조 제1항 제1호). -/
  | realEstate
  /-- 부동산을 취득할 수 있는 권리(제94조 제1항 제2호 가목: 분양권, 매수인의 지위 등). -/
  | acquireRight
  /-- 지상권·전세권·등기된 부동산임차권(제94조 제1항 제2호 나목·다목). -/
  | otherRealRight
  /-- 내국법인이 발행한 주식·출자지분(국외 시장에 상장되지 않은 것). -/
  | domesticShare
  /-- 외국법인이 발행한 주식, 국외 시장에 상장된 내국법인 주식(제118조의2 제3호, 시행령 제178조의2 제2항). -/
  | foreignShare
  | other
  deriving Repr, DecidableEq

/-- 양도 당시 양도자의 취득에 관한 등기 상태(사실). -/
inductive Reg
  /-- 양도자 명의로 취득 등기가 되어 있다. -/
  | own
  /-- 양도자의 취득에 관한 등기를 양도자가 정한 다른 사람(명의수탁자) 이름으로 해 두었다. -/
  | nominee
  /-- 양도자의 취득에 관한 등기가 없다(전 소유자나 그 수탁자 명의 그대로다). -/
  | absent
  deriving Repr, DecidableEq

/-- 매매계약상 매수인(수분양자)인 양도자가 한 일(사실). -/
inductive Buyer
  /-- 해당 없음. -/
  | na
  /-- 매수인의 지위를 그대로 둔 채 제3자와 다시 그 부동산의 매매계약을 맺었다. -/
  | kept
  /-- 매수인의 지위(매매계약상 권리의무)를 제3자에게 넘기고 그 계약관계에서 빠졌다. -/
  | left
  deriving Repr, DecidableEq

/-- 시행령 제168조 제1항(구 시행령 제121조의2) 각 호의 미등기양도 제외 자산. -/
inductive Exclusion
  /-- 제1호: 장기할부조건으로 취득했고 계약조건상 양도 당시 취득 등기가 불가능하다. -/
  | installment
  /-- 제2호: 법률의 규정 또는 법원의 결정으로 양도 당시 취득 등기가 불가능하다. -/
  | legalBar
  /-- 제3호: 비과세(교환·분합)·감면(8년 자경, 대토) 농지. -/
  | farmland
  /-- 제4호: 비과세 1세대 1주택으로서 건축허가를 받지 않아 등기가 불가능하다. -/
  | unpermittedHouse
  /-- 제5호: 상속등기를 하지 않은 자산을 공익사업 시행자에게 양도한다. -/
  | inheritedPublic
  /-- 제6호: 도시개발사업이 끝나지 않아 취득등기를 하지 않고 양도하는 토지. -/
  | urbanDev
  /-- 제7호: 건설사업자가 공사용역 대가로 취득한 체비지를 환지처분공고 전에 양도한다. -/
  | reservedLand
  deriving Repr, DecidableEq

/-- 토지의 지목·현황(제104조의3 제1항이 가르는 종류). -/
inductive LandUse
  | farmland
  | forest
  | pasture
  | other
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다. -/
structure World where
  -- 공통
  /-- 판결문이 "구 소득세법(… 법률 제n호로 개정되기 전의 것)"이라고 적은 n. 표기가 없으면 `none`. -/
  lawBefore : Option Nat
  /-- 양도일(양도소득세 납세의무 성립 기준). 판결문에 날짜가 없으면 `none`. -/
  transferDate : Option Date
  /-- 처분이 적용한 세율 구분. -/
  applied : Applied
  asset : Asset
  /-- 양도 자산이 주택(딸린 토지 포함) 또는 조합원입주권이다. 주택이면 `asset = .realEstate`,
  조합원입주권이면 `asset = .acquireRight`로 함께 적는다. -/
  housing : Bool
  -- 미등기양도자산
  reg : Reg
  buyer : Buyer
  /-- 양도(최종 매수인 앞 등기) 전에 양도자가 자기 매도인(분양자)에게 대금을 모두 치렀다. -/
  pricePaid : Bool
  /-- 잔금을 다 내기 전이라도 소유권이전등기를 먼저 넘겨주기로 하는 특약이 있었다. -/
  earlyRegClause : Bool
  -- 단기보유
  /-- 그 자산의 취득일. -/
  acqDate : Option Date
  /-- 상속받은 자산이면 피상속인이 그 자산을 취득한 날. 판결문에 상속 취득이라는 말이 없으면 `none`. -/
  decedentAcq : Option Date
  /-- 배우자 등 이월과세(제97조의2 제1항, 구 제97조 제4항) 증여자산이면 증여자가 취득한 날.
  판결문에 그런 말이 없으면 `none`. -/
  donorAcq : Option Date
  -- 비사업용 토지
  landUse : LandUse
  /-- 취득한 뒤 양도할 때까지 내내 농지 소재지에 거주하지 않았거나 스스로 경작하지 않았다. -/
  absenteeThroughout : Bool
  -- 1세대 다주택
  /-- 양도 당시 1세대가 소유한 주택 수(양도 주택 포함, 분양권 제외). -/
  houses : Option Nat
  /-- 1세대가 가진 분양권 각각의 취득일. 분양사업자에게서 분양받은 것은 분양계약일로 적는다
  ([법리] 청약당첨일이 아니다, 2024두54560). -/
  presaleContracts : List Date
  /-- 혼인한 날. -/
  marriageDate : Option Date
  /-- 양도일 현재 양도자의 배우자가 보유한 주택 수(시행령 제167조의3 제9항이 빼는 수). -/
  spouseHouses : Nat
  /-- 혼인한 날 현재 배우자가 보유하던 주택 수. -/
  spouseAtMarriage : Nat
  /-- 혼인한 뒤 양도 전에 새 주택을 취득했다. -/
  acquiredAfterMarriage : Bool
  /-- 양도 주택이 지정지역(2009. 3. 16.~2018. 3. 31.)·조정대상지역(2018. 4. 1.~)에 있다. -/
  inRegulatedArea : Option Bool
  -- 평가적 원시 술어
  /-- [평가] 양도 당시 1세대가 소유한 주택 가운데 시행령 제167조의3 제1항 제1호~제8호의2(장기임대주택 등)에
  해당하는 주택이 `k`개다. 어느 주택이 각 호에 해당하는지는 판단이다. -/
  excludedCount : Nat → Prop
  /-- [평가] 양도자가 그 양도에 적용되는 시행령이 정한 대주주다(시행령 제167조의8, 구 제157조). -/
  majorShareholder : Prop
  /-- [평가] 그 자산이 시행령 제168조 제1항(구 시행령 제121조의2)의 그 호가 정한 자산이다. -/
  excludedBy : Exclusion → Prop
  /-- [평가][법리] 애당초 그 자산의 취득에서 양도자에게 미등기양도를 통한 조세회피 목적이나
  전매이득 취득 등 투기 목적이 없다(94누8020, 2004두9494, 2011두7557). -/
  noEvasionPurpose : Prop
  /-- [평가][법리] 양도 당시 취득 등기를 하지 않은 책임을 양도자에게 추궁하는 것이 가혹하다(같은 판결). -/
  harshToBlame : Prop
  /-- [평가] 미등기양도자산의 중과세율을 피할 의도로 남은 잔금을 내지 않았다(2011두7557 s13). -/
  evasiveUnpaid : Prop
  /-- [평가] 소유기간 중 시행령 제168조의6이 정한 기간 동안 법 제104조의3 제1항 각 호의 토지에 해당한다
  (`absenteeThroughout`으로 풀리지 않는 경우: 임야·목장용지·그 밖의 토지, 기간 계산이 필요한 농지). -/
  itemPeriod : Prop
  /-- [평가][법리] 토지를 취득한 뒤 법령에 따라 사용이 금지 또는 제한되었다(시행령 제168조의14 제1항 제1호).
  토지의 용도에 따른 통상적인 제한을 넘어 특별히 사용이 제한된 경우이고, 본래 용도에 따른 사용의 제한
  여부를 원칙적인 기준으로 한다(2010두18543). -/
  useRestricted : Prop
  /-- [평가] 그 밖에 시행령 제168조의14·시행규칙 제83조의5가 정한 부득이한 사유가 있다(건축물의 멸실·철거 등).
  [법리] 피상속인이 보유하던 중에 생긴 사유도 상속인의 양도에 적용한다(2010두21020). -/
  otherExcuse : Prop
  /-- [평가] 위 사유로 비사업용 토지로 보지 않는 기간을 빼면 시행령 제168조의6의 기간 기준에 못 미친다
  (또는 시행령 제168조의14 제3항에 따라 비사업용 토지로 보지 않는다). -/
  periodShort : Prop
  /-- [평가] 양도한 주택 자체가 시행령 제167조의3 제1항 각 호(제10호 제외)의 제외 주택이다. -/
  transferredExcluded : Prop
  /-- [평가][법리] 혼인한 뒤 양도하기까지의 기간에 비추어 혼인으로 3주택 이상 보유자가 된 것이 일시적이다
  (2009두10840: 혼인한 지 10개월여 만에 양도). 혼인으로 3주택 이상이 되었는지는 `MarriageTransient`가 사실로 따진다. -/
  marriageTransient : Prop
  /-- [평가][법리] 주거를 옮기려고 대체주택을 취득한 것으로서 투기 목적이 없고, 대체주택 취득 뒤 종전주택을
  양도하기까지 걸린 기간이 사회통념상 일시적이다(2010두27806). -/
  replacementTransient : Prop
  /-- [평가] 주식 발행법인이 그 양도에 적용되는 시행령이 정한 중소기업이다
  (시행령 제167조의8, 구 제167조의2 등. 판정 기준과 기준일은 판마다 달라 규칙으로 옮기지 않았다). -/
  sme : Prop
  -- 2027-01 규칙 추가. 기본값은 "모름"이다.
  /-- 양도 자산이 권리로 취득한 뒤 완성된 건물이면, 그 권리의 대금을 다 치른 날과 건물이 완성되어 사용승인을 받은 날. -/
  rightSettled : Option Date := none
  completedDay : Option Date := none
  /-- 양도 자산이 실제로 경작에 쓰이는 농지다(취득부터 양도까지). -/
  farmedLand : Option Bool := none
  /-- 농지가 특별시·광역시(군 제외)·시지역(읍·면 제외)의 도시지역(녹지지역·개발제한구역 제외)에 편입된 날. -/
  urbanDay : Option Date := none
  /-- 주식 발행법인이 중소기업 기준을 넘어 중소기업에 해당하지 않게 된 연도(규모의 확대로). -/
  smeOutgrownYear : Option Nat := none
  /-- 중소기업 기준을 넘은 뒤 유예기간 중에 그 법인이 다른 기업을 흡수합병했다. -/
  graceMerged : Option Bool := none
  /-- [평가] 그때 흡수합병한 상대 기업은 중소기업이다. -/
  mergedFirmIsSme : Prop := False
  /-- 주식 양도일이 속하는 사업연도(역년). -/
  shareYear : Option Nat := none
  /-- 1세대가 가진 두 주택이 서로 다른 시·군에 있다(거짓이면 같은 시·군에 있다). -/
  otherCity : Option Bool := none
  /-- [평가] 취학·근무상의 형편·질병의 요양 등 부득이한 사유로 주거를 옮기려고 그 주택을 취득했다. -/
  forcedMove : Prop := False
  -- 2027-01 강도 점검에서 더한 사실. 기본값은 "모름"이다.
  /-- 매수인이 자기 매도인에게 대금을 다 치르기 전에, 자기가 매도인이 되어 제3자에게 그 부동산을 판다는 매매계약을 맺었다. -/
  resoldAsSeller : Option Bool := none
  /-- 그 뒤 매수인이 자기 매매계약에 기한 잔금을 자기 매도인에게 직접 치렀다. -/
  paidOwnSeller : Option Bool := none
  /-- 계약금·중도금 전부와 잔금의 일부까지 치러 잔금 일부만 남아 있었다. -/
  mostlyPaid : Option Bool := none
  /-- 건물의 소유권보존등기까지 마쳐져, 남은 잔금만 내면 바로 넘겨받을 수 있었다. -/
  readyOnBalance : Option Bool := none
  /-- 전매이득을 취득할 목적으로 그 자산을 취득했다. -/
  resalePurpose : Option Bool := none
  /-- 취득 등기를 하지 못한 까닭이 그 땅이 농지여서 취득자가 농지 취득의 제한을 받는 데 있었다. -/
  farmlandBar : Option Bool := none
  /-- 취득 등기를 하지 않은 채 그 땅을 나누어 일부를 다른 사람에게 파는 등 소유자로 행세했다. -/
  soldPartUnregistered : Option Bool := none
  /-- [평가] 취득한 뒤 자기 이름으로 소유권이전등기를 할 수 있었다. -/
  couldRegister : Prop := False
  /-- 권리로 취득한 건물이면, 양도자가 기존 주택을 재건축조합에 내놓은 원조합원이다(거짓이면 조합원에게서 수분양권을 산 승계조합원이다). -/
  originalMember : Option Bool := none
  /-- 토지가 도시개발구역으로 지정·고시되었다. -/
  devZone : Option Bool := none
  /-- 소유하는 동안 그 땅의 형질을 바꾸거나 건축물을 지으려는 시도를 했다. -/
  convertAttempt : Option Bool := none
  /-- 도시개발사업의 환지예정지로 지정되어 그때부터는 사업용이 아니게 쓴 것을 탓할 수 없다고 볼 여지가 있는 날. -/
  replotDay : Option Date := none
  /-- 주식 발행법인의 주된 영업이 판매자와 소비자 사이의 온라인 소매를 수수료를 받고 중개하는 것이다. -/
  onlineRetailBroker : Option Bool := none
  /-- 양도일이 속하는 사업연도의 직전 사업연도(종료일 현재)의 상시 근로자 수. -/
  staffPrior : Option Nat := none
  /-- 그 법인에 중소기업기본법령의 다른 기준(자산총액 상한, 소유·경영의 독립성)에 어긋나는 사정이 있다. -/
  smeOtherBar : Option Bool := none
  /-- 내국법인이 발행한 비상장주식을 예탁결제원에 인도하여 해외 예탁기관 이름의 계좌에 예탁했다. -/
  depositedAbroad : Option Bool := none
  /-- 그 해외 예탁기관이 예탁된 주식을 원주로 주식예탁증서를 발행하여 해외 인수단에 직접 넘겼다. -/
  drByDepositary : Option Bool := none

/-! ## 조문 버전

양도소득 개정규정의 일반 적용례는 "시행 후 양도하는 분부터"이므로 양도일로 가른다(`docs/pit104/versions.md`).
"구 소득세법(… 제n호로 개정되기 전의 것)" 표기는 그 개정이 아직 적용되지 않았다는 것(상한)만 알려 주고,
어떤 규정이 이미 시행되었다는 것(하한)은 알려 주지 않으므로 `Before`에서만 쓴다. -/

/-- 양도일이 `d` 이후다. 양도일이 판결문에 없으면 성립하지 않는다. -/
def Since (w : World) (d : Date) : Prop :=
  match w.transferDate with
  | some t => d ≤ t
  | none => False

/-- 양도일이 `d` 전이다. -/
def Until (w : World) (d : Date) : Prop :=
  match w.transferDate with
  | some t => t < d
  | none => False

/-- 양도일 `d`부터 적용되는 법률 개정 `amend`(공포번호)가 아직 적용되지 않는다.
양도일이 없으면 판결문의 "제n호로 개정되기 전의 것" 표기로 본다. -/
def Before (w : World) (d : Date) (amend : Nat) : Prop :=
  match w.transferDate with
  | some t => t < d
  | none =>
    match w.lawBefore with
    | some n => n ≤ amend
    | none => False

/-! ## 미등기양도자산: 제104조 제3항, 시행령 제168조 (구 법 제70조 제7항, 구 시행령 제121조의2) -/

/-- [법리 buyer_kept] 대금을 청산하지 않은 매수인이 자기 매매계약상 매수인의 지위를 그대로 지닌 채 부동산을 다시 팔았다
(부동산의 양도다). 자기가 매도인이 되어 제3자와 매매계약을 맺고, 그 뒤 자기 매매계약에 기한 잔금을 자기 매도인에게
직접 치렀으면 지위를 지닌 것이다(2013두10519 s12~s14). -/
def KeptPosition (w : World) : Prop :=
  w.resoldAsSeller = some true ∧ w.paidOwnSeller = some true

/-- 제94조 제1항 제1호·제2호(구 제23조 제1항 제1호·제2호)의 자산이다.
[법리] 대금을 청산하지 않은 매수인이 매수인의 지위를 유지한 채 제3자와 다시 매매계약을 맺으면 부동산의 양도이고,
지위를 넘기고 계약관계에서 빠지면 부동산을 취득할 수 있는 권리의 양도다(2013두10519). 어느 쪽이든 이 자산이다. -/
def Covered (w : World) : Prop :=
  w.asset = .realEstate ∨ w.asset = .acquireRight ∨ w.asset = .otherRealRight ∨
    w.buyer = .kept ∨ w.buyer = .left ∨ KeptPosition w

/-- 그 자산의 취득에 관한 등기를 했다(제104조 제3항 본문, 구 제70조 제7항 본문의 반대).
[법리] 명의신탁으로 수탁자 이름의 소유권이전등기를 해 둔 것도 등기이므로 미등기가 아니다
(85누310, 86누232, 86누914, 89누8057). -/
def Registered (w : World) : Prop :=
  w.reg = .own ∨ w.reg = .nominee

/-- [법리 reg_feasible_special] 계약금과 중도금뿐 아니라 잔금의 상당 부분까지 치러 잔금 일부만 내면 바로 취득 등기를 할 수 있는데도
중과세율을 피할 의도 등으로 내지 않은 채 권리를 넘겼으면, 등기가 불가능했다고 할 수 없다(2011두7557 s11). -/
def RegFeasible (w : World) : Prop :=
  w.mostlyPaid = some true ∧ w.readyOnBalance = some true ∧ w.evasiveUnpaid

/-- [법리 buyer_position] 취득에 관한 등기 자체가 불가능하다: 대금을 청산하지 않은 매수인이 매수인의 지위를 제3자에게 넘기고
계약관계에서 빠졌고, 잔금 완납 전 등기를 먼저 넘겨주기로 한 특약 등 특별한 사정이 없다
(2013두10519, 2011두7557; 두 판결이 2010두23408을 인용한다). -/
def RegImpossible (w : World) : Prop :=
  w.buyer = .left ∧ w.pricePaid = false ∧ w.earlyRegClause = false ∧ ¬ RegFeasible w

/-- 미등기양도자산의 본문 요건(제104조 제3항 본문; 1979. 1. 1. 이후 양도분, 법률 제3098호).
[법리 expropriation_is_transfer] 여기의 양도에는 수용 같은 강제양도도 들어간다(94누8020 s9, 95누13890, 2010두18536). 수용된 자산은
수용된 날을 `transferDate`로 적는다.
단서(`UnregExcepted`)는 따로 둔다. -/
def Unregistered (w : World) : Prop :=
  Since w 19790101 ∧ Covered w ∧ ¬ Registered w ∧ ¬ RegImpossible w

/-- 시행령 제168조 제1항(구 시행령 제121조의2) 각 호가 그 양도일에 있었다.
제4호는 대통령령 제9698호(1980. 1. 1.), 제5호는 제16664호(2000. 1. 1.)로 신설되어 제28637호(2018. 2. 13.)로 삭제,
제6호·제7호는 제22034호(2010. 2. 18.) 신설. 시행령 부칙 적용례는 확인하지 못해 시행일을 양도일 경계로 두었다. -/
def ExclusionInForce (w : World) : Exclusion → Prop
  | .installment | .legalBar | .farmland => Since w 19790101
  | .unpermittedHouse => Since w 19800101
  | .inheritedPublic => Since w 20000101 ∧ Until w 20180213
  | .urbanDev | .reservedLand => Since w 20100218

/-- 시행령 제168조 제1항 제2호(구 시행령 제121조의2 제2호)의 제외: 법률의 규정에 의하여 양도 당시 취득 등기가 불가능하다.
[법리 relative_bar] 법률상 일반적으로 등기를 제한·금지한 경우를 말하고, 농지 소재지에 살지 않는 비농민의 농지 취득 제한 같은
상대적 불능은 들지 않는다(94누8020 s11). -/
def LegalBarExcepted (w : World) : Prop :=
  ExclusionInForce w .legalBar ∧ w.excludedBy .legalBar ∧ w.farmlandBar ≠ some true

/-- [법리 unavoidable] 애당초 취득에 조세회피·전매이득 취득 등 투기 목적이 없고 등기를 하지 않은 책임을 추궁하는 것이 가혹한
부득이한 사정이 있으면 각 호에 준하여 제외한다(94누8020, 2004두9494, 2011두7557). 전매이득을 얻으려고 취득했으면 들지 않는다.
[법리 title_left_behind] 자기 이름으로 등기할 수 있었는데도 명의를 남겨 둔 채 일부를 나누어 파는 등 소유자로 행세해 왔으면
부득이한 사정이 있다고 할 수 없다(2004두9494 s11·s12). -/
def UnavoidableExcepted (w : World) : Prop :=
  w.noEvasionPurpose ∧ w.harshToBlame ∧ w.resalePurpose ≠ some true ∧
    ¬ (w.couldRegister ∧ w.soldPartUnregistered = some true)

/-- 미등기양도자산에서 제외된다(제104조 제3항 단서, 시행령 제168조 제1항 각 호; 구 제70조 제7항 단서, 구 시행령 제121조의2).
제2호는 `LegalBarExcepted`, 각 호에 준하는 부득이한 사정은 `UnavoidableExcepted`다. -/
def UnregExcepted (w : World) : Prop :=
  (∃ e, e ≠ .legalBar ∧ ExclusionInForce w e ∧ w.excludedBy e) ∨ LegalBarExcepted w ∨ UnavoidableExcepted w

/-! ## 단기보유: 제104조 제1항 제2호·제3호, 제2항 (구 법 제70조 제3항·제6항) -/

/-- 그 해 그 달의 날수(달력). -/
def daysIn (y m : Nat) : Nat :=
  if m = 2 then (if (y % 4 = 0 ∧ y % 100 ≠ 0) ∨ y % 400 = 0 then 29 else 28)
  else if m = 4 ∨ m = 6 ∨ m = 9 ∨ m = 11 then 30
  else 31

/-- `YYYYMMDD` 날짜의 다음 날(달력). 예: `nextDay 19890531 = 19890601`. -/
def nextDay (d : Date) : Date :=
  if d % 100 < daysIn (d / 10000) (d / 100 % 100) then d + 1
  else if d / 100 % 100 < 12 then (d / 10000) * 10000 + (d / 100 % 100 + 1) * 100 + 1
  else (d / 10000 + 1) * 10000 + 101

/-- 보유기간(취득일 `a`부터 양도일 `t`까지)이 `n`년 미만이다(제104조 제2항 본문, 구 제70조 제6항 본문).
[법리 first_day_counted] 이 규정은 국세기본법 제4조의 "특별한 규정"이어서 민법의 초일불산입이 배제되고 취득일을 기산일로 한다
(91누8548). 취득일을 넣어 세면 `n`년은 `n`년 뒤 같은 날의 전날에 차므로, 양도일 다음 날이 `n`년 뒤 같은 날보다
앞서야 `n`년 미만이다. 2월 29일 취득이면 `a + n * 10000`이 달력에 없는 날일 수 있는데, 그때는 2월 28일까지
보유해야 `n`년 이상이 된다(그 달의 말일에 기간이 찬다). -/
def HeldUnder (n : Nat) (a t : Date) : Prop :=
  nextDay t < a + n * 10000

/-- 보유기간이 `n`년 이상이다(`HeldUnder`의 반대: 취득일을 넣어 세어 `n`년 뒤 같은 날의 전날까지 보유). -/
def HeldAtLeast (n : Nat) (a t : Date) : Prop :=
  a + n * 10000 ≤ nextDay t

/-- 보유기간의 기산일(제104조 제2항, 구 제70조 제6항).
상속받은 자산은 피상속인의 취득일(구 제70조 제6항 단서, 법률 제3175호, 1980. 1. 1. 이후 양도분),
이월과세 증여자산은 증여자의 취득일(법률 제5191호, 1997. 1. 1. 이후), 그 밖에는 그 자산의 취득일. -/
def holdStart (w : World) (t : Date) : Option Date :=
  match w.decedentAcq with
  | some p => if 19800101 ≤ t then some p else w.acqDate
  | none =>
    match w.donorAcq with
    | some p => if 19970101 ≤ t then some p else w.acqDate
    | none => w.acqDate

/-- 그 양도일에 그 보유기간 구간의 단기보유 세율이 있고 보유기간이 그 구간에 든다(`docs/pit104/versions.md` §2).
* 2년 미만 한 구간: 1979. 1. 1.(법률 제3098호)~2001. 12. 31. 이 기간의 처분은 1년 미만을 전제했더라도 이 구간으로 적는다.
* 1년 미만: 2002. 1. 1.부터 따로 구간(법률 제6557호).
* 1년 이상 2년 미만: 2004. 1. 1.부터(제7006호). 주택·조합원입주권은 2014. 1. 1.~2021. 5. 31. 이 구간이 없다
  (제12169호, 제17477호). -/
def BandMet (b : Band) (housing : Bool) (a t : Date) : Prop :=
  match b with
  | .under2y => 19790101 ≤ t ∧ t < 20020101 ∧ HeldUnder 2 a t
  | .under1y => 20020101 ≤ t ∧ HeldUnder 1 a t
  | .y1to2 => 20040101 ≤ t ∧ (housing = false ∨ t < 20140101 ∨ 20210601 ≤ t) ∧
      HeldAtLeast 1 a t ∧ HeldUnder 2 a t

/-- 단기보유 세율 구분의 요건(제104조 제1항 제2호·제3호, 구 제70조 제3항). -/
def ShortTerm (w : World) (b : Band) : Prop :=
  Covered w ∧ ∃ a t, w.transferDate = some t ∧ holdStart w t = some a ∧ BandMet b w.housing a t

/-! ## 비사업용 토지: 제104조 제1항 제8호(구 제2호의7), 제104조의3, 시행령 제168조의6·제168조의14 -/

/-- 농지로서 소유자가 농지 소재지에 거주하지 않거나 자기가 경작하지 않는다(제104조의3 제1항 제1호 가목).
취득부터 양도까지 내내 그러했으면 그 기간이 소유기간 전부이므로 시행령 제168조의6 각 호의
"초과하는 기간" 기준을 모두 넘는다. -/
def FarmAbsentee (w : World) : Prop :=
  w.landUse = .farmland ∧ w.absenteeThroughout = true

/-- 비사업용 토지의 본문 요건(제104조의3 제1항). 법률 제7837호: 제104조의3은 2006. 1. 1. 시행,
60% 세율(제104조 제1항 제2호의7)은 2007. 1. 1. 이후 양도분. 2006년 양도분은 이 구분으로 실지거래가액 과세만 했다.
부득이한 사유(제104조의3 제2항)는 `NonBizExcepted`에 따로 둔다. -/
def NonBusiness (w : World) : Prop :=
  Since w 20060101 ∧ w.asset = .realEstate ∧ (FarmAbsentee w ∨ w.itemPeriod)

/-- 달력 날짜의 일련번호(그레고리력). 두 날짜 사이의 일수를 세는 데 쓴다. -/
def dayNo (d : Date) : Nat :=
  let y := if d / 100 % 100 ≤ 2 then d / 10000 - 1 else d / 10000
  let m := if d / 100 % 100 ≤ 2 then d / 100 % 100 + 9 else d / 100 % 100 - 3
  365 * y + y / 4 - y / 100 + y / 400 + (153 * m + 2) / 5 + d % 100

/-- 재촌·자경하지 않은 농지가, 환지예정지로 지정된 날부터 양도일까지를 빼고 세어도 시행령 제168조의6 제1호(소유기간 5년 이상)의
기간 기준을 모두 넘는다(2015. 2. 3. 개정 뒤의 판, 2016년 양도분): 양도일 직전 5년 중 2년, 직전 3년 중 1년, 소유기간의 100분의 40을
각각 넘는다. 기간은 일수로 센다. 2023두34637 s48이 한 계산이다. -/
def FarmPeriodMet (w : World) : Prop :=
  FarmAbsentee w ∧ ∃ a r t, w.acqDate = some a ∧ w.replotDay = some r ∧ w.transferDate = some t ∧
    20160101 ≤ t ∧ t < 20170101 ∧ a + 50000 ≤ t ∧ a ≤ r ∧ r ≤ t ∧
    dayNo (t - 30000) - dayNo (t - 50000) < dayNo r - dayNo (t - 50000) ∧
    dayNo (t - 20000) - dayNo (t - 30000) < dayNo r - dayNo (t - 30000) ∧
    2 * (dayNo t - dayNo a) < 5 * (dayNo r - dayNo a)

/-- 법령에 따라 사용이 금지·제한된 토지여서 부득이한 사유가 있다(시행령 제168조의14 제1항 제1호).
[법리 use_restricted] 토지의 용도에 따른 통상적인 제한을 넘어 특별히 사용이 제한된 토지를 말하고, 본래 용도에 따른 사용의 제한 여부를
원칙적인 기준으로 하되 취득 목적·실제 이용현황·용도변경 가능성을 함께 본다(2010두18543, 2011두14425, 2023두34637).
[법리 dev_zone_farming] 현황도 공부도 농지인 땅이 도시개발구역으로 지정되어 건축이 제한되었다는 것만으로는, 다른 용도로 바꾸려는
시도가 없었던 이상 본래 용도인 경작이 제한된 것이 아니다(도시개발법 시행령 제16조 제3항, 2023두34637 s42~s45). -/
def RestrictedExcuse (w : World) : Prop :=
  w.useRestricted ∧ ¬ (w.landUse = .farmland ∧ w.devZone = some true ∧ w.convertAttempt = some false)

/-- 부득이한 사유로 비사업용 토지로 보지 않는다(제104조의3 제2항, 시행령 제168조의14, 시행규칙 제83조의5).
사유가 있고, 그 사유로 빼는 기간 때문에 기간 기준에 못 미쳐야 한다. -/
def NonBizExcepted (w : World) : Prop :=
  (RestrictedExcuse w ∨ w.otherExcuse) ∧ w.periodShort

/-! ## 1세대 다주택 중과: 구 제104조 제1항 제2호의3·제2호의5, 제4항, 현행 제7항, 시행령 제167조의3 -/

/-- 주택 수에 넣는 것의 합. 분양권은 2021. 1. 1. 이후 양도분부터, 2021. 1. 1. 이후 취득한 것만 수에 넣는다
(법률 제17477호 부칙 제1조·제2조·제4조).
[법리 presale_contract_date] 분양권은 청약당첨일이 아니라 분양계약일부터 보유한 것으로 본다(2024두54560).
분양권은 "공급계약을 통하여 주택을 공급받는 자로 선정된 지위"다(제88조 제10호). -/
def units (w : World) (h : Nat) (t : Date) : Nat :=
  h + (if 20210101 ≤ t then
    (w.presaleContracts.filter (fun c => decide (20210101 ≤ c ∧ c ≤ t))).length else 0)

/-- 그 양도일에 `n`주택 중과 규정이 있었다(`docs/pit104/versions.md` §4).
* 3주택: 2004. 1. 1.(법률 제7006호)~2009. 3. 15., 그 뒤는 지정지역(제9672호)·조정대상지역(제15225호, 2018. 4. 1.)만.
* 2주택: 2007. 1. 1.(제7837호)~2008. 12. 31., 2018. 4. 1.부터 조정대상지역만. -/
def MultiInForce (n : Nat) (t : Date) (area : Option Bool) : Prop :=
  (n = 3 ∧ ((20040101 ≤ t ∧ t < 20090316) ∨ (20090316 ≤ t ∧ area = some true))) ∨
  (n = 2 ∧ ((20070101 ≤ t ∧ t < 20090101) ∨ (20180401 ≤ t ∧ area = some true)))

/-- 1세대 `n`주택 이상에 해당하는 주택의 양도다(시행령 제167조의3 제1항 본문: 주택을 `n`개 이상 소유한
1세대가 소유하는 주택). 중과 대상은 주택(딸린 토지 포함)이므로 조합원입주권의 양도는 들지 않는다.
각 호의 제외 주택과 주택 수 계산 특례는 `MultiExcepted`에 따로 둔다. -/
def MultiHouse (w : World) (n : Nat) : Prop :=
  w.asset = .realEstate ∧ w.housing = true ∧ ∃ h t, w.houses = some h ∧ w.transferDate = some t ∧
    MultiInForce n t w.inRegulatedArea ∧ n ≤ units w h t

/-- 혼인 합가 특례(시행령 제167조의3 제9항, 대통령령 제23588호 신설, 2012. 2. 2. 시행, 부칙 제2조 제2항:
시행 후 최초로 양도하는 분부터): 혼인으로 1세대 3주택 이상이 된 경우 혼인한 날부터 5년 이내에 양도하면
양도일 현재 배우자가 보유한 주택 수를 뺀다. 단서: 혼인 뒤 새 주택을 취득하면 그 뒤의 양도에는 적용하지 않는다.
제9항은 3주택 규정이므로 `n = 3`만 다룬다. "5년 이내"의 끝날은 넣지 않고 좁게 두었다. -/
def MarriageDeduct (w : World) (n : Nat) : Prop :=
  n = 3 ∧ ∃ h m t, w.houses = some h ∧ w.marriageDate = some m ∧ w.transferDate = some t ∧
    20120202 ≤ t ∧ m ≤ t ∧ t < m + 50000 ∧ w.acquiredAfterMarriage = false ∧
    1 ≤ w.spouseHouses ∧ h < 3 + w.spouseHouses

/-- [법리 marriage_transient] 혼인으로 일시적으로 3주택자가 된 경우에는 위 특례 신설 전에도 3주택 중과세율을 적용할 수 없다
(2009두10840). 혼인한 뒤의 양도이고, 혼인 당시 배우자의 주택을 빼면 3주택에 못 미쳐야 한다(혼인으로 3주택 이상이 됨).
"일시적"인지는 판단 전제다. 판결은 3주택 중과만 말하므로 `n = 3`만 다룬다. -/
def MarriageTransient (w : World) (n : Nat) : Prop :=
  n = 3 ∧ ∃ h m t, w.houses = some h ∧ w.marriageDate = some m ∧ w.transferDate = some t ∧ m ≤ t ∧
    1 ≤ w.spouseAtMarriage ∧ h < 3 + w.spouseAtMarriage ∧ w.marriageTransient

/-- [법리] 장기임대주택 등 제외 주택을 빼고 2주택이 되었더라도 주거 이전을 위한 대체주택 취득으로서 투기 목적이 없고
종전주택 양도까지의 기간이 사회통념상 일시적이면 3주택 중과를 할 수 없다(2010두27806). -/
def ReplacementTransient (w : World) (n : Nat) : Prop :=
  n = 3 ∧ (∃ h k, w.houses = some h ∧ w.excludedCount k ∧ h = k + 2) ∧ w.replacementTransient

/-- 다주택 중과에서 빠진다.
* 양도 주택이 시행령 제167조의3 제1항 각 호의 제외 주택이다.
* 제10호: 제외 주택을 빼고 1개의 주택만 소유한다(양도 주택은 제외 주택이거나 그 일반주택이다).
* 제9항 혼인 합가 특례, [법리] 혼인으로 인한 일시적 3주택, [법리] 대체주택 취득으로 인한 일시적 2주택. -/
def MultiExcepted (w : World) (n : Nat) : Prop :=
  w.transferredExcluded ∨ (∃ h k, w.houses = some h ∧ w.excludedCount k ∧ h = k + 1) ∨
    MarriageDeduct w n ∨ MarriageTransient w n ∨ ReplacementTransient w n

/-! ## 주식: 제104조 제1항 제11호(구 제4호, 구 법 제70조 제3항 제5호), 제118조의5 -/

/-- 주식 발행법인이 중소기업 유예기간에 있어 중소기업 주식의 낮은 세율(10%)이 적용된다.
* 양도일이 속하는 사업연도의 직전 사업연도 종료일 현재 중소기업인지로 정한다(구 소득세법 시행령 제167조의8, 2008. 12. 31. 개정 전).
* 규모의 확대로 중소기업에 해당하지 않게 되면 그 다음 연도부터 3년간은 중소기업으로 본다(구 중소기업기본법 제2조 제3항 본문).
* [법리 grace_not_lost_by_merger] 단서(합병 등으로 해당하지 않게 된 경우)는 중소기업이 그 사유로 중소기업에 해당하지 않게 된 경우의 규정이므로, 이미 유예기간에
  있는 기업이 다른 중소기업을 흡수합병해도 유예가 실효되지 않는다(2012두17520 s11·s12). 판결은 중소기업을 합병한 경우만 말하므로
  중소기업 외의 기업과 합병한 경우는 넣지 않는다. -/
def GraceLowRate (w : World) : Prop :=
  (w.graceMerged = some false ∨ (w.graceMerged = some true ∧ w.mergedFirmIsSme)) ∧
    ∃ o y, w.smeOutgrownYear = some o ∧ w.shareYear = some y ∧ 2000 ≤ o ∧ y ≤ 2008 ∧ o < y - 1 ∧ y - 1 ≤ o + 3

/-- 온라인 소매를 중개하는 법인이 중소기업의 규모 기준에 든다(구 소득세법 시행령 제167조의8, 구 중소기업기본법 시행령 제3조 제1호
[별표 1], 2009. 3. 25. 개정 전): 직전 사업연도 종료일 현재 통신판매업(5281)의 상시 근로자가 200명 미만이다.
[법리 broker_classed_as_retail] 수수료를 받고 활동하는 단위는 자기계정으로 활동하는 단위와 같은 항목에 분류하므로, 온라인 소매의 중개를
주로 하는 회사의 업종은 상품중개업(5110)이 아니라 통신판매업이다(2013두1812 s21·s26).
중소기업이려면 자산총액 상한, 소유·경영의 독립성 기준(제3조 제1호 단서·제2호)에도 맞아야 한다. 어긋나는 사정이 있으면 들지 않는다. -/
def OnlineBrokerSme (w : World) : Prop :=
  w.onlineRetailBroker = some true ∧ (∃ n, w.staffPrior = some n ∧ n < 200) ∧
    Since w 20010101 ∧ Until w 20090325 ∧ w.smeOtherBar ≠ some true

/-- 주식 발행법인이 그 양도에 적용되는 중소기업이다: 판단 전제로 받은 것, 온라인 소매 중개 법인의 규모 기준, 유예기간. -/
def SmeShare (w : World) : Prop :=
  w.sme ∨ OnlineBrokerSme w ∨ GraceLowRate w

/-- 중소기업 주식의 낮은 세율(10%)이 적용된다(구 제104조 제1항 제4호 나목, 현행 제11호 나목 1)).
법률 제13558호(2016. 1. 1. 이후 양도분)부터는 대주주가 아닌 자가 양도하는 경우만이다. -/
def LowRateShare (w : World) : Prop :=
  SmeShare w ∧ (Before w 20160101 13558 ∨ ¬ w.majorShareholder)

/-- 주식 일반세율(20%)의 요건: 내국법인 주식이고(1991. 1. 1. 이후 양도분, 법률 제4281호) 낮은 세율 대상이 아니다. -/
def ShareGeneral (w : World) : Prop :=
  w.asset = .domesticShare ∧ Since w 19910101 ∧ ¬ LowRateShare w

/-- [법리 depositary_receipt] 내국법인의 비상장주식을 해외 예탁기관 이름으로 예탁하고 그 예탁기관이 이를 원주로 주식예탁증서를 발행해
해외 인수단에 직접 넘긴 경우, 주주가 양도한 자산은 주식예탁증서가 아니라 그 국내 주식이다(2011두18557 s26). -/
def SoldUnderlyingShare (w : World) : Prop :=
  w.depositedAbroad = some true ∧ w.drByDepositary = some true

/-- 국외자산인 주식의 세율(제118조의5 제1항 제3호)의 요건: 양도한 자산이 제118조의2 제3호의 국외자산이다
(외국법인 주식, 외국 시장에 상장된 내국법인 주식: 시행령 제178조의2 제2항). `asset`은 양도자가 내놓은 자산으로 적고,
주식예탁증서의 기초가 된 국내 주식을 내놓은 경우(`SoldUnderlyingShare`)는 들지 않는다. -/
def ForeignShare (w : World) : Prop :=
  w.asset = .foreignShare ∧ ¬ SoldUnderlyingShare w

/-! ## 결론 -/

/-- 처분이 적용한 세율 구분의 본문 요건을 갖췄다. 법원이 그 구분의 적용을 적법하다고 본 쟁점은 `Applies w`를,
본문 요건이 빠져 위법하다고 본 쟁점은 `¬ Applies w`를, 단서·예외로 위법하다고 본 쟁점은 `Excepted w`를 증명한다.
단서·예외가 없다는 것은 판결문에 문장이 없는 한 전제할 수 없으므로 여기에 넣지 않는다. -/
def Applies (w : World) : Prop :=
  match w.applied with
  | .unregistered => Unregistered w
  | .shortTerm b => ShortTerm w b
  | .nonBusinessLand => NonBusiness w
  | .multiHouse n => MultiHouse w n
  | .shareGeneral => ShareGeneral w
  | .foreignAsset => ForeignShare w

/-- 처분이 적용한 세율 구분의 단서·예외에 해당한다. -/
def Excepted (w : World) : Prop :=
  match w.applied with
  | .unregistered => UnregExcepted w
  | .nonBusinessLand => NonBizExcepted w
  | .multiHouse n => MultiExcepted w n
  | _ => False

/-! ## 2027-01 규칙 추가

조문·판례가 요건을 달리 채우는 경우를 따로 둔다. -/

/-- 권리로 취득한 건물의 취득일이 `d`다: 대금을 청산한 날까지 목적물이 완성되지 않았으면 완성된 날(구 소득세법 시행령
제162조 제2항, 2007. 10. 17. 판까지 같은 문언).
[법리 successor_member_holding] 재건축 조합원에게서 수분양권을 사서 완공된 주택을 양도하면 양도 자산은 신축주택이므로 보유기간은 신축주택의 취득일부터
센다. 환지·원조합원에 관한 규정(제162조 제3항, 제166조 제5항)은 승계조합원에게 미치지 않는다(2010두12033 s11·s14). 그래서 원조합원이 아니라 승계조합원인 경우만 말한다. -/
def CompletionStart (w : World) (d : Date) : Prop :=
  w.originalMember = some false ∧ ∃ s, w.rightSettled = some s ∧ w.completedDay = some d ∧ s < d

/-- 권리로 취득해 완성된 건물을 양도한 경우의 단기보유 세율 구분(`ShortTerm`과 같은 구간 요건, 기산일은 완성일). -/
def ShortTermBuilt (w : World) (b : Band) : Prop :=
  Covered w ∧ ∃ a t, w.transferDate = some t ∧ CompletionStart w a ∧ BandMet b w.housing a t

/-- 도시지역 안의 농지로서 비사업용 토지다(제104조의3 제1항 제1호 나목, 시행령 제168조의6 제3호·제168조의8 제4항~제6항,
2007. 1. 1.~2008. 2. 28. 판). 소유기간이 3년 미만이고 편입 뒤 양도까지 내내 도시지역 안의 농지인 경우만 옮겼다.
* 기간 기준(제3호): 편입일부터 양도일까지의 일수가 소유기간에서 2년을 뺀 기간과 소유기간의 100분의 20을 모두 넘는다.
* 나목 단서: 편입된 날부터 소급하여 1년 이상 재촌·자경하던 농지로서 편입된 날부터 2년이 지나지 않은 것은 뺀다. 재촌·자경했는지가
  판결문에 없어도, 편입일 전 소유기간이 1년에 못 미치면 단서에 들 수 없다. 그 경우만 말한다.
  상속·이농 등 제168조의8 제3항 각 호의 농지(제5항 제2호)는 다루지 않는다. -/
def UrbanFarmNonBiz (w : World) : Prop :=
  w.asset = .realEstate ∧ w.farmedLand = some true ∧
    ∃ a u t, w.acqDate = some a ∧ w.urbanDay = some u ∧ w.transferDate = some t ∧
      20070101 ≤ t ∧ t < 20080229 ∧ a ≤ u ∧ u ≤ t ∧ t < a + 30000 ∧
      dayNo t - dayNo (a + 20000) < dayNo t - dayNo u ∧
      dayNo t - dayNo a < 5 * (dayNo t - dayNo u) ∧
      u < a + 10000

/-- 부득이한 사유로 다른 시·군으로 주거를 옮기려고 1주택을 취득해 2주택이 된 경우의 제외(시행령 제167조의10 제1항 제3호)의 요건 일부.
[법리 forced_move_other_city] 기존 주택과 다른 시·군에 새 주택을 더 취득한 경우여야 하고, 같은 시·군의 두 주택을 취득했다가 하나를 판 경우는 아니다
(2026두30895 s13·s14). 기준시가·거주·3년 요건은 옮기지 않았으므로 이것만으로 제외된다고 할 수 없다(부정에만 쓴다). -/
def ForcedMoveTwoHouses (w : World) : Prop := w.otherCity = some true ∧ w.forcedMove

/-! ## 규칙에 관한 일반 정리 -/

theorem applies_unregistered {w : World} (h : w.applied = .unregistered) : Applies w ↔ Unregistered w := by
  simp [Applies, h]

theorem applies_shortTerm {w : World} {b : Band} (h : w.applied = .shortTerm b) :
    Applies w ↔ ShortTerm w b := by
  simp [Applies, h]

theorem applies_nonBusiness {w : World} (h : w.applied = .nonBusinessLand) : Applies w ↔ NonBusiness w := by
  simp [Applies, h]

theorem applies_multiHouse {w : World} {n : Nat} (h : w.applied = .multiHouse n) :
    Applies w ↔ MultiHouse w n := by
  simp [Applies, h]

theorem applies_shareGeneral {w : World} (h : w.applied = .shareGeneral) : Applies w ↔ ShareGeneral w := by
  simp [Applies, h]

theorem applies_foreignAsset {w : World} (h : w.applied = .foreignAsset) : Applies w ↔ ForeignShare w := by
  simp [Applies, h]

theorem excepted_unregistered {w : World} (h : w.applied = .unregistered) : Excepted w ↔ UnregExcepted w := by
  simp [Excepted, h]

theorem excepted_nonBusiness {w : World} (h : w.applied = .nonBusinessLand) :
    Excepted w ↔ NonBizExcepted w := by
  simp [Excepted, h]

theorem excepted_multiHouse {w : World} {n : Nat} (h : w.applied = .multiHouse n) :
    Excepted w ↔ MultiExcepted w n := by
  simp [Excepted, h]

/-- 취득에 관한 등기를 했으면 미등기양도자산이 아니다. -/
theorem not_unregistered_of_registered (w : World) (h : Registered w) : ¬ Unregistered w :=
  fun u => u.2.2.1 h

/-- 등기 자체가 불가능한 권리의 양도면 미등기양도자산이 아니다. -/
theorem not_unregistered_of_impossible (w : World) (h : RegImpossible w) : ¬ Unregistered w :=
  fun u => u.2.2.2 h

/-- 보유기간이 `n`년 이상이면 `n`년 미만이 아니다. -/
theorem not_heldUnder_of_atLeast {n a t : Nat} (h : HeldAtLeast n a t) : ¬ HeldUnder n a t :=
  Nat.not_lt.mpr h

/-- 양도일과 기산일이 정해져 있으면 단기보유 요건은 그 두 날짜의 구간 요건으로 줄어든다. -/
theorem shortTerm_dates {w : World} {b : Band} {a t : Date} (ht : w.transferDate = some t)
    (hs : holdStart w t = some a) (h : ShortTerm w b) : BandMet b w.housing a t := by
  obtain ⟨_, a', t', ht', hs', hb⟩ := h
  rw [ht] at ht'
  cases ht'
  rw [hs] at hs'
  cases hs'
  exact hb

/-- 중소기업 주식이고 2016년 개정 전이면 일반세율 요건을 갖추지 못한다. -/
theorem not_shareGeneral_of_smeShare (w : World) (hs : SmeShare w) (hb : Before w 20160101 13558) : ¬ ShareGeneral w :=
  fun g => g.2.2 ⟨hs, Or.inl hb⟩

theorem not_shareGeneral_of_sme (w : World) (hs : w.sme) (hb : Before w 20160101 13558) : ¬ ShareGeneral w :=
  not_shareGeneral_of_smeShare w (Or.inl hs) hb

/-- 주택 수(분양권 포함)가 기준에 못 미치면 다주택 중과 요건을 갖추지 못한다. -/
theorem not_multiHouse_of_few {w : World} {n h t : Nat} (hh : w.houses = some h)
    (ht : w.transferDate = some t) (hlt : units w h t < n) : ¬ MultiHouse w n := by
  intro ⟨_, _, h', t', hh', ht', _, hn⟩
  rw [hh] at hh'
  rw [ht] at ht'
  cases hh'
  cases ht'
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt hn)

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  lawBefore := none
  transferDate := none
  applied := .unregistered
  asset := .other
  housing := false
  reg := .absent
  buyer := .na
  pricePaid := true
  earlyRegClause := false
  acqDate := none
  decedentAcq := none
  donorAcq := none
  landUse := .other
  absenteeThroughout := false
  houses := none
  presaleContracts := []
  marriageDate := none
  spouseHouses := 0
  spouseAtMarriage := 0
  acquiredAfterMarriage := false
  inRegulatedArea := none
  excludedCount := fun _ => False
  majorShareholder := False
  excludedBy := fun _ => False
  noEvasionPurpose := False
  harshToBlame := False
  evasiveUnpaid := False
  itemPeriod := False
  useRestricted := False
  otherExcuse := False
  periodShort := False
  transferredExcluded := False
  marriageTransient := False
  replacementTransient := False
  sme := False

end VJK.PIT.Rate

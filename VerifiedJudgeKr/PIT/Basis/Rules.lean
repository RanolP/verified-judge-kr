import VerifiedJudgeKr.Basic

/-!
# 양도가액·취득가액의 산정 기준: 실지거래가액과 기준시가 (명제 규칙)

구 소득세법 제23조 제4항·제45조 제1항 제1호, 구 소득세법 시행령 제170조,
소득세법 제96조·제97조·제100조·제114조, 소득세법 시행령 제166조·제162조의2.

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/소득세법/`의 `index.tsv`와
`docs/pit96/rules.json`에 있고, 개정 연혁은 `docs/pit96/versions.md`에 있다. 각 정의 옆에 조문 번호와
개정 공포번호·부칙 적용례를 적는다. 1994년 전 조문은 legalize-kr 이력이 얕아 원문을 다시 대조하지 못했다
(`docs/pit96/rules_notes.md`).

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 양도일, 취득일, 신고 여부, 법원이 인정한 실지거래가액, 과세관청이 쓴 기준 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드, `docs/pit96/rules.json`의 `evaluative`):
   증빙의 신빙성, 투기성, 부정한 방법처럼 원자 사실로 풀지 못한 판단. 판례 파일에서는 `Assessments`에만 쓴다.
3. **법령 규칙**(이 파일의 `def`·`inductive`): 조문을 옮긴 명제. 판례 법리에서 온 것은 `[법리]`로 표시하고
   출처 판결을 `docs/pit96/rules.json`의 `doctrines`에 적는다.

결론은 과세관청이 쓴 기준(`w.assessed`)에 관한 것이다. 법원이 그 기준을 받아들인 쟁점은 `Lawful w`를,
받아들이지 않은 쟁점은 `Unlawful w`를 증명한다. 조문이 "기준시가에 의한다. 다만 대통령령이 정하는 경우에는
실지거래가액에 의한다"는 꼴이므로, 기준시가 원칙 시기의 기준시가 과세가 `Lawful`이려면 단서 사유(신고 사유,
법인 등과의 거래 사유)가 없어야 하고, 실지거래가액 과세가 `Lawful`이려면 단서 사유가 있어야 한다.
시기만으로 `Lawful`이 되지는 않는다. 세액 한도(`CeilingExceeded`)는 기준의 선택과 따로여서 `Unlawful`에만 있다.
사람 검토 전이다.
-/

namespace VJK.PIT.Basis

/-! ## 원자 사실의 어휘

날짜는 `YYYYMMDD` 꼴의 `Nat`(`VJK.Date`와 같은 표기), 금액은 원 단위 `Int`(`VJK.Won`과 같은 표기)로 적는다.
`omega`가 약어 타입의 수를 읽지 못해 약어 대신 `Nat`·`Int`를 직접 쓴다. -/

/-- 양도차익을 산정한 기준. -/
inductive Basis
  /-- 양도가액·취득가액 모두 실지거래가액. -/
  | actual
  /-- 양도가액·취득가액 모두 기준시가(1978년까지는 시가표준액). -/
  | standard
  /-- 한쪽은 실지거래가액, 다른 쪽은 기준시가 또는 그로 환산한 가액(구 시행령 제170조 제1항 단서). -/
  | mixed
  /-- 2000년부터의 추계: 매매사례가액·감정가액·환산가액·기준시가로 결정(법 제114조, 시행령 제176조의2).
  추계 처분은 `standard`·`mixed`가 아니라 이 값으로 적는다(`standard`는 조문의 원칙이나 사유에 따른 기준시가 산정으로
  2006년 양도분까지의 `StdEra`에도 쓴다. `mixed`는 구 시행령 제170조 제1항 단서의 산정이다). -/
  | estimated
  deriving Repr, DecidableEq

/-- 양도한 자산의 종류. -/
inductive Asset
  /-- 토지·건물. -/
  | realty
  /-- 부동산을 취득할 수 있는 권리(분양권, 당첨권 등). -/
  | realtyRight
  /-- 주식·출자지분. -/
  | share
  /-- 법 제94조의 "기타자산"(2000. 12. 29. 개정 전 제5호, 그 뒤 제1항 제4호). 2000년부터의 실지거래가액 원칙
  (`NewActualEra`)에 쓴다. -/
  | otherAsset
  /-- 그 밖의 자산(기타자산이 아닌 것). -/
  | other
  /-- 주택청약예금증서(주택청약예금통장): 장래 아파트 분양에 당첨되면 명의를 넘겨받기로 하고 거래한 것. -/
  | housingSubscription
  deriving Repr, DecidableEq

/-- 거래 상대방. -/
inductive Party
  | individual
  | state
  | localGov
  | corporation
  deriving Repr, DecidableEq

/-- 자산양도차익 예정신고 또는 과세표준 확정신고의 내용. -/
inductive Filing
  /-- 신고하지 않았다. -/
  | none
  /-- 기준시가로 신고했다. -/
  | standard
  /-- 실지거래가액이라 하여 신고했다. -/
  | actual
  deriving Repr, DecidableEq

/-- 양도가액 또는 취득가액 한쪽에 쓴 값의 종류(2027-01 규칙 추가). -/
inductive PriceSrc
  /-- 실지거래가액. -/
  | actual
  /-- 매매사례가액. -/
  | comparable
  /-- 감정가액. -/
  | appraisal
  /-- 환산가액(양도 당시 가액에 취득 당시와 양도 당시 기준시가의 비율을 곱한 취득가액). -/
  | converted
  /-- 상속개시일·증여일 현재 상속세 및 증여세법 제60조~제66조에 따라 평가한 가액. -/
  | inheritTaxValue
  /-- 기준시가(1978년까지는 시가표준액). -/
  | standard
  deriving Repr, DecidableEq

/-- 확정신고기한까지(또는 신고 때) 한쪽 가액의 증빙이라며 낸 서류가 어떤 것인가. 그런 서류뿐일 때만 적는다.
법원이 그것만으로는 실지거래가액을 확인할 수 없다고 본 종류만 둔다. 믿을 수 있는지를 두고 다툰 계약서는 여기에 넣지 않고
`filingConfirmed`(판단)로 받는다. -/
inductive FiledDoc
  /-- 신분·상속 관계만 증명하는 서류(호적등본, 주민등록등본). [법리 status_doc] 이런 서류만으로는 취득가액을 확인할 수 있는
  증빙서류를 낸 것이 아니다(92누15352). -/
  | statusRecord
  /-- 양도자 자신의 주장내용을 적은 서류(원가보고서 등). [법리 own_statement] 지급사실을 확인할 수 있는 서류가 아니어서
  증빙서류로 볼 수 없다(88누6245). -/
  | ownStatement
  /-- 내용이 사실과 다르게 작성된 계약서. [법리 false_doc] 그것으로는 실지거래가액을 확인할 수 없다(97누2771, 90누8558). -/
  | falseContent
  /-- 진정하게 성립했다고 인정할 증거가 없는 사문서. [법리 unauth_doc] 그것으로는 실지거래가액을 확인할 수 없다(96누5810). 사문서는
  진정한 것임을 증명하여야 한다는 구 민사소송법 제328조는 소송에서의 증거력에 관한 조문이다. -/
  | unauthenticated
  deriving Repr, DecidableEq

/-- 기준시가라고 내세운 값이 나온 곳. -/
inductive StdSource
  /-- 국세청장이 정하는 특정지역의 배율방법. -/
  | multiplier
  /-- 지방세법상의 과세시가표준액. -/
  | localTaxBase
  /-- 민간업자가 쓰는 자료(부동산소개업자의 전산자료 등). -/
  | privateList
  deriving Repr, DecidableEq

/-- 자산을 취득한 원인. -/
inductive AcqMode
  | purchase
  | inherit
  | gift
  deriving Repr, DecidableEq

/-- 지정지역 안 부동산을 산 공익사업의 종류(구 조세특례제한법 제85조). -/
inductive Project
  /-- 관광지 조성사업(구 관광사업법·관광진흥법). -/
  | tourism
  /-- 토지등소유자가 시행하는 도시환경정비사업(구 도시 및 주거환경정비법 제8조). -/
  | ownerRenewal
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다. -/
structure World where
  -- 조문 버전을 정하는 사실
  /-- 양도일(양도시기). 판결문에 없으면 `none`. -/
  transferDate : Option Nat
  /-- 취득일. -/
  acqDate : Option Nat
  /-- 과세관청이 양도소득금액을 결정(처분)한 날. -/
  assessDate : Option Nat
  /-- 판결문이 "구 소득세법(… 법률 제n호로 개정되기 전의 것)"이라고 적은 n. -/
  lawBefore : Option Nat
  /-- 판결문이 "소득세법(… 법률 제n호)" 또는 "(… 법률 제n호로 개정된 것)"이라고 적은 n. -/
  lawAsOf : Option Nat
  /-- 판결문이 "구 소득세법 시행령(… 대통령령 제n호로 개정되기 전의 것)"이라고 적은 n. -/
  decreeBefore : Option Nat
  /-- 판결문이 "소득세법 시행령(… 대통령령 제n호)" 또는 "(… 대통령령 제n호로 개정된 것)"이라고 적은 n. -/
  decreeAsOf : Option Nat
  -- 자산과 거래
  asset : Asset
  /-- 양도자가 그 자산을 취득한 상대방. -/
  acquiredFrom : Party
  /-- 양도자가 그 자산을 양도한 상대방. -/
  transferredTo : Party
  /-- 취득에 관한 등기를 하지 않고 양도했다. -/
  unregistered : Bool
  /-- 양도한 자산이 주택(부수 토지 포함)이다. -/
  isHouse : Bool
  /-- 양도 당시 1세대가 소유한 주택 수. -/
  housesOwned : Option Nat
  /-- 양도한 부동산이 재정경제부장관이 지정한 지역(법 제96조 제1항 제6호의2, 제104조의2) 안에 있다. -/
  inDesignatedArea : Bool
  -- 실지거래가액
  /-- 법원이 인정한 실지양도가액. 법원이 확인할 수 없다고 인정했으면 `none`(그 구절이 있어야 한다). -/
  transferPrice : Option Int
  /-- 법원이 인정한 실지취득가액. 법원이 확인할 수 없다고 인정했으면 `none`(그 구절이 있어야 한다). -/
  acqPrice : Option Int
  -- 신고
  /-- 자산양도차익 예정신고. -/
  prelim : Filing
  /-- 과세표준 확정신고. -/
  final : Filing
  /-- 과세표준 확정신고기한까지 취득·양도 실지거래가액의 증빙서류를 과세관청에 제출했다. -/
  docsByFinalDeadline : Bool
  -- 처분
  /-- 과세관청이 양도차익을 산정한 기준. -/
  assessed : Basis
  /-- 처분이 기준시가에 의해 과세표준으로 삼은 양도차익. 과세관청이 실지양도가액 한도 안으로 줄였으면
  줄인 뒤의 금액이다(92누15352). -/
  standardGain : Option Int
  /-- 처분이 그 양도차익에 기초해 산출한 세액(가산세 제외). -/
  standardTax : Option Int
  -- 평가적 원시 술어
  /-- [평가] 신고한 가액 또는 제출한 증빙서류로 취득 및 양도 당시의 실지거래가액이 확인된다. -/
  filingConfirmed : Prop
  /-- [평가] 국세청장이 지정한 거래(재산제세조사사무처리규정 제72조 제3항 각 호)에 해당한다.
  훈령 원문이 자료에 없어 판단 전제로만 받는다. -/
  directiveDeal : Prop
  /-- [평가] 국세청장이 정한 일정 규모 이상(또는 국세청장이 정한 기준)의 부동산 거래다. -/
  largeScale : Prop
  /-- [평가] 다른 사람 명의의 사용, 허위계약서의 작성, 주민등록의 허위이전 등 부정한 방법으로 취득·양도했거나
  관계 법령을 위반했다. 1996년 이후 결정분(시행령 제166조 제4항 제2호)에서는 조세부담을 회피할 목적이어야 한다. -/
  unfairMeans : Prop
  /-- [평가] 보유기간·거래규모·거래방법에 비추어 재무부령이 정한 투기 기준에 해당한다. -/
  speculativeByRule : Prop
  /-- [평가] 취득·양도 경위와 이용실태 등에 비추어 투기성이 없는 정상적인 거래다. -/
  nonSpeculative : Prop
  /-- [평가] 단기매매차익을 목적으로 양도했다(시행령 제166조 제4항 제1호, 대통령령 제14860호). -/
  shortTermPurpose : Prop
  /-- [평가] 고급주택(2003년부터 고가주택)이다. -/
  highValueHouse : Prop
  /-- [평가] 비사업용 토지(법 제104조의3)다. -/
  nonBusinessLand : Prop
  /-- [평가] 시행령 제176조의2의 추계 사유(증빙이 없거나 미비·거짓)와 방법의 순서를 갖췄다. -/
  estimable : Prop
  -- 2027-01 규칙 추가에서 더한 사실
  /-- 과세관청이 양도가액에 쓴 값. -/
  transferUsed : Option PriceSrc := none
  /-- 과세관청이 취득가액에 쓴 값. -/
  acqUsed : Option PriceSrc := none
  /-- 취득한 원인. -/
  acqMode : Option AcqMode := none
  /-- 취득 당시 그 토지의 개별공시지가가 고시되어 있었다. -/
  landPriceNoticed : Bool := false
  /-- 기준시가라고 내세운 값이 나온 곳. -/
  stdSource : Option StdSource := none
  /-- 과세관청이 실지거래가액으로 과세하면서 근거로 든 재산제세조사사무처리규정(국세청훈령 제980호) 제72조 제3항의 호. -/
  citedItem : Option Nat := none
  /-- 실지거래가액에 따른 양도차익이 기준시가에 의한 양도차익에 미치지 못한다(두 금액의 비교). -/
  actualGainBelowStd : Bool := false
  /-- 자산을 교환으로 양도했다. -/
  exchange : Bool := false
  /-- 교환할 때 각 목적물의 시가감정을 하고 그 차액을 정산하는 등 금전가치를 표준으로 삼는 절차를 밟았다. -/
  exchangeAppraised : Option Bool := none
  /-- 개량비의 액이 확인된다(`some true`) / 확인되지 않는다고 법원이 인정했다(`some false`). -/
  improvementFound : Option Bool := none
  /-- 확인된 개량비의 액. -/
  improvement : Int := 0
  /-- 증여자의 채무를 수증자가 인수하는 조건의 증여(부담부증여)로 이전했다. 채무 인수 말고 따로 정한 대금이 없다. -/
  burdenedGift : Bool := false
  /-- 자산이 속한 공익사업. -/
  project : Option Project := none
  /-- 그 사업의 예정지역 지정을 고시한 날(관광지 지정일, 정비구역 지정일). -/
  zoneNotice : Option Nat := none
  /-- 사업인정고시일(다른 법률이 사업인정으로 보는 고시 포함). -/
  bizApproval : Option Nat := none
  /-- 지정지역(투기지정지역)으로 지정된 날. -/
  areaDesignated : Option Nat := none
  /-- 그 사업의 시행자에게 양도했다(수용 포함). 토지등소유자가 시행하는 정비사업이면 `operatorFixed`로 본다. -/
  toOperator : Bool := false
  /-- 산 사람이 사업시행인가를 받거나 미리 사업시행자로 지정되어 시행자로 확정된 날. -/
  operatorFixed : Option Nat := none
  -- 2027-01 강도 점검에서 더한 사실
  /-- 취득 쪽 증빙이라며 낸 서류(그것뿐일 때). -/
  acqDoc : Option FiledDoc := none
  /-- 양도 쪽 증빙이라며 낸 서류(그것뿐일 때). -/
  saleDoc : Option FiledDoc := none
  /-- 취득할 때 그 자산의 가액도, 대가로 친 것의 액수도 당사자가 정하지 않았다. 이 값이 참이면서 `acqPrice`가 있는 사실관계는 없다. -/
  acqUnfixed : Bool := false
  /-- 함께 양도한 자산 가운데 일부의 실지취득가액을 인정할 증거가 없다. -/
  partAcqUnknown : Bool := false
  /-- 토지와 건물을 함께 넘기고 받은 하나의 대금으로 확인된 금액(각각의 가액은 나뉘어 있지 않다). 그런 대금이 확인되지 않으면
  `none`이다. 이 값이 있으면서 `transferPrice = none`(확인할 수 없다는 인정)인 사실관계는 없다(아래 `LumpFound`). -/
  lumpTotal : Option Int := none
  /-- 매매계약을 맺고 계약금 말고 대가의 일부(중도금 등)를 받은 날. -/
  partPaidDate : Option Nat := none
  /-- 매매계약에서 대금으로 약정한 금액. -/
  saleAgreed : Option Int := none
  /-- 그 토지의 소재지가 국세청장이 정하는 특정지역(배율방법)에 든 날. -/
  multiplierZone : Option Nat := none
  /-- 과세관청이 처분에 쓴 (환산)취득가액. -/
  acqUsedAmount : Option Int := none
  /-- 법령의 산식대로 계산한 (환산)취득가액. -/
  acqRightAmount : Option Int := none

/-! ## 조문 버전

부칙은 거의 모두 "시행 후 최초로 양도하는 분부터"이다(`docs/pit96/versions.md` §3). 그래서 양도일이 판결문에 있으면
양도일로 버전을 고른다. 양도일이 없을 때만 판결문의 "제n호로 개정되기 전의 것"(그 직전 판으로 읽는다) 또는
"제n호" 표기로 고른다. 선고일은 쓰지 않는다. -/

/-- 적용 법령이 개정 `amend`(시행 후 최초 양도분 기준일 `eff`)를 포함한다. -/
def Has (date : Option Nat) (before asOf : Option Nat) (amend : Nat) (eff : Nat) : Prop :=
  match date with
  | some d => eff ≤ d
  | none =>
    (match before with
     | some n => amend < n
     | none => False) ∨
    (match asOf with
     | some m => amend ≤ m
     | none => False)

/-- 적용 법령이 개정 `amend` 전의 것이다. -/
def Lacks (date : Option Nat) (before asOf : Option Nat) (amend : Nat) (eff : Nat) : Prop :=
  match date with
  | some d => d < eff
  | none =>
    (match before with
     | some n => n ≤ amend
     | none => False) ∨
    (match asOf with
     | some m => m < amend
     | none => False)

def LawHas (w : World) (amend : Nat) (eff : Nat) : Prop := Has w.transferDate w.lawBefore w.lawAsOf amend eff
def LawLacks (w : World) (amend : Nat) (eff : Nat) : Prop := Lacks w.transferDate w.lawBefore w.lawAsOf amend eff
def DecHas (w : World) (amend : Nat) (eff : Nat) : Prop :=
  Has w.transferDate w.decreeBefore w.decreeAsOf amend eff
def DecLacks (w : World) (amend : Nat) (eff : Nat) : Prop :=
  Lacks w.transferDate w.decreeBefore w.decreeAsOf amend eff

/-- 실지거래가액 원칙 시기(1975~1982년 양도분): 구 소득세법 제23조 제4항·제45조 제1항 제1호
(법률 제3576호로 개정되기 전의 것). 제3576호 부칙 제3조: 1983. 1. 1. 이후 최초 양도분부터 새 법. 다만 시행 전에 종전
규정에 따라 양도시기가 도래한 것은 뺀다. 종전 규정(구 소득세법 제27조 제1항·제2항)은 매매계약을 맺고 계약금 말고 대가의
일부를 받은 날을 양도시기로 한다. 그래서 그날이 1983년 전이면 등기가 그 뒤여도 이 시기의 양도다. -/
def OldActualEra (w : World) : Prop :=
  LawLacks w 3576 19830101 ∨ ∃ d, w.partPaidDate = some d ∧ d < 19830101

/-- 그 가운데 법률이 "실지거래가액이 불분명한 경우" 기준시가(시가표준액)라고 정한 시기
(법률 제3271호로 개정되기 전의 것). 제3271호 부칙 제3조: 공포(1980. 12. 13.) 후 최초 양도분부터 새 법. -/
def Law1975 (w : World) : Prop := LawLacks w 3271 19801213

/-- 기준시가 원칙 시기와 자산.
* 구 소득세법 제23조 제4항 본문·제45조 제1항 제1호 본문(법률 제3576호, 1983. 1. 1. 이후 양도분).
* 법 제96조 제1호·제97조 제1항 제1호 가목(법률 제4803호·제5031호), 법 제96조 제1항(법률 제6051호),
  법 제96조 제2항(법률 제7837호: 2006. 12. 31.까지 양도하는 경우).
* 주식 등은 법률 제4281호(1991. 1. 1. 시행)부터 실지거래가액 원칙 자산이다(구 법 제23조 제4항 제2호).
  서화(1993년부터)와 일부 기타자산(1994년부터, 대통령령 제14083호 제170조 제3항)도 실지거래가액 쪽으로 옮겨졌는데
  2000년 전의 그 범위는 담지 않는다(2000년부터의 기타자산은 `NewActualEra`). 그래서 1991년 이후는 토지·건물과 부동산을 취득할 수 있는 권리만 기준시가 원칙으로
  본다(그 밖의 자산은 어느 시기에도 넣지 않는다). -/
def StdEra (w : World) : Prop :=
  LawHas w 3576 19830101 ∧ LawLacks w 8144 20070101 ∧
    (w.asset = .realty ∨ w.asset = .realtyRight ∨ LawLacks w 4281 19910101)

/-- 새 실지거래가액 원칙: 2007. 1. 1. 이후 양도분(법 제96조 제1항, 법률 제7837호·제8144호),
주식 등은 1991. 1. 1. 이후 양도분(구 법 제23조 제4항 제2호, 법 제96조 제2호, 2000년부터 제96조 제2항),
기타자산은 2000. 1. 1. 이후 양도분(법 제96조 제2항, 법률 제6051호 부칙 제5조 제1항: 제94조 제3호~제5호,
법률 제6292호부터 제94조 제1항 제3호·제4호. 2007년부터는 모든 자산). -/
def NewActualEra (w : World) : Prop :=
  LawHas w 8144 20070101 ∨ (w.asset = .share ∧ LawHas w 4281 19910101) ∨
    (w.asset = .otherAsset ∧ LawHas w 6051 20000101)

/-- 시행령 제166조 제4항(대통령령 제14860호)이 적용된다. 부칙 제8조 제2항: 1996. 1. 1. 이후 양도소득금액을
결정하는 것부터(98두16088도 같은 취지). 결정일이 판결문에 없으면 양도일(1996. 1. 1. 이후 양도분은 결정도 그 뒤다)
또는 표기로 고른다. -/
def Dec1996 (w : World) : Prop :=
  match w.assessDate with
  | some d => 19960101 ≤ d
  | none => DecHas w 14860 19960101

/-- 시행령 제166조 제4항(대통령령 제14860호)이 적용되지 않는다. 결정일이 판결문에 없으면 판결문의 시행령 표기로만
고른다. 1995년까지 양도한 것도 1996년 이후에 결정하면 새 영이 적용되므로(98두16088) 양도일로는 고르지 않는다. -/
def Dec1996Off (w : World) : Prop :=
  match w.assessDate with
  | some d => d < 19960101
  | none => Lacks none w.decreeBefore w.decreeAsOf 14860 19960101

/-- 구 시행령 제170조 제4항이 실지거래가액 사유를 정하는 시기(1983~1995년). -/
def EraB (w : World) : Prop := StdEra w ∧ Dec1996Off w

/-- 시행령 제166조 제4항이 실지거래가액 사유를 정하는 시기(1996~1999년). -/
def EraC (w : World) : Prop := StdEra w ∧ Dec1996 w ∧ LawLacks w 6051 20000101

/-- 법 제96조 제1항 각 호(2006년은 제2항 각 호)가 실지거래가액 사유를 정하는 시기(2000~2006년).
법률 제6051호 부칙 제5조 제1항: 2000. 1. 1. 이후 최초 양도분. -/
def EraD (w : World) : Prop := StdEra w ∧ LawHas w 6051 20000101

/-! ## 사실에서 끌어내는 보조 술어 -/

/-- 취득·양도 당시의 실지거래가액이 모두 확인된다. -/
def Found (w : World) : Prop := (∃ p, w.transferPrice = some p) ∧ (∃ a, w.acqPrice = some a)

/-- 취득 또는 양도 당시의 실지거래가액 가운데 어느 하나가 확인되지 않는다. -/
def Unclear (w : World) : Prop := w.transferPrice = none ∨ w.acqPrice = none

/-- 토지와 건물을 하나의 대금으로 함께 양도했고 취득가액이 확인된다. 가액의 구분이 불분명하면 기준시가에 비례하여 안분한 금액이
각각의 실지양도가액이다(구 소득세법 시행령 제170조 제2항, 1979. 1. 1. 시행된 대통령령 제9229호부터). 함께 양도한 자산 가운데 하나만
실지거래가액으로 산정하는 때에도 같다(90누7142). -/
def LumpFound (w : World) : Prop :=
  (∃ t, w.lumpTotal = some t) ∧ DecHas w 9229 19790101 ∧ ∃ a, w.acqPrice = some a

/-- 한쪽의 실지거래가액만 확인된다. -/
def OneSideFound (w : World) : Prop :=
  ((∃ p, w.transferPrice = some p) ∧ w.acqPrice = none) ∨ (w.transferPrice = none ∧ ∃ a, w.acqPrice = some a)

/-- 예정신고도 확정신고도 하지 않았다. -/
def NoFiling (w : World) : Prop := w.prelim = .none ∧ w.final = .none

/-- 예정신고 또는 확정신고 때 실지거래가액이라 하여 신고했다. -/
def FiledActual (w : World) : Prop := w.prelim = .actual ∨ w.final = .actual

/-- 확정신고기한까지 실지거래가액 신고의 효력이 유지된다.
[법리] 실지거래가액으로 예정신고한 뒤 기한 안에 기준시가로 확정신고하면 예정신고의 효력은 소멸한다(2009두5237). -/
def EffectiveActualFiling (w : World) : Prop := w.final = .actual ∨ (w.prelim = .actual ∧ w.final = .none)

/-- 취득한 뒤 1년 이내에 양도했다(날짜가 `YYYYMMDD`이므로 1년 뒤 같은 날 전까지). -/
def WithinYear (w : World) : Prop :=
  ∃ a t, w.acqDate = some a ∧ w.transferDate = some t ∧ a ≤ t ∧ t < a + 10000

/-- 국가·지방자치단체·법인과의 거래에서 그 거래의 실지거래가액이 확인된다(구 시행령 제170조 제4항 제1호:
"국가·지방자치단체 기타 법인과의 거래에 있어서 양도 또는 취득 당시의 실지거래가액이 확인된 경우").
확인되어야 하는 것은 법인 등과 한 쪽 거래의 가액이다(87누767, 89누3717). -/
def PublicConfirmed (w : World) : Prop :=
  (w.acquiredFrom ≠ .individual ∧ ∃ a, w.acqPrice = some a) ∨
  (w.transferredTo ≠ .individual ∧ ∃ p, w.transferPrice = some p)

/-! ## 기준시가 원칙 시기의 실지거래가액 사유(단서) -/

/-- 거래의 성질 때문에 실지거래가액 사유의 유형에 해당한다(양쪽 가액의 확인 요건은 `DealGround`가 더한다). -/
inductive DealKind (w : World) : Prop
  /-- 구 시행령 제170조 제4항 제1호(대통령령 제10977호, 제12767호로 삭제 전): 국가·지방자치단체·법인과의 거래로서
  그 거래의 실지거래가액이 확인된 경우. -/
  | public : EraB w → DecLacks w 12767 19890801 → PublicConfirmed w → DealKind w
  /-- 같은 항 제2호(제12767호 개정 전): 국세청장이 지정하는 거래. -/
  | directive : EraB w → DecLacks w 12767 19890801 → w.directiveDeal → DealKind w
  /-- 같은 항 제2호(제12767호 개정 전)와 재산제세조사사무처리규정(1987. 1. 26. 국세청훈령 제980호) 제72조 제3항
  제5호: 부동산을 취득하여 1년 이내에 양도한 때. [법리] 투기 목적은 요건이 아니다(90누9810, 89누7733, 93누845). -/
  | directiveOneYear : EraB w → DecLacks w 12767 19890801 → (∃ t, w.transferDate = some t ∧ 19870126 ≤ t) →
      w.asset = .realty → WithinYear w → DealKind w
  /-- 구 시행령 제170조 제4항 제2호 가목(대통령령 제12767호, 1989. 8. 1. 이후 양도분): 부동산을 취득할 수 있는 권리. -/
  | specRight : EraB w → DecHas w 12767 19890801 → w.asset = .realtyRight → DealKind w
  /-- 같은 호 나목: 미등기양도자산. -/
  | specUnregistered : EraB w → DecHas w 12767 19890801 → w.unregistered = true → DealKind w
  /-- 같은 호 다목: 부동산을 취득한 후 1년 이내에 양도. -/
  | specOneYear : EraB w → DecHas w 12767 19890801 → w.asset = .realty → WithinYear w → DealKind w
  /-- 같은 호 마목: 국세청장이 정한 일정 규모 이상의 부동산을 부정한 방법으로 또는 관계 법령을 위반해 취득·양도. -/
  | specUnfair : EraB w → DecHas w 12767 19890801 → w.largeScale → w.unfairMeans → DealKind w
  /-- 같은 호 바목: 재무부령이 정한 투기 기준. -/
  | specRule : EraB w → DecHas w 12767 19890801 → w.speculativeByRule → DealKind w
  /-- 시행령 제166조 제4항 제1호 가목(대통령령 제14860호): 단기매매차익을 목적으로 양도하는 부동산을 취득할 수
  있는 권리. 목적은 조문의 요건이다(취득 후 1년 이내 양도라는 사정만으로는 인정되지 않는다). -/
  | shortRight : EraC w → w.shortTermPurpose → w.asset = .realtyRight → DealKind w
  /-- 같은 호 나목: 단기매매차익을 목적으로 양도하는 취득 후 1년 이내의 부동산. -/
  | shortOneYear : EraC w → w.shortTermPurpose → w.asset = .realty → WithinYear w → DealKind w
  /-- 같은 항 제2호: 조세부담을 회피할 목적의 부정한 방법의 거래로서 국세청장이 정한 기준에 해당하는 것. -/
  | unfair96 : EraC w → w.largeScale → w.unfairMeans → DealKind w
  /-- 같은 항 제2호: 미등기양도자산. -/
  | unregistered96 : EraC w → w.unregistered = true → DealKind w
  /-- 같은 항 제4호(대통령령 제16556호, 1999. 9. 18. 이후 양도분): 고급주택. -/
  | luxury99 : EraC w → DecHas w 16556 19990918 → w.highValueHouse → DealKind w
  /-- 법 제96조 제1항 제1호(법률 제6051호): 고급주택(제6781호부터 고가주택). -/
  | highValue : EraD w → w.highValueHouse → DealKind w
  /-- 같은 항 제2호: 부동산을 취득할 수 있는 권리. -/
  | right00 : EraD w → w.asset = .realtyRight → DealKind w
  /-- 같은 항 제3호: 미등기양도자산. -/
  | unregistered00 : EraD w → w.unregistered = true → DealKind w
  /-- 같은 항 제4호: 취득 후 1년 이내의 부동산. -/
  | oneYear00 : EraD w → w.asset = .realty → WithinYear w → DealKind w
  /-- 같은 항 제5호, 시행령 제162조의2 제2항: 부정한 방법의 거래. -/
  | unfair00 : EraD w → w.unfairMeans → DealKind w
  /-- 같은 항 제6호의2(법률 제6781호, 2002. 12. 18. 이후 양도분; 제7837호에서는 제2항 제7호): 지정지역의 부동산. -/
  | designatedArea : EraD w → LawHas w 6781 20021218 → w.inDesignatedArea = true → DealKind w
  /-- 같은 항 제7호, 시행령 제162조의2 제5항(대통령령 제17751호, 2002. 10. 1. 이후 양도분):
  3주택 이상을 소유한 1세대의 주택 양도. 부칙 제4조 제2항은 시행 전에 매매계약을 맺고 시행일부터 2월이 되는
  날까지 양도한 것에 종전 규정을 적용한다. 계약일을 담는 어휘가 없어 그 기간(2002. 12. 1.까지)의 양도분에는
  이 규칙을 쓰지 않는다.
  소유한 주택에는 임대주택도 센다. 임대주택을 소유주택으로 보지 않는 구 조세특례제한법 제97조 제2항은 소득세법 제89조 제3호(1세대
  1주택 비과세)를 적용할 때만의 조문이다. -/
  | threeHouses (n : Nat) : EraD w → DecHas w 17751 20021202 → w.isHouse = true → w.housesOwned = some n →
      3 ≤ n → DealKind w
  /-- 법 제96조 제2항 제9호, 시행령 제162조의2 제5항(대통령령 제19254호, 2006. 1. 1. 이후 양도분):
  2주택 이상을 소유한 1세대의 주택 양도. -/
  | twoHouses (n : Nat) : EraD w → DecHas w 19254 20060101 → w.isHouse = true → w.housesOwned = some n →
      2 ≤ n → DealKind w
  /-- 법 제96조 제2항 제8호(법률 제7837호, 2006. 1. 1. 이후 양도분): 비사업용 토지. -/
  | nonBusiness : EraD w → LawHas w 7837 20060101 → w.nonBusinessLand → DealKind w

/-- 거래의 성질에 따른 실지거래가액 사유를 갖췄다.
구 시행령 제170조 제4항 제1호·제2호는 실지거래가액을 확인할 수 있는 경우여야 한다.
양쪽을 모두 실지거래가액으로 하려면 양쪽이 확인되어야 한다(같은 조 제1항 본문·단서).
[법리 confirm_until_trial] 과세관청의 조사나 사실심 변론종결 때까지 제출된 자료로 확인되면 된다(89누3717, 87누767, 87누87).
[법리 no_guess] 실지거래가액이 밝혀지지 않으면 추정한 금액을 실지거래가액으로 삼을 수 없다(93누23930, 91누7668). -/
def DealGround (w : World) : Prop := DealKind w ∧ (EraB w → Found w ∨ LumpFound w)

/-- 단순한 교환이면 실지양도가액을 확인할 수 없다. [법리 plain_exchange] 목적물의 금전가치를 표준으로 하는 가치적 교환으로서
시가감정과 차액 정산을 한 때에는 확인할 수 있다(92누14472, 96누860, 94누6840, 98두19841).
[법리 valued_exchange] 당사자가 가액을 쳐서 차액을 정산했어도 시가감정이 없었으면 단순한 교환이다(98두19841 s10). -/
def PlainExchange (w : World) : Prop := w.exchange = true ∧ w.exchangeAppraised = some false

/-- 신고한 가액이나 제출한 증빙서류로 취득 및 양도 당시의 실지거래가액이 확인된다고 할 수 없는 사정. 조문은 "취득 및 양도 당시의
실지거래가액"을 요구하므로(구 시행령 제170조 제4항 제3호) 어느 한쪽만 그래도 사유가 서지 않는다. -/
inductive Unprovable (w : World) : Prop
  /-- 법원이 어느 증거로도 한쪽의 실지거래가액을 확인할 수 없다고 인정했다. 신고 때 낸 서류로도 확인되지 않는다. -/
  | unclear : Unclear w → Unprovable w
  /-- 취득 쪽 증빙이 `FiledDoc`에 적은 서류뿐이다. -/
  | acqDoc (d : FiledDoc) : w.acqDoc = some d → Unprovable w
  /-- 양도 쪽 증빙이 `FiledDoc`에 적은 서류뿐이다. -/
  | saleDoc (d : FiledDoc) : w.saleDoc = some d → Unprovable w
  /-- [법리 real_price] 실지거래가액은 시가가 아니라 거래 당시 급부의 대가로 실지 약정된 금액이다(97누6629, 92누14472).
  취득할 때 가액도 대가의 액수도 정하지 않았으면 그런 금액이 없다. -/
  | noAcqPrice : w.acqUnfixed = true → Unprovable w
  /-- 양도한 자산 가운데 일부의 실지취득가액을 인정할 증거가 없다. -/
  | partAcq : w.partAcqUnknown = true → Unprovable w
  /-- 단순한 교환이어서 실지양도가액을 확인할 수 없다. -/
  | plainExchange : PlainExchange w → Unprovable w

/-- 신고한 가액 또는 제출한 증빙서류로 취득 및 양도 당시의 실지거래가액이 확인된다. -/
def FilingProves (w : World) : Prop := w.filingConfirmed ∧ ¬ Unprovable w

/-- 납세자의 신고에 따른 실지거래가액 사유를 갖췄다. -/
inductive FilingGround (w : World) : Prop
  /-- 구 시행령 제170조 제4항 제3호(대통령령 제10977호, 제14083호 개정 전): 양도자가 신고 때 제출한 증빙서류로
  취득 및 양도 당시의 실지거래가액을 확인할 수 있는 경우.
  [법리] 확정신고기한까지 증빙서류를 제출했으면 신고가 없어도 된다(90누5429). -/
  | docs : EraB w → DecLacks w 14083 19940101 → w.docsByFinalDeadline = true → FilingProves w →
      FilingGround w
  /-- 같은 호(대통령령 제14083호, 1994. 1. 1. 이후 양도분): 양도자가 실지거래가액으로 신고한 경우.
  [법리] 신고한 가액이 실지거래가액으로 확인되어야 한다(99두7227). -/
  | filed94 : EraB w → DecHas w 14083 19940101 → FiledActual w → FilingProves w → FilingGround w
  /-- 시행령 제166조 제4항 제3호(대통령령 제14860호): 양도자가 증빙서류를 갖추어 실지거래가액을 신고한 경우.
  제5항 제3호: 신고한 실지거래가액이 확인되지 않으면 제외할 수 있다. -/
  | filed96 : EraC w → FiledActual w → FilingProves w → FilingGround w
  /-- 법 제96조 제1항 제6호(법률 제6051호): 양도자가 증빙서류와 함께 확정신고기한까지 실지거래가액을 신고한 경우.
  신고가액이 사실과 다르면 확인된 가액으로 경정한다(법 제114조 제4항 단서).
  [법리] 확정신고기한까지 그 신고의 효력이 유지되어야 한다(2009두5237). -/
  | filed00 : EraD w → EffectiveActualFiling w → w.docsByFinalDeadline = true → FilingGround w

/-- 구 시행령 제170조 제4항 제2호 단서(대통령령 제12767호): 투기성이 없는 거래는 실지거래가액 적용 대상에서
제외할 수 있다.
[법리] 유형에 해당해도 정상적인 경제행위로서 투기성이 없으면 기준시가 원칙으로 돌아간다(92누619, 98두2461).
두 판결 모두 구 시행령 제170조 사안이다. 시행령 제166조 제5항(1996년 이후 결정분)의 제외는 출처 판결이 없어
넣지 않았다(그 시기에는 단기매매차익 목적·조세회피 목적이 제4항의 요건이다). -/
def DealExcluded (w : World) : Prop :=
  EraB w ∧ DecHas w 12767 19890801 ∧ w.nonSpeculative

/-- 구 시행령 제170조 제4항 제1호(제12767호로 삭제 전)의 사유가 있다: 법인 등과 한 거래의 실지거래가액이 확인된다.
[법리] 이때는 신고가 없어도, 과세관청의 조사나 사실심 변론종결 때까지 낸 자료로 확인되면 실지거래가액에 의하고
(양쪽이 확인되면 양쪽 모두, 한쪽만 확인되면 그쪽만: 제170조 제1항 단서), 양쪽을 모두 기준시가로 할 수 없다
(87누767, 89누3717). -/
def PublicGround (w : World) : Prop := EraB w ∧ DecLacks w 12767 19890801 ∧ PublicConfirmed w

/-- 같은 항 제2호(제12767호 개정 전)의 사유가 있다: 국세청장이 지정하는 거래에서 양도 또는 취득 당시의 실지거래가액을
확인할 수 있다. [법리 claim_until_trial] 이때도 제1호처럼 신고가 없어도 납세자가 실지거래가액에 의한 산정을 구할 수 있다
(92누7290, 91누10701). -/
def DirectiveGround (w : World) : Prop :=
  EraB w ∧ DecLacks w 12767 19890801 ∧
    (w.directiveDeal ∨ ((∃ t, w.transferDate = some t ∧ 19870126 ≤ t) ∧ w.asset = .realty ∧ WithinYear w)) ∧
    ((∃ p, w.transferPrice = some p) ∨ ∃ a, w.acqPrice = some a)

/-- 거래의 성질 때문에 과세관청이 양쪽을 모두 기준시가로 산정할 수 없다. 납세자도 이 사유를 내세워 실지거래가액에 의한 산정을 구할 수
있다는 뜻이다.
* 1989. 7. 31.까지 양도분: 구 시행령 제170조 제4항 제1호·제2호의 거래에서 실지거래가액이 확인된다. 1989. 8. 1. 전의 양도는
  1991. 1. 1. 전의 양도이므로, 양도일이 없을 때는 법률 표기로도 가른다(법률 제4281호 전).
* 2000. 1. 1. 이후 양도분: 법 제96조 제1항 각 호(제1호~제5호, 제6호의2, 제7호)의 거래는 실지거래가액에 "의한다".
* 1989. 8. 1. 이후의 구 시행령 제170조 제4항 제2호는 넣지 않는다. [법리 spec_not_for_taxpayer] 투기거래를 불리하게 규율하려는
  것이어서, 제3호 요건을 못 갖춘 납세자가 내세울 수 없다(96누631, 93누852).
* 1996년 이후 결정분의 시행령 제166조 제4항 제1호·제2호도 같은 까닭으로 넣지 않았다. [법리 spec96_not_for_taxpayer] 이 조문을
  두고 그렇게 말한 판결은 찾지 못했다(96누631은 제170조 사안이다). -/
def DealBinds (w : World) : Prop :=
  (LawLacks w 4281 19910101 ∧ (PublicGround w ∨ DirectiveGround w)) ∨ (EraD w ∧ DealKind w)

/-! ## 실지거래가액 원칙 시기의 기준시가 사유 -/

/-- 1975~1982년 양도분을 기준시가로 산정할 수 있다.
* 구 법 제23조 제4항·제45조 제1항 제1호(법률 제3271호 개정 전): 실지거래가액이 불분명한 경우.
* 구 시행령 제170조 제3항(대통령령 제9698호·제10120호): 예정신고·확정신고를 하지 않은 경우.
  [법리] 신고가 없으면 실지거래가액이 불분명한 것으로 추정될 뿐이고, 자료로 실지거래가액이 밝혀지면
  실지거래가액에 의한다(83누553, 85누92, 89누1377). 그래서 신고가 없어도 `Unclear`가 있어야 한다. -/
def OldStandardGround (w : World) : Prop :=
  OldActualEra w ∧ Unclear w ∧ (Law1975 w ∨ NoFiling w)

/-- 실지거래가액 원칙 자산(주식 등)의 기준시가 사유: 실지거래가액을 확인할 수 없는 경우
(구 법 제23조 제4항 제2호 단서·구 시행령 제170조 제5항, 법 제96조 제2호 단서; 법률 제6051호 전까지). -/
def ShareUnclear (w : World) : Prop :=
  w.asset = .share ∧ LawHas w 4281 19910101 ∧ LawLacks w 6051 20000101 ∧ Unclear w

/-! ## 한쪽만 확인되는 경우와 세액의 한도 -/

/-- 구 시행령 제170조 제1항 단서(대통령령 제10977호 이후): 제4항 제1호·제2호의 거래로서 한쪽의 실지거래가액만
확인되면 확인된 쪽은 실지거래가액, 다른 쪽은 기준시가(1990. 9. 1.부터 환산가액)로 한다. -/
def MixedOk (w : World) : Prop := EraB w ∧ DealKind w ∧ OneSideFound w

/-- [법리 ceiling] 기준시가로 산정한 양도차익이 확인된 실지양도가액을 넘는다(83누106, 87누483, 92누15352). -/
def GainOver (w : World) : Prop :=
  ∃ g p, w.standardGain = some g ∧ w.transferPrice = some p ∧ p < g

/-- 실지양도가액. 법원이 인정한 금액이거나, 매매계약에서 대금으로 약정한 금액이다. [법리 real_price] 실지거래가액은 거래 당시 급부의
대가로 실지 약정된 금액이다(97누6629, 92누14472). 그래서 약정한 대금을 나중에 다른 물건으로 대물변제받았는지는 묻지 않는다. -/
def ActualSale (w : World) (p : Int) : Prop := w.transferPrice = some p ∨ w.saleAgreed = some p

/-- [법리 ceiling] 기준시가에 의한 양도차익에 기초한 세액이 실지거래가액에 의한 양도차익을 넘는다(98두8827, 97누16190, 2001두5026).
실지 양도차익은 실지양도가액에서 실지취득가액을 뺀 금액으로 본다. -/
def TaxOver (w : World) : Prop :=
  ∃ t p a, w.standardTax = some t ∧ ActualSale w p ∧ w.acqPrice = some a ∧ p - a < t

/-- [법리 ceiling] 기준시가로 양도차익을 산정해야 하는 경우에도 그 양도차익은 실지양도가액을, 그에 기초해 산출한 세액은 실지거래가액에
의한 양도차익을 넘을 수 없다(96누860이 둘을 함께 말한다). 넘는 부분의 과세는 위법하다. 넘는다는 것은 납세자가 증명한다(97누14187,
98두8827). -/
def CeilingExceeded (w : World) : Prop := GainOver w ∨ TaxOver w

/-! ## 2000년부터의 추계 -/

/-- 추계할 수 있는 시기와 상태: 법률 제6051호(2000. 1. 1. 시행) 제114조 제5항(지금 제7항), 부칙 제5조 제1항
(시행 후 최초로 양도하는 분부터). 양도가액·취득가액을 실지거래가액에 의하는 경우(새 실지거래가액 원칙 시기, 또는
기준시가 원칙 시기의 신고·거래 사유)로서, 취득 또는 양도 당시의 실지거래가액을 확인할 수 없어야 한다. -/
def EstimateOpen (w : World) : Prop :=
  LawHas w 6051 20000101 ∧ Unclear w ∧
    (NewActualEra w ∨ (StdEra w ∧ (FilingGround w ∨ (DealGround w ∧ ¬ DealExcluded w))))

/-! ## 결론 -/

/-- 양도차익을 기준시가로 산정하여야 한다(납세자가 실지거래가액에 의한 산정을 구할 수 없다): 기준시가 원칙 시기에 신고 사유도 없고,
거래의 성질에 따라 양쪽 기준시가를 막는 사유(`DealBinds`)도 없다. 처분이 무엇을 썼는지는 말하지 않는다. -/
def StdBasis (w : World) : Prop := StdEra w ∧ ¬ FilingGround w ∧ ¬ DealBinds w

/-- 과세관청이 쓴 기준이 법령에 맞다.
* 실지거래가액: 1975~1982년 양도분은 실지거래가액이 모두 확인된다. 새 실지거래가액 원칙 시기다. 기준시가 원칙
  시기에는 신고 사유가 있거나, 거래 사유가 있고 투기성 없는 거래로 제외되지 않는다.
* 기준시가: 기준시가로 산정하여야 한다(`StdBasis`). 또는 실지거래가액 원칙 시기에 기준시가 사유를 갖췄다.
* 혼합: 구 시행령 제170조 제1항 단서. -/
def Lawful (w : World) : Prop :=
  match w.assessed with
  | .actual =>
    (OldActualEra w ∧ Found w) ∨ NewActualEra w ∨
    (StdEra w ∧ (FilingGround w ∨ (DealGround w ∧ ¬ DealExcluded w)))
  | .standard => StdBasis w ∨ OldStandardGround w ∨ ShareUnclear w
  | .mixed => MixedOk w
  | .estimated => EstimateOpen w ∧ w.estimable

/-- 과세관청이 쓴 기준을 쓸 수 없다(또는 세액이 한도를 넘는다).
* 실지거래가액으로 과세했으나: 실지거래가액 원칙 시기에 기준시가 사유가 있다. 또는 기준시가 원칙 시기에
  신고 사유가 없고, 거래 사유도 없거나 투기성이 없어 제외되거나 취득할 때 가액을 정하지 않아 실지취득가액이 없다.
* 기준시가로 과세했으나: 실지거래가액 원칙 시기에 실지거래가액이 모두 확인된다. 또는 기준시가 원칙 시기에
  신고 사유를 갖췄다. 또는 1989. 8. 1. 전의 거래 사유가 있다(`PublicGround`, `DirectiveGround`). 또는 세액이 한도를 넘는다.
* 혼합으로 과세했으나: 1980~1982년 양도분이다([법리] 1982년까지의 구 시행령 제170조 제1항 단서(대통령령 제9698호로
  신설)는 모법에 근거가 없어 무효다: 83누738). 또는 양쪽 실지거래가액이 모두 확인된다(89누3717). -/
def Unlawful (w : World) : Prop :=
  match w.assessed with
  | .actual => OldStandardGround w ∨ (StdEra w ∧ ¬ FilingGround w ∧ (¬ DealGround w ∨ DealExcluded w ∨ w.acqUnfixed = true))
  | .standard =>
    ((OldActualEra w ∨ NewActualEra w) ∧ Found w) ∨ (StdEra w ∧ FilingGround w) ∨ PublicGround w ∨
    CeilingExceeded w ∨ DirectiveGround w
  | .estimated => LawHas w 6051 20000101 ∧ Found w
  | .mixed => (OldActualEra w ∧ DecHas w 9698 19800101) ∨ (EraB w ∧ DealKind w ∧ Found w)

/-! ## 2027-01에 더한 규칙

`Lawful`·`Unlawful`은 그대로 두고, 그것이 담지 않는 쟁점의 결론을 따로 정의했다. 모두 결론의 일부만 말한다(약한 목표). -/

/-- 훈령 제980호 제72조 제3항 가운데 무효인 호. [법리] 제8호(공정과세위원회 자문을 거쳐 세무서장이 투기거래로 인정한 때)는
식별 기준 없이 과세관청의 주관적 판단에 맡겨 조세법률주의에 위배되어 무효다(89누8149, 90누3768, 90누2543). 제1호·제5호는
유효하다(91누10701). 나머지 호는 정하지 않는다. -/
inductive ItemVoid : Nat → Prop
  | eight : ItemVoid 8

/-- 과세관청이 실지거래가액으로 과세하면서 근거로 든 지정 거래 사유가 무효인 규정이다. 구 시행령 제170조 제4항 제2호가
국세청장에게 지정을 맡긴 시기(1989. 7. 31.까지 양도분)만 본다. 다른 사유가 있는지는 말하지 않는다. -/
def CitedItemVoid (w : World) : Prop :=
  StdEra w ∧ DecLacks w 12767 19890801 ∧ w.assessed = .actual ∧ ∃ n, w.citedItem = some n ∧ ItemVoid n

/-- [법리] 1989. 8. 1. 전의 구 시행령 제170조 제4항 제1호·제2호는 증빙서류의 제출기한이나 원용할 수 있는 사람을 한정하지
않았다. 그래서 신고를 하지 않은 양도자도 그 거래에 해당하면 사실심 변론종결 때까지 실지거래가액을 확인할 자료를 내서
실지거래가액에 의한 산정을 구할 수 있다(92누7290, 91누10701). 1989. 8. 1. 이후의 제2호에는 적용되지 않는다(96누631). -/
def ClaimableUntilTrial (w : World) : Prop := EraB w ∧ DecLacks w 12767 19890801 ∧ DealKind w

/-- [법리] 1989. 8. 1. 이후의 구 시행령 제170조 제4항 제2호 유형에 해당해도, 실지거래가액에 따른 양도차익이 기준시가에 의한
양도차익에 미치지 못하면 과세관청은 그 거래를 실지거래가액 적용대상에서 제외하고 기준시가로 과세할 수 있다
(93누852, 93누15090). 신고 사유(제3호)가 있는지는 말하지 않는다. -/
def StdDespiteSpec (w : World) : Prop :=
  EraB w ∧ DecHas w 12767 19890801 ∧ w.assessed = .standard ∧ w.actualGainBelowStd = true

/-- 기준시가 과세의 세액이 실지 양도차익의 한도를 넘어 위법하다. 실지양도가액을 확인할 수 없는 단순한 교환에는 한도를 댈 수 없다.
[법리 joint_compare] 같은 과세연도에 여러 자산을 양도했으면 자산마다 견주지 않고, 모두 합쳐 정산한 실지 양도차익과 견준다
(97누11829, 98두8827). 그래서 함께 양도한 자산 가운데 일부의 실지취득가액을 모르면 견줄 금액이 없고, 한도를 넘는다고 할 수 없다. -/
def TaxCeilingDue (w : World) : Prop := TaxOver w ∧ ¬ PlainExchange w ∧ w.partAcqUnknown = false

/-- 기준시가 과세가 실지양도가액·실지 양도차익의 한도를 넘어 위법하다. -/
def CeilingDue (w : World) : Prop := (GainOver w ∧ ¬ PlainExchange w) ∨ TaxCeilingDue w

/-- 취득가액으로 쓴 값이 법령상 취득 당시의 실지거래가액으로 인정된다: 실지거래가액 자체이거나, 2000. 1. 1. 이후 양도분에서
상속받은 자산에 쓴 상속개시일 현재 상증법 평가액이다(시행령 제163조 제9항, 대통령령 제16664호. [법리] 이 조항은
법 제97조 제5항의 위임에 따른 것으로 유효하다: 2006두1326). 단서(개별공시지가 고시 전에 취득한 토지 등은 다른 가액과
비교한다) 때문에 취득 당시 개별공시지가가 고시되어 있던 토지만 본다. 증여받은 자산도 같은 항이 정하지만, 대통령령
제18173호부터 상증법 제33조~제42조의 증여를 빼므로 넣지 않는다. -/
def AcqCountsActual (w : World) : Prop :=
  w.acqUsed = some .actual ∨
  (LawHas w 6051 20000101 ∧ w.acqMode = some .inherit ∧ w.landPriceNoticed = true ∧
    w.acqUsed = some .inheritTaxValue)

/-- 양도가액과 취득가액에 쓴 값의 짝이 법 제100조 제1항(법률 제6051호, 2000. 1. 1. 이후 양도분)에 맞다: 양도가액을
실지거래가액(기준시가가 아닌 추계가액 포함)에 의하면 취득가액도 실지거래가액(매매사례가액·감정가액·환산가액 포함)에 의하고,
양도가액을 기준시가에 의하면 취득가액도 기준시가에 의한다. 추계방법의 순서는 보지 않는다. -/
def PairOk (w : World) : Prop :=
  LawHas w 6051 20000101 ∧
  (((w.transferUsed = some .actual ∨ w.transferUsed = some .comparable ∨ w.transferUsed = some .appraisal) ∧
      (AcqCountsActual w ∨ w.acqUsed = some .comparable ∨ w.acqUsed = some .appraisal ∨
        w.acqUsed = some .converted)) ∨
   (w.transferUsed = some .standard ∧ w.acqUsed = some .standard))

/-- 부담부증여한 자산을 실지거래가액 사유가 있어도 추계로 결정할 수 있다(법 제114조 제5항, 법률 제6051호).
[법리] 실지거래가액은 거래대금 그 자체나 급부의 대가로 약정한 금액이고(97누6629), 부담부증여에서 수증자가 인수한 채무액은
그런 대금이 아니어서 실지양도가액을 확인할 수 없는 경우에 해당한다(2006두7171). 매매사례가액·감정가액이 있는지(시행령
제176조의2 제3항의 순서)와 과세관청이 추계라고 밝혔는지는 말하지 않는다. 시행령 제159조가 양도가액을 상증법 평가액으로
정한 뒤(대통령령 제20618호, 2008. 2. 22. 시행)에는 쓰지 않는다. -/
def GiftEstimateOpen (w : World) : Prop :=
  LawHas w 6051 20000101 ∧ DecLacks w 20618 20080222 ∧ w.burdenedGift = true ∧
    (NewActualEra w ∨ (StdEra w ∧ (FilingGround w ∨ (DealGround w ∧ ¬ DealExcluded w))))

/-- 부동산을 취득할 수 있는 권리다(구 시행령 제44조 제4항 제2호). [법리 subscription_right] 주택청약예금증서의 양도는 당첨되면
아파트를 분양받을 수 있는 권리의 양도여서 여기에 든다(85누424, 85누332). -/
def IsRealtyRight (w : World) : Prop := w.asset = .realtyRight ∨ w.asset = .housingSubscription

/-- 기준시가라고 내세운 값이 법령이 정한 기준시가가 아니다. 1982년까지 토지·건물과 부동산을 취득할 수 있는 권리의 기준시가는
국세청장이 정하는 특정지역의 배율방법에 의한 가액이거나 지방세법상의 과세시가표준액에 의한 가액이다(구 법 제60조,
구 시행령 제115조 제1항 제1호, 대통령령 제10977호로 개정되기 전). -/
def NotStdValue (w : World) : Prop :=
  OldActualEra w ∧ (w.asset = .realty ∨ IsRealtyRight w) ∧
    ∃ s, w.stdSource = some s ∧ s ≠ .multiplier ∧ s ≠ .localTaxBase

/-- 1982년까지의 양도에서 양도가액은 확인된 실지양도가액으로 한다(구 소득세법 제23조 제4항). [법리 presumption_rebuttable] 신고가 없어도
자료로 실지거래가액이 밝혀지면 그에 의한다(83누553). -/
def SaleByActual (w : World) : Prop := OldActualEra w ∧ ∃ p, w.transferPrice = some p

/-- 토지의 기준시가를 배율방법이 아니라 양도·취득가액 모두 지방세법상의 과세시가표준액으로 정하여야 한다. 1980. 1. 1.부터
1987. 5. 7.까지 양도한 토지로서 구 시행령 제115조 제1항 제1호·제3항의 해석이다. [법리 zone_at_acq] 양도 당시 특정지역에
들었어도 취득 당시에 들지 않았으면 배율방법도 제3항의 환산방법도 쓸 수 없다(86누576, 90누8558, 84누244). -/
def StdByLocalTax (w : World) : Prop :=
  DecHas w 9698 19800101 ∧ DecLacks w 12154 19870508 ∧ w.asset = .realty ∧
    ∃ a z, w.acqDate = some a ∧ w.multiplierZone = some z ∧ a < z

/-- 처분이 쓴 취득가액이 바른 취득가액보다 적지 않다. [법리 no_harm] 과세처분의 적법 여부는 정당한 세액을 넘는지로 가린다(97누19687).
취득가액을 바른 금액보다 높게 잡은 잘못은 양도차익과 세액을 줄일 뿐이어서 처분을 취소할 사유가 아니다(92누4710). -/
def AcqNotShort (w : World) : Prop :=
  ∃ u r, w.acqUsedAmount = some u ∧ w.acqRightAmount = some r ∧ r ≤ u

/-- 양도가액에서 공제할 취득가액과 개량비의 합. 취득가액(구 법 제45조 제1항 제1호)과 설비비·개량비(제2호)는 따로 공제한다.
[법리] 실지취득가액이 확인되면, 개량비의 액이 확인되지 않아도 취득가액만 공제하고 취득가액을 기준시가로 바꾸지 않는다
(89누3717). 개량비가 확인되는지 모르면 정하지 않는다. -/
def Costs (w : World) : Option Int :=
  match w.acqPrice, w.improvementFound with
  | some a, some true => some (a + w.improvement)
  | some a, some false => some a
  | _, _ => none

/-- 실지취득가액이 그대로 공제되고 그것만 공제된다. -/
def AcqOnlyCosts (w : World) : Prop := ∃ a, w.acqPrice = some a ∧ Costs w = some a

/-- 구 조세특례제한법 제85조의 기준시가 과세기준일. 사업 예정지역의 지정을 고시한 날이 원칙이다.
[법리] 관광지 조성사업에서는 조성계획 승인일이 아니라 관광지 지정일이다(2013두9618). 정비사업에서는 정비구역 지정일이다
(구 조특법 시행령 제79조의2 제1항 별표 7, 2009두14088이 인용한 내용).
고시한 날이 지정지역 지정 뒤면 지정지역 지정일, 사업인정고시일부터 소급해 2년 안이면 그 2년이 되는 날이다
(둘이 겹치는 경우의 우선순위는 조문에 없어 지정지역 지정일을 앞세웠다). -/
def BaseDay (w : World) : Option Nat :=
  match w.project, w.zoneNotice with
  | some _, some n =>
    if w.areaDesignated.any (fun g => decide (g < n)) then w.areaDesignated
    else if w.bizApproval.any (fun b => decide (b - 20000 < n)) then w.bizApproval.map (· - 20000)
    else some n
  | _, _ => none

/-- 그 사업의 시행자에게 양도했다. 사업의 종류를 모르면(`project = none`) 서지 않으므로, 그때 `¬ Special85 w`를 결론으로
쓰면 안 된다. 조문은 "당해 사업시행자에게 양도"할 것을 요구한다(구 조세특례제한법 제85조). [법리 owner_operator] 토지등소유자가
직접 시행하는 도시환경정비사업에서는 사업시행인가를 받아야 비로소 사업을 시행할 권한이 있으므로(2011두19994), 양도 당시 이미
인가를 받았거나 미리 사업시행자로 지정된 사람이어야 하고, 나중에 인가를 받은 것으로는 안 된다(2009두14088). -/
def SoldToOperator (w : World) : Prop :=
  match w.project with
  | some .ownerRenewal => ∃ o t, w.operatorFixed = some o ∧ w.transferDate = some t ∧ o ≤ t
  | some .tourism => w.toOperator = true
  | none => False

/-- 구 조세특례제한법 제85조(법률 제7322호, 2005. 1. 1. 시행. 법률 제8146호로 삭제)의 특례: 지정지역 안 부동산을 기준시가
과세기준일 전에 취득하여 2006. 12. 31.까지 사업시행자에게 양도하면 기준시가에 의할 수 있다. 실지거래가액으로 신고한
경우(단서)는 뺀다. -/
def Special85 (w : World) : Prop :=
  (∃ t, w.transferDate = some t ∧ 20050101 ≤ t ∧ t ≤ 20061231) ∧ w.inDesignatedArea = true ∧
    (∃ a b, w.acqDate = some a ∧ BaseDay w = some b ∧ a < b) ∧ SoldToOperator w ∧ ¬ FilingGround w

/-! ## 규칙에 관한 일반 정리 -/

/-- 양도일이 있으면 버전은 양도일로 정한다. -/
theorem has_of_date (d : Nat) (b a : Option Nat) (amend : Nat) (eff : Nat) (h : eff ≤ d) :
    Has (some d) b a amend eff := h

theorem lacks_of_date (d : Nat) (b a : Option Nat) (amend : Nat) (eff : Nat) (h : d < eff) :
    Lacks (some d) b a amend eff := h

/-- 신고한 가액·증빙으로 실지거래가액이 확인되지 않으면 1999년까지의 신고 사유는 없다. -/
theorem not_filing_of_not_confirmed (w : World) (hD : ¬ EraD w) (h : ¬ w.filingConfirmed) : ¬ FilingGround w := by
  intro g
  cases g with
  | docs _ _ _ hc => exact h hc.1
  | filed94 _ _ _ hc => exact h hc.1
  | filed96 _ _ hc => exact h hc.1
  | filed00 hd _ _ => exact hD hd

/-- 증빙으로 확인될 수 없는 사정이 있으면 1999년까지의 신고 사유는 없다. -/
theorem not_filing_of_unprovable (w : World) (hD : ¬ EraD w) (h : Unprovable w) : ¬ FilingGround w := by
  intro g
  cases g with
  | docs _ _ _ hc => exact hc.2 h
  | filed94 _ _ _ hc => exact hc.2 h
  | filed96 _ _ hc => exact hc.2 h
  | filed00 hd _ _ => exact hD hd

/-- 1989. 8. 1. 이후(또는 법률 제4281호 이후)의 2000년 전 양도에는 양쪽 기준시가를 막는 거래 사유가 없다. -/
theorem not_binds (w : World) (hD : ¬ EraD w)
    (h : ¬ DecLacks w 12767 19890801 ∨ ¬ LawLacks w 4281 19910101) : ¬ DealBinds w := by
  intro g
  rcases g with ⟨hl, hp | hp⟩ | ⟨hd, _⟩
  · exact h.elim (fun x => x hp.2.1) (fun x => x hl)
  · exact h.elim (fun x => x hp.2.1) (fun x => x hl)
  · exact hD hd

/-- 실지거래가액으로 신고한 적이 없고 기한 안에 증빙도 내지 않았으면 신고 사유는 없다. -/
theorem not_filing_of_unfiled (w : World) (h1 : w.prelim ≠ .actual) (h2 : w.final ≠ .actual)
    (h3 : w.docsByFinalDeadline = false) : ¬ FilingGround w := by
  intro g
  cases g with
  | docs _ _ hd _ => simp [h3] at hd
  | filed94 _ _ hf _ => exact hf.elim h1 h2
  | filed96 _ hf _ => exact hf.elim h1 h2
  | filed00 _ hf _ => exact hf.elim h2 (fun h => h1 h.1)

/-- 1983~1995년에는 실지취득가액이 확인되지 않으면 양쪽을 실지거래가액으로 할 거래 사유를 갖추지 못한다. -/
theorem not_deal_of_acq (w : World) (hB : EraB w) (h : w.acqPrice = none) : ¬ DealGround w := by
  intro ⟨_, hf⟩
  rcases hf hB with ⟨_, ⟨a, ha⟩⟩ | ⟨_, _, ⟨a, ha⟩⟩ <;> simp [ha] at h

/-- 실지양도가액이 확인되지 않아도(함께 양도한 대금을 나눌 경우가 아니면) 같다. -/
theorem not_deal_of_sale (w : World) (hB : EraB w) (h : w.transferPrice = none) (hl : w.lumpTotal = none) :
    ¬ DealGround w := by
  intro ⟨_, hf⟩
  rcases hf hB with ⟨⟨p, hp⟩, _⟩ | ⟨⟨t, h1⟩, _⟩
  · simp [hp] at h
  · simp [hl] at h1

/-- 1989. 8. 1. 이후 양도분에는 법인 등과의 거래 사유(구 시행령 제170조 제4항 제1호)가 없다. -/
theorem not_public_of_date (w : World) (d : Nat) (hd : w.transferDate = some d) (h : 19890801 ≤ d) :
    ¬ PublicGround w := by
  intro ⟨_, hl, _⟩
  simp only [DecLacks, Lacks, hd] at hl
  omega

/-- 취득도 양도도 개인과 한 거래면 법인 등과의 거래 사유가 없다. -/
theorem not_public_of_individual (w : World) (h1 : w.acquiredFrom = .individual)
    (h2 : w.transferredTo = .individual) : ¬ PublicGround w := by
  intro ⟨_, _, hp⟩
  cases hp with
  | inl h => exact h.1 h1
  | inr h => exact h.1 h2

/-- 구 시행령 제170조 제4항이 적용되는 시기가 아니면 법인 등과의 거래 사유가 없다. -/
theorem not_public_of_not_eraB (w : World) (h : ¬ EraB w) : ¬ PublicGround w := fun hp => h hp.1

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  transferDate := none
  acqDate := none
  assessDate := none
  lawBefore := none
  lawAsOf := none
  decreeBefore := none
  decreeAsOf := none
  asset := .realty
  acquiredFrom := .individual
  transferredTo := .individual
  unregistered := false
  isHouse := false
  housesOwned := none
  inDesignatedArea := false
  transferPrice := none
  acqPrice := none
  prelim := .none
  final := .none
  docsByFinalDeadline := false
  assessed := .standard
  standardGain := none
  standardTax := none
  filingConfirmed := False
  directiveDeal := False
  largeScale := False
  unfairMeans := False
  speculativeByRule := False
  nonSpeculative := False
  shortTermPurpose := False
  highValueHouse := False
  nonBusinessLand := False
  estimable := False

end VJK.PIT.Basis

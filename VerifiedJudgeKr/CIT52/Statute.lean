import VerifiedJudgeKr.Basic

/-!
# 법인세법 제52조, 시행령 제88조: 부당행위계산의 부인

조문 원문은 `data/statutes/법인세법/` 아래 버전별 파일에 있다.

* 법 제52조 제1항: 내국법인의 행위·소득금액 계산이 특수관계인과의 거래로 조세 부담을
  부당하게 감소시킨 것으로 인정되면, 그 행위·계산과 관계없이 소득금액을 계산한다.
  (1999. 1. 1. 전에 개시한 사업연도는 구 법인세법 제20조, 구 시행령 제46조.)
* 시행령 제88조 제1항: "부당하게 감소시킨 것으로 인정되는 경우"의 유형(각 호).
* 시행령 제88조 제3항(2007. 2. 28. 신설): 제1·3·6·7·9호는 시가와 거래가액의 차액이
  3억원 이상이거나 시가의 5% 이상인 경우에만 적용한다.
* 시행령 제88조 제4항: 제3항은 상장주식을 한국거래소에서 거래한 경우 적용하지 않는다.

이 파일은 사실관계(`Facts`)를 받아 결론(`Verdict`)을 내는 규칙 두 개를 정의한다.

* `literal`: 조문 문언만 옮긴 규칙(보정 전).
* `calibrated`: 보정용 판례(2000~2014년 선고)의 법리로 요건을 채운 규칙.

두 규칙이 보정용 판례를 각각 몇 건 재현하는지는 `Calibration` 모듈이 theorem으로 보인다.
-/

namespace VJK.CIT52

/-! ## 조문 버전

결정(docs/handoff.md, 2026-12-18): 판례 참조조문에 "구 법인세법(… 제N호로 개정되기 전의 것)" 표기가
있으면 그 공포번호로 버전을 맞추고, 없으면 납세의무 성립 사업연도와 부칙 적용례로 고른다.
선고일은 쓰지 않는다. -/

/-- 판례 참조조문의 명시적 버전 표기. `lawBefore = some n`은
"법률 제n호로 개정되기 전의 것"이라는 뜻이다. -/
structure Citation where
  lawBefore : Option Nat := none
  decreeBefore : Option Nat := none
  deriving Repr, DecidableEq

/-- 부당행위계산 부인의 근거 조문 체계. -/
inductive LawRegime
  /-- 구 법인세법 제20조, 구 시행령 제46조 (1998. 12. 28. 법률 제5581호 전문개정 전) -/
  | old20
  /-- 법인세법 제52조, 시행령 제88조 -/
  | art52
  deriving Repr, DecidableEq

/-- 법률 제5581호 부칙 제2조: 1999. 1. 1. 이후 최초로 개시하는 사업연도분부터 적용. -/
def lawRegime (c : Citation) (fyStart : Option Date) : Option LawRegime :=
  match c.lawBefore with
  | some n => some (if n ≤ 5581 then .old20 else .art52)
  | none => fyStart.map fun s => if s ≥ 19990101 then .art52 else .old20

/-- 시행령 버전 하나가 개정 `amendNo`(공포번호)를 포함하는가와 그 부칙 적용례를 함께 판단한다.
명시 표기 "제n호로 개정되기 전의 것"이 있으면 `amendNo < n`일 때만 포함한다.
`applies`는 부칙 적용례(사업연도 개시일·거래일 조건)다. 판단할 날짜가 없으면 `none`. -/
def decreeFeature (c : Citation) (amendNo : Nat) (applies : Option Bool) : Option Bool :=
  match c.decreeBefore with
  | some n => if amendNo < n then applies else some false
  | none => applies

/-- 시행령 제88조 제3항(차액 기준). 대통령령 제19891호(2007. 2. 28.) 부칙 제17조:
"이 영 시행 후 최초로 거래하는 분부터 적용한다." -/
def thresholdInForce (c : Citation) (actDate : Option Date) (actBefore : Option Date := none) :
    Option Bool :=
  decreeFeature c 19891 <|
    match actDate, actBefore with
    | some d, _ => some (d ≥ 20070228)
    | none, some b => if b ≤ 20070228 then some false else none
    | none, none => none

/-- 시행령 제87조 제1항 후단("본인도 특수관계인의 특수관계인으로 본다", 쌍방관계).
대통령령 제23589호(2012. 2. 2.) 부칙 제2조: 2012. 1. 1. 이후 최초로 개시하는 사업연도분부터 적용. -/
def bidirectionalInForce (c : Citation) (fyStart : Option Date) : Option Bool :=
  decreeFeature c 23589 (fyStart.map (· ≥ 20120101))

/-! ## 사실관계 -/

/-- 시행령 제88조 제1항 각 호(구 시행령 제46조 제2항 각 호를 대응시킨다). -/
inductive Kind
  /-- 1호: 자산 고가매입·현물출자, 과대상각 (구 46②1·4) -/
  | overpricedPurchase
  /-- 2호: 무수익 자산 매입·비용 부담 (구 46②2·3) -/
  | unprofitableAsset
  /-- 3호: 자산 무상·저가 양도 (구 46②4) -/
  | underpricedTransfer
  /-- 4호: 불량자산 차환, 불량채권 양수 (구 46②5) -/
  | badAsset
  /-- 5호: 출연금 대신 부담 (구 46②6) -/
  | contributionBurden
  /-- 6호: 금전·자산·용역의 무상·저율 대부·제공 (구 46②7) -/
  | underpricedLending
  /-- 7호: 금전·자산·용역의 고율 차용·제공받음 (구 46②8) -/
  | overpricedBorrowing
  /-- 8호 나목: 신주를 시가보다 높은 가액으로 인수 (구법에는 8호가 없어 46②4·9로 의율) -/
  | newShareOverpriced
  /-- 8호(나목 외)·8호의2: 그 밖의 자본거래로 다른 주주 등에게 이익 분여 -/
  | capitalTxn
  /-- 9호: 채권 회수 지연(무상 대부에 준함) -/
  | delayedCollection
  /-- 9호: 그 밖의 이익 분여 -/
  | otherBenefit
  deriving Repr, DecidableEq

/-- 가격 비교의 방향. `above`: 거래가액이 시가보다 높으면 문제. `below`: 낮으면 문제. -/
inductive Direction | above | below
  deriving Repr, DecidableEq

def Kind.direction : Kind → Option Direction
  | .overpricedPurchase => some .above
  | .overpricedBorrowing => some .above
  | .newShareOverpriced => some .above
  | .underpricedTransfer => some .below
  | .underpricedLending => some .below
  | .delayedCollection => some .below
  | _ => none

/-- 시행령 제88조 제3항이 적용되는 호(1·3·6·7·9호). -/
def Kind.thresholdKind : Kind → Bool
  | .overpricedPurchase | .underpricedTransfer | .underpricedLending
  | .overpricedBorrowing | .delayedCollection | .otherBenefit => true
  | _ => false

/-- 거래 상대방과의 관계. 판정은 행위 당시를 기준으로 한다(시행령 제88조 제2항). -/
inductive Relation
  /-- 납세의무자 법인을 기준으로 상대방이 특수관계인이다. -/
  | taxpayerSide
  /-- 상대방을 기준으로 할 때만 납세의무자가 그 특수관계인이다(일방관계). -/
  | counterpartySideOnly
  /-- 특수관계가 없다. -/
  | none
  deriving Repr, DecidableEq

/-- 시가와 거래가액에 관한 사실인정. -/
inductive PriceFinding
  /-- 가격 비교가 필요 없는 유형이다. -/
  | notNeeded
  /-- 시가와 거래가액이 금액으로 확정됐다. `qty`는 단가일 때의 수량이다. -/
  | amounts (market price : Int) (qty : Nat := 1)
  /-- 금액은 판결문에 없으나 법원이 시가와의 괴리(유형의 방향)를 인정했다.
  `thresholdMet`은 제88조 제3항 기준 충족 여부(알 수 없으면 `none`). -/
  | deviates (thresholdMet : Option Bool := none)
  /-- 거래가액이 시가 범위 안이다. -/
  | withinMarket
  /-- 과세관청이 시가(또는 무상·저율 거래라는 사실)를 증명하지 못했다. -/
  | notProven
  deriving Repr, DecidableEq

/-- 법령이 정한 적용 배제 사유. -/
inductive StatutoryExclusion
  /-- 제88조 제1항 제6호 단서(사택 제공), 구 시행령 제46조 제2항 제7호 단서(무주택 사용인 주택자금). -/
  | employeeHousing
  /-- 제88조 제1항 제3호·제6호 단서(주식매수선택권 등). -/
  | stockOption
  deriving Repr, DecidableEq

/-- 경제적 합리성에 관한 사실인정. -/
inductive Rationality
  /-- 거래를 정당화할 특별한 사정이 드러나지 않았다(판례상 부당성 인정). -/
  | noSpecialCircumstance
  /-- 경제적 합리성을 인정할 사정이 있다. 근거는 문자열로 남긴다. -/
  | present (reason : String)
  /-- 사실심이 경제적 합리성을 심리하지 않았다(대법원 파기환송 사유). -/
  | unexamined
  deriving Repr, DecidableEq

/-- 한 쟁점의 사실관계. 필드 기본값은 "판결문에서 문제되지 않음"을 뜻한다. -/
structure Facts where
  citation : Citation := {}
  /-- 납세의무가 성립한 사업연도의 개시일. -/
  fyStart : Option Date := none
  /-- 문제된 거래(행위)일. -/
  actDate : Option Date := none
  /-- 거래일을 모를 때, 판결문이 밝힌 마지막 사업연도 등으로 알 수 있는 거래일의 상한(이 날 전에 거래했다).
  버전 선택에 선고일을 쓰지 않으므로, 이 상한도 판결문의 사업연도·거래 경위에서만 잡는다. -/
  actBefore : Option Date := none
  relation : Relation := .taxpayerSide
  kind : Kind
  price : PriceFinding := .notNeeded
  /-- 한국거래소에서 상장주식을 거래했다(시행령 제88조 제4항). -/
  listedExchange : Bool := false
  exclusions : List StatutoryExclusion := []
  /-- 비영리법인의 고유목적사업을 위한 거래다(수익사업이 아니다). -/
  nonprofitOwnPurpose : Bool := false
  /-- 회수 지연 유형: 법인이 그 채권을 아직 보유한다(포기·소멸시효 완성 전). -/
  claimHeld : Bool := true
  /-- 무수익 자산 유형: 그 자산에서 경제적 이익이 생기지 않는다. -/
  assetUnprofitable : Bool := true
  /-- 자본거래 유형: 특수관계인인 다른 주주 등에게 분여된 이익이 있다. -/
  benefitToRelated : Bool := true
  rationality : Rationality := .noSpecialCircumstance
  /-- 조세회피 의도. 판례상 요건이 아니므로 `calibrated`는 이 필드를 읽지 않는다. -/
  avoidanceIntent : Bool := false
  deriving Repr

/-- 결론. `undetermined`는 사실관계로 결론을 낼 수 없다(유보)는 뜻이다. -/
inductive Verdict
  /-- 부당행위계산으로 부인한다. -/
  | deny
  /-- 부인하지 않는다. -/
  | noDeny
  /-- 결론을 유보한다. -/
  | undetermined
  deriving Repr, DecidableEq

/-! ## 계산 규칙: 시가와 차액 -/

/-- 유형 방향으로 본 차액(양수면 문제 되는 방향). -/
def gap (d : Direction) (market price : Int) : Int :=
  match d with
  | .above => price - market
  | .below => market - price

/-- 시행령 제88조 제3항: 차액이 3억원 이상이거나 시가의 100분의 5 이상. -/
def meetsThreshold (market diff : Int) (qty : Nat) : Bool :=
  decide (diff * qty ≥ 300000000) || decide (diff * 100 ≥ market * 5)

/-- 가격 요건의 3값 판단: `some true` 충족, `some false` 불충족, `none` 판단 불가. -/
def priceTest (f : Facts) (threshold : Option Bool) : Option Bool :=
  match f.kind.direction, f.price with
  | _, .notProven => some false
  | none, _ => some true
  | some _, .notNeeded => some true
  | some d, .amounts m p q =>
    let g := gap d m p
    if g ≤ 0 then some false
    else if !f.kind.thresholdKind || f.listedExchange then some true
    else match threshold with
      | some false => some true
      | some true => some (meetsThreshold m g q)
      | none => if meetsThreshold m g q then some true else none
  | some _, .deviates tm =>
    if !f.kind.thresholdKind || f.listedExchange then some true
    else match threshold with
      | some false => some true
      | some true => tm
      | none => match tm with
        | some true => some true
        | _ => none
  | some _, .withinMarket => some false

/-! ## 규칙 1: 문언 규칙 (보정 전)

조문을 문언대로만 읽는다.
* 특수관계는 어느 쪽에서 보든 관계가 있으면 된다.
* "부당하게"는 제88조 제1항 각 호 유형에 해당하는 것으로 본다(경제적 합리성 심사 없음).
* 과세관청이 시가를 주장하면 그 시가로 본다(증명책임 개념 없음). -/

def literal (f : Facts) : Verdict :=
  if f.relation = .none then .noDeny
  else if !f.exclusions.isEmpty then .noDeny
  else
    let price := match f.price with
      | .notProven => { f with price := .deviates none }
      | _ => f
    match priceTest price (thresholdInForce f.citation f.actDate f.actBefore) with
    | some true => .deny
    | some false => .noDeny
    | none => .undetermined

/-! ## 규칙 2: 판례로 보정한 규칙

보정용 판례(2000~2014년 선고 81건)에서 읽은 요건. 각 요건 옆에 근거 판례를 적는다.

1. 특수관계인은 납세의무자 법인을 기준으로 정한다(2008두150 전원합의체, 2011두1832).
   다만 쌍방관계 규정(시행령 제87조 제1항 후단)이 적용되는 사업연도에는 상대방 기준 관계도 포함한다.
2. 비영리법인의 고유목적사업 거래에는 적용하지 않는다(2013두12645).
3. 시가와 무상·저율 거래 사실의 증명책임은 과세관청에 있다(2003두5235, 2003두12493, 2006두8648,
   2007두17892, 2013두10335, 2014두40517).
4. 회수 지연에 따른 인정이자는 채권 보유를 전제로 한다(2007두16561, 2010두4599).
5. 무수익 자산은 경제적 이익이 생기지 않는 자산이어야 한다(2003두13267).
6. 1999년 이후 신주 고가인수는 제1호·제9호가 아니라 제8호 나목으로만 부인하고,
   특수관계인인 다른 주주에게 분여한 이익이 있어야 한다(2012두23488, 2008두8994).
   구법(제20조)에는 제8호가 없어 고가매입으로 의율한다(2002두7005, 2007두5363).
7. 부당성은 경제적 합리성 결여를 뜻하며, 합리성을 인정할 특별한 사정이 있으면 부인하지 않는다
   (97누13184, 2002두1922, 2003두15249 등). 사실심이 이를 심리하지 않았으면 결론을 유보한다(2008두15541).
8. 조세회피 의도는 요건이 아니다(`avoidanceIntent`를 읽지 않는다). -/

/-- 판례로 보정한 특수관계 요건. 3값: 판단할 사업연도가 없으면 `none`. -/
def relatedCal (f : Facts) : Option Bool :=
  match f.relation with
  | .taxpayerSide => some true
  | .none => some false
  | .counterpartySideOnly => bidirectionalInForce f.citation f.fyStart

/-- 유형별 추가 요건(요건 4·5·6). -/
def kindRequirement (f : Facts) : Option Bool :=
  match f.kind with
  | .delayedCollection => some f.claimHeld
  | .unprofitableAsset => some f.assetUnprofitable
  | .capitalTxn => some f.benefitToRelated
  | .newShareOverpriced =>
    match lawRegime f.citation f.fyStart with
    | some .old20 => some true
    | some .art52 => some f.benefitToRelated
    | none => if f.benefitToRelated then some true else none
  | _ => some true

/-- 3값 논리곱(두 항). 하나라도 `some false`면 거짓, 둘 다 `some true`면 참, 그 밖에는 판단 불가. -/
def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

/-- 3값 논리곱(목록). -/
def and3 : List (Option Bool) → Option Bool
  | [] => some true
  | x :: xs => and2 x (and3 xs)

def calibrated (f : Facts) : Verdict :=
  if f.nonprofitOwnPurpose then .noDeny
  else if !f.exclusions.isEmpty then .noDeny
  else
    let rationality : Option Bool := match f.rationality with
      | .noSpecialCircumstance => some true
      | .present _ => some false
      | .unexamined => none
    match and3 [relatedCal f, kindRequirement f,
                priceTest f (thresholdInForce f.citation f.actDate f.actBefore), rationality] with
    | some true => .deny
    | some false => .noDeny
    | none => .undetermined

end VJK.CIT52

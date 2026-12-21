import VerifiedJudgeKr.CIT52.Statute

/-!
# 특수관계인의 범위: 구 시행령 제46조 제1항, 시행령 제87조, 법 제2조 제12호·시행령 제2조

조문 원문은 `data/statutes/법인세법/시행령/제46조`, `제87조`, `제2조`, `법률/제2조`에 버전별로 있다.

`Statute.lean`은 특수관계를 `Relation`(방향 3값)으로 입력받는다. 이 파일은 그 입력을
각 호의 사실(`Tie`)에서 계산한다.

* `literal`: 문언 규칙. 납세의무자 기준이든 상대방 기준이든 어느 한쪽에서 각 호에 해당하면 특수관계로 본다
  (2011년 전원합의체 전의 과세실무·종전 판례의 읽기).
* `calibrated`: 보정 규칙. 납세의무자 법인을 기준으로 각 호에 해당해야 하고, 상대방 기준 관계는
  쌍방관계 규정이 적용되는 사업연도에만 포함한다(2008두150 전원합의체, 2011두1832).

## 버전과 부칙 적용례

| 차이 | 적용 | 근거 |
|---|---|---|
| 구 제46조 제1항 → 제87조 (제1호 경영지배자, 제7호 기업집단 신설) | 1999. 1. 1. 이후 거래분 | 대통령령 제15970호 부칙 제4조 제1항 |
| 구 제46조 제1항 제6호(특약판매자) 삭제 | 1992. 1. 1. 이후 개시 사업연도(부칙 원문 미확인, 시행일 기준) | 대통령령 제13541호 |
| 제7호 "대규모기업집단" → "기업집단", 계열회사 임원 추가 | 2002. 1. 1. 이후 개시 사업연도 | 대통령령 제17457호 부칙 제2조 |
| 소액주주에 비상장법인 주주 포함, 제8호에 "당해 법인" 추가 | 2003. 1. 1. 이후 개시 사업연도 | 대통령령 제17826호 부칙 제2조 |
| 제4·5호 지배적 영향력, 제6호 50% → 30%, 제8호 삭제 | 2012. 2. 2. 이후 거래분 | 대통령령 제23589호 부칙 제21조 |
| 제1항 후단 쌍방관계 | 2012. 1. 1. 이후 개시 사업연도 | 대통령령 제23589호 부칙 제2조 (`bidirectionalInForce`) |
| 제87조 삭제 → 법 제2조 제12호, 시행령 제2조 제5항(2024년부터 제8항) | 2019. 1. 1. 이후 개시 사업연도 | 대통령령 제29529호 부칙 제2조 |
-/

namespace VJK.CIT52.RP

/-! ## 조문 체계 -/

/-- 특수관계인 범위를 정하는 조문 체계. -/
inductive Regime
  /-- 구 시행령 제46조 제1항 -/
  | old46
  /-- 시행령 제87조 -/
  | art87
  /-- 법 제2조 제12호, 시행령 제2조 -/
  | art2
  deriving Repr, DecidableEq

/-- 조문 체계 선택. 명시 표기가 있으면 그 공포번호로, 없으면 거래일(제15970호 부칙 제4조 제1항)과
사업연도 개시일(제29529호 부칙 제2조)로 고른다. 사업연도는 1년을 넘지 않는다고 본다. -/
def regime (c : Citation) (fyStart actDate : Option Date) : Option Regime :=
  match c.decreeBefore with
  | some n => some (if n ≤ 15970 then .old46 else if n ≤ 29529 then .art87 else .art2)
  | none =>
    match actDate, fyStart with
    | some d, some s =>
      some (if d < 19990101 then .old46 else if s ≥ 20190101 then .art2 else .art87)
    | some d, none =>
      if d < 19990101 then some .old46
      else if d < 20190101 then some .art87
      else if d ≥ 20200101 then some .art2
      else none
    | none, some s =>
      if s ≥ 20190101 then some .art2
      else if s ≥ 19990101 then some .art87
      else if s ≤ 19980101 then some .old46
      else none
    | none, none => none

/-- 구 제46조 제1항 제6호(특약판매자)가 삭제됐는가. -/
def dealerDeleted (c : Citation) (fyStart : Option Date) : Option Bool :=
  decreeFeature c 13541 (fyStart.map (· ≥ 19920101))

/-- 제7호가 "대규모"를 요구하지 않고 계열회사 임원을 포함하는가. -/
def anyGroupInForce (c : Citation) (fyStart : Option Date) : Option Bool :=
  decreeFeature c 17457 (fyStart.map (· ≥ 20020101))

/-- 소액주주에 비상장법인 주주가 포함되고, 제8호가 "당해 법인"의 출연·이사 선임을 포함하는가. -/
def unlistedSmallInForce (c : Citation) (fyStart : Option Date) : Option Bool :=
  decreeFeature c 17826 (fyStart.map (· ≥ 20030101))

/-- 제4·5호 지배적 영향력, 제6호 30%, 제8호 삭제가 적용되는가. -/
def control2012InForce (c : Citation) (actDate : Option Date) : Option Bool :=
  decreeFeature c 23589 (actDate.map (· ≥ 20120202))

/-- 한 시점의 조문 내용. -/
structure Env where
  regime : Regime
  dealerDeleted : Bool
  anyGroup : Bool
  unlistedSmall : Bool
  control2012 : Bool
  deriving Repr, DecidableEq

def opts (o : Option Bool) : List Bool :=
  match o with
  | some b => [b]
  | none => [true, false]

/-- 사실관계의 날짜로 확정되지 않는 버전 차이는 모든 경우를 나열한다. -/
def envs (c : Citation) (fyStart actDate : Option Date) : List Env :=
  let rs : List Regime := match regime c fyStart actDate with
    | some r => [r]
    | none => [.old46, .art87, .art2]
  rs.flatMap fun r =>
    (opts (dealerDeleted c fyStart)).flatMap fun d =>
    (opts (anyGroupInForce c fyStart)).flatMap fun g =>
    (opts (unlistedSmallInForce c fyStart)).flatMap fun u =>
    (opts (control2012InForce c actDate)).map fun k =>
      { regime := r, dealerDeleted := d, anyGroup := g, unlistedSmall := u, control2012 := k }

/-! ## 사실관계 -/

/-- 주식·출자지분 보유. -/
structure Holding where
  /-- 지분율(천분율). 판결문에 없으면 `none`. -/
  permille : Option Nat := none
  /-- 발행법인이 주권상장법인·협회등록법인이다. -/
  listed : Bool := false
  /-- 지배주주이거나 지배주주와 특수관계에 있다(소액주주에서 빼는 단서). -/
  tiedToController : Bool := false
  deriving Repr, DecidableEq

/-- 기준 법인 B에서 본 상대방 O의 지위. 각 호 번호는 시행령 제87조 제1항 기준이다. -/
inductive Tie
  /-- 1호: O가 B의 경영에 사실상 영향력을 행사한다. -/
  | controller
  /-- 1호: O가 그 영향력 행사자의 친족이다. -/
  | controllerRelative
  /-- 2호: O가 B의 주주·출자자다. -/
  | shareholder (h : Holding)
  /-- 2호: O가 B의 주주·출자자의 친족이다. -/
  | shareholderRelative (h : Holding)
  /-- 3호: O가 B의 임원·사용인이다. -/
  | officerOrEmployee
  /-- 3호: O가 B의 주주의 사용인(영리법인 주주면 임원, 비영리법인 주주면 이사·설립자)이다. -/
  | shareholderStaff (h : Holding)
  /-- 3호: O가 B나 그 주주의 자산으로 생계를 유지하거나, 위 사람들과 생계를 함께하는 친족이다. -/
  | dependent
  /-- 4호: O는 법인이고, B와 제1~3호 관계에 있는 자가 `byRelated`‰, B 자신이 `byBase`‰를 출자한다.
  `deFacto`는 출자와 별개로 B 쪽이 O의 경영에 사실상 영향력을 행사한다는 사실이다(2012년 이후만 의미). -/
  | investee (byRelated : Option Nat) (byBase : Nat := 0) (deFacto : Bool := false)
  /-- 5호: O는 법인이고, 제4호(또는 제8호) 법인이 `permille`‰를 출자한다. -/
  | subInvestee (permille : Option Nat)
  /-- 6호: O가 B에 `lower`‰를 출자한 법인에 `upper`‰를 출자한다. -/
  | upperTier (upper lower : Option Nat)
  /-- 7호: O가 B와 같은 기업집단의 계열회사다. `large`는 대규모기업집단인지다. -/
  | groupAffiliate (large : Option Bool := none)
  /-- 7호: O가 B와 같은 기업집단 계열회사의 임원이다. -/
  | groupAffiliateOfficer
  /-- 8호: O는 비영리법인이고, B와 제1~3호 관계에 있는 자(`byBaseItself`면 B 자신)가
  이사의 과반수를 차지하거나(`boardMajority`) 설립 출연금의 `contrib`‰를 출연하고 그중 1인이 설립자다. -/
  | nonprofit (boardMajority : Bool) (contrib : Option Nat := none) (founderAmong : Bool := false)
      (byBaseItself : Bool := false)
  /-- 구 제46조 제1항 제6호: O가 B의 상품·제품을 특약판매한다. -/
  | specialDealer
  deriving Repr, DecidableEq

/-- 한 쟁점의 특수관계 사실. 관계는 행위 당시를 기준으로 적는다(시행령 제88조 제2항). -/
structure Facts where
  citation : Citation := {}
  fyStart : Option Date := none
  actDate : Option Date := none
  /-- 납세의무자 법인을 기준으로 본 상대방의 지위. -/
  fromTaxpayer : List Tie := []
  /-- 상대방을 기준으로 본 납세의무자 법인의 지위. -/
  fromCounterparty : List Tie := []
  /-- 어느 한쪽에 회사정리절차 개시·파산선고가 있었다. 출자관계가 남아 있으면 특수관계는
  소멸하지 않으므로(2007두15872) 규칙은 이 필드를 읽지 않는다. -/
  insolvency : Bool := false
  deriving Repr

/-- 결론. -/
inductive Verdict
  /-- 특수관계인이다. -/
  | related
  /-- 특수관계인이 아니다. -/
  | notRelated
  /-- 사실관계로 판단할 수 없다. -/
  | undetermined
  deriving Repr, DecidableEq

/-! ## 각 호 판단 -/

/-- 3값 논리합(목록). -/
def any3 : List (Option Bool) → Option Bool
  | [] => some false
  | some true :: _ => some true
  | some false :: xs => any3 xs
  | none :: xs => match any3 xs with
    | some true => some true
    | _ => none

/-- 소액주주인가. 구 제46조·제87조 제2항: 상장·협회등록법인의 1% 미만 주주.
2003년 이후 개시 사업연도와 법 제2조 체계: 상장 여부와 관계없이 1% 미만.
지배주주와 특수관계에 있으면 소액주주가 아니다. -/
def isSmall (e : Env) (h : Holding) : Option Bool :=
  if h.tiedToController then some false
  else if !h.listed && !(e.regime = .art2 || e.unlistedSmall) then some false
  else h.permille.map (· < 10)

/-- 2012년 개정(지배적 영향력) 뒤의 내용인가. -/
def Env.newControl (e : Env) : Bool :=
  e.regime = .art2 || (e.regime = .art87 && e.control2012)

def atLeast (p : Option Nat) (t : Nat) : Option Bool := p.map (· ≥ t)

/-- 기준 법인에서 본 지위 하나가 그 버전의 각 호에 해당하는가. -/
def tieHolds (e : Env) : Tie → Option Bool
  | .controller | .controllerRelative => some (e.regime ≠ .old46)
  | .shareholder h | .shareholderRelative h | .shareholderStaff h => (isSmall e h).map (!·)
  | .officerOrEmployee | .dependent => some true
  | .investee byRelated byBase deFacto =>
    if e.newControl then
      if deFacto || byBase ≥ 300 then some true
      else byRelated.map (· + byBase ≥ 300)
    else atLeast byRelated 300
  | .subInvestee p => atLeast p (if e.newControl then 300 else 500)
  | .upperTier u l =>
    let t := if e.newControl then 300 else 500
    and2 (atLeast u t) (atLeast l t)
  | .groupAffiliate large =>
    match e.regime with
    | .old46 => some false
    | .art2 => some true
    | .art87 => if e.anyGroup then some true else large
  | .groupAffiliateOfficer =>
    match e.regime with
    | .old46 => some false
    | .art2 => some true
    | .art87 => some e.anyGroup
  | .nonprofit boardMajority contrib founderAmong byBaseItself =>
    if e.newControl then
      if boardMajority then some true
      else if !founderAmong then some false
      else atLeast contrib 300
    else if byBaseItself && !(e.regime = .art87 && e.unlistedSmall) then some false
    else if boardMajority then some true
    else if !founderAmong then some false
    else atLeast contrib 500
  | .specialDealer => some (e.regime = .old46 && !e.dealerDeleted)

/-- 가능한 버전 전부에서 답이 같으면 그 답, 갈리면 `none`. -/
def agree : List (Option Bool) → Option Bool
  | [] => none
  | x :: xs => if xs.all (· == x) then x else none

/-- 한쪽 기준으로 각 호 중 하나에 해당하는가. -/
def side (f : Facts) (ties : List Tie) : Option Bool :=
  agree ((envs f.citation f.fyStart f.actDate).map fun e => any3 (ties.map (tieHolds e)))

/-- 납세의무자 법인 기준. -/
def taxpayerSide (f : Facts) : Option Bool := side f f.fromTaxpayer

/-- 상대방 기준. -/
def counterpartySide (f : Facts) : Option Bool := side f f.fromCounterparty

/-- `Statute.lean`의 `Relation`으로 옮긴다. 판단할 수 없으면 `none`. -/
def relation (f : Facts) : Option Relation :=
  match taxpayerSide f, counterpartySide f with
  | some true, _ => some .taxpayerSide
  | some false, some true => some .counterpartySideOnly
  | some false, some false => some .none
  | _, _ => none

def toVerdict : Option Bool → Verdict
  | some true => .related
  | some false => .notRelated
  | none => .undetermined

/-- 3값 논리합(두 항). -/
def or2 (a b : Option Bool) : Option Bool := any3 [a, b]

/-! ## 규칙 1: 문언 규칙

조문은 "법인과 다음 각 호의 관계에 있는 자"라고만 한다. 어느 쪽을 기준으로 각 호를 보는지 정하지 않으므로,
어느 한쪽에서 해당하면 특수관계로 읽는다. -/

def literal (f : Facts) : Verdict :=
  toVerdict (or2 (taxpayerSide f) (counterpartySide f))

/-! ## 규칙 2: 판례로 보정한 규칙

1. 특수관계인은 납세의무자 법인을 기준으로 각 호에 해당하는 자만이다(2008두150 전원합의체, 2011두1832).
   납세의무자가 상대방의 주주라는 사정만으로는 부족하다.
2. 쌍방관계 규정이 적용되는 사업연도(2012. 1. 1. 이후 개시)에는 상대방 기준 관계도 포함한다.
3. 회사정리절차 개시·파산선고가 있어도 출자관계가 남아 있으면 특수관계는 소멸하지 않는다(2007두15872). -/

def calibrated (f : Facts) : Verdict :=
  toVerdict (or2 (taxpayerSide f)
    (and2 (counterpartySide f) (bidirectionalInForce f.citation f.fyStart)))

end VJK.CIT52.RP

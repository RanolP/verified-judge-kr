import VerifiedJudgeKr.CIT52.Statute

/-!
# 시가의 범위: 시행령 제89조 (구 시행령 제47조 포함)

조문 원문은 `data/statutes/법인세법/시행령/제89조`, `제47조`에 버전별로 있다.

`Statute.lean`은 시가에 관한 사실인정을 `PriceFinding`으로 입력받는다. 이 파일은 그 입력을
시가의 근거 자료(`Basis`)에서 계산한다.

* 제1항: 유사한 상황에서 특수관계인 아닌 자와 거래한 가격, 상장주식의 거래소 최종시세가액.
* 제2항: 시가가 불분명하면 감정가액, 상속세 및 증여세법 보충적 평가액을 차례로 적용.
* 제3항: 금전 대여·차용의 시가 이자율(당좌대월이자율, 가중평균차입이자율).
* 제4항: 자산·용역 제공의 시가 산식.
* 제5항: 시가와의 차액을 익금에 산입.

고시 이자율(시행규칙)과 상증법 보충적 평가액은 계산하지 않고 입력으로 받는다.

* `literal`: 문언 규칙. 과세관청이 든 근거가 문언의 요건을 갖추면 그대로 시가로 본다. 증명책임 개념이 없다.
* `calibrated`: 보정용 판례(2000~2014년 선고)로 요건을 채운 규칙.

## 버전과 부칙 적용례

| 차이 | 적용 | 근거 |
|---|---|---|
| 제89조 신설(구법에는 시가 산정 규정이 없고 인정이자만 구 제47조) | 1999. 1. 1. 이후 거래분 | 대통령령 제15970호 부칙 제4조 제1항 |
| 제2항 제1호 감정가액에서 상장주식도 제외 | 2004. 1. 1. 이후 개시 사업연도 | 제18174호 부칙 제2조 |
| 제3항 무주택 사용인 주택자금은 당좌대출이자율 | 위와 같음 | 위와 같음 |
| 제2항 제1호 감정가액이 둘 이상이면 평균 | 2005. 2. 19. 이후 거래분 | 제18706호 부칙 제6조 |
| 제1항 상장주식 거래소 최종시세가액 | 2007. 2. 28. 이후 거래분 | 제19891호 부칙 제18조 제1항 |
| 제3항 가중평균차입이자율 원칙 | 2007. 2. 28. 이후 대여·차용분 | 제19891호 부칙 제18조 제2항 |
| 제3항 당좌대출이자율·가중평균차입이자율 중 선택(기본 당좌대출이자율) | 2009. 2. 4. 이후 최초 신고 사업연도 | 제21302호 부칙 제16조 |
| 제3항 가중평균차입이자율 원칙, 당좌대출이자율 선택 가능 | 2011. 1. 1. 이후 최초 신고 사업연도 | 제22577호 부칙 제11조 |
| 제3항 제1호의2(대여기간 5년 초과 등) | 2012. 2. 2. 이후 최초 신고분 | 제23589호 부칙 제22조 |
| 제1항 최종시세가액을 장외거래·대량매매로 한정, 경영권 이전 시 20% 가산 | 2021. 2. 17. 이후 거래분 | 제31443호 부칙 제13조 |
| 제2항 제1호 감정가액에서 가상자산 제외 | 2022. 1. 1. 이후 거래분 | 제31443호 부칙 제10조 |
| 제4항 제1호 나목(감가상각비 등 비용 합계와 비교) 삭제 | 2001. 1. 1. 이후 개시 사업연도 | 제17033호 부칙 제2조 |
| 제4항 제2호 수익률 분모: 매출액 → 원가 | 2002. 1. 1. 이후 개시 사업연도 | 제17457호 부칙 제2조 |

"최초로 신고하는 사업연도"는 사업연도 개시일로 근사한다(1년 사업연도, 종료 후 3개월 내 신고).
-/

namespace VJK.CIT52.MP

/-! ## 사실관계 -/

/-- 자산의 종류(제2항 제1호 단서가 가르는 범위). -/
inductive Asset
  | listedShare
  | unlistedShare
  | crypto
  | other
  deriving Repr, DecidableEq

/-- 기준값 하나와 거래가액의 비교. -/
inductive Ref
  /-- 기준값이 금액으로 확정됐다(단가일 수 있다). -/
  | amt (v : Int)
  /-- 금액은 판결문에 없으나, 거래가액이 이 기준에서 유형의 방향으로 벗어났다고 인정됐다. -/
  | dev
  /-- 거래가액이 이 기준에서 벗어나지 않았다. -/
  | nodev
  deriving Repr, DecidableEq

/-- 제1항의 비교 거래가격. -/
structure Comparable where
  ref : Ref
  /-- 특수관계인 아닌 자 사이의 거래다. -/
  unrelated : Bool := true
  /-- 해당 거래와 유사한 상황의 거래다(비교가능성). -/
  similar : Bool := true
  /-- 정상적인 거래다(실제 대금 수수가 있고, 부득이한 사정으로 정해진 가격이 아니다). -/
  normal : Bool := true
  /-- 그 가격에 경영권 프리미엄이 들어 있다. -/
  controlPremium : Bool := false
  deriving Repr, DecidableEq

/-- 상장주식을 거래한 방법. -/
inductive Venue
  /-- 거래소 장내 경쟁매매 -/
  | onExchange
  /-- 장외 거래 -/
  | offExchange
  /-- 대량매매 등 -/
  | block
  deriving Repr, DecidableEq

/-- 자산의 시가 근거(제1·2항). -/
structure Evidence where
  asset : Asset := .other
  comparables : List Comparable := []
  /-- 문제된 거래 자체가 경영권 이전을 수반한다. -/
  dealWithControl : Bool := false
  /-- 상장주식의 거래일 최종시세가액과의 비교. -/
  listedClose : Option Ref := none
  venue : Venue := .onExchange
  /-- 감정가액(사실심이 채택한 것)과의 비교. -/
  appraisals : List Ref := []
  /-- 상증법 보충적 평가액과의 비교. -/
  supplementary : Option Ref := none
  /-- 그 보충적 평가가 상증법이 정한 방법에 맞다. -/
  supplementaryLawful : Bool := true
  deriving Repr, DecidableEq

/-- 금전 대여·차용(제3항, 구 제47조). 이자율은 bp(1만분율)다. -/
structure Loan where
  /-- 약정 이자율. 무상이면 0. -/
  agreed : Nat
  /-- 당좌대월이자율(2004년부터 당좌대출이자율). 고시값을 입력한다. -/
  overdraft : Nat
  /-- 가중평균차입이자율. 적용할 수 없으면 `none`. -/
  weightedAvg : Option Nat := none
  /-- 당좌대월이자율보다 높은 이자율의 차입금이 있으면 그 이자율(그 차입금 범위의 대여금). -/
  higherBorrowing : Option Nat := none
  /-- 법인 또는 사업을 하는 개인에게 대여했다. -/
  toBusiness : Bool := false
  /-- 상환기간을 정했다. -/
  fixedTerm : Bool := false
  /-- 무주택 사용인에게 국민주택 규모 이하 주택의 구입·임차 자금을 대여했다. -/
  noHouseEmployee : Bool := false
  /-- 신고와 함께 당좌대출이자율을 시가로 선택했다. -/
  electedOverdraft : Bool := false
  /-- 2009~2010년 체계에서 가중평균차입이자율을 선택했다. -/
  electedWeighted : Bool := false
  /-- 대여기간이 5년을 넘는 등 제3항 제1호의2에 해당한다. -/
  over5y : Bool := false
  /-- 이자율을 다시 약정한 날. -/
  rateReset : Option Date := none
  /-- 원금. 있으면 연 이자액으로 차액을 낸다. -/
  principal : Option Int := none
  deriving Repr, DecidableEq

/-- 과세관청이 내세운 시가의 근거. -/
inductive Basis
  /-- 자산의 양도·매입 등(제1·2항). -/
  | goods (e : Evidence)
  /-- 금전 대여·차용(제3항). -/
  | loan (l : Loan)
  /-- 제89조의 어느 방법에도 해당하지 않는 독자적 산정이거나 주장뿐이다. -/
  | asserted
  deriving Repr, DecidableEq

/-- 한 쟁점의 시가 사실. -/
structure Facts where
  citation : Citation := {}
  fyStart : Option Date := none
  actDate : Option Date := none
  kind : Kind
  /-- 거래가액(단가일 수 있다). -/
  price : Option Int := none
  qty : Nat := 1
  basis : Basis
  deriving Repr

/-! ## 버전 -/

/-- 구법(제89조가 없던 때)인가. -/
def oldLaw (c : Citation) (fyStart actDate : Option Date) : Option Bool :=
  match c.decreeBefore with
  | some n => some (n ≤ 15970)
  | none =>
    match actDate, fyStart with
    | some d, _ => some (d < 19990101)
    | none, some s =>
      if s ≥ 19990101 then some false else if s ≤ 19980101 then some true else none
    | none, none => none

/-- "시행 후 최초로 신고하는 사업연도"를 개시일로 근사한다. `sure` 이후 개시면 적용,
`not` 이전 개시면 미적용, 그 사이는 판단 불가. -/
def filedAfter (fyStart : Option Date) (sure not : Date) : Option Bool :=
  match fyStart with
  | some s => if s ≥ sure then some true else if s ≤ not then some false else none
  | none => none

/-- 한 시점의 제89조 내용. -/
structure Env where
  old : Bool
  shareAppraisalBan : Bool
  appraisalAvg : Bool
  close2007 : Bool
  close2021 : Bool
  cryptoBan : Bool
  housing2004 : Bool
  rate2007 : Bool
  rate2009 : Bool
  rate2011 : Bool
  over5yRule : Bool
  deriving Repr, DecidableEq

def opts (o : Option Bool) : List Bool :=
  match o with
  | some b => [b]
  | none => [true, false]

/-- 날짜로 확정되지 않는 버전 차이는 모든 경우를 나열한다. `loanDate`는 제3항의 대여·차용일이다. -/
def envs (c : Citation) (fyStart actDate loanDate : Option Date) : List Env :=
  (opts (oldLaw c fyStart actDate)).flatMap fun o =>
  (opts (decreeFeature c 18174 (fyStart.map (· ≥ 20040101)))).flatMap fun b =>
  (opts (decreeFeature c 18706 (actDate.map (· ≥ 20050219)))).flatMap fun a =>
  (opts (decreeFeature c 19891 (actDate.map (· ≥ 20070228)))).flatMap fun c7 =>
  (opts (decreeFeature c 31443 (actDate.map (· ≥ 20210217)))).flatMap fun c21 =>
  (opts (decreeFeature c 31443 (actDate.map (· ≥ 20220101)))).flatMap fun cr =>
  (opts (decreeFeature c 19891 (loanDate.map (· ≥ 20070228)))).flatMap fun r7 =>
  (opts (decreeFeature c 21302 (filedAfter fyStart 20080101 20071101))).flatMap fun r9 =>
  (opts (decreeFeature c 22577 (filedAfter fyStart 20100101 20091001))).flatMap fun r11 =>
  (opts (decreeFeature c 23589 (filedAfter fyStart 20110101 20101101))).map fun o5 =>
    { old := o, shareAppraisalBan := b, appraisalAvg := a, close2007 := c7, close2021 := c21,
      cryptoBan := cr, housing2004 := b, rate2007 := r7, rate2009 := r9, rate2011 := r11,
      over5yRule := o5 }

/-- 가능한 버전 전부에서 답이 같으면 그 답, 갈리면 `none`. -/
def agree : List (Option PriceFinding) → Option PriceFinding
  | [] => none
  | x :: xs => if xs.all (· == x) then x else none

/-! ## 제1·2항: 자산의 시가 -/

/-- 기준값 하나에 비춘 사실인정. 금액 기준인데 거래가액을 모르면 `none`. -/
def Ref.finding (d : Direction) (price : Option Int) (qty : Nat) : Ref → Option PriceFinding
  | .amt v => price.map fun p => if gap d v p > 0 then .amounts v p qty else .withinMarket
  | .dev => some (.deviates none)
  | .nodev => some .withinMarket

def isWithin : PriceFinding → Bool
  | .withinMarket => true
  | _ => false

def isAmt : Ref → Bool
  | .amt _ => true
  | _ => false

/-- 금액 기준 가운데 거래가액에 가장 가까운(차액이 가장 작은) 것. -/
def nearest (d : Direction) : List Ref → Option Int
  | [] => none
  | .amt v :: rs => match nearest d rs with
    | some w => some (match d with
      | .below => if v ≤ w then v else w
      | .above => if v ≥ w then v else w)
    | none => some v
  | _ :: rs => nearest d rs

/-- 여러 기준값을 함께 본다(보정 규칙). 모두 벗어나야 괴리다. 금액 기준들이 범위를 이루고 거래가액이
그 안이면 시가 범위 안이고, 금액 없는 기준들이 서로 엇갈리면 시가가 증명되지 않은 것이다. -/
def combine (d : Direction) (price : Option Int) (qty : Nat) (rs : List Ref) : Option PriceFinding :=
  let fs := rs.map (Ref.finding d price qty)
  if fs.any (· == none) then none
  else if fs.all (· == some .withinMarket) then some .withinMarket
  else if fs.any (· == some .withinMarket) then
    if rs.all isAmt then some .withinMarket else some .notProven
  else if rs.all isAmt then
    match nearest d rs, price with
    | some v, some p => some (.amounts v p qty)
    | _, _ => none
  else some (.deviates none)

/-- 감정가액의 평균(제2항 제1호 괄호). 금액이 아니면 모두 같은 방향일 때만 답한다. -/
def averageRef (rs : List Ref) : Option Ref :=
  if rs.all isAmt then
    let s := rs.foldl (fun acc r => match r with | .amt v => acc + v | _ => acc) (0 : Int)
    some (.amt (s / rs.length))
  else if rs.all (· == .dev) then some .dev
  else if rs.all (· == .nodev) then some .nodev
  else none

/-- 상장주식에 최종시세가액 규정을 적용하는가. -/
def closeApplies (cal : Bool) (e : Env) (ev : Evidence) : Bool :=
  ev.asset == .listedShare && ev.listedClose.isSome &&
    (if e.old then true
     else if e.close2021 then ev.venue != .onExchange || cal
     else if e.close2007 then ev.venue == .onExchange || cal
     else cal)

/-- 제1항의 비교 거래가격으로 쓸 수 있는가. -/
def comparableOk (cal : Bool) (e : Env) (ev : Evidence) (c : Comparable) : Bool :=
  if cal then c.unrelated && c.similar && c.normal && (!c.controlPremium || ev.dealWithControl)
  else e.old || (c.unrelated && c.similar)

/-- 제2항 제1호의 감정가액을 쓸 수 있는 자산인가. -/
def appraisalAllowed (cal : Bool) (e : Env) (a : Asset) : Bool :=
  if e.old && !cal then true
  else match a with
    | .unlistedShare => false
    | .listedShare => !e.shareAppraisalBan
    | .crypto => !e.cryptoBan
    | .other => true

/-- 자산의 시가 판단. -/
def goodsFinding (cal : Bool) (e : Env) (d : Direction) (price : Option Int) (qty : Nat)
    (ev : Evidence) : Option PriceFinding :=
  let one (r : Ref) := Ref.finding d price qty r
  if closeApplies cal e ev then
    match ev.listedClose with
    | some r =>
      if e.close2021 && !e.old && ev.dealWithControl then
        match r with
        | .amt v => one (.amt (v * 120 / 100))
        | _ => none
      else one r
    | none => none
  else
    let cs := ev.comparables.filter (comparableOk cal e ev)
    match cs with
    | c :: rest => if cal then combine d price qty (c.ref :: rest.map (·.ref)) else one c.ref
    | [] =>
      if !ev.appraisals.isEmpty && appraisalAllowed cal e ev.asset then
        match ev.appraisals with
        | [r] => one r
        | rs => if e.appraisalAvg && !e.old then (averageRef rs).bind one else none
      else match ev.supplementary with
        | some r => if cal && !ev.supplementaryLawful then some .notProven else one r
        | none => some (if cal then .notProven else .deviates none)

/-! ## 제3항: 금전 대여·차용의 시가 이자율 -/

/-- 제3항 단서(구 제47조 제2항 단서): 법인·사업자에게 상환기간을 정해 당좌대월이자율로 약정.
보정 규칙은 당좌대월이자율 이상의 약정도 포함한다(2005두9415, 2006두1647). -/
def overdraftAgreed (cal : Bool) (l : Loan) : Bool :=
  l.toBusiness && l.fixedTerm && (if cal then l.agreed ≥ l.overdraft else l.agreed == l.overdraft)

/-- 시가 이자율(bp). -/
def marketRate (cal : Bool) (e : Env) (l : Loan) : Nat :=
  if e.rate2011 then
    if l.electedOverdraft || (e.over5yRule && l.over5y) then l.overdraft
    else l.weightedAvg.getD l.overdraft
  else if e.rate2009 then
    if l.electedWeighted then l.weightedAvg.getD l.overdraft else l.overdraft
  else if e.rate2007 then l.weightedAvg.getD l.overdraft
  else
    match l.higherBorrowing with
    | some h =>
      if overdraftAgreed cal l || (e.housing2004 && l.noHouseEmployee) then l.overdraft
      else if h ≥ l.overdraft then h else l.overdraft
    | none => l.overdraft

/-- 금전 대여·차용의 사실인정. 원금을 알면 연 이자액으로, 모르면 이자율로 제88조 제3항의 5% 기준만 본다. -/
def loanFinding (cal : Bool) (e : Env) (d : Direction) (l : Loan) : Option PriceFinding :=
  let m : Int := marketRate cal e l
  let a : Int := l.agreed
  if gap d m a ≤ 0 then some .withinMarket
  else match l.principal with
    | some p => some (.amounts (p * m / 10000) (p * a / 10000) 1)
    | none => some (.deviates (if gap d m a * 100 ≥ m * 5 then some true else none))

/-! ## 규칙 -/

/-- 제3항에서 버전을 고르는 대여·차용일. 보정 규칙은 이자율을 다시 약정했으면 그날로 본다(2014두4719). -/
def loanDate (cal : Bool) (f : Facts) : Option Date :=
  match f.basis with
  | .loan l => if cal then (match l.rateReset with | some r => some r | none => f.actDate) else f.actDate
  | _ => f.actDate

def finding (cal : Bool) (f : Facts) : Option PriceFinding :=
  match f.basis, f.kind.direction with
  | .asserted, _ => some (if cal then .notProven else .deviates none)
  | _, none => some .notNeeded
  | b, some d =>
    agree ((envs f.citation f.fyStart f.actDate (loanDate cal f)).map fun e =>
      match b with
      | .goods ev => goodsFinding cal e d f.price f.qty ev
      | .loan l => loanFinding cal e d l
      | .asserted => some (if cal then .notProven else .deviates none))

/-- 규칙 1: 문언 규칙.
* 제1항 비교가격은 "특수관계인 아닌 자"와 "유사한 상황"만 본다. 여럿이면 과세관청이 든 첫 가격을 쓴다.
* 상장주식 최종시세가액은 문언이 정한 시기·거래방법에만 쓴다.
* 구법에는 시가 산정 규정이 없으므로 과세관청이 든 근거를 그대로 쓴다.
* 근거가 문언 요건을 못 갖춰도 과세관청 주장대로 괴리를 인정한다(증명책임 개념 없음). -/
def literal (f : Facts) : Option PriceFinding := finding false f

/-- 규칙 2: 판례로 보정한 규칙.
1. 시가는 정상적인 거래로 형성된 객관적 교환가격이다. 특수관계인 간 거래, 실제 대금 수수가 없거나
   부득이한 사정에 따른 거래의 가격은 비교가격이 아니다(2003두12493).
2. 경영권 프리미엄이 든 거래가격은 주식만의 시가가 아니다(2001두9394). 문제된 거래도 경영권 이전을
   수반하면 비교할 수 있다(2003두13267).
3. 비교가격이 여럿이면 모두에서 벗어나야 괴리다. 더 유리한 제3자 거래사례가 있으면 괴리가 증명되지 않는다
   (2002두1588). 납세의무자가 드는 정상가격 범위도 비교가능성이 있어야 한다(99두3423).
4. 상장주식의 시가는 특별한 사정이 없으면 거래일 종가다. 2007년 개정 전에도 같다(2001두6715).
5. 구법에서도 같은 순서(비교가격 → 감정가액 → 보충적 평가)로 본다.
6. 보충적 평가가 상증법이 정한 방법에 어긋나면 시가 증명이 없다(2007두17892).
7. 시가 증명책임은 과세관청에 있다. 제89조의 방법이 아닌 독자적 산정은 증명이 아니다(2014두40517, 2013두10335).
8. 당좌대월이자율 이상으로 약정한 대여도 제3항 단서(구 제47조 제2항 단서)에 든다(2005두9415, 2006두1647).
9. 개정된 시가 이자율에 맞춰 이자율을 다시 약정했으면 그 약정일을 기준으로 버전을 고른다(2014두4719). -/
def calibrated (f : Facts) : Option PriceFinding := finding true f

/-! ## 제4항: 자산·용역 제공의 시가, 제5항: 익금산입액 -/

/-- 제4항 제1호 나목(감가상각비·유지관리비 합계와 비교해 큰 금액)이 살아 있는가. -/
def rentCostRuleInForce (c : Citation) (fyStart : Option Date) : Option Bool :=
  (decreeFeature c 17033 (fyStart.map (· ≥ 20010101))).map (!·)

/-- 제4항 제2호 수익률의 분모가 원가인가(전에는 매출액). -/
def marginOnCostInForce (c : Citation) (fyStart : Option Date) : Option Bool :=
  decreeFeature c 17457 (fyStart.map (· ≥ 20020101))

/-- 제4항 제1호: (자산 시가의 50% − 전세금·보증금) × 정기예금이자율. 연 임대료, 이자율은 bp. -/
def rentByDeposit (assetValue deposit : Int) (rateBp : Nat) : Int :=
  (assetValue * 50 / 100 - deposit) * rateBp / 10000

/-- 제4항 제1호. `costRule`이면 감가상각비·유지관리비 합계 `upkeep`과 비교해 큰 금액. -/
def rentMarket (costRule : Bool) (assetValue deposit : Int) (rateBp : Nat) (upkeep : Int) : Int :=
  let a := rentByDeposit assetValue deposit rateBp
  if costRule && upkeep > a then upkeep else a

/-- 제4항 제2호: 원가 + 원가 × 수익률. 수익률은 특수관계인 아닌 자와의 유사 용역거래의
(매출액 − 원가) ÷ (원가 또는 매출액)이다. -/
def serviceMarket (onCost : Bool) (cost cmpRevenue cmpCost : Int) : Int :=
  cost + cost * (cmpRevenue - cmpCost) / (if onCost then cmpCost else cmpRevenue)

/-- 제5항: 익금에 산입할 시가와의 차액. -/
def inclusion (d : Direction) (market price : Int) (qty : Nat) : Int :=
  let g := gap d market price
  if g > 0 then g * qty else 0

end VJK.CIT52.MP

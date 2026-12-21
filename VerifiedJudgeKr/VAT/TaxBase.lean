import VerifiedJudgeKr.Basic

/-!
# 부가가치세 과세표준(공급가액) (부가가치세법 제29조, 구 부가가치세법 제13조; 시가는 시행령 제62조, 구 시행령 제50조)

조문 원문은 `data/statutes/부가가치세법/법률/제29조/`, `제13조/`, `시행령/제62조/`, `제50조/`. 버전표와 부칙 적용례,
같은 번호가 다른 내용이던 시기는 `docs/vat29/versions.md`.

규칙이 답하는 질문: 과세관청이 쟁점 금액을 공급가액에 넣거나 뺀 판단, 또는 시가·안분으로 공급가액을 산정한 방식이
공급시기 당시 조문에 비추어 적법한가. 결론은 `lawful`, `unlawful`, `undetermined`.

쟁점 유형(`kind`)마다 조문의 해당 항·호를 옮겼다. 날짜(`date`)는 공급시기이고, 개정 조문은 부칙의 일반적 적용례
("시행 후 최초로 공급하는 분부터")에 따라 공급시기로 가른다.
판결이 적지 않은 요건(`none`)은, 따로 적지 않은 한 다툼이 없는 것으로 본다.
-/

namespace VJK.VAT.TaxBase

/-- 쟁점 유형. -/
inductive Kind
  /-- 받은 금액이 공급의 대가인가(구 법 제13조① 제1호, 법 제29조③ 제1호, ⑤ 제5호). -/
  | consideration
  /-- 금전 외의 대가를 받은 경우의 시가(구 법 제13조① 제2호, 법 제29조③ 제2호). -/
  | nonMonetary
  /-- 부당하게 낮은 대가·무상 공급의 시가 과세(구 법 제13조① 제3호·제3호의2, 법 제29조④). -/
  | lowPrice
  /-- 에누리·환입·할인·장려금·대손금(구 법 제13조②③, 법 제29조⑤⑥). -/
  | reduction
  /-- 국고보조금·공공보조금(구 법 제13조② 제4호, 법 제29조⑤ 제4호). -/
  | subsidy
  /-- 토지와 건물 등을 함께 공급한 경우 건물 등의 공급가액(구 시행령 제48조의2, 법 제29조⑨). -/
  | landBuilding
  deriving Repr, DecidableEq

/-- 쟁점 금액의 성질(`consideration`). -/
inductive Nature
  /-- 대금·요금·수수료 자체. -/
  | price
  /-- 대가의 지급 지연으로 받는 연체이자·연체료. -/
  | lateInterest
  /-- 손해배상금·위약금 명목으로 받은 금액. -/
  | damages
  /-- 공공요금·부담금·경비 등 공급자가 제3자에게 납부·지출하는 금액 상당을 거래상대방에게서 받은 것. -/
  | costPass
  /-- 종업원 봉사료. -/
  | tip
  /-- 보세구역 안 재화를 공급한 대가 가운데 세관장이 수입 부가가치세를 징수한 과세표준 해당액. -/
  | importBase
  deriving Repr, DecidableEq

/-- 과세관청이 시가를 산정한 방법. -/
inductive Method
  /-- 특수관계 없는 자와의 유사 거래 가격, 제3자 간 일반 거래 가격. -/
  | comparable
  /-- 대가로 받은 재화·용역의 가액. -/
  | receivedValue
  /-- 감정평가법인의 감정가액. -/
  | appraisal
  /-- 법인세법 시행령 제89조④·소득세법 시행령 제98조④의 산식(임대료 환산 등). -/
  | formula
  /-- 공급에 든 원가·사업비. -/
  | cost
  | other
  deriving Repr, DecidableEq

/-- 대가에서 빼 달라고 다투는 금액의 종류(`reduction`). -/
inductive Reduction
  /-- 공급조건(품질·수량·인도·결제 등) 또는 그 불이행을 이유로 대금 자체를 깎거나 면제한 금액. -/
  | priceCut
  /-- 외상 미수금을 약정기일 전에 받으면서 깎아 준 금액. -/
  | earlyPayment
  /-- 판매장려금·경품처럼 대가와 별도로 지급한 금전·물품. -/
  | incentive
  | badDebt
  /-- 환입된 재화의 가액. -/
  | returned
  /-- 도달 전 파손·훼손·멸실된 재화의 가액. -/
  | lostBeforeArrival
  deriving Repr, DecidableEq

structure Facts where
  /-- 공급시기(YYYYMMDD). 구 법 표기가 있으면 그 개정일 전날을 넘지 않는다. 둘 다 없으면 선고일. -/
  date : Nat
  kind : Option Kind := none
  /-- 과세관청이 쟁점 금액을 공급가액에 넣었으면 true, 공급가액이 아니라고 보았으면 false. -/
  authorityIncludes : Bool := true
  -- consideration
  nature : Option Nature := none
  /-- 과세관청이 공급가액으로 본 금액 전부를 공급자가 그 공급의 대가로 받았거나 받기로 했는가. -/
  received : Option Bool := none
  /-- 납세자가 같은 대가가 다른 매출로 이미 과세표준에 들어 있다고 주장했는가. -/
  overlapClaimed : Option Bool := none
  /-- 법원이 그 중복 산입을 인정했는가. -/
  overlapFound : Option Bool := none
  /-- 손해배상금 등 명목 금액과 맞바꾸어 재화의 인도·양도나 용역 제공이 실제로 있었는가. -/
  inExchange : Option Bool := none
  /-- 그 요금·비용이 거래상대방이 사용·부담할 몫인가(공급자 자신의 계산·부담이면 false). -/
  customerBurden : Option Bool := none
  /-- 공급의 대가와 구분하여 징수했는가. -/
  separatelyCollected : Option Bool := none
  /-- 실제 납부액 그대로(자체 기준·수수료 가산 없이) 받았는가. -/
  atCost : Option Bool := none
  tipStated : Option Bool := none
  tipPaid : Option Bool := none
  tipBooked : Option Bool := none
  /-- 봉사료 명목 금액이 사업자가 정해 지급하는 보수(성과급)의 실질인가. -/
  tipIsWage : Option Bool := none
  customsCollected : Option Bool := none
  /-- 연체이자액, 그 기초가 된 공급가액, 지연일수(1999년 공급분의 한도 계산용). -/
  interestAmount : Option Nat := none
  interestBase : Option Nat := none
  delayDays : Option Nat := none
  -- nonMonetary, lowPrice
  /-- 재화의 공급이면 true, 용역이면 false. -/
  goods : Option Bool := none
  related : Option Bool := none
  gratuitous : Option Bool := none
  /-- 조세 부담을 부당하게 감소시킬 정도로 시가보다 (현저히) 낮은 대가인가. -/
  undulyLow : Option Bool := none
  /-- 무상 용역이 특수관계인에 대한 사업용 부동산 임대용역인가. -/
  realEstateLease : Option Bool := none
  method : Option Method := none
  /-- 특수관계 없는 자와의 유사 거래 가격·제3자 간 일반 거래 가격이 있는가. -/
  comparableExists : Option Bool := none
  /-- 과세관청이 고른 비교 거래·감정·산식이 그 공급의 객관적 교환가치를 합리적으로 반영하는가. -/
  valuationSound : Option Bool := none
  /-- 공유수면 매립용역인가. -/
  reclamation : Option Bool := none
  -- reduction
  reduction : Option Reduction := none
  tiedToTerms : Option Bool := none
  afterSupply : Option Bool := none
  /-- 처분 대상 과세기간(YYYYH, 예: 2005년 제2기 = 20052). -/
  taxPeriod : Option Nat := none
  /-- 감액·면제가 확정된 날(YYYYMMDD). -/
  adjustDate : Option Nat := none
  -- subsidy
  fundedBySubsidy : Option Bool := none
  supplierIsGrantee : Option Bool := none
  linkedToSupply : Option Bool := none
  -- landBuilding
  splitStated : Option Bool := none
  appraisalExists : Option Bool := none
  appraisalSound : Option Bool := none
  /-- 다른 법령에 따라 구분했거나, 건물 등을 철거하고 토지만 쓰는 경우인가(2022. 1. 1. 이후 공급). -/
  legalSplit : Option Bool := none
  /-- 사업자가 구분한 건물 등의 가액, 시행령에 따라 안분계산한 건물 등의 가액(원). -/
  declaredBuilding : Option Nat := none
  apportionedBuilding : Option Nat := none
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def andAll (xs : List (Option Bool)) : Option Bool := xs.foldr and2 (some true)

def toVerdict : Option Bool → Verdict
  | some true => .lawful
  | some false => .unlawful
  | none => .undetermined

/-- 적지 않았으면 충족(다툼 없음). -/
def given (x : Option Bool) : Option Bool := some (x.getD true)
/-- 적지 않았으면 불충족. -/
def shown (x : Option Bool) : Option Bool := some (x.getD false)
def neg (x : Option Bool) : Option Bool := x.map (!·)
def since (d : Nat) (f : Facts) : Option Bool := some (decide (d ≤ f.date))

/-! ## 시가의 기준 (구 시행령 제50조① → 시행령 제62조)

- 2000. 12. 31.까지: 특수관계 없는 자와의 정상적인 거래에서 형성되는 가격.
- 2001. 1. 1.부터(대통령령 제17041호): ① 유사 거래·제3자 간 거래 가격, ② 없거나 불분명하면 감정가액 등(법인세법 시행령 제89조②).
- 2003. 1. 1.부터(제17827호): ②에 임대료 환산 등 산식(같은 조 ④)을 더했다.
- 2012. 2. 2.부터(제23595호): ①이 없으면 대가로 받은 재화·용역의 가격을 먼저 쓴다. 2013. 7. 1.부터 제62조. -/

/-- 과세관청의 시가 산정 방법이 적법한가. 방법이 적혀 있지 않으면 `none`. -/
def valuationOk (calibrated : Bool) (f : Facts) : Option Bool :=
  let sound := given f.valuationSound
  let noComparable := neg (shown f.comparableExists)
  match f.method with
  | none => none
  | some .comparable => and2 (given f.comparableExists) sound
  | some .receivedValue =>
      -- 2012. 2. 2. 전에는 받은 현물의 가액이 아니라 공급한 것의 시가(문언, 99두8169·2007두10389도 같다).
      andAll [since 20120202 f, noComparable, sound]
  | some .appraisal =>
      -- calibrated: 거래 실례가 없으면 공신력 있는 감정기관의 감정가액도 시가다(2006두11620). 시행령이 감정가액을 든 2001년 전에도 같다.
      andAll [if calibrated then some true else since 20010101 f, noComparable, sound]
  | some .formula =>
      -- calibrated: 객관적이고 합리적인 방법으로 평가한 가액도 시가에 포함되므로, 2003. 1. 1. 전 공급분에도
      -- 법인세법 시행령 제89조④의 산식을 쓸 수 있다(2007두7505).
      andAll [if calibrated then some true else since 20030101 f, noComparable, sound]
  | some .cost =>
      -- 공유수면 매립용역은 총사업비(2001. 1. 1.부터 구 시행령 제48조⑥, 현행 시행령 제61조② 제4호).
      -- calibrated: 그 전 공급분도 매립용역의 시가는 공사비 총액이다(2002두4051).
      andAll [shown f.reclamation, if calibrated then some true else since 20010101 f, sound]
  | some .other => and2 none sound

/-! ## 부당하게 낮은 대가·무상 공급 (구 법 제13조① 제3호·제3호의2·제4호 → 법 제29조④)

- 1999. 12. 31.까지: 재화·용역 모두 "부당하게 낮은 대가를 받거나 대가를 받지 아니하는 경우" 시가.
- 2000. 1. 1.부터(법률 제6049호): 용역은 부당하게 낮은 대가만. 무상 용역은 대상이 아니다.
- 2012. 7. 1.부터(법률 제11129호 부칙 제1조 단서): 무상 용역도 대상. 2013. 7. 1.부터는 특수관계인에 대한 사업용 부동산 임대용역에 한한다(법 제29조④ 제3호).
- 2013. 7. 1.부터(법률 제11873호): 법률이 "특수관계인"과 "조세의 부담을 부당하게 감소"를 요건으로 적었다. -/
def lowPriceOk (calibrated : Bool) (f : Facts) : Option Bool :=
  -- 2013. 7. 1. 전 법률 문언에는 특수관계 요건이 없다(시행령 제52조①에만 있었다).
  -- calibrated: 특수관계 있는 자와의 거래에서 조세 부담을 부당하게 감소시킬 정도로 시가보다 현저히 낮은 대가(2002두1892, 2002두1922).
  let related := if calibrated || 20130701 ≤ f.date then given f.related else some true
  let unduly := given f.undulyLow
  let scope : Option Bool :=
    if f.gratuitous = some true then
      if f.goods = some false then
        if f.date < 20000101 then some true
        else if f.date < 20120701 then some false
        else if f.date < 20130701 then unduly
        else and2 (given f.realEstateLease) unduly
      else if f.date < 20130701 then some true else unduly
    else unduly
  let valuation := match f.method with
    | none => some true
    | some _ => valuationOk calibrated f
  andAll [related, scope, valuation]

/-! ## 대가 (구 법 제13조① 제1호, 구 시행령 제48조① → 법 제29조③) -/

/-- 연체이자가 1999년 공급분의 한도(공급가액 × 1만분의 5 × 지연일수, 대통령령 제15973호 제48조⑨) 안인가. 금액이 없으면 한도 안으로 본다. -/
def withinInterestCap (f : Facts) : Bool :=
  match f.interestAmount, f.interestBase, f.delayDays with
  | some a, some b, some d => decide (a * 10000 ≤ b * 5 * d)
  | _, _, _ => true

/-- 쟁점 금액이 공급가액에 들어가는가. -/
def considerationIncluded (calibrated : Bool) (f : Facts) : Option Bool :=
  match f.nature with
  | none => none
  | some .price =>
      -- calibrated: 과세관청이 공급가액으로 본 금액을 공급자가 대가로 받았는지 확정되지 않으면 판단을 유보한다(2006두2565).
      let received := if calibrated then f.received else given f.received
      -- calibrated: 양립할 수 없는 매출이 이중으로 산입되었다는 주장을 심리하지 않았으면 판단을 유보한다(2006두18522).
      let noOverlap : Option Bool :=
        if f.overlapFound = some true then some false
        else if calibrated && f.overlapClaimed = some true && f.overlapFound = none then none
        else some true
      and2 received noOverlap
  | some .lateInterest =>
      -- 문언: 1998. 12. 31.까지는 제외 규정이 없다. 1999년 공급분은 한도 안의 연체이자만, 2000. 1. 1.부터는
      -- 계약 등으로 확정된 대가의 지급 지연으로 받는 연체이자를 제외한다(법률 제5585호, 제6049호).
      -- calibrated: 연체료는 공급과 대가관계가 없어 제외 규정이 생기기 전에도 과세표준이 아니다(99두12229).
      if 19990101 ≤ f.date ∧ f.date < 20000101 then some (!(withinInterestCap f))
      else if calibrated then some false
      else some (decide (f.date < 19990101))
  | some .damages => f.inExchange
  | some .costPass =>
      -- 문언: 거래상대자에게서 받은 것은 명목이 무엇이든 포함한다(구 시행령 제48조①, 법 제29조③).
      -- calibrated: 거래상대방이 부담할 공공요금을 대가와 구분하여 실비로 함께 받아 납부를 대행한 것이면
      -- 대가관계가 없다(2007두9778). 공급자 자신의 부담·계산이면 포함한다(2001두3105, 2008두12986).
      if calibrated then neg (andAll [f.customerBurden, f.separatelyCollected, f.atCost]) else some true
  | some .tip =>
      -- 구 시행령 제48조⑧(1984. 10. 5. 신설) → 시행령 제61조④: 대가와 구분하여 적고, (2001. 1. 1.부터) 종업원에게
      -- 지급한 사실이 확인되면 제외. 자기 수입금액에 계상하면 포함.
      -- calibrated: 사업자가 매출액의 일정 비율로 정해 종업원에게 주는 성과급 형태의 보수는 봉사료가 아니다(2000두8875).
      let excluded := andAll [since 19841005 f, given f.tipStated,
        if 20010101 ≤ f.date then given f.tipPaid else some true,
        neg (shown f.tipBooked),
        if calibrated then neg (shown f.tipIsWage) else some true]
      neg excluded
  | some .importBase =>
      -- 구 시행령 제48조⑦·⑧ → 시행령 제61조② 제5호: 세관장이 부가가치세를 징수한 수입 과세표준 해당액은 제외.
      neg (given f.customsCollected)

/-! ## 에누리·환입·할인·장려금 (구 법 제13조②③ → 법 제29조⑤⑥) -/

/-- 날짜가 속한 과세기간(YYYYH). 제1기 1. 1.~6. 30., 제2기 7. 1.~12. 31. -/
def periodOf (d : Nat) : Nat := (d / 10000) * 10 + (if d % 10000 ≤ 630 then 1 else 2)

/-- 쟁점 금액이 공급가액에서 빠지는가. -/
def reductionExcluded (calibrated : Bool) (f : Facts) : Option Bool :=
  match f.reduction with
  | none => none
  | some .priceCut =>
      let tied := given f.tiedToTerms
      if calibrated then
        -- 에누리액은 공급조건에 따라 정해지면 되고 발생 시기가 공급 전으로 한정되지 않는다(2001두6586).
        -- 공급조건대로 공급되지 않아 공급 후에 깎은 금액도 에누리액이고, 그 사유가 생긴 날이 속하는 과세기간의
        -- 공급가액에서 뺀다(2011두8178).
        let inPeriod : Option Bool := match f.afterSupply, f.adjustDate, f.taxPeriod with
          | some true, some d, some p => some (decide (periodOf d = p))
          | _, _, _ => some true
        and2 tied inPeriod
      else
        -- 문언: "공급 당시의 통상의 공급가액에서 직접 공제"(구 시행령 제52조②), "공급할 때 … 직접 깎아 주는 금액"(법 제29조⑤ 제1호).
        and2 tied (neg (shown f.afterSupply))
  | some .earlyPayment =>
      -- 2006. 12. 31.까지 공급분은 공제하지 않고(구 법 제13조③), 2007. 1. 1.부터 제외한다(법률 제8142호 제13조② 제6호).
      since 20070101 f
  | some .incentive => some false
  | some .badDebt => some false
  | some .returned => some true
  | some .lostBeforeArrival => some true

/-! ## 국고보조금·공공보조금 (구 법 제13조② 제4호 → 법 제29조⑤ 제4호) -/

def subsidyExcluded (calibrated : Bool) (f : Facts) : Option Bool :=
  -- 문언: 보조금은 과세표준에 포함하지 않는다. 대금의 재원이 보조금이면 문언상 보조금으로 읽을 수 있다(2000두369 원심).
  -- calibrated: 공급자 자신이 보조사업의 수행자로서 보조금을 받은 경우만 제외한다(2000두369).
  let grantee := if calibrated then f.supplierIsGrantee
    else some (f.supplierIsGrantee.getD false || f.fundedBySubsidy.getD false)
  -- 2013. 7. 1.부터: "재화 또는 용역의 공급과 직접 관련되지 아니하는" 보조금만 제외한다(법률 제11873호).
  if 20130701 ≤ f.date then and2 grantee (neg (shown f.linkedToSupply)) else grantee

/-! ## 토지와 건물 등을 함께 공급 (구 시행령 제48조의2③④ → 법 제29조⑨) -/

/-- 사업자가 구분한 건물 등의 가액이 안분계산한 금액과 100분의 30 이상 차이 나는가. -/
def gap30 (f : Facts) : Bool :=
  match f.declaredBuilding, f.apportionedBuilding with
  | some d, some a => decide (30 * a ≤ 100 * (if a ≤ d then d - a else a - d))
  | _, _ => false

/-- 과세관청이 실지거래가액 구분을 받아들이지 않고 기준시가 등으로 안분계산한 것이 적법한가. -/
def landOk (calibrated : Bool) (f : Facts) : Option Bool :=
  -- 1990. 12. 31.부터 감정평가법인의 감정평가액이 있으면 그 가액에 비례한 안분이 앞선다(구 시행령 제48조의2④ 제3호, 시행령 제64조① 제1호 단서).
  -- calibrated: 적정한 감정방법에 따른 공정하고 합리적인 감정평가여야 한다(99두7876).
  let appraisalBinds : Bool := decide (19901231 ≤ f.date) && f.appraisalExists == some true &&
    (if calibrated then f.appraisalSound != some false else true)
  if appraisalBinds then some false
  else
    let unclear : Bool := !(f.splitStated.getD false)
    -- 2019. 1. 1.부터: 구분했더라도 안분계산한 금액과 30% 이상 차이 나면 안분한다(법률 제16101호).
    -- 2022. 1. 1.부터: 다른 법령에 따른 구분 등은 제외한다(법률 제18577호, 부칙 제7조).
    let gapRule : Bool := decide (20190101 ≤ f.date) && gap30 f &&
      !(decide (20220101 ≤ f.date) && f.legalSplit == some true)
    some (unclear || gapRule)

/-- 포함 여부 판단과 과세관청의 입장이 같으면 적법. -/
def matchAuthority (f : Facts) (included : Option Bool) : Verdict :=
  toVerdict (included.map (· == f.authorityIncludes))

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  match f.kind with
  | none => .undetermined
  | some .consideration => matchAuthority f (considerationIncluded calibrated f)
  | some .reduction => matchAuthority f (neg (reductionExcluded calibrated f))
  | some .subsidy => matchAuthority f (neg (subsidyExcluded calibrated f))
  | some .nonMonetary => toVerdict (valuationOk calibrated f)
  | some .lowPrice => toVerdict (lowPriceOk calibrated f)
  | some .landBuilding => toVerdict (landOk calibrated f)

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.VAT.TaxBase

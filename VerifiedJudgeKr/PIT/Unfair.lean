import VerifiedJudgeKr.Basic

/-!
# 소득세법상 부당행위계산 부인 (소득세법 제41조·제101조, 시행령 제98조·제167조, 구 소득세법 제55조)

조문 원문은 `data/statutes/소득세법/법률/제41조/`, `제101조/`, `제55조/`, `data/statutes/소득세법/시행령/제98조/`, `제167조/`, `제111조/`,
버전표는 `docs/pit101/versions.md`(같은 번호가 다른 조문이던 시기의 무시할 파일 목록 포함).

질문: 소득세법상 부당행위계산 부인을 적용한 과세처분이 적법한가.
`lawful`은 "부인 요건을 갖추었고 처분이 적용한 시가도 법원이 인정한 시가를 넘지 않는다",
`unlawful`은 "요건을 갖추지 못했거나, 부인은 가능하나 적용한 시가가 과다하여 일부라도 위법", `undetermined`는 판단 유보.

조문 구조(기준일은 거래일, 판례의 "(… 개정되기 전의 것)" 표기가 있으면 그 날짜 전으로 맞춘다):
- 부인 대상 소득: 1975~1995 구 제55조 제1항(부동산·사업·기타·양도·산림소득), 1996~ 제41조(종합소득 중 열거된 것)와 제101조 제1항(양도소득).
  이자·근로소득은 어느 시기에도 열거되지 않았다. 배당소득은 2007년부터 출자공동사업자 배당만.
- 특수관계인: ~2012. 2. 1. 시행령 제98조 제1항(구 제111조 제1항) 각 호. 출자 법인은 지분 합계 50%(2003. 1. 1.부터 30%) 이상.
  2012. 2. 2.부터 국세기본법 시행령 제1조의2(30% 이상 출자 또는 지배적 영향력, 친족 등을 통한 출자 포함).
- 거래유형: 시행령 제98조 제2항 각 호(구 제111조 제2항), 양도소득은 제167조 제3항·제4항.
  2007. 2. 28. 이후 거래는 시가와 거래가액의 차액이 3억원 이상이거나 시가의 5% 이상인 경우만(무수익자산 제외).
  2021. 2. 17.부터 상장주식 양도는 이 기준을 적용하지 않는다(제167조 제7항).
- 증여 후 양도(구 제55조 제2항, 제101조 제2항): 1978. 12. 5. 신설. 기간 2년 → 3년(1997. 1. 1. 이후 양도) → 5년(2007. 1. 1. 이후 양도)
  → 10년(2023. 1. 1. 이후 증여). 2010. 1. 1. 이후 양도분부터 세액 비교와 실질귀속 단서가 문언에 들어왔다.

판결이 적지 않은 사항(`none`)은 다툼이 없는 것으로 본다.
-/

namespace VJK.PIT.Unfair

inductive Income | interest | dividend | rental | business | employment | otherIncome | forestry | transfer | other
  deriving Repr, DecidableEq

inductive Deal
  | lowTransfer     -- 낮은 가격으로 자산 양도 (영 제98조 제2항 제1호, 제167조 제3항 제1호)
  | highPurchase    -- 높은 가격으로 자산 매입 (같은 호)
  | lowProvision    -- 금전·자산·용역의 무상·저율 대부·제공 (제2호)
  | highBorrowing   -- 높은 이율 등으로 차용·제공받음 (제3호)
  | noYield         -- 무수익자산 매입 후 비용 부담 (제4호)
  | giftResale      -- 특수관계인에게 증여 후 수증자가 양도 (법 제101조 제2항, 구 제55조 제2항)
  | other
  deriving Repr, DecidableEq

inductive Relation
  | relative | employee | dependent
  | corpShare   -- 출자 지분으로 특수관계가 문제되는 법인
  | corpRep     -- 거주자가 대표자인 법인
  | nonprofit | subCorp
  | unrelated   -- 법령이 정한 어느 관계도 아님
  | other
  deriving Repr, DecidableEq

/-- 비교 기준인 시가에 대한 법원 판단. -/
inductive Market
  | proven      -- 법원이 시가를 인정
  | notProven   -- 과세관청이 든 가액은 시가가 아니고 달리 증명 없음
  | remanded    -- 시가 산정에 관해 심리미진으로 파기, 미정
  deriving Repr, DecidableEq

structure Facts where
  /-- 거래일(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  /-- 판결이 적용한 구법 표기 "(YYYY. M. D. … 개정되기 전의 것)" 날짜 중 가장 이른 것. -/
  lawBefore : Option Nat := none
  income : Option Income := none
  deal : Option Deal := none
  relation : Option Relation := none
  /-- 출자 법인: 거주자 본인이 주식을 소유하는가. -/
  ownHolds : Option Bool := none
  /-- 출자 법인: 거주자와 친족 등의 지분 합계(1/100 % 단위, 5638 = 56.38%). -/
  groupShareBp : Option Nat := none
  /-- 법원의 특수관계 인정 여부. 유형·지분으로 계산할 수 없을 때만 쓴다. 판단을 입력으로 받는다. -/
  relatedFound : Option Bool := none
  market : Option Market := none
  /-- 실제 거래가액, 법원이 인정한 시가, 과세관청이 처분에서 적용한 시가(원, 같은 단위). -/
  price : Option Nat := none
  marketValue : Option Nat := none
  assessedValue : Option Nat := none
  /-- 금액이 총액이 아니라 단가이면 true(3억원 기준을 계산할 수 없다). -/
  unitOnly : Bool := false
  /-- 거래가액이 시가보다 조세를 줄이는 쪽으로 벗어났다는 법원의 인정(금액이 없을 때). -/
  unfavorable : Option Bool := none
  free : Option Bool := none
  /-- 3억원·5% 기준 충족에 대한 법원 판단(금액이 없을 때). -/
  thresholdMet : Option Bool := none
  listed : Option Bool := none
  /-- 처분이 적용한 시가가 법원이 인정한 시가보다 납세자에게 불리(금액이 없을 때). -/
  assessedExceeds : Option Bool := none
  /-- 법원이 경제적 합리성을 인정. 판단을 입력으로 받는다. -/
  rational : Option Bool := none
  /-- 자기가 구성원인 공동사업장에 대한 제공을 다른 공동사업자에 대한 제공으로 본 처분. -/
  jointBusiness : Option Bool := none
  /-- 직계존비속이 실제 거주하는 주택의 무상 사용. -/
  linealHome : Option Bool := none
  /-- 개인·법인 간 거래로 상대 법인에 법인세법 제52조가 적용되지 않는 가액. -/
  corpCleared : Option Bool := none
  fraud : Option Bool := none
  -- 증여 후 양도
  giftDate : Option Nat := none
  /-- 수증자의 양도일(판결문에 있을 때만). -/
  resale : Option Nat := none
  withinPeriod : Option Bool := none
  /-- 배우자·직계존비속 이월과세(법 제97조 제4항, 현행 제97조의2 제1항) 적용 대상. -/
  carryover : Option Bool := none
  /-- 수증자의 증여세+양도소득세, 증여자가 직접 양도할 때의 양도소득세(원). -/
  doneeTax : Option Nat := none
  donorTax : Option Nat := none
  taxReduced : Option Bool := none
  /-- 양도소득이 실질적으로 수증자에게 귀속. 판단을 입력으로 받는다. -/
  proceedsToDonee : Option Bool := none
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

def toVerdict : Option Bool → Verdict
  | some true => .lawful
  | some false => .unlawful
  | none => .undetermined

/-- 요건의 결합: 하나라도 불충족이면 불충족, 그 밖에 미정이 있으면 미정. -/
def allOf : List (Option Bool) → Option Bool
  | [] => some true
  | some false :: _ => some false
  | some true :: xs => allOf xs
  | none :: xs => if allOf xs = some false then some false else none

/-- 판결이 적지 않은 사항은 다툼 없음. -/
def given (x : Option Bool) : Option Bool := some (x.getD true)

/-- 조문 버전을 가르는 날: 거래일. 구법 표기가 있으면 그 개정일 전으로 당긴다(선고일로 채운 경우의 보정). -/
def vdate (f : Facts) : Nat :=
  match f.lawBefore with
  | some b => if f.date < b then f.date else b - 1
  | none => f.date

/-- 부인 대상 소득(구 제55조 제1항, 제41조 제1항, 제101조 제1항). 이자·근로소득은 열거된 적이 없다. -/
def incomeOk (f : Facts) : Option Bool :=
  match f.income with
  | none => some true
  | some .transfer | some .rental | some .business | some .otherIncome | some .forestry => some true
  | some .interest | some .employment => some false
  -- 배당소득은 2007. 1. 1.부터 출자공동사업자 배당만(법률 제8144호). 그 해당 여부는 입력받지 않는다.
  | some .dividend => if vdate f < 20070101 then some false else none
  | some .other => none

/-- 출자 법인의 지분 기준(1/100 %): 2002. 12. 31.까지 50%, 그 뒤 30%(대통령령 제17825호). -/
def shareThreshold (f : Facts) : Nat := if vdate f < 20030101 then 5000 else 3000

/-- 특수관계인(영 제98조 제1항, 구 제111조 제1항). -/
def related (calibrated : Bool) (f : Facts) : Option Bool :=
  match f.relation with
  | some .unrelated => some false
  | some .corpShare =>
    if vdate f ≥ 20120202 then
      -- 국세기본법 시행령 제1조의2: 본인이 직접 또는 친족 등을 통하여 30% 이상 출자(지배적 영향력). 미달이면 법원 인정에 따른다.
      match f.groupShareBp with
      | some b => if b ≥ 3000 then some true else given f.relatedFound
      | none => given f.relatedFound
    -- 거주자 본인이 주식을 소유하지 않고 친족 등만 소유한 법인은 구 영 제98조 제1항 제4호의 특수관계자가 아니다 (2009두4746)
    else if calibrated && f.ownHolds == some false then some false
    else match f.groupShareBp with
      | some b => some (decide (b ≥ shareThreshold f))
      | none => given f.relatedFound
  | _ => given f.relatedFound

def isHigh (f : Facts) : Bool := f.deal == some .highPurchase || f.deal == some .highBorrowing

/-- 시가가 인정되었는가. 증명이 없으면 불충족(증명책임은 과세관청), 심리미진이면 미정. -/
def marketOk (f : Facts) : Option Bool :=
  match f.market with
  | some .notProven => some false
  | some .remanded => none
  | _ => some true

/-- 거래가액이 시가를 벗어났는가(양도·제공은 낮게, 매입·차용은 높게). 금액이 있으면 계산한다. -/
def offMarket (f : Facts) : Option Bool :=
  match f.price, f.marketValue with
  | some p, some m => some (if isHigh f then decide (p > m) else decide (p < m))
  | _, _ => if f.deal == some .lowProvision && f.free == some true then some true else given f.unfavorable

/-- 3억원·5% 기준(영 제98조 제2항 단서, 제167조 제3항 단서; 2007. 2. 28. 이후 거래, 대통령령 제19890호 부칙 제3조·제12조). -/
def thresholdOk (f : Facts) : Option Bool :=
  if vdate f < 20070228 then some true
  else if f.deal == some .noYield then some true
  -- 상장주식 양도는 2021. 2. 17.부터 기준을 적용하지 않는다(영 제167조 제7항)
  else if f.income == some .transfer && f.listed == some true && vdate f ≥ 20210217 then some true
  else match f.price, f.marketValue with
    | some p, some m =>
      let d := if p ≤ m then m - p else p - m
      if d * 20 ≥ m then some true
      else if f.unitOnly then f.thresholdMet
      else some (decide (d ≥ 300000000))
    | _, _ => if f.deal == some .lowProvision && f.free == some true then some true else given f.thresholdMet

/-- 처분이 적용한 시가가 법원이 인정한 시가를 넘지 않는가. 넘으면 그 부분은 위법. -/
def assessedOk (f : Facts) : Option Bool :=
  match f.assessedValue, f.marketValue with
  | some a, some m => some (if isHigh f then decide (a ≥ m) else decide (a ≤ m))
  | _, _ => some (!(f.assessedExceeds.getD false))

/-- 영 제98조 제2항 제2호 단서(2000. 1. 1.~, 대통령령 제16664호): 직계존비속이 실제 거주하는 주택의 무상 사용은 제외. -/
def linealOk (f : Facts) : Option Bool :=
  some (!(decide (vdate f ≥ 20000101) && f.deal == some .lowProvision && f.linealHome == some true))

/-- 영 제167조 제6항(2004. 1. 1.~): 상대 법인에 법인세법 제52조가 적용되지 않는 가액이면 제101조 제1항을 적용하지 않는다(부정한 방법 제외). -/
def corpClearedOk (f : Facts) : Option Bool :=
  some (!(decide (vdate f ≥ 20040101) && f.income == some .transfer && f.corpCleared == some true && f.fraud != some true))

/-- 법 제41조·제101조 제1항. -/
def mainRule (calibrated : Bool) (f : Facts) : Option Bool :=
  allOf [
    incomeOk f, related calibrated f, marketOk f, offMarket f, thresholdOk f, linealOk f, corpClearedOk f, assessedOk f,
    -- 공동사업장은 1거주자로 보아 소득금액을 계산하므로 공동사업자가 공동사업장에 자산을 무상 제공한 것은 부인 대상이 아니다 (2004두1261)
    some (!(calibrated && f.jointBusiness == some true)),
    -- 거래의 제반 사정에 비추어 경제적 합리성이 있으면 부인할 수 없다 (2003두15287)
    some (!(calibrated && f.rational == some true))
  ]

/-- 증여 후 양도의 기간(년): 양도일 기준 2년 → 3년(1997~) → 5년(2007~), 2023. 1. 1. 이후 증여분은 10년. -/
def giftYears (f : Facts) : Nat :=
  if vdate f < 19970101 then 2
  else if vdate f < 20070101 then 3
  else match f.giftDate with
    | some g => if g ≥ 20230101 then 10 else 5
    | none => 5

def withinOk (f : Facts) : Option Bool :=
  match f.giftDate, f.resale with
  | some g, some r => some (decide (r ≤ g + giftYears f * 10000))
  | _, _ => given f.withinPeriod

def taxReducedOk (f : Facts) : Option Bool :=
  match f.doneeTax, f.donorTax with
  | some a, some b => some (decide (a < b))
  | _, _ => given f.taxReduced

/-- 법 제101조 제2항(구 제55조 제2항). -/
def giftRule (calibrated : Bool) (f : Facts) : Option Bool :=
  if vdate f < 19781205 then some false
  else
    -- 이월과세 대상 증여 제외는 1997. 1. 1. 이후(법률 제5191호)
    let carryOk : Option Bool := some (!(decide (vdate f ≥ 19970101) && f.carryover == some true))
    let base := [related calibrated f, carryOk, withinOk f, taxReducedOk f]
    -- 2010. 1. 1. 이후 양도분은 문언(제2항 단서)이, 그 전은 판례가 실질귀속을 요건으로 본다:
    -- 양도소득이 실질적으로 수증자에게 귀속되면 적용하지 않는다 (2001두4146, 2001두8452, 2013두18438)
    if vdate f ≥ 20100101 || calibrated then allOf (base ++ [some (f.proceedsToDonee != some true)])
    else allOf base

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  if f.deal == some .giftResale then toVerdict (giftRule calibrated f)
  else toVerdict (mainRule calibrated f)

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.PIT.Unfair

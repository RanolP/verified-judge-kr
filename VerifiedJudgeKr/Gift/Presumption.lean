import VerifiedJudgeKr.Basic

/-!
# 배우자 등 양도 증여추정·재산취득자금 등 증여추정 (상속세 및 증여세법 제44조, 제45조)

조문 원문은 `data/statutes/상속세및증여세법/법률/제44조/`, `제45조/`, `시행령/제33조/`, `제34조/`,
버전표는 `docs/gift44/versions.md`.

질문: 제44조(배우자·직계존비속에게 양도한 재산의 증여추정) 또는 제45조(재산취득자금·채무상환자금의 증여추정)에
근거한 증여세 처분이 적법한가. `lawful`은 "추정이 성립하고 깨지지 않아 처분 적법", `unlawful`은 "추정 요건이 없거나
배제·번복되어 처분 위법".

기준일(`date`)은 증여로 추정되는 날(제44조: 양도일, 제45조: 재산 취득일·채무 상환일)이다.
1996. 12. 31.까지의 증여분은 구 상속세법이 적용되는데(법률 제5193호 부칙 제2조) 그 원문이 자료에 없다.
그래서 `literal`은 1997. 1. 1. 전 기준일에 대해 판단을 유보한다.
-/

namespace VJK.Gift.Presumption

/-- 처분의 근거(과세관청이 적용한 추정 규정). -/
inductive Ground
  | spouseTransfer   -- 제44조 제1항: 배우자·직계존비속에게 양도
  | viaRelated       -- 제44조 제2항: 특수관계인에게 양도 → 3년 이내 당초 양도자의 배우자등에게 재양도
  | acquisitionFund  -- 제45조 제1항: 재산취득자금
  | debtRepayment    -- 제45조 제2항: 채무상환자금 (1999. 1. 1. 신설)
  deriving Repr, DecidableEq

/-- 재산이 배우자등에게 넘어간 방식(제44조 제3항 제1~4호). -/
inductive Disposal
  | auction         -- 법원의 결정으로 경매절차에 따라 처분
  | bankruptcy      -- 파산선고로 처분
  | publicSale      -- 국세징수법에 따른 공매
  | exchangeMarket  -- 증권거래소(유가증권시장) 장내 처분
  | kosdaqMarket    -- 협회중개시장·코스닥시장 장내 처분
  | ats             -- 다자간매매체결회사를 통한 처분
  | offHours        -- 시간외시장(시간외 대량매매)에서 매매
  | ordinary        -- 그 밖의 일반 거래(매매 등)
  deriving Repr, DecidableEq

structure Facts where
  /-- 증여로 추정되는 날(양도일·취득일·상환일, YYYYMMDD). -/
  date : Nat
  ground : Option Ground := none
  /-- 증여세 결정(처분)일. 제44조 제2항 단서의 적용례(법률 제7010호 부칙 제9조)에 쓴다. -/
  assessDate : Option Nat := none
  -- 제44조
  /-- 양수인이 양도자의 배우자 또는 직계존비속인가. -/
  spouseOrLineal : Option Bool := none
  /-- (제2항) 중간 양수자가 당초 양도자의 특수관계인인가. -/
  intermediaryRelated : Option Bool := none
  /-- (제2항) 중간 양수자가 당초 양도자에게서 양수한 날. -/
  firstTransferDate : Option Nat := none
  /-- (제2항 단서) 당초 양도자와 양수자가 부담한 소득세 결정세액 합계(원). -/
  incomeTaxSum : Option Nat := none
  /-- (제2항 단서) 증여받은 것으로 추정할 경우의 증여세액(원). -/
  presumedGiftTax : Option Nat := none
  disposal : Option Disposal := none
  /-- 등기·등록을 요하는 재산을 서로 교환(영 제33조). -/
  registeredExchange : Option Bool := none
  /-- 신고·과세받은 소득, 상속·수증재산, 소유재산 처분대금으로 대가를 지급한 사실이 입증됨(영 제33조). 판단을 입력으로 받는다. -/
  considerationProven : Option Bool := none
  /-- 배우자등 앞으로의 이전의 원인행위가 부존재하거나 무효. 판단을 입력으로 받는다. -/
  transferVoid : Option Bool := none
  -- 제45조
  /-- 취득재산의 가액 또는 채무 상환금액(원). -/
  fundAmount : Option Nat := none
  /-- 영 제34조 제1항 각 호에 따라 출처가 입증된 금액의 합계(원). -/
  provenAmount : Option Nat := none
  /-- 취득일·상환일 전 10년 이내의 재산취득자금·채무상환자금 합계(원). -/
  tenYearTotal : Option Nat := none
  /-- 취득자금·상환자금의 출처가 전부 소명·입증되었다고 인정되었는가(차용 등 주장 포함). 판단을 입력으로 받는다. -/
  sourceExplained : Option Bool := none
  /-- 취득자에게 취득 당시 일정한 직업·소득 또는 상당한 재력이 있었는가. 판단을 입력으로 받는다. -/
  ownMeans : Option Bool := none
  /-- 직계존속·배우자 등에게 증여할 만한 재력이 있음이 인정(증명)되었는가. 판단을 입력으로 받는다. -/
  donorWealth : Option Bool := none
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

def toVerdict : Option Bool → Verdict
  | some true => .lawful
  | some false => .unlawful
  | none => .undetermined

/-- 구 상속세법 시기(1996. 12. 31.까지의 증여분). 원문 자료 없음. -/
def oldLaw (f : Facts) : Bool := f.date < 19970101

/-! ## 제44조 -/

/-- 제44조 제3항: 추정을 적용하지 않는 경우.
제4호의 시장 범위: 1997~2000 한국증권거래소, 2001. 1. 1.~ 협회중개시장(코스닥) 추가(법률 제6301호),
2026. 1. 1.~ 다자간매매체결회사 추가(법률 제21219호 부칙 제3조: 시행 이후 양도분).
제4호 단서(시간외시장 매매는 제외 사유가 아님)는 1999. 1. 1. 신설(법률 제5582호, 영 제33조). -/
def excluded44 (f : Facts) : Bool :=
  (match f.disposal with
   | some .auction | some .bankruptcy | some .publicSale | some .exchangeMarket => true
   | some .kosdaqMarket => decide (f.date ≥ 20010101)
   | some .ats => decide (f.date ≥ 20260101)
   | some .offHours => decide (f.date < 19990101)
   | _ => false)
  || f.registeredExchange == some true || f.considerationProven == some true

/-- 제44조 제2항 요건: 특수관계인 경유, 양수일부터 3년 이내 재양도, (2004. 1. 1. 이후 결정분) 소득세 합계가 증여세보다 크지 않을 것. -/
def relay44 (f : Facts) : Option Bool :=
  if f.intermediaryRelated == some false then some false
  else match f.firstTransferDate with
    | none => none
    | some d =>
      if !(decide (d ≤ f.date) && decide (f.date ≤ d + 30000)) then some false
      else if f.assessDate.getD f.date ≥ 20040101 then
        match f.incomeTaxSum, f.presumedGiftTax with
        | some i, some g => some (!decide (i > g))
        | _, _ => some true
      else some true

def literal44 (f : Facts) : Verdict :=
  if oldLaw f then .undetermined
  else if f.spouseOrLineal == some false then .unlawful
  else if excluded44 f then .unlawful
  else if f.ground == some .viaRelated then toVerdict (relay44 f)
  else .lawful

def calibrated44 (f : Facts) : Verdict :=
  -- 원인행위가 부존재·무효이면 소유권 이전의 효력이 처음부터 없어 증여세 과세대상이 아니다.
  -- 제44조 제1항의 추정만으로 처분을 적법하다고 할 수 없다 (2010두27189)
  if f.transferVoid == some true then .unlawful
  else literal44 f

/-! ## 제45조 -/

/-- 영 제34조 제1항 단서: 입증되지 않은 금액 `u`가 `a`(취득가액·상환금액)의 20%와 2억원 중 적은 금액에 미달.
1997. 11. 9.까지의 증여분은 10억원 초과분에 대해 5%(영 제15509호로 개정되기 전). -/
def belowSafeHarbor (date a u : Nat) : Bool :=
  let pct100 := if date < 19971110 then min a 1000000000 * 20 + (a - 1000000000) * 5 else a * 20
  decide (u * 100 < pct100) && decide (u < 200000000)

/-- 금액으로 본 영 제34조 제1항 요건(입증된 금액이 미달하고 단서에 해당하지 않음). -/
def numeric45 (f : Facts) : Option Bool :=
  match f.fundAmount, f.provenAmount with
  | some a, some p => some (decide (p < a) && !belowSafeHarbor f.date a (a - p))
  | _, _ => none

/-- 제45조 제3항·영 제34조 제2항의 하한(국세청장이 정하는 금액은 이 금액 이상): 3천만원, 2014. 2. 21. 이후 5천만원. -/
def floor45 (date : Nat) : Nat := if date < 20140221 then 30000000 else 50000000

/-- 1997. 1. 1. 이후 문언상 추정 요건이 충족되는가. -/
def presumed45 (f : Facts) : Option Bool :=
  -- 채무상환자금 추정은 1999. 1. 1. 이후 증여분부터(법률 제5582호 부칙)
  if f.ground == some .debtRepayment && f.date < 19990101 then some false
  -- 제45조 제3항(1999. 1. 1. 신설): 10년 내 합계가 하한에 못 미치면 국세청장이 정하는 금액 이하
  else if f.date ≥ 19990101 && (match f.tenYearTotal with | some t => decide (t < floor45 f.date) | none => false) then some false
  else match numeric45 f with
    | some b => some b
    | none => f.sourceExplained.map (!·)

def literal45 (f : Facts) : Verdict :=
  if oldLaw f then .undetermined else toVerdict (presumed45 f)

/-- 구 상속세법 시기: 조문 수치 기준 없이, 출처가 전부 입증되었는가만 본다. -/
def unexplainedOld (f : Facts) : Option Bool :=
  match f.fundAmount, f.provenAmount with
  | some a, some p => if p ≥ a then some false else f.sourceExplained.map (!·)
  | _, _ => f.sourceExplained.map (!·)

def calibrated45 (f : Facts) : Verdict :=
  let pm := if oldLaw f then unexplainedOld f else presumed45 f
  if pm == some false then .unlawful
  -- 일정한 직업과 상당한 재력·소득이 있는 사람은 자금출처를 일일이 대지 못해도 증여로 추정할 수 없다
  -- (2008두20598이 확인한 종전 법리, 94누14308)
  else if f.ownMeans == some true then .unlawful
  -- 증여자에게 증여할 만한 재력이 있다는 점은 과세관청이 증명해야 하고, 2004. 1. 1. 개정('다른 자로부터' 삭제) 뒤에도 같다
  -- (2008두20598). 증명이 없으면 추정 불가, 심리되지 않았으면 판단 유보.
  else if f.donorWealth == some false then .unlawful
  -- 직업·소득 없는 사람이 납득할 만한 자금출처를 대지 못하고 직계존속 등에게 재력이 있으면 추정된다 (2004두8958)
  else if pm == some true && f.ownMeans == some false && f.donorWealth == some true then .lawful
  else .undetermined

/-! ## 종합 -/

def is45 (f : Facts) : Bool := f.ground == some .acquisitionFund || f.ground == some .debtRepayment

def literal (f : Facts) : Verdict :=
  if f.ground == none then .undetermined else if is45 f then literal45 f else literal44 f

def calibrated (f : Facts) : Verdict :=
  if f.ground == none then .undetermined else if is45 f then calibrated45 f else calibrated44 f

end VJK.Gift.Presumption

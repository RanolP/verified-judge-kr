import VerifiedJudgeKr.Basic

/-!
# 법인의 자산 취득가액 (법인세법 제41조, 시행령 제72조. 구 법인세법 제17조, 구 시행령 제37조)

조문 원문은 `data/statutes/법인세법/법률/제41조/`, `시행령/제72조/`(1999년 전은 `법률/제17조/`, `시행령/제37조/`),
버전표와 부칙 적용례는 `docs/cit41/versions.md`.

질문: 법인이 취득한 자산의 취득가액에 관한 과세관청의 산정(이를 전제로 한 부과처분·경정거부처분)이 적법한가.

규칙은 세 가지를 본다.
1. 기준(`measureOk`): 취득 방법과 취득일로 정해지는 법정 기준(매입가액·제작원가, 장부에 계상한 출자가액,
   종전 장부가액, 취득 당시 시가 등)과 과세관청이 삼은 기준이 맞는가.
2. 항목(`itemOk`): 다툼이 된 항목(부대비용, 장기할부 이자, 건설자금이자, 의제배당소득금액, 시가초과액 등)을
   취득가액에 넣거나 뺀 과세관청의 처리가 맞는가.
3. 안분(`allocOk`): 일괄취득한 자산의 취득가액을 나눈 방법이 맞는가.

취득일 구간(시행령 제72조): 1999-01-01 전(구 시행령 제37조: 매입·제작 외에는 '취득당시의 정상가액'),
1999-01-01~2010-06-30(현물출자·합병 취득 자산은 장부에 계상한 출자가액·승계가액, 시가 초과분 제외),
2010-07-01부터(적격이면 피합병법인 등의 장부가액, 아니면 시가). 그 밖의 날짜는 아래 정의에 적었다.

결론은 `lawful`, `unlawful`, `undetermined`. 판결이 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
다만 `calibrated`에서 시가 인정 여부(`fmvShown`)와 건설자금이자의 관련성(`forAcquisition`)이 비어 있으면 판단 유보.
-/

namespace VJK.CIT.AssetCost

/-- 취득 방법. `other`는 교환·증여(무상취득)·대물변제 등 그 밖의 방법. -/
inductive Method
  | purchase | selfMade | inKindAsset | inKindShare | mergerShare | debtSwap | other
  deriving Repr, DecidableEq

/-- 과세관청이 취득가액(또는 그것으로 정해지는 양도금액·익금)으로 삼은 기준. -/
inductive Basis
  | price | fmvAcquired | fmvGiven | bookGiven | priorBook | bookRecorded | transferorBook | counterpartyCost | other
  deriving Repr, DecidableEq

/-- 다툼이 된 항목. -/
inductive Item
  | cost | incidental | installmentInterest | constructionInterest | deemedDividend | excessOverFmv | capex
  deriving Repr, DecidableEq

/-- 일괄취득 자산의 안분 방법. `uniform`은 부분별 가치 차이를 반영하지 않은 면적·기준시가 등 일률 안분. -/
inductive Alloc | value | uniform | other
  deriving Repr, DecidableEq

/-- 취득가액이 세액에 미치는 방향. `income`: 가액이 클수록 익금이 커진다. `deduction`: 가액이 클수록 손금·공제가 커진다. -/
inductive Role | income | deduction
  deriving Repr, DecidableEq

structure Facts where
  /-- 조문 버전 기준일(YYYYMMDD): 취득일(특별부가세는 양도일). 모르면 `none`. -/
  date : Option Nat := none
  method : Option Method := none
  /-- 특별부가세(토지 등 양도차익) 과세표준 계산을 위한 취득가액인가. -/
  surtax : Option Bool := none
  basis : Option Basis := none
  /-- 판결이 인정한 취득시기와 과세관청이 시가를 잰 기준일. -/
  acqDate : Option Nat := none
  valuedAt : Option Nat := none
  /-- 과세관청이 쓴 가액이 취득한 자산의 취득 당시 시가로 인정되었는가. -/
  fmvShown : Option Bool := none
  /-- 적격합병·적격분할·적격현물출자(또는 출자전환의 장부가액 승계 요건)가 인정되는가. -/
  qualified : Option Bool := none
  /-- 장부에 계상한 출자가액·승계가액이 시가를 초과하는가. -/
  bookExceedsFmv : Option Bool := none
  allocation : Option Alloc := none
  /-- 일괄취득한 것이 토지와 그 지상 건물 등이고 그 사이 가액 구분이 쟁점인가. -/
  landBuilding : Option Bool := none
  item : Option Item := none
  /-- 과세관청이 그 항목을 자산의 취득가액에 포함했는가. -/
  taxIncluded : Option Bool := none
  /-- 그 지출로 취득한 자산이 실제로 있는가(가공자산, 취득 실패가 아닌가). -/
  assetExists : Option Bool := none
  /-- 그 지출이 해당 자산의 취득(매입·건설)에 든 것으로 인정되는가. -/
  forAcquisition : Option Bool := none
  /-- 기업회계기준에 따라 현재가치할인차금을 계상하였는가. -/
  pvBooked : Option Bool := none
  /-- 해당 자산이 재고자산인가. -/
  inventory : Option Bool := none
  /-- 거래 상대방이 특수관계인인가. -/
  relatedParty : Option Bool := none
  role : Option Role := none
  /-- 과세관청이 적용한 가액과 법원이 정당한 방법으로 인정한 가액(같은 단위). -/
  taxValue : Option Nat := none
  properValue : Option Nat := none
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def toVerdict : Option Bool → Verdict
  | some true => .lawful
  | some false => .unlawful
  | none => .undetermined

/-- 과세관청의 시가 평가 기준일이 판결이 인정한 취득시기와 다른가. -/
def dateMismatch (f : Facts) : Bool :=
  match f.acqDate, f.valuedAt with
  | some a, some v => a != v
  | _, _ => false

/-- 법정 기준이 '취득 당시의 시가'일 때.
`literal`: 과세관청이 취득한 자산의 시가를 기준으로 삼았고 그 가액이 시가로 부정되지 않았어야 한다.
`calibrated`: 과세관청이 붙인 기준의 이름이 아니라 그 가액이 취득 당시 시가로 인정되는지로 가른다.
시가의 증명책임은 과세관청에 있어 증명하지 못하면 위법(2011두29250),
판결이 시가를 심리하도록 남겼으면 판단 유보(2007두18017, 2008두21614). -/
def fmvRule (calibrated : Bool) (f : Facts) (b : Basis) : Option Bool :=
  if dateMismatch f then some false
  else if calibrated then f.fmvShown
  else if b = .fmvAcquired then some (f.fmvShown.getD true) else some false

def is (b c : Basis) : Option Bool := some (decide (b = c))

/-- 취득 방법·취득일별 법정 기준과 과세관청의 기준 대조. -/
def measureBasis (calibrated : Bool) (d : Nat) (f : Facts) (b : Basis) : Option Bool :=
  match f.method with
  | none => none
  | some .purchase => is b .price
  | some .selfMade => is b .price
  | some .inKindAsset =>
    -- 구 시행령 §37①3: 정상가액. 1999~2010-06-30: 장부에 계상한 출자가액·승계가액(시가 초과분 제외).
    -- 2010-07-01부터(대통령령 제22184호 부칙 §2): 적격이면 피합병법인 등의 장부가액, 아니면 시가.
    if d < 19990101 then fmvRule calibrated f b
    else if d < 20100701 then
      (if f.bookExceedsFmv = some true then fmvRule calibrated f b else is b .bookRecorded)
    else match f.qualified with
      | some true => is b .transferorBook
      | some false => fmvRule calibrated f b
      | none => if b = .transferorBook then some true else fmvRule calibrated f b
  | some .inKindShare =>
    -- 2010-07-01~2014-02-20: 적격현물출자·적격물적분할이면 출자한 자산의 장부가액.
    -- 2012-02-02부터: 신설 현물출자로 주식만 받으면 출자한 순자산의 시가(신설 여부는 입력받지 않아 둘 다 받아들인다).
    if d ≥ 20100701 ∧ d < 20140221 ∧ f.qualified = some true then is b .bookGiven
    else if d ≥ 20120202 ∧ b = .fmvGiven then some true
    else fmvRule calibrated f b
  | some .mergerShare =>
    -- 1999년부터 시행령 §72①4 단서(현행 ②5): 종전의 장부가액(+의제배당소득금액 등).
    -- 1999년 전 문언은 '제1호 및 제2호 외의 자산은 취득당시의 정상가액'.
    -- calibrated: 합병신주는 합병구주가 대체된 것에 불과하여 종전 취득가액을 잇는다(2008두2330).
    if d < 19990101 ∧ !calibrated then fmvRule calibrated f b else is b .priorBook
  | some .debtSwap =>
    -- 2006-02-09부터(대통령령 제19328호): 요건을 갖춘 출자전환은 출자전환된 채권의 장부가액.
    if d ≥ 20060209 ∧ f.qualified = some true then is b .bookGiven else fmvRule calibrated f b
  | some .other => fmvRule calibrated f b

/-- 금액 비교: 취득가액이 익금을 정하면 과세관청 가액이 정당한 가액 이하, 손금·공제를 정하면 이상이어야 한다. -/
def amountOk (f : Facts) : Option Bool :=
  match f.role, f.taxValue, f.properValue with
  | some .income, some t, some p => some (decide (t ≤ p))
  | some .deduction, some t, some p => some (decide (t ≥ p))
  | _, _, _ => none

/-- 기준 판단. calibrated: 과세관청이 쓴 가액이 시가로 인정되지 않더라도 정당한 방법(시가 산정이 어려우면
보충적 평가방법)으로 산정한 가액과 견주어 세액이 정당한 세액을 넘지 않으면 처분은 유지된다(98두16774). -/
def measureOk (calibrated : Bool) (d : Nat) (f : Facts) : Option Bool :=
  match (if calibrated then amountOk f else none) with
  | some r => some r
  | none =>
    match f.basis with
    | none => some (!dateMismatch f)
    | some b => measureBasis calibrated d f b

/-- 다툼이 된 항목이 취득가액에 들어가야 하는가. -/
def shouldInclude (calibrated : Bool) (f : Facts) (it : Item) : Option Bool :=
  -- 법 §41①은 '취득한 자산'의 취득가액이다. 취득한 자산이 없으면 취득가액도 없다(2006두2558, 2007두21587).
  if f.assetExists = some false then some false
  else match it with
  | .cost => some true
  | .incidental =>
    if f.forAcquisition = some false then some false
    else match f.method with
      | none => some true
      | some .purchase => some true
      | some .selfMade => some true
      -- 법 §41①1·2는 매입·제작 자산에만 부대비용을 적었다.
      -- calibrated: 그 밖의 방법으로 취득한 자산도 취득에 든 부대비용은 취득가액에 포함된다(2011두1719).
      | some _ => some calibrated
  -- 시행령 §72③1(현행 ④1): 현재가치할인차금을 계상한 경우에만 제외. 계상하지 않으면 할부금 전부가 취득가액(2006두18270).
  | .installmentInterest => some (!(f.pvBooked.getD false))
  | .constructionInterest =>
    if f.forAcquisition = some false then some false
    else if f.inventory = some true then
      -- 시행령 §72②2(현행 ③2)·§52: 사업용 고정자산의 건설자금이자만.
      -- calibrated: 특별부가세의 취득가액에는 재고자산의 건설자금이자도 포함된다. 그 자산의 취득에 쓰인 차입금의
      -- 이자인지가 확정되지 않았으면 판단 유보(2008두68).
      (if calibrated ∧ f.surtax = some true then f.forAcquisition else some false)
    else some true
  -- 합병·분할로 취득한 주식: 종전 장부가액에 의제배당소득금액을 더한다(법인세 과세 여부 불문, 2005두1022는 문언과 같다).
  | .deemedDividend => some (decide (f.method = some .mergerShare))
  -- 시행령 §72③3(현행 ④3)·§88①1: 특수관계인에게서 시가보다 높게 매입한 시가초과액은 제외.
  | .excessOverFmv => some (decide (f.relatedParty = some false))
  | .capex => some true

def itemOk (calibrated : Bool) (f : Facts) : Option Bool :=
  match f.item, f.taxIncluded with
  | some it, some inc => (shouldInclude calibrated f it).map (fun s => s == inc)
  | _, _ => some true

/-- 일괄취득 자산의 안분.
literal: 2012-02-02(대통령령 제23589호)부터 토지와 건물 등을 함께 취득해 구분이 불분명하면 시가 비례 안분. 그 밖에는 규정이 없다.
calibrated: 부분별 가치 차이를 도외시한 면적비율·기준시가 일률 안분은 위법하고 가치(감정가액)에 비례하여 안분한다(2004두8194). -/
def allocOk (calibrated : Bool) (d : Nat) (f : Facts) : Option Bool :=
  match f.allocation with
  | some .uniform =>
    if calibrated then some false
    else some (!(decide (d ≥ 20120202) && f.landBuilding == some true))
  | _ => some true

def judgeAt (calibrated : Bool) (d : Nat) (f : Facts) : Verdict :=
  toVerdict (and2 (measureOk calibrated d f) (and2 (itemOk calibrated f) (allocOk calibrated d f)))

/-- 기준일을 모르면 구간별 대표일로 판단해 결론이 모두 같을 때만 그 결론, 갈리면 판단 유보. -/
def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  match f.date with
  | some d => judgeAt calibrated d f
  | none =>
    let v := judgeAt calibrated 19980101 f
    if [20000101, 20080101, 20110101, 20130101, 20150101].all (fun d => judgeAt calibrated d f = v)
    then v else .undetermined

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.CIT.AssetCost

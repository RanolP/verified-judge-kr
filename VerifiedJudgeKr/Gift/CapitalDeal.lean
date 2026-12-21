import VerifiedJudgeKr.Basic

/-!
# 자본거래 등에 따른 이익의 증여 (상속세 및 증여세법 제38조·제39조·제39조의2·제39조의3·제41조→제45조의5·제41조의3·제41조의5·제42조·제42조의2)

조문 원문은 `data/statutes/상속세및증여세법/법률/제38조/` 등과 `.../시행령/제28조/` 등, 버전표는 `docs/gift38/versions.md`.

질문: 과세관청이 근거로 삼은 개별 규정(`kind`)의 과세요건(특수관계, 이익 기준금액·비율, 기간 등)을 충족하여 증여세 부과처분이 적법한가.
결론은 `lawful`, `unlawful`, `undetermined`. 판결이 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.

- 기준일 `date`는 증여일(합병등기일, 주금납입일, 거래일 등). 각 개정은 "시행 후 증여분부터" 적용(부칙 일반적 적용례)이므로 날짜로 버전을 가른다.
- 금액은 원, 비율은 만분율(30% = 3000).
- 규정 도입 전 날짜(`intro` 미만)와 1997. 1. 1. 전(구 상속세법)은 판단 유보(`undetermined`)한다.
- `literal`은 그때 법률·시행령 문언 그대로, `calibrated`는 보정용 판례(2000~2014년 선고)가 선언한 법리를 반영한다.
  다른 지점은 `formOk`, `offeringOk`, `gainOk` 셋이고 각 정의의 주석에 사건번호를 적었다.
-/

namespace VJK.Gift.CapitalDeal

/-- 과세관청이 처분 근거로 삼은 규정 유형. `transfer35`는 자본거래에 제35조(고가양도)를 적용한 경우(적용 조문 선택만 본다). -/
inductive Kind
  | merger | capIncrease | capReduction | inKind | convertible | specificCorp | listing | mergerListing
  | useService | reorg | valueRise | relatedSales | transfer35
  deriving Repr, DecidableEq

/-- 세부 유형. 증자: 저가(low)·고가(high) × 실권주 재배정(Reallot)·미배정(NoReallot)·직접배정/초과배정(Direct), 유사(similar).
감자·현물출자: low·high. 재산사용·용역: free·low·high. -/
inductive Sub
  | lowReallot | lowNoReallot | lowDirect | highReallot | highNoReallot | highDirect | similar | low | high | free
  deriving Repr, DecidableEq

inductive Sign | neg | zero | pos
  deriving Repr, DecidableEq

/-- 과세관청의 이익 산정방법. -/
inductive Method | statutory | transactionShare | otherProvision
  deriving Repr, DecidableEq

/-- '거래 전 1주당 평가가액'의 평가 기준. -/
inductive Basis | beforeEvent | afterEvent
  deriving Repr, DecidableEq

/-- 간주모집 해당 여부. `unresolved`는 다투어졌으나 판결이 확정하지 않은 경우. -/
inductive Deemed | yes | no | unresolved
  deriving Repr, DecidableEq

/-- 특정법인 유형. -/
inductive Corp | loss | dormant | controlled | notSpecific
  deriving Repr, DecidableEq

structure Facts where
  /-- 증여일(YYYYMMDD). 판결문에 없으면 구 법 표기의 개정 시행 전날(`scripts/gift38/tsv_from_extract.py`). -/
  date : Nat
  /-- 부과처분(결정·경정)일. -/
  dispDate : Option Nat := none
  kind : Kind
  sub : Option Sub := none
  /-- 과세 대상 거래가 유효하게 존재하는가. -/
  txExists : Option Bool := none
  /-- 상법상 주식의 포괄적 교환·이전인가. -/
  shareExchange : Option Bool := none
  /-- 그 규정이 정한 당사자 사이의 특수관계. -/
  relation : Option Bool := none
  /-- 특수관계 없는 자 사이 거래의 관행상 정당한 사유. -/
  justCause : Option Bool := none
  /-- 증여세 회피 목적(요건이 아니다. 규칙은 쓰지 않는다). -/
  avoidance : Option Bool := none
  /-- 대주주 판정: 지분율(만분율), 액면가액 합계(원). -/
  holderBp : Option Nat := none
  holderPar : Option Nat := none
  /-- 기준금액 판단 단위의 이익액(원), 기준 비율(만분율). -/
  gain : Option Nat := none
  ratioBp : Option Nat := none
  /-- 거래 전·후 1주당 평가가액의 부호. -/
  before : Option Sign := none
  after : Option Sign := none
  /-- 다투어진 과세 부분이 음수 가액이 0원에 이르기까지의 증가분인가. -/
  negPartTaxed : Option Bool := none
  method : Option Method := none
  preBasis : Option Basis := none
  issuerListed : Option Bool := none
  publicOffering : Option Bool := none
  deemed : Option Deemed := none
  corp : Option Corp := none
  lossTwoYears : Option Bool := none
  carryover : Option Bool := none
  currentLoss : Option Bool := none
  /-- 지배주주와 친족의 주식보유비율(만분율). -/
  controlBp : Option Nat := none
  /-- 상장 이익: 주식 증여·취득일, 상장일(합병 상장 이익은 합병등기일). -/
  acquire : Option Nat := none
  listing : Option Nat := none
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

def given (x : Option Bool) : Option Bool := some (x.getD true)

def nonPos : Option Sign → Bool
  | some .neg => true
  | some .zero => true
  | _ => false

/-! ## 1. 규정이 있던 시기 -/

/-- 그 유형의 과세 규정이 처음 시행된 날(증여일 기준).
- 합병·증자(실권주 저가 재배정·미배정)·감자(저가)·전환사채·특정법인: 1997. 1. 1.(법률 제5193호 전부개정)
- 증자의 고가 발행·직접배정: 1997. 11. 10.(구 시행령 제31조의2 신설, 대통령령 제15509호. 2001. 1. 1. 법 제39조로 옮김)
- 증자 유사 이익(제39조①3호): 2001. 1. 1.(법률 제6301호) ~ 2015. 12. 31.(법률 제13557호로 삭제, `expired`)
- 상장 이익: 2000. 1. 1.(법률 제6048호), 합병 상장 이익: 2003. 1. 1.(법률 제6780호)
- 현물출자, 감자 고가 소각, 재산사용·용역, 그 밖의 자본 증감·조직변경, 재산가치 증가: 2004. 1. 1.(법률 제7010호)
- 특수관계법인 거래(제45조의3): 2012. 1. 1.(법률 제11130호) -/
def intro (k : Kind) (s : Option Sub) : Nat :=
  match k, s with
  | .capIncrease, some .lowDirect => 19971110
  | .capIncrease, some .highReallot => 19971110
  | .capIncrease, some .highNoReallot => 19971110
  | .capIncrease, some .highDirect => 19971110
  | .capIncrease, some .similar => 20010101
  | .capReduction, some .high => 20040101
  | .listing, _ => 20000101
  | .mergerListing, _ => 20030101
  | .inKind, _ => 20040101
  | .useService, _ => 20040101
  | .reorg, _ => 20040101
  | .valueRise, _ => 20040101
  | .relatedSales, _ => 20120101
  | _, _ => 19970101

/-- 폐지된 유형: 증자 유사 이익(제39조①3호)은 2016. 1. 1.부터 없다. -/
def expired (f : Facts) : Bool :=
  match f.kind, f.sub with
  | .capIncrease, some .similar => decide (f.date ≥ 20160101)
  | _, _ => false

def inForce (f : Facts) : Option Bool :=
  if f.kind = .transfer35 then some true
  else if f.date < intro f.kind f.sub then none
  else some (!expired f)

/-! ## 2. 적용 조문과 거래 형식 -/

/-- 주식의 포괄적 교환으로 완전자회사 주주가 얻은 이익에는 제35조(고가양도)·제39조(신주 저가발행)가 아니라
2004~2015년 제42조①3호(2016년부터 제42조의2)를 적용해야 한다: 2011두23047, 2012두6797.
`literal`은 제39조·제35조 문언(신주를 저가로 배정받음, 시가보다 높은 가액으로 양도)에 들어맞으면 그대로 과세한다. -/
def formOk (calibrated : Bool) (f : Facts) : Option Bool :=
  if calibrated && f.shareExchange == some true && (f.kind == .capIncrease || f.kind == .transfer35)
  then some false else some true

/-! ## 3. 당사자 요건 -/

/-- 특수관계가 과세요건인가.
- 증자: 저가 실권주 재배정(①1가)은 불요. 직접배정·초과배정(①1다)은 2000년까지 지배주주등과의 관계 필요(구 시행령 제31조의2①3호),
  2001년부터 불요. 나머지(미배정, 고가, 유사)는 필요.
- 현물출자 저가 인수(제39조의3①1호)는 불요.
- 재산사용·용역, 그 밖의 자본 증감·조직변경(2004년~)은 특수관계가 없으면 '거래 관행상 정당한 사유'가 없어야 한다(`relationOk`).
- 제35조는 이 모형 밖이므로 묻지 않는다. -/
def relationRequired (f : Facts) : Bool :=
  match f.kind, f.sub with
  | .capIncrease, some .lowReallot => false
  | .capIncrease, some .lowDirect => decide (f.date < 20010101)
  | .inKind, some .low => false
  | .transfer35, _ => false
  | _, _ => true

def relationOk (f : Facts) : Option Bool :=
  if f.kind = .useService ∨ f.kind = .reorg then
    (if f.relation = some false then some (!(f.justCause.getD false)) else some true)
  else if relationRequired f then given f.relation
  else some true

/-- 대주주(합병·감자, 2000년까지 증자 실권주 미배정): 특수관계인 지분을 합쳐 1% 이상이거나 액면가액 3억원 이상
(시행령 제28조②, 1997년부터 같다). 둘 다 판결에 없으면 다툼 없는 것으로 본다. -/
def majorOk (f : Facts) : Option Bool :=
  let need := f.kind = .merger ∨ f.kind = .capReduction
    ∨ (f.kind = .capIncrease ∧ f.sub = some .lowNoReallot ∧ f.date < 20010101)
  if need then
    match f.holderBp, f.holderPar with
    | none, none => some true
    | bp, par => some ((bp.getD 0 ≥ 100) || (par.getD 0 ≥ 300000000))
  else some true

/-- 특정법인의 범위(구 제41조, 2016년부터 제45조의5).
- ~2002. 12. 31.: 증여일이 속하는 사업연도 전 2년 내 사업연도부터 계속 결손금이 있는 법인, 휴·폐업 법인
  (구 시행령 제31조①, 2000년부터 법률 제6048호 "2년 이상 계속하여 결손금")
- 2003. 1. 1.~: 결손금이 있는 법인(법률 제6780호). 이월결손금이든 증여일이 속하는 사업연도의 결손금이든 된다
  (시행령 제31조①1호 후문. 2008두6813이 같은 해석을 확인). 둘 다 없다고 인정되면 해당하지 않는다.
- 2014. 1. 1.~: 지배주주와 친족의 주식보유비율 50% 이상인 흑자 영리법인 추가(법률 제12168호)
- 2020. 1. 1.~: 유형을 묻지 않고 지배주주등 주식보유비율 30% 이상(법률 제16846호) -/
def corpOk (f : Facts) : Option Bool :=
  if f.kind ≠ .specificCorp then some true
  else if f.date ≥ 20200101 then some ((f.controlBp.getD 3000) ≥ 3000)
  else match f.corp with
    | none => some true
    | some .dormant => some true
    | some .notSpecific => some false
    | some .controlled => some (decide (f.date ≥ 20140101) && ((f.controlBp.getD 5000) ≥ 5000))
    | some .loss =>
      if f.date < 20030101 then given f.lossTwoYears
      else match f.carryover, f.currentLoss with
        | some false, some false => some false
        | _, _ => some true

/-! ## 4. 모집방법 배정 제외 (제39조①1호 가목 괄호) -/

/-- 증자 저가 발행분의 '배정'에서 유가증권 모집방법 배정은 빠진다. 실권주 재배정(①1가)은 1997년부터,
직접배정(①1다)은 2001년부터("이하 이 항에서 같다", 법률 제6301호). 2001년부터는 주권상장·협회등록법인만.
`calibrated`: 간주모집(구 증권거래법 시행령 제2조의4④)도 '유가증권의 모집방법'에 포함된다(2011두198, 2012두25712).
간주모집 해당 여부가 확정되지 않았으면 판단 유보. 2016. 2. 5.부터는 시행령 제29조③(대통령령 제26960호)이
간주모집을 제외 대상에서 빼므로 그 전 증여분에만 적용한다.
`literal`: 괄호를 50인 이상 청약 권유(일반 모집)로만 읽는다. -/
def offeringOk (calibrated : Bool) (f : Facts) : Option Bool :=
  let applies := f.kind = .capIncrease ∧
    (f.sub = some .lowReallot ∨ (f.sub = some .lowDirect ∧ f.date ≥ 20010101))
  let issuerOk := decide (f.date < 20010101) || f.issuerListed != some false
  if applies ∧ issuerOk then
    if f.publicOffering = some true then some false
    else if calibrated && decide (f.date < 20160205) then
      match f.deemed with
      | some .yes => some false
      | some .unresolved => none
      | _ => some true
    else some true
  else some true

/-! ## 5. 이익의 존재와 산정방법 -/

/-- 거래 전후 1주당 가액이 모두 영 이하이면 이익이 없다는 규정이 문언에 있는가.
증자: 2003. 1. 1.(시행령 제29조③ 단서, 대통령령 제17828호), 현물출자: 2004. 1. 1.(시행령 제29조의3② 단서). -/
def zeroRuleInText (f : Facts) : Bool :=
  (f.kind == .capIncrease && decide (f.date ≥ 20030101)) || f.kind == .inKind

/-- 주식가액 비교로 주주의 이익을 따지는 유형인가(`calibrated`): 증자·현물출자, 그리고 2009년까지의 특정법인.
특정법인은 2010. 1. 1. 법률 제9916호가 "대통령령으로 정하는 이익"으로 바꾸었고 보정용 판례는 그 전 법률만 다루었다. -/
def comparesShareValue (f : Facts) : Bool :=
  f.kind == .capIncrease || f.kind == .inKind || (f.kind == .specificCorp && decide (f.date < 20100101))

/-- 이익 요건.
공통(`literal`·`calibrated`): 다른 조문의 산식을 유추한 산정은 허용되지 않는다(제42조①2호는 "시가와 대가의 차액". 2011두18458).
`literal`: 전후 모두 영 이하이면 이익 없음은 문언에 있는 때에만(`zeroRuleInText`). 그 밖에는 거래가액이 있으면 이익이 있다고 본다.
  특정법인은 구 시행령 제31조⑤(⑥) "이익 상당액으로 인하여 증가된 1주당 가액 × 주식수"를 거래가액 ÷ 주식수로 읽고,
  2004. 1. 1.부터는 "이익 × 지분율"(대통령령 제18177호, 부칙 제6조로 그 뒤 결정·경정분에도 적용)을 그대로 적용한다.
  '증자 전 1주당 평가가액'은 시행령 제49조①1호(전후 3월 매매가액은 시가)에 따라 증자 후 매매가액으로 평가해도 된다고 읽는다.
`calibrated`:
- 거래 전후 1주당 가액이 모두 부수(영 이하)이면 증가분이 없다: 2003두4249, 2006두19693(특정법인), 2003두11872(고가 증자).
- 거래 전 가액이 부수이면 0원으로 보고, 0원에 이르기까지의 증가분(부수 절대치 감소)은 이익이 아니다:
  2004두4727, 2004두4734, 2003두11872.
- 특정법인: 법인이 얻은 이익을 주식수로 나누거나 지분율을 곱해 그대로 주주의 이익으로 본 산정은 허용되지 않는다.
  2003년까지는 전후 주식가액 비교가 필요하고(2003두4249), 2003. 12. 30. 개정 시행령 제31조⑥은 무효이며
  이를 소급하게 한 부칙 제6조도 효력이 없다(2006두19693 전원합의체, 2008두747). 2010년 전 증여분에 한한다.
- '증자 전의 1주당 평가가액'을 증자 후의 매매가액 등으로 평가한 산정은 허용되지 않는다: 2007두5110.
  (주금납입일 전날 기준 평가는 정당: 2007두7949.) -/
def gainOk (calibrated : Bool) (f : Facts) : Option Bool :=
  if f.method = some .otherProvision then some false
  else if calibrated then
    if comparesShareValue f && nonPos f.before && nonPos f.after then some false
    else if comparesShareValue f && f.before = some .neg && f.negPartTaxed = some true then some false
    else if f.kind = .specificCorp ∧ f.date < 20100101 ∧ f.method = some .transactionShare then some false
    else if f.kind = .capIncrease ∧ f.preBasis = some .afterEvent then some false
    else some true
  else
    if zeroRuleInText f && nonPos f.before && nonPos f.after then some false
    else some true

/-! ## 6. 기준금액·비율 -/

/-- 금액 기준(원)과 비율 기준 적용 여부. `none`이면 기준이 없다.
- 합병: 30% 또는 1억원(~1999), 3억원(2000. 1. 1.~, 대통령령 제16660호). 2016년부터 "30% 상당액과 3억원 중 적은 금액" 이상(같은 뜻)
- 증자 실권주 미배정(저가 ①1나, 고가 ①2나)·감자: 30% 또는 1억원(~2003), 3억원(2004. 1. 1.~, 대통령령 제18177호)
- 현물출자 고가 인수: 30% 또는 3억원
- 그 밖의 자본 증감·조직변경(주식전환 외): 30% 또는 3억원(구 시행령 제31조의9②5호, 시행령 제32조의2②)
- 상장·합병 상장 이익: 30% 또는 5억원(~2003), 3억원(2004. 1. 1.~)
- 특정법인: 2004. 1. 1.부터 1억원 이상(구 시행령 제31조⑥, 시행령 제34조의4⑤→제34조의5⑤). 비율 기준 없음
- 재산사용·용역: 무상은 2016년부터 1천만원 이상(시행령 제32조②1호), 저가·고가는 시가의 30% 이상
- 증자의 나머지 유형(실권주 재배정, 직접배정), 현물출자 저가 인수: 기준 없음 -/
def amountThreshold (f : Facts) : Option Nat :=
  match f.kind, f.sub with
  | .merger, _ => some (if f.date < 20000101 then 100000000 else 300000000)
  | .capIncrease, some .lowNoReallot => some (if f.date < 20040101 then 100000000 else 300000000)
  | .capIncrease, some .highNoReallot => some (if f.date < 20040101 then 100000000 else 300000000)
  | .capReduction, _ => some (if f.date < 20040101 then 100000000 else 300000000)
  | .inKind, some .high => some 300000000
  | .reorg, _ => some 300000000
  | .listing, _ => some (if f.date < 20040101 then 500000000 else 300000000)
  | .mergerListing, _ => some (if f.date < 20040101 then 500000000 else 300000000)
  | .specificCorp, _ => if f.date < 20040101 then none else some 100000000
  | .useService, some .free => if f.date < 20160101 then none else some 10000000
  | _, _ => none

def ratioApplies (f : Facts) : Bool :=
  match f.kind, f.sub with
  | .specificCorp, _ => false
  | .useService, some .free => false
  | .useService, _ => true
  | _, _ => (amountThreshold f).isSome

/-- 판결에 적힌 기준(금액, 비율) 가운데 하나라도 충족하면 된다. 아무것도 적혀 있지 않으면 다툼 없는 것으로 본다. -/
def thresholdOk (f : Facts) : Option Bool :=
  let a : Option Bool := match amountThreshold f, f.gain with
    | some t, some g => some (decide (g ≥ t))
    | _, _ => none
  let r : Option Bool := if ratioApplies f then f.ratioBp.map (fun x => decide (x ≥ 3000)) else none
  match a, r with
  | none, none => some true
  | _, _ => some (a.getD false || r.getD false)

/-! ## 7. 기간 (상장·합병 상장 이익) -/

/-- 주식 증여·취득일부터 상장(합병등기)까지의 기간. 상장 이익: 2002년까지 취득분 3년, 2003. 1. 1. 이후 취득분 5년
(법률 제6780호 부칙 제6조). 합병 상장 이익: 2003년 취득분 3년, 2004. 1. 1. 이후 취득분 5년(법률 제7010호 부칙 제7조).
YYYYMMDD에 n만을 더하면 n년 뒤 같은 날이다. 부정한 방법의 경우 기간 요건이 없어지는 특례(제41조의3⑨)는 모형 밖. -/
def periodOk (f : Facts) : Option Bool :=
  match f.kind, f.acquire, f.listing with
  | .listing, some a, some l => some (decide (l ≤ a + (if a < 20030101 then 30000 else 50000)))
  | .mergerListing, some a, some l => some (decide (l ≤ a + (if a < 20040101 then 30000 else 50000)))
  | _, _, _ => some true

/-! ## 8. 결론 -/

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  if f.date < 19970101 then .undetermined
  else toVerdict (andAll [given f.txExists, inForce f, formOk calibrated f, relationOk f, majorOk f, corpOk f,
    offeringOk calibrated f, gainOk calibrated f, thresholdOk f, periodOk f])

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.Gift.CapitalDeal

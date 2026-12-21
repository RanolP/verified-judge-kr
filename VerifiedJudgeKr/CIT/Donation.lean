import VerifiedJudgeKr.Basic

/-!
# 접대비(기업업무추진비)·기부금 손금 한도 (법인세법 제24조·제25조, 시행령 제35조; 구 법인세법 제18조·제18조의2)

조문 원문은 `data/statutes/법인세법/법률/제24조/`, `제25조/`, `제18조/`, `제18조의2/`, `시행령/제35조/`, `제40조/`,
버전표는 `docs/cit25/versions.md`(같은 번호가 다른 내용이던 시기, 무시할 파일 포함).

질문: 과세관청이 어떤 지출을 접대비(기업업무추진비) 또는 기부금으로 보아(또는 납세자가 주장한 기부금이 아니라고 보아)
손금불산입한 처분이 적법한가. `lawful`은 그 성격 규정과 한도 적용이 옳다, `unlawful`은 그르다.

입력은 둘로 나눈다.
- 처분의 내용 `claim`: 과세관청이 그 지출을 무엇으로 보아 과세했는가.
- 거래 사실: 무상성, 상대방, 목적, 판매·수익과의 관계, 수증자, 거래가액과 시가 등.

수치로 옮긴 요건:
- 의제기부금의 정상가액 = 시가 ± 30%(구 시행령 제40조 제1항 제2호, 1999년부터 시행령 제35조).
- 접대비 한도(1999. 1. 1. 이후 개시 사업연도, 법률 제5581호 제25조 제1항 → 현행 제25조 제4항):
  기본금액 1,200만 원(중소기업 1,800만 → 2019년 개시분 2,400만 → 2020년 개시분 3,600만) × 월수/12
  + 수입금액 × 적용률(100억 이하 0.2%, 100억~500억 0.1%, 500억 초과 0.03%; 2020년 개시분부터 0.3%, 0.2%, 0.03%).
  특수관계인 거래 수입금액분은 그 20%(2013년 개시분부터 10%).
- 기부금 한도(1999. 1. 1. 이후 개시 사업연도): 법정(특례)기부금 = 기준금액 × 100%(2006년 개시분부터 50%),
  지정(일반)기부금 = 기준금액 × 5%(2011. 1. 1. 이후 지출분부터 10%).
1998년까지 개시한 사업연도의 한도(자본금·자기자본 기준 포함)는 계산하지 않고, 한도초과액은 다툼이 없는 것으로 본다.

판결이 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
-/

namespace VJK.CIT.Donation

/-- 처분의 내용: 과세관청이 그 지출을 무엇으로 보았는가. -/
inductive Claim
  | entertainment  -- 접대비(기업업무추진비)로 보아 한도초과액 손금불산입
  | nonDeductible  -- 손금산입이 허용되지 않는 기부금(비지정기부금, 저가양도·고가매입 의제기부금)으로 보아 전액 손금불산입
  | overLimit      -- 법정(특례)·지정(일반) 기부금으로 보되 한도초과액 손금불산입
  | notDonation    -- 납세자가 법정·지정기부금으로 손금산입한 지출을 그런 기부금이 아니라고 보아 부인
  deriving Repr, DecidableEq

/-- 지출의 상대방. -/
inductive Recipient
  | businessParty  -- 거래처·그 임직원 등 사업에 관련 있는 특정인
  | publicAtLarge  -- 불특정 다수(일반 고객, 내방객 등 누구인지 특정되지 않는 사람들)
  | ownEmployee    -- 그 법인의 임직원
  | outsider       -- 사업과 관계없는 제3자(공익단체, 국가·지방자치단체 등)
  deriving Repr, DecidableEq

/-- 수증자(기부처)의 법령상 분류. 판단을 입력으로 받는다. -/
inductive Donee
  | statutory   -- 법정(특례)기부금 대상: 국가·지방자치단체, 국방헌금, 이재민 구호 등
  | designated  -- 지정(일반)기부금 대상: 시행령이 정한 공익단체 등
  | other       -- 어느 것도 아님
  deriving Repr, DecidableEq

/-- 지출의 형식. -/
inductive Mode
  | gift          -- 무상 지출(금품 제공, 타인 채무의 변제 등)
  | lowSale       -- 자산을 낮은 가액으로 양도
  | highPurchase  -- 자산을 높은 가액으로 매입
  deriving Repr, DecidableEq

/-- 판결이 가리지 않고 심리가 더 필요하다고 한 요건을 표시할 수 있는 세 값. -/
inductive Tri | yes | no | unresolved
  deriving Repr, DecidableEq

structure Facts where
  /-- 지출일(거래일, YYYYMMDD), 없으면 선고일. -/
  date : Nat
  /-- 그 지출이 속한 사업연도 개시일. -/
  fyStart : Option Nat := none
  claim : Option Claim := none
  /-- 상대방에게서 대가(반대급부)를 받지 않고 지출했는가. 계약상 대가관계가 인정되면 `false`. -/
  gratuitous : Option Bool := none
  /-- 법인의 업무(사업)와 관련하여 지출했는가. -/
  business : Option Bool := none
  recipient : Option Recipient := none
  /-- 지출 목적이 접대 등으로 사업관계자와 친목을 두텁게 하여 거래관계의 원활한 진행을 도모하는 데 있다고 인정되었는가. -/
  goodwill : Option Bool := none
  /-- 상품·제품의 판매에 직접 관련하여 정상적으로 드는 비용(판매장려금, 판매 사은품 등)으로 인정되었는가. -/
  salesDirect : Option Bool := none
  /-- 업무 수행에 통상 드는 비용(실비 수준의 회의비·취재비·야근 식대 등)으로 인정되었는가. -/
  ordinary : Option Tri := none
  /-- 기부금: 법인의 사업과 직접 관계가 있는 지출인가(사업 승인조건의 이행 등). -/
  bizDirect : Option Bool := none
  /-- 상대방이 법인의 특수관계자(특수관계인)인가. -/
  related : Option Bool := none
  donee : Option Donee := none
  mode : Option Mode := none
  /-- 거래가액과 시가(같은 단위, 원). `normal`은 판결이 정상가액(하한 또는 상한)을 직접 적은 경우. -/
  price : Option Nat := none
  fmv : Option Nat := none
  normal : Option Nat := none
  /-- 수치 없이 판결이 거래가액이 정상가액 범위 밖이라고(안이라고) 인정한 경우. -/
  outside : Option Bool := none
  /-- 낮은(높은) 가액으로 거래한 데 정당한 사유가 인정되었는가. -/
  justified : Option Bool := none
  /-- 접대비 한도 계산: 접대비 지출액, 수입금액(특수관계인 거래분 제외), 특수관계인 거래 수입금액, 중소기업, 사업연도 월수. -/
  spent : Option Nat := none
  revenue : Option Nat := none
  relatedRevenue : Option Nat := none
  sme : Option Bool := none
  months : Option Nat := none
  /-- 기부금 한도 계산: 기부금 지출액, 기준금액(기준소득금액 − 이월결손금, 지정기부금이면 법정기부금 손금산입액도 뺀 금액). -/
  donated : Option Nat := none
  incomeBase : Option Nat := none
  /-- 처분이 손금불산입한 금액. -/
  disallowed : Option Nat := none
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

def toVerdict : Option Bool → Verdict
  | some true => .lawful
  | some false => .unlawful
  | none => .undetermined

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def not2 : Option Bool → Option Bool
  | some b => some (!b)
  | none => none

/-- 버전 기준일: 사업연도 개시일, 없으면 지출일. -/
def fy (f : Facts) : Nat := f.fyStart.getD f.date

/-! ## 접대비(기업업무추진비) 해당 여부 -/

/-- 문언.
2018년까지 개시한 사업연도(구 제18조의2 제3항, 법률 제5581호 제25조 제4항·제5항): "접대비 및 교제비·사례금 기타 명목 여하에
불구하고 이에 유사한 성질의 비용으로서 법인이 업무와 관련하여 지출한 금액" → 업무 관련 ∧ 무상 제공(임직원에 대한 것은 제외).
2019년 이후 개시 사업연도(법률 제16008호 제25조 제1항): "…유사한 목적으로 지출한 비용으로서 내국법인이 직접 또는 간접적으로
업무와 관련이 있는 자와 업무를 원활하게 진행하기 위하여 지출한 금액" → 업무 관련 ∧ 상대방이 업무 관련자 ∧ 그 목적. -/
def entertainmentLit (f : Facts) : Option Bool :=
  if f.business == some false then some false
  else if f.recipient == some .ownEmployee then some false
  else if fy f < 20190101 then some (f.gratuitous != some false)
  else some (f.recipient != some .publicAtLarge && f.recipient != some .outsider && f.goodwill != some false)

/-- 보정용 판례가 선언한 법리.
- 상대방이 사업 관련자이고 목적이 친목을 두텁게 하여 거래관계의 원활한 진행을 도모하는 데 있어야 접대비이고,
  그렇지 않으면 섣불리 접대비로 단정할 수 없다(2003두6559, 2007두26650, 2008두7779, 2007두18000).
- 상대방이 불특정 다수이고 목적이 구매의욕 자극·이미지 개선이면 광고선전비(2000두2990, 2007두18000).
- 판매에 직접 관련하여 정상적으로 드는 비용이면 판매부대비용(2003두6559, 2005두8924, 2007두10389, 2007두12422, 2008두12320).
- 계약상 대가관계가 있어 수익과 직접 관련된 비용은 접대비가 아니다(2010두14329).
- 업무 수행에 통상 드는 비용은 접대비가 아니고, 통상 비용인지 개별적으로 따져 보지 않은 채 접대비로 단정할 수 없다
  (2007두26650, 2007두18000): 그 판단이 남아 있으면 판단 유보.
- 임직원에게 지급한 것은 복리후생비 문제이지 접대비가 아니다(2007두18000). -/
def entertainmentCal (f : Facts) : Option Bool :=
  if f.business == some false then some false
  else if f.recipient == some .ownEmployee || f.recipient == some .publicAtLarge || f.recipient == some .outsider then some false
  else if f.gratuitous == some false then some false
  else if f.salesDirect == some true then some false
  else if f.ordinary == some .yes then some false
  else if f.goodwill == some false then some false
  else if f.ordinary == some .unresolved then none
  else some true

/-- 수입금액별 한도(원). `hi`는 2020년 이후 개시 사업연도의 적용률. -/
def tier (hi : Bool) (rev : Nat) : Nat :=
  let e8 := 100000000
  if hi then
    if rev ≤ 100 * e8 then rev * 30 / 10000
    else if rev ≤ 500 * e8 then 30000000 + (rev - 100 * e8) * 20 / 10000
    else 110000000 + (rev - 500 * e8) * 3 / 10000
  else
    if rev ≤ 100 * e8 then rev * 20 / 10000
    else if rev ≤ 500 * e8 then 20000000 + (rev - 100 * e8) * 10 / 10000
    else 60000000 + (rev - 500 * e8) * 3 / 10000

/-- 접대비 한도액. 1999. 1. 1. 전에 개시한 사업연도이거나 수입금액을 모르면 `none`. -/
def entLimit (f : Facts) : Option Nat :=
  if fy f < 19990101 then none
  else match f.revenue with
  | none => none
  | some rev =>
    let smeBase := if fy f < 20190101 then 18000000 else if fy f < 20200101 then 24000000 else 36000000
    let base := (if f.sme == some true then smeBase else 12000000) * (f.months.getD 12) / 12
    let hi := decide (fy f ≥ 20200101)
    let rel := f.relatedRevenue.getD 0
    let relPct := if fy f < 20130101 then 20 else 10
    some (base + tier hi rev + (tier hi (rev + rel) - tier hi rev) * relPct / 100)

/-- 손금불산입액이 한도초과액 이내인가. 계산할 수 없으면 다툼이 없는 것으로 본다. -/
def withinExcess (spent limit disallowed : Option Nat) : Bool :=
  match spent, limit, disallowed with
  | some s, some l, some d => decide (d ≤ s - l)
  | _, _, _ => true

/-! ## 기부금 해당 여부와 분류 -/

/-- 정상가액 범위 밖인가(시가 ± 30%). 낮은 가액 양도: 가액 < 시가 × 70%, 높은 가액 매입: 가액 > 시가 × 130%. -/
def outsideNormal (f : Facts) : Option Bool :=
  match f.mode, f.price, f.fmv, f.normal with
  | some .lowSale, some p, some v, _ => some (decide (p * 10 < v * 7))
  | some .highPurchase, some p, some v, _ => some (decide (p * 10 > v * 13))
  | some .lowSale, some p, none, some n => some (decide (p < n))
  | some .highPurchase, some p, none, some n => some (decide (p > n))
  | _, _, _, _ => f.outside

/-- 기부금인가(제24조 제1항, 시행령 제35조; 구 시행령 제40조 제1항).
무상 지출: 특수관계 없는 자에게 사업과 직접 관계없이 무상으로 지출.
의제: 특수관계 없는 자와 정당한 사유 없이 정상가액 범위 밖의 가액으로 거래. -/
def isDonation (f : Facts) : Option Bool :=
  if f.related == some true then some false
  else match f.mode with
  | some .lowSale | some .highPurchase =>
    if f.justified == some true then some false
    else some ((outsideNormal f).getD true)
  | _ => some (f.gratuitous != some false && f.bizDirect != some true)

def deductibleDonee (f : Facts) : Bool :=
  f.donee == some .statutory || f.donee == some .designated

/-- 기부금 한도액. 1999. 1. 1. 전에 개시한 사업연도이거나 기준금액·분류를 모르면 `none`. -/
def donLimit (f : Facts) : Option Nat :=
  if fy f < 19990101 then none
  else match f.incomeBase, f.donee with
  | some b, some .statutory => some (if fy f < 20060101 then b else b * 50 / 100)
  | some b, some .designated => some (if f.date < 20110101 then b * 5 / 100 else b * 10 / 100)
  | _, _ => none

/-! ## 결론 -/

def judgeWith (ent : Facts → Option Bool) (f : Facts) : Verdict :=
  match f.claim with
  | none | some .entertainment =>
    match ent f with
    | none => .undetermined
    | some false => .unlawful
    | some true => toVerdict (some (withinExcess f.spent (entLimit f) f.disallowed))
  | some .nonDeductible =>
    toVerdict (and2 (isDonation f) (some (!deductibleDonee f)))
  | some .overLimit =>
    toVerdict (and2 (and2 (isDonation f) (some (deductibleDonee f || f.donee == none)))
      (some (withinExcess f.donated (donLimit f) f.disallowed)))
  | some .notDonation =>
    toVerdict (not2 (and2 (isDonation f) (some (deductibleDonee f || f.donee == none))))

def literal := judgeWith entertainmentLit
def calibrated := judgeWith entertainmentCal

end VJK.CIT.Donation

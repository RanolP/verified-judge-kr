import VerifiedJudgeKr.Basic

/-!
# 공익법인 출연재산의 과세가액 불산입과 사후관리 (상속세 및 증여세법 제16조·제48조, 구 상속세법 제8조의2)

조문 원문은 `data/statutes/상속세및증여세법/법률/제16조/`, `제48조/`, `제67조/`, `시행령/제12조/`, `제13조/`, `제38조/`,
버전표는 `docs/gift48/versions.md`.

질문: 공익법인 등에 출연한 재산의 과세가액 불산입 배제 또는 사후관리 위반을 이유로 한 과세처분(상속세·증여세·가산세)이 적법한가.
`lawful`은 "그 근거에 관하여 과세처분이 적법하다(과세가액에 산입하거나 추징할 수 있다)", `unlawful`은 "위법하다(불산입·추징 제외)".

과세 근거(`Ground`)별로 조문 요건을 옮겼다.
- `inheritance`: 제16조 제1항(상속세 과세표준 신고기한까지 공익법인등에 출연). 신고기한은 제67조를 계산으로 옮겼다.
- `gift`: 제48조 제1항 본문(출연받은 자가 공익법인등인가).
- `stock`: 제16조 제2항·제48조 제1항 단서·제2항 제2호(의결권 있는 발행주식총수등의 5%·10%·20% 초과).
- `notUsed`: 제48조 제2항 제1호(용도 외 사용, 3년 내 미사용, 부득이한 사유).
- `income`: 제48조 제2항 제3호·제5호(구 제3호, 구 제4호의2), 영 제38조 제5항(운용소득 사용기준 50%·70%·80%).
- `sale`: 제48조 제2항 제4호·제5호, 영 제38조 제4항·제7항(매각대금 1년 30%, 2년 60%, 3년 90%; 2000. 1. 1. 전 개시 사업연도 80%).
- `selfDealing`: 제48조 제3항(출연자 등에게 사용·수익하게 함).
- `director`: 제48조 제8항(출연자·특수관계인 이사가 이사 수의 5분의 1 초과, 임직원 취임).

`calibrated`가 `literal`과 다른 곳은 세 군데이고 각각 보정용 판례를 적었다. `stock`, `sale`, `selfDealing`, `director`, `gift`는
보정용 판례가 없어 `calibrated = literal`(문언)이다.

1997. 1. 1. 전(구 상속세법 제8조의2)은 법령 원문이 저장소에 없다. `inheritance`만 2000두4156이 인용한 구법 문언으로 옮겼고,
나머지 근거는 구법 적용분에서 기간·비율 계산을 하지 않는다.
-/

namespace VJK.Gift.PublicInterest

/-- 과세관청이 든 과세 근거. -/
inductive Ground
  | inheritance  -- 상속세: 출연재산을 상속세 과세가액에 산입 (§16①)
  | gift         -- 증여세: 출연받은 자가 공익법인등이 아니라는 이유로 과세 (§48① 본문)
  | stock        -- 주식 보유비율 초과분 산입·과세 (§16②, §48① 단서, §48②2호)
  | notUsed      -- 용도 외 사용 또는 3년 내 미사용 (§48②1호)
  | income       -- 운용소득 사용 (§48②3호·5호)
  | sale         -- 매각대금 사용 (§48②4호·5호)
  | selfDealing  -- 출연자 등에게 사용·수익하게 함 (§48③)
  | director     -- 출연자·특수관계인의 이사·임직원 취임 (§48⑧)
  deriving Repr, DecidableEq

structure Facts where
  ground : Ground
  /-- 기준일(YYYYMMDD). 근거별 정의는 `docs/gift48/extract_prompt.md`의 `event_date`. 없으면 선고일. -/
  date : Nat
  /-- 출연받은 자가 공익법인등(구법: 공익사업)에 해당. 판단을 입력으로 받는다. -/
  publicEntity : Option Bool := none
  -- 상속세 (inheritance)
  deathDate : Option Nat := none
  /-- 출연의 약정·의사표시일(현실 이행 전). -/
  pledgeDate : Option Nat := none
  /-- 출연의 현실적 이행일(소유권 이전, 금전 지급). -/
  performDate : Option Nat := none
  /-- 출연이 현실적으로 이행되었는가. -/
  performed : Option Bool := none
  /-- 피상속인이 생전에 한 출연(또는 생전 출연 약정의 이행)인가. -/
  decedentPledge : Option Bool := none
  /-- 피상속인 또는 상속인이 외국에 주소를 둠(신고기한 9개월). -/
  abroad : Option Bool := none
  /-- 법령상·행정상 사유로 출연(소유권 이전, 공익법인 설립허가)이 지연. -/
  delayLegal : Option Bool := none
  delayEnd : Option Nat := none
  /-- 판결이 신고기한 안의 출연이라고 인정했는가(날짜가 없을 때만 쓴다). -/
  inDeadline : Option Bool := none
  /-- 출연재산·그 이익이 상속인이나 그 특수관계인에게 귀속. -/
  reverted : Option Bool := none
  -- 주식 (stock)
  /-- 출연·취득 주식과 합산 대상 주식의 합계 주식 수. -/
  sharesSum : Option Nat := none
  /-- 의결권 있는 발행주식총수. -/
  sharesTotal : Option Nat := none
  /-- 주식 수가 없을 때 합산 보유비율(만분율). -/
  stakeBp : Option Nat := none
  /-- 성실공익법인등(2021년 이후: 제48조 제11항 요건 충족). 판단을 입력으로 받는다. -/
  faithful : Option Bool := none
  /-- 상호출자제한기업집단과 특수관계. -/
  conglomerate : Option Bool := none
  /-- 의결권을 행사하지 않고 자선·장학·사회복지를 목적으로 함. -/
  noVoteCharity : Option Bool := none
  /-- 그 내국법인이 출연자와 특수관계에 있는가. 판단을 입력으로 받는다. -/
  issuerRelated : Option Bool := none
  /-- 주무부장관(주무관청)이 목적사업 수행에 필요하다고 인정. -/
  ministerApproved : Option Bool := none
  /-- 공익법인 설립·운영법 등 법령에 따른 출연. -/
  byStatute : Option Bool := none
  -- 미사용 (notUsed)
  receivedDate : Option Nat := none
  useDate : Option Nat := none
  /-- 기준일까지 직접 공익목적사업 등에 사용했는가. -/
  used : Option Bool := none
  /-- 직접 공익목적사업 등 외에 사용(운용소득이면 공익목적사업 외 사용). -/
  usedOutside : Option Bool := none
  /-- 판결이 3년(법정 기간) 안에 사용했다고 인정했는가(날짜가 없을 때만 쓴다). -/
  usedInTime : Option Bool := none
  /-- 법령상·행정상 사유로 사용이 곤란했다. -/
  obstacle : Option Bool := none
  /-- 그 장애를 출연받을 때 알았거나 쉽게 알 수 있었다. -/
  obstacleKnown : Option Bool := none
  /-- 그 장애가 해소될 가능성이 충분했고 실제 해소했는데 예측 못 한 다른 사유로 사용하지 못했다. -/
  knownExcused : Option Bool := none
  /-- 주무부장관(위임받은 자)의 인정. -/
  recognized : Option Bool := none
  /-- 보고서 제출과 함께 세무서장에게 보고. -/
  reported : Option Bool := none
  obstacleEnd : Option Nat := none
  /-- 직접 공익목적사업 등에 사용할 수 없는 것으로 확정(설립허가 취소 등). -/
  impossible : Option Bool := none
  /-- 그 확정에 공익법인등에 책임을 돌릴 수 없는 특별한 사정. -/
  notAttributable : Option Bool := none
  -- 운용소득 (income). 금액은 원.
  /-- 출연재산 운용소득(출연재산으로 하는 수익사업 소득 + 출연재산을 수익의 원천에 사용해 생긴 소득). -/
  incomeContrib : Option Nat := none
  /-- 출연재산과 무관한 수익사업 소득. -/
  incomeOther : Option Nat := none
  incomeTax : Option Nat := none
  incomeUsed : Option Nat := none
  /-- 무관한 수익사업 소득까지 합한 금액 기준으로는 사용실적이 기준금액에 미달. -/
  shortTotal : Option Bool := none
  /-- 출연재산 운용소득만 기준으로 해도 사용실적이 기준금액에 미달. -/
  shortContrib : Option Bool := none
  -- 매각대금 (sale). 기준일은 매각일이 속하는 사업연도 종료일.
  proceeds : Option Nat := none
  used1 : Option Nat := none
  used2 : Option Nat := none
  used3 : Option Nat := none
  -- 자기내부거래 (selfDealing)
  /-- 사용·수익자가 출연자, 그 친족, 출연자가 출연한 다른 공익법인등, 그 특수관계인. -/
  relatedUser : Option Bool := none
  /-- 정상적인 대가를 주고받는 등 영 제39조의 제외 사유. -/
  fairPrice : Option Bool := none
  -- 이사 (director)
  relatedDirectors : Option Nat := none
  directors : Option Nat := none
  relatedEmployee : Option Bool := none
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

/-- 과세 요건이 충족되면 처분 적법. -/
def taxable : Option Bool → Verdict
  | some true => .lawful
  | some false => .unlawful
  | none => .undetermined

/-! ## 날짜 계산 -/

def isLeap (y : Nat) : Bool := (y % 4 == 0 && y % 100 != 0) || y % 400 == 0

def monthLen (y m : Nat) : Nat :=
  if m == 2 then (if isLeap y then 29 else 28)
  else if m == 4 || m == 6 || m == 9 || m == 11 then 30 else 31

/-- `d`부터 `n`개월 뒤의 응당일(그 달에 그 날이 없으면 말일). -/
def addMonths (d n : Nat) : Nat :=
  let t := (d / 10000) * 12 + (d / 100 % 100 - 1) + n
  let y := t / 12
  let m := t % 12 + 1
  y * 10000 + m * 100 + min (d % 100) (monthLen y m)

def addYears (d n : Nat) : Nat := addMonths d (12 * n)

/-- `d`가 속하는 달의 말일부터 `n`개월 뒤(그 달의 말일). -/
def monthEndPlus (d n : Nat) : Nat :=
  let x := addMonths (d / 100 * 100 + 1) n
  x / 100 * 100 + monthLen (x / 10000) (x / 100 % 100)

/-- 상속세 과세표준 신고기한(제67조). 2009. 1. 1. 전 상속개시: 상속개시일부터 6월. 그 뒤: 상속개시일이 속하는 달의 말일부터 6개월.
외국에 주소를 둔 경우 9개월(제4항). -/
def filingDeadline (death : Nat) (abroad : Bool) : Nat :=
  let n := if abroad then 9 else 6
  if death < 20090101 then addMonths death n else monthEndPlus death n

/-- 부득이한 사유가 끝난 뒤의 출연기한(제16조 제1항 괄호). 2009. 1. 1. 전: 사유 종료일부터 6월. 그 뒤: 그 달 말일부터 6개월. -/
def delayDeadline (e : Nat) : Nat :=
  if e < 20090101 then addMonths e 6 else monthEndPlus e 6

/-! ## 상속세 과세가액 불산입 (제16조 제1항) -/

/-- 출연 시점. `literal`은 약정일과 이행일 가운데 빠른 날(문언 "출연"은 약정과 이행을 가르지 않는다).
`calibrated`는 현실적 이행일만 본다: "출연은 출연 계약 등에 그치는 것이 아니라 현실적인 출연의 이행까지 이루어진 것" (2000두4156). -/
def contribDate (cal : Bool) (f : Facts) : Option Nat :=
  if cal then f.performDate
  else match f.performDate, f.pledgeDate with
    | some p, some q => some (min p q)
    | some p, none => some p
    | none, q => q

def inheritance (cal : Bool) (f : Facts) : Verdict :=
  if f.publicEntity == some false then .lawful
  -- 상속인·특수관계인에게 귀속 (구 제16조 제3항, 현행 제4항 제1호)
  else if f.reverted == some true then .lawful
  -- 현실적 이행이 없으면 출연이 아니다 (2000두4156)
  else if cal && f.performed == some false then .lawful
  else
    let death := f.deathDate.getD f.date
    if death < 19970101 then
      -- 구 상속세법 제8조의2 제1항 제1호: 피상속인의 출연에는 기한이 없다. 제6항·영 제3조의2 제13항: 상속인의 출연은 신고기한 내.
      if f.decedentPledge == some true then
        if !cal then .unlawful
        -- 피상속인의 생전 출연 약정을 상속인이 이행하면 제1항의 출연 (2000두4156)
        else if f.performed == some true || f.performDate.isSome then .unlawful
        else .undetermined
      else match f.inDeadline with
        | some b => if b then .unlawful else .lawful
        | none => match contribDate cal f with
          -- 구법 신고기한은 "상속개시를 안 날부터 6월"이라 상속개시일부터 6월 안이면 기한 내가 확실하다.
          | some c => if c ≤ addMonths death 6 then .unlawful else .undetermined
          | none => .undetermined
    else
      match contribDate cal f with
      | none => taxable (f.inDeadline.map (!·))
      | some c =>
        if c ≤ filingDeadline death (f.abroad == some true) then .unlawful
        else if f.delayLegal == some true then
          match f.delayEnd with
          | some e => if c ≤ delayDeadline e then .unlawful else .lawful
          | none => .undetermined
        else .lawful

/-! ## 주식 보유비율 (제16조 제2항, 제48조 제1항 단서·제2항 제2호) -/

/-- 출연·취득일과 공익법인등의 성격에 따른 한도(%). -/
def stockLimit (d : Nat) (faithful cong noVote : Bool) : Nat :=
  if d < 20080101 then 5
  else if d < 20170701 then (if faithful then 10 else 5)
  else if d < 20180101 then (if faithful && !cong then 10 else 5)
  else if d < 20210101 then (if faithful && !cong then (if noVote then 20 else 10) else 5)
  else if cong || !faithful then 5
  else if noVote then 20 else 10

def exceeds (f : Facts) (limit : Nat) : Option Bool :=
  match f.sharesSum, f.sharesTotal with
  | some s, some n => some (decide (s * 100 > n * limit))
  | _, _ => f.stakeBp.map fun b => decide (b > limit * 100)

/-- 판결이 적지 않은 성격은 두 경우를 모두 따져 결론이 같을 때만 판정한다. -/
def opts : Option Bool → List Bool
  | some b => [b]
  | none => [true, false]

def stock (f : Facts) : Verdict :=
  -- 구 상속세법 적용분은 원문이 없어 판정하지 않는다.
  if f.date < 19970101 then .undetermined
  -- 2001. 1. 1.~: 상호출자제한(대규모)기업집단과 특수관계 없는 공익법인등이 출연자와 특수관계 없는 내국법인 주식을 주무부장관 인정 아래 출연받음
  else if f.date ≥ 20010101 && f.issuerRelated == some false && f.conglomerate == some false
      && f.ministerApproved == some true then .unlawful
  -- 2017. 1. 1.~: 법령에 따른 출연 (제16조 제3항 제3호)
  else if f.date ≥ 20170101 && f.byStatute == some true then .unlawful
  else
    let rs := (opts f.faithful).map fun a => (opts f.conglomerate).map fun b =>
      (opts f.noVoteCharity).map fun c => exceeds f (stockLimit f.date a b c)
    let flat := rs.flatten.flatten
    if flat.all (· == some true) then .lawful
    else if flat.all (· == some false) then .unlawful
    else .undetermined

/-! ## 3년 내 직접 공익목적사업 사용 (제48조 제2항 제1호) -/

/-- 출연받은 날부터 3년 안에 사용했는가. 날짜가 있으면 계산하고, 없으면 판결의 인정을 쓴다. -/
def usedTimely (f : Facts) : Option Bool :=
  match f.receivedDate, f.useDate with
  | some r, some u => some (decide (u ≤ addYears r 3))
  | _, _ => match f.usedInTime with
    | some b => some b
    | none => match f.used, f.receivedDate with
      | some false, some r => some (decide (f.date ≤ addYears r 3))  -- 기준일에 아직 3년이 지나지 않았으면 위반 아님
      | some false, none => some false
      | _, _ => none

/-- 사유가 없어진 날부터 `years`년 안에 사용했는가에 따른 결론. -/
def afterEnd (f : Facts) (years e : Nat) : Verdict :=
  let limit := addYears e years
  match f.useDate with
  | some u => if u ≤ limit then .unlawful else .lawful
  | none =>
    if f.used == some false then (if f.date > limit then .lawful else .unlawful)
    else .undetermined

/-- 제2항 제1호 단서의 "사유가 없어진 날부터 1년 이내 사용"(법률 제10411호)이 적용되는가.
부칙 제2조: 2011. 1. 1. 이후 증여받는(출연받는) 것부터. 출연받은 날을 모르면 기준일이 2014. 1. 1. 이후일 때 적용한다고 본다(3년 경과 기준, 가정). -/
def oneYearText (f : Facts) : Bool :=
  match f.receivedDate with
  | some r => decide (r ≥ 20110101)
  | none => decide (f.date ≥ 20140101)

def notUsed (cal : Bool) (f : Facts) : Verdict :=
  if f.usedOutside == some true then .lawful
  else match usedTimely f with
  | none => .undetermined
  | some true => .unlawful
  | some false =>
    -- 구 상속세법 적용분: 예외 요건의 원문이 없다.
    if f.date < 19970101 then (if f.obstacle == some true then .undetermined else .lawful)
    else if f.obstacle != some true then .lawful
    else if f.reported == some false then .lawful
    else if !cal then
      -- 문언: 법령상·행정상 부득이한 사유 ∧ 주무부장관 인정(영 제38조 제3항) ∧ 보고
      match f.recognized with
      | none => .undetermined
      | some false => .lawful
      | some true => match f.obstacleEnd with
        -- 법률 제10411호: 사유가 없어진 날부터 1년 이내 사용
        | some e => if oneYearText f then afterEnd f 1 e else .unlawful
        | none => .unlawful
    else
      -- 출연받을 때 알았거나 쉽게 알 수 있었던 법령상 장애는 부득이한 사유가 아니다. 추징 제외는 부득이한 사유의 유무로
      -- 정해지고 주무부장관의 인정 여부로 정해지지 않는다 (2011두25807)
      if f.obstacleKnown == some true && f.knownExcused != some true then .lawful
      -- 사용할 수 없는 것으로 확정되면 사유 소멸 후 3년이 지나기 전이라도 과세한다. 책임을 돌릴 수 없는 특별한 사정은 예외 (2011두12580)
      else if f.impossible == some true then (if f.notAttributable == some true then .unlawful else .lawful)
      else match f.obstacleEnd with
        -- 부득이한 사유가 소멸한 날부터 3년 이내에는 사용해야 한다 (2011두12580). 법률 제10411호 적용분은 조문이 1년으로 정했다.
        | some e => afterEnd f (if oneYearText f then 1 else 3) e
        | none => .unlawful

/-! ## 운용소득 (제48조 제2항 제3호·제5호, 영 제38조 제5항) -/

/-- 사용기준 비율(%). 기준일은 사업연도 종료일(역년 사업연도 가정).
영 제16660호 부칙 제3조: 2000. 1. 1. 이후 개시 사업연도분부터 70(그 전 50). 영 제31446호 부칙 제4조: 2022. 1. 1. 이후 개시분부터 80. -/
def incomeRate (d : Nat) : Nat :=
  if d < 20001231 then 50 else if d < 20221231 then 70 else 80

def income (cal : Bool) (f : Facts) : Verdict :=
  if f.usedOutside == some true then .lawful
  else
    -- "수익사업에서 발생한 소득금액"은 출연재산으로 영위하는 수익사업의 소득만 뜻한다 (2007두26711).
    -- 영 제23591호(2012. 2. 2.)부터는 조문이 출연재산과 관련 없는 수익사업 소득을 뺀다.
    let exclOther := cal || f.date ≥ 20120202
    match f.incomeContrib, f.incomeUsed with
    | some ic, some u =>
      let gross := if exclOther then ic else ic + f.incomeOther.getD 0
      taxable (some (decide (u * 100 < incomeRate f.date * (gross - f.incomeTax.getD 0))))
    | _, _ =>
      if exclOther then
        match f.shortContrib with
        | some b => taxable (some b)
        | none => if f.shortTotal == some false then .unlawful else .undetermined
      else
        match f.shortTotal with
        | some b => taxable (some b)
        | none => if f.shortContrib == some true then .lawful else .undetermined

/-! ## 매각대금 (제48조 제2항 제4호·제5호, 영 제38조 제4항·제7항) -/

/-- `used`가 `proceeds`의 `pct`%에 미달하는가. -/
def below (proceeds : Nat) (pct : Nat) : Option Nat → Option Bool
  | some u => some (decide (u * 100 < proceeds * pct))
  | none => none

def sale (f : Facts) : Verdict :=
  match f.proceeds with
  | none => .undetermined
  | some p =>
    -- 2000. 1. 1. 전 개시 사업연도(기준일 2000. 12. 31. 전): 3년 내 80%. 그 뒤: 1년 30%, 2년 60%, 3년 90% (영 제16660호 부칙 제3조).
    let checks := if f.date < 20001231 then [below p 80 f.used3]
                  else [below p 30 f.used1, below p 60 f.used2, below p 90 f.used3]
    if checks.any (· == some true) then .lawful
    else if checks.all (· == none) then .undetermined
    else .unlawful

/-! ## 자기내부거래 (제48조 제3항), 이사 구성 (제48조 제8항), 공익법인등 해당 (제48조 제1항 본문) -/

def selfDealing (f : Facts) : Verdict :=
  match f.relatedUser with
  | none => .undetermined
  | some false => .unlawful
  | some true => if f.fairPrice == some true then .unlawful else .lawful

def director (f : Facts) : Verdict :=
  -- 법률 제6048호(1999. 12. 28. 신설): 시행 후 최초로 개시하는 사업연도분부터.
  if f.date < 20000101 then .unlawful
  else if f.relatedEmployee == some true then .lawful
  else match f.relatedDirectors, f.directors with
    -- 이사 수가 5명 미만이면 5명으로 본다.
    | some r, some n => if r * 5 > max n 5 then .lawful else .unlawful
    | _, _ => if f.relatedEmployee == some false then .unlawful else .undetermined

def gift (f : Facts) : Verdict := taxable (f.publicEntity.map (!·))

def judgeWith (cal : Bool) (f : Facts) : Verdict :=
  match f.ground with
  | .inheritance => inheritance cal f
  | .gift => gift f
  | .stock => stock f
  | .notUsed => notUsed cal f
  | .income => income cal f
  | .sale => sale f
  | .selfDealing => selfDealing f
  | .director => director f

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.Gift.PublicInterest

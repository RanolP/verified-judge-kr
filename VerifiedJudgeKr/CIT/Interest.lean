import VerifiedJudgeKr.Basic

/-!
# 지급이자 손금불산입: 업무무관 자산·업무무관 가지급금 (법인세법 제27조·제28조, 구 법인세법 제18조의3)

조문 원문은 `data/statutes/법인세법/법률/제27조/`, `제28조/`, `제18조의3/`, `시행령/제49조/`, `제53조/`,
`제43조의2/`, `시행규칙/제26조/`, `제18조/`, 버전표와 부칙 적용례는 `docs/cit28/versions.md`.

묻는 것: 과세관청이 업무무관 자산(비업무용 부동산)·특수관계인에 대한 업무무관 가지급금 등을 이유로
차입금 지급이자(또는 그 자산의 취득·관리비용)를 손금불산입한 처분이 적법한가.
`lawful` = 손금불산입 대상 자산에 해당한다, `unlawful` = 해당하지 않는다, `undetermined` = 요건 사실이 확정되지 않았다.

기준일 `date`는 문제된 사업연도 종료일(YYYYMMDD)이다. 판결이 적지 않은 요건(`none`)은 따로 적지 않은 한
다툼이 없는 것으로 본다. 손금불산입액 계산(적수·차입금 비율)은 다루지 않는다.
-/

namespace VJK.CIT.Interest

inductive Kind | loan | realty | share | leverageRealty | borrowing
  deriving Repr, DecidableEq

/-- 가지급금으로 문제된 거래의 형태. -/
inductive Transaction
  | lending            -- 금전 대여·예치·사채 인수 등 직접 자금을 건넨 것
  | quasiLoan          -- 구상금·대납 등 대여에 준하는 채권
  | delayedCollection  -- 받을 채권의 회수 지연
  | collateral         -- 담보 제공(상대방은 제3자로부터 대출)
  | payment            -- 매매·자기주식 취득 등의 대가 지급
  deriving Repr, DecidableEq

/-- 과세관청이 부동산을 업무무관(비업무용)으로 본 근거. -/
inductive Ground | unused | trading | listedType
  deriving Repr, DecidableEq

/-- 유예기간 구분(시행규칙 제26조 제1항). -/
inductive GraceClass | specialSite | contractorSite | buildingSite | trading | bareLand | other
  deriving Repr, DecidableEq

inductive Restriction | statute | administrative | notRestricted
  deriving Repr, DecidableEq

structure Facts where
  /-- 문제된 사업연도 종료일(YYYYMMDD). 없으면 판결의 '구 법' 표기가 가리키는 마지막 날, 그것도 없으면 선고일. -/
  date : Nat
  kind : Option Kind := none
  /-- 비영리법인의 고유목적사업(수익사업 아님)을 위한 거래. -/
  nonprofitPurpose : Option Bool := none
  -- 가지급금
  relatedParty : Option Bool := none
  transaction : Option Transaction := none
  businessRelated : Option Bool := none
  /-- 이자 수취 여부. 결론에 쓰지 않는다(적정 이자를 받아도 가지급금: 2002두4068). -/
  interestCharged : Option Bool := none
  delayJustified : Option Bool := none
  validCause : Option Bool := none
  -- 부동산
  ground : Option Ground := none
  acquisitionValid : Option Bool := none
  acquireDate : Option Nat := none
  graceClass : Option GraceClass := none
  /-- 판결이 적용한 유예기간(개월). 1998 사업연도까지만 쓴다. -/
  graceMonths : Option Nat := none
  useStartDate : Option Nat := none
  disposedDate : Option Nat := none
  directlyUsed : Option Bool := none
  typeException : Option Bool := none
  mainBusiness : Option Bool := none
  realtySales3y : Option Nat := none
  totalRevenue3y : Option Nat := none
  restriction : Option Restriction := none
  restrictStart : Option Nat := none
  restrictEnd : Option Nat := none
  restrictBlocks : Option Bool := none
  listedExclusion : Option Bool := none
  justified : Option Bool := none
  -- 구 법 타법인 주식, 차입금 과다 법인
  ownName : Option Bool := none
  beneficial : Option Bool := none
  excludedShare : Option Bool := none
  bookValuePositive : Option Bool := none
  excessBorrowing : Option Bool := none
  borrowings : Option Nat := none
  equity : Option Nat := none
  listedUse : Option Bool := none
  useException : Option Bool := none
  freeUse : Option Bool := none
  -- 차입금의 범위
  financialInstitution : Option Bool := none
  fromPublic : Option Bool := none
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

/-- `none`은 다툼 없는 것으로 본다. -/
def ok (x : Option Bool) : Bool := x.getD true
def isTrue (x : Option Bool) : Bool := x.getD false

/-- YYYYMMDD에 개월 수를 더한다(일은 그대로). -/
def addMonths (d m : Nat) : Nat :=
  let t := (d / 10000) * 12 + ((d / 100) % 100 - 1) + m
  (t / 12) * 10000 + (t % 12 + 1) * 100 + d % 100

/-- 사업연도 개시일 직전일의 근사: 종료일 1년 전. -/
def fyStart (f : Facts) : Nat := f.date - 10000

/-- 차입금 과다 법인(구 법 제18조의3 제2항, 1991~1998 사업연도): 차입금이 자기자본의 2배 초과.
금액이 둘 다 있으면 계산하고, 없으면 판결의 인정, 그것도 없으면 다툼 없는 것으로 본다. -/
def excess (f : Facts) : Bool :=
  match f.borrowings, f.equity with
  | some b, some e => decide (b > 2 * e)
  | _, _ => ok f.excessBorrowing

/-! ## 가지급금 (법 제28조①4호 나목, 영 제53조①; 구 법 제18조의3①3호·②2호) -/

/-- 대여(또는 그에 준하는 것)로 인정된 뒤의 업무관련성 판단. 법원이 판단하지 않았으면 유보(2007두23309). -/
def byBusiness (f : Facts) : Verdict :=
  match f.businessRelated with
  | some true => .unlawful
  | some false => .lawful
  | none => .undetermined

def judgeLoan (calibrated : Bool) (f : Facts) : Verdict :=
  -- 1985. 12. 23. 법률 제3794호 전에는 가지급금 규정이 없다.
  if f.date < 19860101 then .unlawful
  -- 1991~1993 사업연도는 차입금 과다 법인에 한한다(법률 제4282호 ②2호, 제4664호로 ①3호 신설).
  else if 19910101 ≤ f.date ∧ f.date ≤ 19931231 ∧ !excess f then .unlawful
  -- 특수관계인에게 지급한 것이어야 한다. 특수관계 없는 자와의 거래로 특수관계인이 간접 편익을 얻은 것은 아니다(2013두20127).
  else if f.relatedParty = some false then .unlawful
  -- calibrated: 비영리법인이 고유목적사업을 위하여 한 대여에는 적용하지 않는다(2013두12645).
  else if calibrated ∧ f.nonprofitPurpose = some true then .unlawful
  else match f.transaction with
    | some .collateral => .unlawful  -- 담보 제공은 대여도, 그에 준하는 것도 아니다(2006두19037, 2006두11224)
    | some .quasiLoan =>
      -- calibrated: 대여금에 준하는 채권도 포함(2002두11479)
      if calibrated then byBusiness f else .unlawful
    | some .delayedCollection =>
      -- calibrated: 정당한 사유 없이 회수를 늦춘 채권은 가지급금(2003두7651, 2007두5646, 2011두16971),
      -- 정당한 사유가 있으면 아니고(2011두16971, 2007두23309), 법원이 판단하지 않았으면 유보(2005두1558)
      if calibrated then
        match f.delayJustified with
        | some true => .unlawful
        | some false => .lawful
        | none => .undetermined
      else .unlawful
    | some .payment =>
      -- calibrated: 대가 지급의 원인 거래가 유효하면 가지급금이 아니고, 무효이면 대여와 같이 보며,
      -- 법원이 판단하지 않았으면 유보(2012두27091)
      if calibrated then
        match f.validCause with
        | some true => .unlawful
        | some false => byBusiness f
        | none => .undetermined
      else .unlawful
    | _ => byBusiness f

/-! ## 부동산 (법 제27조 1호·제28조①4호 가목, 영 제49조①1호, 규칙 제26조; 구 규칙 제18조) -/

/-- 1999 사업연도부터의 유예기간(개월). 규칙 제26조①: 1999. 5. 24.판, 2000. 12. 30. 개정, 2001. 3. 28. 개정.
개정 전 기간이 새 기간 적용 전에 이미 지났으면 종전 기간(각 부칙). -/
def graceMonthsNew (f : Facts) (acq : Nat) : Nat :=
  let c := f.graceClass.getD .other
  let v1 : Nat := match c with
    | .specialSite => 60 | .contractorSite => 36 | .trading => 36
    | .buildingSite => 36 | .bareLand => 36 | .other => 12
  let v2 : Nat := match c with
    | .contractorSite => 60 | .trading => 60 | _ => v1
  let v3 : Nat := match c with
    | .specialSite => 60 | .contractorSite => 60 | .trading => 60
    | .buildingSite => 60 | .bareLand => 24 | .other => 24
  if f.date < 20001230 then v1
  else if f.date < 20011231 then  -- 2001. 1. 1. 전에 개시한 사업연도(종료일 1년 전으로 근사)
    (if addMonths acq v1 < fyStart f then v1 else v2)
  else if addMonths acq v2 < 20010101 then v2 else v3

/-- 인정되는 사용 금지·제한이 문제된 사업연도에 미치는가. -/
def restricted (calibrated : Bool) (f : Facts) : Bool :=
  let kindOk := match f.restriction with
    | some .statute => true
    | some .administrative => calibrated  -- calibrated: 행정작용에 의한 현실적 제한도 포함(98두6029, 99두4310)
    | _ => false
  let afterAcq := match f.restrictStart, f.acquireDate with
    | some s, some a => decide (s ≥ a)
    | _, _ => true
  -- calibrated: 취득 당시의 구체적 사용 목적을 막은 제한이어야 한다(2013두12324)
  let blocks := if calibrated then ok f.restrictBlocks else true
  let inTime :=
    if f.date < 19950330 then
      -- 구 규칙 제18조④1호(1995. 3. 30. 총리령 제492호 전): 제한된 날부터 3년, 그 안에 해제되어도 같다(99두4310)
      match f.restrictStart with
      | some s => decide (s ≤ f.date ∧ fyStart f < s + 30000)
      | none => true
    else
      -- 그 뒤: 금지·제한된 기간에 한한다
      (match f.restrictStart with | some s => decide (s ≤ f.date) | none => true) &&
      (match f.restrictEnd with | some e => decide (e > fyStart f) | none => true)
  kindOk && afterAcq && blocks && inTime

/-- 비업무용 부동산에서 빼는 사유(사용 금지·제한, 그 밖의 열거 사유). -/
def excluded (calibrated : Bool) (f : Facts) : Bool :=
  restricted calibrated f || isTrue f.listedExclusion

/-- 유예기간 만료일. 제한이 해제되었으면 해제일부터 다시 센다(현행 규칙 제26조⑧1호, 1999년 이후만).
취득일이나 기간을 알 수 없으면 `none`(유예기간 경과는 다툼 없는 것으로 본다). -/
def graceEnd (calibrated : Bool) (f : Facts) : Option Nat :=
  match f.acquireDate with
  | none => none
  | some a =>
    if f.date ≤ 19981231 then f.graceMonths.map (addMonths a)
    else
      let start := match f.restrictEnd with
        | some e => if (f.restriction = some .statute ∨ (calibrated ∧ f.restriction = some .administrative)) ∧ e ≥ a then e else a
        | none => a
      some (addMonths start (graceMonthsNew f a))

/-- 유예기간이 문제된 사업연도 종료일 전에 지났는가. -/
def graceOver (calibrated : Bool) (f : Facts) : Bool :=
  match graceEnd calibrated f with
  | some g => decide (g < f.date)
  | none => true

/-- 부동산매매업이 주업인가: 3개 사업연도 부동산매출액이 총수입금액의 50% 초과(구 규칙 제18조⑩, 현행 제26조⑦).
부동산매출액에는 신축 주택 등 건물의 분양매출액이 들어간다(2000두4873). -/
def mainBiz (f : Facts) : Option Bool :=
  match f.realtySales3y, f.totalRevenue3y with
  | some s, some t => some (decide (2 * s > t))
  | _, _ => f.mainBusiness

/-- 업무에 직접 사용하지 않은 부동산. -/
def judgeUnused (calibrated : Bool) (f : Facts) : Verdict :=
  if f.directlyUsed = some true then .unlawful
  else if excluded calibrated f then .unlawful
  -- 정당한 사유: 1994. 3. 12. 재무부령 제1968호부터(2000두4989, 2002두11479)
  else if f.date ≥ 19940312 ∧ f.justified = some true then .unlawful
  -- 현행 영 제49조①1호 나목: 유예기간 중 업무에 사용하지 않고 양도하면 취득일부터 업무무관(규칙 제26조⑨; 2013두12324)
  else if f.date ≥ 19990101 ∧ f.disposedDate.isSome ∧ f.useStartDate.isNone ∧ mainBiz f ≠ some true then .lawful
  else match f.directlyUsed, f.useStartDate with
    | none, some u =>
      -- 사용 개시가 문제된 사업연도 전이면 업무용, 유예기간 안이면 업무용
      if u ≤ fyStart f then .unlawful
      else match graceEnd calibrated f with
        | some g => if g < f.date ∧ g < u then .lawful else .unlawful
        | none => .lawful
    | _, _ => if graceOver calibrated f then .lawful else .unlawful

/-- 매매용 부동산. 1998 사업연도까지: 비업무용이되, 부동산매매업이 주업인 법인이 취득 후 2년(판결이 적은 기간) 안인 것은
제외(구 규칙 제18조③12호). 1999 사업연도부터: 주업 법인은 유예기간 안에 팔면 업무용, 그 밖에는 미사용 부동산과 같다. -/
def judgeTrading (calibrated : Bool) (f : Facts) : Verdict :=
  if excluded calibrated f then .unlawful
  else match mainBiz f with
    | some true =>
      if f.date ≤ 19981231 then
        match f.acquireDate with
        | some a => if addMonths a (f.graceMonths.getD 24) < f.date then .lawful else .unlawful
        | none => .undetermined
      else
        match f.acquireDate with
        | some a =>
          let g := addMonths a (graceMonthsNew { f with graceClass := some .trading } a)
          (match f.disposedDate with
           | some d => if d ≤ g then .unlawful else .lawful
           | none => if g < f.date then .lawful else .unlawful)
        | none => .undetermined
    | some false => if f.date ≤ 19981231 then .lawful else judgeUnused calibrated f
    | none => .undetermined

/-- 용도·종류 자체로 열거된 비업무용 부동산(구 규칙 제18조③ 각 호, 1998 사업연도까지).
업무에 직접 사용하고 있어도 해당하고(98두7916, 99두11738), '정당한 사유'는 제외사유가 아니다(99두4006). -/
def judgeListed (calibrated : Bool) (f : Facts) : Verdict :=
  if f.date > 19981231 then .unlawful
  else if excluded calibrated f then .unlawful
  else match f.typeException with
    | some true => .unlawful
    | some false => .lawful
    | none => .undetermined  -- 열거 유형 해당 여부가 확정되지 않음(99두11738)

def judgeRealty (calibrated : Bool) (f : Facts) : Verdict :=
  -- calibrated: 취득 원인이 무효이면 등기가 있어도 보유 자산이 아니다(99두8107)
  if calibrated ∧ f.acquisitionValid = some false then .unlawful
  -- 문제된 사업연도 종료일까지 취득(대금청산)하지 않았으면 대상이 아니다(99두4310)
  else if (match f.acquireDate with | some a => decide (a > f.date) | none => false) then .unlawful
  else match f.ground with
    | some .listedType => judgeListed calibrated f
    | some .trading => judgeTrading calibrated f
    | _ => judgeUnused calibrated f

/-! ## 구 법 제18조의3의 타법인 주식·용도 부동산 (1998 사업연도까지), 차입금의 범위 -/

def judgeShare (calibrated : Bool) (f : Facts) : Verdict :=
  if f.date > 19981231 then .unlawful  -- 법률 제5581호로 폐지
  else if f.date ≥ 19910101 ∧ !excess f then .unlawful  -- 법률 제4282호: 차입금 과다 법인만
  else if f.excludedShare = some true then .unlawful
  else if f.bookValuePositive = some false then .unlawful  -- 장부가액이 0이면 계산할 금액이 없다(2005두9552)
  -- calibrated: 명의가 아니라 실질 보유로 본다(98두13102)
  else if (if calibrated then (match f.beneficial with | some b => b | none => ok f.ownName) else ok f.ownName)
    then .lawful else .unlawful

def judgeLeverageRealty (calibrated : Bool) (f : Facts) : Verdict :=
  if f.date < 19910101 ∨ f.date > 19981231 then .unlawful  -- 법률 제4282호 신설, 제5581호 폐지
  else if !excess f then .unlawful
  else if f.useException = some true then .unlawful
  -- calibrated: 무상으로 쓰게 한 것도 '임대'에 포함(2007두18017)
  else if f.freeUse = some true then (if calibrated then .lawful else .unlawful)
  else if ok f.listedUse then .lawful else .unlawful

/-- 금융회사가 불특정 다수인으로부터 조달한 자금(수신자금)은 차입금에서 뺀다(영 제53조④). 특정 금융기관 상대 사모
사채는 수신자금이 아니다(2007두20867). `lawful` = 차입금에 포함되어 손금불산입 계산 대상. -/
def judgeBorrowing (f : Facts) : Verdict :=
  if f.financialInstitution = some true then
    match f.fromPublic with
    | some true => .unlawful
    | some false => .lawful
    | none => .undetermined
  else .lawful

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  match f.kind with
  | some .loan => judgeLoan calibrated f
  | some .realty => judgeRealty calibrated f
  | some .share => judgeShare calibrated f
  | some .leverageRealty => judgeLeverageRealty calibrated f
  | some .borrowing => judgeBorrowing f
  | none => .undetermined

/-- 조문 문언대로. -/
def literal (f : Facts) : Verdict := judgeWith false f

/-- 2000~2014년 선고 대법원 판례로 보정. -/
def calibrated (f : Facts) : Verdict := judgeWith true f

end VJK.CIT.Interest

import VerifiedJudgeKr.Basic

/-!
# 대손금·대손충당금 (법인세법 제19조의2·제34조, 시행령 제19조의2·제61조; 구 시행령 제21조·제62조)

조문 원문은 `data/statutes/법인세법/법률/제19조의2/`, `제34조/`, `제14조/`, `시행령/제19조의2/`, `제61조/`, `제62조/`, `제21조/`,
`시행규칙/제9조/`, `제8조/`. 버전표는 `docs/cit34/versions.md`(무시할 파일 목록 포함).

질문: 대손금 손금산입(대손 사유와 귀속 사업연도, 채권 포기와의 구분, 채무보증 구상채권·특수관계인 업무무관 가지급금 제외)과
대손충당금에 관한 처분이 적법한가.
`lawful` = 그 쟁점에 관한 과세처분이 유지된다, `unlawful` = 위법, `undetermined` = 사실이 확정되지 않아 판단 유보.

기준일 `date`는 다투는 사업연도의 종료일(YYYYMMDD). 조문 버전은 이 날짜로 가른다.
- 1998. 12. 31. 이전 종료 사업연도: 구 법 제9조③·영 제12조②8호·제21조·규칙 제9조②. 귀속시기 문언 없음, 제외 채권 규정 없음
  (1998 사업연도의 차입금 과다법인·협회등록법인 구상채권 제외는 옮기지 않았다).
- 1999. 1. 1. 이후: 법 제34조②③(2009년부터 제19조의2①②), 영 제62조③(2009년부터 제19조의2③):
  소멸시효 완성 등 청구권 소멸형 사유는 사유가 발생한 사업연도, 그 밖의 사유는 사유가 발생하여 손금으로 계상한 사업연도.
  채무보증 구상채권과 특수관계인 업무무관 가지급금은 대손금·대손충당금 모두 제외
  (1999. 1. 1. 이후 채무보증하거나 지급한 분부터: 법률 제5581호 부칙 제6조③).
- 2021. 1. 1. 이후 대여분: 특수관계인 여부는 대여시점 기준(법률 제17652호, 부칙 제5조).

판결이 적지 않은 사항(`none`)은, 따로 적지 않은 한 다툼이 없는 것으로 본다.
-/

namespace VJK.CIT.BadDebt

/-- 과세처분(또는 납세자 주장을 배척한 처분)의 내용. -/
inductive Disp
  | denyLoss       -- 대손금의 손금산입을 부인(납세자가 대손금 손금산입을 주장하는 경우 포함)
  | includeIncome  -- 채권(이자·사용료·인정이자 등)을 익금에 산입, 납세자는 회수불능을 들어 다툼
  | denyReserve    -- 대손충당금의 손금산입을 부인(전부 또는 한도초과액)
  | waiver         -- 채권을 포기·면제한 것으로 보아 익금산입·소득처분
  deriving Repr, DecidableEq

/-- 납세자가 내세우는 대손 사유의 유형. -/
inductive Ground
  | extinct     -- 청구권 소멸형: 소멸시효 완성, 정리(회생)계획인가·면책결정에 따른 회수불능 확정, 경매취소 압류채권, 수출채권 회수의무 면제
  | insolvency  -- 채무자의 파산·강제집행·형의 집행·사업의 폐지·사망·실종·행방불명·무자력(국세결손처분 포함)으로 회수할 수 없음
  | dishonor    -- 부도발생일부터 6월 이상 지난 수표·어음상 채권(및 중소기업 외상매출금)
  | small       -- 회수기일이 6월 이상 지난 소액 채권
  deriving Repr, DecidableEq

/-- 채권의 종류(대손충당금 설정대상 판단용). -/
inductive Claim
  | trade       -- 외상매출금
  | loan        -- 대여금
  | noteOrDue   -- 어음상의 채권·미수금
  | tortDamages -- 횡령 등 불법행위로 인한 손해배상채권
  | other
  deriving Repr, DecidableEq

structure Facts where
  /-- 다투는 사업연도 종료일(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  disp : Option Disp := none
  /-- 채권이 실제로 존재한다(가공채권이 아니다). -/
  exists_ : Option Bool := none
  ground : Option Ground := none
  /-- 그 사업연도 종료일까지 회수불능(청구권 소멸형이면 그 사유의 발생)이 객관적으로 확정되었다. 판단을 입력으로 받는다. -/
  uncollectible : Option Bool := none
  /-- 그 사업연도 결산에서 대손금으로 손비 계상하였다. -/
  booked : Option Bool := none
  /-- 부도발생일(YYYYMMDD). -/
  dishonorDate : Option Nat := none
  /-- 부도발생일을 모를 때: 그 사업연도 종료일에 부도발생일부터 6월 이상 지났다고 판결이 인정. -/
  sixMonths : Option Bool := none
  /-- 채무자 재산에 저당권 설정(부도 사유의 제외 요건). -/
  mortgage : Option Bool := none
  /-- 소액 채권: 채무자별 채권가액(원)과 회수기일. -/
  amount : Option Nat := none
  dueDate : Option Nat := none
  /-- 채무보증으로 인하여 발생한 구상채권이다. -/
  guarantee : Option Bool := none
  /-- 그 채무보증이 대통령령이 정한 예외 채무보증이다. -/
  guaranteeExempt : Option Bool := none
  /-- 채무보증일(기한 연장일 포함, YYYYMMDD). -/
  guaranteeDate : Option Nat := none
  /-- 대여(지급) 당시 채무자가 특수관계인이다. -/
  relatedAtLoan : Option Bool := none
  /-- 대손사유 발생(대손충당금은 설정) 당시 채무자가 특수관계인이다. -/
  relatedAtLoss : Option Bool := none
  /-- 업무와 관련 없이 지급한 가지급금 등(정당한 사유 없는 회수지연 포함)이다. 판단을 입력으로 받는다. -/
  unrelatedBiz : Option Bool := none
  /-- 대여일(YYYYMMDD). -/
  loanDate : Option Nat := none
  claim : Option Claim := none
  /-- `claim`이 열거 채권이 아닐 때: 기업회계기준(및 관행)상 대손충당금 설정대상 채권이다. -/
  gaapTarget : Option Bool := none
  /-- 금융회사 등(영 제61조② 각 호). -/
  financial : Option Bool := none
  /-- 대손충당금 한도 계산: 설정대상 채권잔액, 당해 대손금, 직전 사업연도 종료일 채권잔액, 금융감독기관 기준 적립액, 계상액, 과세관청이 인정한 한도(원). -/
  balance : Option Nat := none
  lossAmount : Option Nat := none
  prevBalance : Option Nat := none
  regulator : Option Nat := none
  reserveBooked : Option Nat := none
  allowed : Option Nat := none
  /-- 금액을 모를 때: 과세관청이 법령상 고를 수 있는 한도 계산방법이나 설정대상 채권의 일부를 빼고 한도를 계산하였다. -/
  officeNarrowed : Option Bool := none
  /-- 채권자가 채무자에게 채권 포기(면제)의 의사를 표시하였다. -/
  waived : Option Bool := none
  /-- 포기의 근거로 든 것이 대손충당금 설정(평가계정 계상)뿐이다. -/
  reserveOnly : Option Bool := none
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def not2 : Option Bool → Option Bool
  | some b => some (!b)
  | none => none

/-- 판결이 적지 않은 사항은 다툼 없음. -/
def given (x : Option Bool) : Option Bool := some (x.getD true)

/-- 6개월 뒤 같은 날(YYYYMMDD). 그 날 이후면 "6월 이상 경과". -/
def plus6Months (d : Nat) : Nat :=
  let y := d / 10000
  let m := d / 100 % 100
  let dd := d % 100
  if m + 6 > 12 then (y + 1) * 10000 + (m + 6 - 12) * 100 + dd else y * 10000 + (m + 6) * 100 + dd

/-- 신법(1999. 1. 1. 이후 종료 사업연도: 법 제34조②③, 영 제62조③). -/
def newLaw (f : Facts) : Bool := decide (f.date ≥ 19990101)

/-- 소액 채권 한도(원): 2만원(1999~), 10만원(2002~), 20만원(2011~), 30만원(2020. 2. 11.~). 1999년 전에는 사유 자체가 없다. -/
def smallLimit (date : Nat) : Nat :=
  if date < 19990101 then 0
  else if date < 20020101 then 20000
  else if date < 20110101 then 100000
  else if date < 20200211 then 200000
  else 300000

/-- 대손 사유가 그 사업연도까지 갖추어졌는가(사유별 요건). -/
def groundMet (f : Facts) : Option Bool :=
  match f.ground with
  | some .dishonor =>
    let passed := match f.dishonorDate with
      | some d => some (decide (f.date ≥ plus6Months d))
      | none => given f.sixMonths
    and2 passed (some (f.mortgage != some true))
  | some .small =>
    match f.amount, f.dueDate with
    | some a, some d => some (decide (a ≤ smallLimit f.date) && decide (f.date ≥ plus6Months d))
    | _, _ => given f.uncollectible
  | _ => given f.uncollectible

/-- 귀속 사업연도. 신법 문언: 청구권 소멸형은 사유 발생 사업연도, 그 밖은 사유가 발생하여 손금으로 계상한 사업연도.
구법(1998년 이전)에는 귀속 문언이 없다.
`calibrated`: 구법에서도 청구권이 법적으로 소멸하지 않은 회수불능형은 법인이 대손으로 회계처리한 때에 한하여
그 사업연도의 손금이다 (2001두489, 2002두7227). -/
def timingOk (calibrated : Bool) (f : Facts) : Option Bool :=
  if f.ground == some .extinct then some true
  else if newLaw f || calibrated then given f.booked
  else some true

/-- 특수관계인 여부의 판단 시점.
문언(2020년 이전 법): "특수관계자에게 업무와 관련 없이 지급한 가지급금" — 지급(대여) 당시로 읽는다.
`calibrated`: 대손사유가 발생할 당시를 기준으로 한다 (2012두6247). 다만 2021. 1. 1. 이후 대여분은 대여시점(법률 제17652호 부칙 제5조). -/
def related (calibrated : Bool) (f : Facts) : Option Bool :=
  if !calibrated then (match f.relatedAtLoan with | some b => some b | none => f.relatedAtLoss)
  else match f.loanDate with
    | some d => if d ≥ 20210101 then f.relatedAtLoan else f.relatedAtLoss
    | none =>
      if f.date < 20210101 then f.relatedAtLoss
      else if f.relatedAtLoan == f.relatedAtLoss then f.relatedAtLoss else none

/-- 특수관계인 업무무관 가지급금으로서 제외되는가(신법, 1999. 1. 1. 이후 지급분: 법률 제5581호 부칙 제6조③).
특수관계·업무무관이 모두 언급되지 않았으면 쟁점이 아니다.
채권의 성질상 대여금에 준하는 것, 정당한 사유 없는 회수지연도 포함되지만 변제자력을 넘는 부분은 아니다(2007두23309) —
그 판단은 `unrelatedBiz` 입력에 들어 있다. -/
def advanceExcluded (calibrated : Bool) (f : Facts) : Option Bool :=
  if !newLaw f then some false
  else if (match f.loanDate with | some d => decide (d < 19990101) | none => false) then some false
  else if f.relatedAtLoan.isNone && f.relatedAtLoss.isNone && f.unrelatedBiz.isNone then some false
  else and2 (related calibrated f) f.unrelatedBiz

/-- 채무보증 구상채권으로서 제외되는가(신법, 1999. 1. 1. 이후 채무보증분: 법률 제5581호 부칙 제6조③).
예외 채무보증 여부를 판결이 말하지 않으면 다툼 없는 것으로 본다. -/
def guaranteeExcluded (f : Facts) : Bool :=
  newLaw f && f.guarantee == some true && f.guaranteeExempt == some false
    && (match f.guaranteeDate with | some d => decide (d ≥ 19990101) | none => true)

/-- 대손금으로 그 사업연도 손금에 산입되는가. -/
def lossOk (calibrated : Bool) (f : Facts) : Option Bool :=
  if f.exists_ == some false then some false
  else if guaranteeExcluded f then some false
  else and2 (not2 (advanceExcluded calibrated f)) (and2 (groundMet f) (timingOk calibrated f))

/-- 대손충당금 설정대상 채권인가. 문언: 외상매출금·대여금·어음상 채권·미수금, 그 밖에 기업회계기준상 설정대상 채권.
`calibrated`: 횡령행위로 인한 손해배상채권은 설정대상이 아니다 (2002두9254). -/
def reserveTarget (calibrated : Bool) (f : Facts) : Option Bool :=
  match f.claim with
  | none => some true
  | some .trade => some true
  | some .loan => some true
  | some .noteOrDue => some true
  | some .tortDamages => if calibrated then some false else f.gaapTarget
  | some .other => f.gaapTarget

/-- 일반 한도율(%): 1%. 금융회사 등은 2013. 2. 15. 개정 전까지 2%. -/
def basePercent (f : Facts) : Nat :=
  if f.financial == some true && f.date < 20130215 then 2 else 1

/-- 법정 한도(원): 채권잔액 × 한도율과 채권잔액 × 대손실적률(당해 대손금 ÷ 직전 채권잔액) 중 큰 금액.
금융회사 등은 2001. 1. 1.부터 금융감독기관 기준 적립액도 고를 수 있다. 결산 때 어느 방법으로 적립했는지는 묻지 않고,
설정대상 채권이면 충당금을 쌓지 않은 채권도 채권잔액에 넣는다(2009두14965, 문언과 같다). -/
def limit (f : Facts) (bal : Nat) : Nat :=
  let a := bal * basePercent f / 100
  let b := match f.lossAmount, f.prevBalance with
    | some l, some p => if p = 0 then 0 else bal * l / p
    | _, _ => 0
  let c := if f.financial == some true && f.date ≥ 20010101 then f.regulator.getD 0 else 0
  max a (max b c)

def or2 : Option Bool → Option Bool → Option Bool
  | some true, _ => some true
  | _, some true => some true
  | some false, some false => some false
  | _, _ => none

/-- 한도초과를 이유로 한 손금불산입이 정당한가. 금액이 있으면 계산한다: 계상액이 법정 한도를 넘고,
과세관청이 인정한 한도가 법정 한도(계상액 범위 안)보다 작지 않아야 한다.
금액이 없으면 `officeNarrowed`(한도를 좁게 계산했는가)로 가르고, 한도가 언급되지 않았으면 한도초과 사유는 없는 것으로 본다. -/
def limitGround (f : Facts) : Option Bool :=
  match f.balance, f.reserveBooked with
  | some bal, some r =>
    let lim := limit f bal
    some (decide (r > lim) && decide ((f.allowed.getD lim) ≥ lim))
  | _, _ =>
    match f.officeNarrowed with
    | some b => some (!b)
    | none => some false

/-- 과세관청의 대손충당금 손금불산입이 정당한가: 설정대상 채권이 아니거나, 제외 채권이거나, 한도초과. -/
def reserveDenialOk (calibrated : Bool) (f : Facts) : Option Bool :=
  if guaranteeExcluded f then some true
  else or2 (not2 (reserveTarget calibrated f)) (or2 (advanceExcluded calibrated f) (limitGround f))

/-- 채권 포기로 본 처분: 포기의 의사표시가 있어야 한다.
`calibrated`: 대손충당금 설정은 채권을 자산에 둔 채 평가계정을 두는 것일 뿐이어서, 다른 사정이 없으면 포기가 아니다 (2008두2156). -/
def waiverOk (calibrated : Bool) (f : Facts) : Option Bool :=
  if calibrated && f.reserveOnly == some true && f.waived != some true then some false
  else f.waived

def toVerdict : Option Bool → Verdict
  | some true => .lawful
  | some false => .unlawful
  | none => .undetermined

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  match f.disp with
  | some .denyReserve => toVerdict (reserveDenialOk calibrated f)
  | some .waiver => toVerdict (waiverOk calibrated f)
  -- 채권이 존재하면 회수불능 여부와 관계없이 먼저 익금에 산입되고, 대손금 요건을 갖춘 사업연도에 손금으로 공제된다
  -- (2002두7227, 2003두797). 같은 사업연도에 대손금 요건을 갖추면 익금산입만 한 처분은 위법.
  | some .includeIncome =>
    if f.exists_ == some false then .unlawful else toVerdict (not2 (lossOk calibrated f))
  | _ => toVerdict (not2 (lossOk calibrated f))

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.CIT.BadDebt

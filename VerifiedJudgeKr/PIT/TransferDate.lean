import VerifiedJudgeKr.Basic

/-!
# 양도·취득의 시기 (소득세법 제98조, 시행령 제162조, 시행규칙 제78조 제3항 / 구 소득세법 제27조, 구 시행령 제53조)

조문 원문은 `data/statutes/소득세법/법률/제98조/`, `법률/제27조/`, `시행령/제162조/`, `시행령/제53조/`, `시행령/제108조/`,
`시행규칙/제78조/`, 버전표는 `docs/pit98/versions.md`(무시할 파일 목록 포함).

질문: 과세관청이 자산의 양도시기·취득시기를 어느 날(어느 사건)로 보고 한 처분이, 그 시기 판단에서 적법한가.
규칙은 사실(거래 유형과 날짜들)에서 법령상 시기(`Res`: 기준 사건 `basis`와 날짜 `date`)를 계산하고,
그것을 처분이 전제한 시기(`taxDate`, `taxBasis`, 또는 기준일 `cutoff`의 앞뒤 `taxSide`)와 견준다.

버전은 양도일(`date`)로 가른다(부칙: "시행 후 최초로 양도하는 분부터". 취득시기도 양도일의 규정을 따른다, 2001두11144).
- 1982. 12. 31. 이전 양도: 구 법 제27조(계약금 외 대가의 일부를 영수한 날, 법인 현물출자는 계약일), 구 영 제53조.
- 1983. 1. 1.~: 대금청산일 원칙. 예외 각 호는 아래 함수마다 시기를 적었다.

판결이 적지 않은 사항(`none`)은 그 예외에 해당하지 않는 것으로 본다. 시기를 계산할 수 없으면 판단 유보.
-/

namespace VJK.PIT.TransferDate

/-- 거래(취득·양도 원인)의 유형. -/
inductive Txn
  | sale                    -- 매매 등 일반 유상 이전(협의취득 포함)
  | auction                 -- 경매
  | expropriation           -- 수용
  | exchange                -- 교환
  | corpContribution        -- 법인에 대한 현물출자
  | partnershipContribution -- 조합(동업)에 대한 현물출자
  | inheritance
  | gift
  | selfBuilt               -- 자기가 건설한 건축물
  | memberHousing           -- 재건축·재개발 조합원이 조합에서 취득하는 조합원공급분 주택
  | propertyDivision        -- 이혼 재산분할로 이전받은 자산
  | noConsideration         -- 그 밖에 대가 없는 취득(해산법인 잔여재산 귀속 등)
  | adversePossession       -- 민법 제245조 제1항 점유취득시효
  | replotting              -- 환지처분으로 취득한 토지
  | other
  deriving Repr, DecidableEq

/-- 시기의 기준이 되는 사건. -/
inductive Basis
  | payment            -- 대금청산일
  | registration       -- 등기·등록 접수일, 명의개서일
  | regCause           -- 등기원인일
  | balanceDue         -- 계약서의 잔금지급약정일
  | firstPart          -- 계약금 외 첫 대가(중도금, 첫회 부불금) 영수일
  | contract           -- 계약 체결일
  | delivery           -- 인도일·사용수익일
  | completion         -- 완성·확정일, 사용승인서(준공검사필증) 교부일
  | use                -- 사실상 사용일·임시사용승인일
  | succession         -- 상속개시일·증여받은 날
  | priorAcq           -- 종전 자산(환지 전 토지, 재산분할 전 상대방)의 취득일
  | effect             -- 반대급부가 이행된 날(설립등기일, 출자 이행일, 교환 자산의 처분권 취득일, 점유 개시일)
  | expropriationStart -- 수용의 개시일
  | suitFinal          -- 소유권 소송 판결 확정일
  | other
  deriving Repr, DecidableEq

/-- 처분의 전제: 시기가 기준일 전인가, 기준일 이후인가. -/
inductive Side | before | onOrAfter
  deriving Repr, DecidableEq

structure Facts where
  /-- 그 처분의 과세대상 양도일(YYYYMMDD). 양도가 없으면 납세의무 성립일, 그것도 없으면 선고일. 조문 버전을 가른다. -/
  date : Nat
  /-- 다투는 것이 취득시기인가(`false`·`none`이면 양도시기). -/
  acquisition : Option Bool := none
  txn : Option Txn := none
  contract : Option Nat := none
  /-- 계약금 외 첫 대가(중도금·첫회 부불금)를 영수한 날. -/
  firstPart : Option Nat := none
  /-- 대금청산일. -/
  paid : Option Nat := none
  /-- 대금청산일이 분명하지 아니한가. -/
  payUnclear : Option Bool := none
  balanceDue : Option Nat := none
  regCause : Option Nat := none
  reg : Option Nat := none
  /-- 대금을 청산하기 전에 등기했는가(날짜가 없을 때). -/
  regBeforePay : Option Bool := none
  /-- 인도일·사용수익일 중 빠른 날. -/
  delivery : Option Nat := none
  /-- 계약금을 뺀 대금의 분할 횟수. -/
  nInst : Option Nat := none
  /-- 계약에서 정한 최종 할부금 지급기일. -/
  lastDue : Option Nat := none
  /-- 최종 지급기일이 계약 당시 날짜로 확정되어 있었는가. -/
  dueFixed : Option Bool := none
  /-- 완성 또는 확정되지 아니한 자산을 취득·양도한 경우인가. 판단을 입력으로 받는다. -/
  unfinished : Option Bool := none
  completion : Option Nat := none
  use : Option Nat := none
  noPermit : Option Bool := none
  succession : Option Nat := none
  priorAcq : Option Nat := none
  effect : Option Nat := none
  expStart : Option Nat := none
  /-- 수용보상금이 소유권 다툼 때문에 공탁되었는가. -/
  ownershipDispute : Option Bool := none
  suitFinal : Option Nat := none
  /-- 처분이 시기로 본 날. -/
  taxDate : Option Nat := none
  /-- 처분이 시기로 본 사건. -/
  taxBasis : Option Basis := none
  /-- 처분의 성립을 가르는 기준일과, 처분이 전제한 쪽. -/
  cutoff : Option Nat := none
  taxSide : Option Side := none
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

/-- 계산한 시기. -/
structure Res where
  basis : Option Basis
  date : Option Nat
  deriving Repr

def mk (b : Basis) (d : Option Nat) : Res := ⟨some b, d⟩
def unknown : Res := ⟨none, none⟩

/-- 한 달 뒤 같은 날(`YYYYMMDD`). "1월을 초과"의 비교용. -/
def addMonth (d : Nat) : Nat := if d / 100 % 100 == 12 then d + 8900 else d + 100
/-- n년 뒤 같은 날. "다음날부터 … 까지의 기간이 n년 이상" ⇔ 끝 날 ≥ 기산일 + n년. -/
def addYears (d n : Nat) : Nat := d + 10000 * n

/-- 여러 후보 가운데 가장 빠른 날과 그 사건. 날짜가 하나도 없으면 미정. -/
def earliest : List (Basis × Option Nat) → Res
  | [] => unknown
  | (b, some d) :: rest =>
    match (earliest rest).date with
    | some e => if e < d then earliest rest else mk b (some d)
    | none => mk b (some d)
  | (_, none) :: rest => earliest rest

/-- 적용 규정을 가르는 계약일(1988. 12. 31. 영 부칙 제3조 제4항: 시행 후 최초 양도계약 체결분부터). 없으면 양도일. -/
def contractKey (f : Facts) : Nat := f.contract.getD f.date

/-- 대금청산 전에 소유권이전등기를 했는가. -/
def regFirst (f : Facts) : Bool :=
  f.regBeforePay == some true ||
    (match f.reg, f.paid with
     | some r, some p => decide (r < p)
     | _, _ => false)

/-- 1983. 1. 1.~1988. 12. 31. 영 제53조 제1항 제1호: 등기원인일. 원인일부터 접수일까지 1월을 넘으면 접수일. -/
def regCauseRule (f : Facts) : Res :=
  match f.regCause, f.reg with
  | some c, some r => if r > addMonth c then mk .registration (some r) else mk .regCause (some c)
  | some c, none => mk .regCause (some c)
  | none, _ => unknown

/-- 대금청산일이 분명하지 아니한 경우(제1호).
1989. 1. 1.~2001. 12. 31.: 잔금지급약정일. 약정일부터 등기접수일까지 1월을 넘거나 (1989. 8. 1.~) 약정일이 확인되지 않으면 등기접수일.
2002. 1. 1.~: 등기접수일(영 제17456호 부칙 제9조: 취득시기는 그 뒤 취득분부터, 양도시기는 그 뒤 양도분부터). -/
def unclearRule (f : Facts) : Res :=
  if contractKey f < 19890101 then regCauseRule f
  else if (if f.acquisition == some true then f.reg.getD f.date else f.date) ≥ 20020101 then mk .registration f.reg
  else match f.balanceDue with
    | some b =>
      (match f.reg with
       | some r => if r > addMonth b then mk .registration (some r) else mk .balanceDue (some b)
       | none => mk .balanceDue (some b))
    | none => if contractKey f ≥ 19890801 then mk .registration f.reg else unknown

/-- 원칙(대금청산일)과 제1호·제2호. -/
def general (f : Facts) : Res :=
  if regFirst f then (if contractKey f < 19890101 then regCauseRule f else mk .registration f.reg)
  else match f.paid with
    | some p => mk .payment (some p)
    | none => if f.payUnclear == some true then unclearRule f else mk .payment none

/-- 완성·확정되지 아니한 자산(구 영 제53조 제2항, 영 제162조 제2항 → 제1항 제8호):
대금청산일까지 완성·확정되지 않았으면 완성·확정된 날, 그 전에 완성·확정되었으면 원칙대로. -/
def withUnfinished (f : Facts) (r : Res) : Res :=
  if f.unfinished == some true then
    match f.completion, r.date with
    | some c, some d => if c > d then mk .completion (some c) else r
    | c, _ => mk .completion c
  else r

/-- 장기할부(연불)조건의 기산일. ~1993: 인도일. 1994~: 첫회 부불금 지급일. 2000. 4. 3.~: 등기접수일·인도일·사용수익일 중 빠른 날. -/
def instStart (f : Facts) : Option Nat :=
  if f.date < 19940101 then f.delivery
  else if f.date < 20000403 then f.firstPart
  else (earliest [(.registration, f.reg), (.delivery, f.delivery)]).date

/-- 최종 지급기일. `calibrated`는 계약 당시 확정된 기일만 본다: 기일이 확정되지 않았으면 장기할부가 아니고(2013두2037),
실제 지급이 앞당겨지거나 늦어져도 약정 기일로 본다(98두9639, 2013두2037).
`literal`은 조문이 "지급일"이라고 한 시기(1996. 1. 1.~2000. 4. 2. 규칙 제78조 제3항)에는 실제 청산일을 먼저 보고, 약정 기일이 없으면 실제 청산일로 채운다. -/
def instDue (calibrated : Bool) (f : Facts) : Option Nat :=
  if calibrated then (if f.dueFixed == some false then none else f.lastDue)
  else if 19960101 ≤ f.date && f.date < 20000403 then (match f.paid with | some p => some p | none => f.lastDue)
  else (match f.lastDue with | some d => some d | none => f.paid)

/-- 장기할부조건(연불조건)인가. 횟수: ~1999. 5. 6. 3회 이상, 그 뒤 2회 이상. 기간: ~1993 2년 이상, 그 뒤 1년 이상.
(구 영 제108조, 규칙 제78조 제3항) -/
def installment (calibrated : Bool) (f : Facts) : Bool :=
  match f.nInst, instStart f, instDue calibrated f with
  | some n, some s, some d =>
    decide (n ≥ (if f.date < 19990507 then 3 else 2)) && decide (d ≥ addYears s (if f.date < 19940101 then 2 else 1))
  | _, _, _ => false

/-- 장기할부조건의 시기(제3호). ~1999: 첫회 부불금 지급일(1994~: 그 전에 등기하면 등기접수일).
2000. 1. 1.~: 등기접수일·인도일·사용수익일 중 빠른 날. 다만 종전 규정으로 이미 시기가 도래한 것은 종전 규정(영 제16664호 부칙 제7조 제3항). -/
def instRes (f : Facts) : Res :=
  let old := match f.firstPart with
    | some p => decide (p < 20000101)
    | none => decide (f.date < 20000101)
  if old then
    match f.firstPart, f.reg with
    | some p, some r => if f.date ≥ 19940101 && r < p then mk .registration (some r) else mk .firstPart (some p)
    | p, _ => mk .firstPart p
  else earliest [(.registration, f.reg), (.delivery, f.delivery)]

/-- 자기가 건설한 건축물(제4호): 사용승인서(준공검사필증) 교부일. 그 전에 사실상 사용하거나 임시사용승인을 받으면 그 날.
허가 없이 지은 건축물은 사실상 사용일. -/
def builtRes (f : Facts) : Res :=
  if f.noPermit == some true then mk .use f.use
  else match f.completion, f.use with
    | some c, some u => if u < c then mk .use (some u) else mk .completion (some c)
    | none, some u => mk .use (some u)
    | c, none => mk .completion c

/-- 매매 등: 장기할부조건이면 제3호, 아니면 원칙과 미완성 자산 규정. -/
def saleRes (calibrated : Bool) (f : Facts) : Res :=
  if installment calibrated f then instRes f else withUnfinished f (general f)

/-- 수용. 2010. 2. 18.~ 양도분: 대금청산일·수용개시일·등기접수일 중 빠른 날(제7호).
2015. 2. 3.~ 양도분: 소유권 소송으로 보상금이 공탁되면 판결 확정일(제7호 단서).
그 전에는 특칙이 없어 원칙과 제2호를 그대로 적용한다(2000두6282, 2004두6914).
`calibrated`는 단서 신설 전에도 소유권 다툼으로 공탁된 보상금은 판결 확정일에 귀속한다고 본다(2010두22597). -/
def expRes (calibrated : Bool) (f : Facts) : Res :=
  if f.ownershipDispute == some true && (calibrated || f.date ≥ 20150203) then mk .suitFinal f.suitFinal
  else if f.date ≥ 20100218 then
    earliest [(.payment, f.paid), (.expropriationStart, f.expStart), (.registration, f.reg)]
  else general f

/-- 조합원공급분 주택(`calibrated`): 자기가 건설한 건축물과 같이 사용승인일(2007두146).
다만 분양대금 청산이 그 뒤면 청산일에 사실상 소유권을 취득한다(2009두6537). -/
def memberRes (f : Facts) : Res :=
  let b := builtRes f
  match b.date, f.paid with
  | some d, some p => if p > d then mk .payment (some p) else b
  | _, _ => b

/-- 1982. 12. 31. 이전 양도(구 법 제27조, 구 영 제53조): 계약금 외 대가의 일부를 영수한 날.
법인 현물출자는 계약일. 자기 건설은 건설 완료일, 상속·증여는 상속개시일·증여받은 날, 미완성 자산은 완성일, 환지는 환지 전 취득일. -/
def oldRes (f : Facts) : Res :=
  match f.txn with
  | some .inheritance => mk .succession f.succession
  | some .gift => mk .succession f.succession
  | some .selfBuilt => mk .completion f.completion
  | some .corpContribution => mk .contract f.contract
  | some .replotting => mk .priorAcq f.priorAcq
  | _ => withUnfinished f (mk .firstPart f.firstPart)

/-- 법령상 시기. -/
def timing (calibrated : Bool) (f : Facts) : Res :=
  if f.date < 19830101 then oldRes f
  else match f.txn with
    | some .inheritance => mk .succession f.succession
    | some .gift => mk .succession f.succession
    | some .replotting => mk .priorAcq f.priorAcq
    | some .selfBuilt => builtRes f
    -- 점유취득시효(제6호, 1999. 1. 1.~): 점유 개시일
    | some .adversePossession => if f.date ≥ 19990101 then mk .effect f.effect else unknown
    | some .expropriation => expRes calibrated f
    -- 법인 현물출자: 대금청산일에 상응하는 설립등기일 (98두7558)
    | some .corpContribution => if calibrated then mk .effect f.effect else saleRes calibrated f
    -- 조합 현물출자: 출자를 이행한 때 (2000두5852)
    | some .partnershipContribution => if calibrated then mk .effect f.effect else saleRes calibrated f
    -- 교환: 교환으로 취득하는 자산의 실질적 처분권을 취득한 때 (2008두5650)
    | some .exchange => if calibrated then mk .effect f.effect else saleRes calibrated f
    -- 재산분할: 상대방의 최초 취득시 (2002두6422). 문언에는 특칙이 없어 등기접수일
    | some .propertyDivision => if calibrated then mk .priorAcq f.priorAcq else mk .registration f.reg
    -- 대가 없는 법률상 귀속: 소유권이전등기일 (98두5279). 문언은 '대금청산일 불분명'
    | some .noConsideration => if calibrated then mk .registration f.reg else unclearRule f
    | some .memberHousing => if calibrated then memberRes f else saleRes calibrated f
    -- 경매(대금 완납일, 2009두2733), 협의취득, 그 밖의 유상 이전은 매매와 같다
    | _ => saleRes calibrated f

def sideOf (d cutoff : Nat) : Side := if d < cutoff then .before else .onOrAfter

/-- 계산한 시기와 처분의 전제를 견준다.
기준일이 있으면 같은 쪽인지만 본다(날짜가 달라도 결론에 영향이 없으면 적법, 98두7558).
기준일이 없으면 날짜가 같아야 하고, 날짜를 모르면 기준 사건이 같아야 한다. -/
def compare (r : Res) (f : Facts) : Verdict :=
  match r.date, f.cutoff, f.taxSide with
  | some d, some k, some s => if sideOf d k = s then .lawful else .unlawful
  | _, _, _ =>
    match r.date, f.taxDate with
    | some d, some t => if d = t then .lawful else .unlawful
    | _, _ =>
      match r.basis, f.taxBasis with
      | some b, some tb => if b = tb then .lawful else .unlawful
      | _, _ => .undetermined

def judgeWith (calibrated : Bool) (f : Facts) : Verdict := compare (timing calibrated f) f

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.PIT.TransferDate

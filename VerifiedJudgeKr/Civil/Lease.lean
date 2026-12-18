import VerifiedJudgeKr.Basic

/-!
# 주택임대차 대항력·우선변제권·소액임차인 최우선변제 (주택임대차보호법 제3조·제3조의2·제8조)

조문 원문은 `data/statutes/주택임대차보호법/`, 버전표는 `docs/lease3/versions.md`.

- 대항력(제3조, 1981~): 주택 인도 + 주민등록, 그 다음 날부터 제3자에게 효력. 경락인에게 대항하려면 경매로 소멸하는 최선순위 권리보다 앞서야 한다.
- 우선변제(제3조의2, 1989. 12. 30. 법률 제4188호): 대항요건 + 확정일자.
- 최우선변제(제8조, 1984. 1. 1. 법률 제3682호): 경매신청 등기 전 대항요건을 갖춘 소액임차인. 소액 기준은 최선순위 담보물권 설정일의 시행령 단계(K1~K12)와 지역으로 정한다.

결론 `lawful` = 임차인이 그 권리를 주장할 수 있음, `unlawful` = 없음, `undetermined`. 판결이 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
-/

namespace VJK.Civil.Lease

inductive Kind | opposability | priority | small
  deriving Repr, DecidableEq

inductive Region | seoul | overcrowded | metroCity | other
  deriving Repr, DecidableEq

structure Facts where
  /-- small: 최선순위 담보물권 설정일, 그 밖: 대항요건 구비일. 없으면 선고일. -/
  date : Nat
  kind : Kind
  region : Option Region := none
  deposit : Option Nat := none
  genuine : Option Bool := none
  delivered : Option Bool := none
  registration : Option Bool := none
  maintained : Option Bool := none
  beforeSenior : Option Bool := none
  fixedDate : Option Bool := none
  claimFiled : Option Bool := none
  smallByCourt : Option Bool := none
  beforeAuction : Option Bool := none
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

/-- 소액임차인 보증금 상한(원). 시행령 단계(담보물권 설정일 기준)와 지역 등급. 1984. 1. 1. 전 담보물권에는 보호 없음(법률 제3682호 부칙④).
1984. 1. 1.~6. 13.은 첫 시행령(1984. 6. 14.) 단계로 본다(가정). -/
def smallLimit (date : Nat) (r : Region) : Option Nat :=
  let big := r == .seoul || r == .metroCity
  if date < 19840101 then none
  else if date < 19871201 then some (if big then 3000000 else 2000000)
  else if date < 19900219 then some (if big then 5000000 else 4000000)
  else if date < 19951019 then some (if big then 20000000 else 15000000)
  else if date < 20010915 then some (if big then 30000000 else 20000000)
  else if date < 20100726 then
    let (a, b, c) := if date < 20080821 then (40000000, 35000000, 30000000) else (60000000, 50000000, 40000000)
    some (match r with | .seoul | .overcrowded => a | .metroCity => b | .other => c)
  else
    let (s, o, m, x) :=
      if date < 20140101 then (75000000, 65000000, 55000000, 40000000)
      else if date < 20160331 then (95000000, 80000000, 60000000, 45000000)
      else if date < 20180918 then (100000000, 80000000, 60000000, 50000000)
      else if date < 20210511 then (110000000, 100000000, 60000000, 50000000)
      else if date < 20230221 then (150000000, 130000000, 70000000, 60000000)
      else (165000000, 145000000, 85000000, 75000000)
    some (match r with | .seoul => s | .overcrowded => o | .metroCity => m | .other => x)

/-- 보증금과 지역으로 계산한 소액 해당 여부(둘 중 하나라도 없으면 `none`). -/
def smallComputed (f : Facts) : Option Bool :=
  match f.deposit, f.region with
  | some d, some r => some (match smallLimit f.date r with | some l => decide (d ≤ l) | none => false)
  | _, _ => none

/-- `literal`: 계산 가능하면 계산값, 아니면 법원 판단(없으면 다툼 없음).
`calibrated`: 법원 판단(환산 보증금·지역 분류 반영)을 먼저, 없으면 계산값. -/
def smallOk (calibrated : Bool) (f : Facts) : Option Bool :=
  if calibrated then
    (if f.smallByCourt.isSome then f.smallByCourt else given (smallComputed f))
  else
    (if (smallComputed f).isSome then smallComputed f else given f.smallByCourt)

/-- 대항요건(실체·인도·주민등록·존속). -/
def requisites (f : Facts) : List (Option Bool) :=
  [given f.genuine, given f.delivered, given f.registration, given f.maintained]

/-- `calibrated`의 우선변제: 다툼 상대가 대항요건·확정일자보다 먼저 등기된 선순위 권리면 임차인이 진다(2001다66291). -/
def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict <| andAll <| requisites f ++
    match f.kind with
    | .opposability => [given f.beforeSenior]
    | .priority => [some (decide (f.date ≥ 19891230)), given f.fixedDate, given f.claimFiled] ++
        (if calibrated then [given f.beforeSenior] else [])
    | .small => [some (decide (f.date ≥ 19840101)), given f.beforeAuction, given f.claimFiled, smallOk calibrated f]

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.Civil.Lease

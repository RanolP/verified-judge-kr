import VerifiedJudgeKr.Basic

/-!
# 증여세 과세대상 (상속세 및 증여세법 제2조·제4조)

조문 원문은 `data/statutes/상속세및증여세법/`, 버전표는 `docs/gift2/versions.md`.

2003. 12. 30. 개정(법률 제7010호, 2004. 1. 1. 시행) 전에는 민법상 증여와 법이 열거한 증여의제·예시 유형만 과세했고,
그 뒤로는 무상 이전·가치 증가를 모두 증여로 정의(포괄주의)한다.

결론은 `lawful`, `unlawful`, `undetermined`. 판결이 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
-/

namespace VJK.Gift.Scope

structure Facts where
  /-- 증여일(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  gratuitous : Option Bool := none
  civilGift : Option Bool := none
  specificRule : Option Bool := none
  specificMet : Option Bool := none
  excluded : Option Bool := none
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def or2 : Option Bool → Option Bool → Option Bool
  | some true, _ => some true
  | _, some true => some true
  | some false, some false => some false
  | _, _ => none

def toVerdict : Option Bool → Verdict
  | some true => .lawful
  | some false => .unlawful
  | none => .undetermined

def given (x : Option Bool) : Option Bool := some (x.getD true)
def givenNot (x : Option Bool) : Option Bool := some (!(x.getD false))

/-- 포괄주의 시행(법률 제7010호, 2004. 1. 1. 이후 증여분). -/
def comprehensiveFrom : Nat := 20040101

/-- 개별 규정 우선(법률 제11609호 제32조 제2호, 2013. 1. 1. 시행; 2016~ 제31조②·제4조①6호로 이어짐):
개별 규정이 정하는 유형이거나 그와 유사하면 그 규정으로 계산한다. -/
def specificPriorityFrom : Nat := 20130101

/-- 개별 규정 해당 여부: 규정이 그 유형을 정하면 그 요건 충족, 아니면 거짓.
`literal`: 판결이 요건 충족을 적지 않으면 다툼 없음(충족).
`calibrated`: 개별 규정 요건은 과세관청이 증명할 사실이라, 판결이 충족을 확인하지 않으면 충족으로 보지 않는다. -/
def specificOk (calibrated : Bool) (f : Facts) : Option Bool :=
  if f.specificRule == some true then
    (if calibrated then some (f.specificMet.getD false) else given f.specificMet)
  else some false

/-- 증여 해당 여부.
- 포괄주의 전: 민법상 증여 ∨ 개별 규정 충족. 민법상 증여 여부가 적혀 있지 않으면 무상성으로 갈음한다.
- 포괄주의 후(2004~2012): 무상 이전·가치 증가 ∨ 개별 규정 충족.
- 2013년부터 개별 규정이 그 유형을 정하면 그 규정의 요건으로만 판단한다. -/
def isGift (calibrated : Bool) (f : Facts) : Option Bool :=
  if f.date < comprehensiveFrom then
    or2 (if f.civilGift.isSome then f.civilGift else given f.gratuitous) (specificOk calibrated f)
  else if f.date ≥ specificPriorityFrom && f.specificRule == some true then specificOk calibrated f
  else or2 (given f.gratuitous) (specificOk calibrated f)

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict (and2 (isGift calibrated f) (givenNot f.excluded))

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.Gift.Scope

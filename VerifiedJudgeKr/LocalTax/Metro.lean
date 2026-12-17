import VerifiedJudgeKr.Basic

/-!
# 대도시 내 법인 부동산 취득 중과 (구 지방세법 제138조 제1항·제112조 제3항, 지방세법 제13조 제1항·제2항)

조문 원문은 `data/statutes/지방세법/`, 버전표는 `docs/metro13/versions.md`.

결론은 `heavy`(중과 적법), `notHeavy`, `undetermined`. 판결이 따로 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
-/

namespace VJK.LocalTax.Metro

inductive Tax | registration | acquisition
  deriving Repr, DecidableEq

inductive Trigger | establishment | branch | relocation | headOfficeBuild | other
  deriving Repr, DecidableEq

structure Facts where
  /-- 취득일 또는 등기일(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  tax : Option Tax := none
  trigger : Option Trigger := none
  inMetro : Option Bool := none
  recognized : Option Bool := none
  dormant : Option Bool := none
  within5y : Option Bool := none
  related : Option Bool := none
  excludedIndustry : Option Bool := none
  directUse : Option Bool := none
  justifiable : Option Bool := none
  merger : Option Bool := none
  deriving Repr

inductive Verdict | heavy | notHeavy | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def andAll (xs : List (Option Bool)) : Option Bool := xs.foldr and2 (some true)

def toVerdict : Option Bool → Verdict
  | some true => .heavy
  | some false => .notHeavy
  | none => .undetermined

def given (x : Option Bool) : Option Bool := some (x.getD true)
def givenNot (x : Option Bool) : Option Bool := some (!(x.getD false))

/-- 휴면법인 인수를 법인 설립으로 보는 규정의 시행일(버전표 참조). -/
def dormantFrom : Nat := 20100101

/-- 설립·설치·전입이 법령상 요건대로 있었는가. 휴면법인 인수는 `dormantFrom` 전에는 설립이 아니다(2007두26629). -/
def triggerOk (f : Facts) : Option Bool :=
  if f.dormant = some true && f.date < dormantFrom then some false else given f.recognized

/-- 중과 제외 업종: 제외 업종이면 직접 사용해야 예외. 직접 사용하지 못한 데 정당한 사유가 있으면 예외 유지. -/
def notExempt (f : Facts) : Option Bool :=
  match f.excludedIndustry with
  | some true => some (!(f.directUse.getD true) && !(f.justifiable.getD false))
  | _ => some true

/-- 범위. `literal`: 설립 등에 '따른' 등기이거나 그 이후 5년 이내 '일체의' 등기(시행령 제102조 제2항 문언).
`calibrated`: 5년 이내이면서 그 설립·설치·전입과 관련된 등기만(2003두7620, 2001두10974, 99두1618).
본점·주사무소 신·증축 취득세 중과는 본점 사업용 여부만 본다(2000두222). -/
def scope (calibrated : Bool) (f : Facts) : Option Bool :=
  match f.trigger with
  | some .headOfficeBuild => given f.related
  | _ =>
    if calibrated then and2 (given f.related) (given f.within5y)
    else some (f.related.getD true || f.within5y.getD true)

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict <| andAll [given f.inMetro, triggerOk f, scope calibrated f, notExempt f, givenNot f.merger]

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.LocalTax.Metro

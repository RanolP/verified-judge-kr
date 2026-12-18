import VerifiedJudgeKr.Basic

/-!
# 사치성 재산 중과 (구 지방세법 제112조 제2항·제188조, 지방세법 제13조 제5항·제111조)

조문 원문은 `data/statutes/지방세법/`, 버전표는 `docs/lux13/versions.md`.

결론은 `heavy`(중과 적법), `notHeavy`, `undetermined`. 판결이 따로 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
면적은 ㎡×100 자연수, 가액은 원. 가액 기준이 건물 시가표준액인지 주택 공시가격인지 시기마다 모호하므로(버전표 §7)
판결이 적은 `value`를 그 시기 문턱과 그대로 비교한다.
-/

namespace VJK.LocalTax.Luxury

inductive Tax | acquisition | property
  deriving Repr, DecidableEq

inductive Category | villa | golf | luxuryHouse | entertainment | ship
  deriving Repr, DecidableEq

inductive HouseType | detached | apartment
  deriving Repr, DecidableEq

structure Facts where
  /-- 취득일 또는 과세기준일(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  tax : Option Tax := none
  category : Option Category := none
  houseType : Option HouseType := none
  buildingArea : Option Nat := none
  landArea : Option Nat := none
  value : Option Nat := none
  amenity : Option Bool := none
  residential : Option Bool := none
  memberGolf : Option Bool := none
  entertainmentActual : Option Bool := none
  changeOfUse : Option Bool := none
  attachedLand : Option Bool := none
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

/-- 고급주택 가액 문턱(초과). 1975~ 1천만, 1980~ 1,500만, 1995~ 2,500만, 2004~ 3,500만, 2005. 1. 5.~ 9천만(건물),
2008~ 6억(공시가격), 2021~ 9억. -/
def houseValueLimit (date : Nat) : Nat :=
  if date < 19800101 then 10000000
  else if date < 19950101 then 15000000
  else if date < 20040101 then 25000000
  else if date < 20050105 then 35000000
  else if date < 20080101 then 90000000
  else if date < 20210101 then 600000000
  else 900000000

/-- 단독주택 면적 기준(초과): 1985년 전 100평(330.6㎡)·대지 300평(991.7㎡), 1985년부터 331㎡·662㎡. -/
def detachedAreaOk (date : Nat) (b l : Option Nat) : Option Bool :=
  let (bl, ll) := if date < 19850101 then (33060, 99170) else (33100, 66200)
  match b, l with
  | none, none => none
  | _, _ => some ((b.getD 0) > bl || (l.getD 0) > ll)

/-- 공동주택 전용면적 기준(초과): 1985~ 298㎡, 1995~ 245㎡. 1985년 전은 평 기준(70평·90평)이라 판결 면적이 없으면 판정 불가. -/
def apartmentAreaOk (date : Nat) (b : Option Nat) : Option Bool :=
  match b with
  | none => none
  | some a => some (a > (if date < 19850101 then 23140 else if date < 19950101 then 29800 else 24500))

/-- 고급주택: 면적(또는 엘리베이터·수영장 등 시설) 기준 + 가액 기준.
단독주택은 가액 기준이 1975년부터, 공동주택은 2008년부터(2007두3480: 그 전 공동주택은 가액과 무관). -/
def luxuryHouseOk (f : Facts) : Option Bool :=
  let area : Option Bool :=
    match f.houseType with
    | some .apartment => apartmentAreaOk f.date f.buildingArea
    | _ => detachedAreaOk f.date f.buildingArea f.landArea
  let physical : Option Bool :=
    match area, f.amenity with
    | some true, _ => some true
    | _, some true => some true
    | some false, some false => some false
    | some false, none => some false
    | none, _ => none
  let valueApplies := f.houseType != some .apartment || 20080101 ≤ f.date
  let val : Option Bool :=
    if valueApplies then f.value.map (fun v => decide (v > houseValueLimit f.date)) else some true
  and2 (given physical) (given val)

/-- 별장은 2023. 3. 14. 중과 대상에서 삭제(법 제19230호). 상시 주거용이면 별장이 아니다. -/
def villaOk (f : Facts) : Option Bool :=
  if 20230314 ≤ f.date then some false else givenNot f.residential

/-- 골프장: 1990. 6. 1.부터 회원제만. -/
def golfOk (f : Facts) : Option Bool :=
  and2 (if 19900601 ≤ f.date then given f.memberGolf else some true) (given f.attachedLand)

def entertainmentOk (f : Facts) : Option Bool :=
  and2 (given f.entertainmentActual) (given f.attachedLand)

/-- 용도변경 예외. `literal`: 문언상 고급주택은 1994년부터, 고급오락장은 2008년부터(취득세만).
`calibrated`: 취득 당시 곧바로 다른 용도로 쓰려 함이 명확하면 시기와 관계없이 예외(2009두23938). -/
def changeExempt (calibrated : Bool) (f : Facts) : Bool :=
  f.changeOfUse = some true &&
  (calibrated ||
    match f.category with
    | some .luxuryHouse => 19940101 ≤ f.date
    | some .entertainment => 20080101 ≤ f.date
    | _ => false)

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict <|
  if changeExempt calibrated f then some false
  else
    match f.category with
    | some .villa => villaOk f
    | some .golf => golfOk f
    | some .luxuryHouse => luxuryHouseOk f
    | some .entertainment => entertainmentOk f
    | _ => some true

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.LocalTax.Luxury

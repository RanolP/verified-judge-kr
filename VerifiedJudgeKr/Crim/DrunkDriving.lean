import VerifiedJudgeKr.Basic

/-!
# 음주운전·음주측정거부 (도로교통법 제44조·제148조의2, 구 도로교통법 제41조·제107조의2)

조문 원문은 `data/statutes/도로교통법/`, 버전표는 `docs/dui44/versions.md`.

- 음주운전: 술에 취한 상태(혈중알코올농도 기준치 이상)로 도로에서 운전. 기준치 0.05%, 2019. 6. 25.부터 0.03%.
  '운전'에 도로 외의 곳이 포함되는 시점부터는 도로 요건이 없다.
- 음주측정거부: 술에 취한 상태라고 인정할 만한 상당한 이유가 있는 운전자가 경찰공무원의 측정에 응하지 않음.

결론 `lawful` = 죄 성립(또는 처분 적법), `unlawful` = 불성립, `undetermined`. 판결이 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
-/

namespace VJK.Crim.DrunkDriving

inductive Kind | drunk | refusal
  deriving Repr, DecidableEq

structure Facts where
  /-- 운전일(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  kind : Kind
  /-- 혈중알코올농도(1/1000%, 0.052% → 52). -/
  bacMilli : Option Nat := none
  driving : Option Bool := none
  onRoad : Option Bool := none
  bacProven : Option Bool := none
  suspicion : Option Bool := none
  refused : Option Bool := none
  lawfulRequest : Option Bool := none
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

/-- 혈중알코올농도 기준치(1/1000%): 2019. 6. 25.(법률 제16037호) 전 50, 이후 30. 1989. 10. 20. 전 시행령 기준(혈액 1mL당 0.5mg)도 같은 값. -/
def threshold (date : Nat) : Nat := if date < thresholdChange then 50 else 30
where thresholdChange : Nat := 20190625

/-- '운전'에 도로 외의 곳 포함(음주운전·측정거부): 법률 제10382호 부칙 제1조 단서, 2011. 1. 24. -/
def offRoadFrom : Nat := 20110124

/-- 음주측정거부죄 신설(법률 제3346호, 1981. 4. 1.). -/
def refusalFrom : Nat := 19810401

def roadOk (f : Facts) : Option Bool :=
  if f.date ≥ offRoadFrom then some true else given f.onRoad

/-- 농도: 인정된 수치가 있으면 기준치 이상 ∧ 증명, 없으면 증명 여부. -/
def bacOk (f : Facts) : Option Bool :=
  match f.bacMilli with
  | some b => and2 (some (decide (b ≥ threshold f.date))) (given f.bacProven)
  | none => given f.bacProven

/-- `literal`: 조문 요건만. `calibrated`: 측정 요구의 적법성(위법 체포 중 요구 등)도 요구(판례). -/
def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict <| andAll <|
    [given f.driving, roadOk f] ++
    match f.kind with
    | .drunk => [bacOk f]
    | .refusal => [some (decide (f.date ≥ refusalFrom)), given f.suspicion, given f.refused] ++ (if calibrated then [given f.lawfulRequest] else [])

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.Crim.DrunkDriving

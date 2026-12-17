import VerifiedJudgeKr.Basic

/-!
# 양도가액·취득가액 산정 기준: 실지거래가액과 기준시가 (구 소득세법 제23조④·제45조①, 소득세법 제96조·제97조·제114조)

조문 원문은 `data/statutes/소득세법/`, 버전표는 `docs/pit96/versions.md`.

결론은 과세관청이 쓴 기준(`assessed`)이 `lawful`인가 `unlawful`인가, 또는 `undetermined`.
판결이 따로 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
-/

namespace VJK.PIT.Basis

inductive Basis | actual | standard
  deriving Repr, DecidableEq

structure Facts where
  /-- 양도일(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  assessed : Basis
  /-- 법령이 정한 실지거래가액 사유(단기 보유, 미등기, 투기거래, 대규모, 실가 신고가 확인된 경우 등)에 해당. -/
  decreeCase : Option Bool := none
  actualKnown : Option Bool := none
  /-- 실지거래가액 과세가 기준시가 과세보다 납세자에게 유리하거나 같음. -/
  actualFavorable : Option Bool := none
  filedActual : Option Bool := none
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def toVerdict : Option Bool → Verdict
  | some true => .lawful
  | some false => .unlawful
  | none => .undetermined

def given (x : Option Bool) : Option Bool := some (x.getD true)

/-- 전면 실지거래가액 과세 시행일(양도일 기준). 버전표 참조. -/
def allActualFrom : Nat := 20070101

/-- 헌법재판소 한정위헌(94헌바40 등)이 겨냥한 구법 시기: 1995. 12. 31. 이전 양도. -/
def oldLawUntil : Nat := 19951231

/-- 실가 과세가 그 시기에 허용되는가. -/
def actualAllowed (calibrated : Bool) (f : Facts) : Option Bool :=
  if allActualFrom ≤ f.date then given f.actualKnown
  else
    let base := and2 (given f.decreeCase) (given f.actualKnown)
    if calibrated && f.date ≤ oldLawUntil && f.actualFavorable = some false then some false else base

/-- `literal`: 2007년 전에는 기준시가 원칙, 법령상 실가 사유이고 실가가 확인될 때만 실가. 2007년부터 실가 원칙, 실가 불확인이면 기준시가 등 추계.
`calibrated`: 구법 시기 실가 과세가 납세자에게 불리하면 허용되지 않고(한정위헌), 기준시가 과세라도 실가가 확인되고
실가가 더 유리하면 실가 양도차익을 넘을 수 없다(2001두5026). -/
def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict <|
  match f.assessed with
  | .actual => actualAllowed calibrated f
  | .standard =>
    if calibrated && f.actualKnown = some true && f.actualFavorable = some true then some false
    else
      match actualAllowed calibrated f with
      | some true => if f.decreeCase = some true || allActualFrom ≤ f.date then
                       (if f.actualKnown = some true then some false else some true)
                     else some true
      | _ => some true

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.PIT.Basis

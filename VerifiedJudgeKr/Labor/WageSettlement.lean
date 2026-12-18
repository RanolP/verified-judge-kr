import VerifiedJudgeKr.Basic

/-!
# 금품 청산 (근로기준법 제36조, 구 근로기준법(1953년법) 제30조, 근로자퇴직급여 보장법 제9조)

조문 원문은 `data/statutes/근로기준법/`, `data/statutes/근로자퇴직급여보장법/`, 버전표는 `docs/wage36/versions.md`.

- 사용자는 근로자가 사망·퇴직하면 지급사유 발생일부터 14일 이내에 임금·보상금 등 일체의 금품(퇴직금 포함)을 지급해야 한다.
  특별한 사정이 있으면 당사자 합의로 기일을 연장할 수 있다.
- 1980. 12. 31.(법률 제3349호) 전 구법: 권리자가 청산을 요구한 때부터 14일(1961. 12. 4. 전은 7일).
- 반의사불벌: 근로기준법 위반은 2005. 7. 1.(법률 제7465호)부터 2026. 10. 8.(법률 제21533호, 제109조② 삭제) 전까지,
  퇴직급여법 위반은 2012. 7. 26.(법률 제10967호, 제44조 단서)부터. 2005~2012년 구 제31조에는 반의사불벌이 없었다.

결론 `lawful` = 죄 성립·처벌 가능, `unlawful` = 불성립 또는 공소기각, `undetermined`. 판결이 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
-/

namespace VJK.Labor.WageSettlement

inductive Kind | wage | severance
  deriving Repr, DecidableEq

structure Facts where
  /-- 지급사유 발생일(퇴직일, YYYYMMDD), 없으면 선고일. -/
  date : Nat
  kind : Kind
  employee : Option Bool := none
  employer : Option Bool := none
  retired : Option Bool := none
  demanded : Option Bool := none
  unpaid : Option Bool := none
  extension : Option Bool := none
  disputeGround : Option Bool := none
  unavoidable : Option Bool := none
  noPunishWish : Option Bool := none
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
def givenNot (x : Option Bool) : Option Bool := some (!(x.getD false))

/-- 지급사유 발생일 기준 14일(법률 제3349호, 1980. 12. 31.). 그 전에는 청산 요구가 있어야 기간이 진행한다. -/
def noDemandFrom : Nat := 19801231

/-- 반의사불벌 기간. -/
def noPunishWage : Nat × Nat := (20050701, 20261008)
def noPunishSeverance : Nat := 20120726

def noPunishApplies (f : Facts) : Bool :=
  match f.kind with
  | .wage => noPunishWage.1 ≤ f.date && f.date < noPunishWage.2
  | .severance => noPunishSeverance ≤ f.date

/-- `literal`: 조문 요건 + 반의사불벌. `calibrated`: 판례의 고의 부정(지급의무 존부를 다툴 만한 근거)과 책임조각(불가피한 사정)도 반영. -/
def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict <| andAll <|
    [given f.employee, given f.employer, given f.retired, given f.unpaid, givenNot f.extension,
     if f.date < noDemandFrom then given f.demanded else some true,
     if noPunishApplies f then givenNot f.noPunishWish else some true] ++
    (if calibrated then [givenNot f.disputeGround, givenNot f.unavoidable] else [])

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.Labor.WageSettlement

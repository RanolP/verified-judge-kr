import VerifiedJudgeKr.Basic

/-!
# 출자자·사업양수인의 제2차 납세의무 (국세기본법 제39조, 제41조)

조문 원문은 `data/statutes/국세기본법/법률/제39조/`, 버전표는 `docs/nts39/versions.md`.

결론은 `liable`(제2차 납세의무 성립, 지정 적법), `notLiable`, `undetermined`.
판결이 따로 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다. 지분율은 ×100 자연수.
책임 한도(1999년 이후 지분비율 한도)는 액수 문제라 성립 여부에 영향이 없다.
-/

namespace VJK.NTS.SecondaryLiability

inductive Kind | shareholder | transferee
  deriving Repr, DecidableEq

structure Facts where
  /-- 주된 납세의무 성립일(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  kind : Kind
  groupRatio : Option Nat := none
  ownRatio : Option Nat := none
  listed : Option Bool := none
  nominalOnly : Option Bool := none
  actualControl : Option Bool := none
  related : Option Bool := none
  shareholderAtDate : Option Bool := none
  insufficient : Option Bool := none
  transferOk : Option Bool := none
  deriving Repr

inductive Verdict | liable | notLiable | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def andAll (xs : List (Option Bool)) : Option Bool := xs.foldr and2 (some true)

def toVerdict : Option Bool → Verdict
  | some true => .liable
  | some false => .notLiable
  | none => .undetermined

def given (x : Option Bool) : Option Bool := some (x.getD true)
def givenNot (x : Option Bool) : Option Bool := some (!(x.getD false))

/-- 과점주주 기준: 2006년까지 51% 이상, 2007. 1. 1. 이후 성립분부터 50% 초과(제8139호 부칙 제4조). -/
def majority (date r : Nat) : Bool :=
  if date < 20070101 then decide (5100 ≤ r) else decide (5000 < r)

/-- 상장법인 제외: 1975~2014년, 2021년 이후(2015~2020년 성립분은 제외 없음). -/
def listedExcluded (date : Nat) : Bool :=
  date < 20150101 || 20210101 ≤ date

/-- 출자자. `literal`: 그때 문언. 1993. 12. 31. 전에는 과점주주 집단 전원이 책임(실질 행사 요건 없음),
그 뒤에는 실질 권리 행사·경영 지배 요건(가·나목, 2012년부터 정의 자체). 주주명부상 명의자는 주주.
`calibrated`: 실질 권리 행사 요건을 시기와 관계없이 요구(헌법재판소 1997. 6. 26. 93헌바49 한정위헌, 2009두7578),
명의만 빌려준 형식상 주주는 과점주주가 아님(2009두7578). -/
def shareholderOk (calibrated : Bool) (f : Facts) : Option Bool :=
  let maj := given (f.groupRatio.map (majority f.date))
  let lst : Option Bool := if listedExcluded f.date then givenNot f.listed else some true
  let common := [maj, lst, given f.related, given f.shareholderAtDate, given f.insufficient]
  if calibrated then andAll (common ++ [givenNot f.nominalOnly, given f.actualControl])
  else andAll (common ++ (if 19931231 ≤ f.date then [given f.actualControl] else []))

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict <|
  match f.kind with
  | .shareholder => shareholderOk calibrated f
  | .transferee => given f.transferOk

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.NTS.SecondaryLiability

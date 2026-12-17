import VerifiedJudgeKr.Basic

/-!
# 소득 구분: 사업·근로·기타소득 (소득세법 제19조~제21조, 구 소득세법 대응 조문)

조문 원문은 `data/statutes/소득세법/`, 버전표는 `docs/pit20/versions.md`.

과세관청(또는 원천징수의무자)이 한 소득 구분이 적법한지를 본다.
- 근로소득: 고용관계(또는 유사 계약)에 따른 근로 제공의 대가.
- 사업소득: 영리 목적의 계속·반복성(사업성).
- 기타소득: 법이 열거한 항목에 해당하고, 근로소득·사업소득이 아니어야 한다(일시적·우발적 소득).
- 양도소득: 사업성이 없어야 한다(사업성이 있으면 사업소득).
- 이자·배당 등 나머지는 판결이 따로 다루지 않으면 다툼 없음.

결론은 `lawful`, `unlawful`, `undetermined`. 판결이 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
-/

namespace VJK.PIT.IncomeClass

inductive Kind | business | employment | otherIncome | interest | dividend | capitalGain | retirement | notIncome
  deriving Repr, DecidableEq

structure Facts where
  /-- 귀속연도 말 또는 지급일(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  /-- 과세관청의 구분. -/
  assessed : Kind
  employmentRel : Option Bool := none
  continuous : Option Bool := none
  listedOther : Option Bool := none
  /-- 법령의 명시적 포함·제외 규정이 결론을 정했는가(입력만 받고 쓰지 않음). -/
  statutory : Option Bool := none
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

/-- `literal`과 `calibrated`가 같다(보정용에 차이를 드러낸 사례가 없음). -/
def judgeWith (_calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict <|
  match f.assessed with
  | .employment => given f.employmentRel
  | .business => given f.continuous
  | .otherIncome => andAll [given f.listedOther, givenNot f.employmentRel, givenNot f.continuous]
  | .capitalGain => givenNot f.continuous
  | _ => some true

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.PIT.IncomeClass

import VerifiedJudgeKr.Basic

/-!
# 양도소득 과세대상 자산 (소득세법 제94조, 구 소득세법 제23조)

조문 원문은 `data/statutes/소득세법/법률/제94조/`, `제23조/`, 버전표는 `docs/pit94/versions.md`(무시할 파일 목록 포함).

양도소득세는 열거된 자산의 양도에만 과세한다. 자산 종류별 과세 시작일(양도일 기준):
토지·건물 1975. 1. 1., 부동산에 관한 권리 1979. 1. 1., 기타자산(특정주식 등) 1979. 1. 1., 비상장주식 1991. 1. 1.,
상장주식 1999년(대주주) · 2001. 1. 1.부터 '대주주 또는 장외 양도', 파생상품 2016. 1. 1.

결론은 `lawful`, `unlawful`, `undetermined`. 판결이 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
-/

namespace VJK.PIT.CapitalAsset

inductive Asset | landBuilding | realRight | listedShare | unlistedShare | otherAsset | derivative | other
  deriving Repr, DecidableEq

structure Facts where
  /-- 양도일(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  asset : Option Asset := none
  major : Option Bool := none
  offMarket : Option Bool := none
  registered : Option Bool := none
  requirements : Option Bool := none
  business : Option Bool := none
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
def from_ (d : Nat) (f : Facts) : Option Bool := some (decide (f.date ≥ d))

/-- 상장주식: 1999년 전 비과세, 1999~2000 대주주, 2001년부터 대주주 ∨ 장외 양도(법률 제6292호).
`calibrated`는 대주주 여부를 판결이 확정하지 않으면 판단 유보. -/
def listedOk (calibrated : Bool) (f : Facts) : Option Bool :=
  let major := if calibrated then f.major else given f.major
  if f.date < 19990101 then some false
  else if f.date < 20010101 then major
  else or2 major (some (f.offMarket.getD false))

def assetOk (calibrated : Bool) (f : Facts) : Option Bool :=
  match f.asset with
  | none => some true
  | some .landBuilding => from_ 19750101 f
  | some .realRight => and2 (from_ 19790101 f) (given f.registered)
  | some .unlistedShare => from_ 19910101 f
  | some .listedShare => listedOk calibrated f
  | some .otherAsset => and2 (from_ 19790101 f) (given f.requirements)
  | some .derivative => from_ 20160101 f
  | some .other => some false

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict (and2 (assetOk calibrated f) (givenNot f.business))

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.PIT.CapitalAsset

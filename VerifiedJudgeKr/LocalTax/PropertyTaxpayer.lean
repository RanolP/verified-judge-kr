import VerifiedJudgeKr.Basic

/-!
# 재산세(구 종합토지세 포함) 납세의무자 (구 지방세법 제182조·제183조·제234조의9, 2011. 1. 1. 이후 지방세법 제107조)

조문 원문은 `data/statutes/지방세법/법률/제107조/` 등, 버전표는 `docs/prop107/versions.md`.

과세기준일 현재 이 사람이 그 재산의 납세의무자인지 가린다. 결론은 `liable`, `notLiable`, `undetermined`.
-/

namespace VJK.LocalTax.PropertyTaxpayer

inductive Role
  | registeredOwner | buyer | seller | trustee | truster | nomineeHolder | nomineeTruster | heir | user | other
  deriving Repr, DecidableEq

structure Facts where
  /-- 과세기준일(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  role : Option Role := none
  registeredOwner : Option Bool := none
  actualOwner : Option Bool := none
  paid : Option Bool := none
  trust : Option Bool := none
  reported : Option Bool := none
  ownerUnknown : Option Bool := none
  inheritanceUnregistered : Option Bool := none
  deriving Repr

inductive Verdict | liable | notLiable | undetermined
  deriving DecidableEq, Repr

def toVerdict : Option Bool → Verdict
  | some true => .liable
  | some false => .notLiable
  | none => .undetermined

inductive TrustRule | general | truster | trustee
  deriving DecidableEq, Repr

/-- 신탁재산 납세의무자(과세기준일 기준): 1994. 5. 1.~2013년 위탁자(제4611호), 2014~2020년 수탁자(제12153호),
2021년부터 위탁자(제17769호). 그 전에는 특칙 없음. -/
def trustRule (date : Nat) : TrustRule :=
  if date < 19940501 then .general
  else if date < 20140101 then .truster
  else if date < 20210101 then .trustee
  else .truster

/-- 일반 원칙: 사실상 소유자. 상속 미등기·미신고는 주된 상속자, 귀속 불분명은 사용자, 공부상 소유자는 변동 미신고 시 의제
(2005년 전 건물 재산세는 대장 등재자가 원칙). 대금 미지급 매수인은 사실상 소유자가 아니다(2013두15675). -/
def general (f : Facts) : Option Bool :=
  match f.actualOwner with
  | some b => some b
  | none =>
    if f.role = some .heir ∧ f.inheritanceUnregistered = some true then some true
    else if f.role = some .user ∧ f.ownerUnknown = some true then some true
    else if f.registeredOwner = some true ∨ f.role = some .registeredOwner then some true
    else if f.role = some .buyer ∧ f.paid = some false then some false
    else none

/-- `literal`: 신탁재산이면 시기별 특칙(위탁자 또는 수탁자)만 납세의무자.
`calibrated`: 위탁자 특칙은 신탁등기가 된 신탁재산에만 적용되므로, 위탁자 특칙 시기라도 수탁자는 일반 원칙에 따른다
(2004두8767: 신탁등기 없는 수탁자 명의 재산은 수탁자). 판결이 적지 않은 수탁자의 소유 사실은 다툼 없는 것으로 본다. -/
def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict <|
  if f.trust = some true ∧ (f.role = some .truster ∨ f.role = some .trustee) then
    match trustRule f.date with
    | .general => general f
    | .truster =>
      if f.role = some .truster then some true
      else if calibrated then some ((general f).getD true) else some false
    | .trustee => some (f.role = some .trustee)
  else general f

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.LocalTax.PropertyTaxpayer

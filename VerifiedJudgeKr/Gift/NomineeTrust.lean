import VerifiedJudgeKr.Basic

/-!
# 명의신탁재산의 증여의제 (상속세및증여세법 제45조의2; 1997~1998 제43조, 1999~2003 제41조의2; 그 전 상속세법 제32조의2)

조문 원문은 `data/statutes/상속세및증여세법/법률/`, 버전표는 `docs/gift45/versions.md`.

명의자 앞으로 한 명의개서·등기(또는 명의개서 해태)가 증여로 의제되는지 가린다. 결론은 `deemed`, `notDeemed`, `undetermined`.
증여재산가액, 납세의무자, 부과제척기간은 다루지 않는다.
-/

namespace VJK.Gift.NomineeTrust

inductive Property
  /-- 주식·출자지분. -/
  | stock
  /-- 토지·건물. -/
  | realEstate
  /-- 그 밖에 권리의 이전·행사에 등기등이 필요한 재산. -/
  | otherRegistered
  /-- 등기등이 필요 없는 재산(예금 등). -/
  | unregistered
  deriving Repr

structure Facts where
  /-- 증여의제일(명의개서·등기일, 해태형은 의제일). -/
  date : Option Date := none
  property : Property := .stock
  /-- 명의자 앞으로 주주명부 명의개서·등기가 되었는가. 증권계좌부·주식등변동상황명세서 기재만으로는 아니다. -/
  registered : Option Bool := some true
  /-- 실제소유자와 명의자가 다른가(과세관청이 증명). -/
  ownerDiffers : Option Bool := some true
  /-- 명의자와의 합의·의사소통(명의도용이면 false). -/
  agreement : Option Bool := some true
  /-- 조세회피목적이 없었다는 점이 증명되었는가의 반대: `some false`는 목적 없음이 증명됨, `some true`는 목적 있음,
  `none`은 법원 판단이 없거나 증명 부족(추정 유지). -/
  avoidance : Option Bool := none
  /-- 기존 명의신탁 주식에 기해 무상주가 지분비율대로 배정되는 등 같은 명의신탁 관계 안의 변형인가. -/
  sameTrustRelation : Bool := false
  /-- 증여세 신고기한(3개월) 안에 명의신탁을 해지·반환했는가(제31조 제4항). -/
  returnedInTime : Bool := false
  /-- 1997~1998년 실명전환 유예기간 안에 실제소유자 명의로 전환했는가(1996. 12. 30. 제정법 제43조 제1항 제2호). -/
  realNameConverted : Bool := false
  deriving Repr

inductive Verdict | deemed | notDeemed | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def andAll (xs : List (Option Bool)) : Option Bool := xs.foldr and2 (some true)

def toVerdict : Option Bool → Verdict
  | some true => .deemed
  | some false => .notDeemed
  | none => .undetermined

/-- 대상 재산. 1997. 1. 1. 시행 제정법부터 토지·건물을 제외한다(부동산실명법 대상). 그 전 상속세법 시기는
조문 자료가 없어 부동산은 미정으로 둔다. -/
def targetProperty (f : Facts) : Option Bool :=
  match f.property with
  | .stock | .otherRegistered => some true
  | .unregistered => some false
  | .realEstate =>
    match f.date with
    | some d => if d ≥ 19970101 then some false else none
    | none => none

/-- 조세회피목적은 추정된다. 목적이 없었음이 증명되어야(`some false`) 증여의제를 벗어난다. -/
def avoidanceOk (f : Facts) : Option Bool :=
  match f.avoidance with
  | some false => some false
  | _ => some true

/-- 실명전환 특례: 1997. 1. 1.~1998. 12. 31. 시행 제정법에만 있다. -/
def conversionOk (f : Facts) : Bool :=
  !(f.realNameConverted && f.date.any (fun d => decide (d ≥ 19970101 ∧ d ≤ 19981231)))

/-- `literal`: 조문 문언. `calibrated`: 같은 명의신탁 관계 안의 무상주 등은 새 명의신탁이 아니고(2004두11220, 2009두21352),
신고기한 내 반환은 증여재산 반환 규정으로 과세하지 않는다(2011두8765). -/
def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict <| andAll
    [ targetProperty f
    , f.registered
    , f.ownerDiffers
    , f.agreement
    , avoidanceOk f
    , some (conversionOk f)
    , some !(calibrated && f.sameTrustRelation)
    , some !(calibrated && f.returnedInTime) ]

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.Gift.NomineeTrust

import VerifiedJudgeKr.Basic

/-!
# 국세 부과제척기간 (국세기본법 제26조의2)

조문 원문은 `data/statutes/국세기본법/법률/제26조의2/`, 버전별 결정목록은 `docs/nts26/versions.md`.

부과제척기간이 지난 뒤에 한 부과처분은 무효다. 이 모듈은 기간의 길이(세목, 부정행위, 무신고, 역외거래),
기산일('부과할 수 있는 날'), 제2항 쟁송 특례(결정·판결 확정 후 1년)로 부과처분이 기간 안인지 가린다.

버전 선택: 제1항 개정 부칙은 모두 "이 법 시행 후 (최초로) 국세를 부과할 수 있는 날이 개시되는 분부터 적용"이므로
기산일로 버전을 고른다(부칙 제4277호 제2조, 제4672호 제2조, 제4810호 제3조, 제12848호 제4조).
-/

namespace VJK.NTS.Limitation

/-- 세목 구분. 1995. 1. 1. 전 기산분은 법률이 세목을 열거했다. 이 모듈은 열거 세목(소득·법인·부가가치세 등,
원천징수분 포함)과 상속세·증여세만 다룬다. -/
inductive TaxKind
  | general
  | inheritGift
  deriving DecidableEq, Repr

/-- 제2항 제1호 쟁송 특례 사실. -/
structure LitigationRule where
  /-- 결정·판결 확정일. 모르면 `none`. -/
  finalized : Option Date
  /-- 그 결정·판결에 따른 처분인가(판결이 다룬 처분의 경정·재처분). -/
  followsDecision : Bool
  /-- 같은 납세자인가(판결 당사자). -/
  sameTaxpayer : Bool
  /-- 같은 과세단위(세목·과세기간)인가. -/
  sameUnit : Bool
  /-- 날짜가 판결문에 없을 때 법원이 밝힌 "확정일부터 1년 안" 여부. -/
  withinYear : Option Bool := none
  deriving Repr

structure Facts where
  kind : TaxKind
  /-- 부과할 수 있는 날(기산일): 원칙적으로 과세표준 신고기한 다음 날(시행령 제12조의3). -/
  start : Option Date := none
  /-- 부과처분(납세고지)일. -/
  assessed : Option Date := none
  /-- 날짜를 모를 때 판결문이 밝힌 경과 연수 구간 `[lo, hi)`: 기산일부터 `lo`년이 지났고 `hi`년은 지나지 않았다. -/
  elapsed : Option (Nat × Nat) := none
  /-- 법정신고기한 안에 과세표준신고서를 냈는가. -/
  filed : Option Bool := none
  /-- 과세표준 신고의무가 없는 경우(연말정산으로 확정된 근로소득만 있는 자, 소득처분 금액만 있는 자 등). -/
  filingExempt : Bool := false
  /-- 사기 기타 부정한 행위. -/
  fraud : Option Bool := none
  /-- 국제거래(2015~)·역외거래(2019~). -/
  offshore : Bool := false
  /-- 상속세·증여세에서 대통령령이 정하는 허위·누락신고(1991~1993, 1995~). -/
  falseReturn : Bool := false
  litigation : Option LitigationRule := none
  deriving Repr

inductive Verdict | expired | withinPeriod | undetermined
  deriving DecidableEq, Repr

/-! ## 기간 -/

/-- 무신고 여부. 신고의무가 없으면 무신고가 아니다(calibrated). -/
def nonFiling (f : Facts) (calibrated : Bool) : Option Bool :=
  if calibrated && f.filingExempt then some false else f.filed.map (!·)

/-- 기간(년) 후보. 사실이 확정되지 않으면 가능한 값을 모두 낸다. `none`은 이 모듈이 기간을 모르는 버전(1985년 전). -/
def periodsAt (start : Date) (k : TaxKind) (fraud nonfile : Bool) (falseRet offshore : Bool) : Option Nat :=
  if start < 19850101 then none
  else match k with
  | .general =>
    if start < 19950101 then some 5
    else if fraud then some (if offshore && start ≥ 20150101 then 15 else 10)
    else if nonfile then some (if offshore && start ≥ 20190101 then 10 else 7)
    else some (if offshore && start ≥ 20190101 then 7 else 5)
  | .inheritGift =>
    if start < 19910101 then some 5
    else if start < 19931231 then some (if nonfile || falseRet then 10 else 5)
    else if start < 19950101 then some 10
    else some (if fraud || nonfile || falseRet then 15 else 10)

def bools : Option Bool → List Bool
  | some b => [b]
  | none => [false, true]

/-- 가능한 기간 목록(사실이 미정이면 여럿). -/
def periods (f : Facts) (start : Date) (calibrated : Bool) : List (Option Nat) :=
  (bools f.fraud).flatMap fun fr =>
  (bools (nonFiling f calibrated)).map fun nf =>
    periodsAt start f.kind fr nf f.falseReturn f.offshore

/-! ## 기간 안 여부 -/

/-- 기간 `y`년 안에 부과했는가. 만료일은 기산일부터 `y`년이 되는 날의 전날이므로 `assessed < start + y년`. -/
def withinYears (f : Facts) (y : Nat) : Option Bool :=
  match f.start, f.assessed, f.elapsed with
  | some s, some a, _ => some (decide (a < s + 10000 * y))
  | _, _, some (lo, hi) => if hi ≤ y then some true else if lo ≥ y then some false else none
  | _, _, _ => none

/-- 모든 후보 기간에서 같은 답이면 그 답. -/
def agree : List (Option Bool) → Option Bool
  | [] => none
  | x :: xs => if xs.all (· == x) then x else none

def baseWithin (f : Facts) (calibrated : Bool) : Option Bool :=
  let ps := match f.start with
    | some s => periods f s calibrated
    -- 기산일을 모르면 버전도 모른다. 판결문이 밝힌 기간 계산의 전제(1995년 이후 구조)를 쓴다.
    | none => periods f 19950101 calibrated
  agree (ps.map fun p => p.bind (withinYears f))

/-- 제2항 제1호: 결정·판결 확정일부터 1년 안에 "그 결정·판결에 따라" 한 처분.
`literal`은 문언대로 '따른 처분'만 보고, `calibrated`는 판례가 더한 인적·물적 범위(같은 납세자, 같은 과세단위)를 본다
(2004두11459, 2012두6636, 2007두16493). -/
def litigationWithin (f : Facts) (calibrated : Bool) : Option Bool :=
  match f.litigation with
  | none => some false
  | some l =>
    if !l.followsDecision || (calibrated && !(l.sameTaxpayer && l.sameUnit)) then some false
    else match l.finalized, f.assessed with
      | some d, some a => some (decide (a < d + 10000))
      | _, _ => l.withinYear

def or2 : Option Bool → Option Bool → Option Bool
  | some true, _ => some true
  | _, some true => some true
  | some false, some false => some false
  | _, _ => none

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  match or2 (baseWithin f calibrated) (litigationWithin f calibrated) with
  | some true => .withinPeriod
  | some false => .expired
  | none => .undetermined

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.NTS.Limitation

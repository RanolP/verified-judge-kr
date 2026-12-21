import VerifiedJudgeKr.Basic

/-!
# 양도소득세 세율 구분의 적용 (소득세법 제104조, 시행령 제168조, 구 소득세법 제70조③⑥⑦)

조문 원문은 `data/statutes/소득세법/법률/제104조/`, `제70조/`, `data/statutes/소득세법/시행령/제168조/`, `제121조의2/`,
버전표와 무시할 파일 목록은 `docs/pit104/versions.md`.

질문: 과세관청이 적용한 세율 구분(`applied`)이 양도일(`date`) 당시 조문에 비추어 적법한가.
날짜는 YYYYMMDD 자연수. 1년 뒤는 `+ 10000`으로 계산한다(윤일·초일 산입은 무시).
`date`가 없으면 시행 시기 요건은 다툼이 없는 것으로 본다. 판결이 적지 않은 요건(`none`)의 기본값은 각 함수 주석에 적었다.

결론은 `lawful`, `unlawful`, `undetermined`.
-/

namespace VJK.PIT.Rate

/-- 과세관청이 적용한 세율 구분. -/
inductive Applied
  | unregistered     -- 미등기양도자산 (제104조①10호·③, 구 제70조③·⑦)
  | shortTerm        -- 단기보유 (제104조①2·3호, 구 제70조③)
  | nonBusinessLand  -- 비사업용 토지 (제104조①8호, 구 ①2호의7)
  | multiHouse       -- 1세대 다주택 중과 (구 제104조①2호의3·2호의5, 현행 ⑦)
  | shareGeneral     -- 중소기업 주식 10%가 아닌 주식 일반세율 20% (제104조①11호, 구 ①4호)
  | foreignAsset     -- 국외자산 세율 (제118조의5)
  deriving DecidableEq, Repr

inductive Asset | realEstate | acquireRight | otherRealRight | domesticShare | foreignShare | other
  deriving DecidableEq, Repr

/-- 시행령 제168조①(구 영 제121조의2) 각 호의 미등기양도 제외 자산. -/
inductive Exclusion
  | installment       -- 1호 장기할부조건 취득, 계약조건상 등기 불가
  | legalBar          -- 2호 법률 규정·법원 결정으로 등기 불가
  | farmland          -- 3호 비과세·감면 농지
  | unpermittedHouse  -- 4호 건축허가를 받지 않아 등기 불가인 1세대1주택
  | inheritedPublic   -- 5호 상속등기 없이 공익사업 시행자에게 양도
  | urbanDev          -- 6호 도시개발사업 미종료 토지
  | reservedLand      -- 7호 체비지
  deriving DecidableEq, Repr

/-- 보유기간 구간. -/
inductive Hold | under1y | y1to2 | over2y
  deriving DecidableEq, Repr

inductive Succession | inheritance | spouseGift
  deriving DecidableEq, Repr

structure Facts where
  /-- 양도일. 판결에 없으면 '구 법(… 개정되기 전의 것)' 표기로 정한 그 버전의 마지막 적용일, 그것도 없으면 `none`. -/
  date : Option Nat := none
  applied : Option Applied := none
  /-- 처분이 적용한 단일 세율(%). -/
  appliedRate : Option Nat := none
  asset : Option Asset := none
  -- 미등기
  /-- 양도 당시 양도자 명의의 취득 등기 여부. -/
  registered : Option Bool := none
  /-- 양도 당시 취득 등기를 할 수 있었다고 볼 사정. -/
  regFeasible : Option Bool := none
  exclusion : Option Exclusion := none
  /-- 조세회피·투기 목적이 없고 책임 추궁이 가혹한 부득이한 사정. -/
  unavoidable : Option Bool := none
  -- 단기보유
  acqDate : Option Nat := none
  succession : Option Succession := none
  predAcqDate : Option Nat := none
  holdClass : Option Hold := none
  appliedHold : Option Hold := none
  housing : Option Bool := none
  -- 비사업용 토지
  /-- 본래 용도의 사업용 요건(제104조의3① 각 호 기간 기준) 충족. -/
  useMet : Option Bool := none
  /-- 부득이한 사유로 비사업용으로 보지 않는 규정의 요건 충족. -/
  excuse : Option Bool := none
  /-- 그 사유가 피상속인 보유 중 생겼고 양도자는 상속인. -/
  excuseDecedent : Option Bool := none
  /-- 쟁점은 한 필지의 일부이고 나머지 부분은 비사업용. -/
  otherPartNonBiz : Option Bool := none
  -- 다주택
  threshold : Option Nat := none
  houses : Option Nat := none
  generalHouses : Option Nat := none
  transferredSpecial : Option Bool := none
  tempReplacement : Option Bool := none
  marriageDate : Option Nat := none
  spouseHouses : Option Nat := none
  regulatedArea : Option Bool := none
  -- 주식
  sme : Option Bool := none
  major : Option Bool := none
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

/-- 양도일이 `d` 이후인가. 양도일이 없으면 다툼 없는 것으로 본다. -/
def since (d : Nat) (f : Facts) : Bool :=
  match f.date with
  | none => true
  | some x => decide (x ≥ d)

/-- 양도일이 `lo` 이상 `hi` 이하인가. 양도일이 없으면 다툼 없는 것으로 본다. -/
def within (lo hi : Nat) (f : Facts) : Bool :=
  match f.date with
  | none => true
  | some x => decide (lo ≤ x ∧ x ≤ hi)

/-! ## 미등기양도자산 -/

/-- 시행령 제168조① 각 호가 그 양도일에 있었는가(버전표 §1). -/
def exclusionInForce (e : Exclusion) (f : Facts) : Bool :=
  match e with
  | .installment | .legalBar | .farmland => since 19790101 f
  | .unpermittedHouse => since 19800101 f
  | .inheritedPublic => within 20000101 20180212 f
  | .urbanDev | .reservedLand => since 20100218 f

def excluded (f : Facts) : Bool :=
  match f.exclusion with
  | none => false
  | some e => exclusionInForce e f

/-- 제94조①1·2호 자산(토지·건물, 부동산에 관한 권리). 자산이 적혀 있지 않으면 다툼 없는 것으로 본다. -/
def coveredAsset (f : Facts) : Bool :=
  match f.asset with
  | none | some .realEstate | some .acquireRight | some .otherRealRight => true
  | _ => false

/-- 문언: 1979. 1. 1. 이후 양도, 제94조①1·2호 자산, 취득 등기 없이 양도, 시행령이 정한 제외 자산이 아님.
등기 여부가 적혀 있지 않으면 미등기는 다툼 없는 것으로 본다. -/
def unregisteredLiteral (f : Facts) : Bool :=
  since 19790101 f && coveredAsset f && !(f.registered.getD false) && !(excluded f)

/-- 보정:
1. 부동산을 취득할 수 있는 권리(대금 미청산 매수인 지위)의 양도는 특별한 사정이 없는 한 취득 등기 자체가 불가능하므로
   중과할 수 없다. 잔금 일부만 남기고 중과 회피 의도로 미지급한 경우 등 등기가 가능했던 사정이 있으면 중과한다
   (2013두10519, 2011두7557).
2. 조세회피·투기 목적이 없고 책임 추궁이 가혹한 부득이한 사정이 있으면 시행령 각 호에 준하여 제외한다
   (2004두9494, 2011두7557). -/
def unregisteredCalibrated (f : Facts) : Bool :=
  let feasible := match f.asset with
    | some .acquireRight => f.regFeasible.getD false
    | _ => f.regFeasible.getD true
  unregisteredLiteral f && feasible && !(f.unavoidable.getD false)

/-! ## 단기보유 -/

/-- 세율 적용상 취득일(제104조②, 구 제70조⑥): 상속은 피상속인 취득일(1980. 1. 1.~),
배우자 이월과세 증여는 증여자 취득일(1997. 1. 1.~). -/
def effAcq (f : Facts) : Option Nat :=
  match f.succession, f.predAcqDate with
  | some .inheritance, some p => if since 19800101 f then some p else f.acqDate
  | some .spouseGift, some p => if since 19970101 f then some p else f.acqDate
  | _, _ => f.acqDate

/-- 보유기간 구간: 날짜가 둘 다 있으면 계산하고, 없으면 판결이 인정한 구간. -/
def holdOf (f : Facts) : Option Hold :=
  match f.date, effAcq f with
  | some d, some a =>
      some (if d < a + 10000 then .under1y else if d < a + 20000 then .y1to2 else .over2y)
  | _, _ => f.holdClass

/-- 그 보유기간 구간에 단기보유 세율이 있었는가(버전표 §2).
2002~2003년은 1년 미만만, 2014. 1. 1.~2021. 5. 31. 주택·조합원입주권은 1년 미만만. -/
def bandInForce (h : Hold) (f : Facts) : Bool :=
  match h with
  | .over2y => false
  | .under1y => since 19790101 f
  | .y1to2 =>
      match f.date with
      | none => true
      | some d =>
          decide (d ≥ 19790101) &&
          !(decide (20020101 ≤ d ∧ d ≤ 20031231)) &&
          !((f.housing.getD false) && decide (20140101 ≤ d ∧ d ≤ 20210531))

/-- 과세관청이 전제한 구간과 실제 구간이 맞는가. 2001년까지는 '2년 미만' 한 구간이었다. -/
def holdMatches (h : Hold) (f : Facts) : Bool :=
  match f.appliedHold with
  | none => true
  | some a =>
      decide (a = h) ||
      (match f.date with
       | some d => decide (d < 20020101) && decide (a ≠ .over2y) && decide (h ≠ .over2y)
       | none => false)

/-- 보유기간을 알 수 없으면 판단 유보. -/
def shortTermOk (f : Facts) : Option Bool :=
  match holdOf f with
  | none => none
  | some h => some (coveredAsset f && bandInForce h f && holdMatches h f)

/-! ## 비사업용 토지 -/

/-- 제104조① 후문("하나의 자산이 2 이상의 세율에 해당하는 때에는 그 중 가장 높은 것")이 있고,
⑤항 후문(한 필지의 비사업용 부분과 그 외 부분은 별개의 자산)이 아직 없던 기간: 2004. 1. 1.~2017. 12. 31. -/
def highestRateSentence (f : Facts) : Bool := within 20040101 20171231 f

/-- 비사업용 토지 구분은 2006. 1. 1.(제104조의3 시행)부터 있다. 60% 세율은 2007. 1. 1.부터지만
2006년 양도분에도 이 구분으로 실지거래가액 과세(제96조②8호)를 하였으므로 구분의 적법 여부는 2006년부터 판단한다.
- 문언: 부득이한 사유 규정은 양도자 본인의 보유 중 생긴 사유에만 적용한다. 한 필지의 다른 부분이 비사업용이면
  후문에 따라 필지 전체에 높은 세율을 적용한다.
- 보정: 피상속인 보유 중 생긴 사유도 상속인에게 적용한다(2010두21020). 한 필지가 사업용 부분과 비사업용 부분으로
  구분되면 각각을 하나의 자산으로 본다(2012두15371).
사업용 요건 충족 여부가 심리되지 않았으면 판단 유보(증명책임은 과세관청, 2010두8423). -/
def nonBusinessOk (calibrated : Bool) (f : Facts) : Option Bool :=
  let ex := (f.excuse.getD false) && (calibrated || !(f.excuseDecedent.getD false))
  let own := and2 (f.useMet.map (!·)) (some (!ex))
  let whole := !calibrated && highestRateSentence f && (f.otherPartNonBiz.getD false)
  and2 (some (since 20060101 f && coveredAsset f)) (or2 own (some whole))

/-! ## 1세대 다주택 중과 -/

/-- 다주택 중과 규정이 그 양도일에 있었는가(버전표 §4). `n`은 중과 기준 주택 수(2 또는 3).
지정지역(2009. 3. 16.~2018. 3. 31.)·조정대상지역(2018. 4. 1.~) 여부가 적혀 있지 않으면 다툼 없는 것으로 본다. -/
def multiHouseInForce (n : Nat) (f : Facts) : Bool :=
  let area := f.regulatedArea.getD true
  match f.date with
  | none => true
  | some d =>
      if n ≥ 3 then
        if d < 20040101 then false
        else if d < 20090316 then true
        else area
      else
        if d < 20070101 then false
        else if d < 20090101 then true
        else if d < 20180401 then false
        else area

/-- 혼인으로 합쳐진 배우자 주택 중 주택 수에서 빼는 수. `none`은 판단 유보.
- 문언: 2012. 2. 2.(시행령 제167조의3⑨ 신설) 이후 양도분은 혼인한 날부터 5년 이내이면 배우자 주택 수를 뺀다.
- 보정: 그 전 양도분도 혼인으로 '일시적으로' 3주택이 된 경우에는 중과할 수 없다(2009두10840, 혼인 10개월여 뒤 양도).
  '일시적'의 범위는 판결이 정하지 않았으므로 1년 이내는 빼고, 1년 넘고 5년 이내는 유보한다. -/
def spouseDeduction (calibrated : Bool) (f : Facts) : Option Nat :=
  match f.marriageDate, f.date with
  | some m, some d =>
      let sp := f.spouseHouses.getD 0
      if d ≥ 20120202 then some (if d < m + 50000 then sp else 0)
      else if calibrated then
        if d < m + 10000 then some sp else if d < m + 50000 then none else some 0
      else some 0
  | _, _ => some 0

/-- 주택 수 요건.
- 문언: 세대 주택 수(혼인 특례 차감 후)가 기준 이상이고, 양도 주택이 제외 주택이 아니며, 제외 주택을 뺀 일반주택이
  1개뿐인 경우(시행령 제167조의3①10호)가 아니다. 주택 수가 적혀 있지 않으면 다툼 없는 것으로 본다.
- 보정: 3주택 중과에서 제외 주택을 빼고 일반주택이 2개인 경우, 주거 이전을 위한 대체주택 취득으로 투기목적이 없고
  양도까지의 기간이 사회통념상 일시적이면 중과할 수 없다. 그 사정이 심리되지 않았으면 판단 유보(2010두27806). -/
def houseCountOk (calibrated : Bool) (n : Nat) (f : Facts) : Option Bool :=
  match spouseDeduction calibrated f with
  | none => none
  | some sub =>
      let total := match f.houses with
        | none => true
        | some h => decide (h - sub ≥ n)
      let general := match f.generalHouses with
        | none => true
        | some g => decide (g - sub ≥ 2)
      let base := total && general && !(f.transferredSpecial.getD false)
      if calibrated && decide (n ≥ 3) && f.generalHouses.map (· - sub) = some 2 then
        and2 (some base) (f.tempReplacement.map (!·))
      else some base

def multiHouseOk (calibrated : Bool) (f : Facts) : Option Bool :=
  let n := f.threshold.getD 3
  and2 (some (multiHouseInForce n f && coveredAsset f)) (houseCountOk calibrated n f)

/-! ## 주식 -/

/-- 주식 일반세율(20%): 1991. 1. 1. 이후 양도, 중소기업 주식이 아닐 것.
2016. 1. 1.부터는 중소기업 주식이라도 대주주가 양도하면 10%가 아니다(제104조①11호나, 법률 제13558호).
중소기업·대주주 여부가 적혀 있지 않으면 아닌 것으로 본다. 중소기업 대주주인데 양도일이 없으면 판단 유보. -/
def shareGeneralOk (f : Facts) : Option Bool :=
  let isShare := match f.asset with
    | none | some .domesticShare => true
    | _ => false
  let lowRate : Option Bool :=
    if f.sme.getD false then
      if f.major.getD false then f.date.map (fun d => decide (d < 20160101)) else some true
    else some false
  and2 (some (since 19910101 f && isShare)) (lowRate.map (!·))

/-- 국외자산 세율은 양도 자산이 국외자산일 때만. 자산이 적혀 있지 않으면 다툼 없는 것으로 본다. -/
def foreignOk (f : Facts) : Option Bool :=
  some (match f.asset with
    | none | some .foreignShare => true
    | _ => false)

/-! ## 단일 세율 -/

/-- 미등기양도자산 세율(%). -/
def unregisteredRate (d : Nat) : Option Nat :=
  if d < 19790101 then none
  else if d < 19810101 then some 80
  else if d < 19990101 then some 75
  else if d < 20020101 then some 65
  else if d < 20040101 then some 60
  else some 70

/-- 1년 미만 보유 세율(%). 2001년까지는 '2년 미만' 한 구간의 세율이다. -/
def under1yRate (d : Nat) (housing : Bool) : Option Nat :=
  if d < 19790101 then none
  else if d < 19810101 then some 70
  else if d < 19890101 then some 50
  else if d < 19960101 then some 60
  else if d < 19990101 then some 50
  else if d < 20020101 then some 40
  else if d < 20040101 then some 36
  else if d < 20140101 then some 50
  else if d < 20210601 then some (if housing then 40 else 50)
  else some (if housing then 70 else 50)

/-- 단기보유 세율(%). 그 구간에 단일 세율이 없으면 `none`. -/
def shortTermRate (d : Nat) (h : Hold) (housing : Bool) : Option Nat :=
  match h with
  | .over2y => none
  | .under1y => under1yRate d housing
  | .y1to2 =>
      if d < 20020101 then under1yRate d housing
      else if d < 20040101 then none
      else if d < 20140101 then some 40
      else if d < 20210601 then (if housing then none else some 40)
      else some (if housing then 60 else 40)

/-- 그 세율 구분에 조문이 정한 단일 세율(%). 누진세율·가산세율이거나 계산에 필요한 사실이 없으면 `none`. -/
def flatRate (f : Facts) : Option Nat :=
  match f.applied, f.date with
  | some .unregistered, some d => unregisteredRate d
  | some .shortTerm, some d =>
      (holdOf f).bind (fun h => shortTermRate d h (f.housing.getD false))
  | some .nonBusinessLand, some d => if 20070101 ≤ d ∧ d < 20090316 then some 60 else none
  | some .multiHouse, some d =>
      if f.threshold.getD 3 ≥ 3 then
        if 20040101 ≤ d ∧ d < 20090101 then some 60
        else if 20090101 ≤ d ∧ d < 20090316 then some 45
        else none
      else if 20070101 ≤ d ∧ d < 20090101 then some 50 else none
  | some .shareGeneral, some d => if d ≥ 19910101 then some 20 else none
  | _, _ => none

/-- 처분이 적용한 단일 세율이 적혀 있고 조문의 단일 세율을 계산할 수 있으면 둘이 같아야 한다. -/
def rateOk (f : Facts) : Bool :=
  match f.appliedRate, flatRate f with
  | some a, some r => decide (a = r)
  | _, _ => true

/-! ## 결론 -/

def categoryOk (calibrated : Bool) (f : Facts) : Option Bool :=
  match f.applied with
  | none => none
  | some .unregistered => some (if calibrated then unregisteredCalibrated f else unregisteredLiteral f)
  | some .shortTerm => shortTermOk f
  | some .nonBusinessLand => nonBusinessOk calibrated f
  | some .multiHouse => multiHouseOk calibrated f
  | some .shareGeneral => shareGeneralOk f
  | some .foreignAsset => foreignOk f

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict (and2 (categoryOk calibrated f) (some (rateOk f)))

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.PIT.Rate

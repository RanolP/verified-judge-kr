import VerifiedJudgeKr.Basic

/-!
# 배당소득과 의제배당 (소득세법 제17조, 법인세법 제16조, 소득세법 시행령 제27조, 구 소득세법 제18조·제26조)

조문 원문은 `data/statutes/소득세법/법률/제17조/`, `제18조/`, `제26조/`, `data/statutes/소득세법/시행령/제27조/`,
`data/statutes/법인세법/법률/제16조/`, 버전표와 부칙 적용례는 `docs/pit17/versions.md`.

질문: 그 소득이 배당소득(의제배당 포함)에 해당하여 그 과세처분이 적법한가.
기준일 `date`는 배당·의제배당 사유가 생긴 날(배당 지급, 소각·감자 결의, 자본전입 결의, 합병·분할 등기, 잔여재산 분배)이다. 선고일이 아니다.

의제배당 사유별 시간표(사유 발생일 기준):
- 감자·소각·퇴사, 해산, 합병: 1975. 1. 1.부터(구 제26조 제1항). 합병은 1981년까지 '대통령령이 정하는 합병' 제외 단서가 있어 그 기간은 판단하지 않는다.
- 분할: 1998. 1. 1. 이후 분할분부터(법률 제5580호 부칙 제4조 제2항).
- 잉여금 자본전입: 재원별 시간표는 `capTaxable`.
- 자기주식 몫 무상주 초과배정: 1991. 1. 1. 이후 자본전입 결의분부터(법률 제4281호 부칙 제6조 제1항).
- 해산 중 조직변경: 2008. 1. 1. 이후 조직변경분부터 제외(법률 제8825호).

결론은 `lawful`, `unlawful`, `undetermined`. 판결이 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다(각 함수 주석의 예외 제외).
-/

namespace VJK.PIT.Dividend

inductive Event | profit | reduction | capitalization | treasuryAllot | liquidation | merger | division | other
  deriving Repr, DecidableEq

/-- 자본에 전입한 재원. -/
inductive Source
  | earned | capitalReserve | treasuryCancelGain | reorgGain
  | revalOther | revalLand | revalMixed | revalUnspec | other
  deriving Repr, DecidableEq

/-- 대가로 받은 주식의 평가 기준. -/
inductive Valuation | par | market | oldCost | other
  deriving Repr, DecidableEq

structure Facts where
  /-- 배당·의제배당 사유 발생일(YYYYMMDD). -/
  date : Nat
  event : Option Event := none
  /-- 받은 자가 그 법인의 주주·사원·출자자인가. -/
  holder : Option Bool := none
  /-- profit: 상법상 배당 절차(배당 결의)를 거쳤는가. -/
  formal : Option Bool := none
  /-- profit: 법인의 이익이 출자자에게 확정적으로 귀속되었는가. -/
  attributed : Option Bool := none
  /-- reduction: 외형이 발행법인에 대한 주식 매도인가. -/
  formSale : Option Bool := none
  /-- formSale일 때 발행법인이 그 주식을 실제로 소각했는가. -/
  cancelled : Option Bool := none
  /-- formSale일 때 발행법인의 취득이 소각·출자금 환급 목적이었는가. -/
  cancelPurpose : Option Bool := none
  /-- 취득한 금전·재산 가액(원). -/
  received : Option Nat := none
  /-- 주식 취득에 소요된 금액(원). -/
  cost : Option Nat := none
  /-- 금액이 없을 때: 취득 가액이 소요 금액을 넘는가. -/
  gain : Option Bool := none
  source : Option Source := none
  /-- 자기주식소각익·합병(분할)평가차익: 법령의 의제배당 제외 요건을 충족하는가. -/
  reserveExcl : Option Bool := none
  /-- 1991~1994년 재평가적립금 전입: '대통령령이 정하는 법인'인가. -/
  revalCorp : Option Bool := none
  /-- treasuryAllot: 자본전입 당시 법인이 자기주식을 보유했는가. -/
  treasuryHeld : Option Bool := none
  /-- 실제 배정받은 무상주 수. -/
  allotted : Option Nat := none
  /-- 자기주식 포함 전체 주식에 비례 배정했다면 받았을 무상주 수. -/
  proRata : Option Nat := none
  /-- 주식 수가 없을 때: 지분비율을 넘는 무상주를 받았는가. -/
  excess : Option Bool := none
  /-- 처분이 대가로 받은 주식을 평가한 기준. -/
  stockValuation : Option Valuation := none
  /-- 합병·분할: 법인세법 제44조·제46조 요건(적격)을 갖추었는가. -/
  qualified : Option Bool := none
  /-- 받은 주식의 취득 당시 시가가 액면가액보다 큰가. -/
  marketAbovePar : Option Bool := none
  /-- 소멸·소각 주식에 든 무상주의 재원. -/
  bonusSource : Option Source := none
  /-- 그 무상주를 받은 자본전입일(YYYYMMDD). -/
  bonusDate : Option Nat := none
  /-- 그 무상주가 받을 당시 의제배당에서 제외되었는가(판결 인정). -/
  bonusUntaxed : Option Bool := none
  /-- 처분이 그 무상주의 액면가액을 '취득에 소요된 금액'에 넣었는가. -/
  bonusParInCost : Option Bool := none
  /-- liquidation: 법률에 따른 조직변경에 따른 해산인가. -/
  orgChange : Option Bool := none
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

def not1 : Option Bool → Option Bool
  | some b => some (!b)
  | none => none

def toVerdict : Option Bool → Verdict
  | some true => .lawful
  | some false => .unlawful
  | none => .undetermined

def given (x : Option Bool) : Option Bool := some (x.getD true)

/-- 재평가적립금 중 토지분이 아닌 것: 1975~1979 과세, 1980~1990 제외(법률 제3175호),
1991~1994 '대통령령이 정하는 법인'만 제외(법률 제4281호), 1995. 1. 1.부터 제외(법률 제4803호 부칙 제1조 단서). -/
def revalOtherTaxable (d : Nat) (revalCorp : Option Bool) : Option Bool :=
  if d < 19800101 then some true
  else if d < 19910101 then some false
  else if d < 19950101 then not1 revalCorp
  else some false

/-- 자본전입 재원이 의제배당 과세 대상인가(자본전입 결의일 `d` 기준). 1975년 전은 판단하지 않는다.
- 이익잉여금: 과세.
- 일반 자본준비금: 1978. 12. 5.(법률 제3098호)부터 제외.
- 자기주식소각익: 1978. 12. 5.~1990년 제외, 1991년부터 법령의 제외 요건(2년 경과 등)을 충족할 때만 제외.
- 합병·분할평가차익: 1978. 12. 5.~1998년 제외, 1999년부터 법령의 제외 요건을 충족할 때만 제외.
- 재평가적립금 토지분(자산재평가법 제13조 제1항 제1호): 1998년까지 기타분과 같고 1999. 1. 1. 이후 전입분부터 과세(법률 제5580호 부칙 제4조 제1항).
- 토지분·기타분이 섞인 재평가적립금의 일부 전입(1999년 이후): 문언은 2000. 1. 1. 시행령 제27조 제5항(안분 산식, 대통령령 제16664호)이
  생기기 전에는 구분 방법을 정하지 않았다. `literal`은 그 전을 판단 유보로 두고,
  `calibrated`는 안분한 토지분 상당액이 의제배당이라고 본다(대법원 2003두9596).
- 토지분 여부를 모르는 재평가적립금(1999년 이후): 판단 유보. -/
def capTaxable (calibrated : Bool) (d : Nat) (src : Option Source)
    (reserveExcl revalCorp : Option Bool) : Option Bool :=
  if d < 19750101 then none else
  match src with
  | none => some true
  | some .earned => some true
  | some .capitalReserve => some (decide (d < 19781205))
  | some .treasuryCancelGain =>
      if d < 19781205 then some true else if d < 19910101 then some false else not1 reserveExcl
  | some .reorgGain =>
      if d < 19781205 then some true else if d < 19990101 then some false else not1 reserveExcl
  | some .revalOther => revalOtherTaxable d revalCorp
  | some .revalLand => if d < 19990101 then revalOtherTaxable d revalCorp else some true
  | some .revalMixed =>
      if d < 19990101 then revalOtherTaxable d revalCorp
      else if calibrated then some true          -- 2003두9596
      else if d < 20000101 then none else some true
  | some .revalUnspec => if d < 19990101 then revalOtherTaxable d revalCorp else none
  | some .other => none

/-- 취득 가액이 소요 금액을 넘는가. 금액이 둘 다 있으면 계산한다. -/
def gainOk (f : Facts) : Option Bool :=
  match f.received, f.cost with
  | some r, some c => some (decide (r > c))
  | _, _ => given f.gain

/-- 시행령 제27조 제1항이 요구하는 주식 평가 기준(사유 발생일 기준). 1996년 전은 평가 규정 위치를 확인하지 못해 `none`.
- 자본전입·자기주식 몫 무상주: 액면가액.
- 감자·해산: 1996~1998 액면가액(대통령령 제14467호), 1999. 1. 1.부터 취득 당시 시가(제15969호).
- 합병·분할: 1996~1998 액면가액, 1999~2000 적격이면 액면가액·아니면 시가,
  2001. 1. 1.~2010. 6. 30. 적격이고 시가가 액면가액보다 클 때만 액면가액·아니면 시가(제17032호 부칙 제7조),
  2010. 7. 1.부터 적격이면 종전 주식의 취득가액·아니면 시가(제22185호). -/
def requiredValuation (f : Facts) : Option Valuation :=
  if f.date < 19960101 then none else
  match f.event with
  | some .capitalization | some .treasuryAllot => some .par
  | some .reduction | some .liquidation => if f.date < 19990101 then some .par else some .market
  | some .merger | some .division =>
      if f.date < 19990101 then some .par
      else match f.qualified with
        | none => none
        | some false => some .market
        | some true =>
            if f.date < 20010101 then some .par
            else if f.date < 20100701 then
              match f.marketAbovePar with
              | none => none
              | some true => some .par
              | some false => some .market
            else some .oldCost
  | _ => none

/-- 처분의 주식 평가 기준이 법령의 기준과 같은가. 평가가 쟁점이 아니면(`none`) 통과. -/
def valuationOk (f : Facts) : Option Bool :=
  match f.stockValuation with
  | none => some true
  | some v =>
      match requiredValuation f with
      | none => none
      | some r => some (decide (v = r))

/-- 소멸·소각 주식에 든 무상주의 액면가액을 '취득에 소요된 금액'에 넣을 것인가(시행령 제27조 제2항).
의제배당으로 과세된 무상주는 넣고, 과세에서 제외된 무상주는 넣지 않는다.
`literal`은 사유 발생일 현재 조문으로 그 재원이 과세 제외인지 본다.
`calibrated`는 무상주를 받을 당시 조문으로 본다(대법원 2007두10211): 판결이 인정한 `bonusUntaxed`, 없으면 `bonusDate` 시점의 `capTaxable`. -/
def bonusOk (calibrated : Bool) (f : Facts) : Option Bool :=
  match f.bonusParInCost with
  | none => some true
  | some inCost =>
      let untaxed : Option Bool :=
        if calibrated then
          match f.bonusUntaxed, f.bonusDate with
          | some u, _ => some u
          | none, some bd => not1 (capTaxable true bd f.bonusSource f.reserveExcl f.revalCorp)
          | none, none => none
        else
          match f.bonusSource with
          | none => none
          | some _ => not1 (capTaxable false f.date f.bonusSource f.reserveExcl f.revalCorp)
      match untaxed with
      | none => none
      | some u => some (inCost == !u)

/-- 감자·해산·합병·분할 공통: 주주가 받은 가액이 소요 금액을 넘고, 주식 평가와 무상주 취득가액 처리가 법령과 같다. -/
def excessOk (calibrated : Bool) (f : Facts) : Option Bool :=
  and2 (and2 (given f.holder) (gainOk f)) (and2 (valuationOk f) (bonusOk calibrated f))

/-- 이익·잉여금의 배당·분배(구 제18조 제1항 제1호, 제17조 제1항 제1호).
`literal`은 상법상 배당 절차를 거친 지급만 배당으로 본다.
`calibrated`는 출자자가 법인의 이익을 확정적으로 자신에게 귀속시켰으면 배당 결의, 배당가능이익, 출자비율과 관계없이 배당으로 본다(대법원 2003두1059). -/
def profitOk (calibrated : Bool) (f : Facts) : Option Bool :=
  let dist := if calibrated then or2 (given f.formal) (some (f.attributed.getD false)) else given f.formal
  and2 (given f.holder) dist

/-- 주식 소각·자본감소(구 제26조 제1항 제1호, 제17조 제2항 제1호).
외형이 발행법인에 대한 주식 매도인 경우 `literal`은 양도로 보아 의제배당을 부정한다.
`calibrated`는 거래 전체 과정을 보아 발행법인이 소각·출자금 환급 목적으로 취득해 실제 소각했으면 의제배당으로 본다(대법원 2001두6227, 2008두19628). -/
def reductionOk (calibrated : Bool) (f : Facts) : Option Bool :=
  let isCancel : Option Bool :=
    if f.formSale.getD false then
      (if calibrated then and2 (given f.cancelled) (given f.cancelPurpose) else some false)
    else some true
  and2 isCancel (excessOk calibrated f)

/-- 지분비율을 넘는 무상주를 받았는가. 주식 수가 둘 다 있으면 계산한다. -/
def excessAllot (f : Facts) : Option Bool :=
  match f.allotted, f.proRata with
  | some a, some p => some (decide (a > p))
  | _, _ => given f.excess

/-- 자기주식 몫 무상주 초과배정(구 제26조 제1항 제5호, 제17조 제2항 제5호): 재원 자체가 과세 대상이거나,
1991. 1. 1. 이후 전입 결의분으로 법인이 자기주식을 보유한 상태에서 지분비율을 넘게 배정받은 경우. -/
def treasuryOk (calibrated : Bool) (f : Facts) : Option Bool :=
  let viaExcess := and2 (some (decide (f.date ≥ 19910101))) (and2 (given f.treasuryHeld) (excessAllot f))
  and2 (and2 (given f.holder) (valuationOk f))
    (or2 (capTaxable calibrated f.date f.source f.reserveExcl f.revalCorp) viaExcess)

def judgeOpt (calibrated : Bool) (f : Facts) : Option Bool :=
  match f.event with
  | none => none
  | some .other => none
  | some .profit => profitOk calibrated f
  | some .reduction => if f.date < 19750101 then none else reductionOk calibrated f
  | some .capitalization =>
      and2 (and2 (given f.holder) (valuationOk f))
        (capTaxable calibrated f.date f.source f.reserveExcl f.revalCorp)
  | some .treasuryAllot => treasuryOk calibrated f
  | some .liquidation =>
      if f.date < 19750101 then none
      else if f.date ≥ 20080101 && f.orgChange.getD false then some false
      else excessOk calibrated f
  | some .merger => if f.date < 19820101 then none else excessOk calibrated f
  | some .division => if f.date < 19980101 then some false else excessOk calibrated f

def judgeWith (calibrated : Bool) (f : Facts) : Verdict := toVerdict (judgeOpt calibrated f)

def literal := judgeWith false
def calibrated := judgeWith true

/-- 시행령 제27조 제5항(2000. 1. 1. 신설): 재평가적립금 일부 전입액 중 토지분 = 전입액 × 토지 재평가차액 ÷ 재평가차액 합계. -/
def landPortion (capitalized landReval totalReval : Nat) : Nat := capitalized * landReval / totalReval

/-- 시행령 제27조 제2항: 과세 제외 무상주를 받은 뒤 1주당 장부가액 = 구주식 장부가액 합계 ÷ (구주식 수 + 무상주 수). -/
def dilutedUnitCost (oldCostTotal oldShares bonusShares : Nat) : Nat := oldCostTotal / (oldShares + bonusShares)

end VJK.PIT.Dividend

import VerifiedJudgeKr.Basic

/-!
# 양도소득세의 '양도' 해당 여부 (소득세법 제88조, 구 소득세법 제4조 제3항)

조문 원문은 `data/statutes/소득세법/법률/`. 버전표는 `docs/pit88/versions.md`.
"자산에 대한 등기 또는 등록과 관계없이 매도, 교환, 법인에 대한 현물출자 등으로 그 자산이 유상으로 사실상 이전되는 것".
환지처분 등은 양도로 보지 않고(구법 제4조 제4항, 현행 제88조 단서), 부담부증여의 채무인수액은 양도로 본다.

결론은 `transfer`, `notTransfer`, `undetermined`. 입력의 `none`은 판결이 그 사실을 적지 않았다는 뜻이다.
-/

namespace VJK.PIT.Transfer

inductive Cause
  | sale | exchange | inKind | giftWithDebt | divorceDivision | alimony | security
  | nomineeReturn | nomineeTransfer | readjustment | partition | auction | expropriation | trust | other
  deriving Repr, DecidableEq

structure Facts where
  date : Nat
  cause : Option Cause := none
  forValue : Option Bool := none
  transferred : Option Bool := none
  void : Option Bool := none
  retained : Option Bool := none
  rescinded : Option Bool := none
  securitySettled : Option Bool := none
  debtAssumed : Option Bool := none
  /-- 과세된 사람이 실질 소유자(명의신탁자 포함)인가. -/
  ownerTaxed : Option Bool := none
  deriving Repr

inductive Verdict | transfer | notTransfer | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def andAll (xs : List (Option Bool)) : Option Bool := xs.foldr and2 (some true)

def toVerdict : Option Bool → Verdict
  | some true => .transfer
  | some false => .notTransfer
  | none => .undetermined

def given (x : Option Bool) : Option Bool := some (x.getD true)

/-- 문언의 두 요건: 유상(판결이 적지 않으면 미정), 사실상 이전(적지 않으면 다툼 없음). -/
def base (f : Facts) : Option Bool := andAll [f.forValue, given f.transferred]

/-- `literal`: 유상·사실상 이전. 환지 등 권리변환은 양도가 아님(법정 제외). 양도담보는 정산이 끝나야 양도(시행령).
`calibrated`: 그에 더해
- 계약이 무효면 양도가 아니되, 등기가 남아 있고 대금을 반환하지 않고 보유하면 양도(2010두23644 전원합의체).
- 계약이 해제되면 등기를 먼저 마쳤어도 소급하여 양도가 아님(2001두5972).
- 이혼 재산분할은 공유물분할 성질로 양도가 아님(2002두6422). 위자료 대신 이전은 유상양도(2001두4573).
- 명의수탁자가 임의로 처분하면 명의신탁자는 양도 주체가 아님(2012두10710).
- 환지·재개발이라도 체비지 충당으로 청산금을 받으면 유상양도(99두7791). -/
def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict <|
  if f.cause = some .security then
    (match f.securitySettled with | some b => some b | none => none)
  else if calibrated then
    if f.void = some true then andAll [given f.retained, given f.transferred]
    else if f.rescinded = some true then some false
    else if f.cause = some .divorceDivision then some false
    else if f.cause = some .nomineeTransfer ∧ f.ownerTaxed = some true then some false
    else if f.cause = some .readjustment then some (f.forValue = some true)
    else base f
  else
    if f.cause = some .readjustment then some false
    else base f

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.PIT.Transfer

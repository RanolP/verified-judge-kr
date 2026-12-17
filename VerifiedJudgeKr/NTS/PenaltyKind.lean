import VerifiedJudgeKr.Basic

/-!
# 가산세의 종류와 요건 (국세기본법 제47조~제47조의5, 구 개별세법의 신고·납부 가산세)

조문 원문은 `data/statutes/국세기본법/`, 버전표는 `docs/nts47/versions.md`.
감면의 '정당한 사유'(제48조)는 `docs/nts48`이 다룬다. 여기서는 부과 요건만 본다.

- 신고·납부 의무를 실제로 위반했어야 한다.
- 부정행위 중가산세는 부정행위(적극적 은닉 등)가 인정되어야 한다.
- 가산세의 종류·세액 산출근거를 납세고지서에 구분해 적어야 한다(2012. 10. 18. 2010두12347 전원합의체; 국세징수법 제9조).

결론은 `lawful`, `unlawful`, `undetermined`. 판결이 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
-/

namespace VJK.NTS.PenaltyKind

inductive Penalty | noReturn | underReturn | latePayment | withholding | other
  deriving Repr, DecidableEq

structure Facts where
  /-- 법정신고기한(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  penalty : Option Penalty := none
  heavy : Option Bool := none
  fraud : Option Bool := none
  breached : Option Bool := none
  noticeOk : Option Bool := none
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

/-- `literal`: 고지서 구분 기재는 국세징수법 제9조의 문언(세액과 산출근거)으로도 요구된다고 보아 같은 규칙.
`calibrated`: 같음. 중가산세는 부정행위가 있어야 한다(둘 다). -/
def judgeWith (_calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict <| andAll
    [ given f.breached
    , given f.noticeOk
    , if f.heavy == some true then given f.fraud else some true ]

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.NTS.PenaltyKind

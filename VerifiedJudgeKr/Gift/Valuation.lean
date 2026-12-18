import VerifiedJudgeKr.Basic

/-!
# 상속·증여재산 평가 (상속세 및 증여세법 제60조~제63조, 구 상속세법 제9조, 각 시행령)

조문 원문은 `data/statutes/상속세및증여세법/`, 버전표는 `docs/inh60/versions.md`.

재산은 평가기준일 현재 시가로 평가한다. 시가를 산정하기 어려우면 보충적 평가방법(공시지가, 기준시가,
상장주식 평균가액, 비상장주식 순손익·순자산가치 등)으로 평가한다.
- 과세관청이 시가(매매·감정·수용·경매가액)로 평가했으면 그 가액이 시가로 인정되어야 한다.
  일반적·정상적 거래여야 하고, 유사재산이면 동일·유사해야 하며, 평가기간 요건이 있다.
- 보충적 방법으로 평가했으면 시가가 없어야 하고, 보충적 방법을 법령대로 적용했어야 한다.

결론은 `lawful`(평가 적법), `unlawful`, `undetermined`. 판결이 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
-/

namespace VJK.Gift.Valuation

inductive Asset | land | building | listedStock | unlistedStock | other
  deriving Repr, DecidableEq

inductive Method | sale | appraisal | auction | supplementary | other
  deriving Repr, DecidableEq

structure Facts where
  /-- 평가기준일(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  method : Method
  asset : Option Asset := none
  /-- 시가 근거가 법정 평가기간 안에 있는가. -/
  inPeriod : Option Bool := none
  armsLength : Option Bool := none
  comparable : Option Bool := none
  /-- 시가로 인정할 객관적 가액이 존재하는가(보충적 평가의 적법성 판단). -/
  marketExists : Option Bool := none
  supplementaryOk : Option Bool := none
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

/-- 시행령 제49조가 평가기간 안의 매매·감정가액 등'에 한하여' 시가로 본 기간(닫힌 목록).
1997~1998년은 '포함한다'(예시), 2005. 1. 1.부터는 평가기간 밖 가액도 평가심의위원회 자문을 거쳐 시가에 포함할 수 있다(영 18177 부칙 단서).
버전표 `docs/inh60/versions.md` 1~6항. -/
def closedFrom : Nat := 19990101
def closedUntil : Nat := 20050101

def periodRequired (f : Facts) : Bool := closedFrom ≤ f.date && f.date < closedUntil

/-- `literal`: 닫힌 목록 시기(1999~2004)에는 평가기간 밖 가액을 시가로 쓸 수 없다.
`calibrated`: 시행령이 든 시가 유형은 예시라서, 평가기간 밖이라도 객관적 교환가치를 반영하면 시가로 본다(2013두13723). -/
def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict <|
  match f.method with
  | .supplementary => andAll [givenNot f.marketExists, given f.supplementaryOk]
  | .other => andAll [given f.marketExists, given f.supplementaryOk]
  | _ => andAll
      [ given f.marketExists, given f.armsLength, given f.comparable, given f.supplementaryOk
      , if !calibrated && periodRequired f then given f.inPeriod else some true ]

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.Gift.Valuation

import VerifiedJudgeKr.Basic

/-!
# 저가양수·고가양도에 따른 이익의 증여 (상속세 및 증여세법 제35조, 시행령 제26조)

조문 원문은 `data/statutes/상속세및증여세법/법률/제35조/`, `.../시행령/제26조/`, 버전표는 `docs/gift35/versions.md`.

결론은 `taxable`(증여세 과세 적법), `notTaxable`, `undetermined`.
판결이 따로 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다. 금액은 총액이 아니라 주당 단가일 수 있으므로,
비율 문턱(30%)은 그대로 쓰지만 금액 문턱(1억·3억)은 단위가 같다고 보고 적용하며 공제액(증여재산가액 산정)은 모형에 넣지 않는다.

1997년 전 구 상속세법 조문은 legalize-kr에 없다. 1997. 1. 1. 규칙(특수관계 필수, 30% 또는 1억원)을 그대로 적용하는 것은 가정이다.
-/

namespace VJK.Gift.LowHigh

inductive Direction | lowPurchase | highSale
  deriving Repr, DecidableEq

structure Facts where
  /-- 양수·양도일(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  direction : Option Direction := none
  marketValue : Option Nat := none
  price : Option Nat := none
  related : Option Bool := none
  justifiable : Option Bool := none
  valueEstablished : Option Bool := none
  excluded : Option Bool := none
  deriving Repr

inductive Verdict | taxable | notTaxable | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def andAll (xs : List (Option Bool)) : Option Bool := xs.foldr and2 (some true)

def toVerdict : Option Bool → Verdict
  | some true => .taxable
  | some false => .notTaxable
  | none => .undetermined

def given (x : Option Bool) : Option Bool := some (x.getD true)
def givenNot (x : Option Bool) : Option Bool := some (!(x.getD false))

/-- 유리한 방향의 차액(저가양수: 시가 − 대가, 고가양도: 대가 − 시가). 반대 방향이면 0. -/
def diff (d : Direction) (mv p : Nat) : Nat :=
  match d with
  | .lowPurchase => mv - p
  | .highSale => p - mv

/-- 특수관계 거래 문턱. 1997. 11. 9.까지 고가양도는 대가의 30%(시행령 제15193호), 그 뒤 시가의 30%.
금액 기준은 2003년까지 1억원, 2004년부터 3억원(시행령 제18177호). -/
def relatedThreshold (date : Nat) (d : Direction) (mv p : Nat) : Bool :=
  let x := diff d mv p
  let base := if date < 19971110 && d == .highSale then p else mv
  let amount := if date < 20040101 then 100000000 else 300000000
  0 < x && (30 * base ≤ 100 * x || amount ≤ x)

/-- 비특수관계 거래 문턱(2004. 1. 1. 이후 양수·양도분): 시가의 30% 이상. -/
def unrelatedThreshold (d : Direction) (mv p : Nat) : Bool :=
  let x := diff d mv p
  0 < x && 30 * mv ≤ 100 * x

def threshold (rel : Bool) (f : Facts) : Option Bool :=
  match f.direction, f.marketValue, f.price with
  | some d, some mv, some p => some (if rel then relatedThreshold f.date d mv p else unrelatedThreshold d mv p)
  | _, _, _ => some true

/-- `literal`: 그때 문언. 특수관계 거래는 문턱만, 비특수관계 거래는 2004년부터 정당한 사유 없음 + 30%.
`calibrated`: 시가가 입증되지 않으면 과세할 수 없고, 비특수관계 거래의 정당한 사유 부존재는
과세관청이 증명해야 하므로(2011두22075, 2013두5081) 판결이 정하지 않았으면 `undetermined`. -/
def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  let rel := f.related.getD true
  let common := [givenNot f.excluded] ++ (if calibrated then [given f.valueEstablished] else [])
  toVerdict <|
  if rel then andAll (common ++ [threshold true f])
  else if f.date < 20040101 then some false
  else
    let noReason : Option Bool :=
      if calibrated then f.justifiable.map (! ·) else givenNot f.justifiable
    andAll (common ++ [noReason, threshold false f])

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.Gift.LowHigh

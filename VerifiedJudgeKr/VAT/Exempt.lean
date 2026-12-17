import VerifiedJudgeKr.Basic

/-!
# 부가가치세 면세 (구 부가가치세법 제12조, 부가가치세법 제26조, 조세특례제한법 제106조)

조문 원문은 `data/statutes/부가가치세법/`, 버전표는 `docs/vat26/versions.md`.

면세 목록에 들어가는지는 시행령·시행규칙의 열거와 판례의 해석(예: '본래 의미의 보험업', 실제 용도 기준 주택)으로 정해진다.
이 모형은 그 판단을 불리언 입력(`inScope`)으로 받고, 그 위에 얹힌 일반 요건만 형식화한다.
- 인가·허가·자격 요건(교육기관 인가, 의료인 자격 등).
- 면세 공급과 독립된 별개 공급이면 과세.
- 미용 목적 성형 등은 과세로 바뀐 날부터 과세.

결론은 `exempt`, `taxable`, `undetermined`. 판결이 따로 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
-/

namespace VJK.VAT.Exempt

inductive Category | food | medical | education | finance | housing | land | housingBuild | culture | public
  | personalService | other
  deriving Repr, DecidableEq

structure Facts where
  /-- 공급일 또는 과세기간 말(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  category : Option Category := none
  inScope : Option Bool := none
  licensed : Option Bool := none
  incidental : Option Bool := none
  cosmetic : Option Bool := none
  separate : Option Bool := none
  deriving Repr

inductive Verdict | exempt | taxable | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def andAll (xs : List (Option Bool)) : Option Bool := xs.foldr and2 (some true)

def toVerdict : Option Bool → Verdict
  | some true => .exempt
  | some false => .taxable
  | none => .undetermined

def given (x : Option Bool) : Option Bool := some (x.getD true)
def givenNot (x : Option Bool) : Option Bool := some (!(x.getD false))

/-- 미용 목적 성형·동물진료 과세 전환 시점. -/
def cosmeticFrom : Nat := 20110701

def cosmeticOk (f : Facts) : Option Bool :=
  if f.category == some .medical && cosmeticFrom ≤ f.date then givenNot f.cosmetic else some true

/-- 부수 공급은 주된 공급이 면세인지에 따르므로(98두2713, 2013두932) 범위 판단(`inScope`)이 있으면 그것을 따른다.
`literal`: 범위 판단이 없으면 다툼 없음.
`calibrated`: 범위 판단이 없고 면세 주장이 부수 공급에만 기댄 경우 부수성 판단을 범위 판단으로 쓴다(2000두7131). -/
def scopeOk (calibrated : Bool) (f : Facts) : Option Bool :=
  match f.inScope with
  | some b => some b
  | none => if calibrated then given f.incidental else some true

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict <| andAll [scopeOk calibrated f, given f.licensed, givenNot f.separate, cosmeticOk f]

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.VAT.Exempt

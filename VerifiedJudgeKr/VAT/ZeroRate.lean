import VerifiedJudgeKr.Basic

/-!
# 부가가치세 영세율 (구 부가가치세법 제11조, 부가가치세법 제21조~제25조, 조세특례제한법 제105조)

조문 원문은 `data/statutes/부가가치세법/`, 버전표는 `docs/vat21/versions.md`.

결론은 `zero`(영세율 적용), `notZero`, `undetermined`. 판결이 따로 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
-/

namespace VJK.VAT.ZeroRate

inductive Category | exportGoods | overseasService | shipping | fxEarning | special | other
  deriving Repr, DecidableEq

structure Facts where
  /-- 공급일 또는 과세기간 말(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  category : Option Category := none
  leftCountry : Option Bool := none
  foreignRecipient : Option Bool := none
  paidInFx : Option Bool := none
  listed : Option Bool := none
  abroad : Option Bool := none
  documents : Option Bool := none
  deriving Repr

inductive Verdict | zero | notZero | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def andAll (xs : List (Option Bool)) : Option Bool := xs.foldr and2 (some true)

def toVerdict : Option Bool → Verdict
  | some true => .zero
  | some false => .notZero
  | none => .undetermined

def given (x : Option Bool) : Option Bool := some (x.getD true)

/-- 국내에서 비거주자·외국법인에 공급하는 재화·용역은 2002. 1. 1.부터 시행령이 열거한 업종만(영 17460).
그 전에는 국내사업장 없는 비거주자 등에게 공급하고 외국환은행으로 받으면 족하다(1978~2001, 2000. 7.~2001. 12. 상호주의 배제는 모형 밖). -/
def listedFrom : Nat := 20020101

def listedOk (f : Facts) : Option Bool := if listedFrom ≤ f.date then given f.listed else some true

/-- `literal`: 시행령이 정한 첨부서류 제출을 요건으로 읽는다.
`calibrated`: 첨부서류는 협력의무일 뿐 영세율 요건이 아니다(2004두8224: 실제 수출·외화 수령이 확인되면 영세율). -/
def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  let docs := if calibrated then some true else given f.documents
  toVerdict <|
  match f.category with
  | some .exportGoods => andAll [given f.leftCountry, docs]
  | some .overseasService => andAll [given f.abroad, docs]
  | some .shipping => docs
  | some .fxEarning => andAll [given f.foreignRecipient, given f.paidInFx, listedOk f, docs]
  | some .special => some true
  | _ => andAll [given f.leftCountry, given f.foreignRecipient, given f.paidInFx, listedOk f, docs]

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.VAT.ZeroRate

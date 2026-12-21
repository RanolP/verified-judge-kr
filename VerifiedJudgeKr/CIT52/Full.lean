import VerifiedJudgeKr.CIT52.RelatedParty
import VerifiedJudgeKr.CIT52.MarketPrice

/-!
# 제52조 규칙과 제87조·제89조 모듈의 연결

`Statute.lean`의 `literal`·`calibrated`(커밋 `889c81d`에서 고정)는 고치지 않는다.
특수관계(`Relation`)와 시가 사실인정(`PriceFinding`)을 입력으로 받던 자리에
`RelatedParty`·`MarketPrice`가 계산한 값을 넣는다.
-/

namespace VJK.CIT52.Full

/-- 한 쟁점의 사실관계. `rp`·`mp`가 있으면 `base`의 `relation`·`price` 필드 대신 계산값을 쓴다. -/
structure Facts where
  base : CIT52.Facts
  rp : Option RP.Facts := none
  mp : Option MP.Facts := none
  deriving Repr

/-- 제87조·제89조 판단을 `base`에 채운다. 어느 하나라도 판단할 수 없으면 `none`. -/
def derive (cal : Bool) (f : Facts) : Option CIT52.Facts :=
  let b1 : Option CIT52.Facts := match f.rp with
    | none => some f.base
    | some r => (RP.relation r).map fun rel => { f.base with relation := rel }
  b1.bind fun b => match f.mp with
    | none => some b
    | some m => (MP.finding cal m).map fun p => { b with price := p }

/-- 문언 규칙: 제87조·제89조 문언 판단 → 제52조 문언 규칙. -/
def literal (f : Facts) : Verdict :=
  match derive false f with
  | some b => CIT52.literal b
  | none => .undetermined

/-- 보정 규칙: 제87조·제89조 보정 판단 → 제52조 보정 규칙. -/
def calibrated (f : Facts) : Verdict :=
  match derive true f with
  | some b => CIT52.calibrated b
  | none => .undetermined

end VJK.CIT52.Full

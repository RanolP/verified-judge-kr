import VerifiedJudgeKr.Basic

/-!
# 부가가치세 재화의 공급 해당 여부 (구 부가가치세법 제6조, 2013. 7. 1. 이후 제9조·제10조)

조문 원문은 `data/statutes/부가가치세법/법률/제6조/`, `제9조/`, `제10조/`. 버전표는 `docs/vat6/versions.md`.

결론은 `supply`(과세되는 재화의 공급), `notSupply`, `undetermined`.
-/

namespace VJK.VAT.Supply

inductive Cause
  | sale | businessTransfer | auction | expropriation | security | selfSupply | closureRemaining
  | inKind | trust | compensation | other
  deriving Repr, DecidableEq

structure Facts where
  date : Nat
  cause : Option Cause := none
  business : Option Bool := none
  consideration : Option Bool := none
  comprehensive : Option Bool := none
  transfereeTaxable : Option Bool := none
  proxyPayment : Option Bool := none
  inputDeducted : Option Bool := none
  deriving Repr

inductive Verdict | supply | notSupply | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def andAll (xs : List (Option Bool)) : Option Bool := xs.foldr and2 (some true)

def toVerdict : Option Bool → Verdict
  | some true => .supply
  | some false => .notSupply
  | none => .undetermined

def given (x : Option Bool) : Option Bool := some (x.getD true)
def neg (x : Option Bool) : Option Bool := x.map (!·)

/-- 기본 요건: 사업자가 사업상 독립적으로, 계약상·법률상 원인에 따라 대가를 받고 인도·양도.
사업자 여부는 판결이 적지 않으면 다툼 없음, 대가는 적지 않으면 미정이 아니라 다툼 없음(매매 등 유상 원인). -/
def base (f : Facts) : Option Bool := andAll [given f.business, given f.consideration]

/-- 사업의 양도: 포괄 승계(사업의 동일성 유지)이면 재화의 공급이 아니다. 양수인이 과세사업자가 아니면(면세사업자·간이과세자 등)
사업양도로 보지 않는다(시행령). 2014. 1. 1. 이후 양수인 대리납부분은 공급으로 본다.
`calibrated`: 포괄 승계가 인정되어야 사업양도다. 판단이 없으면 사업양도가 아니다(2010두29192: 사업양도 주장 배척). -/
def transferOk (calibrated : Bool) (f : Facts) : Option Bool :=
  if 20140101 ≤ f.date ∧ f.proxyPayment = some true then some true
  else
    let isTransfer := andAll [if calibrated then some (f.comprehensive = some true) else given f.comprehensive,
                              given f.transfereeTaxable]
    neg isTransfer

/-- 의제 공급(자가공급·개인적 공급·사업상 증여·폐업 시 잔존재화): 매입세액을 공제받은 재화만(공제 요건은 버전표 참조).
`literal`: 매입세액 공제 여부로 정한다(판단이 없으면 미정).
`calibrated`: 자가공급·개인적 공급·사업상 증여는 공제받은 재화를 사용·소비했다는 판단이 있어야 한다. 할인 판매, 판매 촉진용
무상 제공(대가가 유상 판매가에 포함), 원료용 반출은 아니다(2001두6586, 2002두9292, 2010두23170).
폐업 시 잔존재화는 공제 판단이 없으면 다툼 없는 것으로 본다(2006두8372). -/
def deemedOk (calibrated : Bool) (f : Facts) : Option Bool :=
  if calibrated then
    if f.cause = some .closureRemaining then given f.inputDeducted
    else some (f.inputDeducted = some true)
  else
    -- 매입세액 공제 요건: 폐업 시 잔존재화는 2007. 1. 1.(법률 제8142호), 사업상 증여 등 자가공급류는 1983년(시행령)부터.
    if f.cause = some .closureRemaining ∧ f.date < 20070101 then some true
    else if f.cause = some .selfSupply ∧ f.date < 19830101 then some true
    else f.inputDeducted

/-- 경매·공매: 2006. 2. 9.부터 국세징수법 공매·민사집행법 강제경매, 2008. 2. 22.부터 담보권 실행 경매 등까지 공급이 아니다
(시행령 제14조 제3항, 현행 제18조 제3항). 그 전에는 일반 원칙. 2006~2008년 사이 임의경매 구분은 입력이 없어 함께 제외로 본다. -/
def auctionOk (f : Facts) : Option Bool :=
  if 20060209 ≤ f.date then some false else base f

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict <|
  match f.cause with
  | some .auction => auctionOk f
  | some .businessTransfer => transferOk calibrated f
  | some .security => some false
  | some .selfSupply | some .closureRemaining => deemedOk calibrated f
  | _ => base f

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.VAT.Supply

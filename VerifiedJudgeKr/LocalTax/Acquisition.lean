import VerifiedJudgeKr.Basic

/-!
# 취득세 납세의무 성립 (구 지방세법 제105조, 2011. 1. 1. 이후 지방세법 제7조)

조문 원문은 `data/statutes/지방세법/법률/제105조/`(2010년까지), `제7조/`(2011년부터). 버전표는 `docs/acq7/versions.md`.

두 갈래를 다룬다.
- `.acquire`: 부동산 등의 취득(사실상 취득, 계약 해제, 명의신탁). 제105조 제2항/제7조 제2항
  "등기·등록 등을 이행하지 아니한 경우라도 사실상으로 취득한 때"(1975년 이래 같은 문언)와 시행령 취득시기 규정.
- `.oligopoly`: 과점주주 간주취득. 제105조 제6항/제7조 제5항. 과점주주 기준은 2007년까지 51% 이상, 2008. 1. 1.부터 50% 초과.
  설립 시 취득 제외 단서는 1997. 10. 1.(제5406호)부터. 증가분 과세는 시행령(1973년 이래).

결론은 `liable`, `notLiable`, `undetermined`. 입력의 `none`은 판결이 그 사실을 적지 않았다는 뜻이다.
지분율은 백분율에 100을 곱한 자연수(81.08% → 8108)로 받는다.
-/

namespace VJK.LocalTax.Acquisition

inductive Kind | purchase | gift | original | trust | other
  deriving Repr, DecidableEq

inductive Nominee | twoParty | threeParty | contract
  deriving Repr, DecidableEq

inductive Role | buyer | nomineeHolder | nomineeTruster | seller | other
  deriving Repr, DecidableEq

inductive Branch | acquire | oligopoly
  deriving Repr, DecidableEq

structure Facts where
  branch : Branch
  /-- 적용 법령 기준일(YYYYMMDD): 취득일, 없으면 판결이 밝힌 구법의 시행 말일, 그것도 없으면 선고일. -/
  date : Nat
  kind : Option Kind := none
  paid : Option Bool := none
  registered : Option Bool := none
  rescinded : Option Bool := none
  rescindedBefore : Option Bool := none
  nominee : Option Nominee := none
  role : Option Role := none
  ratioBefore : Option Nat := none
  ratioAfter : Option Nat := none
  atEstablishment : Option Bool := none
  actualControl : Option Bool := none
  /-- 법률이 소유권 취득 시점을 따로 정함(재개발 분양처분 고시 전, 담보가등기 청산 전 등). -/
  titleDeferred : Option Bool := none
  /-- 과세된 행위 전에 이미 사실상 취득하여 납세의무가 성립함. -/
  earlierAcquisition : Option Bool := none
  /-- 취득이 비과세 대상(신탁에 의한 형식적 이전, 공유권 분할, 기부채납 등. 구법 제110조, 현행 제9조). -/
  nontaxable : Option Bool := none
  /-- 과점주주 측의 주식 취득 행위(자기주식 소각 등으로 지분율만 오른 경우 false). -/
  acquisitionAct : Option Bool := none
  /-- 문제된 법인 재산이 간주취득 대상에서 빠짐(법인 취득분이 비과세, 이미 신탁된 재산 등). -/
  propertyExcluded : Option Bool := none
  deriving Repr

inductive Verdict | liable | notLiable | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def andAll (xs : List (Option Bool)) : Option Bool := xs.foldr and2 (some true)

def toVerdict : Option Bool → Verdict
  | some true => .liable
  | some false => .notLiable
  | none => .undetermined

/-- 판결이 따로 적지 않은 요건은 다툼이 없는 것으로 본다. -/
def given (x : Option Bool) : Option Bool := some (x.getD true)

/-- 과점주주 기준 충족(지분율 ×100). 2007년까지 51% 이상, 2008. 1. 1.(제8835호)부터 50% 초과. -/
def majority (date r : Nat) : Bool :=
  if date < 20080101 then decide (5100 ≤ r) else decide (5000 < r)

/-- 무상승계·원시취득은 대금 지급이 요건이 아니다(시행령 취득시기: 계약일·사용승인일 등). -/
def nonPurchase (k : Option Kind) : Bool :=
  k = some .gift || k = some .original

/-- 판결이 비과세 해당 여부나 취득 시점의 법정 여부만 판단해 부정했으면(취득 사실 자체는 다툼 없음) 취득으로 본다
(2003두4331, 2004두6426, 2003두7453). 그 밖에 취득 요건 사실이 없으면 미정. -/
def undisputed (f : Facts) : Option Bool :=
  if f.nontaxable = some false ∨ f.titleDeferred = some false then some true else none

/-- 사실상 취득.
`literal`: 등기했거나 대금을 지급했으면 취득. 유상승계는 대금을 다 치르지 않아도 시행령의 "계약상 잔금지급일"
(1975~2022년 원칙)에 취득한 것으로 본다. 계약 해제는 따지지 않는다(2001년 이후 시행령 단서는 공증 등 요건을 입력으로 받지 않음).
`calibrated`: 대금 지급 등 실질적 요건이나 소유권이전 형식을 갖춰야 하고 계약상 잔금지급일 도래만으로는 아니다(2002두5115).
취득 전 해제는 취득이 아니고(99두5955), 해제가 있었는데 대금 지급·등기가 확인되지 않으면 취득이 아니다(2000두2204).
2자간 명의신탁의 신탁자가 해지 승소판결만 받고 등기하지 않았으면 취득이 아니다(2000두9311).
3자간 명의신탁의 신탁자가 대금을 지급했으면 신탁자가 취득한다(2005두13360). 취득 후 해제는 영향이 없다(2011두27551).
재개발 분양처분 고시 전 등 법률이 취득 시점을 따로 정한 경우 대금 완납만으로는 취득이 아니다(2001두11090, 2002두12762).
이미 사실상 취득한 뒤 등기를 갖춘 것은 새 취득이 아니다(2010두28151). 과세된 사람이 양도인 지위이면 취득이 아니다(2005두2261).
대금 지급이 확인되지 않은 채 등기도 없는 그 밖의 취득(담보가등기 등)은 취득이 아니다(2000두499). -/
def acquired (calibrated : Bool) (f : Facts) : Option Bool :=
  if calibrated then
    if f.rescindedBefore = some true then some false
    else if f.titleDeferred = some true ∨ f.earlierAcquisition = some true ∨ f.role = some .seller then some false
    else if f.role = some .nomineeTruster ∧ f.nominee ≠ some .threeParty ∧ f.registered = some false then some false
    else if f.registered = some true ∨ f.paid = some true then some true
    else if f.rescinded = some true then some false
    else if f.paid = some false then some false
    else if f.kind = some .other ∧ f.registered = some false then some false
    else if nonPurchase f.kind then some true
    else undisputed f
  else
    if f.registered = some true ∨ f.paid = some true then some true
    else if f.paid = some false then
      (if f.kind = some .purchase ∧ f.date < 20230101 then some true else some false)
    else if nonPurchase f.kind then some true
    else undisputed f

/-- 과점주주 간주취득.
`literal`: 취득 후 과점주주 기준 충족, 지분율 증가(시행령), 1997. 10. 1. 이후에는 설립 시 취득 제외.
`calibrated`: 설립 시 취득은 시기와 관계없이 제외(98두11731: 설립 시분까지 과세한 구 시행령은 모법 위임 없음),
주주권을 실질적으로 행사할 수 있는 지위가 필요(2006두19501). 과점주주 측의 주식 취득 행위가 없으면 아니고(2010두8669),
법인 취득분이 비과세이거나 이미 신탁된 재산은 대상이 아니다(2009두20816, 2014두36266). -/
def oligopolyOk (calibrated : Bool) (f : Facts) : Option Bool :=
  let est := f.atEstablishment = some true
  let notEst : Option Bool :=
    if calibrated then some (!est) else some (!(est && decide (19971001 ≤ f.date)))
  let maj : Option Bool := given (f.ratioAfter.map (majority f.date))
  let inc : Option Bool := given (match f.ratioBefore, f.ratioAfter with
    | some b, some a => some (decide (b < a))
    | _, _ => none)
  if calibrated then andAll [notEst, maj, inc, given f.actualControl, given f.acquisitionAct,
                             some (!(f.propertyExcluded.getD false))]
  else andAll [notEst, maj, inc]

/-- 비과세(구법 제110조, 현행 제9조)는 문언상 요건이므로 두 규칙 모두 적용한다. -/
def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict <|
  if f.nontaxable = some true then some false else
  match f.branch with
  | .acquire => acquired calibrated f
  | .oligopoly => oligopolyOk calibrated f

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.LocalTax.Acquisition

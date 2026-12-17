import VerifiedJudgeKr.Basic

/-!
# 신의성실원칙·비과세관행·소급과세 금지 (국세기본법 제15조, 제18조 제2항·제3항)

조문 원문은 `data/statutes/국세기본법/법률/제15조/`, `제18조/`. 1975년 이후 실질 문언은 바뀌지 않았다.

한 쟁점에서 원칙 위반(과세관청 쪽은 처분 위법, 납세자 쪽은 납세자 주장 배척)이 성립하는지 가린다.
결론은 `violated`, `notViolated`, `undetermined`. 요건 사실(공적 견해표명, 귀책사유, 비과세 의사 등)은 법원 판단을 입력으로 받는다.
입력의 `none`은 판결이 그 요건을 따로 판단하지 않았다는 뜻이다.
-/

namespace VJK.NTS.GoodFaith

inductive Doctrine
  /-- 과세관청에 대한 신의칙(공적 견해표명에 반하는 처분). -/
  | authority
  /-- 납세자에 대한 신의칙. -/
  | taxpayer
  /-- 비과세관행(제18조 제3항). -/
  | practice
  /-- 소급과세 금지(제18조 제2항). -/
  | retroactivity
  deriving Repr

structure Facts where
  doctrine : Doctrine
  publicStatement : Option Bool := none
  competent : Option Bool := none
  noFault : Option Bool := none
  reliance : Option Bool := none
  contrary : Option Bool := none
  harmed : Option Bool := none
  factsChanged : Option Bool := none
  longNonTaxation : Option Bool := none
  intentNotToTax : Option Bool := none
  /-- 납세자 신의칙 요건 전체(배신행위, 과세관청의 신뢰, 보호가치). -/
  betrayal : Option Bool := none
  liabilityBefore : Option Bool := none
  retroactiveApplied : Option Bool := none
  deriving Repr

inductive Verdict | violated | notViolated | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def andAll (xs : List (Option Bool)) : Option Bool := xs.foldr and2 (some true)

def toVerdict : Option Bool → Verdict
  | some true => .violated
  | some false => .notViolated
  | none => .undetermined

/-- 판결이 따로 판단하지 않은 요건은 다툼이 없는 것으로 본다. -/
def given (x : Option Bool) : Option Bool := some (x.getD true)

def neg (x : Option Bool) : Option Bool := x.map (!·)

/-- 과세관청 신의칙. `literal`은 제15조 문언("신의에 따라 성실하게")에서 바로 읽을 수 있는 최소 요건(견해표명과 그에 반하는 처분)만 본다.
`calibrated`는 판례 5요건(공적 견해표명, 귀책사유 없는 신뢰, 신뢰에 따른 행위, 반하는 처분, 이익 침해)과
권한 있는 자의 표명, 사정 변경 시 효력 상실을 더한다(대법원 1985년 이래 확립, 보정용 98두2119 등). -/
def authorityOk (calibrated : Bool) (f : Facts) : Option Bool :=
  if calibrated then
    andAll [given f.publicStatement, given f.competent, given f.noFault, given f.reliance,
            given f.contrary, given f.harmed, neg (some (f.factsChanged.getD false))]
  else
    andAll [given f.publicStatement, given f.contrary]

/-- 비과세관행. `literal`: 문언은 "관행이 일반적으로 납세자에게 받아들여진 후"이므로 장기간 불과세 사실로 족하다.
`calibrated`: 과세관청이 과세할 수 있음을 알면서 과세하지 않는다는 의사와 그 표시까지 필요하다(97누11065 등). -/
def practiceOk (calibrated : Bool) (f : Facts) : Option Bool :=
  if calibrated then andAll [given f.longNonTaxation, given f.intentNotToTax]
  else given f.longNonTaxation

/-- 소급과세 금지: 납세의무 성립 후의 새 법령·해석을 그 성립분에 적용했는가. -/
def retroOk (f : Facts) : Option Bool :=
  andAll [given f.liabilityBefore, given f.retroactiveApplied]

/-- 납세자 신의칙은 극히 제한적으로 적용하므로 요건 충족 판단이 있어야 한다(미정이면 유보). -/
def taxpayerOk (f : Facts) : Option Bool := f.betrayal

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict <|
  match f.doctrine with
  | .authority => authorityOk calibrated f
  | .practice => practiceOk calibrated f
  | .retroactivity => retroOk f
  | .taxpayer => taxpayerOk f

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.NTS.GoodFaith

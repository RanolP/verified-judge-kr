import VerifiedJudgeKr.Basic

/-!
# 교통사고처리 특례 (교통사고처리 특례법 제3조 제2항·제4조)

조문 원문은 `data/statutes/교통사고처리특례법/`, 버전표는 `docs/traffic3/versions.md`.

차의 교통으로 업무상과실치상죄·중과실치상죄(또는 재물손괴)를 범한 운전자는
- 피해자의 명시적 의사에 반하여 공소를 제기할 수 없고(제3조 제2항 본문),
- 종합보험·공제에 가입했으면 공소를 제기할 수 없다(제4조).
다만 도주(1982~)·음주측정불응(2010. 1. 25.~)이나 단서 각 호의 사유(신호위반, 중앙선 침범, 제한속도 20km/h 초과 등)가 있으면 특례가 배제되고,
보험 특례는 피해자가 중상해를 입으면 배제된다(헌재 2009. 2. 26. 2005헌마764 위헌, 법률 제9941호 2010. 1. 25.).

결론 `lawful` = 공소 제기 가능, `unlawful` = 공소 제기 불가(공소기각), `undetermined`. 판결이 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
보험 가입 여부가 적혀 있지 않으면 가입한 것으로 본다(특례 사건의 대부분이 보험·합의를 전제로 한다; 가정).
-/

namespace VJK.Crim.TrafficAccident

inductive Item | signal | centerline | speeding | overtaking | railroad | crosswalk | unlicensed | drunk | sidewalk
  | passenger | schoolZone | cargo | other
  deriving Repr, DecidableEq

structure Facts where
  /-- 사고일(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  item : Option Item := none
  injuryOnly : Option Bool := none
  fled : Option Bool := none
  exceptionMet : Option Bool := none
  insured : Option Bool := none
  seriousInjury : Option Bool := none
  consent : Option Bool := none
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def or2 : Option Bool → Option Bool → Option Bool
  | some true, _ => some true
  | _, some true => some true
  | some false, some false => some false
  | _, _ => none

def toVerdict : Option Bool → Verdict
  | some true => .lawful
  | some false => .unlawful
  | none => .undetermined

def given (x : Option Bool) : Option Bool := some (x.getD true)
def givenNot (x : Option Bool) : Option Bool := some (!(x.getD false))

/-- 단서 각 호의 시행일(사고일 기준). 보도침범·승객추락 1993. 7. 1., 어린이보호구역 2009. 12. 22., 화물 낙하 2017. 12. 3. -/
def itemFrom : Item → Nat
  | .sidewalk | .passenger => 19930701
  | .schoolZone => 20091222
  | .cargo => 20171203
  | .other => 99999999
  | _ => 19820101

/-- 중상해의 보험 특례 배제: `literal`은 법률 문언(2010. 1. 25.), `calibrated`는 헌재 위헌결정일(2009. 2. 26.). -/
def seriousFrom (calibrated : Bool) : Nat := if calibrated then 20090226 else 20100125

/-- 특례 배제 사유: 사망, 도주, 단서 각 호. -/
def excluded (f : Facts) : Option Bool :=
  let exc := match f.item with
    | some i => and2 (some (decide (f.date ≥ itemFrom i))) (given f.exceptionMet)
    | none => some false
  or2 (some (f.injuryOnly == some false)) (or2 (some (f.fled == some true)) exc)

/-- 특례가 배제되지 않을 때: 처벌 불원 의사가 없고, 보험 미가입이거나 (중상해 ∧ 배제 시점 이후).
`calibrated`: 판결이 처벌불원 의사를 다루면서 보험을 적지 않았으면 미가입으로 본다(반의사불벌만 문제 된 사안, 2012도568). -/
def unprotected (calibrated : Bool) (f : Facts) : Option Bool :=
  let insuredDefault := !(calibrated && f.consent.isSome)
  and2 (givenNot f.consent)
    (some (!(f.insured.getD insuredDefault) || (f.seriousInjury == some true && f.date ≥ seriousFrom calibrated)))

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict (or2 (excluded f) (unprotected calibrated f))

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.Crim.TrafficAccident

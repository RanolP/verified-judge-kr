import VerifiedJudgeKr.Basic

/-!
# 자경농지 양도소득세 비과세·감면 (구 소득세법 제5조 제6호 라목, 조세특례제한법 제69조, 각 시행령)

조문 원문은 `data/statutes/`, 버전표는 `docs/farm69/versions.md`.

결론은 `qualifies`(비과세·감면 요건 충족), `notQualifies`, `undetermined`.
판결이 따로 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다. 자경 기간은 0.1년 단위(×10).
1994~1998년 구 조세감면규제법 원문은 legalize-kr에 없어 1991~1993년 규칙을 이어 적용한다(가정).
-/

namespace VJK.PIT.Farm

inductive Regime | reduction | exemption | replacement
  deriving Repr, DecidableEq

structure Facts where
  /-- 양도일(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  regime : Option Regime := none
  yearsX10 : Option Nat := none
  resident : Option Bool := none
  selfCultivation : Option Bool := none
  farmland : Option Bool := none
  urban : Option Bool := none
  deriving Repr

inductive Verdict | qualifies | notQualifies | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def andAll (xs : List (Option Bool)) : Option Bool := xs.foldr and2 (some true)

def toVerdict : Option Bool → Verdict
  | some true => .qualifies
  | some false => .notQualifies
  | none => .undetermined

def given (x : Option Bool) : Option Bool := some (x.getD true)
def givenNot (x : Option Bool) : Option Bool := some (!(x.getD false))

/-- 8년 이상 경작(1975년 이래 통산). 3년 특례(경영이양)는 모형 밖. -/
def yearsOk (f : Facts) : Option Bool := given (f.yearsX10.map (80 ≤ ·))

/-- 재촌 요건: 1991. 1. 1.부터(구 시행령 제14조, 조특령 제66조). -/
def residentFrom : Nat := 19910101

/-- 도시지역 편입·환지예정지 배제: 1989. 1. 1.부터. -/
def urbanFrom : Nat := 19890101

/-- `literal`: 그때 문언. 재촌은 1991년부터, 편입 배제는 1989년부터. 직접 경작 정의는 2006. 2. 9.부터 시행령에 있으나
'자경'이라는 문언 자체가 직접 경작을 요구하므로 항상 본다.
`calibrated`: 같음(보정용에 시기 차이를 드러낸 사례가 없음). -/
def judgeWith (_calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict <| andAll
    [ yearsOk f
    , if residentFrom ≤ f.date then given f.resident else some true
    , given f.selfCultivation
    , given f.farmland
    , if urbanFrom ≤ f.date then givenNot f.urban else some true ]

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.PIT.Farm

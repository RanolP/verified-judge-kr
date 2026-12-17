import VerifiedJudgeKr.Basic

/-!
# 실질과세 (국세기본법 제14조)

조문 원문은 `data/statutes/국세기본법/법률/제14조/`, 버전표는 `docs/nts14/versions.md`.

① 과세대상의 귀속이 명의일 뿐이고 사실상 귀속되는 자가 따로 있으면 사실상 귀속되는 자를 납세의무자로 한다.
② 과세표준의 계산은 거래의 명칭·형식에 관계없이 그 실질 내용에 따른다.
③ (2007. 12. 31. 신설) 제3자를 통한 간접 거래나 둘 이상의 행위·거래를 거치는 방법으로 부당하게 조세를 감소시키면
   경제적 실질 내용에 따라 하나의 직접 거래로 보아 과세한다.

판결이 다루는 두 유형:
- 과세관청이 형식과 다른 실질에 따라 과세한 경우(`bySubstance = true`): 형식과 실질이 괴리되고(다단계 재구성이면 법적 근거도 있어야) 적법.
- 과세관청이 형식대로 과세하고 납세자가 실질을 주장하는 경우(`bySubstance = false`): 괴리가 인정되지 않아야 적법.

결론은 `lawful`, `unlawful`, `undetermined`. 판결이 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
-/

namespace VJK.NTS.Substance

inductive Kind | attribution | content | multistep
  deriving Repr, DecidableEq

structure Facts where
  /-- 거래일 또는 과세기간 말(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  type : Option Kind := none
  bySubstance : Option Bool := none
  gap : Option Bool := none
  avoidance : Option Bool := none
  specificRule : Option Bool := none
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

/-- 제14조 제3항 시행(법률 제8830호, 2008. 1. 1.). -/
def multistepFrom : Nat := 20080101

/-- 다단계 거래 재구성의 법적 근거: 개별 세법 특별 규정이 있거나 제14조 제3항 시행 후 거래. -/
def legalBasis (f : Facts) : Option Bool :=
  if f.type == some .multistep then
    (if f.specificRule == some true || f.date ≥ multistepFrom then some true else some false)
  else some true

/-- `literal`: 괴리 ∧ 법적 근거.
`calibrated`: 조세회피 목적도 요구한다(판결이 부정하면 실질과세 불가). -/
def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict <|
    if f.bySubstance == some false then
      (given f.gap).map (! ·)
    else
      andAll ([given f.gap, legalBasis f] ++ (if calibrated then [given f.avoidance] else []))

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.NTS.Substance

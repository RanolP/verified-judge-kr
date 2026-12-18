import VerifiedJudgeKr.Basic

/-!
# 가산세 감면: 정당한 사유 (국세기본법 제48조 제1항)

조문 원문은 `data/statutes/국세기본법/법률/제48조/`, 버전표는 `docs/nts48/versions.md`.

결론은 `penalty`(가산세 적법), `noPenalty`(정당한 사유 있어 부과 불가), `undetermined`.

입력은 판결이 인정한 사정의 범주다. 법령 부지·착오, 세무대리인 등 제3자의 잘못은 그것만으로 정당한 사유가 아니고,
해석상 견해 대립, 과세관청 공적 견해 신뢰, 의무 이행을 기대할 수 없는 객관적 사정은 정당한 사유가 된다.
-/

namespace VJK.NTS.Penalty

inductive PenaltyType | underreport | latePayment | withholding | invoice | other
  deriving Repr, DecidableEq

structure Facts where
  /-- 의무 기한(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  penaltyType : Option PenaltyType := none
  ignorance : Option Bool := none
  dispute : Option Bool := none
  reliance : Option Bool := none
  impossibility : Option Bool := none
  thirdParty : Option Bool := none
  deriving Repr

inductive Verdict | penalty | noPenalty | undetermined
  deriving DecidableEq, Repr

/-- 정당한 사유가 되는 사정이 하나라도 인정되었는가. -/
def justified (f : Facts) : Bool :=
  f.dispute = some true || f.reliance = some true || f.impossibility = some true

/-- 제48조 제1항에 '정당한 사유'가 들어온 시행일(법률 제8139호). 그 전 문언은 천재지변 등 기한연장 사유만 정했다. -/
def statuteFrom : Nat := 20070101

/-- `literal`: 그때 문언. 2007년 전에는 기한연장 사유가 아니면 감면하지 않는다(입력에 기한연장 사유 없음).
`calibrated`: 정당한 사유 법리를 시기와 관계없이 적용(판례가 2007년 전부터 가산세 일반 법리로 적용). -/
def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  if (calibrated || statuteFrom ≤ f.date) && justified f then .noPenalty else .penalty

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.NTS.Penalty

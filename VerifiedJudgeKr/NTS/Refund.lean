import VerifiedJudgeKr.Basic

/-!
# 경정청구 (국세기본법 제45조의2)

조문 원문은 `data/statutes/국세기본법/법률/제45조의2/`, 버전표는 `docs/nts45/versions.md`.

경정청구가 적법한지(청구 적격, 청구기간, 후발적 사유)를 가린다. 결론은 `allowed`(적법: 거부처분 위법 방향의 전제),
`denied`(부적법), `undetermined`.
-/

namespace VJK.NTS.Refund

def addYears (d : Date) (y : Nat) : Date := d + 10000 * y

/-- 날짜에 개월을 더한다(`YYYYMMDD`, 일자는 그대로). -/
def addMonths (d : Date) (m : Nat) : Date :=
  let y := d / 10000
  let mo := d / 100 % 100
  let day := d % 100
  let t := mo - 1 + m
  (y + t / 12) * 10000 + (t % 12 + 1) * 100 + day

/-! ## 통상의 경정청구 기간

법정신고기한 경과 후 1년(법률 제4810호, 1995. 1. 1.) → 2년(제6303호, 2000. 12. 29.) → 3년(제7582호, 2005. 7. 13.)
→ 5년(제12848호, 2015. 1. 1.). 연장 개정 부칙은 "시행 당시 종전 기간이 지나지 않은 분"에 새 기간을 적용하는 꼴이므로
(제7582호 부칙, 제12848호 부칙) 각 시행일에 종전 기간이 남아 있으면 새 기간으로 늘린다.
제6303호 부칙("시행일이 속하는 과세기간분부터")도 같은 방식으로 근사한다(`versions.md` 모호점). -/

def extensions : List (Date × Nat) := [(20001229, 2), (20050713, 3), (20150101, 5)]

def ordinaryDeadline (due : Date) : Date :=
  extensions.foldl (fun d (eff, y) => if d ≥ eff then addYears due y else d) (addYears due 1)

/-! ## 후발적 사유 청구기간

사유가 발생한 날(1995~2000. 12. 28.) → 발생한 것을 안 날(2000. 12. 29.~)부터 2개월, 2016. 1. 1. 이후 청구분은 3개월
(제13552호 부칙: 시행 전 종전 기간이 지난 분은 종전). -/

def subsequentDeadline (known : Date) : Date :=
  if addMonths known 2 ≥ 20160101 then addMonths known 3 else addMonths known 2

/-- 후발적 사유의 종류. -/
inductive Event
  /-- 신고·결정의 계산 근거가 된 거래·행위 자체에 관한 판결로 그것이 다른 것으로 확정(제2항 제1호). -/
  | transactionJudgment
  /-- 사해행위취소 판결: 채권자와 수익자 사이에서만 상대적으로 효력이 있다. -/
  | relativeJudgment
  /-- 판결이 있으나 신고 당시 거래·행위의 존부나 법률효과를 다른 것으로 확정하지 않은 경우(2006두10023, 2009두22379). -/
  | judgmentNotOnTransaction
  /-- 다른 사건 판결 등으로 법령 해석만 달라진 경우. -/
  | interpretationChange
  /-- 소득의 원인이 된 채권이 회수불능 등으로 소득이 실현되지 않는 것으로 확정(2013두18810). 문언에 열거되지 않음. -/
  | incomeUnrealized
  /-- 해제권 행사, 부득이한 사유로 인한 계약 해제·취소(시행령 제25조의2). -/
  | rescission
  /-- 장래효만 있는 새 합의, 신고 당시 사정의 재평가 등. -/
  | prospectiveOnly
  /-- 그 밖에 법원이 후발적 사유 해당 여부를 판단한 것(시행령 사유, 소득 미실현 확정 등). -/
  | other (qualifies : Option Bool)
  deriving Repr

inductive Claim
  /-- 제1항 통상의 경정청구. `due`: 법정신고기한. `amendedDue`: 소득처분에 따른 추가신고·재연말정산 납부기한. -/
  | ordinary (due : Option Date) (amendedDue : Option Date)
  /-- 제2항 후발적 경정청구. `known`: 사유가 발생한 것을 안 날. -/
  | subsequent (event : Event) (known : Option Date)
  deriving Repr

structure Facts where
  claim : Claim
  /-- 청구일(증액경정 뒤 당초 신고분을 다투는 사건은 증액경정일: 그때 청구기간이 남아 있었는지가 쟁점). -/
  claimDate : Option Date := none
  /-- 과세표준신고서를 법정신고기한 안에 냈거나 결정을 받은 자인가(청구권자). -/
  standing : Bool := true
  /-- 원천징수의무자가 청구하는 경우 그 소득이 경정청구 준용 대상인가(제4항, 2003. 12. 30. 신설). `none`이면 원천징수 사건 아님. -/
  withholdingCovered : Option Bool := none
  /-- 제45조의2가 아니라 다른 절차(결손금 소급공제 환급신청 등)로만 구할 수 있는 것인가. -/
  otherProcedure : Bool := false
  /-- 날짜가 판결문에 없을 때 법원이 판단한 기간 준수 여부. 다툼이 없으면 `some true`. -/
  timely : Option Bool := some true
  deriving Repr

inductive Verdict | allowed | denied | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def toVerdict : Option Bool → Verdict
  | some true => .allowed
  | some false => .denied
  | none => .undetermined

/-- 청구 적격. 원천징수의무자는 명문 규정이 있는 소득에만 청구할 수 있고, 조리상 경정청구권은 없다
(2003두7651, 2004두7993, 2007두18284). -/
def eligible (f : Facts) : Bool :=
  f.standing && !f.otherProcedure && (f.withholdingCovered.getD true)

/-- 후발적 사유 해당. `literal`은 판결로 거래·행위가 다른 것으로 확정되면 사해행위취소 판결도 해당한다고 읽는다.
`calibrated`는 사해행위취소의 상대적 효력(2012두8151)을 반영한다. -/
def qualifies (calibrated : Bool) : Event → Option Bool
  | .transactionJudgment => some true
  | .relativeJudgment => some !calibrated
  | .judgmentNotOnTransaction => some false
  | .interpretationChange => some false
  | .incomeUnrealized => if calibrated then some true else none
  | .rescission => some true
  | .prospectiveOnly => some false
  | .other q => q

def timelyBy (f : Facts) (deadline : Option Date) : Option Bool :=
  match deadline, f.claimDate with
  | some d, some c => some (decide (c ≤ d))
  | _, _ => f.timely

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict <|
  if !eligible f then some false
  else match f.claim with
    | .ordinary due amended =>
      -- 소득처분에 따른 추가신고·재연말정산이 있으면 그 기한부터 센다(2009두20274, 2009두23587).
      let base := if calibrated then (amended <|> due) else due
      timelyBy f (base.map ordinaryDeadline)
    | .subsequent ev known =>
      and2 (qualifies calibrated ev) (timelyBy f (known.map subsequentDeadline))

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.NTS.Refund

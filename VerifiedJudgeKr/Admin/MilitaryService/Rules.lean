import VerifiedJudgeKr.Basic

/-!
# 병역 소집·이탈·면제 연령: 병역법 제6조·제71조·제85조·제88조·제89조의2 (명제 규칙)

조문 원문은 싣지 않는다. 참조와 시행일은 `docs/mil88/rules.json`, `docs/mil88/versions.md`에 있다.

* **원자 사실**: 값 필드. 판결문이 말하지 않으면 `none`이다.
* **모르는 값**: 이름이 `undetermined`로 시작하는 `Prop` 필드. 판결문이 말하지 않은 사실에 결론이 걸리면
  규칙은 이 필드로 떨어진다. 대장은 이 필드를 전제로 받을 수 없으므로(`scripts/ledger/build.py`),
  침묵에서는 어느 쪽 결론도 나오지 않는다.
-/

namespace VJK.Admin.MilitaryService

/-- 통지서가 부과한 의무(제88조 제1항 각 호). -/
inductive Service
  /-- 현역입영(제1호). -/
  | active
  /-- 공익근무요원·사회복무요원·대체복무요원 소집(제2호). -/
  | social
  /-- 교육소집·군사교육소집(제3호). -/
  | education
  /-- 병력동원소집·전시근로소집(제4호). -/
  | mobilization
  deriving Repr, DecidableEq

/-- 통지서가 간 곳(사실). -/
inductive Receiver
  /-- 본인이 받았다. -/
  | self
  /-- 본인이 없어 세대주·가족·고용주·선정된 수령인이 받았다(제6조 제5항, 종전 제2항·제3항). -/
  | proxy
  /-- 본인이 받기를 거절했고 통지서를 받지 않았다. -/
  | refused
  deriving Repr, DecidableEq

structure World where
  /-- 통지서가 부과한 의무. -/
  service : Option Service
  /-- 통지서가 간 곳. -/
  receiver : Option Receiver
  /-- 통지서가 송달된 날. -/
  noticeOn : Option Date
  /-- 대신 받은 사람이 본인에게 통지서나 그 내용을 전했다. -/
  passedOn : Option Bool
  /-- 통지서가 정한 입영일·소집일. -/
  enlistOn : Option Date
  /-- 실제로 입영하거나 소집에 응한 날. -/
  enteredOn : Option Date
  /-- 법원이 "그날까지 입영하지 않았다"고 인정한 날. -/
  missedThrough : Option Date
  /-- 법원이 정해진 기간이 지나도록 입영하지 않았다/않은 것이 아니라고 직접 인정했다. -/
  missedPeriod : Option Bool
  /-- 정당한 사유 없이 이탈한 날수로 지목되고 법원이 인정한 이탈 일수의 합계. -/
  absentDays : Option Nat
  /-- 출생 연도. -/
  birthYear : Option Nat
  /-- 면제 연령을 따지는 날. -/
  asOf : Option Date
  /-- 제71조 제1항 단서 각 호의 하나에 해당하는지. -/
  extendedAge : Option Bool
  undeterminedReceipt : Prop
  undeterminedMissed : Prop
  undeterminedCause : Prop
  undeterminedAbsence : Prop
  undeterminedAge : Prop

/-- `YYYYMMDD` 날짜의 일련번호(그레고리력). -/
def dayNum (d : Date) : Nat :=
  let y := d / 10000
  let m := d / 100 % 100
  let a := (14 - m) / 12
  let y' := y + 4800 - a
  let m' := m + 12 * a - 3
  d % 100 + (153 * m' + 2) / 5 + 365 * y' + y' / 4 - y' / 100 + y' / 400

/-- 제88조 제1항의 유예 기간(일). 현역입영은 2005. 7. 1. 시행 법률 제7272호 전에 5일이었고, 새 기간은 시행 뒤
최초로 통지서를 받은 사람부터 적용한다(부칙 제5조). 통지일을 모르면 입영일이 2005. 7. 1. 전일 때만 5일로 정한다.
입영일이 1994. 1. 1.(법률 제4685호 시행) 전이면 당시 기간을 확인하지 못해 `none`이다. -/
def graceDays (w : World) : Option Nat :=
  match w.service, w.enlistOn with
  | some s, some e =>
    if e < 19940101 then none else
    match s with
    | .active =>
      match w.noticeOn with
      | some n => some (if n < 20050701 then 5 else 3)
      | none => if e < 20050701 then some 5 else none
    | .social => some 3
    | .education => some 3
    | .mobilization => some 2
  | _, _ => none

/-- 71조의 면제 연령 (원칙, 단서). 1979. 12. 31. 이전 출생은 31세·36세(법률 제9946호 부칙 제6조), 그 뒤는 36세·38세. -/
def exemptAges (birthYear : Nat) : Nat × Nat :=
  if birthYear ≤ 1979 then (31, 36) else (36, 38)

/-- 그날 입영·소집 의무가 연령으로 면제된 상태다. "○세부터"는 그 연령이 되는 해의 1월 1일부터다(제2조 제2항). -/
def AgeExempt (w : World) : Prop :=
  match w.birthYear, w.asOf with
  | some b, some d =>
    if d < 19940101 then w.undeterminedAge
    else if d.year < b + (exemptAges b).1 then False
    else if b + (exemptAges b).2 ≤ d.year then True
    else match w.extendedAge with
      | some true => False
      | some false => True
      | none => w.undeterminedAge
  | _, _ => w.undeterminedAge

end VJK.Admin.MilitaryService

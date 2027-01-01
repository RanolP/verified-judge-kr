import VerifiedJudgeKr.Basic

/-!
# 병역 소집·이탈·면제 연령: 병역법 제6조·제41조·제71조·제85조·제88조·제89조의2 (명제 규칙)

조문 원문은 싣지 않는다. 참조와 시행일은 `docs/mil88/rules.json`, `docs/mil88/versions.md`에 있다.
조문에서 온 규칙과 판례에서 온 규칙을 나누고, 판례에서 온 것에는 [법리]와 판결 번호를 적는다.

* **원자 사실**: 값 필드. 판결문이 말하지 않으면 `none`이다.
* **모르는 값**: 이름이 `undetermined`로 시작하는 `Prop` 필드. 판결문이 말하지 않은 사실에 결론이 걸리면
  규칙은 이 필드로 떨어진다. 대장은 이 필드를 전제로 받을 수 없으므로(`scripts/ledger/build.py`),
  침묵에서는 어느 쪽 결론도 나오지 않는다.
* **정당한 사유의 평가는 전제로 받지 않는다.** 법원이 인정한 사실에서 `CauseGround`가 서면 정당한 사유가 있고,
  그 밖에는 `undeterminedCause`에 남는다. 그래서 `¬ JustCause w`와 유죄의 완결(`Evasion w`)은 이 규칙에서 증명되지 않는다.
  피고인이 내세운 이유 하나가 정당한 사유가 아니라는 것은 `NotCause w`(약한 목표)로 적는다.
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
  /-- 징병검사·병역판정검사·신체검사. 제88조의 의무는 아니고 제71조의 면제 대상이다. -/
  | exam
  deriving Repr, DecidableEq

/-- 통지서가 간 곳(사실). -/
inductive Receiver
  /-- 본인이 받았다. -/
  | self
  /-- 본인이 없어 세대주·가족·고용주·선정된 수령인이 받았다(제6조 제5항). -/
  | proxy
  /-- 본인이 수령을 거절했다(유치송달 같은 특별한 송달이 있었으면 `special`로 적는다). -/
  | refused
  /-- 유치송달·공시송달처럼 다른 법령에 따른 특별한 송달(제6조 제9항). 효과는 정하지 않는다. -/
  | special
  deriving Repr, DecidableEq

/-- 입영일·소집일 무렵의 질병(사실). -/
inductive Illness
  /-- 의사가 안정과 가료를 요한다고 진단한 상태다. -/
  | needsRest
  /-- 의사의 진단서를 붙여 그 질병으로 응할 수 없다고 신고했다(안정이 필요한지는 판결문에 없음). -/
  | certified
  /-- 당일 새벽에 복통이 생겨 집에서 약물치료를 받았다. -/
  | dayPain
  deriving Repr, DecidableEq

/-- 입영·소집·복무에 응하지 않은 이유로 내세웠고, 그 사정이 있었다고 법원이 인정한 사실. -/
inductive Reason
  /-- 종교적 신념 등 양심상의 결정. 진정한 양심인지는 말하지 않는다. -/
  | conscience
  /-- 의무를 지운 처분이나 그 전제인 해고 등의 효력을 다투는 소송을 냈다. -/
  | litigation
  /-- 면제 여부를 문의해 알아보고 처리하겠다는 답을 들었다. -/
  | inquiry
  deriving Repr, DecidableEq

/-- 양심적 병역거부에 관해 판결이 스스로 따른다고 적은 전원합의체 판결. -/
inductive EnBanc
  /-- 2004. 7. 15. 선고 2004도2965(정당한 사유가 아니다). 2018. 11. 1.에 변경되었다. -/
  | y2004
  /-- 2018. 11. 1. 선고 2016도10912(진정한 양심이면 정당한 사유다). -/
  | y2018
  deriving Repr, DecidableEq

/-- 편입취소(또는 그에 따른 입영·소집) 처분이 든 사유. -/
inductive Basis
  /-- 편입 당시 업체의 해당 분야에 종사하지 않았다(제40조 제2호). -/
  | outOfField
  /-- 해고되거나 퇴직했다(제40조 제1호). -/
  | retired
  /-- 해고된 것이 옛 병역법 제46조 제2항 제1호(1990. 4. 1. 삭제 전: 의무종사기간 중 "퇴직하거나 해당 전문분야에 종사하지 아니한 자")에
  해당한다고 보았다. 종사하지 않은 것이 그 해고 때문이 아닌 다른 사정이면 쓰지 않는다. -/
  | dismissedOldItem1
  /-- 부정한 방법으로 편입·전직했다(제41조 제1항 제1호). -/
  | fraud
  /-- 국외여행 허가기간 안에 귀국하지 않았다(제41조 제1항 제7호, 옛 특례보충역에는 조문이 없었다). -/
  | lateReturn
  deriving Repr, DecidableEq

/-- 제71조 제1항 단서 각 호 가운데 해당하는 것(사실). -/
inductive Extension
  /-- 어느 호에도 해당하지 않는다고 법원이 인정했다. -/
  | noneOf
  /-- 산업기능요원·전문연구요원 편입이 취소되었다(제4호). -/
  | industryCancelled
  /-- 의무·법무·군종·수의사관후보생 병적에서 제적되었다(현행 제5호, 1994년 시행 당시 제4호). -/
  | cadetRemoved
  /-- 국외 체재·거주를 이유로 징병검사나 입영이 연기된 일이 있다(제6호). -/
  | abroadPostponed
  deriving Repr, DecidableEq

structure World where
  -- 통지와 처분
  /-- 통지서가 부과한 의무. -/
  service : Option Service
  /-- 통지서가 간 곳. -/
  receiver : Option Receiver
  /-- 통지서가 송달된 날. -/
  noticeOn : Option Date
  /-- 대신 받은 사람이 본인에게 통지서나 그 내용을 전했다. -/
  passedOn : Option Bool
  /-- 통지서가 정한 입영일·소집일(선발시험 응시 통지면 가라고 한 날). -/
  enlistOn : Option Date
  /-- 입영의 전제인 편입처분이 취소된 날. -/
  orderCancelledOn : Option Date
  /-- 지원자가 아직 병적에 편입되지 않았다. -/
  volunteerNotEnrolled : Option Bool
  /-- 통지가 입영이 아니라 병적 편입 전의 선발시험에 응시하라는 것이다. -/
  examCallOnly : Option Bool
  /-- 선고받은 징역의 (장기) 개월 수. -/
  sentenceMonths : Option Nat
  /-- 그 형이 감면되어 3년 미만이 되었는지. 그렇지 않다고 인정됐을 때만 `some false`다. -/
  commutedBelow3 : Option Bool
  /-- 가석방된 날. -/
  paroledOn : Option Date
  /-- 가석방 때 남은 형기(개월). -/
  monthsLeft : Option Nat
  /-- 가석방이 실효·취소되지 않고 남은 형기가 모두 지났다. -/
  paroleCompleted : Option Bool
  -- 입영·응소
  /-- 소집 자체에는 응했다(그 뒤 복무를 이탈했더라도). -/
  responded : Option Bool
  /-- 실제로 입영한 날. -/
  enteredOn : Option Date
  /-- 법원이 "그날까지 입영하지 않았다"고 인정한 날. -/
  missedThrough : Option Date
  /-- 법원이 정해진 기간이 지나도록 입영하지 않았다고(또는 그렇지 않다고) 직접 인정했다. -/
  missedPeriod : Option Bool
  /-- 기간의 말일이 토요일·일요일이 아닌 공휴일인지. -/
  lastDayHoliday : Option Bool
  -- 응하지 않은 이유
  reason : Option Reason
  enBanc : Option EnBanc
  /-- 그 복무가 집총이나 군사훈련을 수반하는지. -/
  militaryTraining : Option Bool
  /-- 병무청장이 그 복무를 직접적·구체적으로 지휘·감독하는지(사회복무요원). -/
  directCommand : Option Bool
  /-- 처분의 효력정지(집행정지·가처분) 신청이 받아들여졌는지. -/
  stayGranted : Option Bool
  illness : Option Illness
  /-- 연기신청이 받아들여지지 않았다는 통지를 받았는지. 판결문이 말하지 않으면 `none`이고, 받지 않았다는 뜻이 아니다. -/
  postponeDenied : Option Bool
  /-- 그 입영·소집에 관하여 기일까지 질병을 당국에 신고하거나 연기원을 냈다. -/
  illnessReported : Option Bool
  /-- 입영할 의사가 있었다고 법원이 인정했는지(의사를 밝힌 사실을 의심 없이 인정한 경우 포함). -/
  willing : Option Bool
  /-- 기일 뒤에 입영할 의사를 당국에 밝힌 날. -/
  offeredOn : Option Date
  /-- 입영일에 지정된 곳에 갔다. -/
  arrived : Option Bool
  /-- 입영 실무 담당자가 입영할 수 없다고 했고, 그 때문에 입영하지 못했다. -/
  blocked : Option Bool
  /-- 담당자가 지연입영할 수 있는 마지막 날이라고 알려 준 날. -/
  toldLastDay : Option Date
  /-- 그 안내 때문에 입영을 포기하거나 연기신청을 하지 못했다. 인과에 관한 법원의 평가라 대장은 이것을 인정사실로 받지 않고
  판단 전제(`Assessments`)로만 받는다. -/
  gaveUpByTold : Option Bool
  /-- 통지서를 기일 직전에 받아, 연기신청에 필요한 서류를 기일 전에 발급받지 못했다. -/
  postponeImpossible : Option Bool
  /-- 필요한 서류를 갖춰 연기를 신청했다. -/
  postponeFiled : Option Bool
  /-- 당국의 방침상 신청하면 반드시 연기해 주는 사람이다. -/
  postponeAutomatic : Option Bool
  /-- 연기처분이 없었던 것은 담당자의 착오 때문이다. -/
  clericalError : Option Bool
  /-- 법령이 정한 연기 사유가 있었다. -/
  postponeGround : Option Bool
  /-- 담당 직원이 신청했으니 당연히 연기된다고 말했고 본인이 그 말을 믿었다. -/
  toldPostponed : Option Bool
  /-- 그때의 소집 방침이 어떤 부류의 사람을 소집 대상에서 제외했다. -/
  policyExcludes : Option Bool
  /-- 그 사람이 그 부류에 든다. -/
  inExcludedGroup : Option Bool
  -- 복무이탈
  /-- 이탈한 구간들: (시작일, 끝일, 이탈 일수). 휴일을 빼고 센 일수라 끝일에서 시작일을 뺀 값과 다를 수 있다. -/
  absences : Option (List (Date × Date × Nat))
  /-- 마지막 이탈일. -/
  lastAbsentOn : Option Date
  /-- 공소가 제기된 날. -/
  indictedOn : Option Date
  /-- 공소시효의 정지 사유(국외 도피, 공범의 기소 등)가 있었는지. -/
  tolled : Option Bool
  /-- 같은 종류의 이탈에 관한 앞선 유죄판결의 선고일(사실심). -/
  priorRuledOn : Option Date
  /-- 그 판결의 확정일. 판결문이 말하지 않으면 `none`이고, 확정판결이 없다는 뜻이 아니다. -/
  priorFinalOn : Option Date
  /-- 같은 종류의 이탈에 관한 앞선 확정판결이 있는지. 없다고 법원이 인정했을 때만 `some false`다. -/
  priorFinalExists : Option Bool
  /-- 다툰 날에, 소속기관장의 명령으로 실시된 교육에 참석했거나 근무시간의 일부라도 근무했다. -/
  servedPartOfDay : Option Bool
  /-- 방위소집된 사람의 이탈이 시작된 날. 그 뒤 복귀하지 않은 하나의 이탈일 때만 적는다. -/
  guardAbsentFrom : Option Date
  /-- 방위소집된 사람이 근무명령에 응하지 않았다고 법원이 인정한 날 전부. 인정된 위반이 그것뿐이라고 법원이 말했을 때만 적는다.
  마지막 날에 이탈이 끝났다는 뜻도, 그 뒤 복귀했다는 뜻도 아니다. -/
  guardRefusedOn : Option (List Date)
  -- 편입취소
  basis : Option Basis
  /-- 편입취소처분인지(그 뒤의 입영·소집처분이면 `some false`). -/
  isCancellation : Option Bool
  /-- 처분한 날. -/
  disposedOn : Option Date
  /-- 사전통지·의견제출을 생략할 수 있는 예외 사유가 있는지(행정절차법 제21조 제4항, 제22조 제4항). -/
  hearingException : Option Bool
  /-- 의무종사기간을 마쳤다는 복무만료처분을 한 날. -/
  completedOn : Option Date := none
  /-- 편입취소와 함께 그 복무만료처분도 취소했다. -/
  completionCancelled : Option Bool := none
  /-- 처분의 사전통지와 의견제출 기회를 주었는지. -/
  priorHearing : Option Bool
  /-- 처분이 문제 삼은 미종사가 오로지 단체협약에 따라 노동조합 전임자로 근무한 것인지. -/
  unionOfficer : Option Bool
  /-- 처분이 문제 삼은 기간 내내 해당 분야에 실제로 종사했는지. -/
  workedInField : Option Bool
  /-- 종사하지 않은 것이 지정업체의 장의 지시에 따른 부득이한 일인지(제41조 제1항 단서). -/
  orderedByCompany : Option Bool
  /-- 처분이 퇴직으로 본 그 해고가 무효라는 판결이 확정되었다. -/
  dismissalVoided : Option Bool
  /-- 국외여행 허가기간의 끝. -/
  permitUntil : Option Date
  /-- 귀국일. -/
  returnedOn : Option Date
  /-- 국내에서 영주할 목적으로 귀국했다. -/
  returnedForGood : Option Bool
  /-- 국외 영주권을 얻은 날. -/
  residencyOn : Option Date
  /-- 영주권을 얻은 나라에서 1년 이상 거주했다. -/
  livedYear : Option Bool
  /-- 귀국보증인에 대한 과태료납부통지서가 발부된 날. -/
  bondFineOn : Option Date
  /-- 귀국할 때 이미 특례보충역의 의무종사를 시작한 상태였는지. 시작하지 않았다고 인정됐을 때만 `some false`다. -/
  dutyBegunAtReturn : Option Bool
  /-- 옛 병역법(1989. 12. 30. 개정 전)에 따라 국비유학생으로 특례보충역에 편입되었다. -/
  stateScholar : Option Bool
  /-- 종사할 전문분야를 지정받은 날. -/
  fieldAssignedOn : Option Date
  -- 면제 연령
  birthOn : Option Date
  /-- 면제 연령을 따지는 날(처분일·의무이행일). -/
  asOf : Option Date
  extKind : Option Extension
  /-- 단서의 사유가 생긴 해(병적 제적, 편입취소, 연기). -/
  extensionYear : Option Nat
  -- 모르는 값
  undeterminedReceipt : Prop
  undeterminedMissed : Prop
  undeterminedCause : Prop
  undeterminedAbsence : Prop
  undeterminedCancel : Prop
  undeterminedAge : Prop

/-! ## 기간 계산 -/

/-- `YYYYMMDD` 날짜의 일련번호(그레고리력). -/
def dayNum (d : Date) : Nat :=
  let y := d / 10000
  let m := d / 100 % 100
  let a := (14 - m) / 12
  let y' := y + 4800 - a
  let m' := m + 12 * a - 3
  d % 100 + (153 * m' + 2) / 5 + 365 * y' + y' / 4 - y' / 100 + y' / 400

/-- 요일: 0 월요일 … 5 토요일, 6 일요일(`dayNum`은 율리우스 적일보다 32045 크다). -/
def weekday (n : Nat) : Nat := (n - 32045) % 7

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
    | .exam => none
  | _, _ => none

/-- 유예 기간의 말일(일련번호). 병역법에 기간 계산의 규정이 없으므로 민법 제155조에 따라 민법 제157조(초일 불산입)와
제161조(말일이 토요일·공휴일이면 그다음 날)를 쓴다. 2012도13215가 같은 조문을 들어 같은 말을 했다.
토요일은 2008. 3. 22. 시행 법률 제8720호(부칙 제1조 단서)부터 휴일로 센다. 그 밖의 공휴일은 넣지 않으므로 실제 말일보다 이를 수 있다. -/
def lastDay (w : World) : Option Nat :=
  match w.enlistOn, graceDays w with
  | some e, some g =>
    let n := dayNum e + g
    some (if weekday n = 6 then n + 1
      else if weekday n = 5 ∧ dayNum 20080322 ≤ n then n + 2 else n)
  | _, _ => none

/-- 정해진 기간이 지나도록 입영하지 않거나 소집에 응하지 않았다. 말일이 지나야 하므로 그날 입영하면 해당하지 않는다.
소집 자체에 응했으면 그 뒤 복무를 이탈했어도 해당하지 않는다: 벌칙이 드는 행위가 "소집에 응하지 아니한 때"다
(옛 제104조 제1항, 지금의 제88조 제1항. 72도1965가 그렇게 적용했다). -/
def Missed (w : World) : Prop :=
  if w.responded = some true then False else
  match w.missedPeriod with
  | some b => b = true
  | none =>
    match lastDay w with
    | none => w.undeterminedMissed
    | some l =>
      match w.enteredOn, w.missedThrough with
      | some e, _ =>
        if dayNum e ≤ l then False
        else if w.lastDayHoliday = some false then True else w.undeterminedMissed
      | none, some m =>
        if l ≤ dayNum m ∧ w.lastDayHoliday = some false then True else w.undeterminedMissed
      | none, none => w.undeterminedMissed

/-! ## 통지서의 수령: 제6조, 제88조 제1항, 제85조 -/

/-- 통지서를 받은 사람이다.
* 본인이 받았거나, 대신 받은 사람이 본인에게 전했다.
* 2025. 7. 8. 시행 법률 제20643호 제6조 제8항부터는 세대주등에게 송달된 때 본인에게 송달된 것으로 본다.
  그 전에 전하지 않은 경우의 효과는 정하지 않는다.
* [법리 actual_receipt] 송달은 본인의 현실적인 수령을 전제로 하므로, 수령을 거절했을 뿐이면 받은 사람이 아니다(2009도3387).
  수령 거부는 따로 벌한다(제85조). -/
def Received (w : World) : Prop :=
  match w.receiver with
  | some .self => True
  | some .refused => False
  | some .proxy =>
    if w.passedOn = some true then True
    else match w.noticeOn with
      | some n => if 20250708 ≤ n then True else w.undeterminedReceipt
      | none => w.undeterminedReceipt
  | some .special => w.undeterminedReceipt
  | none => w.undeterminedReceipt

/-- 병역의무자가 통지서의 수령을 거부했다(제85조의 행위). 정당한 사유가 없다는 것은 말하지 않는다. -/
def RefusedReceipt (w : World) : Prop := w.receiver = some .refused

/-! ## 의무를 지울 처분이 없거나 무효인 경우 -/

/-- 입영명령·소집명령이 효력이 없거나 처음부터 입영의무가 없다.
* [법리 cancelled] 입영일 전에 전제인 편입처분이 취소되면 입영명령이 없는 것이 된다(71도1521).
* [법리 volunteer] 지원자가 병적에 편입되기 전에 받은 선발시험 응시 통지에 응하지 않은 것은 입영 기피가 아니다(71도2379).
  옛 제104조 제3항이 지원자 가운데 "병적에 편입되어 복무할 자"만 든 것을 근거로 하므로, 벌칙이 "지원에 의한 현역채용통지서를 받은 자"로
  바뀐 1984. 3. 1.(법률 제3696호 제77조 제1항) 전의 통지로 제한한다.
* 3년 이상의 징역을 받은 사람은 현역병 징집에서 제외된다(1971. 1. 1. 시행 법률 제2259호 제33조. 75도3434의 인용으로만 확인).
  같은 조 단서에 따라 그 형이 감면되어 3년 미만이 되면 제외되지 않는다. 감면되지 않았다고 인정되어야 서고, 모르면 서지 않는다.
  [법리] 가석방된 사람도 그 처분이 실효·취소되지 않고 남은 형기가 지나면 형의 집행을 마친 것으로 보아
  제외된다(75도3434, 형법 제76조 제1항). 남은 형기가 통지 전에 지났어야 하고(한 달을 31일로 넉넉히 셈),
  그 법이 시행된 때의 통지로 제한한다. -/
def VoidOrder (w : World) : Prop :=
  (∃ c e, w.orderCancelledOn = some c ∧ w.enlistOn = some e ∧ c < e) ∨
  (w.volunteerNotEnrolled = some true ∧ w.examCallOnly = some true ∧ ∃ e, w.enlistOn = some e ∧ e < 19840301) ∨
  (w.service = some .active ∧ ∃ m p k n, w.sentenceMonths = some m ∧ 36 ≤ m ∧
    w.commutedBelow3 = some false ∧ w.paroleCompleted = some true ∧
    w.paroledOn = some p ∧ w.monthsLeft = some k ∧ w.noticeOn = some n ∧
    dayNum p + 31 * k < dayNum n ∧ 19710101 ≤ n ∧ n < 19840101)

/-! ## 정당한 사유: 제88조 제1항, 옛 제104조 제1항 -/

/-- 응할 수 없는 질병을 기일까지 신고했고, 연기신청이 거절되었다는 통지를 받지 않았다고 인정되었다.
통지를 받았는지 판결문이 말하지 않으면 서지 않는다(`JustCause`는 정해지지 않는다).
* [법리] 안정이 필요한 상태면 연기 결정을 받지 않았어도 정당한 사유가 된다(67도677).
* [법리] 1971. 1. 1. 전의 법에서는 당시 시행령 제225조의 사유로 응할 수 없다는 진단서를 붙인 신고도 같다(70도128). -/
def IllnessCause (w : World) : Prop :=
  (w.illness = some .needsRest ∨
    (w.illness = some .certified ∧ ∃ n, w.noticeOn = some n ∧ n < 19710101)) ∧
  w.illnessReported = some true ∧ w.postponeDenied = some false

/-- 입영하러 갔거나 유예 기간 안에 입영 의사를 밝혔는데, 담당자가 입영할 수 없다고 해 입영하지 못했다.
* [법리 blocked_arrived] 권한 없는 사람이라도 외관상 입영 실무를 맡은 사람의 지시에 따라 돌아갔으면 정당한 사유가 있다(69도998).
* [법리 blocked] 유예 기간 안에 의사를 밝히면 당국은 지연입영을 시킬 의무가 있다(2012도13215).
* [법리 willing] 이때 입영할 의사가 있었는지를 가려야 한다(2012도13318). 의사를 모르면 서지 않는다. -/
def BlockedCause (w : World) : Prop :=
  w.blocked = some true ∧
  (w.arrived = some true ∨
    (w.willing = some true ∧
      ∃ o e l, w.offeredOn = some o ∧ w.enlistOn = some e ∧ lastDay w = some l ∧ e ≤ o ∧ dayNum o ≤ l))

/-- 통지가 늦어 연기신청을 준비할 수 없었고, 담당자가 지연입영 마지막 날을 실제보다 이르게 알렸다.
[법리 misled] 두 사정이 함께 있으면 정당한 사유가 있다(2016도21545). 안내 때문에 포기했다는 인과는 사실에서 끌어내지 않으므로,
법원의 그 판단이 없으면 서지 않는다. -/
def MisledCause (w : World) : Prop :=
  w.postponeImpossible = some true ∧ w.gaveUpByTold = some true ∧
  ∃ t l, w.toldLastDay = some t ∧ lastDay w = some l ∧ dayNum t < l

/-- 방침상 신청하면 반드시 연기되는 사람이 서류를 갖춰 신청했는데 담당자의 착오로 연기되지 않았다.
[법리 clerical] 이때 연기되지 않아 입영하지 않은 것은 정당한 사유로 인한 것이다(72도1964). -/
def ClericalCause (w : World) : Prop :=
  w.postponeFiled = some true ∧ w.postponeAutomatic = some true ∧ w.clericalError = some true

/-- 그때의 소집 방침상 소집 대상에서 제외된 사람이다.
[법리 policy] 법령에 근거가 없는 내부 방침이라도 정당한 사유가 된다(77도3846). 방침이 바뀌었으면 바뀐 방침을 따르므로
입영명령 당시의 방침을 본다(82도408). 82도408은 그 방침에 "근거하여" 응하지 않은 경우라고 말한다. 이 규칙은 그것을 따로 묻지 않는다. -/
def PolicyCause (w : World) : Prop := w.policyExcludes = some true ∧ w.inExcludedGroup = some true

/-- 인정된 사실에서 규칙으로 서는 정당한 사유. -/
def CauseGround (w : World) : Prop :=
  IllnessCause w ∨ BlockedCause w ∨ MisledCause w ∨ ClericalCause w ∨ PolicyCause w

/-- 정당한 사유가 있다. 규칙에 없는 사정(진정한 양심, 책임으로 돌릴 수 없는 정신질환 등)은 `undeterminedCause`에 남는다. -/
def JustCause (w : World) : Prop := CauseGround w ∨ w.undeterminedCause

/-- 피고인이 내세운 그 이유는 정당한 사유가 아니다. 다른 정당한 사유가 없다는 뜻은 아니다.
* [법리 social_conscience] 집총이나 군사훈련을 수반하지 않는 사회복무요원의 복무 거부는 2016도10912 뒤에도 아니다(2020도15554).
  "특별한 사정이 없는 한"이라는 예외 가운데 판결이 살핀 것은 조건으로 넣었다: 집총·군사훈련을 강요받거나 예정되어 있었는지
  (`militaryTraining`), 병무청장이 복무를 직접적·구체적으로 지휘·감독했는지(`directCommand`). 둘 다 없다고 인정되어야 선다.
* 양심에 따른 현역입영 거부는 정하지 않는다. 2004도2965의 견해(정당한 사유가 아니다)는 2018. 11. 1. 2016도10912가 바꾸었으므로 규칙에서 뺐다.
* [법리 litigation] 처분이나 해고를 다투는 소송을 냈어도 효력정지를 받지 못했으면 아니다(89도2399. 98도3138이 따랐다).
  두 판결 모두 처분이 당연무효는 아니라고 덧붙였다. 처분이 무효라는 사정은 소송을 냈다는 것과 다른 이유이고 `VoidOrder`가 다룬다.
* [법리 inquiry] 면제 여부를 문의해 알아보겠다는 답을 들은 것만으로는 아니다(91도2344).
* [법리 day_pain] 당일의 복통을 집에서 치료하고 신고도 연기원도 내지 않았으면 아니다(71도1242). -/
def NotCause (w : World) : Prop :=
  (w.reason = some .conscience ∧ w.service = some .social ∧ w.militaryTraining = some false ∧
    w.directCommand = some false) ∨
  (w.reason = some .litigation ∧ w.stayGranted = some false) ∨
  w.reason = some .inquiry ∨
  (w.illness = some .dayPain ∧ w.illnessReported = some false)

/-- 연기된다고 잘못 믿은 데 정당한 이유가 있다(형법 제16조).
[법리] 법정 연기 사유가 있는 사람이 연기원을 냈고 담당 직원에게서 당연히 연기된다는 말을 들었으면 벌할 수 없다(77도1680).
연기신청이 거절되었다는 통지를 받지 않았다고 인정되어야 하고, 판결문이 말하지 않으면 서지 않는다. -/
def ExcusedMistake (w : World) : Prop :=
  w.postponeGround = some true ∧ w.postponeFiled = some true ∧ w.toldPostponed = some true ∧
  w.postponeDenied = some false

/-- 입영의 기피(제88조 제1항 본문, 1994년 전의 제84조·제77조·제104조 제1항). 고의는 따로 두지 않았다. -/
def Evasion (w : World) : Prop :=
  ¬ VoidOrder w ∧ Received w ∧ Missed w ∧ ¬ JustCause w ∧ ¬ ExcusedMistake w

/-! ## 복무이탈: 제89조의2 제1호(통산·통틀어 8일 이상) -/

/-- 구간들의 이탈 일수 합계. -/
def totalDays (l : List (Date × Date × Nat)) : Nat := l.foldl (fun n p => n + p.2.2) 0

/-- 통산 8일 이상 이탈했다.
[법리 one_crime] 계속되었든 띄엄띄엄이든 전체가 하나의 죄다(2005도7032). [법리 split_final] 중간에 같은 종류의 확정판결이 있으면
그 전후로 나뉜다(2010도9317. 포괄일죄 일반에 관해 2017도3373, 2008도1857). 빼는 것은 앞선 판결의 사실심 선고일까지 끝난 구간뿐이다. 선고와 확정 사이의 이탈이나 확정일에 걸친 이탈이 있으면 정하지 않는다.
앞선 확정판결이 있는지를 판결문이 말하지 않으면 8일 이상이라도 정하지 않는다. 합계가 8일이 안 되면 확정판결이 있든 없든 8일이 아니다. -/
def EightDays (w : World) : Prop :=
  match w.absences with
  | none => w.undeterminedAbsence
  | some l =>
    match w.priorFinalOn with
    | none =>
      if totalDays l < 8 then False
      else if w.priorFinalExists = some false then True
      else w.undeterminedAbsence
    | some f =>
      if l.all (fun p => decide (f < p.1) ||
          (match w.priorRuledOn with | some r => decide (p.2.1 ≤ r) && decide (r ≤ f) | none => false)) then
        8 ≤ totalDays (l.filter (fun p => f < p.1))
      else w.undeterminedAbsence

/-- 앞선 확정판결의 효력이 미쳐 면소할 이탈이다: 모든 구간이 그 판결의 사실심 선고일까지 끝났다.
앞선 판결이 같은 종류의 이탈에 관한 유죄판결이라는 것은 `priorRuledOn`·`priorFinalOn`의 뜻에 들어 있다.
[법리 one_crime] 앞뒤의 이탈은 하나의 죄이고(2005도7032), [법리 covered_final] 그 일부에 확정판결이 있으면 사실심 판결 선고 전의
나머지에도 효력이 미쳐 면소한다(2011도9549, 2006도1252. 형사소송법 제326조 제1호). 2010도9317은 확정일을 기준으로 말하지만
기판력의 시적 범위에 맞춰 더 좁은 선고일로 잡았다. -/
def CoveredByFinal (w : World) : Prop :=
  ∃ l r f, w.absences = some l ∧ l ≠ [] ∧ w.priorRuledOn = some r ∧ w.priorFinalOn = some f ∧ r ≤ f ∧
    ∀ p ∈ l, p.2.1 ≤ r

/-- 공소시효가 완성되었다. 법정형이 3년 이하의 징역이므로 3년이고, 2007. 12. 21. 시행 법률 제8730호 뒤의 죄는 5년이다.
[법리] 마지막 이탈이 끝난 때부터 센다(2005도7032). 초일을 넣어 센다(형사소송법 제66조).
기간이 지났어도 정지 사유(제253조)가 없다고 인정되지 않으면 완성을 정하지 않는다. -/
def TimeBarred (w : World) : Prop :=
  match w.lastAbsentOn, w.indictedOn with
  | some a, some i =>
    if (if a < 20071221 then a + 30000 else a + 50000) ≤ i then
      (if w.tolled = some false then True else w.undeterminedAbsence)
    else False
  | _, _ => w.undeterminedAbsence

/-- 사회복무요원 등의 복무이탈. -/
def Absence (w : World) : Prop := EightDays w ∧ ¬ JustCause w ∧ ¬ TimeBarred w

/-- 다툰 날의 복무를 이탈했다.
[법리 day_unit] 근무시간의 일부라도 근무했거나 소속기관장이 실시한 교육에 참석했으면 그날은 이탈일이 아니다(99도3523). -/
def DayAbsent (w : World) : Prop :=
  match w.servedPartOfDay with
  | some true => False
  | _ => w.undeterminedAbsence

/-- 법원이 인정한 불응일이 모두 1971. 1. 1. 전이거나, 하나의 이탈이 그 전에 3일이 차서 완성되었다. -/
def GuardDone (w : World) : Prop :=
  (∃ l, w.guardRefusedOn = some l ∧ l ≠ [] ∧ ∀ d ∈ l, d < 19710101) ∨
  (∃ f, w.guardAbsentFrom = some f ∧ dayNum f + 2 < dayNum 19710101)

/-- 방위소집된 사람의 복무이탈(1971. 1. 1. 시행 법률 제2259호 제85조: 3일 이상). [법리 guard_no_penalty] 그 전에는 처벌 조문이
없었고(72도1965, 72도42. 법률 제2226호의 벌칙에도 없다) 행위 때의 법률로 벌한다(형법 제1조 제1항).
[법리 guard_complete] 3일이 되는 때 완성되므로, 시행 전에 완성된 이탈이 계속되어도 새 이탈이 아니다(72도42. 73도331이 따랐다).
인정된 행위가 모두 시행 전이거나 시행 전에 완성된 경우만 정하고 나머지는 정하지 않는다. -/
def GuardAbsence (w : World) : Prop := ¬ GuardDone w ∧ w.undeterminedAbsence

/-! ## 산업기능요원·전문연구요원·특례보충역의 편입취소: 제40조·제41조 -/

/-- 귀국일 `r`까지 의무종사를 시작하지 않았다. 모르면 서지 않는다.
[법리] 옛 병역법에 따라 국비유학생으로 편입된 사람의 의무종사기간은 지정받은 전문분야에 종사하는 날부터 세므로,
귀국한 뒤에야 전문분야를 지정받았으면 귀국 때까지는 의무종사기간 중이 아니다(95누16066). -/
def DutyNotBegun (w : World) (r : Date) : Prop :=
  w.dutyBegunAtReturn = some false ∨ (w.stateScholar = some true ∧ ∃ a, w.fieldAssignedOn = some a ∧ r < a)

/-- 영주권을 얻은 사람이 귀국할 때까지 국외여행허가를 받은 것으로 보는 경우다.
옛 병역법 시행령 제113조 제1항(1990. 4. 1.~1994. 10. 5.로 제한): 과태료납부통지서 발부 전에 영주권을 얻고 1년 이상 살다가 영주할 목적으로 귀국.
[법리 deemed_permit] 이 간주 규정은 의무종사기간 중에 있는 특례보충역에게는 준용되지 않는다(옛 특례규제법 시행령 제41조). 그래서 귀국할 때까지
의무종사를 시작하지 않았어야 한다(95누16066). -/
def DeemedPermit (w : World) : Prop :=
  ∃ p b r, w.residencyOn = some p ∧ w.bondFineOn = some b ∧ w.returnedOn = some r ∧
    19900401 ≤ p ∧ p < b ∧ w.livedYear = some true ∧ r < 19941006 ∧ w.returnedForGood = some true ∧
    DutyNotBegun w r

/-- 해고·퇴직이라는 사유가 있다.
[법리 void_dismissal] 처분이 사유로 본 그 해고가 민사소송에서 무효로 확정되면 "퇴직하거나 해당 전문분야에 종사하지 아니한 자"가 아니다
(90누1342 s20, 구 병역법 제46조 제2항 제1호). 해고가 무효로 확정되지 않았으면 정하지 않는다(90누1335는 처분 뒤에 복직시킨 것만으로는
처분이 무효가 아니라고 했다). -/
def RetiredGround (w : World) : Prop :=
  if w.dismissalVoided = some true then False else w.undeterminedCancel

/-- 귀국 지연이라는 사유가 있다. 허가를 받은 것으로 보면 지연이 아니다. -/
def LateReturnGround (w : World) : Prop := ¬ DeemedPermit w ∧ w.undeterminedCancel

/-- 노동조합 전임이라 미종사로 보지 않는 경우다.
[법리 union] 단체협약에 따른 노동조합 전임은 미종사가 아니다(92누18306). 병역의무의특례규제에관한법률 제15조의 해석이므로, 그 법이
시행된 때(1990. 4. 1.~1993. 12. 31.)의 처분에만 적용한다. 지금의 병역법 제41조에도 같은지는 정하지 않는다. -/
def UnionExempt (w : World) : Prop :=
  w.unionOfficer = some true ∧ ∃ d, w.disposedOn = some d ∧ 19900401 ≤ d ∧ d < 19940101

/-- 해당 분야에 종사하지 않았다는 사유가 있다. 지정업체의 장의 지시로 부득이했던 것이 아니고(제41조 제1항 단서),
노동조합 전임도 아니었다고 인정되어야 확정한다. -/
def OutOfFieldGround (w : World) : Prop :=
  w.workedInField ≠ some true ∧ ¬ UnionExempt w ∧
  (if w.workedInField = some false ∧ w.orderedByCompany = some false ∧ w.unionOfficer = some false then True
    else w.undeterminedCancel)

/-- 처분이 든 사유가 있다. 처분이 들지 않은 사유는 보지 않는다.
부정한 방법(제41조 제1항 제1호)인지는 평가라 정하지 않는다. -/
def BasisMet (w : World) : Prop :=
  match w.basis with
  | some .outOfField => OutOfFieldGround w
  | some .retired => RetiredGround w
  | some .dismissedOldItem1 => RetiredGround w
  | some .lateReturn => LateReturnGround w
  | some .fraud => w.undeterminedCancel
  | none => w.undeterminedCancel

/-- 필요한 사전통지·의견제출 절차를 빠뜨렸다(행정절차법 제21조·제22조, 1998. 1. 1. 시행).
[법리] 산업기능요원 편입취소는 행정절차법이 빼 둔 "소집에 관한 사항"이 아니다(2002두554). 입영·소집처분에는 적용하지 않는다. -/
def HearingMissing (w : World) : Prop :=
  w.isCancellation = some true ∧ w.priorHearing = some false ∧ w.hearingException = some false ∧
  ∃ d, w.disposedOn = some d ∧ 19980101 ≤ d

/-- 편입취소처분(또는 그 사유로 한 입영·소집처분)이 적법하다.
사유가 있어도 재량·신뢰보호 등은 따로 보아야 하므로 적법은 이 규칙에서 증명되지 않는다. -/
def CancelLawful (w : World) : Prop :=
  BasisMet w ∧ ¬ HearingMissing w ∧ w.undeterminedCancel

/-- 해당 분야에 종사하지 않았다는 사유로 복무만료처분과 편입처분을 함께 취소한 것이, 복무만료처분 뒤라는 것만으로 막히지 않는다.
제41조 제1항은 미종사자의 편입을 취소하여야 한다고 하면서 취소할 수 있는 끝을 정하지 않았고, 편입이 취소된 사람의 의무는
36세부터 면제된다(제71조 제1항 단서, 1994. 1. 1. 시행 법률부터). "○세부터"는 그 연령이 되는 해의 1월 1일부터다(제2조 제2항).
[법리] 의무종사기간이 지났는지를 묻지 않고 36세가 되기 전까지 복무만료처분과 편입처분을 취소할 수 있다(2008두5414 s14;
cancel_after_completion). 처분청은 별도의 법적 근거가 없어도 사정변경·중대한 공익상 필요로 처분을 취소할 수 있다(94누7713).
실제로 종사하지 않았는지, 업체의 장의 지시로 부득이했는지는 `OutOfFieldGround`가, 신뢰보호는 이 규칙이 다루지 않는다. -/
def CancelAfterCompletion (w : World) : Prop :=
  w.basis = some .outOfField ∧ w.isCancellation = some true ∧ w.completionCancelled = some true ∧
  ∃ c d b, w.completedOn = some c ∧ w.disposedOn = some d ∧ w.birthOn = some b ∧
    c ≤ d ∧ 19940101 ≤ d ∧ d.year < b.year + 36

/-! ## 면제 연령: 제71조 -/

/-- 면제 연령 (원칙, 단서). 1979. 12. 31. 이전 출생은 31세·36세(법률 제9946호 부칙 제6조), 그 뒤는 36세·38세. -/
def exemptAges (birthYear : Nat) : Nat × Nat :=
  if birthYear ≤ 1979 then (31, 36) else (36, 38)

/-- 제71조 제1항 단서가 적용되는지. 정할 수 없으면 `none`.
* 병적 제적: [법리 law_at_removal] 제적된 때의 법에 따른다. 1994. 1. 1. 전에 병적에 편입되었어도 그 뒤 제적되었으면 단서가 적용된다(2001두5125).
* 국외 체재로 연기된 사람: 1969. 1. 1. 이후 출생자만(법률 제5757호 부칙 제2조 제2항).
  [법리 postponed_history] 31세가 되기 전에 연기된 일이 있으면 된다(2002두1786).
* 편입취소: 1994. 1. 1. 이후의 취소.
원칙 연령에 이르러 이미 면제된 뒤에 생긴 사유는 정하지 않는다. 신뢰보호로 새 법의 적용을 막는 예외(2001두5125)는 옮기지 않았다. -/
def extended (w : World) : Option Bool :=
  match w.extKind, w.birthOn with
  | some .noneOf, _ => some false
  | some .industryCancelled, some b | some .cadetRemoved, some b =>
    match w.extensionYear with
    | some d => if 1994 ≤ d ∧ d < b.year + (exemptAges b.year).1 then some true else none
    | none => none
  | some .abroadPostponed, some b =>
    match w.extensionYear with
    | some d =>
      if 19690101 ≤ b ∧ d < b.year + 31 then some true else none
    | none => none
  | _, _ => none

/-- 이 사람의 면제 연령. -/
def exemptAge (w : World) : Option Nat :=
  match w.birthOn, extended w with
  | some b, some true => some (exemptAges b.year).2
  | some b, some false => some (exemptAges b.year).1
  | _, _ => none

/-- 그날 현역병입영·사회복무요원소집·징병검사 의무가 연령으로 면제된 상태다.
병력동원소집과 교육소집은 제71조 제1항이 들지 않으므로 정하지 않고, 의무의 종류를 판결문이 말하지 않아도 정하지 않는다. "○세부터"는 그 연령이 되는 해의 1월 1일부터다(제2조 제2항).
단서에 해당하는지 몰라도 원칙 연령 전이면 면제가 아니고 단서 연령이 되면 면제다. -/
def AgeExempt (w : World) : Prop :=
  match w.birthOn, w.asOf with
  | some b, some d =>
    if d < 19940101 ∨ w.service = none ∨ w.service = some .mobilization ∨ w.service = some .education then w.undeterminedAge
    else if d.year < b.year + (exemptAges b.year).1 then False
    else if b.year + (exemptAges b.year).2 ≤ d.year then True
    else match extended w with
      | some true => False
      | some false => True
      | none => w.undeterminedAge
  | _, _ => w.undeterminedAge

/-! ## 규칙에 관한 일반 정리 -/

theorem not_evasion_of_cause (w : World) (h : CauseGround w) : ¬ Evasion w :=
  fun e => e.2.2.2.1 (Or.inl h)

theorem not_evasion_of_void (w : World) (h : VoidOrder w) : ¬ Evasion w := fun e => e.1 h

theorem not_evasion_of_not_received (w : World) (h : ¬ Received w) : ¬ Evasion w := fun e => h e.2.1

theorem not_evasion_of_responded (w : World) (h : w.responded = some true) : ¬ Evasion w :=
  fun e => by have := e.2.2.1; simp [Missed, h] at this

theorem not_evasion_of_mistake (w : World) (h : ExcusedMistake w) : ¬ Evasion w := fun e => e.2.2.2.2 h

theorem not_lawful_of_basis (w : World) (h : ¬ BasisMet w) : ¬ CancelLawful w := fun c => h c.1

theorem not_lawful_of_hearing (w : World) (h : HearingMissing w) : ¬ CancelLawful w :=
  fun c => c.2.1 h

/-- 아무 사실도 정하지 않은 세계. 판례 파일의 모델이 여기서 필드를 바꾼다. -/
def World.base : World where
  service := none
  receiver := none
  noticeOn := none
  passedOn := none
  enlistOn := none
  orderCancelledOn := none
  volunteerNotEnrolled := none
  examCallOnly := none
  sentenceMonths := none
  commutedBelow3 := none
  paroledOn := none
  monthsLeft := none
  paroleCompleted := none
  responded := none
  enteredOn := none
  missedThrough := none
  missedPeriod := none
  lastDayHoliday := none
  reason := none
  enBanc := none
  militaryTraining := none
  directCommand := none
  stayGranted := none
  illness := none
  postponeDenied := none
  illnessReported := none
  willing := none
  offeredOn := none
  arrived := none
  blocked := none
  toldLastDay := none
  gaveUpByTold := none
  postponeImpossible := none
  postponeFiled := none
  postponeAutomatic := none
  clericalError := none
  postponeGround := none
  toldPostponed := none
  policyExcludes := none
  inExcludedGroup := none
  absences := none
  lastAbsentOn := none
  indictedOn := none
  tolled := none
  priorRuledOn := none
  priorFinalOn := none
  priorFinalExists := none
  servedPartOfDay := none
  guardAbsentFrom := none
  guardRefusedOn := none
  basis := none
  isCancellation := none
  disposedOn := none
  hearingException := none
  priorHearing := none
  unionOfficer := none
  workedInField := none
  orderedByCompany := none
  dismissalVoided := none
  permitUntil := none
  returnedOn := none
  returnedForGood := none
  residencyOn := none
  livedYear := none
  bondFineOn := none
  dutyBegunAtReturn := none
  stateScholar := none
  fieldAssignedOn := none
  birthOn := none
  asOf := none
  extKind := none
  extensionYear := none
  undeterminedReceipt := False
  undeterminedMissed := False
  undeterminedCause := False
  undeterminedAbsence := False
  undeterminedCancel := False
  undeterminedAge := False

/-! ## 시험: 날짜 경계와 반례

`open World`를 쓰지 않는 예시다. `*_free` 정리는 침묵한 사실에서 어느 쪽 결론도 나오지 않음을 보인다. -/

section Tests

/-- 요일: 2011. 8. 7.은 일요일, 2014. 1. 16.은 목요일, 2020. 2. 29.은 토요일. -/
example : weekday (dayNum 20110807) = 6 ∧ weekday (dayNum 20140116) = 3 ∧ weekday (dayNum 20200229) = 5 := by decide

/-- 통지 2005. 6. 30.은 5일, 7. 1.은 3일. -/
example : graceDays { World.base with service := some .active, noticeOn := some 20050630, enlistOn := some 20050801 } = some 5
    ∧ graceDays { World.base with service := some .active, noticeOn := some 20050701, enlistOn := some 20050801 } = some 3 := by
  decide

/-- 통지일을 모르고 입영일이 2005. 7. 1. 이후면 기간을 정하지 않는다. 1994. 1. 1. 전도 정하지 않는다. -/
example : graceDays { World.base with service := some .active, enlistOn := some 20050801 } = none
    ∧ graceDays { World.base with service := some .social, enlistOn := some 19931231 } = none := by decide

/-- 2011. 8. 4. 소집: 3일째가 일요일이라 말일은 8. 8. -/
example : lastDay { World.base with service := some .social, enlistOn := some 20110804 } = some (dayNum 20110808) := by decide

/-- 토요일: 2008. 3. 15.에는 휴일로 세지 않고, 시행일인 2008. 3. 22.에는 월요일로 넘어간다. -/
example : lastDay { World.base with service := some .social, enlistOn := some 20080312 } = some (dayNum 20080315)
    ∧ lastDay { World.base with service := some .social, enlistOn := some 20080319 } = some (dayNum 20080324) := by decide

/-- 연말과 윤년을 넘는 기간. -/
example : lastDay { World.base with service := some .social, enlistOn := some 20141230 } = some (dayNum 20150102)
    ∧ dayNum 20200301 = dayNum 20200228 + 2 := by decide

/-- 말일에 입영하면 기피가 아니고, 말일이 공휴일이 아닌데 다음 날 입영했으면 기간을 넘긴 것이다. -/
example : ¬ Missed { World.base with service := some .social, enlistOn := some 20140113, enteredOn := some 20140116 }
    ∧ Missed { World.base with service := some .social, enlistOn := some 20140113, enteredOn := some 20140117, lastDayHoliday := some false } := by
  constructor <;> simp [Missed, World.base, lastDay, graceDays, dayNum, weekday]

/-- 말일까지 이탈한 것과 하루 전까지만 인정된 것. 뒤의 것은 정해지지 않는다. -/
theorem missed_free (p : Prop) : Missed { World.base with service := some .social, enlistOn := some 20140113, missedThrough := some 20140115, lastDayHoliday := some false, undeterminedMissed := p } ↔ p := by
  simp [Missed, World.base, lastDay, graceDays, dayNum, weekday]

/-- 2025. 7. 8.부터 대리 수령만으로 송달되고, 그 전날은 정해지지 않는다. -/
theorem proxy_free (p : Prop) :
    Received { World.base with receiver := some .proxy, noticeOn := some 20250708, undeterminedReceipt := p } ∧
    (Received { World.base with receiver := some .proxy, noticeOn := some 20250707, undeterminedReceipt := p } ↔ p) := by
  simp [Received, World.base]

/-- 진정한 양심인지는 규칙이 정하지 않는다. 양심에 따른 현역입영 거부는 판결이 어느 전원합의체를 따랐든 어느 쪽으로도 갈 수 있다.
사회복무요원의 거부는 군사훈련과 병무청장의 직접 지휘가 없었다고 인정된 때에만 정당한 사유가 아니다. -/
theorem conscience_free (p : Prop) (e : Option EnBanc) :
    let w : World := { World.base with reason := some .conscience, enBanc := e, undeterminedCause := p }
    (JustCause { w with service := some .active } ↔ p) ∧
    ¬ NotCause { w with service := some .active } ∧
    ¬ NotCause { w with service := some .social, militaryTraining := some false } ∧
    NotCause { w with service := some .social, militaryTraining := some false, directCommand := some false } := by
  simp [JustCause, CauseGround, IllnessCause, BlockedCause, MisledCause, ClericalCause, PolicyCause, NotCause, World.base]

/-- 7일은 이탈죄가 아니고 8일은 요건을 채운다. 확정판결이 사이에 있으면 뒤의 것만 센다. -/
example : ¬ EightDays { World.base with absences := some [(20200106, 20200110, 5), (20200113, 20200114, 2)] }
    ∧ EightDays { World.base with absences := some [(20200106, 20200110, 5), (20200113, 20200115, 3)], priorFinalExists := some false }
    ∧ ¬ EightDays { World.base with absences := some [(20200106, 20200108, 5), (20200113, 20200115, 3)], priorRuledOn := some 20200108, priorFinalOn := some 20200110 } := by
  simp [EightDays, World.base, totalDays]

/-- 앞선 확정판결이 있는지 판결문이 말하지 않으면 8일을 채웠다고 하지 않는다(세 번째 검토의 반례: 침묵을 "없음"으로 읽던 규칙). -/
theorem prior_silent_free (p : Prop) :
    (EightDays { World.base with absences := some [(20200106, 20200110, 5), (20200113, 20200115, 3)], undeterminedAbsence := p } ↔ p) := by
  simp [EightDays, World.base, totalDays]

/-- 확정일에 걸친 긴 이탈은 정하지 않고, 앞선 판결의 효력이 미치지도 않는다(독립 검토의 반례). -/
theorem straddle_free (p : Prop) :
    (EightDays { World.base with absences := some [(20090501, 20090630, 60)], priorRuledOn := some 20090508, priorFinalOn := some 20090516, undeterminedAbsence := p } ↔ p) ∧
    ¬ CoveredByFinal { World.base with absences := some [(20090501, 20090630, 60)], priorRuledOn := some 20090508, priorFinalOn := some 20090516, undeterminedAbsence := p } := by
  simp [EightDays, CoveredByFinal, World.base]

/-- 선고 뒤 확정 전의 이탈은 죄가 안 된다고도 면소라고도 정하지 않는다(두 번째 검토의 반례). -/
theorem between_free (p : Prop) :
    (EightDays { World.base with absences := some [(20090601, 20090612, 10)], priorRuledOn := some 20090508, priorFinalOn := some 20090916, undeterminedAbsence := p } ↔ p) := by
  simp [EightDays, World.base]

/-- 병력동원소집에는 면제 연령도 3년 징역의 징집 제외도 적용하지 않는다(두 번째 검토의 반례). -/
theorem mobilization_free (p : Prop) :
    (AgeExempt { World.base with service := some .mobilization, birthOn := some 19800101, asOf := some 20190101, undeterminedAge := p } ↔ p) ∧
    ¬ VoidOrder { World.base with service := some .mobilization, sentenceMonths := some 36, commutedBelow3 := some false, paroleCompleted := some true, paroledOn := some 19700620, monthsLeft := some 3, noticeOn := some 19740530 } := by
  simp [AgeExempt, VoidOrder, World.base]

/-- 공소시효: 3년이 되는 날의 전날까지는 완성되지 않고, 지난 뒤에도 정지 사유를 모르면 정하지 않는다. -/
theorem time_free (p : Prop) :
    ¬ TimeBarred { World.base with lastAbsentOn := some 20041025, indictedOn := some 20071024 }
    ∧ TimeBarred { World.base with lastAbsentOn := some 20041025, indictedOn := some 20071025, tolled := some false }
    ∧ (TimeBarred { World.base with lastAbsentOn := some 20041025, indictedOn := some 20071025, undeterminedAbsence := p } ↔ p)
    ∧ ¬ TimeBarred { World.base with lastAbsentOn := some 20071221, indictedOn := some 20121220 } := by
  simp [TimeBarred, World.base]

/-- 통지 뒤에 형을 받은 사람, 모집병, 연기가 거절된 사람, 입영할 뜻을 모르는 사람에게는 면책 사유가 서지 않는다(독립 검토의 반례). -/
example : ¬ VoidOrder { World.base with service := some .active, sentenceMonths := some 48, commutedBelow3 := some false, paroleCompleted := some true, paroledOn := some 19780101, monthsLeft := some 3, noticeOn := some 19720501 }
    ∧ ¬ VoidOrder { World.base with volunteerNotEnrolled := some true, noticeOn := some 20200301 }
    ∧ ¬ VoidOrder { World.base with volunteerNotEnrolled := some true, examCallOnly := some true, enlistOn := some 19840301 }
    ∧ ¬ IllnessCause { World.base with illness := some .needsRest, illnessReported := some true, postponeDenied := some true }
    ∧ ¬ BlockedCause { World.base with service := some .social, enlistOn := some 20110804, offeredOn := some 20110808, blocked := some true } := by
  simp [VoidOrder, IllnessCause, BlockedCause, World.base, dayNum]

/-- 거절 통지를 받지 않았다고 인정되면 정당한 사유와 착오가 서고, 판결문이 말하지 않으면 서지 않는다(세 번째 검토의 반례). -/
example : IllnessCause { World.base with illness := some .needsRest, illnessReported := some true, postponeDenied := some false }
    ∧ ¬ IllnessCause { World.base with illness := some .needsRest, illnessReported := some true }
    ∧ ExcusedMistake { World.base with postponeGround := some true, postponeFiled := some true, toldPostponed := some true, postponeDenied := some false }
    ∧ ¬ ExcusedMistake { World.base with postponeGround := some true, postponeFiled := some true, toldPostponed := some true } := by
  simp [IllnessCause, ExcusedMistake, World.base]

/-- 늦은 통지와 잘못된 안내가 있어도, 그 때문에 포기했다는 판단이 없으면 정당한 사유가 서지 않는다. -/
example : ¬ MisledCause { World.base with service := some .social, enlistOn := some 20140113, toldLastDay := some 20140115, postponeImpossible := some true } := by
  simp [MisledCause, World.base]

/-- 형이 감면되어 3년 미만이 되었거나 감면되었는지 모르면 징집에서 제외되지 않는다(세 번째 검토의 반례). -/
example :
    let w : World := { World.base with service := some .active, sentenceMonths := some 36, paroleCompleted := some true, paroledOn := some 19700620, monthsLeft := some 3, noticeOn := some 19740530 }
    ¬ VoidOrder { w with commutedBelow3 := some true } ∧ ¬ VoidOrder w ∧ VoidOrder { w with commutedBelow3 := some false } := by
  simp [VoidOrder, World.base, dayNum]

/-- 소집처분이거나 1998년 전의 처분이거나 예외를 모르면 절차 누락만으로 위법이 되지 않는다. -/
example : ¬ HearingMissing { World.base with priorHearing := some false, isCancellation := some false, hearingException := some false, disposedOn := some 20010101 }
    ∧ ¬ HearingMissing { World.base with priorHearing := some false, isCancellation := some true, hearingException := some false, disposedOn := some 19971231 }
    ∧ ¬ HearingMissing { World.base with priorHearing := some false, isCancellation := some true, disposedOn := some 20010101 }
    ∧ HearingMissing { World.base with priorHearing := some false, isCancellation := some true, hearingException := some false, disposedOn := some 19980101 } := by
  simp [HearingMissing, World.base]

/-- 의무종사기간 중에 귀국한 특례보충역은 허가를 받은 것으로 보지 않고, 의무종사를 시작했는지 모르거나 귀국 전에 전문분야를
지정받았으면 정하지 않는다(세 번째 검토의 반례). 귀국 뒤에 지정받은 국비유학생은 허가를 받은 것으로 본다. -/
theorem duty_free (p : Prop) :
    let w : World := { World.base with residencyOn := some 19911016, bondFineOn := some 19921229, returnedOn := some 19930305, returnedForGood := some true, livedYear := some true, undeterminedCancel := p }
    (LateReturnGround { w with dutyBegunAtReturn := some true } ↔ p) ∧ (LateReturnGround w ↔ p) ∧
    (LateReturnGround { w with stateScholar := some true, fieldAssignedOn := some 19930301 } ↔ p) ∧
    ¬ LateReturnGround { w with stateScholar := some true, fieldAssignedOn := some 19930323 } ∧
    ¬ LateReturnGround { w with dutyBegunAtReturn := some false } := by
  simp [LateReturnGround, DeemedPermit, DutyNotBegun, World.base]

/-- 방위 이탈: 1970. 12. 29.에 시작하면 시행 전에 3일이 차고, 12. 30.에 시작하면 정하지 않는다. -/
theorem guard_free (p : Prop) :
    ¬ GuardAbsence { World.base with guardAbsentFrom := some 19701229, undeterminedAbsence := p } ∧
    (GuardAbsence { World.base with guardAbsentFrom := some 19701230, undeterminedAbsence := p } ↔ p) := by
  simp [GuardAbsence, GuardDone, World.base, dayNum]

/-- 인정된 불응일이 모두 시행 전이면 그 행위를 처벌할 조문이 없고, 하루라도 시행 뒤면 정하지 않는다. -/
theorem guard_days_free (p : Prop) :
    ¬ GuardAbsence { World.base with guardRefusedOn := some [19700403, 19701231], undeterminedAbsence := p } ∧
    (GuardAbsence { World.base with guardRefusedOn := some [19700403, 19710101], undeterminedAbsence := p } ↔ p) := by
  simp [GuardAbsence, GuardDone, World.base]

/-- 의무의 종류를 모르면 면제인지 아닌지 정하지 않는다(세 번째 검토의 반례: 모르는 의무를 동원소집이 아닌 것으로 보던 규칙). -/
theorem service_silent_free (p : Prop) :
    (AgeExempt { World.base with birthOn := some 19700101, asOf := some 20060101, undeterminedAge := p } ↔ p) ∧
    (AgeExempt { World.base with birthOn := some 19800101, asOf := some 20151231, undeterminedAge := p } ↔ p) := by
  simp [AgeExempt, World.base]

/-- 면제 연령: 1979년생과 1980년생이 갈리고, "세부터"는 그해 1. 1.부터다. -/
example : AgeExempt { World.base with service := some .active, birthOn := some 19791231, asOf := some 20100101, extKind := some .noneOf }
    ∧ ¬ AgeExempt { World.base with service := some .active, birthOn := some 19791231, asOf := some 20091231, extKind := some .noneOf }
    ∧ ¬ AgeExempt { World.base with service := some .social, birthOn := some 19800101, asOf := some 20151231, extKind := some .noneOf }
    ∧ AgeExempt { World.base with service := some .social, birthOn := some 19800101, asOf := some 20160101, extKind := some .noneOf } := by
  simp [AgeExempt, World.base, extended, exemptAges, Date.year]

/-- 단서에 해당하는지 모르면 31세와 36세 사이에서는 정하지 않고, 36세부터는 면제다. -/
theorem age_free (p : Prop) :
    (AgeExempt { World.base with service := some .active, birthOn := some 19700101, asOf := some 20030101, undeterminedAge := p } ↔ p) ∧
    AgeExempt { World.base with service := some .active, birthOn := some 19700101, asOf := some 20060101, undeterminedAge := p } := by
  simp [AgeExempt, World.base, extended, exemptAges, Date.year]

/-- 1968년생에게는 국외 연기를 이유로 단서를 적용하지 않는다(정하지 않음). 제적은 1994. 1. 1.부터다. -/
example : extended { World.base with birthOn := some 19681231, extKind := some .abroadPostponed, extensionYear := some 1990 } = none
    ∧ extended { World.base with birthOn := some 19690101, extKind := some .abroadPostponed, extensionYear := some 1990 } = some true
    ∧ extended { World.base with birthOn := some 19670101, extKind := some .cadetRemoved, extensionYear := some 1993 } = none := by
  decide

/-- 아무 사실도 없으면 기피·이탈·취소 적법 여부가 어느 쪽으로도 정해지지 않는다. -/
theorem silent_evasion_free (p : Prop) :
    (Evasion { World.base with undeterminedReceipt := p, undeterminedMissed := p } ↔ p) ∧
    (CancelLawful { World.base with undeterminedCancel := p } ↔ p) ∧
    (EightDays { World.base with undeterminedAbsence := p } ↔ p) := by
  simp [Evasion, VoidOrder, Received, Missed, lastDay, graceDays, JustCause, CauseGround, IllnessCause, BlockedCause,
    MisledCause, ClericalCause, PolicyCause, ExcusedMistake, CancelLawful, BasisMet, HearingMissing, EightDays, World.base]

/-- 미종사 사유: 장의 지시였는지, 노동조합 전임이었는지 모르면 정하지 않는다. -/
theorem outOfField_free (p : Prop) :
    (BasisMet { World.base with basis := some .outOfField, workedInField := some false, undeterminedCancel := p } ↔ p) ∧
    (BasisMet { World.base with basis := some .outOfField, workedInField := some false, orderedByCompany := some false, undeterminedCancel := p } ↔ p) ∧
    BasisMet { World.base with basis := some .outOfField, workedInField := some false, orderedByCompany := some false, unionOfficer := some false } := by
  simp [BasisMet, OutOfFieldGround, UnionExempt, World.base]

/-- 해고가 무효로 확정되었는지 모르거나 무효가 아니면 그 해고를 사유로 한 처분의 당부를 정하지 않는다. -/
theorem dismissed_free (p : Prop) :
    let w : World := { World.base with basis := some .dismissedOldItem1, undeterminedCancel := p }
    (BasisMet w ↔ p) ∧ (BasisMet { w with dismissalVoided := some false } ↔ p) ∧ ¬ BasisMet { w with dismissalVoided := some true } := by
  simp [BasisMet, RetiredGround, World.base]

/-- 노동조합 전임 법리는 특례규제법이 시행된 때의 처분에만 선다. 1994. 1. 1.부터의 처분과 처분일을 모르는 경우는 정하지 않는다
(세 번째 검토의 반례). -/
theorem union_period_free (p : Prop) :
    let w : World := { World.base with basis := some .outOfField, unionOfficer := some true, undeterminedCancel := p }
    ¬ BasisMet { w with disposedOn := some 19931231 } ∧ ¬ BasisMet { w with disposedOn := some 19900401 } ∧
    (BasisMet { w with disposedOn := some 19940101 } ↔ p) ∧ (BasisMet { w with disposedOn := some 19900331 } ↔ p) ∧
    (BasisMet w ↔ p) := by
  simp [BasisMet, OutOfFieldGround, UnionExempt, World.base]

/-- 36세가 되는 해부터, 다른 사유의 취소, 복무만료처분이 없었거나 모르는 때에는 서지 않는다. -/
example :
    let w : World := { World.base with basis := some .outOfField, isCancellation := some true, completedOn := some 20051101, completionCancelled := some true, birthOn := some 19771231 }
    CancelAfterCompletion { w with disposedOn := some 20121231 } ∧ ¬ CancelAfterCompletion { w with disposedOn := some 20130101 } ∧
    ¬ CancelAfterCompletion { w with disposedOn := some 20070713, basis := some .retired } ∧
    ¬ CancelAfterCompletion { w with disposedOn := some 20070713, completedOn := none } := by
  simp [CancelAfterCompletion, World.base, Date.year]

end Tests

end VJK.Admin.MilitaryService

import VerifiedJudgeKr.Basic

/-!
# 고용보험 급여와 부정수급 제재: 고용보험법 제35조·제40조·제58조·제61조·제62조·제70조·제73조·제107조 (명제 규칙)

조문 원문은 싣지 않는다. 참조와 버전 확인 방법은 `docs/empins70/rules.json`과 `docs/empins70/rules_notes.md`에 있다.
법령은 legalize-kr의 현행본(법률 제21699호)과 그 부칙으로 읽었다. 옛 조문은 부칙과 판결의 인용으로만 확인했다.

세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것. 모르는 값은 `none`이다.
2. **평가적 원시 술어**(`World`의 `Prop` 필드): 원자 사실로 풀지 못한 판단. 판례 파일에서는 `Assessments`에만 쓴다.
3. **법령 규칙**(이 파일의 `def`). 판례 법리에서 온 것은 `[법리]`로 표시하고 출처를 `rules.json`의 `doctrines`에 적는다.

사실이 `none`이면 요건 충족도 불충족도 나오지 않게, 불충족은 부정(`¬`)이 아니라 따로 정의한 술어로 적는다
(`NoFraud`, `NoGround`, `FiledInTime` 등). 판결이 말하지 않은 사실에서 부정 결론이 나오지 않게 하려는 것이다.
이것은 값 필드에만 통한다. 평가적 원시 술어(`Prop`)는 `World.base`에서 `False`이므로, `¬ 평가술어`에 기댄 증명은 판례 파일에서
반드시 `Assessments`의 부정 가정과 그 판단을 말한 문장이 있어야 한다.

## 옮기지 않은 것

* 반환받을 권리의 소멸시효 3년(제107조 제1항). 오래된 급여의 반환에도 `Ground`가 서므로, `Ground`는 시효 항변이 없다는 뜻이 아니다.
* 새 수급자격·새 육아휴직에 따른 급여를 제한에서 빼는 단서(제61조 제1항, 제73조 제4항), 10년간 3회 이상의 가중(제61조 제5항).
* 직업능력개발법의 위탁·인정 제한과 위탁훈련비 반환(재량행위, 2011두7175).
* 고용보험법 제35조의 요건 가운데 지원금마다 다른 지급요건의 대부분.
-/

namespace VJK.Labor.EmploymentInsurance

/-! ## 날짜 계산: 민법 제157조·제159조·제160조·제161조 -/

/-- `YYYYMMDD` 날짜의 일련번호(그레고리력). -/
def dayNum (d : Date) : Nat :=
  let y := d / 10000
  let m := d / 100 % 100
  let a := (14 - m) / 12
  let y' := y + 4800 - a
  let m' := m + 12 * a - 3
  d % 100 + (153 * m' + 2) / 5 + 365 * y' + y' / 4 - y' / 100 + y' / 400

def isLeap (y : Nat) : Bool := (y % 4 == 0 && y % 100 != 0) || y % 400 == 0

/-- `y`년 `m`월의 말일. -/
def lastDay (y m : Nat) : Nat :=
  if m = 2 then (if isLeap y then 29 else 28)
  else if m = 4 ∨ m = 6 ∨ m = 9 ∨ m = 11 then 30 else 31

/-- `d`부터 `n`개월 뒤의 해당일. 그 달에 해당일이 없으면 말일(민법 제160조 제3항). -/
def addMonths (d : Date) (n : Nat) : Date :=
  let k := d / 10000 * 12 + (d / 100 % 100 - 1) + n
  let y := k / 12
  let m := k % 12 + 1
  y * 10000 + m * 100 + min (d % 100) (lastDay y m)

/-- 사건이 있은 날 `d`의 다음 날부터 세는 `n`개월 기간의 말일(초일 불산입). `d`가 말일이면 기산일이 1일이므로
마지막 달의 말일에 끝난다(민법 제160조 제2항). -/
def monthsEnd (d : Date) (n : Nat) : Date :=
  let e := addMonths d n
  if d % 100 = lastDay (d / 10000) (d / 100 % 100) then
    e / 100 * 100 + lastDay (e / 10000) (e / 100 % 100)
  else e

/-- 전날. -/
def dayBefore (d : Date) : Date :=
  if 1 < d % 100 then d - 1
  else
    let k := d / 10000 * 12 + (d / 100 % 100 - 1) - 1
    let y := k / 12
    let m := k % 12 + 1
    y * 10000 + m * 100 + lastDay y m

/-- `d`에서 `n`개월 기간의 말일까지 했다. -/
def ByMonths (d : Date) (n : Nat) (x : Date) : Prop := dayNum x ≤ dayNum (monthsEnd d n)

/-- 말일이 토요일·공휴일이면 기간은 다음 날 끝난다(민법 제161조). 며칠 늦은 것만으로 기간을 넘겼다고 하지 않도록,
말일부터 10일이 넘게 지난 때에만 말일의 요일을 묻지 않고 "넘겼다"고 한다. 10일은 연휴보다 넉넉하게 잡은 값이고 조문의 수가 아니다. -/
def OverMonths (d : Date) (n : Nat) (x : Date) : Prop := dayNum (monthsEnd d n) + 10 < dayNum x

/-! ## 원자 사실의 어휘 -/

/-- 다투는 급여·지원금의 종류(사실). -/
inductive Program
  /-- 고용안정사업의 지원금·장려금(법 제3장). -/
  | subsidy
  /-- 직업능력개발사업의 훈련비용 지원(법 제3장, 제35조 제4항). -/
  | training
  /-- 구직급여(법 제4장). -/
  | jobseek
  /-- 육아휴직 급여(법 제70조). -/
  | childcare
  /-- 출산전후휴가 급여등(법 제75조, 제77조). -/
  | maternity
  deriving Repr, DecidableEq

/-- 다투는 처분(사실). 한 판결이 여러 처분을 다투면 쟁점을 나눈다. -/
inductive Measure
  /-- 부정수급액의 반환명령: 제35조 제1항, 제62조 제1항(제74조·제77조가 준용). -/
  | refundFraud
  /-- 부정수급을 이유로 한 지급 제한: 제35조 제1항, 제61조, 제73조 제4항. -/
  | withhold
  /-- 추가징수: 제35조 제2항, 제62조 제2항. -/
  | levy
  /-- 부정이 없어도 잘못 지급된 급여의 반환: 제35조 제3항, 제62조 제4항(2020. 8. 28. 전 제62조 제3항). -/
  | refundMistake
  /-- 지급제한기간에 지급된 다른 지원금의 반환: 구 시행령 제35조의4 제2항, 제56조 제2항. -/
  | refundInBan
  /-- 감원방지기간 중의 고용조정을 이유로 한 지급처분 취소·반환(지원금별 시행령 조항). -/
  | revokeLayoff
  /-- 구직급여 수급자격 불인정: 제40조·제43조·제48조·제58조. -/
  | denyQualification
  /-- 육아휴직 급여 부지급: 제70조. -/
  | denyChildcare
  deriving Repr, DecidableEq

/-- 지원금·급여를 받은 사람의 지위(사실). -/
inductive Recipient
  /-- 자기 이름과 계산으로 신청해 받았다. -/
  | self
  /-- 사업주 명의를 빌려주어 그 명의로 지급되었다. 명의가 도용된 것은 아니다. -/
  | lentName
  /-- 명의가 도용되어 그 명의로 지급되었다. -/
  | stolenName
  /-- 신청했으나 아직 지급받지 않았다(받으려 한 자). -/
  | applicant
  /-- 직업능력개발훈련을 위탁받은 수탁자로서 위탁계약에 따른 훈련비용을 받았다. -/
  | contractor
  deriving Repr, DecidableEq

/-- 지급요건에 관하여 법원이 인정한 사실. 요건을 갖췄는지는 `Unqualified`·`Entitled`가 정한다.
`dormantBusiness`·`reinstated`·`interviewOnly`·`hireDecidedFirst`는 판단이 섞인 값이다. 그 점을 다툰 사건에서 법원의 결론을 보고 이 값을
적으면 순환이므로 전제로 쓰지 않는다. `laidOffOn`(고용조정인지)과 `dailyCapped`도 같다. -/
inductive ReqFact
  /-- 고용유지지원금(휴직): 대상 근로자가 실제로 휴직한 기간이 연속 1개월이 되지 않는다. -/
  | leaveUnderMonth
  /-- 고용촉진 지원금: 고용할 때 그 근로자가 실업자가 아니었다. -/
  | hiredNotUnemployed
  /-- 신규고용촉진 장려금: 알선을 받기 전에 장려금과 무관하게 즉시 고용하기로 확정했다. -/
  | hireDecidedFirst
  /-- 신규고용촉진 장려금: 직업안정기관의 알선을 받기 전에 이미 그 사업장에서 근로를 제공하고 있었다. -/
  | workedBeforeReferral
  /-- 신규고용촉진 장려금: 알선 전에 면접은 했으나 장려금과 무관하게 고용할 의사가 확정됐다고 볼 증거가 없다. -/
  | interviewOnly
  /-- 구직급여: 실업인정을 받은 기간 중에 근로를 제공하거나 취업했다. -/
  | workedInPeriod
  /-- 구직급여: 사업자등록은 있었으나 사실상 폐업 상태여서 사업도 소득도 없었다. -/
  | dormantBusiness
  /-- 구직급여: 실업인정 신고를 본인이 하지 않고 다른 사람이 대신 했다. -/
  | proxyReport
  /-- 구직급여: 이직의 원인인 해고가 취소되어 해고한 때로 소급해 복직했다. -/
  | reinstated
  /-- 실제보다 부풀린 비용·임금을 기준으로 지급받았다(정당하게 받을 부분이 남는다). -/
  | inflated
  /-- 부풀린 금액으로 지급받았고, 적용되는 지침·협약이 거짓 신청에는 일부도 지급하지 않도록 정하고 있다. -/
  | inflatedAllBarred
  /-- 육아휴직자가 대상 자녀와 떨어져 지냈다. 그래도 양육했는지는 `caring`이 정한다. -/
  | apartFromChild
  /-- 수급자격은 있고, 구직급여일액을 잘못 세어 더 지급했는지만 다툰다. -/
  | miscounted
  /-- 직업능력개발훈련: 인정받은 내용대로 훈련을 실제로 실시했고, 훈련실시신고·수료자보고에 관한 규정을 어겼다. -/
  | trainedMisreported
  /-- 사업주 지원금: 처분사유가, 지원 대상 근로자로 신고한 사람 가운데 일부가 그 사업의 근로자가 아니라는 것이다. 정말 근로자가
  아닌지는 말하지 않는다(`eligible`이 정한다). 이때 `grossPaid`는 처분사유가 든 사람들 몫으로 받은 금액이다. -/
  | listedOutsider
  /-- 위 유형 밖의 사실이다. 요건을 갖췄는지는 `eligible`이 정한다. -/
  | other
  deriving Repr, DecidableEq

/-- 신청·신고 때 한 행위(사실). -/
inductive Act
  /-- 지급요건이나 지급액을 정하는 사실을 신청서·신고서·첨부서류에 사실과 다르게 적었다. -/
  | falseEntry
  /-- 지급요건에 관한 사실을 알리지 않았다. -/
  | unreported
  /-- 서식과 제출서류가 요구하는 사항을 모두 사실대로 적었다. -/
  | truthful
  /-- 고용유지지원금: 계획한 휴직을 대상 근로자 전원에게 시행했다며 신청했다. 그것이 사실인지는 말하지 않는다. -/
  | claimedFullLeave
  deriving Repr, DecidableEq

/-- 이직의 경위(사실). 제58조. -/
inductive LeaveKind
  | dismissed
  | resigned
  | advised
  deriving Repr, DecidableEq

/-- 급여를 거부하면서 행정청이 든 사유(사실). 법원은 이 사유가 있는지를 본다. -/
inductive DenyReason
  /-- 이직 사유(제58조). -/
  | leaveReason
  /-- 피보험 단위기간 부족(제40조 제1항 제1호). -/
  | insuredDays
  /-- 수급기간 경과(제48조). -/
  | benefitYear
  /-- 육아휴직 급여 신청기간 경과(제70조 제2항). -/
  | filingPeriod
  /-- 육아휴직이 30일에 못 미침(제70조 제1항). -/
  | shortLeave
  deriving Repr, DecidableEq

/-- 구직급여의 기초일액으로 삼은 임금(사실). -/
inductive BaseWage
  /-- 최종 이직일 기준의 평균임금(근로기준법 제19조 제1항, 영 제2조·제3조). -/
  | average
  /-- 통상임금. -/
  | ordinary
  /-- 기준임금. -/
  | standard
  /-- 근로기준법 시행령 제4조에 따라 노동부장관이 정하는 바로 셈한 평균임금. -/
  | ministerial
  deriving Repr, DecidableEq

/-- 육아휴직 기간 하나(시작일, 종료일). -/
abbrev Span := Date × Date

/-- 한 쟁점의 세계. 값 필드는 원자 사실(`none`은 판결문에 없음), `Prop` 필드는 평가적 원시 술어다. -/
structure World where
  program : Program
  measure : Measure
  -- 받은 사람과 신청 행위
  recipient : Option Recipient
  reqFact : Option ReqFact
  act : Option Act
  /-- 법령·신청서 서식·안내·서약이 그 사실을 행정청에 알리도록 하고 있었는지. -/
  reportDuty : Option Bool
  -- 때
  /-- 다투는 급여·지원금을 (부정하게) 지급받은 날. 여러 번이면 가장 이른 날. -/
  receivedFrom : Option Date
  /-- 다투는 급여·지원금을 (부정하게) 지급받은 가장 늦은 날. `refundInBan`에서는 지급제한을 부른 원래 부정행위로 받은 날이다. -/
  receivedTo : Option Date
  /-- 처분일. -/
  disposedOn : Option Date
  -- 금액
  /-- 반환을 명한 금액. -/
  ordered : Option Won
  /-- 지급받은 금액. 구직급여·육아휴직 급여는 그 수급자격·휴직으로 받은 급여 전부.
  지원금에서 `reqFact`가 `inflated`·`other`이면 다투는 신청으로 받은 금액 전부이고(정당한 몫은 `legitPaid`),
  그 밖의 유형이면 요건이 문제 된 근로자 몫으로 받은 금액만이다(2024두48893: "해당 근로자에 관하여 수령한 전액"). -/
  grossPaid : Option Won
  /-- 그중 정당하게 받을 수 있었던 금액. -/
  legitPaid : Option Won
  /-- 추가징수율(부정수급액에 대한 백분율). -/
  levyPct : Option Nat
  /-- 사업주와 공모했다(제62조 제2항 단서). -/
  colluded : Option Bool
  -- 지급 제한
  /-- 지원금 지급을 제한한 개월 수. -/
  banMonths : Option Nat
  /-- 반환을 명한 지원금의 지급청구권이 지급제한기간 안에 생겼다. -/
  accruedInBan : Option Bool
  /-- 반환을 명한 지원금이 거짓이나 부정한 방법으로 받은 것이다. `some false`는 부정과 무관한 지원금이라는 것이다. -/
  tiedToFraud : Option Bool
  /-- 영 제80조의 사유(근로 미신고, 재취업활동 거짓 신고)만 문제 되었다. -/
  reportOnly : Option Bool
  /-- 부정행위의 횟수. -/
  violations : Option Nat
  /-- 구직급여의 반환·제한을 그 실업인정대상기간분으로 한정했다. `some false`는 그 밖의 기간까지 미쳤다는 것이다. -/
  periodOnly : Option Bool
  -- 감원방지기간
  /-- 지원금 대상 근로자가 근무를 시작한 날. -/
  hiredOn : Option Date
  /-- 고용조정으로 근로자를 이직시킨 날. -/
  laidOffOn : Option Date
  /-- 취소·반환이 고용조정된 근로자 몫에 한정된다. `some false`는 다른 근로자 몫까지 미친다는 것이다. -/
  ownShareOnly : Option Bool
  -- 구직급여일액
  /-- 지급한 구직급여일액. -/
  dailyPaid : Option Won
  /-- 정당한 구직급여일액이 상한액(제45조 제5항, 영 제68조)에 걸리는지. `some false`는 걸리지 않는다는 것이다. -/
  dailyCapped : Option Bool
  /-- 이직 전 3개월에 회사가 지급한 임금 총액. -/
  basePay : Option Won
  /-- 같은 기간 근로자가 자유롭게 처분한 사납금 초과 수입금. -/
  keptFare : Option Won
  /-- 같은 기간의 총일수. -/
  payDays : Option Nat
  /-- 구직급여를 지급한 일수. -/
  paidDays : Option Nat
  -- 급여 거부
  /-- 행정청이 든 거부 사유. -/
  denyReason : Option DenyReason
  -- 수급자격
  /-- 기준기간의 피보험 단위기간(일). -/
  insuredDays : Option Nat
  leftOn : Option Date
  qualifiedClaimOn : Option Date
  /-- 제48조 제2항의 사유로 수급기간이 늘어났는지. `some false`는 법원이 그런 사유가 없다고 한 것이다. -/
  yearExtended : Option Bool
  leaveKind : Option LeaveKind
  /-- 이직 전 1년 안에 근로조건이 낮아진(낮아질 것이 확정된) 개월 수. -/
  loweredMonths : Option Nat
  /-- 이직 전에 받던 월 임금과, 낮아진 뒤의 월 임금. -/
  wageBefore : Option Won
  wageAfter : Option Won
  -- 육아휴직 급여
  /-- 급여를 청구한 육아휴직과, 합산이 문제 되는 같은 자녀의 다른 육아휴직. 시작일 순서.
  출산전후휴가와 겹치는 기간은 뺀 것이다(제70조 제1항). -/
  leaves : Option (List Span)
  /-- 그 목록에서 급여를 청구한 육아휴직. -/
  claimedLeave : Option Span
  childBornOn : Option Date
  benefitClaimOn : Option Date
  /-- 그 육아휴직(합산하는 다른 휴직을 포함한다)의 일부에 대해 이미 신청해 급여를 지급받았다. -/
  partPaidBefore : Option Bool
  /-- 영 제94조의 사유로 기간 안에 신청할 수 없었다. `some false`는 법원이 그런 사유가 없다고 한 것이다. -/
  extensionReason : Option Bool
  -- 평가적 원시 술어
  /-- [평가] 받은 대로 지급받을 요건을 갖췄다(`reqFact = some .other`일 때만 쓴다). -/
  eligible : Prop
  /-- [평가] 육아휴직 대상 자녀를 양육했다(여러 사정을 종합해 사회통념으로 판단, 2015두51651). -/
  caring : Prop
  /-- [평가] 재량권을 일탈·남용했다. -/
  abuse : Prop
  /-- [평가] 신뢰보호의 원칙에 어긋난다. -/
  reliance : Prop
  /-- [평가] 처분의 효력을 뒤집을 절차상 하자가 있다. -/
  procDefect : Prop
  /-- [평가] 의무 해태를 탓할 수 없는 정당한 사유가 있다(2009두4272). -/
  excusable : Prop
  /-- [평가] 고용조정된 근로자 밖의 몫까지 취소할 특별한 사정이 있다(2010두9600). -/
  specialReason : Prop
  /-- [평가] 중대한 귀책사유(제58조 제1호). -/
  graveFault : Prop
  /-- [평가] 정당한 이직 사유(제58조 제2호 다목, 규칙 별표 2) 가운데 `loweredMonths`로 옮기지 못한 것. -/
  justCause : Prop
  -- 2027-01 규칙 추가
  /-- 처분에 적용한 제35조가 2008. 12. 31. 법률 제9315호로 개정되기 전의 것이다. -/
  art35Old : Option Bool := none
  /-- 구직급여의 기초일액으로 삼은 임금. -/
  baseWage : Option BaseWage := none
  /-- 이직일 기준으로 셈한 평균임금이 통상임금보다 적은지. 값이 있으면 평균임금을 셈할 수 있었다는 뜻이다. -/
  avgBelowOrdinary : Option Bool := none
  /-- 보험료를 기준임금을 기준으로 납부했다(제35조 제3항 후단). -/
  paidOnStandard : Prop := False

/-! ## 거짓이나 그 밖의 부정한 방법: 제35조 제1항, 제61조 제1항, 제62조 제1항, 제73조 제4항

[법리 fraud_def] 지급받을 자격이 없는데 자격을 가장하거나 자격이 없음을 감추기 위한 일체의 부정행위로서, 지급에 관한 의사결정에
영향을 미칠 수 있는 적극적·소극적 행위다(2009두4272, 2015두51651, 2002두7494). 그래서 자격 없음(`Unqualified`)과
속인 행위(`Deceptive`)를 모두 요구한다. 요건을 못 갖춘 것만으로는 부정이 아니다(2015두51651). -/

/-- 받은 대로 지급받을 자격이 없었다.
* 고용유지지원금의 휴직은 연속 1개월 이상이어야 한다(구 영 제19조 제1항 제3호, 2024두48893).
* 고용촉진 지원금은 실업자를 고용해야 한다(구 영 제26조 제1항, 2018두63143).
* 신규고용촉진 장려금은 실업상태에 있는 자를 직업안정기관 등의 알선에 의하여 새로 고용해야 한다(구 영 제26조 제1항, 2008. 6. 5.
  대통령령 제20799호 판 확인). 알선 전에 이미 그 사업장에서 일하고 있던 사람은 여기 들지 않는다.
* 신규고용촉진 장려금과 무관하게 즉시 고용하기로 확정한 사람을 형식적으로 알선받으면 대상이 아니다(2010두28373).
* 실업인정을 받은 날에 실업 상태여야 하고(제44조 제1항), 신고는 본인이 해야 한다(제44조 제2항, 구 규칙 제89조 제6항).
* 실제보다 부풀린 비용을 적어 받았으면 부풀린 만큼 자격이 없다(2004두6105).
* 해고가 소급해 취소되면 이직이 없어 처음부터 수급 요건이 없다(제2조 제2호·제3호, 제40조 제1항). -/
def Unqualified (w : World) : Prop :=
  match w.reqFact with
  | some .leaveUnderMonth | some .hiredNotUnemployed | some .hireDecidedFirst | some .workedBeforeReferral =>
    w.program = .subsidy
  | some .listedOutsider => w.program = .subsidy ∧ ¬ w.eligible
  | some .workedInPeriod | some .proxyReport | some .reinstated => w.program = .jobseek
  | some .inflated | some .inflatedAllBarred => w.program = .subsidy ∨ w.program = .training
  | some .apartFromChild => w.program = .childcare ∧ ¬ w.caring
  | some .other => ¬ w.eligible
  | some .interviewOnly | some .dormantBusiness | some .miscounted | some .trainedMisreported => False
  | none => False

/-- 받은 대로 지급받을 자격이 있었다. `Unqualified`의 부정이 아니라 따로 정한다(사실을 모르면 어느 쪽도 아니다).
* 알선 전에 면접했다는 것만으로는 자격이 없어지지 않는다(2010두28373).
* 사업자등록이 남아 있어도 사실상 폐업해 소득이 없으면 실업 상태다(2002두7494). -/
def Entitled (w : World) : Prop :=
  match w.reqFact with
  | some .interviewOnly => w.program = .subsidy
  | some .dormantBusiness => w.program = .jobseek
  | some .apartFromChild => w.program = .childcare ∧ w.caring
  | some .listedOutsider => w.program = .subsidy ∧ w.eligible
  | some .other => w.eligible
  | _ => False

/-- 속인 행위가 있다. 알리지 않은 것은 알릴 의무가 있을 때만 속인 것이다(2015두51651, 2002두7494).
대상 근로자 전원이 계획대로 휴직했다며 신청했는데 실제 휴직이 연속 1개월이 안 되었으면 그 신청이 사실과 다른 것이다
([법리 continuous_month] 2024두48893 s24: "마치 계획된 휴직을 모두 시행한 것과 같이 기재하여"). -/
def Deceptive (w : World) : Prop :=
  w.act = some .falseEntry ∨ (w.act = some .unreported ∧ w.reportDuty = some true) ∨
    (w.act = some .claimedFullLeave ∧ w.reqFact = some .leaveUnderMonth)

/-- [법리 strict_fraud] 속인 행위가 없다: 요구된 사항을 모두 사실대로 적었거나, 알릴 의무가 없는 사실을 알리지 않았을 뿐이다(2015두51651). -/
def NoDeceit (w : World) : Prop :=
  w.act = some .truthful ∨ (w.act = some .unreported ∧ w.reportDuty = some false)

/-- 제재의 상대방: 지원을 받은 자(받으려 한 자).
[법리 lent_name] 명의를 빌려준 사업주도 명의가 도용되는 등 특별한 사정이 없으면 "지원을 받은 자"다(2009두4272).
받으려 한 자에게는 지급 제한만 할 수 있다(제35조 제1항, 제61조 제1항, 제73조 제4항).
위탁계약의 수탁자는 이 법 제3장의 지원을 받은 자가 아니다(2011두7175, 2011두7564). -/
def Addressee (w : World) : Prop :=
  match w.recipient with
  | some .self | some .lentName => True
  | some .applicant => w.measure = .withhold
  | some .stolenName | some .contractor | none => False

/-- [법리 contractor_not_target] 옛 제35조 제1항의 제재 대상은 "이 장(제3장)의 규정에 따른" 지원을 받은 자(받으려는 자)다. 구 직업능력개발법 제16조 제1항에
따라 훈련을 위탁받은 수탁자는 대상이 아니다. 제2항 단서의 "훈련을 실시하는 자"도 제1항의 대상 안에서만 말한다(2011두7175, 2011두7564).
2008. 12. 31. 개정 전의 제35조만 말한다. -/
def NotSanctionable (w : World) : Prop := w.recipient = some .contractor ∧ w.art35Old = some true

/-- [법리 fraud_def] 거짓이나 그 밖의 부정한 방법으로 받았다(받으려 했다). 고의·과실은 요건이 아니다(2009두4272). -/
def Fraud (w : World) : Prop := Addressee w ∧ Unqualified w ∧ Deceptive w

/-- [법리 trained_misreported] 인정받은 내용대로 훈련을 실제로 했으면, 보고 규정을 어기고 훈련비용을 받았어도 거짓이나 부정한 방법으로 받은 것이 아니다
(2012두24764). 보고 규정 위반에는 따로 제재 사유가 있다. 지급받을 자격이 있었다(`Entitled`)고 말한 판결은 아니다. -/
def TrainedMisreported (w : World) : Prop := w.program = .training ∧ w.reqFact = some .trainedMisreported

/-- 거짓이나 그 밖의 부정한 방법으로 지원을 받은 자가 아니다. -/
def NoFraud (w : World) : Prop :=
  Entitled w ∨ NoDeceit w ∨ w.recipient = some .stolenName ∨ NotSanctionable w ∨ TrainedMisreported w

/-! ## 부정수급액의 반환 범위: 제35조 제1항, 제62조 제1항 -/

/-- 반환을 명할 수 있는 상한이 `c`원이다.
* [법리 fraud_amount_only] 지원금·훈련비용은 거짓이나 부정한 방법으로 지원받은 금액에 한정된다(제35조 제1항, 2004두6105, 2012두16565, 2024두48893).
  요건을 아예 못 갖춘 지원금은 전액이고, 부풀린 지원금은 정당하게 받을 금액을 뺀 부분이다(2004두6105).
  처분사유가 일부 근로자에 관한 것뿐이면(`listedOutsider`) 그 사람들 몫을 넘지 못한다. 그 사람들이 정말 근로자가 아닌지와 상관없다.
  지침·협약이 거짓 신청에 일부도 지급하지 않도록 정하면 전액이다(2018다242451).
* 구직급여·육아휴직 급여는 지급받은 급여 전부까지 명할 수 있다(제62조 제1항, 2020두31323).
* 유형 밖의 사실이면(`other`) 정당하게 받을 금액을 뺀 부분으로 센다. -/
def RefundCap (w : World) (c : Won) : Prop :=
  match w.program with
  | .jobseek | .childcare | .maternity => w.grossPaid = some c
  | .subsidy | .training =>
    match w.reqFact with
    | some .inflated | some .other => ∃ g l, w.grossPaid = some g ∧ w.legitPaid = some l ∧ c = g - l
    | some _ => w.grossPaid = some c
    | none => False

def RefundWithin (w : World) : Prop := ∃ o c, w.ordered = some o ∧ RefundCap w c ∧ o ≤ c
def RefundExceeds (w : World) : Prop := ∃ o c, w.ordered = some o ∧ RefundCap w c ∧ c < o

/-! ## 추가징수: 제35조 제2항, 제62조 제2항 -/

/-- 추가징수율의 상한(백분율). 부칙은 부정한 방법으로 "받은" 때를 기준으로 옛 규정을 적용한다.
* 지원금: 2008. 12. 31.(법률 제9315호, 부칙 제4조)부터 5배. 그 전은 지급받은 금액에 상당하는 액수(2009두4272의 인용).
* 구직급여(육아휴직 급여 등은 제74조·제77조로 준용): 2020. 8. 28.(법률 제16557호, 부칙 제9조)부터 2배, 사업주와 공모하면 5배.
  그 전은 지급받은 급여액에 상당하는 액수(2015두51651, 2020두31323의 인용).
* 받은 날이 시행일 앞뒤에 걸치거나, 훈련비용(다른 법률을 준용)이거나, 때를 모르면 정하지 않는다. -/
def LevyCap (w : World) (c : Nat) : Prop :=
  match w.program with
  | .subsidy =>
    (∃ a, w.receivedFrom = some a ∧ 20081231 ≤ a ∧ c = 500) ∨
    (∃ b, w.receivedTo = some b ∧ b < 20081231 ∧ c = 100)
  | .training => False
  | .jobseek | .childcare | .maternity =>
    (∃ a, w.receivedFrom = some a ∧ 20200828 ≤ a ∧
      ((w.colluded = some true ∧ c = 500) ∨ (w.colluded = some false ∧ c = 200))) ∨
    (∃ b, w.receivedTo = some b ∧ b < 20200828 ∧ c = 100)

/-- 상한 안이다. 2020. 8. 28.부터의 구직급여 등은 공모했는지 몰라도 2배까지는 상한 안이다. -/
def LevyWithin (w : World) : Prop :=
  ∃ p, w.levyPct = some p ∧
    ((∃ c, LevyCap w c ∧ p ≤ c) ∨
      ((w.program = .jobseek ∨ w.program = .childcare ∨ w.program = .maternity) ∧
        ∃ a, w.receivedFrom = some a ∧ 20200828 ≤ a ∧ p ≤ 200))

/-- 상한을 넘었다. -/
def LevyExceeds (w : World) : Prop := ∃ p c, w.levyPct = some p ∧ LevyCap w c ∧ c < p

/-! ## 지급 제한: 제35조 제1항, 제61조, 제73조 제4항 -/

/-- 지급 제한이 법이 정한 범위 안이다.
* 지원금: 2015. 1. 20.(법률 제13041호)부터 1년 범위. 처분일이 그 뒤일 때만 정한다. 그 전의 제한기간은 시행령에 있었고
  조문 원문을 확인하지 못했다.
* 구직급여: 영 제80조의 사유로 한 첫 부정행위면 그 실업인정대상기간에 한정한다(제61조 제2항). 2회 이상이면 전부.
* 육아휴직 급여: 받은 날부터 전부(제73조 제4항). 2019. 7. 16.부터 취업 미기재에는 차등을 두므로(제73조 제5항) 그 뒤에 받은 것은
  정하지 않는다. -/
def BanWithin (w : World) : Prop :=
  match w.program with
  | .subsidy => ∃ d m, w.disposedOn = some d ∧ 20150120 ≤ d ∧ w.banMonths = some m ∧ m ≤ 12
  | .training => False
  | .jobseek => w.periodOnly = some true ∨ w.reportOnly = some false ∨ (∃ n, w.violations = some n ∧ 2 ≤ n)
  | .childcare | .maternity => ∃ b, w.receivedTo = some b ∧ b < 20190716

/-- 지급 제한이 범위를 넘었다. -/
def BanExceeds (w : World) : Prop :=
  match w.program with
  | .subsidy => ∃ d m, w.disposedOn = some d ∧ 20150120 ≤ d ∧ w.banMonths = some m ∧ 12 < m
  | .jobseek => w.periodOnly = some false ∧ w.reportOnly = some true ∧ w.violations = some 1
  | _ => False

/-- 규칙 제104조의 반환 기준에 맞는다: 영 제80조의 사유로 한 첫 부정행위에 그 기간분만 반환을 명했다.
[법리] 이 기준은 행정청 내부의 사무처리준칙이어서 이것만으로 적법해지지 않는다(2020두31323). -/
def GuidelineMatched (w : World) : Prop :=
  w.program = .jobseek ∧ w.reportOnly = some true ∧ w.violations = some 1 ∧ w.periodOnly = some true

/-! ## 지급제한기간에 지급된 다른 지원금의 반환: 구 시행령 제35조의4 제2항, 제56조 제2항 -/

/-- [법리 ban_refund_2008] 부정한 방법으로 받은 지원금이면 대상이다(2012두16565). 부정과 무관한 지원금은, 2008. 12. 31. 전의 부정행위로 생긴
지급제한기간 안에 지급청구권이 생긴 것만 대상이다(2009두6476, 2012두16565). 하급심에는 이 조항이 위임 취지와 과잉금지원칙에
어긋나 무효라는 판결도 있다(2011구합14289). -/
def BanRefundOk (w : World) : Prop :=
  w.tiedToFraud = some true ∨
    (w.accruedInBan = some true ∧ ∃ b, w.receivedTo = some b ∧ b < 20081231)

/-- [법리 ban_refund_2008] 부정과 무관한 지원금인데, 지급청구권이 제한기간 밖에서 생겼거나 부정행위가 2008. 12. 31. 이후다. -/
def BanRefundBad (w : World) : Prop :=
  w.tiedToFraud = some false ∧
    (w.accruedInBan = some false ∨ ∃ b, w.receivedTo = some b ∧ 20081231 ≤ b)

/-! ## 감원방지기간의 고용조정 -/

/-- 고용한 날의 3개월 전부터 6개월 후까지 고용조정으로 이직시켰다(구 영 제22조의2 제1항, 2010두9600).
현행 조문의 기간은 지원금마다 달라 이 규정이 적용되는 장려금에만 쓴다. 근무를 시작한 날을 넣어 센다:
2006. 10. 13. 시작이면 2006. 7. 14.부터 2007. 4. 12.까지다(2010두9600). -/
def LaidOffInWindow (w : World) : Prop :=
  ∃ h l, w.hiredOn = some h ∧ w.laidOffOn = some l ∧ h < addMonths l 3 ∧ l < addMonths h 6

/-! ## 잘못 지급된 급여: 제35조 제3항, 제62조 제4항 -/

/-- 평균임금의 100분의 50으로 센 구직급여일액(제45조 제1항, 제46조 제1항 제1호).
[법리] 근로자가 자유롭게 처분한 사납금 초과 수입금도 임금이어서 평균임금에 넣는다(2016두42289). -/
def HalfAverage (w : World) (x : Won) : Prop :=
  ∃ b k n, w.basePay = some b ∧ w.keptFare = some k ∧ w.payDays = some n ∧ 0 < n ∧
    x = (b + k) / (n : Int) / 2

/-- 돌려받을 권한이 있는 규정이 있다. 구직급여는 제62조 제4항(전 제3항), 육아휴직·출산전후휴가 급여는 제74조·제77조의 준용.
지원금은 제35조 제3항이 시행된 2020. 8. 28. 뒤에 지급한 것만 확실하다. -/
def MistakeRule (w : World) : Prop :=
  w.program = .jobseek ∨ w.program = .childcare ∨ w.program = .maternity ∨
    (w.program = .subsidy ∧ ∃ a, w.receivedFrom = some a ∧ 20200828 ≤ a)

/-- 요건이 없는데 지급되었다. -/
def Mistaken (w : World) : Prop :=
  MistakeRule w ∧ (w.recipient = some .self ∨ w.recipient = some .lentName) ∧ Unqualified w

/-- 잘못 지급된 금액이 `c`원이다. 이직이 소급해 없어지면 받은 급여 전부이고, 그 밖에는 정당한 몫을 뺀 금액이다. -/
def MistakeCap (w : World) (c : Won) : Prop :=
  match w.reqFact with
  | some .reinstated => w.grossPaid = some c
  | _ => ∃ g l, w.grossPaid = some g ∧ w.legitPaid = some l ∧ c = g - l

def MistakeWithin (w : World) : Prop := ∃ o c, w.ordered = some o ∧ MistakeCap w c ∧ o ≤ c
/-- 잘못 지급된 금액보다 많이 반환하라고 했다. -/
def MistakeOver (w : World) : Prop := ∃ o c, w.ordered = some o ∧ MistakeCap w c ∧ c < o

/-- 일액을 잘못 센 과오급 반환이 돌려받을 수 있는 금액을 넘었다: 일액은 평균임금의 절반보다 낮아질 수 없으므로
(제46조 제2항: 최저구직급여일액이 더 높으면 그것) 과오급은 (지급한 일액 − 평균임금의 절반) × 지급일수를 넘지 못한다.
상한액에 걸리면 절반보다 낮아질 수 있으므로 걸리지 않는 때만 쓴다. -/
def MistakeExceeds (w : World) : Prop :=
  w.reqFact = some .miscounted ∧ w.dailyCapped = some false ∧
  ∃ o p x n, w.ordered = some o ∧ w.dailyPaid = some p ∧ HalfAverage w x ∧ w.paidDays = some n ∧
    (p - x) * (n : Int) < o ∧ 0 ≤ o

/-! ## 기초일액: 구 제35조(법률 제6509호 판, 2002. 12. 30. 전), 현행 제45조 -/

/-- 기초일액을 옳은 임금으로 삼았다. 이직일 기준의 평균임금이 원칙이고(제1항), 그것이 통상임금보다 적으면 통상임금이다(제2항).
기준임금은 이 둘로 산정하기 곤란하거나 보험료를 기준임금으로 납부한 때만 쓴다(제3항).
[법리 base_wage_order] 근로기준법 시행령 제4조(평균임금을 산정할 수 없을 때 장관이 정하는 바)는 여기 적용되지 않고, 제1·2항으로 셈할 수 있으면 이직 직전
임금이 크게 줄었어도 그대로 쓴다(2006두2121). 최저기초일액·상한액(제4·5항)은 말하지 않는다. -/
def BaseWageRight (w : World) : Prop :=
  (w.avgBelowOrdinary = some false ∧ w.baseWage = some .average) ∨
    (w.avgBelowOrdinary = some true ∧ w.baseWage = some .ordinary)

/-! ## 구직급여의 수급자격: 제40조, 제43조, 제48조, 제58조 -/

/-- 정당한 이직 사유가 있다. 규칙 별표 2 제1호 가목: 이직 전 1년 안에 2개월 이상 근로조건이 낮아졌다(2014구합2270의 인용).
낮아진 폭의 하한은 별표 원문을 보지 못해 정하지 않았다. 같은 호의 다른 사유는 원문을 확인하지 못해 `justCause`로 받는다. -/
def JustLeave (w : World) : Prop :=
  (∃ n b a, w.loweredMonths = some n ∧ 2 ≤ n ∧ w.wageBefore = some b ∧ w.wageAfter = some a ∧ a < b) ∨ w.justCause

/-- 제58조의 제한 사유가 없다. -/
def NotDisqualified (w : World) : Prop :=
  (w.leaveKind = some .resigned ∧ JustLeave w) ∨ (w.leaveKind = some .dismissed ∧ ¬ w.graveFault)

/-- 피보험 단위기간이 180일에 못 미친다(제40조 제1항 제1호). -/
def ShortInsured (w : World) : Prop := ∃ n, w.insuredDays = some n ∧ n < 180

/-- 이직일 다음 날부터 12개월인 수급기간이 지난 뒤에 신청했다(제48조 제1항). 제48조 제2항의 가산 사유는 따로 묻는다. -/
def BenefitYearOver (w : World) : Prop :=
  ∃ l c, w.leftOn = some l ∧ w.qualifiedClaimOn = some c ∧ OverMonths l 12 c

/-- 제58조의 제한 사유가 있다. 자기 사정 이직은 근로조건 저하가 없고(`some 0`) 다른 정당한 사유도 없을 때다. -/
def Disqualified (w : World) : Prop :=
  ((w.leaveKind = some .dismissed ∨ w.leaveKind = some .advised) ∧ w.graveFault) ∨
    (w.leaveKind = some .resigned ∧ w.loweredMonths = some 0 ∧ ¬ w.justCause)

/-! ## 육아휴직 급여의 신청기간: 제70조 제2항 -/

/-- 신청기간의 개월 수. 2006. 1. 1.(법률 제7705호, 부칙 제2조) 뒤에 육아휴직을 시작하면 12개월, 그 전은 6개월(2007구합48155의 인용). -/
def filingMonths (start : Date) : Nat := if 20060101 ≤ start then 12 else 6

/-- [법리 leave_until_one] 육아휴직 급여에서 보는 휴직의 종료일. 2008. 1. 1. 전에 태어난 자녀는 생후 1년이 되는 날까지만 육아휴직이다
(구 남녀고용평등법 제19조 제2항, 법률 제7823호 부칙 제3조, 2007구합48155). 나이는 출생일을 넣어 세므로(민법 제158조)
2004. 11. 17. 출생이면 2005. 11. 16.이다. 그런 자녀의 휴직은 2009년 전에 시작했을 수밖에 없으므로, 2009. 1. 1. 뒤에 시작한 휴직은
출생일을 묻지 않는다. 그 전에 시작했고 출생일을 모르면 종료일을 정하지 않는다. -/
def leaveEnd (w : World) (s : Span) : Option Date :=
  if 20090101 ≤ s.1 then some s.2
  else match w.childBornOn with
    | some b => some (if b < 20080101 then min s.2 (dayBefore (addMonths b 12)) else s.2)
    | none => none

def spanDays (w : World) (s : Span) : Option Nat := (leaveEnd w s).map fun e => dayNum e + 1 - dayNum s.1

/-- 육아휴직을 합산한 일수. [법리 aggregate30] 30일은 한 번에 이어 쓰지 않아도 합산해 센다(2019누12509). -/
def totalDays (w : World) : List Span → Option Nat
  | [] => some 0
  | s :: rest => (spanDays w s).bind fun a => (totalDays w rest).map fun b => a + b

/-- 합산한 휴직이 처음 30일이 되는 때의 휴직(시작일 순서로 센다). -/
def reach30 (w : World) : Nat → List Span → Option Span
  | _, [] => none
  | acc, s :: rest =>
    (spanDays w s).bind fun a => if 30 ≤ acc + a then some s else reach30 w (acc + a) rest

/-- 신청기간을 세는 기준 종료일. 청구한 휴직이 끝났을 때 이미 합산 30일이 되었으면 그 종료일이다.
[법리 accrual30] 그때 30일이 안 되어 권리가 없었으면 그 종료일부터 세지 않는다(2026구합50114). 이 판결은 기산점을 30일을 채운 휴직의
종료일이라고 말하지는 않았다. 권리가 그 휴직 중에 생기므로 그 종료일부터 12개월 안의 신청은 기간 안이라고 추론한 것이고,
늦었다는 결론(`FiledLate`)에는 쓰지 않는다. -/
def FilingBase (w : World) (d : Date) : Prop :=
  ∃ l c r a b, w.leaves = some l ∧ w.claimedLeave = some c ∧ c ∈ l ∧ reach30 w 0 l = some r ∧
    leaveEnd w c = some a ∧ leaveEnd w r = some b ∧ d = max a b

/-- 신청기간 안에 신청했다. -/
def FiledInTime (w : World) : Prop :=
  ∃ c d x, w.claimedLeave = some c ∧ FilingBase w d ∧ w.benefitClaimOn = some x ∧ ByMonths d (filingMonths c.1) x

/-- 신청기간이 지난 뒤 신청했다. 날짜만 본다. 청구한 휴직이 끝났을 때 이미 합산 30일이 된 경우에만 쓴다. -/
def FiledLate (w : World) : Prop :=
  ∃ c d x, w.claimedLeave = some c ∧ FilingBase w d ∧ leaveEnd w c = some d ∧
    w.benefitClaimOn = some x ∧ OverMonths d (filingMonths c.1) x

/-- 일부를 이미 신청해 지급받은 뒤의 청구는 신청기간이 아니라 제107조의 소멸시효 3년만 지키면 된다.
* [법리 part_claim] 휴직 기간의 일부에 대해 신청해 지급받았으면 나머지 기간의 급여(2017두45919, 2019두32764: 원문을 보지 못하고
  2026구합50114의 인용으로 확인).
* [법리 part_diff] 받은 급여와 정당한 급여의 차액(2015두48976, 2015두49481).
* [법리 part_start] 휴직이 끝나기 전에 지급결정이 있었으면 기산점은 휴직이 끝난 날이고, 그 뒤면 결정 송달일이어서 더 늦다(2015두48976).
2019. 1. 15. 뒤의 제107조 제1항은 급여를 지급받을 권리를 적지 않는다. 옛 조문의 3년이다. -/
def SavedByPartClaim (w : World) : Prop :=
  w.partPaidBefore = some true ∧
    ∃ c d x, w.claimedLeave = some c ∧ leaveEnd w c = some d ∧ w.benefitClaimOn = some x ∧ ByMonths d 36 x

/-- 신청기간이 지나 권리를 잃었다.
[법리] 제70조 제2항은 제척기간을 정한 강행규정이다(2018두47264). 제107조의 3년이 남아 있어도 마찬가지다. -/
def TimeBarred (w : World) : Prop :=
  FiledLate w ∧ w.extensionReason = some false ∧ w.partPaidBefore = some false

/-- 합산해 30일이 되지 않는다(제70조 제1항). 2026. 8. 20.(법률 제21372호)부터 7일짜리 단기 육아휴직이 생겨, 그 전에 시작한
휴직에만 쓴다. -/
def ShortLeave (w : World) : Prop :=
  ∃ l n, w.leaves = some l ∧ (∀ s ∈ l, s.1 < 20260820) ∧ totalDays w l = some n ∧ n < 30

/-- 합산해 30일 이상이다. -/
def LongLeave (w : World) : Prop := ∃ l n, w.leaves = some l ∧ totalDays w l = some n ∧ 30 ≤ n

/-! ## 처분사유와 결론 -/

/-- 처분사유가 있고 법이 정한 범위 안이다. -/
def Ground (w : World) : Prop :=
  match w.measure with
  | .refundFraud => Fraud w ∧ RefundWithin w
  | .withhold => Fraud w ∧ BanWithin w
  | .levy => Fraud w ∧ LevyWithin w
  | .refundMistake => Mistaken w ∧ MistakeWithin w
  | .refundInBan => Fraud w ∧ BanRefundOk w
  | .revokeLayoff => LaidOffInWindow w ∧ (w.ownShareOnly = some true ∨ (w.ownShareOnly = some false ∧ w.specialReason))
  | .denyQualification =>
    match w.denyReason with
    | some .leaveReason => Disqualified w
    | some .insuredDays => ShortInsured w
    | some .benefitYear => BenefitYearOver w ∧ w.yearExtended = some false
    | _ => False
  | .denyChildcare =>
    match w.denyReason with
    | some .filingPeriod => TimeBarred w
    | some .shortLeave => ShortLeave w
    | _ => False

/-- 처분사유가 없거나 범위를 넘었다. `Ground`의 부정이 아니라 인정된 사실로 따로 정한다. -/
def NoGround (w : World) : Prop :=
  match w.measure with
  | .refundFraud => NoFraud w ∨ RefundExceeds w
  | .withhold => NoFraud w ∨ BanExceeds w
  | .levy => NoFraud w ∨ LevyExceeds w
  | .refundMistake => Entitled w ∨ MistakeExceeds w ∨ (Unqualified w ∧ MistakeOver w)
  | .refundInBan => NoFraud w ∨ BanRefundBad w
  | .revokeLayoff => w.ownShareOnly = some false ∧ ¬ w.specialReason
  | .denyQualification =>
    match w.denyReason with
    | some .leaveReason => NotDisqualified w
    | some .insuredDays => ∃ n, w.insuredDays = some n ∧ 180 ≤ n
    | some .benefitYear => ∃ l c, w.leftOn = some l ∧ w.qualifiedClaimOn = some c ∧ ByMonths l 12 c
    | _ => False
  | .denyChildcare =>
    match w.denyReason with
    | some .filingPeriod => FiledInTime w ∨ SavedByPartClaim w
    | some .shortLeave => LongLeave w
    | _ => False

/-- 기속행위다.
* [법리] 부정하게 받은 지원금·훈련비용의 반환명령은 재량이 아니다(2004두6105, 2017두48406). 2015. 1. 20.부터는 법 문언도
  "명하여야 한다"다. 훈련비용의 지급제한도 2004두6105 당시의 시행령에서는 기속이다.
* 구직급여·육아휴직 급여의 지급 제한은 "지급하지 아니한다"이고(제61조 제1항, 제73조 제4항), 요건이 없을 때의 거부도 재량이 아니다.
* 지원금의 지급제한은 시행령 제56조 제2항 단서가 감경을 허용하므로 넣지 않았다. -/
def Mandatory (w : World) : Prop :=
  match w.measure with
  | .refundFraud => w.program = .subsidy ∨ w.program = .training
  | .withhold => w.program = .jobseek ∨ w.program = .childcare ∨ w.program = .maternity ∨
      (w.program = .training ∧ ∃ b, w.receivedTo = some b ∧ b < 20081231)
  | .denyQualification | .denyChildcare => True
  | _ => False

/-- 부정수급을 이유로 한 제재다. -/
def Sanction (w : World) : Prop :=
  w.measure = .refundFraud ∨ w.measure = .withhold ∨ w.measure = .levy ∨ w.measure = .refundInBan

/-- 처분사유가 있어도 처분을 취소할 사유가 있다. 기속행위에는 재량권 일탈·남용이 문제 되지 않는다.
의무 해태를 탓할 수 없는 정당한 사유는 제재에만 통한다(2009두4272). -/
def Overridden (w : World) : Prop :=
  (¬ Mandatory w ∧ w.abuse) ∨ w.reliance ∨ w.procDefect ∨ (Sanction w ∧ w.excusable)

/-! ## 규칙에 관한 일반 정리 -/

theorem noFraud_not_fraud (w : World) (h : NoFraud w) : ¬ Fraud w := by
  intro ⟨ha, hu, hd⟩
  rcases h with h | h | h | h | h
  · unfold Entitled at h; unfold Unqualified at hu
    split at h <;> simp_all
  · rcases h with h | ⟨h, h'⟩ <;> rcases hd with g | ⟨g, g'⟩ | ⟨g, g'⟩ <;> simp_all
  · simp [Addressee, h] at ha
  · simp [Addressee, h.1] at ha
  · simp [Unqualified, h.2] at hu

theorem refundCap_unique (w : World) {a b : Won} (ha : RefundCap w a) (hb : RefundCap w b) : a = b := by
  unfold RefundCap at ha hb
  cases hp : w.program <;> cases hr : w.reqFact with
  | none => simp_all
  | some r =>
    cases r <;> simp_all <;>
      (obtain ⟨g, h1, l, h2, h3⟩ := ha; obtain ⟨g', h1', l', h2', h3'⟩ := hb; simp_all)

theorem exceeds_not_within (w : World) (h : RefundExceeds w) : ¬ RefundWithin w := by
  intro ⟨o, c, ho, hc, hle⟩
  obtain ⟨o', c', ho', hc', hlt⟩ := h
  have e1 : o = o' := by rw [ho] at ho'; exact Option.some.inj ho'
  have e2 := refundCap_unique w hc hc'
  subst e1; subst e2; exact absurd hle (Int.not_le.mpr hlt)

theorem filingBase_unique (w : World) {a b : Date} (ha : FilingBase w a) (hb : FilingBase w b) : a = b := by
  obtain ⟨l, c, r, x, y, h1, h2, _, h3, h4, h5, h6⟩ := ha
  obtain ⟨l', c', r', x', y', h1', h2', _, h3', h4', h5', h6'⟩ := hb
  simp_all

theorem timely_not_late (w : World) (h : FiledInTime w) : ¬ FiledLate w := by
  intro ⟨c, d, x, h1, h2, _, h3, h4⟩
  obtain ⟨c', d', x', h1', h2', h3', h4'⟩ := h
  have e := filingBase_unique w h2 h2'
  rw [h1] at h1'; rw [h3] at h3'
  cases h1'; cases h3'; subst e
  unfold OverMonths at h4; unfold ByMonths at h4'; omega

theorem mistakeCap_unique (w : World) {a b : Won} (ha : MistakeCap w a) (hb : MistakeCap w b) : a = b := by
  unfold MistakeCap at ha hb
  cases hr : w.reqFact with
  | none =>
    simp only [hr] at ha hb
    obtain ⟨g, l, h1, h2, h3⟩ := ha; obtain ⟨g', l', h1', h2', h3'⟩ := hb; simp_all
  | some r =>
    cases r <;> simp only [hr] at ha hb <;> first
      | (obtain ⟨g, l, h1, h2, h3⟩ := ha; obtain ⟨g', l', h1', h2', h3'⟩ := hb; simp_all)
      | simp_all

/-- 지급받은 날의 앞뒤가 맞다. -/
def DatesOrdered (w : World) : Prop :=
  ∀ a b, w.receivedFrom = some a → w.receivedTo = some b → a ≤ b

theorem levyExceeds_not_within (w : World) (ho : DatesOrdered w) (h : LevyExceeds w) : ¬ LevyWithin w := by
  intro ⟨p, hp, g⟩
  obtain ⟨p', c, hp', hc, hlt⟩ := h
  rw [hp] at hp'; cases hp'
  have key : ∀ (a b : Nat) (n : Nat), w.receivedFrom = some a → w.receivedTo = some b → n ≤ a → b < n → False :=
    fun a b n h1 h2 h3 h4 => by have := ho a b h1 h2; exact absurd (Nat.lt_of_lt_of_le h4 h3) (Nat.not_lt.mpr this)
  unfold LevyCap at hc
  rcases g with ⟨c', hc', hle⟩ | ⟨hprog, a, ha, hge, hle⟩
  · unfold LevyCap at hc'
    cases hq : w.program <;> simp only [hq] at hc hc'
    all_goals
      rcases hc with ⟨a, h1, h2, h3⟩ | ⟨b, h1, h2, h3⟩ <;> rcases hc' with ⟨a', h1', h2', h3'⟩ | ⟨b', h1', h2', h3'⟩ <;>
        first
          | omega
          | exact key _ _ _ h1 h1' h2 h2'
          | exact key _ _ _ h1' h1 h2' h2
          | (rcases h3 with ⟨k, h3⟩ | ⟨k, h3⟩ <;> rcases h3' with ⟨k', h3'⟩ | ⟨k', h3'⟩ <;>
              first | omega | simp [k] at k')
  · cases hq : w.program <;> simp only [hq] at hc
    all_goals first
      | (simp [hq] at hprog; done)
      | (rcases hc with ⟨a', h1, h2, h3⟩ | ⟨b, h1, h2, h3⟩
         · rcases h3 with ⟨_, h3⟩ | ⟨_, h3⟩ <;> omega
         · exact key _ _ _ ha h1 hge h2)

/-- 처분사유가 없다는 판단과 있다는 판단은 함께 설 수 없다. -/
theorem noGround_not_ground (w : World) (ho : DatesOrdered w) (h : NoGround w) : ¬ Ground w := by
  intro g
  unfold NoGround at h; unfold Ground at g
  cases hm : w.measure <;> simp only [hm] at h g
  · rcases h with h | h
    · exact noFraud_not_fraud w h g.1
    · exact exceeds_not_within w h g.2
  · rcases h with h | h
    · exact noFraud_not_fraud w h g.1
    · have g := g.2
      unfold BanExceeds at h; unfold BanWithin at g
      cases hp : w.program <;> simp only [hp] at h g
      · obtain ⟨d, m, _, _, h1, h2⟩ := h
        obtain ⟨d', m', _, _, h1', h2'⟩ := g
        rw [h1] at h1'; cases h1'; omega
      · obtain ⟨h1, h2, h3⟩ := h
        simp [h1, h2, h3] at g
  · rcases h with h | h
    · exact noFraud_not_fraud w h g.1
    · exact levyExceeds_not_within w ho h g.2
  · obtain ⟨⟨_, _, hu⟩, o, c, ho', hc, hle⟩ := g
    rcases h with h | h | ⟨_, o', c', h1, h2, h3⟩
    · unfold Entitled at h; unfold Unqualified at hu
      split at h <;> simp_all
    · simp [Unqualified, h.1] at hu
    · rw [ho'] at h1; cases h1
      have e := mistakeCap_unique w hc h2; subst e
      exact absurd hle (Int.not_le.mpr h3)
  · rcases h with h | ⟨h1, h2⟩
    · exact noFraud_not_fraud w h g.1
    · rcases g.2 with g | ⟨g1, b, g2, g3⟩
      · simp [h1] at g
      · rcases h2 with h2 | ⟨b', h2, h3⟩
        · simp [h2] at g1
        · rw [g2] at h2; cases h2; exact absurd h3 (Nat.not_le.mpr g3)
  · obtain ⟨h1, h2⟩ := h
    rcases g.2 with g | g <;> simp_all
  · cases hr : w.denyReason with
    | none => simp [hr] at h
    | some r =>
      cases r <;> simp only [hr] at h g
      · unfold NotDisqualified JustLeave at h; unfold Disqualified at g
        rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
        · rcases g with ⟨g1 | g1, _⟩ | ⟨_, g2, g3⟩
          · simp [h1] at g1
          · simp [h1] at g1
          · rcases h2 with ⟨n, _, _, h3, h4, _⟩ | h2
            · rw [g2] at h3; cases h3; omega
            · exact g3 h2
        · rcases g with ⟨_, g2⟩ | ⟨g1, _⟩
          · exact h2 g2
          · simp [h1] at g1
      · obtain ⟨n, h1, h2⟩ := h
        obtain ⟨n', g1, g2⟩ := g
        rw [h1] at g1; cases g1; omega
      · obtain ⟨l, c, h1, h2, h3⟩ := h
        obtain ⟨⟨l', c', g1, g2, g3⟩, _⟩ := g
        rw [h1] at g1; rw [h2] at g2; cases g1; cases g2
        unfold ByMonths at h3; unfold OverMonths at g3; omega
  · cases hr : w.denyReason with
    | none => simp [hr] at h
    | some r =>
      cases r <;> simp only [hr] at h g
      · rcases h with h | h
        · exact timely_not_late w h g.1
        · have := h.1; simp [g.2.2] at this
      · obtain ⟨l, n, h1, h2, h3⟩ := h
        obtain ⟨l', n', g1, _, g2, g3⟩ := g
        rw [h1] at g1; cases g1; rw [h2] at g2; cases g2; omega

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  program := .subsidy
  measure := .refundFraud
  recipient := none
  reqFact := none
  act := none
  reportDuty := none
  receivedFrom := none
  receivedTo := none
  disposedOn := none
  ordered := none
  grossPaid := none
  legitPaid := none
  levyPct := none
  colluded := none
  banMonths := none
  accruedInBan := none
  tiedToFraud := none
  reportOnly := none
  violations := none
  periodOnly := none
  hiredOn := none
  laidOffOn := none
  ownShareOnly := none
  dailyPaid := none
  dailyCapped := none
  basePay := none
  keptFare := none
  payDays := none
  paidDays := none
  denyReason := none
  insuredDays := none
  leftOn := none
  qualifiedClaimOn := none
  yearExtended := none
  leaveKind := none
  loweredMonths := none
  wageBefore := none
  wageAfter := none
  leaves := none
  claimedLeave := none
  childBornOn := none
  benefitClaimOn := none
  partPaidBefore := none
  extensionReason := none
  eligible := False
  caring := False
  abuse := False
  reliance := False
  procDefect := False
  excusable := False
  specialReason := False
  graveFault := False
  justCause := False

/-! ## 시험: 날짜 경계 -/

example : monthsEnd 20151229 12 = 20161229 := by decide
example : monthsEnd 20160229 12 = 20170228 := by decide
example : monthsEnd 20150831 6 = 20160229 := by decide
example : ByMonths 20151229 12 20161229 := by unfold ByMonths; decide
example : ¬ ByMonths 20151229 12 20161230 := by unfold ByMonths; decide
/-- 말일 뒤 10일까지는 기간 안이라고도 넘겼다고도 하지 않는다. -/
example : ¬ OverMonths 20151229 12 20170108 := by unfold OverMonths; decide
example : OverMonths 20151229 12 20170109 := by unfold OverMonths; decide
/-- 신청기간은 2006. 1. 1. 시작한 휴직부터 12개월이다. -/
example : filingMonths 20051231 = 6 ∧ filingMonths 20060101 = 12 := by decide
example (w : World) : totalDays w [(20190218, 20190317), (20190409, 20190410)] = some 30 := rfl
example (w : World) : reach30 w 0 [(20240325, 20240414), (20240901, 20250810)] = some (20240901, 20250810) := rfl
/-- 말일에서 시작하면 말일에 끝난다. -/
example : monthsEnd 20150630 6 = 20151231 ∧ monthsEnd 20150228 12 = 20160229 := by decide
example : dayBefore 20080101 = 20071231 ∧ dayBefore 20160301 = 20160229 := by decide
/-- 감원방지기간: 2006. 10. 13. 근무 시작이면 2006. 7. 14.~2007. 4. 12.(2010두9600). -/
example : LaidOffInWindow { World.base with hiredOn := some 20061013, laidOffOn := some 20060714 } := ⟨_, _, rfl, rfl, by decide, by decide⟩
example : LaidOffInWindow { World.base with hiredOn := some 20061013, laidOffOn := some 20070412 } := ⟨_, _, rfl, rfl, by decide, by decide⟩
example : ¬ LaidOffInWindow { World.base with hiredOn := some 20061013, laidOffOn := some 20060713 } := by
  simp [LaidOffInWindow, World.base]; decide
example : ¬ LaidOffInWindow { World.base with hiredOn := some 20061013, laidOffOn := some 20070413 } := by
  simp [LaidOffInWindow, World.base]; decide
/-- 2004. 11. 17. 출생이면 2005. 11. 16.까지만 육아휴직이다(2007구합48155). -/
example : leaveEnd { World.base with childBornOn := some 20041117 } (20050913, 20060912) = some 20051116 := by decide
/-- 2009년 전에 시작한 휴직은 출생일을 모르면 종료일을 정하지 않는다. -/
example : leaveEnd World.base (20050913, 20060912) = none := by decide

/-! ## 시험: 반례와 침묵 -/

/-- 아무 사실도 모르는 세계에서는 처분사유가 있다고도 없다고도 나오지 않는다(처분의 종류마다). -/
example (m : Measure) : ¬ Ground { World.base with measure := m } ∧ ¬ NoGround { World.base with measure := m } := by
  cases m <;>
    simp [Ground, NoGround, Fraud, NoFraud, NotSanctionable, TrainedMisreported, Unqualified, Entitled, Deceptive, NoDeceit, Addressee, RefundExceeds,
      BanExceeds, LevyExceeds, Mistaken, MistakeExceeds, MistakeOver, BanRefundOk, BanRefundBad, LaidOffInWindow, World.base]

/-- 요건을 못 갖췄어도 사실대로 적었으면 부정이 아니다(반환은 잘못 지급된 급여로만 할 수 있다). -/
example (w : World) (h : w.act = some .truthful) : ¬ Fraud w := noFraud_not_fraud w (Or.inr (Or.inl (Or.inl h)))

/-- 2008. 12. 30.에 받았으면 추가징수 상한은 100%, 12. 31.이면 500%다. -/
example : LevyCap { World.base with receivedTo := some 20081230 } 100 := Or.inr ⟨_, rfl, by decide, rfl⟩
example : ¬ LevyCap { World.base with receivedFrom := some 20081230 } 500 := by simp [LevyCap, World.base]
example : LevyCap { World.base with receivedFrom := some 20081231 } 500 := Or.inl ⟨_, rfl, by decide, rfl⟩

/-- 구직급여 2배 추가징수는 2020. 8. 27.에 받은 것에는 할 수 없다. -/
example : ¬ LevyWithin
    { World.base with
      program := .jobseek
      levyPct := some 200
      receivedFrom := some 20200827
      receivedTo := some 20200827
      colluded := some false } := by
  simp [LevyWithin, LevyCap, World.base]

/-- 수탁자여도 개정 전 제35조가 적용된다는 사실이 없으면 처분사유가 없다고 하지 않는다. -/
example : ¬ NoGround { World.base with measure := .withhold, recipient := some .contractor } := by
  simp [NoGround, NoFraud, Entitled, NoDeceit, NotSanctionable, TrainedMisreported, BanExceeds, World.base]
/-- 훈련비용을 잘못 지급된 급여로 돌려받는 처분에까지 사유가 없다고 하지는 않는다. -/
example : ¬ NoGround { World.base with measure := .refundMistake, program := .training, reqFact := some .trainedMisreported } := by
  simp [NoGround, Entitled, Unqualified, MistakeExceeds, World.base]
/-- 자기 이름으로 지원받은 사업주는 개정 전 제35조의 대상이다. -/
example : ¬ NotSanctionable { World.base with recipient := some .self, art35Old := some true } := by
  simp [NotSanctionable, World.base]
/-- 평균임금이 통상임금보다 적은데 평균임금이나 기준임금, 장관이 정하는 바로 셈한 임금을 쓰면 옳지 않다. -/
example (b : BaseWage) (h : b ≠ .ordinary) : ¬ BaseWageRight { World.base with avgBelowOrdinary := some true, baseWage := some b } := by
  simp [BaseWageRight, World.base, h]
/-- 받으려 한 자에게는 반환을 명할 수 없다. -/
example (w : World) (h : w.recipient = some .applicant) (hm : w.measure = .refundFraud) : ¬ Fraud w := by
  simp [Fraud, Addressee, h, hm]

end VJK.Labor.EmploymentInsurance

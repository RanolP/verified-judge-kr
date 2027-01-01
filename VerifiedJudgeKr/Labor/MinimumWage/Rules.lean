import VerifiedJudgeKr.Basic

/-!
# 최저임금: 최저임금법 제5조·제6조·제28조, 같은 법 시행령 제5조·제5조의2·제5조의3 (명제 규칙)

조문 원문은 싣지 않는다. 조문 위치와 공포번호·시행일만 적는다. 무엇을 보고 확인했는지는 `docs/minwage6/versions.md`에 있다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것. 판결문이 말하지 않으면 `none`이다.
2. **평가적 원시 술어**(`World`의 `Prop` 필드): 근로자성, 최저임금법 회피가 주된 목적이라는 판단 등.
   판례 파일에서는 `Assessments`에만 쓸 수 있고, **그 쟁점에서 다툰 판단이면 받지 않는다**(순환).
3. **법령 규칙**(`def`): 조문을 옮긴 명제. 판례 법리에서 온 것은 `[법리]`로 표시한다.

긍정과 부정을 짝으로 따로 정의했다(`BelowMin`과 `MeetsMin`, `ItemCounts`와 `ItemExcluded` 등). 판결문이 말하지 않은
사실(`none`)에서는 어느 쪽도 서지 않는다. 부정 결론을 `¬`로 받으면 `none`에서 증명되어 버리기 때문이다.

## 다루지 않는 것

통상임금·연장근로수당의 산정, 임금 미지급의 처벌(근로기준법 제36조·제43조), 최저임금의 결정·고시 절차(제8조~제10조),
적용 제외 인가(제7조), 취업규칙 변경 특례(제6조의2), 과태료(제31조), 법률 제7563호 부칙 제3항(주 40시간제 전환 보전),
도급제 등의 최저임금액을 따로 정하는 경우(제5조 제3항, 시행령 제4조; 2004다48836), 종전 임금 저하(제6조 제2항)와 그 벌칙,
제28조 제2항·제3항, 양벌규정, 직상 수급인(제6조 제9항), 연소자·유해작업의 다른 기준근로시간.
수습·감시단속 감액은 비율을 계산하지 않는다(`RateIs`).
-/

namespace VJK.Labor.MinimumWage

/-! ## 원자 사실의 어휘 -/

/-- 택시 특례조항(제6조 제5항)의 시행일이 다른 지역 구분(법률 제8818호 부칙, 법률 제8964호 부칙 제1항 단서). -/
inductive Region
  /-- 특별시·광역시(광역시 안의 군을 포함한다). -/
  | metro
  /-- 제주특별자치도와 시 지역. -/
  | city
  /-- 그 밖의 지역(도의 군). -/
  | county
  deriving Repr, DecidableEq

/-- 산입 범위와 시간급 환산이 2019. 1. 1.에 바뀌었다(법률 제15666호, 대통령령 제29469호, 고용노동부령 제240호). -/
inductive Era
  /-- 2018. 12. 31.까지. -/
  | old
  /-- 2019. 1. 1.부터. -/
  | new
  deriving Repr, DecidableEq

/-- 임금 항목의 내용(사실). 명칭이 아니라 판결문이 인정한 지급 조건으로 고른다. -/
inductive Nature
  /-- 소정근로에 대한 기본급·고정급. -/
  | base
  /-- 근속기간에 따라 일률로 정한 금액을 매월 주되 결근일수만큼 일할 공제하는 수당. -/
  | tenure
  /-- 근로기준법 제55조(제1항)의 유급휴일(주휴일)에 대한 임금. -/
  | weeklyHoliday
  /-- 연장·휴일근로에 대한 임금, 연장·야간·휴일근로의 가산임금. -/
  | overtime
  /-- 주휴일이 아닌 유급휴일에 대한 임금. -/
  | otherHoliday
  /-- 연차 유급휴가 미사용수당. -/
  | unusedLeave
  /-- 1개월을 넘는 기간의 사유로 산정하는 상여금·장려가급·능률수당·근속수당·정근수당. -/
  | longBonus
  /-- 식비·숙박비·교통비 등 생활 보조·복리후생 성질의 임금을 통화로 준 것. -/
  | welfareCash
  /-- 생활 보조·복리후생 성질의 임금을 통화 아닌 것으로 준 것. -/
  | welfareKind
  /-- 생산고에 따른 임금(택시의 초과운송수입금, 도급제 임금). 사납금을 내고 남은 초과운송수입금이 여기에 든다는 것은
  [법리 fare_is_output]이다(2016다9261 s19, 2017다33759 s27, 2016다2451). -/
  | output
  deriving Repr, DecidableEq

/-- 임금 항목 하나(사실). -/
structure Pay where
  /-- 항목의 내용. -/
  nature : Nature
  /-- 매월 1회 이상 정기적으로 지급하는지. 판결문에 없으면 `none`. -/
  monthly : Option Bool
  /-- 단체협약·취업규칙·근로계약에 지급 조건과 지급률이 정해져 있는지(시행령 제5조의3). 없으면 `none`. -/
  preset : Option Bool
  deriving Repr, DecidableEq

/-- 임금을 정한 단위기간. -/
inductive PayUnit
  | hour | day | week | month
  /-- 생산고·도급제 임금의 산정기간(시행령 제5조 제2항). 이때 시간 수는 그 기간의 총근로시간이다. -/
  | output
  deriving Repr, DecidableEq

/-- 비교대상 임금(최저임금에 산입되는 임금)의 한 부분(사실). 시간은 분으로 적는다. -/
structure Counted where
  unit : PayUnit
  /-- 그 단위기간의 비교대상 임금액(원). -/
  amount : Nat
  /-- 그 단위기간의 소정근로시간(분). 기준근로시간(1일 8시간·1주 40시간)을 넘는 약정 시간은 넣지 않는다([법리 beyond_not_payable] 2018도965, 2020다300299 s37).
  `output`이면 총근로시간. -/
  schedMin : Nat
  /-- 그 단위기간의 유급 주휴시간(분). 일급·시급이면 0. -/
  holidayMin : Nat
  deriving Repr, DecidableEq

/-- 기본임금을 정하지 않고 법정수당까지 합쳐 월급여액을 정하면서 그 대상이 된 근로시간 수를 정한 정액급 포괄임금(사실).
기본임금을 따로 정한 정액수당 포괄임금은 여기 들지 않고 `Wage.parts`로 적는다(2020다300299). 시간은 분, 1개월 기준. -/
structure LumpSum where
  /-- 월급여액. -/
  amount : Nat
  /-- 소정근로시간(기준근로시간 범위 안). -/
  schedMin : Nat
  /-- 유급 주휴시간. -/
  holidayMin : Nat
  /-- 가산율을 반영한 연장·야간·휴일근로시간. -/
  weightedOverMin : Nat
  deriving Repr, DecidableEq

/-- 지급된 임금의 모양(사실). -/
inductive Wage
  /-- 비교대상 임금의 전부. 빈 목록은 비교대상 임금이 전혀 없다고 인정한 것이다. -/
  | parts (cs : List Counted)
  /-- 정액급 포괄임금(다른 비교대상 임금 항목이 없다). -/
  | lump (l : LumpSum)
  deriving Repr, DecidableEq

/-- 어떤 시간이 문제 되는지(사실). 최저임금액 이상을 지급해야 하는 시간인지는 규칙이 정한다. -/
inductive HourKind
  /-- 1일 8시간·1주 40시간 안에서 노사가 정한 근로시간 가운데 실제로 근로한 시간. -/
  | scheduled
  /-- 노사가 정했거나 실제로 근로한 시간 가운데 1일 8시간 또는 1주 40시간을 넘는 부분. -/
  | beyondStatutory
  /-- 유급 주휴시간. -/
  | weeklyHoliday
  /-- 근로기준법에 따른 연차 유급휴가 등 법령이 유급으로 정한 휴가로 근로하지 않은 소정근로시간. -/
  | statutoryPaid
  /-- 약정 유급휴일, 또는 휴가일·결근일을 근로계약·취업규칙·단체협약으로 유급 처리한 시간. -/
  | contractualPaid
  /-- 노사가 월 소정근로일수로 정한 날수(만근일)를 넘겨 근로한 날의 시간. -/
  | extraDay
  /-- 근로자 사정이나 사용자의 정당한 이유로 근로하지 않은 소정근로시간(제6조 제6항). -/
  | absent
  deriving Repr, DecidableEq

/-- 최저임금 차액을 받지 않기로 한 약정의 모양(사실). -/
inductive Waiver
  /-- 최저임금액에 미치지 못하는 금액을 임금으로 정한 근로계약(제6조 제3항). -/
  | contractBelow
  /-- 산입되지 않는 임금을 산입해 미달 부분을 메우기로 한 약정. -/
  | coverByExcluded
  /-- 이미 생긴 차액 청구권을 노동조합이 개별 동의·수권 없이 포기·유예한 단체협약·노사합의. -/
  | unionWaivesAccrued
  /-- 아직 생기지 않은 차액 채권을 근로자가 미리 포기하거나 그에 관해 소를 제기하지 않기로 한 약정. -/
  | advanceWaiver
  deriving Repr, DecidableEq

/-- 단체협약에 따라 임금에서 공제한 것(사실). -/
inductive Deduction
  /-- 운송수입금 전액관리제에서 기준 운송수입금에 못 미친 금액. -/
  | quotaShortfall
  /-- 그 밖의 공제. -/
  | other
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다. -/
structure World where
  -- 시기와 적용 법령
  /-- 문제 된 근로 기간의 첫날. -/
  workFrom : Option Date
  /-- 문제 된 근로 기간의 마지막 날. -/
  workTo : Option Date
  /-- 판결문이 문제 된 기간 전부에 적용한 산입·환산 규정이 2019. 1. 1. 전 것인지 그 뒤 것인지
  (판결문이 "구 최저임금법(…개정되기 전의 것)"이라고 적고 적용한 것). -/
  statedEra : Option Era
  /-- 일반택시운송사업에서 운전업무에 종사하는 근로자다. -/
  taxi : Option Bool
  /-- 사업장 소재지의 구분. -/
  region : Option Region
  -- 산입 범위
  /-- 산입 여부가 문제 된 임금 항목. -/
  item : Option Pay
  -- 금액 비교
  /-- 비교에 쓰는 임금. 일부만 알면 `none`이다. -/
  wage : Option Wage
  /-- 근로자가 받은 것이 사납금을 내고 남은 초과운송수입금뿐이고 사용자에게서 따로 받은 임금이 없다.
  초과운송수입금이 생산고에 따른 임금이라는 것은 [법리 fare_is_output]이다. -/
  onlyOutput : Option Bool
  /-- 문제 된 기간에 그 근로자에게 적용할 시간급 최저임금액으로 판결문이 적은 금액(감액이 있으면 감액한 뒤의 금액). -/
  statedRate : Option Nat
  -- 소정근로시간 합의
  /-- 정액사납금제(운송수입금 중 일정액만 회사에 내고 나머지를 근로자가 갖는 방식)다. -/
  fixedQuota : Option Bool
  /-- 문제 된 합의가 기존 소정근로시간을 줄였다. -/
  shortened : Option Bool
  /-- 택시 특례조항이 시행된 뒤에 (신설 회사나 새 근무형태의) 소정근로시간을 처음 정했다. -/
  firstSetAfter : Option Bool
  /-- 실제 근무형태나 운행시간의 변경이 없었다. -/
  noRealChange : Option Bool
  /-- 효력이 문제 된 합의 전의 마지막 **유효한** 단체협약·취업규칙이 **그 근무형태에 관하여** 정한 1일 근로시간(분).
  종전 정함도 무효라고 했거나 그 효력을 다퉜으면 적지 않는다. -/
  priorDayMin : Option Nat
  /-- 위 단체협약·취업규칙이 정한 1주 근로시간(분). -/
  priorWeekMin : Option Nat
  /-- 종전 단체협약에 일정 시간을 연장근로로 간주하는 합의가 있었다. -/
  deemedPrior : Option Bool
  /-- 새 단체협약이 연장근로시간에 관한 종전 간주 합의를 유지했다. 연장근로시간을 약정하지 않았으면 `some false`. -/
  deemedKept : Option Bool
  /-- 법원(또는 원심)이 적용된다고 한 1일 소정근로시간(분). 규칙이 낸 값과 맞는지 견주는 데만 쓴다. -/
  assertedDayMin : Option Nat
  /-- 같은 뜻의 1주 소정근로시간(분). -/
  assertedWeekMin : Option Nat
  /-- 문제 된 시간의 종류. -/
  hourKind : Option HourKind
  -- 약정
  /-- 차액을 받지 않기로 한 약정의 모양. -/
  waiver : Option Waiver
  /-- 단체협약에 따른 공제의 종류. -/
  deduction : Option Deduction
  -- 주휴시간
  /-- 1일 소정근로시간(분). -/
  shiftMin : Option Nat
  /-- 1년의 소정근로일 수. -/
  yearShifts : Option Nat
  /-- (원심이) 적용한 유급 주휴시간(분). -/
  assertedHolidayMin : Option Nat
  /-- 문제 된 근무형태에 관해 소정근로시간을 정한 유효한 종전 단체협약·취업규칙이 없다. 정한 적이 없으면 사실이고,
  있던 정함이 무효여서 없는 것이면 다른 쟁점에서 끝난 판단이므로 `Assessments`로 받는다. -/
  noPrior : Option Bool
  -- 도급인
  /-- 도급인이 도급계약 체결 때 인건비 단가를 최저임금액보다 낮게 정했거나 기간 중에 그보다 낮췄고(제6조 제8항),
  그 때문에 수급인이 최저임금액에 미치지 못하는 임금을 지급했다. -/
  lowUnitPrice : Option Bool
  -- 평가적 원시 술어
  /-- [평가] 근로기준법의 근로자다(최저임금법 제2조). -/
  worker : Prop
  /-- [평가] 합의한 당사자들의 주된 목적이 최저임금법의 적용을 회피하는 것이었다. -/
  evadePurpose : Prop
  /-- [평가] 합의한 소정근로시간과 실제 근로시간 사이에 상당한 불일치가 있다. -/
  mismatch : Prop
  /-- [평가] 소정근로시간의 정함이 형식에 불과하다. -/
  sham : Prop
  /-- [평가] 차액 지급의무의 존부·범위에 관하여 다툴 만한 근거가 있다. -/
  disputable : Prop
  /-- [평가] 최저임금액에 미달하는 임금을 지급한다는 인식이 있다(고의). -/
  knew : Prop
  -- 2027-01에 더한 필드. 모르면 none(평가는 False)이다.
  /-- 원심이 단축 합의가 탈법행위인지 판단하면서, 종전 소정근로시간에 주휴시간을 더한 시간으로 최저임금 준수 여부를 견주었다. -/
  evasionTestHoliday : Option Bool := none
  /-- 다투지 않은 노사 합의가 정한 1주 소정근로시간(분). 기준근로시간 안인지는 묻지 않는다. -/
  agreedWeekMin : Option Nat := none
  /-- (원심이) 적용한 월 소정근로시간. 0.1시간 단위(191.2시간이면 1912). -/
  assertedMonthDeci : Option Nat := none
  /-- 기본급 없이 판매액·생산고에 비율을 곱해 임금을 정했다(수당은 있을 수 있다). -/
  commissionOnly : Option Bool := none
  /-- 근로계약에서 정한 임금산정 기준기간(개월). 월급제이면 1. -/
  payTermMonths : Option Nat := none
  /-- 퇴직 전에 실제로 지급된(종전 기준의) 임금으로 계산한 퇴직금(원). -/
  severanceByPaid : Option Nat := none
  /-- 같은 기간의 임금을 최저임금법에 따라 지급되어야 할 금액으로 하여 계산한 퇴직금(원). -/
  severanceByLaw : Option Nat := none
  /-- 원심이 형평 등을 이유로 위 금액의 몇 %만 인정했는지. 줄이지 않았으면 100. -/
  severancePct : Option Nat := none
  /-- [평가] 근로시간의 파악이 어렵다(시행령 제4조). -/
  hoursUnclear : Prop := False
  /-- [평가] 법리가 "특별한 사정이 없는 한"이라고 남겨 둔 예외 사정이 있다. 판결문이 그런 사정을 말하지 않았다는 것만으로
  없다고 적지 않는다. 그 단서가 붙은 법리의 목표는 `¬ w.special → …`로 적는다. -/
  special : Prop := False
  /-- 그 사용자와 근로계약을 맺고(고용되어) 임금을 받기로 하고 그 사업장에서 일했다. 근로자인지를 다툰 사건에서는 적지 않는다
  (그때는 계약의 이름이 아니라 실질로 정한다). -/
  employed : Option Bool := none
  /-- 단체협약·임금협정이 정한 월 만근일수와 2월의 만근일수. -/
  fullDays : Option (Nat × Nat) := none
  /-- 원심이 퇴직금을 줄인 이유가 법 시행 전후 퇴직자들 사이의 형평, 납입한 운송수입금의 액수 같은 사정이다. -/
  cutForEquity : Option Bool := none

/-! ## 적용 시기 -/

/-- 택시 특례조항의 시행일: 법률 제8818호 부칙, 법률 제8964호 부칙 제1항 단서. -/
def taxiFrom : Region → Date
  | .metro => 20090701
  | .city => 20100701
  | .county => 20120701

/-- 택시 특례조항(제6조 제5항)이 문제 된 근로 기간 전부에 적용된다. -/
def TaxiRule (w : World) : Prop :=
  w.taxi = some true ∧ ∃ r f, w.region = some r ∧ w.workFrom = some f ∧ taxiFrom r ≤ f

/-- 특례조항이 적용되지 않는다: 택시운전근로자가 아니거나, 근로 기간 전부가 시행일 전이다. -/
def NoTaxiRule (w : World) : Prop :=
  w.taxi = some false ∨ ∃ r t, w.region = some r ∧ w.workTo = some t ∧ t < taxiFrom r

/-- 문제 된 근로 기간 전부에 `e` 시기의 산입·환산 규정이 적용된다. 근로 기간의 날짜로 정하거나 판결문이 적은 적용 법령을 쓴다.
2019. 1. 1.을 걸치는 기간은 날짜로는 어느 쪽도 서지 않는다(쟁점을 나누어야 한다). -/
def EraIs (w : World) (e : Era) : Prop :=
  match e with
  | .old => (∃ t, w.workTo = some t ∧ t < 20190101) ∨ w.statedEra = some .old
  | .new => (∃ f, w.workFrom = some f ∧ 20190101 ≤ f) ∨ w.statedEra = some .new

/-! ## 산입 범위: 제6조 제4항·제5항 -/

/-- 산입하지 않는 비율(시간급 최저임금 월 환산액에 대한 백분율): 상여금 등(제6조 제4항 제2호)과 통화 복리후생비
(같은 항 제3호 나목). 법률 제15666호 본문은 2019년분, 부칙 제2조가 2020년부터의 비율을 정한다. -/
def excludedPercent (year : Nat) : Option (Nat × Nat) :=
  if year < 2019 then none
  else if year = 2019 then some (25, 7)
  else if year = 2020 then some (20, 5)
  else if year = 2021 then some (15, 3)
  else if year = 2022 then some (10, 2)
  else if year = 2023 then some (5, 1)
  else some (0, 0)

/-- 2019. 1. 1.부터 월 지급액 중 산입되는 금액: 월 환산액의 `pct`%를 넘는 부분.
월 환산액은 시간급 × 1개월 최저임금 적용기준 시간 수(시행령 제5조의2, 주휴시간 포함). 원 미만은 다루지 않는다. -/
def countedPart (pct rate monthMin amount : Nat) : Nat :=
  amount - rate * monthMin * pct / (60 * 100)

/-- 산입 여부의 답. `partly`는 월 환산액의 일정 비율을 넘는 부분만 산입한다는 것이다. -/
inductive Treat
  | full | partly | excluded | unknown
  deriving Repr, DecidableEq

/-- 매월 1회 이상 정기적으로 지급하는 임금이면 `yes`, 아니면 산입하지 않는다. -/
def ifMonthly (p : Pay) (yes : Treat) : Treat :=
  match p.monthly with
  | some true => yes
  | some false => .excluded
  | none => .unknown

/-- 일반 근로자의 산입 범위.
* 2018. 12. 31.까지: 구 제6조 제4항 제1호(매월 1회 이상 정기 지급이 아닌 것)·제2호(소정근로 외)·제3호(생활 보조·복리후생)와
  구 시행규칙 제2조 별표 1. 별표 원문은 자료에 없어 판결문의 인용으로 확인했다.
* 2019. 1. 1.부터: 제6조 제4항, 시행규칙 제2조.
* 매월 정기적으로 주는 근속수당은 산입한다([법리 tenure_counts] 2006다64245 s11).
* 주휴수당은 두 시기 모두 산입한다. [법리 weekly_holiday_counts] 구법 아래에서 2006다64245, 2014다44673, 2018도965. 2019년부터는 시행규칙 제2조 제1항 제3호의 괄호.
* 주휴일이 아닌 유급휴일의 임금은 2019년부터 산입하지 않는다(시행규칙 제2조 제1항 제3호). 구 별표 1의 문언은 확인하지 못해 답을 내지 않는다.
* `.partly`는 2023년까지다. 2024년부터는 비율이 0이라 전부 산입한다(`Settled`).
* 생산고에 따른 임금은 특례조항이 없는 한 산입한다(시행령 제5조 제2항이 환산을 정한다). -/
def treatGeneral (e : Era) (p : Pay) : Treat :=
  match p.nature with
  | .base | .tenure | .weeklyHoliday => ifMonthly p .full
  | .output => ifMonthly p .full
  | .overtime | .unusedLeave => .excluded
  | .otherHoliday => match e with
    | .old => .unknown
    | .new => .excluded
  | .longBonus => match e with
    | .old => .excluded
    | .new => ifMonthly p .partly
  | .welfareCash => match e with
    | .old => .excluded
    | .new => ifMonthly p .partly
  | .welfareKind => .excluded

/-- 택시운전근로자의 산입 범위: 제6조 제5항, 시행령 제5조의3(대통령령 제29469호 전에는 제5조의2).
생산고에 따른 임금은 빼고, 지급 조건과 지급률이 정해져 매월 1회 이상 주는 임금만 산입하며,
소정근로 외의 임금과 생활 보조·복리후생 임금은 뺀다. 2019. 1. 1. 개정으로 내용이 달라지지 않았다. -/
def treatTaxi (p : Pay) : Treat :=
  match p.nature with
  | .output | .overtime | .otherHoliday | .unusedLeave | .welfareCash | .welfareKind => .excluded
  | .base | .tenure | .weeklyHoliday | .longBonus =>
    match p.preset with
    | some true => ifMonthly p .full
    | some false => .excluded
    | none => match p.monthly with
      | some false => .excluded
      | _ => .unknown

/-- 일부 산입(`.partly`)은 비율이 0이 되는 2024. 1. 1.(법률 제15666호 부칙 제2조)부터 전부 산입으로 바뀐다. -/
def Settled (w : World) (raw t : Treat) : Prop :=
  match raw with
  | .partly => (t = .partly ∧ ∃ d, w.workTo = some d ∧ d < 20240101) ∨
      (t = .full ∧ ∃ d, w.workFrom = some d ∧ 20240101 ≤ d)
  | x => x = t

/-- 문제 된 항목의 산입 여부가 `t`다. 특례조항의 적용 여부나 시기를 몰라도 어느 규정으로든 답이 같으면 그 답이다. -/
def ItemTreated (w : World) (t : Treat) : Prop :=
  ∃ p, w.item = some p ∧
    ((TaxiRule w ∧ treatTaxi p = t) ∨ (NoTaxiRule w ∧ ∃ e, EraIs w e ∧ Settled w (treatGeneral e p) t) ∨
     ((t = .full ∨ t = .excluded) ∧ treatTaxi p = t ∧ ∀ e, treatGeneral e p = t))

/-- 문제 된 항목은 비교대상 임금에 전부 산입된다. -/
def ItemCounts (w : World) : Prop := ItemTreated w .full

/-- 문제 된 항목은 비교대상 임금에 산입되지 않는다. -/
def ItemExcluded (w : World) : Prop := ItemTreated w .excluded

/-! ## 시간급 환산과 비교: 제5조의2, 시행령 제5조 -/

/-- 분수(금액/시간). `den`이 0이면 값을 정하지 않은 것으로 본다. -/
structure Frac where
  num : Nat
  den : Nat
  deriving Repr, DecidableEq

def Frac.add (a b : Frac) : Frac := ⟨a.num * b.den + b.num * a.den, a.den * b.den⟩

/-- 나누는 시간 수(분).
* 일급은 1일의 소정근로시간, 생산고 임금은 산정기간의 총근로시간(시행령 제5조 제1항 제1호·제2항).
* 주급·월급은 2018. 12. 31.까지 소정근로시간만([법리 old_divisor] 2006다64245, 2014다44673: 주휴시간을 더하지 않는다),
  2019. 1. 1.부터 소정근로시간에 유급 주휴시간을 더한 시간(대통령령 제29469호 시행령 제5조 제1항 제2호·제3호). -/
def divisor (e : Era) (c : Counted) : Nat :=
  match c.unit, e with
  | .week, .new | .month, .new => c.schedMin + c.holidayMin
  | _, _ => c.schedMin

/-- 1주의 시간(분)을 1년 평균 1개월의 시간으로 바꾼다: ×365÷7÷12(시행령 제5조 제1항 제3호). -/
def weekToMonth (weekMin : Nat) : Frac := ⟨weekMin * 365, 84⟩

/-- 한 부분의 시간급. -/
def hourlyOf (e : Era) (c : Counted) : Frac := ⟨c.amount * 60, divisor e c⟩

/-- 비교대상 임금의 시간급: 부분마다 환산해 더한다(시행령 제5조 제3항). -/
def hourlySum (e : Era) (cs : List Counted) : Frac :=
  cs.foldl (fun a c => a.add (hourlyOf e c)) ⟨0, 1⟩

/-- [법리 lump_sum] 정액급 포괄임금의 시간급(2018도965, 2020다300299): 월급여액에 (소정+주휴)/(소정+주휴+가산 반영 연장 등)을 곱해
비교대상 임금을 구하고, 그 시기의 나누는 시간 수로 나눈다. 판결들은 "특별한 사정이 없는 한"이라고 하고, 2020다300299는 월급여액 밖에
비교대상 임금이나 통상임금에 들 다른 항목이 없는 경우라고 한정한다(`Wage.lump`를 받을 때 그 경우인지 본다). 판결은 2018. 12. 31.까지의 기간에 관한 것이고,
2019. 1. 1.부터는 시행령 개정에 맞춰 나누는 시간에 주휴시간을 더했다(판결로 확인하지 못했다). -/
def hourlyLump (e : Era) (l : LumpSum) : Frac :=
  ⟨l.amount * (l.schedMin + l.holidayMin) * 60,
   (l.schedMin + l.holidayMin + l.weightedOverMin) *
    (match e with | .old => l.schedMin | .new => l.schedMin + l.holidayMin)⟩

/-- 연도별 시간급 최저임금액. 고시 원문은 자료에 없다. 판결문에 적힌 금액으로 확인한 해만 넣었다
(출처는 `docs/minwage6/versions.md`). 2007년부터 효력 기간이 1. 1.~12. 31.이고, 2005. 8. 31.까지는 9. 1.~다음 해 8. 31.이다.
2005. 9. 1.~2006. 12. 31.의 금액은 법률 제7563호 부칙 제2항에 따라 하나다. -/
def minRate (d : Date) : Option Nat :=
  if d < 19990901 then none
  else if d < 20000901 then some 1600
  else if d < 20010901 then some 1865
  else if d < 20020901 then some 2100
  else if d < 20030901 then some 2275
  else if d < 20040901 then some 2510
  else if d < 20050901 then some 2840
  else if d < 20070101 then some 3100
  else match d.year with
    | 2007 => some 3480 | 2008 => some 3770 | 2009 => some 4000 | 2010 => some 4110
    | 2011 => some 4320 | 2012 => some 4580 | 2013 => some 4860 | 2014 => some 5210
    | 2015 => some 5580 | 2016 => some 6030 | 2017 => some 6470 | 2018 => some 7530
    | 2019 => some 8350 | 2020 => some 8590 | 2021 => some 8720 | 2022 => some 9160
    | _ => none

/-- 적용할 시간급 최저임금액이 `r`이다. 근로 기간이 한 해 안에 있으면(2006. 12. 31.까지는 같은 고시 기간 안에)
고시 금액, 아니면 판결문이 적은 금액. 수습·감시단속 감액은 계산하지 않는다. 판결문이 감액 대상이라고 하거나 감액한 금액을
적었으면 그 금액만 `statedRate`로 받고 고시 금액은 쓰지 않는다(판례 파일을 옮길 때 지킬 조건이다. 이 정의가 막지는 않는다).
그래서 `BelowMin`은 감액 사유가 없다는 것까지 말하지 않는다. -/
def RateIs (w : World) (r : Nat) : Prop :=
  (∃ f t, w.workFrom = some f ∧ w.workTo = some t ∧ f ≤ t ∧
    (f.year = t.year ∨ t < 20070101) ∧ minRate f = some r ∧ minRate t = some r) ∨ w.statedRate = some r

/-- 임금의 시간급. -/
def hourly (e : Era) : Wage → Frac
  | .parts cs => hourlySum e cs
  | .lump l => hourlyLump e l

/-- 비교대상 임금이 전혀 없다. 그렇게 인정되었거나, 받은 임금이 생산고 임금뿐인데 특례조항이 적용되어 그것을 산입하지 않는다. -/
def NoCountable (w : World) : Prop :=
  w.wage = some (.parts []) ∨ (w.onlyOutput = some true ∧ TaxiRule w)

/-- 비교대상 임금이 최저임금액에 미달한다(제6조 제1항). 비교대상 임금이 전혀 없으면 최저임금액을 몰라도 미달한다. -/
def BelowMin (w : World) : Prop :=
  NoCountable w ∨
  ∃ g e r, w.wage = some g ∧ EraIs w e ∧ RateIs w r ∧ 0 < (hourly e g).den ∧ (hourly e g).num < r * (hourly e g).den

/-- 비교대상 임금이 최저임금액 이상이다. -/
def MeetsMin (w : World) : Prop :=
  w.wage ≠ some (.parts []) ∧
  ∃ g e r, w.wage = some g ∧ EraIs w e ∧ RateIs w r ∧ 0 < (hourly e g).den ∧ r * (hourly e g).den ≤ (hourly e g).num

/-- 최저임금의 적용을 받는 근로자다: 최저임금법 제2조, 근로기준법 제2조 제1항 제1호(임금을 목적으로 사업이나 사업장에 근로를
제공하는 사람). 다투지 않는 고용 사실(`employed`)이 있으면 그 문언에 바로 들고, 다툰 사건에서는 법원의 평가(`worker`)를 받는다. -/
def IsWorker (w : World) : Prop := w.employed = some true ∨ w.worker

/-- 사용자는 최저임금액과의 차액을 지급할 의무가 있다: 제6조 제1항·제3항. 근로자이고 미달하면 선다.
제3조·제7조의 적용 제외와 제6조 제6항(근로하지 않은 시간)은 판결문이 말하지 않으면 전제할 수 없어 요건에 넣지 않았다.
따라서 `OwesGap`은 그런 사유가 없다는 것까지 말하지 않는다. -/
def OwesGap (w : World) : Prop := IsWorker w ∧ BelowMin w

/-! ## 최저임금액 이상을 지급해야 하는 시간 -/

/-- 그 시간은 최저임금액 이상의 임금을 지급해야 하는 시간이다.
소정근로시간(제6조 제4항·제5항의 문언), 유급 주휴시간([법리 holiday_payable] 2021다246545, 2021다225074 s109),
법령에 따라 임금을 지급해야 하는 시간([법리 statutory_paid] 2023다223744). -/
def HourPayable (w : World) : Prop :=
  w.hourKind = some .scheduled ∨ w.hourKind = some .weeklyHoliday ∨ w.hourKind = some .statutoryPaid

/-- 그 시간은 최저임금액 이상의 임금을 지급해야 하는 시간이 아니다.
[법리 beyond_not_payable] 1일 8시간·1주 40시간을 넘는 부분은 소정근로시간이 아니다(2023다223744, 2022다257238. 격일제도 같다, 2024다229794; 근로기준법 제2조 제1항
제8호·제50조). 약정으로만 유급 처리한 시간([법리 contractual_paid_not] 2023다223744)과 소정근로일이 아닌 날의 근로시간
([법리 extra_day_not] 2021다304779)도 같다. 노사가 정한 만근일수를 월 소정근로일수로 보는 것은 [법리 full_days]다. 판결들은 여기에 "특별한 사정이 없는 한"이라는 단서를 두므로 `w.special`이 없을 것을 요구한다.
근로자 사정 등으로 근로하지 않은 시간은 제6조 제6항에 따른다. -/
def HourNotPayable (w : World) : Prop :=
  ((w.hourKind = some .beyondStatutory ∨ w.hourKind = some .contractualPaid ∨ w.hourKind = some .extraDay) ∧ ¬ w.special) ∨
    w.hourKind = some .absent

/-! ## 소정근로시간 합의의 효력 -/

/-- 소정근로시간 합의가 무효다.
[법리 clause_void_cut, clause_void_mismatch, clause_void_first] 정함이 형식에 불과하거나(2016다2451), 정액사납금제에서 주된 목적이 최저임금법 적용의 회피이고
① 실제 근무형태·운행시간의 변경 없이 소정근로시간만 줄였거나(2016다2451)
② 단축했거나 특례조항 시행 뒤 처음 정한 소정근로시간과 실제 근로시간 사이에 상당한 불일치가 있다
(2023다279402; 처음 정한 경우는 2023다206138).
2016다2451은 노동관계 강행법규를 잠탈할 의도로 정한 경우 일반을 무효로 하지만, 정액사납금제의 경우만 옮겼다.
`¬ ClauseVoid`는 목표로 쓰지 않는다. 판결문이 말하지 않은 세계에서도 서기 때문이다. -/
def ClauseVoid (w : World) : Prop :=
  w.sham ∨ (w.fixedQuota = some true ∧ w.evadePurpose ∧
    ((w.shortened = some true ∧ w.noRealChange = some true) ∨
     ((w.shortened = some true ∨ w.firstSetAfter = some true) ∧ w.mismatch)))

/-- 합의가 무효일 때 적용할 1일 소정근로시간(분)의 상한이자 원칙.
[법리 fallback_prior] 종전의 유효한 단체협약·취업규칙이 그 근무형태에 관하여 정한 시간이 적용됨이 원칙이고(예외는 `w.special`로
`HoursConfirmed`·`HoursWrong`에서 뺀다), [법리 fallback_cap] 1일 8시간을 넘으면 8시간으로 제한된다(2021다225074, 2024다229794). 종전 정함이 없으면 법원이 당사자의 의사를 보충해 정하므로(2023다206138) 규칙은 값을 내지 않는다. -/
def fallbackDayMin (w : World) : Option Nat := w.priorDayMin.map (min 480)

/-- 같은 법리의 1주 시간. 40시간으로 제한된다(2021다225074, 2023다223744). -/
def fallbackWeekMin (w : World) : Option Nat := w.priorWeekMin.map (min 2400)

/-- 법원이 적용한 소정근로시간이 규칙의 값과 같다(1일 또는 1주). -/
def HoursConfirmed (w : World) : Prop :=
  ClauseVoid w ∧ ¬ w.special ∧ ((∃ m, fallbackDayMin w = some m ∧ w.assertedDayMin = some m) ∨
    (∃ m, fallbackWeekMin w = some m ∧ w.assertedWeekMin = some m))

/-- (원심이) 적용한 소정근로시간이 규칙의 값보다 길다. 1일 시간이 규칙의 값보다 짧은 것은 1주 40시간의 제한 때문일 수
있으므로 틀렸다고 보지 않는다. -/
def HoursWrong (w : World) : Prop :=
  ClauseVoid w ∧ ¬ w.special ∧ ((∃ m a, fallbackDayMin w = some m ∧ w.assertedDayMin = some a ∧ m < a) ∨
    (∃ m a, fallbackWeekMin w = some m ∧ w.assertedWeekMin = some a ∧ m < a))

/-- 종전 단체협약의 간주근로시간 합의(있었더라도)가 그대로 적용되지 않는다.
[법리 deemed_not_revived] 새 단체협약이 간주 합의를 유지하지 않았으면, 단축 합의가 무효여도 종전 간주 합의가 되살아나지 않는다
(2022다291153 s24·s29, 2021다225074 s53·s58). "그러한 사정만으로", "다른 특별한 사정이 없는 한"이라는 단서는 `w.special`이다. -/
def DeemedEnded (w : World) : Prop := w.deemedKept = some false ∧ ¬ w.special

/-- 법원이 근로관계 당사자들의 의사를 보충해 유효한 소정근로시간을 확정해야 한다.
[법리 supplement] 합의가 무효이고 그 근무형태에 관한 유효한 종전 정함이 없다(2023다206138). 시간의 값은 규칙이 내지 않는다. -/
def SupplementNeeded (w : World) : Prop := ClauseVoid w ∧ w.noPrior = some true

/-! ## 유급 주휴시간 수 -/

/-- 유급 주휴시간(분)의 분수.
[법리 holiday_time] 1일 평균 소정근로시간(1주 소정근로시간 ÷ 1주 소정근로일)이 원칙이고, 1주 소정근로일이 5일 미만이면
1주 소정근로시간을 5일로 나눈다(2022다291153 s47·s50. 노사가 소정근로시간만 정하고 주휴시간은 따로 정하지 않은 경우다). 1주 소정근로일은 1년 소정근로일 × 7 ÷ 365로 센다. -/
def holidayTime (shiftMin yearShifts : Nat) : Frac :=
  if yearShifts * 7 < 5 * 365 then ⟨shiftMin * yearShifts * 7, 365 * 5⟩ else ⟨shiftMin, 1⟩

/-- 1년의 소정근로일 수가 `y`다. 판결문이 말한 수이거나, [법리 full_days] 노사가 정한 월 만근일수(2월은 따로)를 월 소정근로일수로 보고
열한 달과 2월을 더한 수다(2021다304779 s21, 2024다229794 s73, 2022다291153 s53. 모두 "볼 여지가 크다", "볼 소지가 있다"고 한다). -/
def YearShifts (w : World) (y : Nat) : Prop :=
  w.yearShifts = some y ∨ ∃ m f, w.fullDays = some (m, f) ∧ y = m * 11 + f

/-- (원심이) 적용한 유급 주휴시간이 규칙의 값보다 길다. "특별한 사정이 없는 한"이라는 단서는 `w.special`이다. -/
def HolidayTimeWrong (w : World) : Prop :=
  ¬ w.special ∧ ∃ s y a, w.shiftMin = some s ∧ YearShifts w y ∧ w.assertedHolidayMin = some a ∧
    (holidayTime s y).num < a * (holidayTime s y).den

/-- 유급 주휴시간이 `centi`/100시간이다(소수점 셋째 자리부터 버림). -/
def HolidayTimeIs (w : World) (centi : Nat) : Prop :=
  ¬ w.special ∧ ∃ s y, w.shiftMin = some s ∧ YearShifts w y ∧
    (holidayTime s y).num * 100 / ((holidayTime s y).den * 60) = centi

/-! ## 공제가 있을 때 비교하는 급여 -/

/-- 비교대상 임금을 계산하는 바탕이 되는 급여. `gross`는 공제 전 급여, `cut`은 공제액, `unpaid`는 그 가운데 근로자가 운송수입금을
내지 않아 생기거나 늘어난 부분이다.
* [법리 deduction_after] 전액관리제에서 기준 운송수입금 미달액을 공제했으면 공제한 뒤의 급여다. 다만 근로자가 운송수입금을 내지 않아
  생기거나 늘어난 공제액은 비교대상 임금 계산에 반영한다(2017다242928 s36·s42·s43, 2017다55933 s18·s20·s21).
* 단체협약에 따른 그 밖의 공제는 공제하기 전의 급여다(2017다242928 s34, "특별한 사정이 없는 한"). -/
def comparedPay (w : World) (gross cut unpaid : Nat) : Option Nat :=
  match w.deduction with
  | some .quotaShortfall => some (gross - (cut - unpaid))
  | some .other => some gross
  | none => none

/-- 공제한 뒤의 급여로 비교대상 임금을 계산하되, 운송수입금을 내지 않아 생긴 공제액은 도로 더한다. 그런 공제액이 있었는지는
정하지 않는다. 판결들은 운송수입금을 내지 않은 경우를 "등의 특별한 사정" 가운데 하나로 들므로(2017다242928 s36), 그 밖의 사정은 `w.special`로 뺀다. -/
def CompareAfterDeduction (w : World) : Prop :=
  ¬ w.special ∧ ∀ gross cut unpaid, comparedPay w gross cut unpaid = some (gross - (cut - unpaid))

/-- 공제하기 전의 급여로 비교대상 임금을 계산한다(2017다242928 s34의 원칙. 예외는 옮기지 않아 약한 목표다). -/
def CompareBeforeDeduction (w : World) : Prop := ∀ gross cut unpaid, comparedPay w gross cut unpaid = some gross

/-! ## 약정의 효력 -/

/-- 차액 청구를 막는 약정으로서 효력이 없다.
제6조 제3항; [법리 waiver_cover] 산입 제외 임금으로 메우기로 한 약정(2006다64245), [법리 waiver_union] 개별 동의·수권 없는 노동조합의
포기·유예(2016다32193), [법리 waiver_advance] 생기지 않은 차액 채권의 사전 포기·부제소 약정(2024다235027, 2002다35867; "특별한 사정이
없는 한"이므로 `w.special`이 없을 것을 요구한다). -/
def WaiverVoid (w : World) : Prop :=
  (w.waiver = some .contractBelow ∧ OwesGap w) ∨ w.waiver = some .coverByExcluded ∨
    w.waiver = some .unionWaivesAccrued ∨ (w.waiver = some .advanceWaiver ∧ ¬ w.special)

/-! ## 도급인의 연대책임: 제6조 제7항·제8항 -/

/-- 도급인이 수급인과 연대해 책임진다. -/
def ContractorLiable (w : World) : Prop := w.lowUnitPrice = some true ∧ OwesGap w

/-! ## 벌칙: 제28조 제1항(2012. 7. 1. 전에는 제28조) -/

/-- 고의를 인정하기 어렵다. [법리 no_intent] 차액 지급의무의 존부·범위에 관하여 다툴 만한 근거가 있다(2015도676). -/
def NoIntent (w : World) : Prop := w.disputable

/-- 제28조 제1항 가운데 최저임금액보다 적은 임금을 지급한 죄가 성립한다. 고의(`knew`)는 법원이 인정한 구절이 있어야 한다.
`¬ NoIntent`를 요건으로 두면 판결문이 말하지 않은 세계에서 저절로 서므로 두지 않았다. -/
def Offense (w : World) : Prop := OwesGap w ∧ w.knew

/-! ## 2027-01에 더한 규칙

각 규칙은 다툰 점 하나만 정한다. -/

/-- [법리 evasion_divisor] 2023다237460 s17, 2023다292955 s17: 2018. 12. 31.까지의 기간에 관해서는, 단축 합의가 탈법행위로서 무효인지 판단하려고
최저임금과 견줄 때에도 (미달 여부를 판단할 때와 같이) 주휴시간을 뺀 소정근로시간으로 나눈다. 주휴시간을 더해 견준 것은 틀렸다.
"특별한 사정이 없는 한"은 `w.special`이고, 합의의 효력 자체는 말하지 않는다. -/
def EvasionTestWrong (w : World) : Prop := EraIs w .old ∧ w.evasionTestHoliday = some true ∧ ¬ w.special

/-- 1주 소정근로시간(분)을 1년 평균 1개월의 시간으로 바꾸어 0.1시간 단위로 반올림한 값(`weekToMonth`와 같은 식). -/
def monthDeci (weekMin : Nat) : Nat :=
  let h := weekToMonth weekMin
  (20 * h.num + 60 * h.den) / (2 * 60 * h.den)

/-- 적용한 월 소정근로시간이, 합의한 1주 소정근로시간을 1년 평균으로 환산한 값과 같다(시행령 제5조 제1항 제3호). 2018. 12. 31.까지는
주휴수당에 관련된 시간을 더하지 않는다([법리 old_divisor] 2006다64245). 1주 시간이 기준근로시간(1주 40시간)을 넘는지는 정하지 않는다. -/
def MonthHoursConfirmed (w : World) : Prop :=
  EraIs w .old ∧ ∃ k m, w.agreedWeekMin = some k ∧ w.assertedMonthDeci = some m ∧ monthDeci k = m

/-- 고시된 시간급 최저임금액을 그대로 적용할 수 없고 생산고 또는 업적의 일정단위로 정한 금액을 적용해야 한다: 제5조 제3항,
시행령 제4조(2004년 판의 문언을 확인했다). 임금이 도급제와 비슷한 형태이고 근로시간의 파악이 어려운 경우만 옮겼다("그 밖에 적합하지
아니하다고 인정될 때"는 뺐다). 그런 근로자에게 적용할 금액이 따로 고시되지 않았어도 시간급 고시를 그대로 쓰지 못한다는 점은
조문이 직접 말하지 않고 [법리 piecework_rate] 2004다48836 s19~s26이다. 금액은 정하지 않는다. -/
def NoticeRateOff (w : World) : Prop := w.commissionOnly = some true ∧ w.hoursUnclear

/-- 미달 여부를 1개월 단위로(매월 지급된 임금으로) 견준다. [법리 compare_term] 2004다48836 s44: 매시간이 아니라 근로계약에서 정한
임금산정 기준기간의 평균으로 견준다. 그 기간이 1개월인 월급제만 옮겼다. 1개월을 넘는 기간(특별한 사정이 없는 한 허용되지 않는다, s47)과
더 짧은 기간은 다루지 않는다. -/
def ComparedMonthly (w : World) : Prop := w.payTermMonths = some 1

/-- [법리 severance_full] 2012다70388 s11·s12·s14: 퇴직금은 퇴직 전 3개월의 평균임금으로 산정하고(근로기준법 제34조, 근로자퇴직급여 보장법 제8조.
강행규정, 2002다51555), 특례조항에 따른 최저임금에 미달하는 임금을 받아온 근로자이면 지급되어야 할 미지급액을 넣은
평균임금으로 산정한다(2025다213167 s28, 2024다286933 s17). 시행 전후 퇴직자들 사이의 형평, 납입한 운송수입금의 액수 같은 사정으로
그 금액을 줄일 수 없다(s14). 특수하고 우연한 사정으로 평균임금이 통상보다 현저히 적거나 많은 예외(2009다99396)는 다른 이유이므로
원심이 줄인 이유가 앞의 사정일 때(`cutForEquity`)만 선다(s16: 그 판결은 이 사건에 적용하기에 적절하지 않다). `workFrom`~`workTo`는 평균임금 산정기간이다. -/
def SeveranceCutWrong (w : World) : Prop :=
  TaxiRule w ∧ w.cutForEquity = some true ∧ ∃ p l c, w.severanceByPaid = some p ∧ w.severanceByLaw = some l ∧ w.severancePct = some c ∧ p < l ∧ c < 100

/-! ## 기본 세계 -/

/-- 아무것도 인정하지 않은 세계. 판례 파일의 모델은 여기서 필드를 바꿔 만든다. -/
def World.base : World where
  workFrom := none
  workTo := none
  statedEra := none
  taxi := none
  region := none
  item := none
  wage := none
  onlyOutput := none
  statedRate := none
  fixedQuota := none
  shortened := none
  firstSetAfter := none
  noRealChange := none
  priorDayMin := none
  priorWeekMin := none
  deemedPrior := none
  deemedKept := none
  assertedDayMin := none
  assertedWeekMin := none
  hourKind := none
  waiver := none
  deduction := none
  shiftMin := none
  yearShifts := none
  assertedHolidayMin := none
  noPrior := none
  lowUnitPrice := none
  worker := False
  evadePurpose := False
  mismatch := False
  sham := False
  disputable := False
  knew := False

/-! ## 규칙에 관한 일반 정리 -/

/-- 시기와 금액이 하나로 정해지면 미달과 충족은 함께 서지 않는다. -/
theorem not_below_and_meets (w : World)
    (he : ∀ e e', EraIs w e → EraIs w e' → e = e') (hr : ∀ r r', RateIs w r → RateIs w r' → r = r')
    (ho : w.onlyOutput = some true → w.wage = none) :
    ¬ (BelowMin w ∧ MeetsMin w) := by
  rintro ⟨hb, hn, g, e, r, hg, h1, h2, _, hle⟩
  rcases hb with (hb | ⟨hb, _⟩) | ⟨g', e', r', hg', h1', h2', _, hlt⟩
  · exact hn hb
  · rw [ho hb] at hg; cases hg
  · rw [hg] at hg'; cases hg'
    cases he _ _ h1 h1'; cases hr _ _ h2 h2'
    exact absurd hlt (Nat.not_lt.mpr hle)

/-- 특례조항이 적용되는 것과 적용되지 않는 것은 함께 서지 않는다(기간의 첫날이 마지막 날보다 늦지 않을 때). -/
theorem not_taxi_and_no_taxi (w : World)
    (hord : ∀ f t, w.workFrom = some f → w.workTo = some t → f ≤ t) : ¬ (TaxiRule w ∧ NoTaxiRule w) := by
  rintro ⟨⟨ht, r, f, hr, hf, hle⟩, hn⟩
  rcases hn with hn | ⟨r', t, hr', ht', hlt⟩
  · rw [ht] at hn; cases hn
  · rw [hr] at hr'; cases hr'
    have h := hord f t hf ht'
    exact absurd (Nat.lt_of_lt_of_le hlt (Nat.le_trans hle h)) (Nat.lt_irrefl _)

/-- 아무것도 인정하지 않은 세계에서는 어느 결론도 서지 않는다. -/
theorem base_silent :
    ¬ BelowMin World.base ∧ ¬ MeetsMin World.base ∧ ¬ ItemCounts World.base ∧ ¬ ItemExcluded World.base ∧
    ¬ OwesGap World.base ∧ ¬ HourPayable World.base ∧ ¬ HourNotPayable World.base ∧ ¬ HoursConfirmed World.base ∧
    ¬ HoursWrong World.base ∧ ¬ WaiverVoid World.base ∧ ¬ DeemedEnded World.base ∧ ¬ Offense World.base ∧ ¬ NoIntent World.base ∧
    ¬ ClauseVoid World.base ∧ ¬ TaxiRule World.base ∧ ¬ NoTaxiRule World.base ∧ ¬ ContractorLiable World.base ∧
    ¬ SupplementNeeded World.base ∧ ¬ HolidayTimeWrong World.base ∧ ¬ CompareAfterDeduction World.base ∧
    ¬ CompareBeforeDeduction World.base := by
  simp [BelowMin, NoCountable, MeetsMin, ItemCounts, ItemExcluded, ItemTreated, OwesGap, HourPayable, HourNotPayable,
    HoursConfirmed, HoursWrong, WaiverVoid, DeemedEnded, Offense, NoIntent, ClauseVoid, TaxiRule, NoTaxiRule, ContractorLiable, SupplementNeeded,
    HolidayTimeWrong, CompareAfterDeduction, CompareBeforeDeduction, comparedPay, IsWorker, YearShifts, World.base]

/-! ## 경계와 반례의 시험 -/

section Tests

private def cityTaxi (f t : Date) (n : Nature) : World :=
  { World.base with taxi := some true, region := some .city, workFrom := some f, workTo := some t,
                    item := some ⟨n, some true, some true⟩ }

/-- 시 지역 택시의 초과운송수입금: 시행일(2010. 7. 1.)부터는 산입하지 않는다. -/
example : ItemExcluded (cityTaxi 20100701 20101231 .output) :=
  ⟨_, rfl, Or.inl ⟨⟨rfl, _, _, rfl, rfl, by decide⟩, rfl⟩⟩

/-- 시행일 전날까지는 산입한다. -/
example : ItemCounts (cityTaxi 20100101 20100630 .output) :=
  ⟨_, rfl, Or.inr (Or.inl ⟨Or.inr ⟨_, _, rfl, rfl, by decide⟩, .old, Or.inl ⟨_, rfl, by decide⟩, rfl⟩)⟩

/-- 시행일을 하루라도 걸치면 어느 쪽도 서지 않는다. -/
example : ¬ TaxiRule (cityTaxi 20100630 20101231 .output) ∧ ¬ NoTaxiRule (cityTaxi 20100630 20101231 .output) := by
  constructor
  · rintro ⟨_, r, f, hr, hf, h⟩
    cases hr; cases hf; exact absurd h (by decide)
  · rintro (h | ⟨r, t, hr, ht, h⟩)
    · cases h
    · cases hr; cases ht; exact absurd h (by decide)

/-- 택시가 아닌 근로자의 생산고 임금은 특례조항과 관계없이 산입한다. -/
example : ItemCounts { World.base with taxi := some false, statedEra := some .old,
                                       item := some ⟨.output, some true, none⟩ } :=
  ⟨_, rfl, Or.inr (Or.inl ⟨Or.inl rfl, .old, Or.inr rfl, rfl⟩)⟩

private def monthly (d amount : Nat) : World :=
  { World.base with workFrom := some d, workTo := some d,
                    wage := some (.parts [⟨.month, amount, 174 * 60, 35 * 60⟩]) }

/-- 같은 월급(174시간 × 7,530원)이 2018. 12. 31.에는 충족이고(주휴시간을 더하지 않는다), -/
example : MeetsMin (monthly 20181231 (174 * 7530)) :=
  ⟨by simp [monthly], _, .old, _, rfl, Or.inl ⟨_, rfl, by decide⟩,
    Or.inl ⟨_, _, rfl, rfl, by decide, by decide, rfl, rfl⟩, by decide, by decide⟩

/-- 1원이 모자라면 미달이다. -/
example : BelowMin (monthly 20181231 (174 * 7530 - 1)) :=
  Or.inr ⟨_, .old, _, rfl, Or.inl ⟨_, rfl, by decide⟩,
    Or.inl ⟨_, _, rfl, rfl, by decide, by decide, rfl, rfl⟩, by decide, by decide⟩

/-- 2019. 1. 1.에는 209시간 × 8,350원이 경계다. -/
example : MeetsMin (monthly 20190101 (209 * 8350)) :=
  ⟨by simp [monthly], _, .new, _, rfl, Or.inl ⟨_, rfl, by decide⟩,
    Or.inl ⟨_, _, rfl, rfl, by decide, by decide, rfl, rfl⟩, by decide, by decide⟩
example : BelowMin (monthly 20190101 (209 * 8350 - 1)) :=
  Or.inr ⟨_, .new, _, rfl, Or.inl ⟨_, rfl, by decide⟩,
    Or.inl ⟨_, _, rfl, rfl, by decide, by decide, rfl, rfl⟩, by decide, by decide⟩

/-- 2018년 방식(174시간)으로 8,350원을 채운 월급은 2019. 1. 1.에는 미달이다. -/
example : BelowMin (monthly 20190101 (174 * 8350)) :=
  Or.inr ⟨_, .new, _, rfl, Or.inl ⟨_, rfl, by decide⟩,
    Or.inl ⟨_, _, rfl, rfl, by decide, by decide, rfl, rfl⟩, by decide, by decide⟩

/-- 금액의 경계: 2017. 12. 31.과 2018. 1. 1. -/
example : minRate 20171231 = some 6470 ∧ minRate 20180101 = some 7530 := by decide
example : minRate 19990831 = none ∧ minRate 20040831 = some 2510 ∧ minRate 20050831 = some 2840 ∧ minRate 20050901 = some 3100 ∧ minRate 20061231 = some 3100 := by decide

/-- 산입하지 않는 비율의 경계: 2018년에는 규정이 없고, 2024년부터 0이다. -/
example : excludedPercent 2018 = none ∧ excludedPercent 2019 = some (25, 7) ∧
    excludedPercent 2023 = some (5, 1) ∧ excludedPercent 2024 = some (0, 0) := by decide

/-- 2019년 식대 10만 원: 월 환산액 1,745,150원의 7%를 넘지 않아 산입액이 0이고, 13만 원이면 7,840원이다. -/
example : countedPart 7 8350 (209 * 60) 100000 = 0 ∧ countedPart 7 8350 (209 * 60) 130000 = 7840 := by decide

/-- 2020다300299의 계산식: 월 290만 원, 174·35·237.5시간이면 시간급 7,801원이고 2018년 7,530원에 미달하지 않는다. -/
example : let h := hourlyLump .old ⟨2900000, 174 * 60, 35 * 60, 14250⟩
    h.num / h.den = 7801 ∧ 7530 * h.den ≤ h.num := by decide

/-- 비교대상 임금이 전혀 없으면 금액·시기를 몰라도 미달하고, 임금을 모르면(`none`) 미달도 충족도 서지 않는다. -/
example : BelowMin { World.base with wage := some (.parts []) } := Or.inl (Or.inl rfl)
example : ¬ BelowMin { World.base with statedRate := some 7530, statedEra := some .old } := by
  simp [BelowMin, NoCountable, World.base]

/-- 초과운송수입금만 받은 시 지역 택시운전근로자는 특례조항 시행일부터 미달이고, 하루라도 앞서는 기간에는 서지 않는다. -/
example : BelowMin { cityTaxi 20100701 20101231 .output with onlyOutput := some true } :=
  Or.inl (Or.inr ⟨rfl, rfl, _, _, rfl, rfl, by decide⟩)
example : ¬ BelowMin { cityTaxi 20100630 20101231 .output with onlyOutput := some true } := by
  rintro ((h | ⟨_, _, r, f, hr, hf, h⟩) | ⟨g, _, _, h, _⟩)
  · simp [cityTaxi, World.base] at h
  · cases hr; cases hf; exact absurd h (by decide)
  · simp [cityTaxi, World.base] at h

/-- 종전 시간이 16시간이어도 8시간으로 제한되고, 7시간 20분이면 그대로다. 종전 정함이 없으면 값이 없다. -/
example : fallbackDayMin { World.base with priorDayMin := some 960 } = some 480 ∧
    fallbackDayMin { World.base with priorDayMin := some 440 } = some 440 ∧
    fallbackDayMin World.base = none := by decide

/-- 회피 목적이 없으면 단축만으로 무효가 되지 않는다. -/
example : ¬ ClauseVoid { World.base with fixedQuota := some true, shortened := some true, noRealChange := some true } := by
  simp [ClauseVoid, World.base]

/-- 연장수당·현물은 2019년 뒤에도 산입하지 않고, 정기 지급 여부를 모르는 기본급은 답을 내지 않는다. -/
example : treatGeneral .new ⟨.overtime, some true, none⟩ = .excluded ∧
    treatGeneral .new ⟨.welfareKind, some true, none⟩ = .excluded ∧
    treatGeneral .new ⟨.welfareCash, some true, none⟩ = .partly ∧
    treatGeneral .old ⟨.welfareCash, some true, none⟩ = .excluded ∧
    treatGeneral .old ⟨.base, none, none⟩ = .unknown := by decide

/-- 격일제 1일 8시간, 월 13일(2월 12일)이면 주휴시간은 4.75시간(285분)이고 8시간은 틀리다(2022다291153). 주 5일이면 8시간이다. -/
example : let h := holidayTime 480 (13 * 11 + 12)
    h.num / h.den = 285 ∧ h.num < 480 * h.den := by decide
example : holidayTime 480 261 = ⟨480, 1⟩ ∧ holidayTime 480 260 = ⟨480 * 260 * 7, 1825⟩ := by decide

/-- 지역별 시행일의 경계. -/
example : TaxiRule { cityTaxi 20090701 20091231 .output with region := some .metro } :=
  ⟨rfl, _, _, rfl, rfl, by decide⟩
example : NoTaxiRule { cityTaxi 20090101 20090630 .output with region := some .metro } :=
  Or.inr ⟨_, _, rfl, rfl, by decide⟩
example : TaxiRule { cityTaxi 20120701 20121231 .output with region := some .county } :=
  ⟨rfl, _, _, rfl, rfl, by decide⟩
example : NoTaxiRule { cityTaxi 20120101 20120630 .output with region := some .county } :=
  Or.inr ⟨_, _, rfl, rfl, by decide⟩

private def meal (f t : Date) : World :=
  { World.base with taxi := some false, workFrom := some f, workTo := some t, item := some ⟨.welfareCash, some true, none⟩ }

/-- 식대: 2023. 12. 31.까지는 일부 산입, 2024. 1. 1.부터 전부 산입, 2018. 12. 31.까지는 불산입. -/
example : ItemTreated (meal 20230101 20231231) .partly :=
  ⟨_, rfl, Or.inr (Or.inl ⟨Or.inl rfl, .new, Or.inl ⟨_, rfl, by decide⟩, Or.inl ⟨rfl, _, rfl, by decide⟩⟩)⟩
example : ItemCounts (meal 20240101 20241231) :=
  ⟨_, rfl, Or.inr (Or.inl ⟨Or.inl rfl, .new, Or.inl ⟨_, rfl, by decide⟩, Or.inr ⟨rfl, _, rfl, by decide⟩⟩)⟩
example : ItemExcluded (meal 20180101 20181231) :=
  ⟨_, rfl, Or.inr (Or.inl ⟨Or.inl rfl, .old, Or.inl ⟨_, rfl, by decide⟩, rfl⟩)⟩

/-- 2019. 1. 1.을 걸치는 기간은 시기가 정해지지 않아 미달도 충족도 서지 않는다. -/
example (a : Nat) (ha : a ≠ 0) :
    let w := { monthly 20181201 a with workTo := some 20190131 }
    ¬ BelowMin w ∧ ¬ MeetsMin w := by
  have _ := ha
  constructor
  · rintro ((h | ⟨h, _⟩) | ⟨g, e, r, _, he, _⟩)
    · simp [monthly] at h
    · simp [monthly, World.base] at h
    · cases e <;> simp [EraIs, monthly, World.base] at he
  · rintro ⟨_, g, e, r, _, he, _⟩
    cases e <;> simp [EraIs, monthly, World.base] at he

/-- 주 44시간은 40시간으로 제한된다. 원심이 44시간을 적용했으면 틀렸고, 1일 시간이 더 짧은 것은 틀렸다고 하지 않는다. -/
example : HoursWrong { World.base with sham := True, priorWeekMin := some 2640, assertedWeekMin := some 2640 } :=
  ⟨Or.inl trivial, id, Or.inr ⟨2400, 2640, by decide, rfl, by decide⟩⟩
example : ¬ HoursWrong { World.base with sham := True, priorDayMin := some 440, assertedDayMin := some 400 } := by
  simp only [HoursWrong, fallbackDayMin, fallbackWeekMin, World.base]
  rintro ⟨_, _, ⟨m, a, hm, ha, h⟩ | ⟨m, a, hm, _, _⟩⟩
  · cases hm; cases ha; exact absurd h (by decide)
  · cases hm

/-- 무효의 긍정과 반례: 회피 목적이 있어도 불일치도 "변경 없는 단축"도 없으면 서지 않는다. -/
example : ClauseVoid { World.base with fixedQuota := some true, firstSetAfter := some true, evadePurpose := True, mismatch := True } :=
  Or.inr ⟨rfl, trivial, Or.inr ⟨Or.inr rfl, trivial⟩⟩
example : ¬ ClauseVoid { World.base with fixedQuota := some true, shortened := some true, evadePurpose := True } := by
  simp [ClauseVoid, World.base]

/-- 둘 이상의 임금은 따로 환산해 더한다: 일급 40,000원/8시간 + 월 348,000원/174시간 = 7,000원. -/
example : let h := hourlySum .old [⟨.day, 40000, 480, 0⟩, ⟨.month, 348000, 174 * 60, 35 * 60⟩]
    h.num = 7000 * h.den := by decide

/-- 미달해도 고의를 인정한 구절이 없으면 죄가 서지 않는다. -/
example : ¬ Offense { World.base with worker := True, wage := some (.parts []) } := by
  simp [Offense, World.base]

/-- 2027-01에 더한 규칙: 아무것도 모르는 세계에서는 어느 것도 서지 않는다. -/
example : ¬ EvasionTestWrong World.base ∧ ¬ MonthHoursConfirmed World.base ∧ ¬ NoticeRateOff World.base ∧
    ¬ ComparedMonthly World.base ∧ ¬ SeveranceCutWrong World.base := by
  simp [EvasionTestWrong, MonthHoursConfirmed, NoticeRateOff, ComparedMonthly, SeveranceCutWrong, World.base]

/-- 2019. 1. 1.부터의 기간이면 주휴시간을 더해 견준 것이 틀렸다고 하지 않는다. -/
example : ¬ EvasionTestWrong { World.base with evasionTestHoliday := some true, workFrom := some 20190101, workTo := some 20191231 } := by
  simp [EvasionTestWrong, EraIs, World.base]

/-- 1주 44시간은 월 191.2시간, 40시간은 173.8시간이다. 220시간은 맞지 않는다. -/
example : monthDeci (44 * 60) = 1912 ∧ monthDeci (40 * 60) = 1738 := by decide
example : ¬ MonthHoursConfirmed { World.base with statedEra := some .old, agreedWeekMin := some 2640, assertedMonthDeci := some 2200 } := by
  simp [MonthHoursConfirmed, monthDeci, weekToMonth]

/-- 성과급만 받아도 근로시간의 파악이 어렵다는 판단이 없으면 고시된 시간급을 물리치지 않는다. -/
example : ¬ NoticeRateOff { World.base with commissionOnly := some true } := by simp [NoticeRateOff, World.base]

/-- 특례조항 시행 전의 기간이거나 줄이지 않았거나 미달이 없었으면 서지 않는다. -/
private def retired (d p c : Nat) : World :=
  { World.base with taxi := some true, region := some .city, workFrom := some d, workTo := some 20101124,
                    severanceByPaid := some p, severanceByLaw := some 14942417, severancePct := some c,
                    cutForEquity := some true }
example : ¬ SeveranceCutWrong (retired 20100630 2230769 65) ∧ ¬ SeveranceCutWrong (retired 20100825 2230769 100) ∧
    ¬ SeveranceCutWrong (retired 20100825 14942417 65) := by
  simp [SeveranceCutWrong, retired, TaxiRule, taxiFrom]
/-- 형평이 아닌 다른 이유(특수하고 우연한 사정으로 평균임금이 현저히 많은 경우 등)로 줄였으면 말하지 않는다. -/
example : ¬ SeveranceCutWrong { retired 20100825 2230769 65 with cutForEquity := some false } := by
  simp [SeveranceCutWrong, retired]

/-- "특별한 사정"이 있으면 단서가 붙은 법리는 서지 않는다. 그런 사정이 있는지 모르면 어느 쪽도 나오지 않는다. -/
example : ¬ HourNotPayable { World.base with hourKind := some .beyondStatutory, special := True } := by simp [HourNotPayable]
example : ¬ (∀ w : World, w.waiver = some .advanceWaiver → WaiverVoid w) := by
  intro h
  simpa [WaiverVoid] using h { World.base with waiver := some .advanceWaiver, special := True } rfl

/-- 기준 운송수입금 미달액 50만 원을 공제했는데 그중 20만 원이 운송수입금을 내지 않은 탓이면 30만 원만 뺀 급여로 견준다.
그 밖의 공제이면 공제 전 급여로 견준다. -/
example : comparedPay { World.base with deduction := some .quotaShortfall } 1500000 500000 200000 = some 1200000 ∧
    comparedPay { World.base with deduction := some .other } 1500000 500000 200000 = some 1500000 := by decide
example : ¬ CompareAfterDeduction { World.base with deduction := some .other } := by
  intro h; exact absurd (h.2 1 1 0) (by simp [comparedPay])

/-- 1일 8시간, 월 만근일 13일(2월 12일)이면 1년 155일이고 유급 주휴시간은 4.75시간이다. 주 5일이면 1일 소정근로시간과 같다. -/
example : HolidayTimeIs { World.base with shiftMin := some 480, fullDays := some (13, 12) } 475 :=
  ⟨id, 480, 155, rfl, Or.inr ⟨13, 12, rfl, rfl⟩, by decide⟩
example : holidayTime 480 261 = ⟨480, 1⟩ := by decide

end Tests

end VJK.Labor.MinimumWage

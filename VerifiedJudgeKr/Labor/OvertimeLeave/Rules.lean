import VerifiedJudgeKr.Basic

/-!
# 연장·야간·휴일근로수당, 통상임금, 연차 유급휴가 (명제 규칙)

근로기준법 제50조·제53조·제56조·제60조·제63조, 같은 법 시행령 제6조·제34조.
조문 원문은 싣지 않는다. 참조와 시행일은 `docs/overt56/rules.json`, 옛 조문을 무엇으로 확인했는지는
`docs/overt56/versions.md`에 적는다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실이 직접 말하는 것.
2. **평가적 원시 술어**(`World`의 `Prop` 필드, `rules.json`의 `evaluative`): 원자 사실로 풀지 못한 판단.
   판례 파일에서는 `Assessments`에만 쓴다. 그 판단이 그 사건에서 다툰 점이면 전제로 받지 않고 미증명으로 둔다.
3. **규칙**(이 파일의 `def`). 판례 법리에서 온 것은 `[법리]`로 표시하고 출처를 `doctrines`에 적는다.

값이 `none`인 필드는 "판결문에 없다"는 뜻이다. 일반 법리를 설명하며 그런 조건을 언급한 것은 표기로 세지 않는다. 부정 결론은 `NotOrdinary`, `NoOvertime`, `NotHolidayWork`처럼 배제 사유가
드러났음을 말하는 술어로 증명한다. 규칙이 정하지 않은 빈칸 때문에 `¬ …`가 서는 것을 결론으로 쓰지 않기 위해서다.

다루지 않는 것: 임금 지급·처벌(제36조·제43조·제109조, wage36), 퇴직금, 최저임금, 포괄임금 약정의 성립과 효력,
통상임금 소급 청구와 신의칙, 휴게시간의 근로시간 해당 여부, 탄력적·선택적 근로시간제(제51조·제52조)의 요건과 연장근로 계산,
단시간근로자의 소정근로시간 초과 근로에 대한 가산(기간제법 제6조)과 시간 단위 연차,
제57조~제59조·제61조의 요건, 구 근로기준법의 월차휴가. 자세한 것은 `docs/overt56/rules_notes.md`.
-/

namespace VJK.Labor.OvertimeLeave

/-! ## 원자 사실의 어휘 -/

/-- 그 임금을 누구에게 지급하기로 정했는지(사실). -/
inductive Recipients
  /-- 모든 근로자(그 직종·직군에 속한 근로자 전부를 포함한다). 근로와 무관한 기준 없이 전원에게 준다. -/
  | all
  /-- 직무·직책·직급·근속기간·자격·면허·작업조건처럼 근로의 내용이나 숙련도에 따른 기준에 드는 근로자 전부. -/
  | byJob
  /-- 부양가족이 있는 근로자에게만 주거나, 부양가족 수에 따라 더 주는 부분이다. 모든 근로자에게 주는 기본금액 부분은
  `all`로 적는다(2012다89399). -/
  | byFamily
  /-- 그 밖의 기준에 드는 근로자. 그 기준이 근로의 가치와 관련되는지는 `basisTiedToWork`가 정한다. -/
  | byOther
  deriving Repr, DecidableEq

/-- 임금을 언제 지급하기로 정했는지(사실). -/
inductive Schedule
  /-- 미리 정한 일정한 간격(매월, 격월, 분기, 매년 정한 시기 등)마다 계속 지급한다. -/
  | periodic
  /-- 일시적이거나 정한 주기 없이 지급한다. -/
  | irregular
  /-- 임금을 지급하는 것이 아니라, 선택적 복지제도에 따라 정해진 항목의 물품·서비스 구매에만 쓸 수 있는 복지포인트를 배정한다
  (매년 배정해도 `periodic`으로 적지 않는다). 임금이 아니라는 결론은 `NotWage`가 정한다. -/
  | welfarePoints
  deriving Repr, DecidableEq

/-- 문제 된 날이 어떤 날인지(사실: 법령·단체협약·취업규칙의 정함). -/
inductive DayKind
  /-- 주휴일(제55조 제1항). -/
  | legalHoliday
  /-- 근로자의 날(별도의 법률이 날짜를 정한 유급휴일). 휴일대체의 법리가 미친다고 한 판결을 보지 못해 `Substituted`에 넣지 않는다. -/
  | laborDay
  /-- 관공서의 공휴일(제55조 제2항). 그 사업장에 시행되었는지는 `startPublicHoliday`가 정한다. -/
  | publicHoliday
  /-- 단체협약·취업규칙이 휴일로 정한 날. -/
  | agreedHoliday
  /-- 소정근로일. -/
  | workday
  /-- 근로의무가 없지만 휴일로 정하지도 않은 날(비번일, 만근 초과일 등). -/
  | off
  deriving Repr, DecidableEq

/-- 제63조 제1호·제2호의 사업(사실). -/
inductive Industry
  /-- 제1호: 토지의 경작·개간, 식물의 재배·채취 등 농림 사업. -/
  | farming
  /-- 제2호: 동물의 사육, 수산 동식물의 채취·양식 등 축산·양잠·수산 사업. -/
  | livestockFishery
  /-- 그 밖의 사업. -/
  | other
  deriving Repr, DecidableEq

/-- 연차휴가에 적용되는 법의 판(사실: 판결문이 적은 적용 법조). -/
inductive LeaveLaw
  /-- 1989. 3. 29. 법률 제4099호 전의 제48조. -/
  | before1989
  /-- 1989. 3. 29. 법률 제4099호부터 법률 제6974호 적용 전까지(제48조, 1997. 3. 13.부터 제59조). -/
  | act4099
  /-- 2003. 9. 15. 법률 제6974호부터(사업 규모별 시행). 2007. 4. 11.부터 제60조. -/
  | act6974
  deriving Repr, DecidableEq

/-- 출근하지 않은 기간의 사유(사실). -/
inductive Absence
  /-- 업무상 부상·질병으로 휴업. -/
  | occupationalInjury
  /-- 임신 중의 여성이 보호휴가로 휴업. -/
  | maternity
  /-- 육아휴직. -/
  | childcareLeave
  /-- 사용자의 직장폐쇄. 적법한지는 `lockoutLawful`. -/
  | lockout
  /-- 쟁의행위(파업) 참가. 정당한지는 `strikeLawful`. -/
  | strike
  /-- 노동조합 전임(근로제공의무 면제). -/
  | unionOfficer
  /-- 무효인 해고로 출근하지 못했다. 해고가 무효인지는 `dismissalVoid`. -/
  | dismissal
  /-- 정직·직위해제. 취업규칙이 소정근로일수에 넣고 출근일수에서는 뺀다고 정했다. -/
  | suspensionByRule
  deriving Repr, DecidableEq

/-- 출근율을 셀 때 그 기간을 다루는 방법. -/
inductive Treatment
  /-- 소정근로일수에 넣고 출근한 것으로 본다. -/
  | attended
  /-- 소정근로일수에서 뺀다. -/
  | excluded
  /-- 소정근로일수에 넣고 결근으로 본다. -/
  | absent
  deriving Repr, DecidableEq

/-- 한 쟁점(임금 항목 하나, 근로한 하루나 한 주, 한 근로자의 연차 한 해)의 세계. 쟁점과 관계없는 필드는 비워 둔다. -/
structure World where
  -- 사업장
  /-- 법원이 인정한 상시 사용 근로자 수. 모르면 `none`이고, 그때는 제11조의 적용 범위에 드는지 정하지 않는다. -/
  headcount : Option Nat
  /-- 규모와 관계없이 첫 시행일(2004. 7. 1., 2018. 7. 1.)이 적용되는 사업(공공기관·지방공사 등).
  금융·보험업은 2004. 7. 1.에만 해당하므로 `finance`에 적는다. -/
  publicBody : Option Bool
  /-- 금융·보험업. -/
  finance : Option Bool
  /-- 제15513호로 제59조의 특례에서 빠진 업종이다(300명 이상이면 1주 정의의 시행일이 2019. 7. 1.). -/
  formerSpecial : Option Bool
  /-- 국가·지방자치단체의 기관(주 40시간제 시행일 2005. 7. 1.). -/
  government : Option Bool
  -- 근로한 때
  /-- 그 연장·야간·휴일근로를 제공한 기간의 첫날. 하루면 그날. -/
  workFirst : Option Date
  /-- 그 기간의 마지막 날. -/
  workLast : Option Date
  /-- 원심판결 선고일. 이미 제공한 근로의 수당만 구하는 사건에서 적는다(그 근로는 이날보다 앞선다). -/
  lowerRuling : Option Date
  -- 임금 항목(시행령 제6조)
  /-- 기본급·기준급여·통상임금의 일정 비율(연 몇 % 등)로 미리 정한 상여금을 나누어 지급하는 것이고,
  실적이나 실제 근로의 양에 따라 달라지지 않는다. 이름이 수당이어도 본봉의 일정 비율로 정해
  주기로 나누어 주면 적는다. 시간외근로의 보상으로 주는 수당에는 적지 않는다. -/
  basePayShare : Option Bool
  /-- 2024. 12. 19. 당시 그 임금이 통상임금인지(고정성의 요부가 재판의 전제가 되는 다툼) 다투어져 법원에 계속 중이었다(그 사건 자신과 병행사건).
  `some false`는 그날 계속 중이 아니었음이 드러난 경우다. 예를 들어 그 전에 대법원이 그 임금에 관한 상고를 기각해 재판이 끝났으면 적는다.
  파기환송되어 그 뒤를 모르면 적지 않는다. 표기가 없다는 것은 병행사건이 아니라는 근거가 되지 않는다. -/
  parallel : Option Bool
  /-- 지급 대상. -/
  recipients : Option Recipients
  /-- 지급 시기의 정함. -/
  schedule : Option Schedule
  /-- 특정 시점에 재직 중인 근로자에게만 지급한다는 조건이 있다. 이 아래의 조건 필드는 그 쟁점이 다루는 부분에 붙은
  조건만 적는다. 조건과 관계없이 확정된 최소액 부분의 쟁점이면 적지 않는다. -/
  employedCond : Option Bool
  /-- 조건으로 정한 근무일수. 그런 조건의 표기가 없으면 `none`. -/
  condDays : Option Nat
  /-- 그 기준기간의 소정근로일수. -/
  schedDays : Option Nat
  /-- 조건을 채우지 못해도(그 전에 퇴직해도) 근무일수에 비례해 지급하는지. `some false`는 지급하지 않는다고 정한 것이다. -/
  proRata : Option Bool
  /-- 근무실적·업무성과의 평가에 따라 지급 여부나 지급액이 정해진다. 종래 법리의 기간에는 전년도 실적으로 당해
  연도에 줄 금액이 이미 정해진 임금을 여기에 적지 않는다(2012다89399는 그런 임금에 고정성을 인정했다). -/
  performance : Option Bool
  /-- 실적과 관계없이 최소한 지급하는 금액이 있다. 이 쟁점은 그 최소액 부분에 관한 것이다. -/
  guaranteed : Option Bool
  /-- 무사고처럼 소정근로 제공 밖의 추가 자격을 달성해야 지급한다. -/
  extraQualification : Option Bool
  /-- 시간급·일급의 기본임금이나 도급제 임금이 아닌 수당이, 실제 근로의 양(비행시간, 승무 횟수 등)에 따라 지급 여부나 지급액이 달라진다.
  근무한 날마다 같은 금액을 주는 것과, 일정 근무일수를 못 채우면 일할로 주는 것은 여기에 들지 않는다
  (2012다89399가 95다56767 등을 그 범위에서 바꾸었다). -/
  variesWithActual : Option Bool
  /-- 통상임금을 기초로 산정되는 법정수당(연장·야간·휴일근로수당, 주휴수당, 연차휴가수당)이다. -/
  statutoryAllowance : Option Bool
  -- 시간급 환산(시행령 제6조 제2항)
  /-- 1주의 소정근로시간과 유급으로 처리되는 시간을 더한 시간(시간 단위). -/
  weeklyPaidHours : Option Nat
  -- 근로시간(제50조·제53조·제56조). 단위는 분이고 휴게시간은 뺀다.
  /-- 그날의 실근로시간(분). -/
  dayMin : Option Nat
  /-- 그 1주의 실근로시간 가운데 휴일이 아닌 날의 것(분). -/
  weekWorkdayMin : Option Nat
  /-- 그 1주의 휴일근로시간(분). -/
  weekHolidayMin : Option Nat
  /-- 노사가 노동부장관에게 신고해 법정 시행일보다 먼저 주 40시간제를 적용한 날(부칙 특례). 표기가 없으면 `none`. -/
  adopted40 : Option Date
  /-- 그날이 어떤 날인지. -/
  dayKind : Option DayKind
  /-- 휴일을 다른 근로일과 바꿀 수 있다는 취업규칙 등의 규정이 있거나 근로자가 동의했다. 표기가 없으면 `none`. -/
  substituteBasis : Option Bool
  /-- 바꿀 휴일이 미리 특정되었다. 사용자가 미리 알린 경우와 근로자가 스스로 정한 경우(2007다590)를 포함한다. -/
  substituteNotice : Option Bool
  /-- 관공서 공휴일의 대체에 관해 근로자대표와 서면으로 합의했다(제55조 제2항 단서). -/
  repAgreement : Option Bool
  /-- 18세 미만자나 유해·위험작업처럼 기준근로시간이 더 짧은 근로자다(제69조, 산업안전보건법 제139조). 산후 1년 미만 여성도 같다(제71조).
  표기가 없으면 `none`. -/
  shorterLimit : Option Bool
  /-- 단시간근로자다(제2조 제1항 제9호: 1주 소정근로시간이 같은 종류의 통상 근로자보다 짧다). 1주 소정근로시간이 기준근로시간과 같으면
  `some false`. 모르면 `none`이고 이 구분에 달린 결론은 서지 않는다. -/
  partTime : Option Bool
  /-- 4주 동안을 평균한 1주 소정근로시간이 15시간 미만이다(제18조 제3항). 모르면 `none`이고 연차의 결론은 서지 않는다. -/
  under15 : Option Bool
  /-- 그 근로에 탄력적·선택적 근로시간제(제51조·제51조의2·제52조)가 적용된다. `some false`는 그 근로의 기준이 제50조의 1일·1주 기준근로시간
  그대로라는 뜻이다. 모르면 `none`이고 연장근로에 관한 결론은 서지 않는다. -/
  flexHours : Option Bool
  /-- 오후 10시부터 다음 날 오전 6시 사이의 근로다. -/
  atNight : Option Bool
  /-- 가산금을 셈하는 기간의 야간근로시간 수(시간). -/
  nightHours : Option Nat
  /-- 시간급 통상임금. 화폐의 100분의 1 단위로 적는다(0.82불이면 82). -/
  hourlyWage100 : Option Nat
  /-- 취업규칙·급여규정 등이 그 근로자에게도 정규 근무시간 밖의 근무에 대한 수당을 주기로 정했다. `some false`는 주지 않기로 정했거나
  그런 정함이 없음이 드러난 경우다. -/
  extraPayRule : Option Bool
  -- 적용 제외(제63조)
  /-- 사업의 종류. -/
  industry : Option Industry
  /-- 감시·단속적 근로에 대한 고용노동부장관(전에는 노동부장관·노동위원회)의 승인·인가를 받았고 그 근로 당시 효력이 있었다. -/
  approval : Option Bool
  -- 연차(제60조)
  leaveLaw : Option LeaveLaw
  /-- 출근율의 분모가 되는 1년의 소정근로일수. `Counted`가 빼는 기간(정당한 쟁의행위, 노조전임 등)을 뺀 실질 소정근로일수다
  (2015다66052). 그 기간이 1년 전부이면 휴가권이 생기지 않으므로 0이다. -/
  schedYear : Option Nat
  /-- 그 가운데 출근한 일수(출근으로 보는 날을 포함해 법원이 센 것). -/
  attendYear : Option Nat
  /-- 법원이 "1년간 몇 % 이상 출근했다"고 인정했으면 그 %. 개근이면 100. 분모는 `schedYear`와 같다. -/
  attendedAtLeast : Option Nat
  /-- 휴가 산정의 기초가 된 1년의 마지막 날. -/
  yearEnd : Option Date
  /-- 그 1년이 입사 후 몇 번째 해인지. -/
  yearNo : Option Nat
  /-- 근로관계의 마지막 날. 마지막으로 출근한 날이 아니다. -/
  endDate : Option Date
  /-- 법원이 근로관계가 그 1년이 지난 뒤에도 이어졌는지를 날짜 없이 인정한 경우의 값. 표기가 없으면 `none`. -/
  outlasted : Option Bool
  /-- 근로계약·취업규칙 등이 휴가를 쓸 권리가 생기는 때를 법과 달리 앞당겨 정했다. 표기가 없으면 `none`. -/
  earlierAccrual : Option Bool
  /-- 그 휴가를 쓰지 않았다. -/
  unused : Option Bool
  /-- 휴가권을 얻고 1년이 지나 휴가를 쓸 수 없게 되었다. -/
  lapsed : Option Bool
  /-- 사용자가 제61조의 사용 촉진 조치를 했다. 표기가 없으면 `none`. -/
  promoted61 : Option Bool
  /-- 출근하지 않은 기간의 사유. -/
  absence : Option Absence
  /-- 직장폐쇄 기간에 근로자가 위법한 쟁의행위에 참가했는지. -/
  joinedStrike : Option Bool
  /-- 육아휴직을 신청한 날. -/
  childcareRequested : Option Date
  /-- 육아휴직을 시작한 날(신청은 이날보다 늦지 않다). -/
  childcareStart : Option Date
  /-- 근로자가 휴가를 쓸 시기를 특정해 청구했다. -/
  requested : Option Bool
  /-- 시기를 정하지 않았더라도 휴가를 달라고 청구했다. -/
  demanded : Option Bool
  /-- 청구 당시 쓰지 않은 연차휴가가 남아 있었다. -/
  leaveHeld : Option Bool
  /-- 사용자가 휴가 시기를 바꾸겠다고 했는지(시기변경권 행사). -/
  timeChanged : Option Bool
  /-- 노선버스처럼 정해진 시각에 맞추어 운행하는 노선 여객자동차운송사업이다. -/
  routeBus : Option Bool
  /-- 노사가 단체협약으로 휴가 청구의 기한을 정했다. -/
  claimDeadline : Option Bool
  /-- 근로자가 그 기한이 지나 휴가를 청구했다. -/
  claimLate : Option Bool
  /-- 취업규칙 등이 연차휴가수당의 산정 기준(통상임금인지 평균임금인지)을 정했다. `some false`는 정하지 않았음이 드러난 경우다. -/
  leaveBasisSet : Option Bool
  -- 평가적 원시 술어
  /-- [평가] 근로자가 소정근로시간에 통상 제공하기로 정한 근로의 대가로 지급하기로 한 금품이다(소정근로 대가성). -/
  forWork : Prop
  /-- [평가] `byOther`의 기준이 소정근로의 가치 평가와 관련된 고정적인 조건이다. -/
  basisTiedToWork : Prop
  /-- [평가] 임의의 날에 소정근로를 제공하면 추가 조건과 관계없이 당연히 지급될 것이 확정되어 있다(2013년 판례의 고정성). -/
  fixedInAdvance : Prop
  /-- [평가] 감시하는 업무를 주된 업무로 하고 평소 정신적·육체적 피로가 적은 업무이거나, 근로가 간헐적·단속적이어서
  휴게·대기시간이 많은 업무다. -/
  watchWork : Prop
  /-- [평가] 회사를 감독·관리하는 지위에서 기업경영자와 일체를 이루는 입장에 있다. -/
  unityWithManagement : Prop
  /-- [평가] 자기의 근무시간에 대하여 자유재량권을 가진다. -/
  hoursDiscretion : Prop
  /-- [평가] 기밀을 취급하는 업무에 종사한다. -/
  confidentialWork : Prop
  /-- [평가] 직장폐쇄가 적법하다. -/
  lockoutLawful : Prop
  /-- [평가] 쟁의행위가 정당하다. -/
  strikeLawful : Prop
  /-- [평가] 해고가 무효다. -/
  dismissalVoid : Prop
  /-- [평가] 정직이나 직위해제가 무효다. -/
  suspensionVoid : Prop
  /-- [평가] 청구한 시기에 휴가를 주는 것이 사업 운영에 막대한 지장이 있다. -/
  hindrance : Prop
  /-- [평가] 휴가 청구의 기한을 지키지 못한 데 불가피한 사유가 있었다. -/
  lateUnavoidable : Prop
  /-- [평가] 시기변경권의 행사를 위법하다고 볼 특별한 사정이 있다(단체협약의 기한이 시기지정권을 사실상 박탈할 만큼 긴 경우,
  대체근로자를 쉽게 구할 수 있었던 경우 등). -/
  changeAbusive : Prop
  /-- [평가] 직장폐쇄가 없었어도 그 근로자가 쟁의행위에 참가해 근로를 제공하지 않았을 것이 명백하다(2015다66052). -/
  wouldHaveStruck : Prop
  /-- [평가] 사용자가 휴가권 자체를 인정하지 않는 등으로 시기를 정하는 권리의 행사를 미리 막았다(99도317). -/
  precluded : Prop
  /-- [평가] 사용 촉진으로 정한 휴가일에 근로자가 출근한 것을 사용자가 알고도 노무 수령을 거부한다는 뜻을 분명히 하지
  않았거나 업무를 지시했다
  (2019다279283). -/
  acceptedOnLeaveDay : Prop

/-! ## 적용 범위: 제11조 -/

/-- 상시 5명 이상 사업장임이 드러났다. 제11조와 시행령 별표 1에 따라 상시 4명 이하 사업장에는 제50조·제53조·제56조·제60조가
적용되지 않는다(별표 본문은 보지 못했다). 인원수를 모르면 서지 않는다. 그때 규정이 적용되지 않는다는 결론도 내지 않도록,
부정 결론은 `NoLeaveAccrued`, `NoGrant`처럼 다른 배제 사유가 드러났음을 말하는 술어로만 증명한다.
1989. 3. 29. 전에는 기준 인원이 더 많았으므로(상시 16명, 10명) 그 전의 근로에는 16명 이상일 때만 말한다. -/
def Covered (w : World) : Prop :=
  ∃ n, w.headcount = some n ∧ 5 ≤ n ∧ (∀ d, w.workFirst = some d ∨ w.yearEnd = some d → 19890329 ≤ d ∨ 16 ≤ n)

/-! ## 통상임금: 시행령 제6조 제1항 (1997. 3. 27. 전에는 제31조 제1항)

정기적이고 일률적으로 소정근로 또는 총 근로에 대하여 지급하기로 정한 금액이다. -/

/-- 정기성: 지급 시기를 미리 정한 일정한 간격으로 했다.
[법리] 간격이 1개월을 넘어도 된다(94다19501, 2012다89399). -/
def Regular (w : World) : Prop := w.schedule = some .periodic

/-- 일률성: 모든 근로자 또는 근로와 관련된 일정한 기준에 이른 모든 근로자에게 지급한다.
[법리] 부양가족이 있는 근로자에게만 주는 가족수당은 일률성이 없다(2012다89399). -/
def Uniform (w : World) : Prop :=
  w.recipients = some .all ∨ w.recipients = some .byJob ∨
  (w.recipients = some .byOther ∧ w.basisTiedToWork)

/-- [법리] 조건으로 정한 근무일수가 소정근로일수를 넘는다. 추가 근로의 대가이므로 통상임금이 아니다(2020다247190). -/
def OverSchedDays (w : World) : Prop :=
  ∃ c s, w.condDays = some c ∧ w.schedDays = some s ∧ s < c

/-- [법리] 최소 보장액이 없는 순수한 성과급이다(2012다89399, 2020다247190). -/
def PurePerformance (w : World) : Prop := w.performance = some true ∧ w.guaranteed = some false

/-- 소정근로(또는 총 근로)에 대하여 지급하기로 정한 것이 아님이 드러난 경우.
[법리] 소정근로일수를 넘는 근무일수 조건, 순수한 성과급, 무사고처럼 소정근로 밖의 추가 자격에 대한 보상,
통상임금을 기초로 산정되는 법정수당(2020다247190). -/
def NotForWork (w : World) : Prop :=
  OverSchedDays w ∨ PurePerformance w ∨ w.extraQualification = some true ∨ w.statutoryAllowance = some true

/-- [법리] 기준급여의 일정 비율로 정한 금액을 일정한 주기로 나누어 지급하는 상여금은 소정근로의 대가다
(2020다247190, 2023다302838). 두 판결이 이 사건에 적용하며 든 이유를 옮긴 것이다. -/
def RegularBonus (w : World) : Prop := w.basePayShare = some true ∧ Regular w

/-- 소정근로의 대가다. 위의 배제 사유가 없어야 한다. 정기상여금은 `RegularBonus`로, 그 밖의 임금은 `forWork` 판단으로 선다. -/
def ForWork (w : World) : Prop := (RegularBonus w ∨ w.forWork) ∧ ¬ NotForWork w

/-- 근로가 2024. 12. 18.까지 제공되었음이 드러났다: 근로 기간의 마지막 날이나 원심판결 선고일이 그 전이다. -/
def WorkedBefore (w : World) : Prop :=
  (∃ d, w.workLast = some d ∧ d < 20241219) ∨ (∃ d, w.lowerRuling = some d ∧ d < 20241219)

/-- [법리] 2024. 12. 19. 전원합의체 판결의 새 법리가 적용된다: 그날 이후 제공한 연장근로 등이거나,
그 사건 자신과 병행사건이다(2020다247190). -/
def NewDoctrine (w : World) : Prop :=
  ((∃ d, w.workFirst = some d ∧ 20241219 ≤ d) ∧ ¬ WorkedBefore w) ∨ w.parallel = some true

/-- [법리] 2013년 전원합의체 판결의 고정성을 깨는 조건(2012다89399, 2012다94643).
* 재직조건이나 이틀 이상의 근무일수 조건이 있고(그날 하루의 근로로 채워지는 조건은 고정성을 깨지 않는다), 조건을 못 채우면 근무일수에 비례한 지급도 없다.
* 최소 보장액이 없는 성과급이다.
* 실제 근무성적에 따라 지급 여부나 지급액이 달라진다(92다7306, 95다36817). -/
def BreaksFixity (w : World) : Prop :=
  (w.employedCond = some true ∧ w.proRata = some false) ∨
  ((∃ c, w.condDays = some c ∧ 1 < c) ∧ w.proRata = some false) ∨
  PurePerformance w ∨ w.variesWithActual = some true

/-- 고정성(2013년 판례). [법리] 정해진 금액을 퇴직하거나 조건을 못 채운 근로자에게도 근무일수에 비례해 지급하면 고정성이
있다(2012다89399). 근무일수 조건이 있는 임금 전체에는 말하지 않는다
(일할로 확정된 최소액 부분만의 쟁점이면 `condDays`를 적지 않는다). 그 밖에는 `fixedInAdvance` 판단으로 받는다. -/
def Fixed (w : World) : Prop :=
  (w.fixedInAdvance ∨ (w.basePayShare = some true ∧ w.proRata = some true ∧
    ∀ c, w.condDays = some c → c ≤ 1)) ∧ ¬ BreaksFixity w

/-- 통상임금이다.
소정근로 대가성·정기성·일률성을 갖추어야 한다(시행령 제6조 제1항). 고정성은 새 법리가 적용되지 않을 때만 필요하다.
노사가 통상임금에서 빼기로 합의했는지는 결론에 영향이 없으므로(2012다89399, 93다4816) 요건이 아니다. -/
def Ordinary (w : World) : Prop :=
  ForWork w ∧ Regular w ∧ Uniform w ∧ (NewDoctrine w ∨ Fixed w)

/-- 종래 법리가 적용됨이 드러났다: 2024. 12. 18.까지 제공한 근로이고, 병행사건이 아님이 드러났다. 병행사건인지 모르면 서지 않는다. -/
def OldDoctrine (w : World) : Prop :=
  WorkedBefore w ∧ w.parallel = some false

/-- 통상임금이 아님이 드러났다: 소정근로의 대가가 아니거나, 정한 주기가 없거나, 일률적이지 않거나,
종래 법리가 적용되는데 고정성을 깨는 조건이 있다. -/
def NotOrdinary (w : World) : Prop :=
  NotForWork w ∨ w.schedule = some .irregular ∨ w.recipients = some .byFamily ∨
  (w.recipients = some .byOther ∧ ¬ w.basisTiedToWork) ∨ (OldDoctrine w ∧ BreaksFixity w)

/-- [법리] 선택적 복지제도에 따른 복지포인트는 단체협약·취업규칙 등에 근거해 계속적·정기적으로 배정해도 근로기준법의 임금이 아니고,
그 결과 통상임금도 아니다(2016다48785 전원합의체). -/
def NotWage (w : World) : Prop := w.schedule = some .welfarePoints

/-! ## 시간급 환산: 시행령 제6조 제2항 제4호 -/

/-- 월의 통상임금 산정 기준시간 수가 `m`이다: 1주의 기준시간 수에 1년 동안의 평균 주의 수(365/7)를 곱해 12로 나눈 값.
조문에 끝수 처리가 없어 가장 가까운 정수로 본다. -/
def MonthlyHours (w : World) (m : Nat) : Prop :=
  ∃ h, w.weeklyPaidHours = some h ∧ h * 365 < m * 84 + 42 ∧ m * 84 < h * 365 + 42

/-! ## 적용의 제외: 제63조 (1997. 3. 13. 전 제49조, 2007. 4. 11. 전 제61조), 시행령 제34조 -/

/-- 제3호: 감시·단속적 근로이고 승인(인가)을 받았다. -/
def WatchExempt (w : World) : Prop := w.watchWork ∧ w.approval = some true

/-- 제4호, 시행령 제34조의 관리·감독 업무.
[법리] 경영자와 일체를 이루는 입장에 있고 근무시간에 대한 자유재량권을 가진 자다(88다카2974, 2019다223389). -/
def SupervisorExempt (w : World) : Prop := w.unityWithManagement ∧ w.hoursDiscretion

/-- 근로시간·휴게·휴일 규정이 적용되지 않는다. -/
def Exempt63 (w : World) : Prop :=
  w.industry = some .farming ∨ w.industry = some .livestockFishery ∨ WatchExempt w ∨ SupervisorExempt w ∨
  w.confidentialWork

/-- 적용 제외가 아님이 드러났다: 제1호·제2호의 사업이 아니고, 감시·단속적 근로가 아니거나 승인이 없었고, 관리·감독 업무도 기밀 취급
업무도 아니다. 사업의 종류나 승인 여부를 모르면 서지 않는다. 그때는 `¬ Exempt63 w`를 말할 근거도 없으므로 가산임금과 한도 위반의
결론을 열어 둔다. -/
def NotExempt63 (w : World) : Prop :=
  w.industry = some .other ∧ (¬ w.watchWork ∨ w.approval = some false) ∧ ¬ SupervisorExempt w ∧ ¬ w.confidentialWork

/-! ## 기준근로시간: 제50조 (1997. 3. 13. 전 제42조, 2007. 4. 11. 전 제49조) -/

/-- 주 40시간제(법률 제6974호)의 법정 시행일. 법률 제8372호 부칙 제4조, 시행령 부칙. 인원수를 모르면 `none`. -/
def statutory40 (w : World) : Option Date :=
  if w.finance = some true ∨ w.publicBody = some true then some 20040701
  else if w.government = some true then some 20050701
  else match w.headcount with
    | some n =>
      if 1000 ≤ n then some 20040701 else if 300 ≤ n then some 20050701
      else if 100 ≤ n then some 20060701 else if 50 ≤ n then some 20070701
      else if 20 ≤ n then some 20080701 else some 20110701
    | none => none

/-- 주 40시간제가 그 사업장에 적용된 날. 신고해 앞당겼으면(부칙 제5조) 둘 가운데 이른 날이다. -/
def start40 (w : World) : Option Date :=
  match w.adopted40, statutory40 w with
  | some a, some s => some (min a s)
  | some a, none => some a
  | none, s => s

/-- 날짜 `d`가 든 주의 기준근로시간이 `s`분이다.
* 1989. 3. 29. 전 48시간. 1989. 3. 29.~1990. 9. 30. 46시간, 1991. 10. 1.부터 44시간(법률 제4099호와 그 부칙 제3조,
  92누9766, 91다14406). 1990. 10. 1.~1991. 9. 30.은 300명 이상이면 44시간이고, 300명 미만은 업종에 따라 달라 두지 않는다.
* 주 40시간제 시행일부터 40시간. 2011. 7. 1.부터는 규모와 관계없이 40시간이다. -/
inductive StdWeek (w : World) (d : Date) : Nat → Prop
  | h48 : d < 19890329 → StdWeek w d 2880
  | h46 : 19890329 ≤ d → d < 19901001 → StdWeek w d 2760
  | h44big : 19901001 ≤ d → d < 19911001 → (∃ n, w.headcount = some n ∧ 300 ≤ n) → StdWeek w d 2640
  | h44 : 19911001 ≤ d → ((d < 20040701 ∧ ∀ a, w.adopted40 = some a → d < a) ∨ ∃ s, start40 w = some s ∧ d < s) → StdWeek w d 2640
  | h40 : (∃ s, start40 w = some s ∧ s ≤ d) → StdWeek w d 2400
  | h40all : 20110701 ≤ d → StdWeek w d 2400

/-- "1주"에 휴일을 넣는 정의(제2조 제1항 제7호, 법률 제15513호)가 그 사업장에 시행된 날(부칙 제1조 제2항).
300명 이상이면 종전 특례업종인지에 따라 2018. 7. 1. 또는 2019. 7. 1.이고, 그것을 모르면 정하지 않는다. -/
def startWeek7 (w : World) : Option Date :=
  let large : Option Date := match w.formerSpecial with
    | some true => some 20190701
    | some false => some 20180701
    | none => none
  if w.publicBody = some true ∨ w.government = some true then large
  else match w.headcount with
    | some n => if 300 ≤ n then large else if 50 ≤ n then some 20200101 else some 20210701
    | none => none

/-- 날짜 `d`가 든 1주의 근로시간으로 세는 분이 `m`이다.
[법리] 정의 조항 시행 전에는 휴일근로시간을 1주의 기준근로시간과 연장근로시간에 넣지 않는다(2011다112391). -/
inductive WeekMinutes (w : World) (d : Date) : Nat → Prop
  | before (m) : w.weekWorkdayMin = some m →
      (d < 20180701 ∨ ∃ s, startWeek7 w = some s ∧ d < s) → WeekMinutes w d m
  | after (m h) : w.weekWorkdayMin = some m → w.weekHolidayMin = some h →
      (20210701 ≤ d ∨ ∃ s, startWeek7 w = some s ∧ s ≤ d) → WeekMinutes w d (m + h)
  | noHoliday (m) : w.weekWorkdayMin = some m → w.weekHolidayMin = some 0 → WeekMinutes w d m

/-- 근로 기간의 첫날과 마지막 날에서 1주의 기준근로시간 `s`가 같다(시행일에 걸친 기간에는 말하지 않는다).
하루나 한 주면 두 날을 같은 날로 적는다. -/
def StdOver (w : World) (d e : Date) (s : Nat) : Prop :=
  w.workFirst = some d ∧ w.workLast = some e ∧ d ≤ e ∧ StdWeek w d s ∧ StdWeek w e s

/-! ## 연장근로의 한도: 제53조 제1항 -/

/-- 1주 연장근로의 한도(분). 12시간이고, 주 40시간제 시행일부터 3년은 16시간이다(법률 제8372호 부칙 제6조 제1항). -/
inductive WeekCap (w : World) (d : Date) : Nat → Prop
  | before40 : ((d < 20040701 ∧ ∀ a, w.adopted40 = some a → d < a) ∨ ∃ s, start40 w = some s ∧ d < s) → WeekCap w d 720
  | first3 : (∃ s, start40 w = some s ∧ s ≤ d ∧ d < s + 30000) → WeekCap w d 960
  | after3 : (20140701 ≤ d ∨ ∃ s, start40 w = some s ∧ s + 30000 ≤ d) → WeekCap w d 720

/-- 1주 연장근로가 제53조 제1항의 한도 안이다.
[법리] 1일 8시간을 넘은 시간의 합이 아니라 1주의 근로시간 가운데 기준근로시간을 넘은 시간으로 본다(2020도15393).
한도는 언제나 12시간 이상이므로 12시간 안이면 시행 단계를 몰라도 된다.
탄력적·선택적 근로시간제에서는 정한 근로시간을 넘은 시간으로 세어야 하므로(제53조 제2항) 말하지 않는다. 단시간근로자에게 따로 있는
기간제법 제6조의 한도는 이 술어가 말하는 것이 아니다. -/
def WithinWeekLimit (w : World) : Prop :=
  w.shorterLimit ≠ some true ∧ w.flexHours = some false ∧ ∃ d e m s, StdOver w d e s ∧ WeekMinutes w d m ∧ WeekMinutes w e m ∧
    (m ≤ s + 720 ∨ (d = e ∧ ∃ c, WeekCap w d c ∧ m ≤ s + c))

/-- 1주의 근로시간이 기준근로시간 안이다(제50조 제1항). 탄력적·선택적 근로시간제에는 말하지 않는다. -/
def WithinStdWeek (w : World) : Prop :=
  w.shorterLimit ≠ some true ∧ w.flexHours = some false ∧ ∃ d e m s, StdOver w d e s ∧ WeekMinutes w d m ∧ WeekMinutes w e m ∧ m ≤ s

/-- 1주 연장근로가 제53조 제1항의 한도를 넘는다. 제63조의 적용 제외가 아니어야 한다. 탄력적·선택적 근로시간제에서는 기준이 달라 말하지 않는다.
제53조 제3항·제4항과 제59조의 특례가 없다는 것까지 말하지는 않는다. -/
def OverWeekLimit (w : World) : Prop :=
  Covered w ∧ NotExempt63 w ∧ w.flexHours = some false ∧ ∃ d e m s, StdOver w d e s ∧ WeekMinutes w d m ∧ WeekMinutes w e m ∧
    (s + 960 < m ∨ (d = e ∧ ∃ c, WeekCap w d c ∧ s + c < m))

/-! ## 가산임금: 제56조 (1997. 3. 13. 전 제46조, 2007. 4. 11. 전 제55조) -/

/-- 1일 8시간을 넘는 근로다(제50조 제2항). -/
def OverDay (w : World) : Prop := ∃ m, w.dayMin = some m ∧ 480 < m

/-- 휴일이 아닌 날의 근로만으로 1주 기준근로시간을 넘었다(제50조 제1항). 휴일근로의 가산은 `HolidayPremium`과
`DoublePremium`이 따로 정하므로, 1주의 정의가 바뀐 뒤에도 가산임금에서는 휴일근로시간을 여기에 넣지 않는다. -/
def OverWeek (w : World) : Prop :=
  ∃ d e m s, StdOver w d e s ∧ w.weekWorkdayMin = some m ∧ s < m

/-- 연장근로 가산임금을 지급해야 한다. 제63조에 해당하면 근로시간 규정이 적용되지 않아 연장근로가 없으므로, 적용 제외가 아님이
드러나야 한다. 탄력적·선택적 근로시간제에서는 1일 8시간이나 1주 40시간을 넘어도 연장근로가 아닐 수 있어 말하지 않는다.
단시간근로자가 소정근로시간을 넘겨 일한 것만으로 받는 가산은 여기에 넣지 않았다. -/
def OvertimePremium (w : World) : Prop :=
  Covered w ∧ NotExempt63 w ∧ w.flexHours = some false ∧ (OverDay w ∨ OverWeek w)

/-- 연장근로가 아님이 드러났다: 하루 8시간 이내이고 휴일이 아닌 날의 근로가 1주 기준근로시간 이내다.
기준근로시간이 더 짧은 근로자와 탄력적·선택적 근로시간제에는 말하지 않는다. 단시간근로자는 하루 8시간 안이어도 소정근로시간을 넘으면
가산임금을 받을 수 있으므로(기간제법 제6조 제3항. 이 저장소에 원문을 두지 않았다) 단시간근로자가 아님이 드러나야 한다. -/
def NoOvertime (w : World) : Prop :=
  w.shorterLimit ≠ some true ∧ w.partTime = some false ∧ w.flexHours = some false ∧ (∃ n, w.dayMin = some n ∧ n ≤ 480) ∧
  ∃ d e m s, StdOver w d e s ∧ w.weekWorkdayMin = some m ∧ m ≤ s

/-- 관공서 공휴일이 그 사업장의 유급휴일이 된 날(제55조 제2항, 법률 제15513호 부칙 제1조 제4항). -/
def startPublicHoliday (w : World) : Option Date :=
  if w.publicBody = some true ∨ w.government = some true then some 20200101
  else match w.headcount with
    | some n => if 300 ≤ n then some 20200101 else if 30 ≤ n then some 20210101 else some 20220101
    | none => none

/-- [법리] 휴일대체가 적법하다: 취업규칙 등의 규정이나 근로자의 동의가 있고 미리 바꿀 휴일을 특정했다
(99다7367, 2007다590). 원래의 휴일은 통상의 근로일이 된다. 관공서 공휴일은 근로자대표와의 서면합의가 있어야 한다
(제55조 제2항 단서). -/
def Substituted (w : World) : Prop :=
  (((w.dayKind = some .legalHoliday ∨ w.dayKind = some .agreedHoliday) ∧ w.substituteBasis = some true) ∨
   (w.dayKind = some .publicHoliday ∧ w.repAgreement = some true)) ∧ w.substituteNotice = some true

/-- 휴일이다. [법리] 단체협약·취업규칙이 휴일로 정한 날도 든다(90다14089, 2014다41520).
주 15시간 미만인 근로자에게는 제55조가 적용되지 않으므로(제18조 제3항) 관공서 공휴일은 15시간 이상임이 드러나야 하고, 주휴일은 애초에
`legalHoliday`로 적지 않는다. -/
def Holiday (w : World) : Prop :=
  (w.dayKind = some .legalHoliday ∨ w.dayKind = some .laborDay ∨ w.dayKind = some .agreedHoliday ∨
   (w.dayKind = some .publicHoliday ∧ w.under15 = some false ∧
     ∃ d s, w.workFirst = some d ∧ (startPublicHoliday w = some s ∨ s = 20220101) ∧ s ≤ d)) ∧ ¬ Substituted w

/-- 휴일근로가 아님이 드러났다: 휴일로 정하지 않은 날이거나 휴일이 적법하게 대체되었다. -/
def NotHolidayWork (w : World) : Prop :=
  w.dayKind = some .workday ∨ w.dayKind = some .off ∨ Substituted w

/-- 휴일근로 가산임금을 지급해야 한다. 제63조에 해당하면 휴일 규정이 적용되지 않으므로 적용 제외가 아님이 드러나야 한다. 휴일근로 가산은 1960년대에 도입되었으므로(2011다112391) 1970년 전의 근로에는
말하지 않는다(도입일의 원문을 보지 못했다). -/
def HolidayPremium (w : World) : Prop :=
  Covered w ∧ NotExempt63 w ∧ Holiday w ∧ ∀ d, w.workFirst = some d → 19700101 ≤ d

/-- 휴일근로에 연장근로의 가산까지 더해(통상임금의 100%) 지급해야 한다. 그 휴일에 8시간을 넘겨 근로한 부분이다.
2018. 3. 20. 법률 제15513호부터는 제56조 제2항 제2호가 정하고, 그 전에는 [법리] 휴일근로와 1일 8시간을 넘는 연장근로가
겹치면 각각 가산한다(90다6545).
[법리] 8시간 이내의 휴일근로는 그 주의 근로가 기준근로시간을 넘어도 겹쳐 가산하지 않는다(2011다112391,
2018. 3. 20.부터 제56조 제2항 제1호).
2018. 3. 20. 전에는 8시간을 넘은 시간이 연장근로여야 하므로 탄력적·선택적 근로시간제가 아님이 드러나야 한다. 그 뒤에는 제2호가 8시간만
기준으로 삼는다. -/
def DoublePremium (w : World) : Prop :=
  HolidayPremium w ∧ OverDay w ∧ (w.flexHours = some false ∨ ∃ d, w.workFirst = some d ∧ 20180320 ≤ d)

/-- 겹쳐 가산하지 않음이 드러났다: 그날의 근로가 8시간 이내이거나 휴일근로가 아니다. 단시간근로자는 소정근로시간을 넘은 근로에 따로
가산이 붙을 수 있어 8시간 이내라는 이유로는 말하지 않는다. -/
def NoDouble (w : World) : Prop :=
  (w.shorterLimit ≠ some true ∧ w.partTime = some false ∧ ∃ n, w.dayMin = some n ∧ n ≤ 480) ∨ NotHolidayWork w

/-- 야간근로 가산임금의 요건을 갖췄다. 제63조가 빼는 것은 근로시간·휴게·휴일 규정이어서 야간근로 가산은 그대로 적용된다. -/
def NightPremium (w : World) : Prop := Covered w ∧ w.atNight = some true

/-- 야간근로에 대해 통상임금에 더해 주어야 할 가산금의 최저액이 `a`(화폐의 100분의 1 단위)다: 통상임금의 100분의 50
(제56조 제3항, 1997. 3. 13. 전 제46조. 1953년 제정 때부터 같다). 그 시간의 근로에 대한 임금 자체는 여기에 들지 않는다(71다1713).
제11조의 적용 범위에 드는지는 말하지 않으므로 지급 의무가 있다는 결론은 아니다. -/
def NightSurcharge (w : World) (a : Nat) : Prop :=
  w.atNight = some true ∧ ∃ h r, w.nightHours = some h ∧ w.hourlyWage100 = some r ∧ a * 100 = h * r * 50

/-- [법리] 관리·감독 업무 종사자(제63조 제4호)에게는 근로시간·휴일 규정이 적용되지 않으므로, 정규 근무시간 밖의 근무(법내 잔업
포함)나 휴일근무에 대해 가산금뿐 아니라 통상임금 상당의 수당도 청구할 수 없다(88다카2974).
취업규칙 등이 그런 수당을 주기로 정했으면 그에 따른다(2009다51158은 제1호·제2호 사업에 관해 그렇게 보면서 88다카2974는
사안이 다르다고 했다. 제4호에도 그 예외를 두어 좁게 적었다). -/
def NoExtraPay (w : World) : Prop := SupervisorExempt w ∧ w.extraPayRule = some false

/-- 연장근로의 최저 가산율(%). 주 40시간제 시행일 `s`부터 3년은 1주의 처음 4시간이 25%다(법률 제8372호 부칙 제6조 제2항). -/
def overtimeRate (s d : Date) (firstFour : Bool) : Nat :=
  if s ≤ d ∧ d < s + 30000 ∧ firstFour then 25 else 50

/-! ## 연차 유급휴가: 제60조 (1997. 3. 13. 전 제48조, 2007. 4. 11. 전 제59조) -/

/-- 휴가를 얻는 데 필요한 출근율(%). 법률 제6974호부터 80%, 그 전에는 90%(2008다41666). -/
def neededRate : LeaveLaw → Nat
  | .act6974 => 80
  | _ => 90

/-- 1년간의 출근율을 채웠다. 법원이 일수를 적었으면 세고, 비율을 인정했으면 그에 따른다. -/
def RateMet (w : World) : Prop :=
  ∃ l, w.leaveLaw = some l ∧
    ((∃ s a, w.schedYear = some s ∧ w.attendYear = some a ∧ 0 < s ∧ neededRate l * s ≤ 100 * a) ∨
     (∃ p, w.attendedAtLeast = some p ∧ neededRate l ≤ p))

/-- 그 1년의 근로를 마친 다음 날에도 근로관계가 있었다. -/
def RelationAfter (w : World) : Prop :=
  w.outlasted = some true ∨
  (w.outlasted ≠ some false ∧ ∃ y e, w.yearEnd = some y ∧ w.endDate = some e ∧ y < e)

/-- 1년의 근로를 마친 다음 날 근로관계가 없었음이 드러났다. -/
def EndedByYearEnd (w : World) : Prop :=
  w.outlasted = some false ∨
  (w.outlasted ≠ some true ∧ ∃ y e, w.yearEnd = some y ∧ w.endDate = some e ∧ e ≤ y)

/-- 1년 근로에 따른 연차휴가를 쓸 권리(제60조 제1항)가 생겼다. 제60조 제2항의 1개월 개근에 따른 휴가는 여기에 넣지 않는다.
[법리] 달리 정하지 않았으면 전년도 1년의 근로를 마친 다음 날 생기므로, 그 전에 근로관계가 끝나면 생기지 않는다
(2016다48297, 2021다227100). 주 15시간 미만인 근로자에게는 제60조가 적용되지 않으므로(제18조 제3항) 15시간 이상임이 드러나야 한다. -/
def LeaveAccrued (w : World) : Prop :=
  Covered w ∧ w.under15 = some false ∧ RateMet w ∧ (RelationAfter w ∨ w.earlierAccrual = some true)

/-- 1년 근로에 따른 연차휴가권(제60조 제1항)이 생기지 않았음이 드러났다: 1년의 근로를 마친 다음 날 근로관계가 없었고, 생기는 때를
앞당겨 정하지도 않았다. 인원수나 출근율을 모른다는 이유로는 서지 않는다. -/
def NoLeaveAccrued (w : World) : Prop := EndedByYearEnd w ∧ w.earlierAccrual ≠ some true

/-- 1년 근로에 따른 휴가의 기본 일수(가산휴가 제외). 개근 여부는 `full`. 1989. 3. 29. 전의 일수는 원문을 보지 못해 `none`. -/
def baseDays (l : LeaveLaw) (full : Bool) : Option Nat :=
  match l with
  | .act6974 => some 15
  | .act4099 => some (if full then 10 else 8)
  | .before1989 => none

/-- 근속 `years`년을 마친 근로자의 휴가 일수(법률 제6974호부터, 제60조 제1항·제4항). 최초 1년을 넘는 매 2년에 1일을 더하고
25일이 한도다. -/
def daysAfter (years : Nat) : Nat := min 25 (15 + (years - 1) / 2)

/-- 입사 후 2년까지 줄 수 있는 연차휴가의 최대 일수가 `n`이다(입사 첫해에 매월 개근하고 80% 이상 출근한 경우의 일수이고,
그 근로자가 실제로 그만큼 얻었다는 뜻은 아니다). 첫 1년을 다 채우기 전에 끝난 근로관계에는 말하지 않는다.
* 1년만 근로하고 근로관계가 끝났으면 제60조 제2항의 11일뿐이다. [법리] 2021다227100.
* 1년을 넘겨 근로했으면 11일에 제1항의 15일을 더한 26일이다. [법리] 2022다245419.
  첫해에 쓴 휴가를 15일에서 빼던 제60조 제3항은 법률 제15108호(2018. 5. 29. 시행)로 삭제되었다. 그 전에 첫 1년이 끝났으면
  합계 15일이다. 첫 1년이 2018. 5. 28. 끝난 경우는 적용례가 없어 정하지 않는다.
주 15시간 미만인 근로자에게는 제60조가 적용되지 않고(제18조 제3항), 단시간근로자의 휴가는 시간 단위로 비례해 정하므로(시행령 별표 2)
둘 다 아님이 드러나야 한다. -/
def MaxFirstLeave (w : World) (n : Nat) : Prop :=
  Covered w ∧ w.under15 = some false ∧ w.partTime = some false ∧ w.leaveLaw = some .act6974 ∧ w.yearNo = some 1 ∧ w.earlierAccrual ≠ some true ∧
  ((((w.outlasted = some false ∧ ∀ y e, w.yearEnd = some y → w.endDate = some e → e = y) ∨ (w.outlasted ≠ some true ∧ ∃ y, w.yearEnd = some y ∧ w.endDate = some y)) ∧ n = 11) ∨
   (RelationAfter w ∧ ∃ y, w.yearEnd = some y ∧ ((20180529 ≤ y ∧ n = 26) ∨ (y < 20180528 ∧ n = 15))))

/-- 연차휴가수당을 청구할 수 있다.
[법리] 휴가권을 얻은 뒤 1년 안에 쓰지 않았거나 그 전에 근로관계가 끝나 쓸 수 없게 되면 그 일수의 수당을 청구할 수 있다
(2003다48549, 2016다48297). 제61조의 사용 촉진 조치를 했으면 보상할 의무가 없지만, [법리] 지정한 휴가일의 근로를 사용자가
받아들였으면 그렇지 않다(2019다279283). -/
def LeavePay (w : World) : Prop :=
  LeaveAccrued w ∧ w.unused = some true ∧ (w.lapsed = some true ∨ ∃ e, w.endDate = some e) ∧
  (w.promoted61 ≠ some true ∨ w.acceptedOnLeaveDay)

/-- 연차휴가수당은 통상임금을 기초로 산정한다. 제60조 제5항은 취업규칙 등에서 정하는 통상임금 또는 평균임금을 지급하도록 한다.
[법리] 취업규칙 등에서 산정 기준을 정하지 않았으면 그 성질상 통상임금을 기초로 하고, 쓰지 못한 휴가에 대한 수당도 같다
(2018다239110 s34·s35). 수당을 청구할 권리가 있는지는 `LeavePay`가 정한다. -/
def LeavePayOnOrdinary (w : World) : Prop := w.leaveBasisSet = some false

/-- 출근하지 않은 기간을 출근율 계산에서 다루는 방법.
* 업무상 재해 휴업, 임신 중 보호휴가: 출근으로 본다(제60조 제6항 제1호·제2호, 2027. 6. 10.부터 제7항).
  [법리] 업무상 재해 휴업은 기간의 길이를 묻지 않는다(2014다232296).
* 육아휴직: 2018. 5. 29. 뒤 신청부터 출근으로 본다(법률 제15108호 부칙 제2조). [법리] 그 전에는 뺀다(2011다4629).
* [법리] 적법한 직장폐쇄는 빼고(2013도7896, 2015다66052), 그 기간에 위법한 쟁의행위에 참가했으면 결근으로 본다(2015다66052).
  위법한 직장폐쇄는 출근으로 보되, 직장폐쇄가 없었어도 쟁의행위에 참가했을 것이 명백한 경우는 여기서 정하지 않는다(2015다66052).
* [법리] 정당한 쟁의행위는 빼고(2011다4629), 위법한 쟁의행위는 결근으로 본다(2015다66052).
* [법리] 노조전임기간은 뺀다(2015다66052).
* [법리] 무효인 해고로 출근하지 못한 기간은 출근으로 본다(2011다95519).
* [법리] 정직·직위해제 기간을 소정근로일수에 넣고 출근일수에서 빼는 취업규칙은 유효하다(2008다41666).
  정직·직위해제가 무효이면 근로자의 책임으로 결근한 것이 아니므로 이 규정으로 결근이라 하지 않는다. 그 기간을 출근으로 볼지는 직접 말한
  판결을 옮기지 않아 정하지 않는다. -/
inductive Counted (w : World) : Treatment → Prop
  | injury : w.absence = some .occupationalInjury → Counted w .attended
  | maternity : w.absence = some .maternity → Counted w .attended
  | childcareOld : w.absence = some .childcareLeave → (∃ d, (w.childcareRequested = some d ∨ w.childcareStart = some d) ∧ d < 20180529) → Counted w .excluded
  | childcareNew : w.absence = some .childcareLeave → (∃ d, w.childcareRequested = some d ∧ 20180529 ≤ d) → Counted w .attended
  | lockoutLawful : w.absence = some .lockout → w.lockoutLawful → w.joinedStrike = some false → Counted w .excluded
  | lockoutJoined : w.absence = some .lockout → w.lockoutLawful → w.joinedStrike = some true → Counted w .absent
  | lockoutUnlawful : w.absence = some .lockout → ¬ w.lockoutLawful → ¬ w.wouldHaveStruck → Counted w .attended
  | strikeLawful : w.absence = some .strike → w.strikeLawful → Counted w .excluded
  | strikeUnlawful : w.absence = some .strike → ¬ w.strikeLawful → Counted w .absent
  | unionOfficer : w.absence = some .unionOfficer → Counted w .excluded
  | dismissalVoid : w.absence = some .dismissal → w.dismissalVoid → Counted w .attended
  | suspension : w.absence = some .suspensionByRule → ¬ w.suspensionVoid → Counted w .absent

/-- [법리] 노선 여객자동차운송사업처럼 운영의 정시성이 중요한 사업에서 단체협약이 휴가 청구의 기한을 정했는데 근로자가
불가피한 사유 없이 그 기한을 지키지 않고 청구하는 것은 사업 운영에 막대한 지장을 주는 경우에 해당한다. 특별한 사정이 있으면
그렇지 않다(2021도11886 s18~s20). -/
def LateClaimHindrance (w : World) : Prop :=
  w.routeBus = some true ∧ w.claimDeadline = some true ∧ w.claimLate = some true ∧ ¬ w.lateUnavoidable ∧ ¬ w.changeAbusive

/-- 청구한 시기에 휴가를 주는 것이 사업 운영에 막대한 지장이 있다(제60조 제5항 단서): 그렇다는 판단이 있거나 `LateClaimHindrance`다. -/
def GreatHindrance (w : World) : Prop := w.hindrance ∨ LateClaimHindrance w

/-- 청구한 시기에 휴가를 주어야 한다(제60조 제5항. 2027. 6. 10.부터 제6항. 1997. 3. 13. 전 제48조 제3항).
[법리] 근로자가 시기를 특정해 청구해야 한다. 다만 사용자가 휴가권 자체를 인정하지 않는 등으로 그 행사를 미리 막았으면
시기를 정하지 않은 청구로도 된다(99도317). 막대한 지장이 있으면 사용자가 시기를 바꿀 수 있고, 바꾸지 않았으면 청구한 시기에 주어야 한다(92누404).
주 15시간 미만인 근로자에게는 제60조가 적용되지 않는다(제18조 제3항). -/
def MustGrant (w : World) : Prop :=
  Covered w ∧ w.under15 = some false ∧ w.leaveHeld = some true ∧ (w.requested = some true ∨ (w.demanded = some true ∧ w.precluded)) ∧
  ¬ (GreatHindrance w ∧ w.timeChanged = some true)

/-- 청구한 시기에 휴가를 줄 의무가 없음이 드러났다: 남은 휴가가 없었거나, 시기를 특정해 청구하지 않았고 그 행사를 미리 막지도 않았거나,
막대한 지장이 있어 사용자가 시기를 바꾸었다. 인원수를 모른다는 이유로는 서지 않는다. -/
def NoGrant (w : World) : Prop :=
  w.leaveHeld = some false ∨ (w.requested = some false ∧ (w.demanded = some false ∨ ¬ w.precluded)) ∨
  (GreatHindrance w ∧ w.timeChanged = some true)

/-! ## 규칙에 관한 일반 정리 -/

/-- 소정근로 대가가 아님이 드러나면 어느 법리에서도 통상임금이 아니다. -/
theorem not_ordinary_of_notForWork (w : World) (h : NotForWork w) : ¬ Ordinary w := fun o => o.1.2 h

/-- 배제 사유가 드러나면 통상임금이 아니다. -/
theorem not_ordinary_of (w : World) (h : NotOrdinary w) : ¬ Ordinary w := by
  rintro ⟨hw, hr, hu, hn⟩
  rcases h with h | h | h | h | ⟨ho, hb⟩
  · exact hw.2 h
  · simp [Regular, h] at hr
  · simp [Uniform, h] at hu
  · simp [Uniform, h.1, h.2] at hu
  · rcases hn with hn | hf
    · rcases hn with ⟨_, hn⟩ | hp
      · exact hn ho.1
      · simp [ho.2] at hp
    · exact hf.2 hb

/-- 부양가족에 따라 주는 임금은 통상임금이 아니다. -/
theorem not_ordinary_of_family (w : World) (h : w.recipients = some .byFamily) : ¬ Ordinary w := by
  intro o; have u := o.2.2.1; simp [Uniform, h] at u

/-- 정한 주기가 없으면 통상임금이 아니다. -/
theorem not_ordinary_of_irregular (w : World) (h : w.schedule = some .irregular) : ¬ Ordinary w := by
  intro o; have r := o.2.1; simp [Regular, h] at r

/-- 복지포인트는 통상임금이 아니다. -/
theorem not_ordinary_of_notWage (w : World) (h : NotWage w) : ¬ Ordinary w := by
  intro o; have r := o.2.1; simp only [NotWage] at h; simp [Regular, h] at r

/-- 종래 법리가 적용되면 새 법리는 적용되지 않는다. -/
theorem not_new_of_old (w : World) (h : OldDoctrine w) : ¬ NewDoctrine w := by
  rintro (⟨_, hn⟩ | hpar)
  · exact hn h.1
  · simp [h.2] at hpar

/-- 종래 법리에서 고정성을 깨는 조건이 있으면 통상임금이 아니다. -/
theorem not_ordinary_of_old (w : World) (h : OldDoctrine w) (hb : BreaksFixity w) : ¬ Ordinary w := by
  rintro ⟨_, _, _, hn | hf⟩
  · exact not_new_of_old w h hn
  · exact hf.2 hb

/-- 8시간 이내의 휴일근로에는 겹쳐 가산하지 않는다. -/
theorem not_double_of_within8 (w : World) {m : Nat} (h : w.dayMin = some m) (hm : m ≤ 480) : ¬ DoublePremium w := by
  rintro ⟨_, ⟨m', hm', hlt⟩, _⟩
  rw [h] at hm'; cases hm'; exact absurd hlt (Nat.not_lt.mpr hm)

/-- `NoDouble`이면 `DoublePremium`이 아니다. -/
theorem not_double_of (w : World) (h : NoDouble w) : ¬ DoublePremium w := by
  rcases h with ⟨_, _, n, hn, hle⟩ | h
  · exact not_double_of_within8 w hn hle
  · rintro ⟨⟨_, _, ⟨hk, hs⟩, _⟩, _, _⟩
    rcases h with h | h | h
    · simp [h] at hk
    · simp [h] at hk
    · exact hs h

/-- 적법하게 대체된 휴일의 근로는 휴일근로가 아니다. -/
theorem not_holidayPremium_of_substituted (w : World) (h : Substituted w) : ¬ HolidayPremium w := fun p => p.2.2.1.2 h

/-- 승인이 없으면 감시·단속적 근로의 적용 제외에 해당하지 않는다. -/
theorem not_watchExempt_of_no_approval (w : World) (h : w.approval = some false) : ¬ WatchExempt w := by
  simp [WatchExempt, h]

/-- 적용 제외가 아님이 드러났으면 적용 제외에 해당하지 않는다. -/
theorem not_exempt_of (w : World) (h : NotExempt63 w) : ¬ Exempt63 w := by
  obtain ⟨hi, hw, hs, hc⟩ := h
  rintro (h | h | ⟨h, ha⟩ | h | h)
  · simp [hi] at h
  · simp [hi] at h
  · rcases hw with hw | hw
    · exact hw h
    · simp [hw] at ha
  · exact hs h
  · exact hc h

/-- 제63조에 해당하면 연장·휴일근로 가산도, 겹침 가산도, 한도 위반도 없다. -/
theorem none_of_exempt (w : World) (h : Exempt63 w) :
    ¬ OvertimePremium w ∧ ¬ HolidayPremium w ∧ ¬ DoublePremium w ∧ ¬ OverWeekLimit w :=
  ⟨fun p => not_exempt_of w p.2.1 h, fun p => not_exempt_of w p.2.1 h, fun p => not_exempt_of w p.1.2.1 h,
    fun p => not_exempt_of w p.2.1 h⟩

/-- 관리·감독자에게 통상임금 상당의 수당도 없다고 한 경우에는 가산임금도 없다. -/
theorem not_premium_of_noExtraPay (w : World) (h : NoExtraPay w) : ¬ OvertimePremium w ∧ ¬ HolidayPremium w :=
  ⟨(none_of_exempt w (Or.inr (Or.inr (Or.inr (Or.inl h.1))))).1, (none_of_exempt w (Or.inr (Or.inr (Or.inr (Or.inl h.1))))).2.1⟩

/-- 근로관계가 끝났음이 드러났으면 이어진 것이 아니다. -/
theorem not_after_of_ended (w : World) (h : EndedByYearEnd w) : ¬ RelationAfter w := by
  rintro (ho | ⟨hf, y, e, hy, he, hlt⟩)
  · rcases h with h | ⟨h, _⟩
    · rw [ho] at h; cases h
    · exact h ho
  · rcases h with h | ⟨_, y', e', hy', he', hle⟩
    · exact hf h
    · rw [hy] at hy'; cases hy'
      rw [he] at he'; cases he'
      exact absurd hlt (Nat.not_lt.mpr hle)

/-- 1년의 근로를 마친 날까지 근로관계가 끝났고 달리 정하지 않았으면 제60조 제1항의 휴가권이 생기지 않는다. -/
theorem not_accrued_of_ended (w : World) (h : EndedByYearEnd w) (hs : w.earlierAccrual ≠ some true) :
    ¬ LeaveAccrued w := by
  rintro ⟨_, _, _, h' | hs'⟩
  · exact not_after_of_ended w h h'
  · exact hs hs'

/-- `NoLeaveAccrued`이면 `LeaveAccrued`가 아니다. -/
theorem not_accrued_of (w : World) (h : NoLeaveAccrued w) : ¬ LeaveAccrued w := not_accrued_of_ended w h.1 h.2

/-- `NoGrant`이면 `MustGrant`가 아니다. -/
theorem not_mustGrant_of (w : World) (h : NoGrant w) : ¬ MustGrant w := by
  rintro ⟨_, _, hl, hr, hn⟩
  rcases h with h | ⟨h, hd⟩ | h
  · simp [hl] at h
  · rcases hr with hr | ⟨hr, hp⟩
    · simp [hr] at h
    · rcases hd with hd | hd
      · simp [hr] at hd
      · exact hd hp
  · exact hn h

/-- 시기를 특정해 청구하지 않았으면 그 시기에 휴가를 줄 의무가 없다. -/
theorem not_mustGrant_of_no_request (w : World) (h : w.requested = some false) (hp : ¬ w.precluded) :
    ¬ MustGrant w := by
  simp [MustGrant, h, hp]

/-- 모델을 적을 때 쓰는 기본값. -/
def World.base : World where
  headcount := none
  formerSpecial := none
  publicBody := none
  finance := none
  government := none
  workFirst := none
  workLast := none
  lowerRuling := none
  basePayShare := none
  parallel := none
  recipients := none
  schedule := none
  employedCond := none
  condDays := none
  schedDays := none
  proRata := none
  performance := none
  guaranteed := none
  extraQualification := none
  variesWithActual := none
  statutoryAllowance := none
  weeklyPaidHours := none
  dayMin := none
  weekWorkdayMin := none
  weekHolidayMin := none
  adopted40 := none
  dayKind := none
  substituteBasis := none
  substituteNotice := none
  repAgreement := none
  shorterLimit := none
  partTime := none
  under15 := none
  flexHours := none
  atNight := none
  nightHours := none
  hourlyWage100 := none
  extraPayRule := none
  industry := none
  approval := none
  leaveLaw := none
  schedYear := none
  attendYear := none
  attendedAtLeast := none
  yearEnd := none
  yearNo := none
  endDate := none
  outlasted := none
  earlierAccrual := none
  unused := none
  lapsed := none
  promoted61 := none
  absence := none
  joinedStrike := none
  childcareRequested := none
  childcareStart := none
  requested := none
  demanded := none
  leaveHeld := none
  timeChanged := none
  routeBus := none
  claimDeadline := none
  claimLate := none
  leaveBasisSet := none
  forWork := False
  basisTiedToWork := False
  fixedInAdvance := False
  watchWork := False
  unityWithManagement := False
  hoursDiscretion := False
  confidentialWork := False
  lockoutLawful := False
  strikeLawful := False
  dismissalVoid := False
  suspensionVoid := False
  hindrance := False
  lateUnavoidable := False
  changeAbusive := False
  wouldHaveStruck := False
  precluded := False
  acceptedOnLeaveDay := False

/-! ## 경계와 반례의 확인 -/

section Tests

/-- 재직조건이 있고 일할 지급이 없는 정기상여금. -/
private def bonus : World :=
  { World.base with recipients := some .all, schedule := some .periodic, employedCond := some true, proRata := some false, forWork := True, fixedInAdvance := True }

/-- 2024. 12. 19. 제공한 근로부터 통상임금이다. -/
example : Ordinary { bonus with workFirst := some 20241219, workLast := some 20241219 } := by
  refine ⟨⟨Or.inr trivial, ?_⟩, rfl, Or.inl rfl, Or.inl (Or.inl ⟨⟨_, rfl, by decide⟩, ?_⟩)⟩
  · simp [NotForWork, OverSchedDays, PurePerformance, bonus, World.base]
  · simp [WorkedBefore, bonus, World.base]

/-- 병행사건이 아니면 2024. 12. 18.까지는 아니다. -/
example : ¬ Ordinary { bonus with workFirst := some 20241218, workLast := some 20241218, parallel := some false } :=
  not_ordinary_of_old _ ⟨Or.inl ⟨_, rfl, by decide⟩, rfl⟩
    (Or.inl ⟨rfl, rfl⟩)

/-- 병행사건이면 그 전의 근로에도 새 법리가 적용된다. -/
example : NewDoctrine { bonus with workFirst := some 20150101, workLast := some 20151231, parallel := some true } :=
  Or.inr rfl

/-- 2024. 12. 19.에 걸친 기간 전체에 대해서는 새 법리도 종래 법리도 서지 않는다. 쟁점을 나누어야 한다. -/
example : ¬ WorkedBefore { bonus with workFirst := some 20240101, workLast := some 20251231 } := by
  simp [WorkedBefore, bonus, World.base]

/-- 근로한 때를 모르면 재직조건만으로 부정 결론이 나오지 않는다: 같은 조건에서 통상임금인 세계가 있다. -/
example : ∃ w : World, w.employedCond = some true ∧ w.proRata = some false ∧ Ordinary w :=
  ⟨{ bonus with workFirst := some 20250101, workLast := some 20250101 }, rfl, rfl,
    ⟨Or.inr trivial, by simp [NotForWork, OverSchedDays, PurePerformance, bonus, World.base]⟩, rfl, Or.inl rfl,
    Or.inl (Or.inl ⟨⟨_, rfl, by decide⟩, by simp [WorkedBefore, bonus, World.base]⟩)⟩

/-- 근무일수 조건이 소정근로일수와 같으면 배제 사유가 아니고, 하루라도 넘으면 새 법리에서도 통상임금이 아니다. -/
example : ¬ OverSchedDays { World.base with condDays := some 22, schedDays := some 22 } := by
  rintro ⟨c, s, hc, hs, h⟩; cases hc; cases hs; exact absurd h (by decide)
example (w : World) (h1 : w.condDays = some 23) (h2 : w.schedDays = some 22) : ¬ Ordinary w :=
  not_ordinary_of_notForWork w (Or.inl ⟨_, _, h1, h2, by decide⟩)

/-- 1주 40시간에 유급 주휴 8시간이면 월 209시간, 토요일 8시간까지 유급이면 243시간이다. -/
example : MonthlyHours { World.base with weeklyPaidHours := some 48 } 209 := ⟨48, rfl, by decide, by decide⟩
example : MonthlyHours { World.base with weeklyPaidHours := some 56 } 243 := ⟨56, rfl, by decide, by decide⟩
example : ¬ MonthlyHours { World.base with weeklyPaidHours := some 48 } 226 := by
  rintro ⟨h, hh, h1, h2⟩; cases hh; exact absurd h2 (by decide)

/-- 휴일 8시간은 겹쳐 가산하지 않고, 8시간을 넘으면 겹쳐 가산한다. -/
example (w : World) (h : w.dayMin = some 480) : ¬ DoublePremium w := not_double_of_within8 w h (by decide)
example : DoublePremium { World.base with headcount := some 20, industry := some .other, dayMin := some 481, dayKind := some .legalHoliday, workFirst := some 20180320 } :=
  ⟨⟨⟨_, rfl, by decide, fun _ _ => Or.inr (by decide)⟩, ⟨rfl, Or.inl id, fun h => h.1, id⟩, ⟨Or.inl rfl, by simp [Substituted, World.base]⟩,
    by intro d hd; cases hd; decide⟩, ⟨_, rfl, by decide⟩, Or.inr ⟨_, rfl, by decide⟩⟩

/-- 1주 52시간은 한도 안이고 1분이라도 넘으면 한도를 넘는다(2016년). -/
example : WithinWeekLimit { World.base with flexHours := some false, workFirst := some 20160104, workLast := some 20160104, weekWorkdayMin := some 3120 } :=
  ⟨by simp [World.base], rfl, _, _, _, _, ⟨rfl, rfl, by decide, .h40all (by decide), .h40all (by decide)⟩, .before _ rfl (Or.inl (by decide)),
    .before _ rfl (Or.inl (by decide)), Or.inl (by decide)⟩
example : OverWeekLimit { World.base with headcount := some 20, industry := some .other, flexHours := some false, workFirst := some 20160104, workLast := some 20160104, weekWorkdayMin := some 3121 } :=
  ⟨⟨_, rfl, by decide, fun _ _ => Or.inr (by decide)⟩, ⟨rfl, Or.inl id, fun h => h.1, id⟩, rfl, _, _, _, _, ⟨rfl, rfl, by decide, .h40all (by decide), .h40all (by decide)⟩,
    .before _ rfl (Or.inl (by decide)), .before _ rfl (Or.inl (by decide)),
    Or.inr ⟨rfl, _, .after3 (Or.inl (by decide)), by decide⟩⟩

/-- 특례업종이 아닌 300명 사업장은 2018. 7. 1.부터 휴일근로 8시간을 1주에 넣는다. 그 전날까지는 넣지 않는다. -/
example : OverWeekLimit { World.base with industry := some .other, flexHours := some false, headcount := some 300, formerSpecial := some false, workFirst := some 20180701, workLast := some 20180701, weekWorkdayMin := some 3120, weekHolidayMin := some 480 } :=
  ⟨⟨_, rfl, by decide, fun _ _ => Or.inr (by decide)⟩, ⟨rfl, Or.inl id, fun h => h.1, id⟩, rfl, _, _, _, _,
    ⟨rfl, rfl, by decide, .h40all (by decide), .h40all (by decide)⟩,
    .after _ _ rfl rfl (Or.inr ⟨20180701, by decide, by decide⟩), .after _ _ rfl rfl (Or.inr ⟨20180701, by decide, by decide⟩),
    Or.inr ⟨rfl, _, .after3 (Or.inl (by decide)), by decide⟩⟩
example : WithinWeekLimit { World.base with flexHours := some false, headcount := some 300, workFirst := some 20180630, workLast := some 20180630, weekWorkdayMin := some 3120, weekHolidayMin := some 480 } :=
  ⟨by simp [World.base], rfl, _, _, _, _, ⟨rfl, rfl, by decide, .h40all (by decide), .h40all (by decide)⟩, .before _ rfl (Or.inl (by decide)),
    .before _ rfl (Or.inl (by decide)), Or.inl (by decide)⟩

/-- 종전 특례업종은 2019. 7. 1.부터이고, 특례업종인지 모르면 정하지 않는다. -/
example : startWeek7 { World.base with headcount := some 300, formerSpecial := some true } = some 20190701 := by decide
example : startWeek7 { World.base with headcount := some 300 } = none := by decide

/-- 막대한 지장이 있어도 사용자가 시기를 바꾸지 않았으면 청구한 시기에 주어야 한다. -/
example : MustGrant { World.base with headcount := some 20, under15 := some false, leaveHeld := some true, requested := some true, timeChanged := some false, hindrance := True } :=
  ⟨⟨_, rfl, by decide, fun _ _ => Or.inr (by decide)⟩, rfl, rfl, Or.inl rfl, by rintro ⟨_, h⟩; cases h⟩

/-- 정한 기한이 지나 청구했어도 불가피한 사유가 있었으면 그 이유로는 휴가를 거절하지 못하고, 노선버스 사업이 아니면 이 법리를 쓰지 않는다. -/
example (w : World) (h : w.lateUnavoidable) : ¬ LateClaimHindrance w := fun p => p.2.2.2.1 h
example (w : World) (h : w.routeBus = none) : ¬ LateClaimHindrance w := fun p => by have := p.1; simp [h] at this

/-- 야간근로 117시간, 시급 0.82불이면 가산금은 47.97불이고 본임금까지 합한 액수(143.91불)가 아니다. -/
example : NightSurcharge { World.base with atNight := some true, nightHours := some 117, hourlyWage100 := some 82 } 4797 :=
  ⟨rfl, _, _, rfl, rfl, by decide⟩
example : ¬ NightSurcharge { World.base with atNight := some true, nightHours := some 117, hourlyWage100 := some 82 } 14391 := by
  rintro ⟨_, h, r, hh, hr, e⟩; cases hh; cases hr; exact absurd e (by decide)

/-- 급여규정이 관리·감독자에게도 수당을 주기로 했으면 수당이 없다고 하지 않는다. 매년 배정한다는 것만으로 복지포인트라고 하지 않는다. -/
example (w : World) (h : w.extraPayRule = some true) : ¬ NoExtraPay w := fun p => by have := p.2; simp [h] at this
example (w : World) (h : w.schedule = some .periodic) : ¬ NotWage w := by simp [NotWage, h]

/-- 10명 사업장에서 2020년의 관공서 공휴일은 유급휴일이 아니고 2022. 1. 1.부터 유급휴일이다. -/
example : startPublicHoliday { World.base with headcount := some 10 } = some 20220101 := by decide

/-- 주 40시간제의 단계 시행과 가산율 특례의 끝. -/
example : start40 { World.base with headcount := some 299 } = some 20060701 := by decide
example : start40 { World.base with headcount := some 300 } = some 20050701 := by decide
example : overtimeRate 20060701 20090630 true = 25 := by decide
example : overtimeRate 20060701 20090701 true = 50 := by decide

/-- 1년을 마친 날 끝난 근로관계에는 15일이 생기지 않고 최대 11일, 하루 더 이어지면 26일이다. -/
example : MaxFirstLeave { World.base with leaveLaw := some .act6974, yearNo := some 1, yearEnd := some 20180731, endDate := some 20180731, headcount := some 20, under15 := some false, partTime := some false } 11 :=
  ⟨⟨_, rfl, by decide, fun _ _ => Or.inr (by decide)⟩, rfl, rfl, rfl, rfl, by simp [World.base],
    Or.inl ⟨Or.inr ⟨by simp [World.base], _, rfl, rfl⟩, rfl⟩⟩
example : MaxFirstLeave { World.base with leaveLaw := some .act6974, yearNo := some 1, yearEnd := some 20180731, endDate := some 20180801, headcount := some 20, under15 := some false, partTime := some false } 26 :=
  ⟨⟨_, rfl, by decide, fun _ _ => Or.inr (by decide)⟩, rfl, rfl, rfl, rfl, by simp [World.base],
    Or.inr ⟨Or.inr ⟨by simp [World.base], _, _, rfl, rfl, by decide⟩, _, rfl, Or.inl ⟨by decide, rfl⟩⟩⟩

/-- 가산휴가: 만 1·2년 15일, 3년 16일, 21년부터 25일. -/
example : (daysAfter 1, daysAfter 2, daysAfter 3, daysAfter 20, daysAfter 21, daysAfter 30) = (15, 15, 16, 24, 25, 25) := by
  decide

/-- 출근율 80%는 채운 것이고 하루가 모자라면 아니다. -/
example : RateMet { World.base with leaveLaw := some .act6974, schedYear := some 250, attendYear := some 200 } :=
  ⟨_, rfl, Or.inl ⟨_, _, rfl, rfl, by decide, by decide⟩⟩
example : ¬ RateMet { World.base with leaveLaw := some .act6974, schedYear := some 250, attendYear := some 199 } := by
  rintro ⟨l, hl, ⟨s, a, hs, ha, _, h⟩ | ⟨p, hp, _⟩⟩
  · cases hl; cases hs; cases ha; exact absurd h (by decide)
  · cases hp

/-- 상시 4명 사업장에는 가산임금 규정이 적용되지 않는다. -/
example (w : World) (h : w.headcount = some 4) : ¬ OvertimePremium w :=
  fun ⟨⟨n, hn, h5, _⟩, _⟩ => by rw [h] at hn; cases hn; exact absurd h5 (by decide)

/-- 그날의 근로로 채워지는 하루 조건은 고정성을 깨지 않고, 이틀 조건은 깬다. -/
example : ¬ BreaksFixity { World.base with condDays := some 1, proRata := some false } := by
  simp [BreaksFixity, PurePerformance, World.base]
example : BreaksFixity { World.base with condDays := some 2, proRata := some false } :=
  Or.inr (Or.inl ⟨⟨2, rfl, by decide⟩, rfl⟩)

/-- 기준근로시간이 더 짧은 근로자에게는 1주 40시간·52시간 기준으로 결론을 내지 않는다. -/
example (w : World) (h : w.shorterLimit = some true) : ¬ WithinStdWeek w ∧ ¬ WithinWeekLimit w ∧ ¬ NoOvertime w :=
  ⟨fun p => p.1 h, fun p => p.1 h, fun p => p.1 h⟩

/-- 취업규칙의 근거와 사전 특정만으로는 근로자의 날과 관공서 공휴일이 대체되지 않는다. -/
example : ¬ Substituted { World.base with dayKind := some .laborDay, substituteBasis := some true, substituteNotice := some true } := by
  simp [Substituted, World.base]
example : ¬ Substituted { World.base with dayKind := some .publicHoliday, substituteBasis := some true, substituteNotice := some true } := by
  simp [Substituted, World.base]

/-- 첫해를 채우지 못하고 끝난 근로관계에는 최대 11일을 말하지 않는다. -/
example : ¬ MaxFirstLeave { World.base with leaveLaw := some .act6974, yearNo := some 1, yearEnd := some 20181231, endDate := some 20180630, outlasted := some false } 11 := by
  simp [MaxFirstLeave, RelationAfter, World.base]

/-- 인원수를 모르는 단계 시행 기간에는 연장근로가 없다고 하지 않는다(2008년). -/
example : ¬ NoOvertime { World.base with partTime := some false, flexHours := some false, workFirst := some 20080107, workLast := some 20080107, dayMin := some 480, weekWorkdayMin := some 2640 } := by
  rintro ⟨_, _, _, _, d, e, m, s, ⟨hd, _, _, hs, _⟩, hm, hle⟩
  cases hd; cases hm
  cases hs with
  | h48 h => exact absurd h (by decide)
  | h46 _ h => exact absurd h (by decide)
  | h44big _ h _ => exact absurd h (by decide)
  | h44 _ h =>
    rcases h with ⟨h, _⟩ | ⟨s, hs, _⟩
    · exact absurd h (by decide)
    · simp [start40, statutory40, World.base] at hs
  | h40 _ => exact absurd hle (by decide)
  | h40all h => exact absurd h (by decide)

/-! ### 고치기 전에 틀린 결론이 서던 반례 -/

/-- 지적 4(제63조): 관리·감독 업무 종사자가 휴일에 9시간, 한 주에 휴일 아닌 날만 53시간을 일했다. 고치기 전에는 연장·휴일·겹침
가산과 한도 위반이 모두 섰다. -/
private def manager : World :=
  { World.base with headcount := some 20, industry := some .other, workFirst := some 20160104, workLast := some 20160104, dayMin := some 540, weekWorkdayMin := some 3180, dayKind := some .agreedHoliday, unityWithManagement := True, hoursDiscretion := True }
example : ¬ OvertimePremium manager ∧ ¬ HolidayPremium manager ∧ ¬ DoublePremium manager ∧ ¬ OverWeekLimit manager :=
  none_of_exempt _ (Or.inr (Or.inr (Or.inr (Or.inl ⟨trivial, trivial⟩))))

/-- 지적 4: 농림 사업도 같다. -/
example (w : World) (h : w.industry = some .farming) :
    ¬ OvertimePremium w ∧ ¬ HolidayPremium w ∧ ¬ DoublePremium w ∧ ¬ OverWeekLimit w := none_of_exempt w (Or.inl h)

/-- 지적 4: 사업의 종류를 모르면 가산임금의 결론도 적용 제외의 결론도 내지 않는다. -/
example (w : World) (h : w.industry = none) : ¬ OvertimePremium w := fun p => by have := p.2.1.1; simp [h] at this
example : ¬ Exempt63 { World.base with dayMin := some 540 } ∧ ¬ NotExempt63 { World.base with dayMin := some 540 } := by
  simp [Exempt63, NotExempt63, WatchExempt, SupervisorExempt, World.base]

/-- 지적 4: 감시적 근로로 보이는데 승인 여부를 모르면 적용 제외가 아니라고 하지 않는다. -/
example : ¬ NotExempt63 { World.base with industry := some .other, watchWork := True } := by
  simp [NotExempt63, World.base]

/-- 지적 5(인원수): 인원수를 모르면 가산임금, 휴가권, 최대 일수, 시기 지정 어느 것도 서지 않는다. 고치기 전에는 5명 이상으로 보고 섰다. -/
example (w : World) (h : w.headcount = none) :
    ¬ OvertimePremium w ∧ ¬ NightPremium w ∧ ¬ LeaveAccrued w ∧ ¬ MaxFirstLeave w 26 ∧ ¬ MustGrant w := by
  have c : ¬ Covered w := by rintro ⟨n, hn, _⟩; rw [h] at hn; cases hn
  exact ⟨fun p => c p.1, fun p => c p.1, fun p => c p.1, fun p => c p.1, fun p => c p.1⟩

/-- 지적 5: 인원수를 모른다는 것만으로는 휴가권이 없다거나 휴가를 줄 의무가 없다는 결론도 서지 않는다. -/
example : ¬ NoLeaveAccrued World.base ∧ ¬ NoGrant World.base := by
  simp [NoLeaveAccrued, EndedByYearEnd, NoGrant, GreatHindrance, LateClaimHindrance, World.base]

/-- 지적 6(단시간근로자): 하루 4시간을 일하기로 한 사람이 2016년에 하루 7시간, 한 주 35시간을 일했다. 고치기 전에는 연장근로가 없고
휴일이어도 겹쳐 가산하지 않는다는 결론이 섰다. -/
private def partTimer : World :=
  { World.base with headcount := some 20, partTime := some true, under15 := some false, flexHours := some false, workFirst := some 20160104, workLast := some 20160104, dayMin := some 420, weekWorkdayMin := some 2100 }
example : ¬ NoOvertime partTimer ∧ ¬ NoDouble partTimer := by
  simp [NoOvertime, NoDouble, NotHolidayWork, Substituted, partTimer, World.base]

/-- 지적 6: 단시간근로자의 휴가 일수를 26일이라고 하지 않는다. -/
example (w : World) (h : w.partTime = some true) (n : Nat) : ¬ MaxFirstLeave w n := fun p => by
  have := p.2.2.1; simp [h] at this

/-- 지적 6(탄력적 근로시간제): 한 주 60시간, 하루 10시간을 일했다. 고치기 전에는 연장근로 가산임금과 한도 위반이 섰다. -/
example (w : World) (h : w.flexHours = some true) : ¬ OvertimePremium w ∧ ¬ OverWeekLimit w := by
  constructor <;> intro p <;> have := p.2.2.1 <;> simp [h] at this

/-- 지적 6: 탄력적 근로시간제에서 32시간으로 정한 주에 50시간을 일하면 정한 시간을 18시간 넘는다. 고치기 전에는 한도 안이라는 결론이 섰고, 40시간을
일한 날에는 연장근로가 없다는 결론도 섰다. -/
example (w : World) (h : w.flexHours = some true) : ¬ WithinWeekLimit w ∧ ¬ WithinStdWeek w ∧ ¬ NoOvertime w :=
  ⟨fun p => by have := p.2.1; simp [h] at this, fun p => by have := p.2.1; simp [h] at this,
    fun p => by have := p.2.2.1; simp [h] at this⟩

/-- 지적 6(주 15시간 미만): 1년을 개근하고 근로관계가 이어져도 제60조의 휴가권이 생기지 않는다. 고치기 전에는 휴가권, 최대 26일, 시기 지정에 따를
의무가 모두 섰다. 15시간 이상인지 모를 때도 같다. -/
example (w : World) (h : w.under15 ≠ some false) (n : Nat) :
    ¬ LeaveAccrued w ∧ ¬ LeavePay w ∧ ¬ MaxFirstLeave w n ∧ ¬ MustGrant w :=
  ⟨fun p => h p.2.1, fun p => h p.1.2.1, fun p => h p.2.1, fun p => h p.2.1⟩

/-- 지적 6(무효인 직위해제): 결근으로 보지 않는다. 고치기 전에는 취업규칙만으로 결근이 되었다. 어느 쪽으로도 정하지 않는다. -/
example (w : World) (h : w.absence = some .suspensionByRule) (hv : w.suspensionVoid) (t : Treatment) : ¬ Counted w t := by
  intro c; cases c <;> simp_all

/-- 지적 6: 이 구분을 모르면 결론이 서지 않는다. -/
example : ¬ NoOvertime { World.base with dayMin := some 480, weekWorkdayMin := some 2400, workFirst := some 20160104, workLast := some 20160104 } := by
  simp [NoOvertime, World.base]

/-- 지적 7(병행사건): 2020년에 제공한 근로이고 재직조건이 있지만 병행사건인지 모른다. 고치기 전에는 병행사건이 아니라고 보고 통상임금이
아니라는 결론이 섰다. 같은 사실에서 병행사건이면 통상임금이므로 그 결론은 틀릴 수 있다. -/
private def unknownParallel : World := { bonus with workFirst := some 20200101, workLast := some 20201231 }
example : ¬ OldDoctrine unknownParallel ∧ ¬ NotOrdinary unknownParallel := by
  simp [OldDoctrine, NotOrdinary, NotForWork, OverSchedDays, PurePerformance, unknownParallel, bonus, World.base]
example : Ordinary { unknownParallel with parallel := some true } :=
  ⟨⟨Or.inr trivial, by simp [NotForWork, OverSchedDays, PurePerformance, unknownParallel, bonus, World.base]⟩, rfl, Or.inl rfl,
    Or.inl (Or.inr rfl)⟩

end Tests

end VJK.Labor.OvertimeLeave

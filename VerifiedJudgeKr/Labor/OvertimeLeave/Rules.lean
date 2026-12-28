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

값이 `none`인 필드는 "판결문에 없다"는 뜻이다. 부정 결론(`¬ Ordinary w` 등)은 값을 아는 사실에서만 나온다.

다루지 않는 것: 임금 지급·처벌(제36조·제43조·제109조, wage36), 퇴직금, 최저임금, 포괄임금 약정의 성립과 효력,
통상임금 소급 청구와 신의칙, 휴게시간의 근로시간 해당 여부, 탄력적·선택적 근로시간제(제51조·제52조),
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
  /-- 부양가족이 있는 근로자에게만, 또는 부양가족 수에 따라 준다. -/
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
  deriving Repr, DecidableEq

/-- 문제 된 날이 어떤 날인지(사실: 법령·단체협약·취업규칙의 정함). -/
inductive DayKind
  /-- 법이 정한 휴일(주휴일, 근로자의 날, 2020년부터 단계적으로 시행된 관공서 공휴일). -/
  | legalHoliday
  /-- 단체협약·취업규칙이 휴일로 정한 날. -/
  | agreedHoliday
  /-- 소정근로일. -/
  | workday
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
  /-- 상시 사용하는 근로자 수. 판결문 전체에 표기가 없으면 `none`. -/
  headcount : Option Nat
  /-- 규모와 관계없이 첫 시행일(2004. 7. 1., 2018. 7. 1.)이 적용되는 사업(공공기관·지방공사 등).
  금융·보험업은 2004. 7. 1.에만 해당하므로 `finance`에 적는다. -/
  publicBody : Option Bool
  /-- 금융·보험업. -/
  finance : Option Bool
  /-- 국가·지방자치단체의 기관(주 40시간제 시행일 2005. 7. 1.). -/
  government : Option Bool
  -- 근로한 때
  /-- 그 연장·야간·휴일근로를 제공한 기간의 첫날. 하루면 그날. -/
  workFirst : Option Date
  /-- 그 기간의 마지막 날. -/
  workLast : Option Date
  -- 임금 항목(시행령 제6조)
  /-- 2024. 12. 19. 당시 그 임금이 통상임금인지 다투어져 법원에 계속 중이었다(그 사건 자신과 병행사건).
  판결문 전체에 표기가 없으면 `none`. -/
  parallel : Option Bool
  /-- 지급 대상. -/
  recipients : Option Recipients
  /-- 지급 시기의 정함. -/
  schedule : Option Schedule
  /-- 특정 시점에 재직 중인 근로자에게만 지급한다는 조건이 있다. -/
  employedCond : Option Bool
  /-- 조건으로 정한 근무일수. 그런 조건의 표기가 없으면 `none`. -/
  condDays : Option Nat
  /-- 그 기준기간의 소정근로일수. -/
  schedDays : Option Nat
  /-- 조건을 채우지 못해도(그 전에 퇴직해도) 근무일수에 비례해 지급하는지. `some false`는 지급하지 않는다고 정한 것이다. -/
  proRata : Option Bool
  /-- 근무실적·업무성과의 평가에 따라 지급 여부나 지급액이 정해진다. -/
  performance : Option Bool
  /-- 실적과 관계없이 최소한 지급하는 금액이 있다. 이 쟁점은 그 최소액 부분에 관한 것이다. -/
  guaranteed : Option Bool
  /-- 무사고처럼 소정근로 제공 밖의 추가 자격을 달성해야 지급한다. -/
  extraQualification : Option Bool
  /-- 실제 근로의 양(비행시간, 승무 횟수 등)에 따라 지급 여부나 지급액이 달라진다.
  근무한 날마다 같은 금액을 주는 것은 여기에 들지 않는다. -/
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
  /-- 사용자가 미리 바꿀 휴일을 특정해 근로자에게 알렸다. -/
  substituteNotice : Option Bool
  /-- 오후 10시부터 다음 날 오전 6시 사이의 근로다. -/
  atNight : Option Bool
  -- 적용 제외(제63조)
  /-- 사업의 종류. -/
  industry : Option Industry
  /-- 감시·단속적 근로에 대한 고용노동부장관(전에는 노동부장관·노동위원회)의 승인·인가를 받았고 그 근로 당시 효력이 있었다. -/
  approval : Option Bool
  -- 연차(제60조)
  leaveLaw : Option LeaveLaw
  /-- 연간 소정근로일수. -/
  schedYear : Option Nat
  /-- 그 가운데 출근한 일수(출근으로 보는 날을 포함해 법원이 센 것). -/
  attendYear : Option Nat
  /-- 법원이 "1년간 몇 % 이상 출근했다"고 인정했으면 그 %. 개근이면 100. -/
  attendedAtLeast : Option Nat
  /-- 휴가 산정의 기초가 된 1년의 마지막 날. -/
  yearEnd : Option Date
  /-- 그 1년이 입사 후 몇 번째 해인지. -/
  yearNo : Option Nat
  /-- 근로관계의 마지막 날(마지막 근로일). -/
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
  /-- 근로자가 휴가를 쓸 시기를 특정해 청구했다. -/
  requested : Option Bool
  /-- 청구 당시 쓰지 않은 연차휴가가 남아 있었다. -/
  leaveHeld : Option Bool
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
  /-- [평가] 청구한 시기에 휴가를 주는 것이 사업 운영에 막대한 지장이 있다. -/
  hindrance : Prop

/-! ## 적용 범위: 제11조 -/

/-- 상시 4명 이하 사업장이 아니다. 제11조와 시행령 별표 1에 따라 상시 4명 이하 사업장에는 제50조·제53조·제56조·제60조가
적용되지 않는다. 판결문이 인원수를 적었으면 5명 이상이어야 한다. -/
def Covered (w : World) : Prop := ∀ n, w.headcount = some n → 5 ≤ n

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

/-- 소정근로의 대가다. 위의 배제 사유가 없어야 하고, 적극적인 판단은 `forWork`로 받는다. -/
def ForWork (w : World) : Prop := w.forWork ∧ ¬ NotForWork w

/-- [법리] 2024. 12. 19. 전원합의체 판결의 새 법리가 적용된다: 그날 이후 제공한 연장근로 등이거나,
그 사건 자신과 병행사건이다(2020다247190). -/
def NewDoctrine (w : World) : Prop :=
  (∃ d, w.workFirst = some d ∧ 20241219 ≤ d) ∨ w.parallel = some true

/-- [법리] 2013년 전원합의체 판결의 고정성을 깨는 조건(2012다89399, 2012다94643).
* 재직조건이나 근무일수 조건이 있고, 조건을 못 채우면 근무일수에 비례한 지급도 없다.
* 최소 보장액이 없는 성과급이다.
* 실제 근무성적에 따라 지급 여부나 지급액이 달라진다(92다7306, 95다56767, 95다36817). -/
def BreaksFixity (w : World) : Prop :=
  (w.employedCond = some true ∧ w.proRata = some false) ∨
  ((∃ c, w.condDays = some c) ∧ w.proRata = some false) ∨
  PurePerformance w ∨ w.variesWithActual = some true

/-- 고정성(2013년 판례). -/
def Fixed (w : World) : Prop := w.fixedInAdvance ∧ ¬ BreaksFixity w

/-- 통상임금이다.
소정근로 대가성·정기성·일률성을 갖추어야 한다(시행령 제6조 제1항). 고정성은 새 법리가 적용되지 않을 때만 필요하다.
노사가 통상임금에서 빼기로 합의했는지는 결론에 영향이 없으므로(2012다89399, 93다4816) 요건이 아니다. -/
def Ordinary (w : World) : Prop :=
  ForWork w ∧ Regular w ∧ Uniform w ∧ (NewDoctrine w ∨ Fixed w)

/-- 종래 법리가 적용됨이 드러났다: 2024. 12. 18.까지 제공한 근로이고 병행사건이 아니다. -/
def OldDoctrine (w : World) : Prop :=
  (∃ a b, w.workFirst = some a ∧ w.workLast = some b ∧ a ≤ b ∧ b < 20241219) ∧ w.parallel ≠ some true

/-! ## 시간급 환산: 시행령 제6조 제2항 제4호 -/

/-- 월의 통상임금 산정 기준시간 수가 `m`이다: 1주의 기준시간 수에 1년 동안의 평균 주의 수(365/7)를 곱해 12로 나눈 값.
조문에 끝수 처리가 없으므로 한 시간 미만의 차이는 받아들인다. -/
def MonthlyHours (w : World) (m : Nat) : Prop :=
  ∃ h, w.weeklyPaidHours = some h ∧ h * 365 < (m + 1) * 84 ∧ m * 84 < h * 365 + 84

/-! ## 기준근로시간: 제50조 (1997. 3. 13. 전 제42조, 2007. 4. 11. 전 제49조) -/

/-- 주 40시간제(법률 제6974호)가 그 사업장에 시행된 날. 법률 제8372호 부칙 제4조·제5조, 시행령 부칙. 인원수를 모르면 `none`. -/
def start40 (w : World) : Option Date :=
  match w.adopted40 with
  | some d => some d
  | none =>
    if w.finance = some true ∨ w.publicBody = some true then some 20040701
    else if w.government = some true then some 20050701
    else match w.headcount with
      | some n =>
        if 1000 ≤ n then some 20040701 else if 300 ≤ n then some 20050701
        else if 100 ≤ n then some 20060701 else if 50 ≤ n then some 20070701
        else if 20 ≤ n then some 20080701 else some 20110701
      | none => none

/-- 날짜 `d`가 든 주의 기준근로시간이 `s`분이다.
* 1989. 3. 29. 전 48시간. 1989. 3. 29.~1990. 9. 30. 46시간, 1991. 10. 1.부터 44시간(법률 제4099호와 그 부칙 제3조,
  92누9766). 1990. 10. 1.~1991. 9. 30.은 사업 규모에 따라 46시간 또는 44시간이고 경계 규모의 원문을 보지 못해 두지 않는다.
* 주 40시간제 시행일부터 40시간. 2011. 7. 1.부터는 규모와 관계없이 40시간이다. -/
inductive StdWeek (w : World) (d : Date) : Nat → Prop
  | h48 : d < 19890329 → StdWeek w d 2880
  | h46 : 19890329 ≤ d → d < 19901001 → StdWeek w d 2760
  | h44 : 19911001 ≤ d → (d < 20040701 ∨ ∃ s, start40 w = some s ∧ d < s) → w.adopted40 = none → StdWeek w d 2640
  | h40 : (∃ s, start40 w = some s ∧ s ≤ d) → StdWeek w d 2400
  | h40all : 20110701 ≤ d → StdWeek w d 2400

/-- "1주"에 휴일을 넣는 정의(제2조 제1항 제7호, 법률 제15513호)가 그 사업장에 시행된 날(부칙 제1조 제2항).
종전 특례업종 가운데 300명 이상 사업의 2019. 7. 1. 시행은 옮기지 않았다(`rules_notes.md`). -/
def startWeek7 (w : World) : Option Date :=
  if w.publicBody = some true ∨ w.government = some true then some 20180701
  else match w.headcount with
    | some n => if 300 ≤ n then some 20180701 else if 50 ≤ n then some 20200101 else some 20210701
    | none => none

/-- 날짜 `d`가 든 1주의 근로시간으로 세는 분이 `m`이다.
[법리] 정의 조항 시행 전에는 휴일근로시간을 1주의 기준근로시간과 연장근로시간에 넣지 않는다(2011다112391). -/
inductive WeekMinutes (w : World) (d : Date) : Nat → Prop
  | before (m) : w.weekWorkdayMin = some m →
      (d < 20180701 ∨ ∃ s, startWeek7 w = some s ∧ d < s) → WeekMinutes w d m
  | after (m h) : w.weekWorkdayMin = some m → w.weekHolidayMin = some h →
      (20210701 ≤ d ∨ ∃ s, startWeek7 w = some s ∧ s ≤ d) → WeekMinutes w d (m + h)
  | noHoliday (m) : w.weekWorkdayMin = some m → w.weekHolidayMin = some 0 → WeekMinutes w d m

/-! ## 연장근로의 한도: 제53조 제1항 -/

/-- 1주 연장근로의 한도(분). 12시간이고, 주 40시간제 시행일부터 3년은 16시간이다(법률 제8372호 부칙 제6조 제1항). -/
inductive WeekCap (w : World) (d : Date) : Nat → Prop
  | before40 : (d < 20040701 ∨ ∃ s, start40 w = some s ∧ d < s) → w.adopted40 = none → WeekCap w d 720
  | first3 : (∃ s, start40 w = some s ∧ s ≤ d ∧ d < s + 30000) → WeekCap w d 960
  | after3 : (20140701 ≤ d ∨ ∃ s, start40 w = some s ∧ s + 30000 ≤ d) → WeekCap w d 720

/-- 1주 연장근로가 제53조 제1항의 한도 안이다.
[법리] 1일 8시간을 넘은 시간의 합이 아니라 1주의 근로시간 가운데 기준근로시간을 넘은 시간으로 본다(2020도15393). -/
def WithinWeekLimit (w : World) : Prop :=
  ∃ d m s c, w.workFirst = some d ∧ WeekMinutes w d m ∧ StdWeek w d s ∧ WeekCap w d c ∧ m ≤ s + c

/-- 1주 연장근로가 제53조 제1항의 한도를 넘는다. 제51조~제53조 제4항·제59조의 특례가 없다는 것까지 말하지는 않는다. -/
def OverWeekLimit (w : World) : Prop :=
  Covered w ∧ ∃ d m s c, w.workFirst = some d ∧ WeekMinutes w d m ∧ StdWeek w d s ∧ WeekCap w d c ∧ s + c < m

/-! ## 가산임금: 제56조 (1997. 3. 13. 전 제46조, 2007. 4. 11. 전 제55조) -/

/-- 1일 8시간을 넘는 근로다(제50조 제2항). -/
def OverDay (w : World) : Prop := ∃ m, w.dayMin = some m ∧ 480 < m

/-- 1주 기준근로시간을 넘는 근로다(제50조 제1항). -/
def OverWeek (w : World) : Prop :=
  ∃ d m s, w.workFirst = some d ∧ WeekMinutes w d m ∧ StdWeek w d s ∧ s < m

/-- 연장근로 가산임금의 본문 요건을 갖췄다. 제63조의 적용 제외는 넣지 않았다. -/
def OvertimePremium (w : World) : Prop := Covered w ∧ (OverDay w ∨ OverWeek w)

/-- [법리] 휴일대체가 적법하다: 취업규칙 등의 규정이나 근로자의 동의가 있고 미리 바꿀 휴일을 특정해 알렸다
(99다7367, 2007다590). 원래의 휴일은 통상의 근로일이 된다. -/
def Substituted (w : World) : Prop := w.substituteBasis = some true ∧ w.substituteNotice = some true

/-- 휴일이다. [법리] 단체협약·취업규칙이 휴일로 정한 날도 든다(90다14089, 2014다41520). -/
def Holiday (w : World) : Prop :=
  (w.dayKind = some .legalHoliday ∨ w.dayKind = some .agreedHoliday) ∧ ¬ Substituted w

/-- 휴일근로 가산임금의 본문 요건을 갖췄다. 휴일근로 가산은 1960년대에 도입되었으므로(2011다112391) 1970년 전의 근로에는
말하지 않는다(도입일의 원문을 보지 못했다). -/
def HolidayPremium (w : World) : Prop :=
  Covered w ∧ Holiday w ∧ ∀ d, w.workFirst = some d → 19700101 ≤ d

/-- 휴일근로에 연장근로의 가산까지 더해(통상임금의 100%) 지급해야 한다. 그 휴일에 8시간을 넘겨 근로한 부분이다.
2018. 3. 20. 법률 제15513호부터는 제56조 제2항 제2호가 정하고, 그 전에는 [법리] 휴일근로와 1일 8시간을 넘는 연장근로가
겹치면 각각 가산한다(90다6545).
[법리] 8시간 이내의 휴일근로는 그 주의 근로가 기준근로시간을 넘어도 겹쳐 가산하지 않는다(2011다112391,
2018. 3. 20.부터 제56조 제2항 제1호). -/
def DoublePremium (w : World) : Prop := HolidayPremium w ∧ OverDay w

/-- 야간근로 가산임금의 요건을 갖췄다. 제63조가 빼는 것은 근로시간·휴게·휴일 규정이어서 야간근로 가산은 그대로 적용된다. -/
def NightPremium (w : World) : Prop := Covered w ∧ w.atNight = some true

/-- 연장근로의 최저 가산율(%). 주 40시간제 시행일 `s`부터 3년은 1주의 처음 4시간이 25%다(법률 제8372호 부칙 제6조 제2항). -/
def overtimeRate (s d : Date) (firstFour : Bool) : Nat :=
  if s ≤ d ∧ d < s + 30000 ∧ firstFour then 25 else 50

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
  w.outlasted = some true ∨ ∃ y e, w.yearEnd = some y ∧ w.endDate = some e ∧ y < e

/-- 1년의 근로를 마친 다음 날 근로관계가 없었음이 드러났다. -/
def EndedByYearEnd (w : World) : Prop :=
  w.outlasted ≠ some true ∧ ∃ y e, w.yearEnd = some y ∧ w.endDate = some e ∧ e ≤ y

/-- 1년 근로에 따른 연차휴가를 쓸 권리(제60조 제1항)가 생겼다.
[법리] 달리 정하지 않았으면 전년도 1년의 근로를 마친 다음 날 생기므로, 그 전에 근로관계가 끝나면 생기지 않는다
(2016다48297, 2021다227100). -/
def LeaveAccrued (w : World) : Prop :=
  Covered w ∧ RateMet w ∧ (RelationAfter w ∨ w.earlierAccrual = some true)

/-- 1년 근로에 따른 휴가의 기본 일수(가산휴가 제외). 개근 여부는 `full`. 1989. 3. 29. 전의 일수는 원문을 보지 못해 `none`. -/
def baseDays (l : LeaveLaw) (full : Bool) : Option Nat :=
  match l with
  | .act6974 => some 15
  | .act4099 => some (if full then 10 else 8)
  | .before1989 => none

/-- 근속 `years`년을 마친 근로자의 휴가 일수(법률 제6974호부터, 제60조 제1항·제4항). 최초 1년을 넘는 매 2년에 1일을 더하고
25일이 한도다. -/
def daysAfter (years : Nat) : Nat := min 25 (15 + (years - 1) / 2)

/-- 입사 후 2년까지 줄 수 있는 연차휴가의 최대 일수가 `n`이다(입사 첫해에 매월 개근하고 80% 이상 출근한 경우).
* 1년만 근로하고 근로관계가 끝났으면 제60조 제2항의 11일뿐이다. [법리] 2021다227100.
* 1년을 넘겨 근로했으면 11일에 제1항의 15일을 더한 26일이다. [법리] 2022다245419.
  첫해에 쓴 휴가를 15일에서 빼던 제60조 제3항은 법률 제15108호(2018. 5. 29. 시행)로 삭제되었다. 그 전에 첫 1년이 끝났으면
  합계 15일이다. 첫 1년이 2018. 5. 28. 끝난 경우는 적용례가 없어 정하지 않는다. -/
def MaxFirstLeave (w : World) (n : Nat) : Prop :=
  Covered w ∧ w.leaveLaw = some .act6974 ∧ w.yearNo = some 1 ∧ w.earlierAccrual ≠ some true ∧
  ((EndedByYearEnd w ∧ n = 11) ∨
   (RelationAfter w ∧ ∃ y, w.yearEnd = some y ∧ ((20180529 ≤ y ∧ n = 26) ∨ (y < 20180528 ∧ n = 15))))

/-- 연차휴가수당을 청구할 수 있다.
[법리] 휴가권을 얻은 뒤 1년 안에 쓰지 않았거나 그 전에 근로관계가 끝나 쓸 수 없게 되면 그 일수의 수당을 청구할 수 있다
(2003다48549, 2016다48297). 제61조의 사용 촉진 조치가 있으면 여기서는 말하지 않는다. -/
def LeavePay (w : World) : Prop :=
  LeaveAccrued w ∧ w.unused = some true ∧ (w.lapsed = some true ∨ ∃ e, w.endDate = some e) ∧
  w.promoted61 ≠ some true

/-- 출근하지 않은 기간을 출근율 계산에서 다루는 방법.
* 업무상 재해 휴업, 임신 중 보호휴가: 출근으로 본다(제60조 제7항 제1호·제2호, 2026. 6. 9. 개정 전 제6항).
  [법리] 업무상 재해 휴업은 기간의 길이를 묻지 않는다(2014다232296).
* 육아휴직: 출근으로 보는 규정은 2018. 5. 29. 뒤 신청부터다(법률 제15108호 부칙 제2조). 신청일을 담는 필드가 없어 두지 않는다.
* [법리] 적법한 직장폐쇄는 빼고(2013도7896, 2015다66052), 위법한 직장폐쇄는 출근으로 본다(2015다66052). 직장폐쇄 중 쟁의행위에
  참가한 경우의 예외는 옮기지 않았다.
* [법리] 정당한 쟁의행위는 빼고, 위법한 쟁의행위는 결근으로 본다(2011다4629, 2015다66052).
* [법리] 노조전임기간은 뺀다(2015다66052).
* [법리] 무효인 해고로 출근하지 못한 기간은 출근으로 본다(2011다95519).
* [법리] 정직·직위해제 기간을 소정근로일수에 넣고 출근일수에서 빼는 취업규칙은 유효하다(2008다41666). -/
inductive Counted (w : World) : Treatment → Prop
  | injury : w.absence = some .occupationalInjury → Counted w .attended
  | maternity : w.absence = some .maternity → Counted w .attended
  | lockoutLawful : w.absence = some .lockout → w.lockoutLawful → Counted w .excluded
  | lockoutUnlawful : w.absence = some .lockout → ¬ w.lockoutLawful → Counted w .attended
  | strikeLawful : w.absence = some .strike → w.strikeLawful → Counted w .excluded
  | strikeUnlawful : w.absence = some .strike → ¬ w.strikeLawful → Counted w .absent
  | unionOfficer : w.absence = some .unionOfficer → Counted w .excluded
  | dismissalVoid : w.absence = some .dismissal → w.dismissalVoid → Counted w .attended
  | suspension : w.absence = some .suspensionByRule → Counted w .absent

/-- 청구한 시기에 휴가를 주어야 한다(제60조 제6항, 2026. 6. 9. 개정 전 제5항. 1997. 3. 13. 전 제48조 제3항).
[법리] 근로자가 시기를 특정해 청구해야 한다(99도317). 막대한 지장이 있으면 사용자가 시기를 바꿀 수 있다. -/
def MustGrant (w : World) : Prop :=
  Covered w ∧ w.leaveHeld = some true ∧ w.requested = some true ∧ ¬ w.hindrance

/-! ## 규칙에 관한 일반 정리 -/

/-- 소정근로 대가가 아님이 드러나면 어느 법리에서도 통상임금이 아니다. -/
theorem not_ordinary_of_notForWork (w : World) (h : NotForWork w) : ¬ Ordinary w := fun o => o.1.2 h

/-- 부양가족에 따라 주는 임금은 통상임금이 아니다. -/
theorem not_ordinary_of_family (w : World) (h : w.recipients = some .byFamily) : ¬ Ordinary w := by
  intro o; have u := o.2.2.1; simp [Uniform, h] at u

/-- 정한 주기가 없으면 통상임금이 아니다. -/
theorem not_ordinary_of_irregular (w : World) (h : w.schedule = some .irregular) : ¬ Ordinary w := by
  intro o; have r := o.2.1; simp [Regular, h] at r

/-- 종래 법리가 적용되면 새 법리는 적용되지 않는다. -/
theorem not_new_of_old (w : World) (h : OldDoctrine w) : ¬ NewDoctrine w := by
  obtain ⟨⟨a, b, ha, _, hab, hlt⟩, hp⟩ := h
  rintro (⟨d, hd, hge⟩ | hpar)
  · rw [ha] at hd; cases hd
    exact absurd (Nat.lt_of_le_of_lt hab hlt) (Nat.not_lt.mpr hge)
  · exact hp hpar

/-- 종래 법리에서 고정성을 깨는 조건이 있으면 통상임금이 아니다. -/
theorem not_ordinary_of_old (w : World) (h : OldDoctrine w) (hb : BreaksFixity w) : ¬ Ordinary w := by
  rintro ⟨_, _, _, hn | hf⟩
  · exact not_new_of_old w h hn
  · exact hf.2 hb

/-- 8시간 이내의 휴일근로에는 겹쳐 가산하지 않는다. -/
theorem not_double_of_within8 (w : World) {m : Nat} (h : w.dayMin = some m) (hm : m ≤ 480) : ¬ DoublePremium w := by
  rintro ⟨_, m', hm', hlt⟩
  rw [h] at hm'; cases hm'; exact absurd hlt (Nat.not_lt.mpr hm)

/-- 적법하게 대체된 휴일의 근로는 휴일근로가 아니다. -/
theorem not_holidayPremium_of_substituted (w : World) (h : Substituted w) : ¬ HolidayPremium w := fun p => p.2.1.2 h

/-- 승인이 없으면 감시·단속적 근로의 적용 제외에 해당하지 않는다. -/
theorem not_watchExempt_of_no_approval (w : World) (h : w.approval = some false) : ¬ WatchExempt w := by
  simp [WatchExempt, h]

/-- 1년의 근로를 마친 날까지 근로관계가 끝났고 달리 정하지 않았으면 제60조 제1항의 휴가권이 생기지 않는다. -/
theorem not_accrued_of_ended (w : World) (h : EndedByYearEnd w) (hs : w.earlierAccrual ≠ some true) :
    ¬ LeaveAccrued w := by
  rintro ⟨_, _, (ho | ⟨y, e, hy, he, hlt⟩) | hs'⟩
  · exact h.1 ho
  · obtain ⟨_, y', e', hy', he', hle⟩ := h
    rw [hy] at hy'; cases hy'
    rw [he] at he'; cases he'
    exact absurd hlt (Nat.not_lt.mpr hle)
  · exact hs hs'

/-- 시기를 특정해 청구하지 않았으면 그 시기에 휴가를 줄 의무가 없다. -/
theorem not_mustGrant_of_no_request (w : World) (h : w.requested = some false) : ¬ MustGrant w := by
  simp [MustGrant, h]

/-- 모델을 적을 때 쓰는 기본값. -/
def World.base : World where
  headcount := none
  publicBody := none
  finance := none
  government := none
  workFirst := none
  workLast := none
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
  atNight := none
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
  requested := none
  leaveHeld := none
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
  hindrance := False

/-! ## 경계와 반례의 확인 -/

section Tests

/-- 재직조건이 있고 일할 지급이 없는 정기상여금. -/
private def bonus : World :=
  { World.base with recipients := some .all, schedule := some .periodic, employedCond := some true, proRata := some false, forWork := True, fixedInAdvance := True }

/-- 2024. 12. 19. 제공한 근로부터 통상임금이다. -/
example : Ordinary { bonus with workFirst := some 20241219, workLast := some 20241219 } := by
  refine ⟨⟨trivial, ?_⟩, rfl, Or.inl rfl, Or.inl (Or.inl ⟨_, rfl, by decide⟩)⟩
  simp [NotForWork, OverSchedDays, PurePerformance, bonus, World.base]

/-- 2024. 12. 18.까지는 아니다. -/
example : ¬ Ordinary { bonus with workFirst := some 20241218, workLast := some 20241218 } :=
  not_ordinary_of_old _ ⟨⟨_, _, rfl, rfl, by decide, by decide⟩, by simp [bonus, World.base]⟩
    (Or.inl ⟨rfl, rfl⟩)

/-- 병행사건이면 그 전의 근로에도 새 법리가 적용된다. -/
example : NewDoctrine { bonus with workFirst := some 20150101, workLast := some 20151231, parallel := some true } :=
  Or.inr rfl

/-- 근로한 때를 모르면 재직조건만으로 부정 결론이 나오지 않는다: 같은 조건에서 통상임금인 세계가 있다. -/
example : ∃ w : World, w.employedCond = some true ∧ w.proRata = some false ∧ Ordinary w :=
  ⟨{ bonus with workFirst := some 20250101, workLast := some 20250101 }, rfl, rfl,
    ⟨trivial, by simp [NotForWork, OverSchedDays, PurePerformance, bonus, World.base]⟩, rfl, Or.inl rfl,
    Or.inl (Or.inl ⟨_, rfl, by decide⟩)⟩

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
example : DoublePremium { World.base with dayMin := some 481, dayKind := some .legalHoliday, workFirst := some 20180320 } :=
  ⟨⟨by simp [Covered, World.base], ⟨Or.inl rfl, by simp [Substituted, World.base]⟩,
    by intro d hd; cases hd; decide⟩, _, rfl, by decide⟩

/-- 1주 52시간은 한도 안이고 1분이라도 넘으면 한도를 넘는다(2016년). -/
example : WithinWeekLimit { World.base with workFirst := some 20160104, weekWorkdayMin := some 3120 } :=
  ⟨_, _, _, _, rfl, .before _ rfl (Or.inl (by decide)), .h40all (by decide), .after3 (Or.inl (by decide)), by decide⟩
example : OverWeekLimit { World.base with workFirst := some 20160104, weekWorkdayMin := some 3121 } :=
  ⟨by simp [Covered, World.base], _, _, _, _, rfl, .before _ rfl (Or.inl (by decide)), .h40all (by decide),
    .after3 (Or.inl (by decide)), by decide⟩

/-- 300명 사업장은 2018. 7. 1.부터 휴일근로 8시간을 1주에 넣는다. 그 전날까지는 넣지 않는다. -/
example : OverWeekLimit { World.base with headcount := some 300, workFirst := some 20180701, weekWorkdayMin := some 3120, weekHolidayMin := some 480 } :=
  ⟨by intro n h; cases h; decide, _, _, _, _, rfl, .after _ _ rfl rfl (Or.inr ⟨20180701, by decide, by decide⟩),
    .h40all (by decide), .after3 (Or.inl (by decide)), by decide⟩
example : WithinWeekLimit { World.base with headcount := some 300, workFirst := some 20180630, weekWorkdayMin := some 3120, weekHolidayMin := some 480 } :=
  ⟨_, _, _, _, rfl, .before _ rfl (Or.inl (by decide)), .h40all (by decide), .after3 (Or.inl (by decide)), by decide⟩

/-- 주 40시간제의 단계 시행과 가산율 특례의 끝. -/
example : start40 { World.base with headcount := some 299 } = some 20060701 := by decide
example : start40 { World.base with headcount := some 300 } = some 20050701 := by decide
example : overtimeRate 20060701 20090630 true = 25 := by decide
example : overtimeRate 20060701 20090701 true = 50 := by decide

/-- 1년을 마친 날 끝난 근로관계에는 15일이 생기지 않고 최대 11일, 하루 더 이어지면 26일이다. -/
example : MaxFirstLeave { World.base with leaveLaw := some .act6974, yearNo := some 1, yearEnd := some 20180731, endDate := some 20180731 } 11 :=
  ⟨by simp [Covered, World.base], rfl, rfl, by simp [World.base],
    Or.inl ⟨⟨by simp [World.base], _, _, rfl, rfl, by decide⟩, rfl⟩⟩
example : MaxFirstLeave { World.base with leaveLaw := some .act6974, yearNo := some 1, yearEnd := some 20180731, endDate := some 20180801 } 26 :=
  ⟨by simp [Covered, World.base], rfl, rfl, by simp [World.base],
    Or.inr ⟨Or.inr ⟨_, _, rfl, rfl, by decide⟩, _, rfl, Or.inl ⟨by decide, rfl⟩⟩⟩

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
  fun p => absurd (p.1 4 h) (by decide)

end Tests

end VJK.Labor.OvertimeLeave

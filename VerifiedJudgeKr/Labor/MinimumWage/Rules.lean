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
적용 제외 인가(제7조), 취업규칙 변경 특례(제6조의2), 과태료(제31조), 법률 제7563호 부칙 제3항(주 40시간제 전환 보전).
-/

namespace VJK.Labor.MinimumWage

/-! ## 원자 사실의 어휘 -/

/-- 택시 특례조항(제6조 제5항)의 시행일이 다른 지역 구분(법률 제8818호 부칙, 법률 제8964호 부칙 제1항 단서). -/
inductive Region
  /-- 특별시·광역시. -/
  | metro
  /-- 제주특별자치도와 시 지역. -/
  | city
  /-- 그 밖의 지역(군). -/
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
  /-- 생산고에 따른 임금(택시의 초과운송수입금, 도급제 임금). -/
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
  /-- 그 단위기간의 소정근로시간(분). `output`이면 총근로시간. -/
  schedMin : Nat
  /-- 그 단위기간의 유급 주휴시간(분). 일급·시급이면 0. -/
  holidayMin : Nat
  deriving Repr, DecidableEq

/-- 기본임금을 정하지 않고 법정수당까지 합쳐 월급여액을 정한 정액급 포괄임금(사실). 시간은 분, 1개월 기준. -/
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
  /-- 1일 8시간·1주 40시간 안에서 노사가 정한 근로시간. -/
  | scheduled
  /-- 노사가 정한 근로시간 가운데 1일 8시간 또는 1주 40시간을 넘는 부분. -/
  | beyondStatutory
  /-- 유급 주휴시간. -/
  | weeklyHoliday
  /-- 소정근로시간에 드는 시간 중 근로하지 않았으나 법령에 따라 임금을 지급해야 하는 시간(연차 유급휴가 등). -/
  | statutoryPaid
  /-- 소정근로일이 아니거나 임금을 줄 필요가 없는 날(약정 유급휴일, 휴가, 결근일)인데 약정으로 유급 처리한 시간. -/
  | contractualPaid
  /-- 소정근로일이 아닌 날(만근일을 넘는 날 등)에 근로한 시간. -/
  | extraDay
  deriving Repr, DecidableEq

/-- 최저임금 차액을 받지 않기로 한 약정의 모양(사실). -/
inductive Waiver
  /-- 최저임금액에 미치지 못하는 금액을 임금으로 정한 근로계약(제6조 제3항). -/
  | contractBelow
  /-- 산입되지 않는 임금을 산입해 미달 부분을 메우기로 한 약정. -/
  | coverByExcluded
  /-- 이미 생긴 차액 청구권을 노동조합이 개별 동의·수권 없이 포기·유예한 단체협약·노사합의. -/
  | unionWaivesAccrued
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
  /-- 문제 된 기간에 그 근로자에게 적용할 시간급 최저임금액으로 판결문이 적은 금액(감액이 있으면 감액한 뒤의 금액). -/
  statedRate : Option Nat
  -- 소정근로시간 합의
  /-- 정액사납금제(운송수입금 중 일정액만 회사에 내고 나머지를 근로자가 갖는 방식)다. -/
  fixedQuota : Option Bool
  /-- 문제 된 합의가 기존 소정근로시간을 줄였다. -/
  shortened : Option Bool
  /-- 실제 근무형태나 운행시간의 변경이 없었다. -/
  noRealChange : Option Bool
  /-- 효력이 문제 된 합의 전의 단체협약·취업규칙이 **그 근무형태에 관하여** 정한 1일 근로시간(분). -/
  priorDayMin : Option Nat
  /-- 종전 단체협약에 일정 시간을 연장근로로 간주하는 합의가 있었다. -/
  deemedPrior : Option Bool
  /-- 새 단체협약이 그 간주 합의를 유지했다. -/
  deemedKept : Option Bool
  /-- 법원(또는 원심)이 적용된다고 한 1일 소정근로시간(분). 규칙이 낸 값과 맞는지 견주는 데만 쓴다. -/
  assertedDayMin : Option Nat
  /-- 문제 된 시간의 종류. -/
  hourKind : Option HourKind
  -- 약정
  /-- 차액을 받지 않기로 한 약정의 모양. -/
  waiver : Option Waiver
  -- 도급인
  /-- 도급인이 도급계약 체결 때 인건비 단가를 최저임금액보다 낮게 정했거나 기간 중에 그보다 낮췄다(제6조 제8항). -/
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
* 주휴수당은 두 시기 모두 산입한다. [법리] 구법 아래에서 2006다64245. 2019년부터는 시행규칙 제2조 제1항 제3호의 괄호.
* 생산고에 따른 임금은 특례조항이 없는 한 산입한다(시행령 제5조 제2항이 환산을 정한다). -/
def treatGeneral (e : Era) (p : Pay) : Treat :=
  match p.nature with
  | .base | .tenure | .weeklyHoliday => ifMonthly p .full
  | .output => ifMonthly p .full
  | .overtime | .otherHoliday | .unusedLeave => .excluded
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

/-- 문제 된 항목의 산입 여부가 `t`다. -/
def ItemTreated (w : World) (t : Treat) : Prop :=
  ∃ p, w.item = some p ∧
    ((TaxiRule w ∧ treatTaxi p = t) ∨ (NoTaxiRule w ∧ ∃ e, EraIs w e ∧ treatGeneral e p = t))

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
* 주급·월급은 2018. 12. 31.까지 소정근로시간만([법리] 2006다64245: 주휴시간을 더하지 않는다),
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

/-- [법리] 정액급 포괄임금의 시간급(2018도965, 2020다300299): 월급여액에 (소정+주휴)/(소정+주휴+가산 반영 연장 등)을 곱해
비교대상 임금을 구하고, 그 시기의 나누는 시간 수로 나눈다. 판결은 2018. 12. 31.까지의 기간에 관한 것이고,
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
고시 금액, 아니면 판결문이 적은 금액. 수습·감시단속 감액은 계산하지 않고 판결문이 감액한 금액을 적은 때만 `statedRate`로 받는다. -/
def RateIs (w : World) (r : Nat) : Prop :=
  (∃ f t, w.workFrom = some f ∧ w.workTo = some t ∧ f ≤ t ∧
    (f.year = t.year ∨ t < 20070101) ∧ minRate f = some r ∧ minRate t = some r) ∨ w.statedRate = some r

/-- 임금의 시간급. -/
def hourly (e : Era) : Wage → Frac
  | .parts cs => hourlySum e cs
  | .lump l => hourlyLump e l

/-- 비교대상 임금이 최저임금액에 미달한다(제6조 제1항). 비교대상 임금이 전혀 없으면 금액·시기를 몰라도 미달한다. -/
def BelowMin (w : World) : Prop :=
  w.wage = some (.parts []) ∨
  ∃ g e r, w.wage = some g ∧ EraIs w e ∧ RateIs w r ∧ 0 < (hourly e g).den ∧ (hourly e g).num < r * (hourly e g).den

/-- 비교대상 임금이 최저임금액 이상이다. -/
def MeetsMin (w : World) : Prop :=
  w.wage ≠ some (.parts []) ∧
  ∃ g e r, w.wage = some g ∧ EraIs w e ∧ RateIs w r ∧ 0 < (hourly e g).den ∧ r * (hourly e g).den ≤ (hourly e g).num

/-- 사용자는 최저임금액과의 차액을 지급할 의무가 있다: 제6조 제1항·제3항. 근로자이고 미달하면 선다.
제3조·제7조의 적용 제외와 제6조 제6항(근로하지 않은 시간)은 판결문이 말하지 않으면 전제할 수 없어 요건에 넣지 않았다.
따라서 `OwesGap`은 그런 사유가 없다는 것까지 말하지 않는다. -/
def OwesGap (w : World) : Prop := w.worker ∧ BelowMin w

/-! ## 최저임금액 이상을 지급해야 하는 시간 -/

/-- 그 시간은 최저임금액 이상의 임금을 지급해야 하는 시간이다.
소정근로시간(제6조 제4항·제5항의 문언), 유급 주휴시간([법리] 2021다246545), 법령에 따라 임금을 지급해야 하는 시간
([법리] 2023다223744). -/
def HourPayable (w : World) : Prop :=
  w.hourKind = some .scheduled ∨ w.hourKind = some .weeklyHoliday ∨ w.hourKind = some .statutoryPaid

/-- 그 시간은 최저임금액 이상의 임금을 지급해야 하는 시간이 아니다.
[법리] 1일 8시간·1주 40시간을 넘는 부분은 소정근로시간이 아니다(2023다223744, 2022다257238; 근로기준법 제2조 제1항
제8호·제50조). 약정으로만 유급 처리한 시간(2023다223744)과 소정근로일이 아닌 날의 근로시간(2021다304779)도 같다.
판결들이 단서로 둔 "특별한 사정"은 옮기지 않았다. -/
def HourNotPayable (w : World) : Prop :=
  w.hourKind = some .beyondStatutory ∨ w.hourKind = some .contractualPaid ∨ w.hourKind = some .extraDay

/-! ## 소정근로시간 합의의 효력 -/

/-- 소정근로시간 합의가 무효다.
[법리] 정함이 형식에 불과하거나(2016다2451), 정액사납금제에서 주된 목적이 최저임금법 적용의 회피이고
① 실제 근무형태·운행시간의 변경 없이 소정근로시간만 줄였거나(2016다2451)
② 소정근로시간과 실제 근로시간 사이에 상당한 불일치가 있다(2023다279402; 처음 정한 경우는 2023다206138). -/
def ClauseVoid (w : World) : Prop :=
  w.sham ∨ (w.fixedQuota = some true ∧ w.evadePurpose ∧
    ((w.shortened = some true ∧ w.noRealChange = some true) ∨ w.mismatch))

/-- 합의가 무효일 때 적용할 1일 소정근로시간(분).
[법리] 종전 단체협약·취업규칙이 그 근무형태에 관하여 정한 시간이 적용되고, 1일 8시간을 넘으면 8시간으로 제한된다
(2021다225074). 종전 정함이 없으면 법원이 당사자의 의사를 보충해 정하므로 규칙은 값을 내지 않는다. -/
def fallbackDayMin (w : World) : Option Nat := w.priorDayMin.map (min 480)

/-- 법원이 적용한 1일 소정근로시간이 규칙의 값과 같다. -/
def HoursConfirmed (w : World) : Prop :=
  ClauseVoid w ∧ ∃ m, fallbackDayMin w = some m ∧ w.assertedDayMin = some m

/-- (원심이) 적용한 1일 소정근로시간이 규칙의 값과 다르다. -/
def HoursWrong (w : World) : Prop :=
  ClauseVoid w ∧ ∃ m a, fallbackDayMin w = some m ∧ w.assertedDayMin = some a ∧ a ≠ m

/-- 종전 단체협약의 간주근로시간 합의가 그대로 적용되지 않는다.
[법리] 새 단체협약이 간주 합의를 유지하지 않았으면, 단축 합의가 무효여도 종전 간주 합의가 되살아나지 않는다(2022다291153). -/
def DeemedEnded (w : World) : Prop := w.deemedPrior = some true ∧ w.deemedKept = some false

/-! ## 약정의 효력 -/

/-- 차액 청구를 막는 약정으로서 효력이 없다.
제6조 제3항; [법리] 산입 제외 임금으로 메우기로 한 약정(2006다64245), 개별 동의·수권 없는 노동조합의 포기·유예(2016다32193). -/
def WaiverVoid (w : World) : Prop :=
  (w.waiver = some .contractBelow ∧ BelowMin w) ∨ w.waiver = some .coverByExcluded ∨
    w.waiver = some .unionWaivesAccrued

/-! ## 도급인의 연대책임: 제6조 제7항·제8항 -/

/-- 도급인이 수급인과 연대해 책임진다. -/
def ContractorLiable (w : World) : Prop := w.lowUnitPrice = some true ∧ OwesGap w

/-! ## 벌칙: 제28조 제1항(2012. 7. 1. 전에는 제28조) -/

/-- 고의를 인정하기 어렵다. [법리] 차액 지급의무의 존부·범위에 관하여 다툴 만한 근거가 있다(2015도676). -/
def NoIntent (w : World) : Prop := w.disputable

/-- 최저임금액보다 적은 임금을 지급한 죄가 성립한다. -/
def Offense (w : World) : Prop := OwesGap w ∧ w.knew ∧ ¬ NoIntent w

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
  statedRate := none
  fixedQuota := none
  shortened := none
  noRealChange := none
  priorDayMin := none
  deemedPrior := none
  deemedKept := none
  assertedDayMin := none
  hourKind := none
  waiver := none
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
    (he : ∀ e e', EraIs w e → EraIs w e' → e = e') (hr : ∀ r r', RateIs w r → RateIs w r' → r = r') :
    ¬ (BelowMin w ∧ MeetsMin w) := by
  rintro ⟨hb, hn, g, e, r, hg, h1, h2, _, hle⟩
  rcases hb with hb | ⟨g', e', r', hg', h1', h2', _, hlt⟩
  · exact hn hb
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
    ¬ HoursWrong World.base ∧ ¬ WaiverVoid World.base ∧ ¬ DeemedEnded World.base ∧ ¬ Offense World.base := by
  simp [BelowMin, MeetsMin, ItemCounts, ItemExcluded, ItemTreated, OwesGap, HourPayable, HourNotPayable,
    HoursConfirmed, HoursWrong, WaiverVoid, DeemedEnded, Offense, ClauseVoid, World.base]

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
  ⟨_, rfl, Or.inr ⟨Or.inr ⟨_, _, rfl, rfl, by decide⟩, .old, Or.inl ⟨_, rfl, by decide⟩, rfl⟩⟩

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
  ⟨_, rfl, Or.inr ⟨Or.inl rfl, .old, Or.inr rfl, rfl⟩⟩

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
example : BelowMin { World.base with wage := some (.parts []) } := Or.inl rfl
example : ¬ BelowMin { World.base with statedRate := some 7530, statedEra := some .old } := by
  simp [BelowMin, World.base]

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

end Tests

end VJK.Labor.MinimumWage

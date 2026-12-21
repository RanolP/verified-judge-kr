import VerifiedJudgeKr.Basic

/-!
# 납세의무의 성립·확정과 경정의 효력 (국세기본법 제21조, 제22조, 제22조의3 / 구 제22조의2)

조문 원문은 `data/statutes/국세기본법/법률/제21조/`, `제22조/`, `제22조의2/`, `제22조의3/`, `시행령/제10조의2/`,
버전표는 `docs/nts22/versions.md`.

질문: 납세의무의 성립·확정 시기와 당초처분·경정처분의 관계에 비추어, 그 쟁점에서 납세자의 다툼이 받아들여지는가.
- `unlawful` = 납세자 쪽 결론(그 성립·확정을 전제로 한 처분이 위법하다, 또는 납세자가 그 처분·세액·사유를 다툴 수 있다).
- `lawful` = 과세관청 쪽 결론(처분이 유지된다, 또는 납세자가 그 처분·세액·사유를 다툴 수 없다).
쟁점 유형(`Dispute`)마다 뜻은 아래 `Dispute` 주석과 `docs/nts22/README.md`.

조문에서 옮긴 것:
- 제21조: 소득세·법인세·부가가치세는 과세기간이 끝나는 때, 원천징수하는 소득세·법인세는 지급하는 때,
  상속세·증여세 등은 그 사건이 있는 때, 가산세는 (2019. 12. 31. 전) 가산할 국세의 납세의무가 성립하는 때에 성립한다.
- 제22조·구 시행령 제10조의2(현행 제22조 제2항~제4항): 신고납세 세목은 신고하는 때(무신고·경정이면 정부가 결정하는 때),
  그 밖의 국세는 정부가 결정하는 때, 원천징수하는 소득세·법인세와 인지세는 성립과 동시에 확정된다.
  신고납세 세목의 범위는 시기에 따라 다르다(`selfAssessed`).
- 구 제22조의2(2002. 12. 18. 신설, 그 뒤 최초로 경정하는 분부터) = 현행 제22조의3: 증액경정은 당초 확정된 세액에 관한
  권리·의무관계에 영향을 미치지 아니한다.

날짜는 `YYYYMMDD`. 판결이 적지 않은 사항은 `none`.
-/

namespace VJK.NTS.Correction

/-- 세목 유형(성립·확정 방식에 따른 구분). -/
inductive Tax
  | income        -- 소득세(종합소득 등, 양도소득 제외)
  | capitalGains  -- 양도소득세
  | corp          -- 법인세
  | vat           -- 부가가치세
  | otherSelf     -- 개별소비세(특별소비세)·주세·증권거래세·교육세·교통세 등 신고로 확정되는 그 밖의 국세
  | govAssessed   -- 상속세·증여세 등 정부가 결정하여 확정하는 국세
  | withholding   -- 원천징수하는 소득세·법인세(특별징수하는 주민세 포함)
  | stamp         -- 인지세
  | penalty       -- 가산세
  | surcharge     -- 가산금·중가산금(구 국세징수법)
  deriving Repr, DecidableEq

/-- 쟁점 유형. -/
inductive Dispute
  /-- 개정 법령을 그 납세의무에 적용한 처분. `ref` = 그 법령의 시행일. 성립 전에 시행된 법령이면 `lawful`. -/
  | lawApplies
  /-- 정리·회생절차에서 신고되지 않은 조세채권의 부과·징수. `ref` = 절차개시일. 개시 전 성립분이 실권되었으면 `unlawful`. -/
  | insolvency
  /-- 납세의무의 성립을 전제로 한 부과·징수처분. `ref` = (다툼이 있으면) 성립이 그 이전이어야 하는 날. 성립하지 않았으면 `unlawful`. -/
  | needsAccrual
  /-- 납세의무의 확정을 전제로 한 징수처분·체납처분. `ref` = (다툼이 있으면) 확정이 그 이전이어야 하는 날. 확정되지 않았으면 `unlawful`. -/
  | needsFixing
  /-- 사업양수인의 제2차 납세의무. `ref` = 사업 양도일. 양도일 이전에 확정된 세액이면 `lawful`. -/
  | transferee
  /-- 납세고지를 과세처분으로 보아 취소를 구함. 신고로 확정된 세액 그대로의 고지(징수처분)이면 `lawful`. -/
  | noticeNature
  /-- 징수처분 취소소송에서 납세의무의 존부·범위를 다툼. 다툴 수 없으면 `lawful`. -/
  | contestInCollection
  /-- 소득금액변동통지의 취소를 구함. 다툴 수 없으면(처분이 아니거나 이익이 없으면) `lawful`. -/
  | incomeNotice
  /-- 당초처분과 경정처분 가운데 `target`이 항고소송의 대상으로 존재하는가. 흡수·소멸했거나 독립한 대상이 아니면 `lawful`. -/
  | corrTarget
  /-- 증액경정처분 취소소송에서 당초 신고·결정분의 위법사유를 주장. 주장할 수 없으면 `lawful`. -/
  | corrGrounds
  /-- 증액경정처분 취소소송에서 증액분을 넘어 당초 신고·결정 세액 부분까지 취소를 구함. 구할 수 없으면 `lawful`. -/
  | corrAmount
  deriving Repr, DecidableEq

/-- 두 처분의 관계. -/
inductive Corr
  | increase  -- 같은 납세의무의 세액을 늘리는 경정(증액경정)
  | decrease  -- 세액을 줄이는 경정(감액경정)
  | separate  -- 납세의무의 단위가 다른 별개의 처분
  deriving Repr, DecidableEq

/-- `corrTarget`에서 납세자가 다투는 처분. -/
inductive Target
  | original   -- 당초 신고·결정(감액경정 뒤에는 남은 당초분), 또는 뒤의 증액경정 전에 있던 앞의 처분
  | corrected  -- 경정처분 그 자체(증액경정처분 또는 감액경정처분)
  deriving Repr, DecidableEq

structure Facts where
  /-- 기준일: 다투는 처분일(경정 쟁점이면 경정일). 판결문에 없으면 선고일. -/
  date : Nat
  dispute : Option Dispute := none
  tax : Option Tax := none
  /-- 과세기간 종료일(중간예납·예정신고기간분은 그 기간 종료일, 예정신고납부하는 양도소득세는 양도일이 속하는 달 말일). -/
  periodEnd : Option Nat := none
  /-- 상속개시일·증여재산 취득일 등 성립 사건일. 가산금은 납부기한이 지난 다음 날. -/
  eventDate : Option Nat := none
  /-- 원천징수 대상 소득금액·수입금액을 지급한 날. -/
  payDate : Option Nat := none
  /-- 원천징수 대상 금액을 실제로 지급했는가. -/
  paid : Option Bool := none
  /-- 소득처분에 따른 소득금액변동통지로 지급이 의제되는 원천징수인가. -/
  deemedNotice : Option Bool := none
  /-- 원천징수의무자(법인)가 소득금액변동통지서를 받은 날. -/
  noticeDate : Option Nat := none
  /-- 그 통지가 송달되었고 취소·철회되지 않았는가. -/
  noticeValid : Option Bool := none
  /-- 다투는 세액을 납세자가 신고했는가(예정신고 포함). -/
  returned : Option Bool := none
  returnDate : Option Nat := none
  /-- 다투는 세액을 정부가 결정·경정하여 고지한 날. -/
  assessDate : Option Nat := none
  /-- 쟁점 유형별 기준일(`Dispute` 주석). -/
  ref : Option Nat := none
  /-- 정리·회생채권으로 신고되었는가. -/
  claimFiled : Option Bool := none
  /-- 법정납부기한(공익채권 판단용). -/
  legalDue : Option Nat := none
  /-- 납세고지 세액이 신고세액과 같은가(정부의 결정·경정 없이 고지). -/
  sameAsReturn : Option Bool := none
  /-- 선행 확정행위(소득금액변동통지·부과처분)에 당연무효 사유가 있는가. -/
  priorVoid : Option Bool := none
  /-- 소득금액변동통지의 상대방이 원천징수의무자인 법인인가(소득 귀속자에 대한 통지이면 false). -/
  toCorp : Option Bool := none
  /-- 통지의 취소를 구하는 원고가 그 원천징수의무자 법인인가. -/
  plaintiffIsCorp : Option Bool := none
  /-- 통지로 법인의 소득처분 금액이 새로 생기거나 늘었는가(전체로 줄었으면 false). -/
  netIncrease : Option Bool := none
  corr : Option Corr := none
  target : Option Target := none
  /-- 당초 결정(부과처분)에 대한 불복기간이 지났는가. -/
  objectionExpired : Option Bool := none
  /-- 당초 신고 세액에 대한 경정청구기간이 (증액경정 당시) 지났는가. -/
  claimExpired : Option Bool := none
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

/-- 성립·확정 시점. -/
inductive When
  | at (d : Nat)  -- 그 날 성립(확정)
  | sometime      -- 성립(확정)했으나 날짜를 모름
  | never         -- 성립(확정)하지 않음
  | unknown
  deriving Repr, DecidableEq

def onDate : Option Nat → When
  | some d => .at d
  | none => .unknown

/-- 제21조: 납세의무의 성립시기. -/
def accrual (calibrated : Bool) (f : Facts) : When :=
  match f.tax with
  | none => .unknown
  -- 제1항 제1호·제7호(현행 제2항 제1호·제4호): 과세기간이 끝나는 때. 과세기간은 반드시 끝나므로 종료일을 몰라도 성립은 한다.
  | some .income | some .capitalGains | some .corp | some .vat =>
    match f.periodEnd with
    | some d => .at d
    | none => .sometime
  -- 제2항 제1호(현행 제3항 제1호): 소득금액 또는 수입금액을 지급하는 때.
  -- 소득금액변동통지가 있으면 통지서를 받은 날 지급한 것으로 의제(소득세법 시행령 제192조). 통지가 없거나 철회되면 성립하지 않는다(2006두3803).
  | some .withholding =>
    if f.deemedNotice == some true then
      if f.noticeValid == some false then .never else onDate f.noticeDate
    else if f.paid == some false then .never
    else onDate f.payDate
  | some .govAssessed | some .otherSelf | some .stamp =>
    onDate (f.eventDate.orElse fun _ => f.periodEnd)
  -- 제1항 제11호(2019. 12. 31. 개정 전): 가산할 국세의 납세의무가 성립하는 때. 2020년 이후 성립분의 가산세 종류별 시기는 옮기지 않았다.
  | some .penalty =>
    match f.periodEnd.orElse fun _ => f.eventDate with
    | some d => if d < 20200101 then .at d else .unknown
    | none => .unknown
  -- 가산금은 제21조에 없다. 납부고지에서 정한 납부기한이 지나면 발생·확정된다(2010두3428).
  | some .surcharge => if calibrated then onDate f.eventDate else .unknown

/-- 구 시행령 제10조의2 제1호(현행 제22조 제2항): 그때 신고로 세액이 확정되는 세목인가. `r`은 신고일.
부가가치세·특별소비세·주세 1977. 7. 1.~, 법인세 1980. 1. 1.~, 소득세 1996. 1. 1.~.
양도소득세는 `calibrated`에서 2000. 1. 1. 이후 양도분부터(2003두8180). -/
def selfAssessed (calibrated : Bool) (f : Facts) (r : Nat) : Bool :=
  match f.tax with
  | some .vat | some .otherSelf => decide (r ≥ 19770701)
  | some .corp => decide (r ≥ 19800101)
  | some .income => decide (r ≥ 19960101)
  | some .capitalGains =>
    if calibrated then decide (f.periodEnd.getD r ≥ 20000101) else decide (r ≥ 19960101)
  | _ => false

/-- 다투는 세액이 납세자의 신고로 확정되었는가. -/
def fixedByReturn (calibrated : Bool) (f : Facts) : Bool :=
  (f.returned == some true || f.returnDate.isSome) && selfAssessed calibrated f (f.returnDate.getD f.date)

/-- 제22조: 납세의무의 확정시기. -/
def fixing (calibrated : Bool) (f : Facts) : When :=
  match f.tax with
  | none => .unknown
  -- 제22조 제2항(현행 제4항): 성립하는 때에 특별한 절차 없이 확정
  | some .withholding | some .stamp | some .surcharge => accrual calibrated f
  | _ =>
    -- 신고하는 때. 예정신고도 신고다(2010두3428, 2009두22850).
    if fixedByReturn calibrated f then
      match f.returnDate with
      | some d => .at d
      | none => .sometime
    -- 정부가 결정하는 때
    else onDate f.assessDate

/-- 성립(확정)을 전제로 한 처분: 성립(확정)하지 않았거나 기준일 뒤이면 위법. -/
def needs (w : When) (ref : Option Nat) : Verdict :=
  match w, ref with
  | .never, _ => .unlawful
  | .unknown, _ => .undetermined
  | .at d, some r => if d ≤ r then .lawful else .unlawful
  | .at _, none => .lawful
  | .sometime, none => .lawful
  | .sometime, some _ => .undetermined

/-- 당초 신고·결정 세액을 더 다툴 수 없게 되었는가: 불복기간과 경정청구기간이 모두 지나야 한다(2011두4855, 2012두12822).
해당 없는 기간은 `none`. -/
def originalClosed (f : Facts) : Option Bool :=
  if f.objectionExpired == some false || f.claimExpired == some false then some false
  else if f.objectionExpired == some true || f.claimExpired == some true then some true
  else none

/-- 구 제22조의2 적용 여부: 2002. 12. 18. 이후 최초로 경정하는 분부터(법률 제6782호 부칙 제2항). -/
def sec22_2 (f : Facts) : Bool := decide (f.date ≥ 20021218)

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  match f.dispute with
  | none => .undetermined
  -- 과세기간 중 개정된 법령도 과세기간 종료(성립) 전에 시행되었으면 적용된다(문언: 제21조·제18조 제2항. 2000두8608, 2005두50).
  | some .lawApplies =>
    match accrual calibrated f, f.ref with
    | .at d, some r => if r ≤ d then .lawful else .unlawful
    | _, _ => .undetermined
  -- 절차개시 전에 성립한 조세채권은 정리(회생)채권이고 신고하지 않으면 실권된다(2003두8814).
  -- 개시 당시 법정납부기한이 오지 않은 것은 공익채권(2010두27523 전합: 지정납부기한이 아니라 법정납부기한).
  | some .insolvency =>
    match accrual calibrated f, f.ref with
    | .at d, some r =>
      if d ≥ r then .lawful
      else if (f.legalDue.map fun x => decide (x ≥ r)) == some true then .lawful
      else match f.claimFiled with
        | some false => .unlawful
        | some true => .lawful
        | none => .undetermined
    | .never, _ => .unlawful
    | _, _ => .undetermined
  | some .needsAccrual => needs (accrual calibrated f) f.ref
  | some .needsFixing => needs (fixing calibrated f) f.ref
  | some .transferee =>
    match fixing calibrated f, f.ref with
    | .at d, some r => if d ≤ r then .lawful else .unlawful
    | .never, _ => .unlawful
    | _, _ => .undetermined
  -- 신고로 확정된 세액을 경정 없이 그대로 고지한 것은 징수처분이다(문언: 제22조. 2003두8180).
  | some .noticeNature =>
    match f.tax with
    | none => .undetermined
    | some .withholding | some .stamp => .lawful
    | _ =>
      if f.sameAsReturn == some false then .unlawful
      else if fixedByReturn calibrated f then .lawful
      else .unlawful
  | some .contestInCollection =>
    if f.priorVoid == some true then .unlawful
    else match f.tax with
      | none => .undetermined
      | some .withholding =>
        -- 소득금액변동통지가 납세의무를 확정하는 처분이므로 징수처분 소송에서는 다툴 수 없다(2009두14439).
        -- 문언(제22조: 특별한 절차 없이 확정)으로는 선행 처분이 없으므로 다툴 수 있다.
        if calibrated && f.deemedNotice == some true then .lawful else .unlawful
      | _ => .lawful
  | some .incomeNotice =>
    -- 문언: 원천징수하는 소득세는 특별한 절차 없이 확정되므로 통지는 확정 절차가 아니다.
    if !calibrated then .lawful
    -- 소득 귀속자에 대한 통지는 처분이 아니다(2011두14227).
    else if f.toCorp == some false then .lawful
    -- 귀속자는 법인에 대한 통지의 취소를 구할 법률상 이익이 없다(2012두27954).
    else if f.plaintiffIsCorp == some false then .lawful
    -- 소득처분 금액이 전체로 줄었으면 법인에 불이익한 처분이 아니다(2009두5510).
    else if f.netIncrease == some false then .lawful
    -- 법인에 대한 통지는 원천징수의무를 성립·확정시키는 처분이다(2002두1878 전합).
    else if f.toCorp == some true then .unlawful
    else .undetermined
  | some .corrTarget =>
    match f.corr, f.target with
    -- 납세의무의 단위가 다른 처분은 흡수되지 않는다(2011두7311).
    | some .separate, some _ => .unlawful
    | some .increase, some .original =>
      -- 당초 신고·결정은 증액경정처분에 흡수되어 소멸한다. 구 제22조의2 시행 뒤에도 같다(2008두17134, 2010두4599).
      if calibrated then .lawful
      -- 문언: 증액경정은 당초 확정된 세액에 관한 권리·의무관계에 영향을 미치지 아니한다(당초처분 존속).
      else if sec22_2 f then .unlawful else .undetermined
    | some .increase, some .corrected =>
      if calibrated || sec22_2 f then .unlawful else .undetermined
    -- 감액경정 뒤에는 남은 당초분이 대상이고 감액경정처분은 대상이 아니다(2010두4599 설시).
    | some .decrease, some .original =>
      if calibrated || sec22_2 f then .unlawful else .undetermined
    | some .decrease, some .corrected => if calibrated then .lawful else .undetermined
    | _, _ => .undetermined
  | some .corrGrounds =>
    match f.corr with
    | some .increase =>
      -- 증액경정처분 소송에서 당초 신고·결정의 위법사유도 주장할 수 있다(2006두17390).
      if calibrated then .unlawful
      else if sec22_2 f then .lawful else .undetermined
    | _ => .undetermined
  | some .corrAmount =>
    match f.corr with
    | some .increase =>
      if !calibrated then (if sec22_2 f then .lawful else .undetermined)
      -- 구 제22조의2 전: 당초분이 확정되었어도 당초 세액까지 다툴 수 있다(2006두17390이 든 종래 판례).
      else if !sec22_2 f then .unlawful
      -- 더 다툴 수 없게 된 당초 세액은 취소를 구할 수 없고 증액된 세액 한도에서만 구할 수 있다(2008두22280, 2011두4855).
      -- 불복기간·경정청구기간이 남아 있으면 당초 세액도 구할 수 있다(2011두4855, 2012두12822).
      else match originalClosed f with
        | some true => .lawful
        | some false => .unlawful
        | none => .undetermined
    | _ => .undetermined

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.NTS.Correction

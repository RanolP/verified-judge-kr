import VerifiedJudgeKr.Basic

/-!
# 조세 불복의 전심절차·청구기간·제소기간 (국세기본법 제55조·제56조·제61조·제68조, 행정소송법 제18조·제20조)

조문 원문은 `data/statutes/국세기본법/법률/제55조/`, `제56조/`, `제61조/`, `제68조/`, `제4조/`, `제5조/`,
`data/statutes/행정소송법/법률/제18조/`, `제20조/`, 버전표와 부칙 적용례는 `docs/nts55/versions.md`.

질문: 그 조세소송(또는 그 전 단계인 이의신청·심사청구·심판청구)이 전심절차와 기간 요건을 갖추어 적법한가.
세 요건을 따로 계산해 모두 충족이면 `lawful`, 하나라도 불충족이면 `unlawful`, 불충족은 없지만 사실이 모자라 정할 수 없는 요건이 있으면 `undetermined`.

1. 전심 경유(`exhaustOk`): 국세는 필요적 전치(제56조 제2항). 2000. 1. 1. 전에 처음 불복청구를 한 사건은 심사청구와 심판청구를
   모두, 그 뒤는 둘 중 하나(법률 제5993호 부칙 제2조). 지방세는 구 지방세법 제78조 제2항이 있던 때(1997. 10. 1.~2001. 12. 31.)와
   지방세기본법 제98조 제3항이 적용되는 2021. 1. 1. 이후 제소분만 필요적 전치(행정소송법 제18조 제1항 단서의 '다른 법률').
2. 불복청구기간(`claimOk`): 처분 통지를 받은 날(또는 앞 단계 결정 통지를 받은 날)부터 60일, 1999. 1. 1. 이후 제기분은 90일
   (제61조·제68조·제66조, 법률 제5579호 부칙 제5조). 기한연장 사유가 있으면 사유 소멸일부터 14일(제61조 제4항).
3. 제소기간(`suitOk`): 국세는 전심 결정 통지를 받은 날부터 60일, 1999. 1. 1. 이후 제소분은 90일(제56조 제3항).
   지방세(임의적 전치인 때)는 행정소송법 제20조: 행정심판청구를 한 때는 재결서 송달일부터, 아니면 처분을 안 날부터 90일, 처분일부터 1년.

기간은 초일을 넣지 않고 세며(국세기본법 제4조, 민법 제157조), 말일이 공휴일(뒤에는 토요일·근로자의 날 포함)이면
다음 날로 넘긴다(국세기본법 제5조, 민법 제161조). 날짜 계산은 이 모듈 안의 `toDays`/`ofDays`/`onTime`으로 한다.
지방세 조문은 `data/statutes/지방세법/법률/제78조/`, `data/statutes/지방세기본법/법률/제98조/`.

판결이 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다. 통지받은 날 없이 결정일만 있으면 결정일을 통지일의 하한으로만 쓴다.
-/

namespace VJK.NTS.Appeal

/-! ## 날짜 계산 -/

/-- `YYYYMMDD`를 0000-03-01부터의 날 수로(그레고리력). -/
def toDays (d : Nat) : Nat :=
  let y := d / 10000
  let m := d / 100 % 100
  let dd := d % 100
  let y' := if m ≤ 2 then y - 1 else y
  let era := y' / 400
  let yoe := y' - era * 400
  let mp := (m + 9) % 12
  let doy := (153 * mp + 2) / 5 + dd - 1
  era * 146097 + (yoe * 365 + yoe / 4 - yoe / 100 + doy)

/-- 날 수를 `YYYYMMDD`로. `toDays`의 역함수. -/
def ofDays (z : Nat) : Nat :=
  let era := z / 146097
  let doe := z - era * 146097
  let yoe := (doe - doe / 1460 + doe / 36524 - doe / 146096) / 365
  let doy := doe - (365 * yoe + yoe / 4 - yoe / 100)
  let mp := (5 * doy + 2) / 153
  let dd := doy - (153 * mp + 2) / 5 + 1
  let m := if mp < 10 then mp + 3 else mp - 9
  let y := yoe + era * 400 + (if m ≤ 2 then 1 else 0)
  y * 10000 + m * 100 + dd

def addDays (d n : Nat) : Nat := ofDays (toDays d + n)

/-- 요일: 0 수, 1 목, 2 금, 3 토, 4 일, 5 월, 6 화 (날 수 0인 0000-03-01이 수요일). -/
def weekday (d : Nat) : Nat := toDays d % 7

/-- 날 수 `z`인 날이 기간 말일을 다음 날로 넘기는 날인가. `satFrom` 이후의 토요일, `labor`이면 2006. 4. 28. 이후의 5월 1일(국세기본법 제5조).
양력 날짜가 고정된 법정 공휴일은 계산하고, 음력 명절·임시공휴일·대체공휴일 등은 `hol`(판결이 공휴일이라고 적은 날)로 받는다. -/
def isOff (satFrom : Nat) (labor : Bool) (hol : List Nat) (z : Nat) : Bool :=
  z % 7 == 4 || (z % 7 == 3 && toDays satFrom ≤ z) ||
  (fun d => (fun md =>
    md == 101 || md == 301 || md == 505 || md == 606 || md == 815 || md == 1003 || md == 1225 ||
    (md == 102 && d < 19990101) || (md == 103 && d < 19900101) ||
    (md == 405 && d < 20060101) || (md == 717 && d < 20080101) ||
    (md == 1001 && d < 19910101) || (md == 1009 && (d < 19910101 || 20130101 ≤ d)) ||
    (labor && md == 501 && 20060428 ≤ d)) (d % 10000) || hol.contains d) (ofDays z)

/-- 기산일 `base`(통지받은 날, 초일불산입)부터 `n`일의 기간 안에 `filed`가 드는가.
말일이 쉬는 날이면 그 다음 날이 말일이 된다(연휴를 생각해 엿새까지 넘긴다).
말일을 구해 비교하지 않고, 원래 말일 `e` 뒤 `k`일째 제기는 `e`부터 `e+k-1`까지가 모두 쉬는 날일 때만 기간 안으로 본다(같은 뜻). -/
def onTime (satFrom : Nat) (labor : Bool) (hol : List Nat) (base n filed : Nat) : Bool :=
  (fun e a => (fun off =>
    a ≤ e ||
    (a == e + 1 && off e) ||
    (a == e + 2 && off e && off (e + 1)) ||
    (a == e + 3 && off e && off (e + 1) && off (e + 2)) ||
    (a == e + 4 && off e && off (e + 1) && off (e + 2) && off (e + 3)) ||
    (a == e + 5 && off e && off (e + 1) && off (e + 2) && off (e + 3) && off (e + 4)) ||
    (a == e + 6 && off e && off (e + 1) && off (e + 2) && off (e + 3) && off (e + 4) && off (e + 5)))
    (isOff satFrom labor hol)) (toDays base + n) (toDays filed)

/-! ## 사실과 결론 -/

inductive Tax | national | local
  deriving Repr, DecidableEq

/-- 관련 처분의 전심절차를 거친 사람. -/
inductive By | self | coObligor | otherPerson
  deriving Repr, DecidableEq

structure Facts where
  /-- 기준일(YYYYMMDD): 최초 불복청구일, 없으면 소 제기일·처분일. 판결의 구법 표기가 더 이르면 그 개정 전날. -/
  date : Option Nat := none
  tax : Option Tax := none
  /-- 다투는 처분에 대해 원고 본인이 이의신청·심사청구·심판청구를 하여 결정을 받았는가(각하 포함). -/
  objection : Option Bool := none
  review : Option Bool := none
  tribunal : Option Bool := none
  /-- 불복청구기간: 기산일(처분 또는 앞 단계 결정의 통지를 받은 날), 통지일이 없을 때의 결정일, 청구일. -/
  claimBase : Option Nat := none
  claimDecision : Option Nat := none
  claimFiled : Option Nat := none
  /-- 앞 단계 결정이 재조사결정인가, 그 후속 처분의 통지를 받은 날. -/
  claimReinvest : Option Bool := none
  claimFollowup : Option Nat := none
  /-- 날짜 없이 판결이 인정한 청구기간(처분·앞 단계 결정 통지일 기준) 준수 여부. -/
  claimTimely : Option Bool := none
  /-- 법정 기한연장 사유(국세기본법 제6조)가 인정되는가, 그 사유가 소멸한 날. -/
  extCause : Option Bool := none
  extEnd : Option Nat := none
  /-- 제소기간: 기산일(전심 결정 통지·송달을 받은 날), 통지일이 없을 때의 결정일, 소 제기일, 청구취지 변경일. -/
  suitBase : Option Nat := none
  suitDecision : Option Nat := none
  suitFiled : Option Nat := none
  suitAmended : Option Nat := none
  /-- 제소 전 마지막 전심 결정이 재조사결정인가, 후속 처분 통지일, 그에 대한 재청구 여부와 그 결정 통지일. -/
  suitReinvest : Option Bool := none
  suitFollowup : Option Nat := none
  reclaim : Option Bool := none
  reclaimNotice : Option Nat := none
  /-- 날짜 없이 판결이 인정한 제소기간 준수 여부: 전심 결정 통지일 기준, 후속 처분 통지일 기준. -/
  suitTimely : Option Bool := none
  suitTimelyFollowup : Option Bool := none
  /-- 처분이 있음을 안 날, 처분일(전심 없이 제기한 지방세 소송). -/
  known : Option Nat := none
  disposed : Option Nat := none
  /-- 관련 처분(또는 다른 납세의무자의 처분)에 대해 적법한 전심절차를 거쳤는가, 누가 거쳤는가, 위법사유가 공통되는가. -/
  relatedExhausted : Option Bool := none
  relatedBy : Option By := none
  commonGround : Option Bool := none
  /-- 판결이 공휴일이라고 적은 날. -/
  holidays : List Nat := []
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

def and3 : Option Bool → Option Bool → Option Bool → Option Bool
  | some false, _, _ => some false
  | _, some false, _ => some false
  | _, _, some false => some false
  | some true, some true, some true => some true
  | _, _, _ => none

def and2 (a b : Option Bool) : Option Bool := and3 a b (some true)

def toVerdict : Option Bool → Verdict
  | some true => .lawful
  | some false => .unlawful
  | none => .undetermined

/-! ## 기간 -/

/-- 국세 불복청구기간·제소기간의 날 수. 1999. 1. 1. 이후 제기분부터 90일(법률 제5579호 부칙 제5조 제1항).
다만 시행 당시 종전 60일이 이미 지난 처분은 다시 제기할 수 없다(같은 조 제2항). -/
def taxDays (base filed : Nat) : Nat :=
  if filed < 19990101 then 60
  else if addDays base 60 < 19990101 then 60
  else 90

/-- 국세기본법상 청구(이의신청·심사청구·심판청구)가 기간 안인가. 토요일·근로자의 날은 2006. 4. 28.부터(법률 제7930호 제5조). -/
def claimOnTime (hol : List Nat) (base filed : Nat) : Bool :=
  onTime 20060428 true hol base (taxDays base filed) filed

/-- 행정소송이 `days`일의 제소기간 안인가. 토요일은 2008. 3. 21.부터(민법 제161조, 법률 제8720호 부칙 제1조). -/
def suitOnTime (hol : List Nat) (days base filed : Nat) : Bool :=
  onTime 20080321 false hol base days filed

/-- 국세 제소기간(제56조 제3항) 안인가. -/
def taxSuitOnTime (hol : List Nat) (base filed : Nat) : Bool :=
  suitOnTime hol (taxDays base filed) base filed

/-- 기한 안인가. 통지받은 날 `base`가 있으면 계산한다. 없고 결정일 `lower`만 있으면 통지일은 결정일 이후이므로
결정일 기준 기한 안이면 준수로 확정하고, 아니면 판결의 인정 `fallback`을 따른다(없으면 미정).
날짜가 아예 없으면 `fallback`, 그것도 없으면 다툼 없음. -/
def within (ok : Nat → Nat → Bool) (base lower filed : Option Nat) (fallback : Option Bool) : Option Bool :=
  match filed, base, lower with
  | some a, some b, _ => some (ok b a)
  | some a, none, some l => if ok l a then some true else fallback
  | _, _, _ => some (fallback.getD true)

/-- 재조사결정 뒤 후속 처분 통지일 기준의 기간 준수. 후속 처분 통지일이나 청구일이 없으면 판결의 인정 `fb`,
그것도 없으면 결정 통지일 기준으로 이미 준수인 때만 준수(후속 처분 통지는 결정 통지보다 늦다), 아니면 미정. -/
def withinFollowup (ok : Nat → Nat → Bool) (followup filed : Option Nat) (fb fromDecision : Option Bool) : Option Bool :=
  match followup, filed with
  | some b, some a => some (ok b a)
  | _, _ =>
    match fb with
    | some b => some b
    | none => if fromDecision == some true then some true else none

/-! ## 전심 경유 -/

/-- 국세: 다투는 처분에 대해 필요한 전심 결정을 거쳤는가. 2000. 1. 1. 전에 처음 불복청구를 한 사건은 심사청구와
심판청구를 모두(구 제56조 제2항·제68조), 그 뒤는 심사청구 또는 심판청구(법률 제5993호, 부칙 제2조).
기준일이 없으면 두 규정의 답이 같을 때만 그 답. -/
def ownNational (f : Facts) : Option Bool :=
  let two := f.review.getD true && f.tribunal.getD true
  let one := f.review == some true || f.tribunal == some true ||
    (f.review != some false && f.tribunal != some false)
  match f.date with
  | some d => some (if d < 20000101 then two else one)
  | none => if two == one then some two else none

/-- 전심절차를 다시 거치지 않아도 되는 정당한 사유(calibrated).
대법원 2000. 9. 26. 선고 99두1557, 2006. 4. 14. 선고 2005두10170, 2011. 1. 27. 선고 2009두13436, 2013. 2. 14. 선고 2011두25005:
원고 본인이 관련 처분(흡수된 당초 처분, 단계적으로 이어진 처분, 다른 과세기간 처분)에 대해 적법한 전심절차를 거쳤고
위법사유가 공통되어 전심기관이 판단할 기회를 가진 경우. 동일한 처분으로 동일한 의무를 지는 다른 납세의무자가 거친 경우도 같다(위 판결들의 법리 설시).
타인이 별개의 처분에 대해 거친 전심은 해당하지 않는다(2001. 3. 27. 선고 99두8039, 2006. 12. 7. 선고 2005두4106, 2014. 12. 11. 선고 2012두20618).
본인이 거친 전심이라도 세목이 다른 별개 처분에 대한 것으로 위법사유 공통이 인정되지 않았거나(2001. 6. 12. 선고 99두8930),
당사자적격이 없어 각하된 것이면(2009. 5. 28. 선고 2007두25817) 해당하지 않는다. -/
def excused (f : Facts) : Bool :=
  f.relatedExhausted == some true && f.commonGround == some true &&
  (f.relatedBy == some .self || f.relatedBy == some .coObligor)

def exhaustNational (calibrated : Bool) (f : Facts) : Option Bool :=
  if calibrated && excused f then some true else ownNational f

/-! ## 불복청구기간 -/

/-- 처분(또는 앞 단계 결정) 통지일 기준의 청구기간 준수. -/
def claimFromNotice (f : Facts) : Option Bool :=
  within (claimOnTime f.holidays) f.claimBase f.claimDecision f.claimFiled f.claimTimely

/-- 청구기간. `calibrated`는 앞 단계 결정이 재조사결정이면 후속 처분의 통지를 받은 날부터 센다
(대법원 2010. 6. 25. 선고 2007두12514 전원합의체). 기간을 넘겼더라도 기한연장 사유가 인정되면 사유 소멸일부터 14일(제61조 제4항). -/
def claimOk (calibrated : Bool) (f : Facts) : Option Bool :=
  let lit := claimFromNotice f
  let r := if calibrated && f.claimReinvest == some true then
      withinFollowup (claimOnTime f.holidays) f.claimFollowup f.claimFiled none lit
    else lit
  if r == some false && f.extCause == some true then
    match f.extEnd, f.claimFiled with
    | some e, some a => some (onTime 20060428 true f.holidays e 14 a)
    | _, _ => none
  else r

/-! ## 제소기간 -/

/-- 제소기간을 따지는 소 제기일. 청구취지 변경으로 대상 처분을 바꾸면 변경한 때가 기준이다(민사소송법 제265조).
`calibrated`: 위법사유가 공통된 증액경정처분으로 청구취지를 바로잡은 것이면 당초 소 제기 시(대법원 2013. 2. 14. 선고 2011두25005). -/
def suitDate (calibrated : Bool) (f : Facts) : Option Nat :=
  match f.suitAmended with
  | some a => if calibrated && f.commonGround == some true then f.suitFiled else some a
  | none => f.suitFiled

/-- 전심 결정 통지일 기준의 국세 제소기간 준수(제56조 제3항). -/
def suitFromNotice (calibrated : Bool) (f : Facts) : Option Bool :=
  within (taxSuitOnTime f.holidays) f.suitBase f.suitDecision (suitDate calibrated f) f.suitTimely

/-- 후속 처분 통지일(재청구를 인정하는 때에는 그 결정 통지일) 기준의 국세 제소기간 준수. -/
def suitFromFollowup (calibrated allowReclaim : Bool) (f : Facts) : Option Bool :=
  if allowReclaim && f.reclaim == some true then
    withinFollowup (taxSuitOnTime f.holidays) f.reclaimNotice (suitDate calibrated f) f.suitTimelyFollowup none
  else
    withinFollowup (taxSuitOnTime f.holidays) f.suitFollowup (suitDate calibrated f) f.suitTimelyFollowup (suitFromNotice calibrated f)

/-- 국세 제소기간. 마지막 전심 결정이 재조사결정인 경우:
2017. 1. 1. 이후 제소분은 문언상 후속 처분 통지일(다시 심사·심판청구를 거쳤으면 그 결정 통지일)부터 90일(제56조 제4항, 법률 제14382호 부칙 제4조).
그 전 제소분은 `literal`이면 재조사결정 통지일부터, `calibrated`이면 후속 처분 통지일부터 세고(대법원 2010. 6. 25. 선고 2007두12514 전원합의체),
그때 임의로 다시 한 심판청구는 기간 진행을 막지 못한다(대법원 2014. 7. 24. 선고 2011두14227). -/
def suitNational (calibrated : Bool) (f : Facts) : Option Bool :=
  if f.suitReinvest == some true then
    if 20170101 ≤ ((suitDate calibrated f).getD (f.date.getD 0)) then suitFromFollowup calibrated true f
    else if calibrated then suitFromFollowup calibrated false f
    else suitFromNotice calibrated f
  else suitFromNotice calibrated f

/-- 행정소송법 제20조(지방세, 임의적 전치인 때). 적법한 행정심판청구가 있었으면 재결서(결정서)를 송달받은 날부터,
없으면 처분이 있음을 안 날부터 90일(1998. 3. 1. 전 제소분은 60일·180일), 그리고 처분이 있은 날부터 1년.
이의신청 없이 한 심사청구는 부적법하여 청구가 없는 것과 같다(대법원 2003. 8. 22. 선고 2001두3525). -/
def suitHsa (f : Facts) : Option Bool :=
  let old := (f.suitFiled.getD 19980301) < 19980301
  let proper := f.objection == some true || f.tribunal == some true ||
    (f.review == some true && f.objection != some false)
  if proper then
    within (suitOnTime f.holidays (if old then 60 else 90)) f.suitBase f.suitDecision f.suitFiled f.suitTimely
  else
    and2 (within (suitOnTime f.holidays (if old then 180 else 90)) f.known none f.suitFiled f.suitTimely)
      (match f.disposed, f.suitFiled with
       | some d, some a => some (decide (a ≤ d + 10000))
       | _, _ => some true)

/-! ## 판단 -/

def judgeNational (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict (and3 (exhaustNational calibrated f) (claimOk calibrated f) (suitNational calibrated f))

/-- 지방세. 기준은 소 제기일(없으면 기준일).
- 2021. 1. 1. 이후 제소분: 심판청구 필요적 전치, 결정 통지일부터 90일(지방세기본법 제98조 제3항·제4항, 법률 제16854호 부칙 제11조). 국세와 같은 꼴로 본다.
- 1997. 10. 1.~2001. 12. 31. 제소분의 `literal`: 구 지방세법 제78조 제2항 문언대로 이의신청과 심사청구를 모두 거쳐야 한다.
- 그 밖, 그리고 위 기간의 `calibrated`: 위 제78조 제2항은 위헌결정(헌법재판소 2001. 6. 28. 2000헌바30)으로 효력을 잃어 임의적 전치이고
  제소기간은 행정소송법 제20조에 따른다(대법원 2001. 9. 18. 선고 2000두2662, 2003. 8. 22. 선고 2001두3525). -/
def judgeLocal (calibrated : Bool) (f : Facts) : Verdict :=
  match (match f.suitFiled with | some a => some a | none => f.date) with
  | none => toVerdict (if calibrated then suitHsa f else none)
  | some sd =>
    if 20210101 ≤ sd then
      toVerdict (and3 (if calibrated && excused f then some true else some (f.tribunal.getD true))
        (claimOk calibrated f) (suitNational calibrated f))
    else if !calibrated && 19971001 ≤ sd && sd < 20020101 then
      toVerdict (and3 (some (f.objection.getD true && f.review.getD true)) (claimOk false f)
        (within (suitOnTime f.holidays 90) f.suitBase f.suitDecision f.suitFiled f.suitTimely))
    else toVerdict (suitHsa f)

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  match f.tax with
  | some .local => judgeLocal calibrated f
  | _ => judgeNational calibrated f

/-- 그때 문언 그대로. -/
def literal := judgeWith false
/-- 보정용 판례가 선언한 법리 반영. -/
def calibrated := judgeWith true

end VJK.NTS.Appeal

import VerifiedJudgeKr.Basic

/-!
# 조세 불복의 전심절차·청구기간·제소기간 (명제 규칙)

국세기본법 제5조·제55조·제56조·제61조·제65조·제66조·제68조, 행정소송법 제18조·제20조,
지방세기본법 제98조. 조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/…/index.tsv`와
`docs/nts55/rules.json`, 버전표와 부칙 적용례는 `docs/nts55/versions.md`에 있다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것. 세목, 통지·청구·제소의 날짜,
   어느 청구를 했는지, 결정이 재조사결정인지 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드와 `docs/nts55/rules.json`의 `evaluative` 목록):
   수령권한의 위임, 기한연장 사유, 위법사유의 공통, 전심기관의 판단 기회, 가혹함처럼 원자 사실로 풀지 못한 판단.
   판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓸 수 있다.
3. **법령 규칙**(이 파일의 `def`·`inductive`): 조문을 옮긴 명제. 판례 법리에서 온 것은 `[법리]`로 표시하고
   출처 판결을 `docs/nts55/rules.json`의 `doctrines`에 적는다.

기간 준수는 "기산일 + 날 수 + 말일 특례"를 날짜에서 계산한다. 기간을 지켰다는 결론(`ClaimTimely`, `SuitTimely`)과
넘겼다는 결론(`ClaimLate`, `SuitLate`)은 서로의 부정으로 두지 않고 따로 정의한다. 기산일이 될 수 있는 날이
여럿일 때, 지켰다는 쪽은 가장 이른 후보로도 기간 안이면 성립하고(`…StartL`), 넘겼다는 쪽은 그 단계를 지배하는
기산일로 세어 넘겨야 성립한다(`…StartU`). 단서·예외(기한연장 사유, 전심 생략의 정당한 사유, 청구취지 정정)는
본문 요건과 따로 두었고, 본문 요건의 흠을 증명할 때 "예외가 없다"를 전제로 삼지 않는다.

판례 파일(`NTS/Appeal/Cases/`)은 `Findings w`(인정사실)와 `Assessments w`(판단 전제)에서 `Unlawful w`,
`Lawful w` 또는 다투어진 요건 하나(`ExhaustOk w`, `SuitTimely w`, `ClaimTimely w s`)를 증명한다. 사람 검토 전이다.
-/

namespace VJK.NTS.Appeal

/-! ## 날짜 계산

국세기본법 제4조(기간의 계산은 민법에 따른다), 민법 제157조(초일불산입)·제161조(말일이 공휴일이면 다음 날),
국세기본법 제5조 제1항(기한의 특례). -/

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

/-- `d`에서 `n`일 뒤의 날짜. -/
def addDays (d n : Nat) : Nat := ofDays (toDays d + n)

/-- 요일: 0 수, 1 목, 2 금, 3 토, 4 일, 5 월, 6 화 (날 수 0인 0000-03-01이 수요일). -/
def weekday (d : Nat) : Nat := toDays d % 7

/-- 날 수 `z`인 날이 기간 말일을 다음 날로 넘기는 날인가.
일요일, `satFrom` 이후의 토요일, `labor`이면 2006. 4. 28. 이후의 5월 1일(국세기본법 제5조 제1항, 법률 제7930호).
양력 날짜가 고정된 공휴일(관공서의 공휴일에 관한 규정)은 계산하고, 음력 명절·임시공휴일·대체공휴일·선거일은
`hol`(판결문이 공휴일이라고 적은 날)로 받는다. -/
def isOff (satFrom : Nat) (labor : Bool) (hol : List Nat) (z : Nat) : Bool :=
  z % 7 == 4 || (z % 7 == 3 && toDays satFrom ≤ z) ||
  (fun d => (fun md =>
    md == 101 || md == 301 || md == 505 || md == 606 || md == 815 || md == 1003 || md == 1225 ||
    (md == 102 && d < 19990101) || (md == 103 && d < 19900101) ||
    (md == 405 && d < 20060101) || (md == 717 && d < 20080101) ||
    (md == 1001 && d < 19910101) || (md == 1009 && (d < 19910101 || 20130101 ≤ d)) ||
    (labor && md == 501 && 20060428 ≤ d)) (d % 10000) || hol.contains d) (ofDays z)

/-- 말일(날 수 `e`)이 쉬는 날이면 그 다음 날로 넘긴 말일. 연휴를 생각해 엿새까지 넘긴다. -/
def rollEnd (off : Nat → Bool) (e : Nat) : Nat :=
  if !off e then e
  else if !off (e + 1) then e + 1
  else if !off (e + 2) then e + 2
  else if !off (e + 3) then e + 3
  else if !off (e + 4) then e + 4
  else if !off (e + 5) then e + 5
  else e + 6

/-- 기산일 `base`(초일불산입)부터 `n`일의 기간 안에 `filed`가 드는가. -/
def onTime (satFrom : Nat) (labor : Bool) (hol : List Nat) (base n filed : Nat) : Bool :=
  toDays filed ≤ rollEnd (isOff satFrom labor hol) (toDays base + n)

/-! ## 원자 사실의 어휘 -/

/-- 세목의 종류. -/
inductive Tax
  /-- 국세(국세기본법 제55조의 처분). -/
  | national
  /-- 지방세. -/
  | localTax
  deriving Repr, DecidableEq

/-- 불복청구의 단계. -/
inductive Stage
  /-- 이의신청. -/
  | objection
  /-- 심사청구. -/
  | review
  /-- 심판청구. -/
  | tribunal
  deriving Repr, DecidableEq

/-- 불복청구를 각하한 결정이 든 이유(결정이 스스로 적은 이유. 그 각하가 옳은지는 말하지 않는다). -/
inductive DismissReason
  /-- 청구기간이 지난 뒤의 청구라는 이유(제65조 제1항 제1호 앞부분). -/
  | late
  /-- 청구서의 서식·기재사항·절차의 흠에 대한 보정요구에 응하지 않았다는 이유. -/
  | formUncorrected
  /-- 처분의 과세요건(비과세·감면 등)에 관한 증빙서류를 내라는 보정요구에 응하지 않았다는 이유. -/
  | evidenceUnsubmitted
  deriving Repr, DecidableEq

/-- 전심을 거친 앞 처분(또는 통지)과 다투는 처분의 짝. 두 처분이 무엇인지만 말하고, 독립한 처분인지·전심을 생략할 수
있는지는 말하지 않는다(`IndependentPair`가 정한다). -/
inductive PriorPair
  /-- 당초 처분(또는 앞선 경정처분)과 그것을 다시 증액하거나 소송 중에 바꾼 처분. -/
  | raised
  /-- 같은 납세의무자의 같은 세목, 다른 과세기간의 처분. -/
  | otherPeriod
  /-- 같은 제2차 납세의무자에게 차례로 한 지정·납부통지. -/
  | secondaryRounds
  /-- 같은 법인소득에 근거한 법인세(방위세) 처분과 갑종근로소득세(방위세) 처분. -/
  | corporateAndWage
  /-- 법인에 대한 법인세·인정상여처분과 그 상여의 귀속자 본인에 대한 종합소득세 처분. -/
  | corporateAndOwner
  /-- 소득금액변동통지와 그에 뒤따른 원천징수 소득세 납세고지처분. -/
  | incomeNotice
  /-- 주된 납세의무자에 대한 처분과 제2차 납세의무자에 대한 처분. -/
  | principalAndSecondary
  deriving Repr, DecidableEq

/-- 다투는 처분에 대하여 원고(청구인)가 한 불복청구 하나에 관한 사실. -/
structure Claim where
  /-- 그 청구를 했다. `false`는 판결문이 하지 않았다고 적은 때에만 쓴다. -/
  made : Bool := false
  /-- 청구서를 제출한 날. -/
  filed : Option Date := none
  /-- 보정기간의 날 수(결정기간에 넣지 않는다). 보정요구가 없었다고 적혀 있으면 `some 0`. -/
  correction : Option Nat := none
  /-- 결정일. -/
  decided : Option Date := none
  /-- 청구인 본인(또는 그 대리인)이 결정의 통지(결정서)를 받은 날. `none`은 통지를 받지 못했다는 뜻으로만 쓴다. -/
  notice : Option Date := none
  /-- 본인이 아닌 사람(경비원, 관리인 등)이 결정서를 수령한 날. -/
  handed : Option Date := none
  /-- 그 결정이 재조사결정(재조사하여 그 결과에 따라 경정하라는 결정)이다. -/
  reinvest : Bool := false
  /-- 재조사결정에 따른 후속 처분(재조사 결과)의 통지를 받은 날. -/
  followup : Option Date := none
  /-- 그 결정이 각하결정일 때 결정이 든 이유. `none`은 모름(또는 각하가 아님). -/
  dismissed : Option DismissReason := none
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다.
"다투는 처분"은 그 쟁점에서 취소를 구하는 처분 하나다. -/
structure World where
  -- 처분
  -- 다투는 처분의 세목이 국세인지 지방세인지.
  tax : Tax
  -- 처분일(처분이 있은 날).
  dispDate : Option Date
  -- 처분의 상대방 본인이 처분의 통지(납세고지서)를 받은 날.
  dispNotice : Option Date
  -- 본인이 아닌 사람(경비원, 관리인 등)이 납세고지서를 수령한 날.
  dispHanded : Option Date
  -- 원고가 처분이 있음을 안 날. 통지 없이 안 경우에 쓴다. 법원이 "늦어도 그날에는 알았다"고만 인정했으면
  -- 그날로 단정하지 않고 상한으로 적는다: `∃ d, w.dispKnown = some d ∧ toDays d ≤ toDays 19981031`.
  dispKnown : Option Date
  -- 불복청구(이의신청·심사청구·심판청구). 필드 하나씩 말한다: `(w.claim .review).filed = some 19970730`.
  claim : Stage → Claim
  -- 재조사결정의 후속 처분에 대하여 다시 심사청구·심판청구를 하여 받은 결정의 통지를 받은 날.
  -- `none`은 다시 청구하지 않았다는 뜻으로만 쓴다.
  reclaimNotice : Option Date
  -- 기한연장 사유(국세기본법 제6조)가 소멸한 날.
  extEnd : Option Date
  -- 소송
  -- 소를 제기한 날(소장을 낸 날).
  suitFiled : Option Date
  -- 청구취지를 변경하여 다투는 처분을 소송의 대상으로 삼은 날. `none`은 그런 변경이 없다는 뜻이다
  -- (판결문 전체에 청구취지 변경이 나오지 않을 때).
  suitAmended : Option Date
  -- 판결문이 공휴일이라고 적은 날(일요일·토요일·양력 고정 공휴일은 계산하므로 적지 않는다).
  -- `none`은 판결문 전체에 그런 날이 나오지 않는다는 뜻이다. 규칙은 `none`을 빈 목록으로 읽는다.
  holidays : Option (List Date)
  -- 전심 생략(정당한 사유)의 바탕 사실
  -- 다투는 처분이 아닌 다른 처분(선행 처분, 당초 처분, 다른 과세기간의 처분, 같은 처분의 다른 납세의무자에 대한
  -- 부분)에 대하여 심사청구나 심판청구가 있었고 본안 결정(기각·인용·재조사. 각하 제외)이 있었다.
  -- 그 처분이 다투는 처분과 '관련'되는지는 이 필드가 말하지 않는다(`opportunity`·`commonGround`가 받는다).
  priorMerits : Bool
  -- 다투는 처분이, 전심을 거친 당초 처분을 증액경정한 처분이거나 소송 계속 중 그 처분을 변경한 처분이다.
  supersedes : Bool
  -- 다투는 처분이 토지초과이득세의 정기과세처분(정기과세기간에 대한 부과처분)이다. 기본값은 모름(`false`).
  regularLandGain : Bool := false
  -- `priorMerits`가 말하는 다른 처분이 같은 토지의 토지초과이득세 예정과세처분이고, 다투는 처분이 그 예정과세처분의
  -- 취소소송이 계속되는 중에 있었다. 기본값은 모름(`false`).
  duringInterimSuit : Bool := false
  -- 전심을 거친 앞 처분(또는 통지)과 다투는 처분이 어떤 처분들인가. `none`은 모름.
  priorPair : Option PriorPair := none
  -- 소득금액변동통지에 대한 청구를 심리한 기관이 그 뒤의 납세고지처분의 당부까지 심리·판단했는가. `none`은 모름.
  reviewedNext : Option Bool := none
  -- 원고가 앞 처분의 전심에서 주장한 위법사유를 다투는 처분에 대하여도 그대로 주장한다. 기본값은 모름(`false`).
  pleaCarried : Bool := false
  -- 서류(등기우편물 등)를 수령한 경비원 등이 관례적으로 서류를 수령해 본인에게 전달해 왔다. 기본값은 모름.
  customaryReceipt : Bool := false
  -- 본인과 주민들이 그런 수령·전달 방법에 아무런 이의를 제기하지 않았다. 기본값은 모름.
  noObjection : Bool := false
  -- 다투는 처분이 조세범처벌절차법에 따른 처분이다(세금 부과가 아니다). 기본값은 모름.
  byOffenceAct : Bool := false
  -- 평가적 원시 술어
  -- [평가][법리] 서류를 수령한 그 사람이 수령권한을 명시적·묵시적으로 위임받았다(2000두1164, 99두9346, 99두8039).
  agentAuthorized : Prop
  -- [평가] 국세기본법 제6조의 사유(천재지변, 납세자·동거가족의 위중한 질병 등)로 청구기간 안에 청구할 수 없었다.
  extensionCause : Prop
  -- [평가][법리] 관련 처분과 다투는 처분의 위법사유가 공통된다(99두1557, 2005두10170, 2011두25005).
  commonGround : Prop
  -- [평가][법리] 관련 처분의 전심절차에서 전심기관(국세청장·국세심판원)이 다투는 처분의 기본적 사실관계와
  -- 법률문제를 판단할 기회를 가졌다(99두8039, 2005두10170, 2009두13436).
  opportunity : Prop
  -- [평가][법리] 납세의무자에게 다시 전심절차를 거치게 하는 것이 가혹하다(같은 판결들).
  harsh : Prop
  -- [평가] 원고가 책임질 수 없는 사유로 불변기간인 제소기간을 지킬 수 없었다(소송행위의 추완).
  blamelessDelay : Prop := False

/-- 판결문이 적은 공휴일 목록(`none`은 빈 목록). -/
def World.hol (w : World) : List Date := w.holidays.getD []

/-! ## 통지를 받은 날 -/

/-- 서류를 수령한 사람이 본인에게서 수령권한을 위임받았다.
[법리 customary_receipt] 아파트 경비원이 등기우편물 등을 관례적으로 수령해 거주자에게 전달해 왔고 주민들이 그 방법에
아무런 이의를 제기하지 않았으면 수령권한을 묵시적으로 위임한 것이다(93누16864, 2000두1164). -/
def Authorized (w : World) : Prop :=
  w.agentAuthorized ∨ (w.customaryReceipt = true ∧ w.noObjection = true)

/-- 서류의 통지를 받은 날이 `d`다. 본인이 받았거나, 본인 아닌 사람이 받았고 그 사람에게 수령권한이 있다.
[법리 delegated_receipt] 수령권한을 명시적·묵시적으로 위임받은 사람이 서류를 수령하면 본인에게 적법하게 송달된 것이다
(98두1161, 2000두1164, 99두9346). 국세기본법 제10조 제4항(보충송달)의 요건은 옮기지 않았다. -/
def Noticed (w : World) (self handed : Option Date) (d : Date) : Prop :=
  self = some d ∨ (handed = some d ∧ Authorized w)

/-- 처분의 통지를 받은 날. -/
def DispNoticed (w : World) (d : Date) : Prop := Noticed w w.dispNotice w.dispHanded d

/-- 단계 `s`의 청구에 대한 결정의 통지를 받은 날. -/
def DecisionNoticed (w : World) (s : Stage) (d : Date) : Prop :=
  Noticed w (w.claim s).notice (w.claim s).handed d

/-! ## 기간의 길이와 말일 -/

/-- 국세 불복청구기간·제소기간의 날 수. 60일이었다가 1999. 1. 1. 이후 제기분부터 90일
(법률 제5579호 제56조 제3항·제61조·제68조, 부칙 제5조 제1항). 시행 당시 종전 60일이 이미 지난 처분은
되살아나지 않는다(같은 부칙 제5조 제2항). -/
def taxDays (base filed : Nat) : Nat :=
  if filed < 19990101 then 60
  else if addDays base 60 < 19990101 then 60
  else 90

/-- 국세기본법상 청구(이의신청·심사청구·심판청구)가 기산일 `base`부터 법정 기간 안에 제기되었다.
제61조 제1항·제2항, 제66조 제6항(이의신청 준용), 제68조. 말일 특례는 국세기본법 제5조 제1항
(토요일·근로자의 날은 법률 제7930호, 2006. 4. 28. 시행). -/
def ClaimWithin (w : World) (base filed : Date) : Prop :=
  onTime 20060428 true w.hol base (taxDays base filed) filed = true

/-- 국세 행정소송이 기산일 `base`부터 제56조 제3항의 기간 안에 제기되었다.
말일은 민법 제161조(토요일은 법률 제8720호, 2008. 3. 21. 시행). -/
def SuitWithin (w : World) (base filed : Date) : Prop :=
  onTime 20080321 false w.hol base (taxDays base filed) filed = true

/-- 행정소송법 제20조 제1항의 90일 안에 제기되었다(법률 제4770호, 1998. 3. 1. 시행 뒤의 제소분). -/
def HsaWithin (w : World) (base filed : Date) : Prop :=
  onTime 20080321 false w.hol base 90 filed = true

/-- 사유가 소멸한 날 `e`부터 14일 안에 청구했다(국세기본법 제61조 제4항). -/
def ExtWithin (w : World) (e filed : Date) : Prop :=
  onTime 20060428 true w.hol e 14 filed = true

/-! ## 결정기간과 기각 간주 (단계마다 1992. 7. 22.·1993. 12. 22.·1993. 12. 30.까지의 다음 행위)

구 국세기본법은 결정기간 안에 결정의 통지가 없으면 청구가 기각된 것으로 보았고, 다음 단계의 청구기간·제소기간은
그 결정기간이 지난 날부터 진행했다(판결문이 옮긴 구 제65조·제66조·제81조·제56조. 87누754, 88누4379, 86누805,
85누848, 90누6712). 이 기산 규정(괄호 안의 "결정의 통지를 받지 못한 경우에는 … 결정기간이 경과한 날")은 위헌으로
선언되었다: 제56조 제2항은 90헌바2 등(1992. 7. 23.), 제68조 제1항은 92헌가12(1993. 12. 23.), 제61조 제1항 단서는
96헌가15(1996. 11. 28. 법률 제4672호 전의 것). 법률 제4672호(1993. 12. 31. 시행) 뒤에는 결정기간이 지나면 통지 전이라도
다음 단계로 나아갈 수 있을 뿐이고 기간은 통지를 받은 날부터 센다(조문은 legalize-kr의 법률 제3754호·제4672호·제4810호로 확인).
위헌결정 때 법원에 계속 중이던 사건에는 그 전의 행위에도 이 기산 규정을 쓰지 않는다(지방세의 같은 규정에 관한 92누4093).
이 규칙은 그 전에 확정된 사건에만 맞고, 그 구별은 `World`에 없다. -/

/-- 기각 간주일부터 기간을 세던 규정이 효력을 잃은 날. 다음 행위가 이날 전에 있었어야 기각 간주일부터 센다.
이의신청 뒤(제61조 제1항 단서)는 법률 제4672호 시행일, 심사청구 뒤(제68조 제1항)와 심판청구 뒤(제56조 제2항)는 위헌결정일. -/
def deemedUntil : Stage → Nat
  | .objection => 19931231
  | .review => 19931223
  | .tribunal => 19920723

/-- 구법의 결정기간(날 수): 이의신청 30일(87누754), 심사청구 60일(88누4379), 심판청구 90일(86누805). -/
def decisionDays : Stage → Nat
  | .objection => 30
  | .review => 60
  | .tribunal => 90

/-- 단계 `p`의 청구일 `f0`, 보정기간 `k`일일 때 결정기간의 말일(공휴일이면 다음 날. 86누805). -/
def deemedEnd (w : World) (p : Stage) (f0 : Date) (k : Nat) : Date :=
  ofDays (rollEnd (isOff 20060428 true w.hol) (toDays f0 + decisionDays p + k))

/-- 단계 `p`의 청구가 결정기간 경과로 기각 간주되었고 그 결정기간의 말일이 `b`다.
다음 행위(다음 단계 청구나 제소)가 `next`에 있었다. 결정기간 말일까지 통지를 받지 못했어야 한다.
기각 간주 뒤에 결정서가 송달되어도 기산일은 달라지지 않는다. 이의신청 뒤는 [법리 deemed_objection](87누754, 82누7),
심사청구 뒤는 [법리 deemed_review](88누4379, 81누358), 심판청구 뒤는 [법리 deemed_tribunal](90누6712, 85누999).
[법리 appended_notice] 그 결정서에 "결정서를 받은 날부터 60일 안에 청구할 수 있다"고 부기되어 있었어도 같다
(88누4379, 82누7, 81누220). 그래서 부기는 예외로 두지 않았다. -/
def DeemedAt (w : World) (p : Stage) (next b : Date) : Prop :=
  next < deemedUntil p ∧
  ∃ f0 k, (w.claim p).filed = some f0 ∧ (w.claim p).correction = some k ∧ b = deemedEnd w p f0 k ∧
    ((w.claim p).notice = none ∨ ∃ n, (w.claim p).notice = some n ∧ b < n)

/-- 단계 `p`의 결정 통지일 `d`가 기각 간주에 밀리지 않는다: 다음 행위가 기각 간주 기산이 없어진 뒤이거나,
통지가 결정기간(보정기간 포함) 안에 왔다. -/
def DeemedOff (w : World) (p : Stage) (next d : Date) : Prop :=
  deemedUntil p ≤ next ∨
  ∃ f0 k, (w.claim p).filed = some f0 ∧ (w.claim p).correction = some k ∧
    toDays d ≤ toDays f0 + decisionDays p + k

/-! ## 불복청구기간: 국세기본법 제61조·제66조 제6항·제68조 -/

/-- 단계 `s`의 바로 앞 단계(실제로 거친 것). 이의신청은 처분이 앞이다. -/
def prev (w : World) : Stage → Option Stage
  | .objection => none
  | .review => if (w.claim .objection).made then some .objection else none
  | .tribunal =>
    if (w.claim .review).made then some .review
    else if (w.claim .objection).made then some .objection else none

/-- `p`가 `s`보다 앞 단계다. -/
def Before : Stage → Stage → Prop
  | .objection, .review | .objection, .tribunal | .review, .tribunal => True
  | _, _ => False

/-- 단계 `s`의 청구(청구일 `f`)의 기산일이 `b`이거나 그보다 늦다(기간을 지켰다는 쪽에 쓴다).
가장 이른 후보로 세어도 기간 안이면 기간을 지킨 것이다. -/
inductive ClaimStartL (w : World) (s : Stage) (f : Date) : Date → Prop
  /-- 제61조 제1항·제68조 제1항: 처분의 통지를 받은 날. 앞 단계를 거쳤다면 기산일은 이보다 늦다. -/
  | disp (b : Date) : DispNoticed w b → ClaimStartL w s f b
  /-- 제61조 제2항·제68조 제2항: 앞 단계 결정의 통지를 받은 날. -/
  | decision (p : Stage) (b : Date) : Before p s → (w.claim p).made = true → DecisionNoticed w p b →
      DeemedOff w p f b → ClaimStartL w s f b
  /-- [법리 reinvestigation] 앞 단계 결정이 재조사결정이면 후속 처분의 통지를 받은 날부터 센다(2007두12514 전원합의체). -/
  | followup (p : Stage) (b : Date) : Before p s → (w.claim p).reinvest = true →
      (w.claim p).followup = some b → ClaimStartL w s f b
  /-- 구법: 앞 단계가 기각 간주되었으면 그 결정기간이 지난 날부터 센다. -/
  | deemed (p : Stage) (b : Date) : prev w s = some p → DeemedAt w p f b → ClaimStartL w s f b

/-- 단계 `s`의 청구(청구일 `f`)의 기산일이 `b`이거나 그보다 이르다(기간을 넘겼다는 쪽에 쓴다).
바로 앞 단계(`prev`)를 기준으로 한다. -/
inductive ClaimStartU (w : World) (s : Stage) (f : Date) : Date → Prop
  /-- 제61조 제1항·제68조 제1항. [법리 notice_basis] 과세처분의 상대방은 처분이 있음을 안 날이 아니라 처분의 통지를
  받은 날부터 센다(2000두1164, 98두16828). -/
  | disp (b : Date) : prev w s = none → DispNoticed w b → ClaimStartU w s f b
  /-- 제61조 제2항·제68조 제2항. 기각 간주가 있었다면 기산일은 이보다 이르다. -/
  | decision (p : Stage) (b : Date) : prev w s = some p → (w.claim p).reinvest = false →
      DecisionNoticed w p b → ClaimStartU w s f b
  /-- [법리 reinvestigation] 재조사결정의 후속 처분 통지일(2007두12514 전원합의체). -/
  | followup (p : Stage) (b : Date) : prev w s = some p → (w.claim p).reinvest = true →
      (w.claim p).followup = some b → ClaimStartU w s f b
  /-- 구법: 기각 간주. -/
  | deemed (p : Stage) (b : Date) : prev w s = some p → DeemedAt w p f b → ClaimStartU w s f b

/-- 단계 `s`의 청구가 청구기간을 지켰다. -/
inductive ClaimTimely (w : World) (s : Stage) : Prop
  /-- 본문: 기산일부터 법정 기간 안. -/
  | within (b f : Date) : (w.claim s).filed = some f → ClaimStartL w s f b → ClaimWithin w b f →
      ClaimTimely w s
  /-- 제61조 제4항(법률 제3746호, 1985. 1. 1. 시행. 제66조 제6항으로 이의신청에, 제80조의2(구 제81조)로
  심판청구에 준용): 제6조의 사유로 기간 안에 청구할 수 없었으면 사유가 소멸한 날부터 14일 안. -/
  | extended (e f : Date) : w.extensionCause → w.extEnd = some e →
      (w.claim s).filed = some f → ExtWithin w e f → ClaimTimely w s

/-- 단계 `s`의 청구가 청구기간(본문)을 넘겼다. 기한연장 사유(제61조 제4항)는 예외이고 여기서 부정하지 않는다. -/
def ClaimLate (w : World) (s : Stage) : Prop :=
  ∃ b f, (w.claim s).filed = some f ∧ ClaimStartU w s f b ∧ ¬ ClaimWithin w b f

/-! ## 전심절차: 국세기본법 제55조·제56조 제2항, 행정소송법 제18조 제1항, 지방세기본법 제98조 제3항 -/

/-- 필요적 전치가 적용된다.
* 국세: 국세기본법 제56조 제2항(행정소송법 제18조 제1항 본문·제2항·제3항 배제).
* 지방세: 지방세기본법 제98조 제3항(법률 제16854호, 부칙 제11조: 2021. 1. 1. 이후 제소분).
* 조세범처벌절차법에 따른 처분: 그 법은 국세기본법 제2조 제2호의 "세법"이므로 제55조 제1항의 "세법에 의한 처분"이다. -/
def Mandatory (w : World) : Prop :=
  w.tax = .national ∨ (w.tax = .localTax ∧ ∃ f, w.suitFiled = some f ∧ 20210101 ≤ f) ∨ w.byOffenceAct = true

/-- 임의적 전치다(행정소송법 제18조 제1항 본문). 지방세의 1998. 3. 1.부터 2020. 12. 31.까지 제소분.
[법리 local_optional] 구 지방세법 제78조 제2항(1997. 10. 1.~2001. 12. 31.)은 위헌결정(헌법재판소 2000헌바30)으로 효력을
잃어 이의신청·심사청구를 거치지 않고도 제소할 수 있다(2000두2662, 2001두3525).
1998. 3. 1. 전 제소분(구 행정소송법의 일반 전치주의)은 옮기지 않았다. -/
def Optional (w : World) : Prop :=
  w.tax = .localTax ∧ ∃ f, w.suitFiled = some f ∧ 19980301 ≤ f ∧ f < 20210101

/-- 심사청구와 심판청구를 차례로 모두 거쳐야 하는 사건이다(법률 제5993호 전의 제55조·제56조 제2항·제68조).
소를 2000. 1. 1. 전에 제기했거나 심판청구를 그 전에 제기한 사건만 든다.
부칙 제2조는 2000. 1. 1. 이후 최초로 제기하는 이의신청·심사청구·심판청구분부터 새 법을 적용하지만,
부칙 제3조 제2항은 그 전에 제기한 심사청구가 진행 중이거나 그 결정통지를 받고 심판청구를 하지 않은 경우
"이 법의 규정에 의하여 행정소송을 제기할 수 있다"고 하므로, 2000. 1. 1. 전의 이의신청·심사청구가 있었다는
것만으로는 두 단계를 모두 거쳐야 하는 사건이라고 할 수 없다(부칙 제3조 제1항의 경우는 옮기지 않았다). -/
def TwoTier (w : World) : Prop :=
  (∃ d, (w.claim .tribunal).filed = some d ∧ d < 20000101) ∨ (∃ d, w.suitFiled = some d ∧ d < 20000101)

/-- 심사청구와 심판청구 가운데 하나만 거치면 되는 사건이다(법률 제5993호 제55조·제56조 제2항).
처분일이 2000. 1. 1. 이후이면 최초 청구도 그 뒤다. 이의신청일이 그 뒤이거나, 이의신청 없이 한 심사청구·
심판청구가 그 뒤인 때도 같다. -/
def OneTier (w : World) : Prop :=
  (∃ d, w.dispDate = some d ∧ 20000101 ≤ d) ∨
  (∃ d, (w.claim .objection).filed = some d ∧ 20000101 ≤ d) ∨
  ((w.claim .objection).made = false ∧
    ((∃ d, (w.claim .review).filed = some d ∧ 20000101 ≤ d ∧ (w.claim .tribunal).made = false) ∨
     (∃ d, (w.claim .tribunal).filed = some d ∧ 20000101 ≤ d ∧ (w.claim .review).made = false)))

/-- 필요한 청구를 하지 않았다.
* 국세(제56조 제2항)와 조세범처벌절차법에 따른 처분: 심사청구도 심판청구도 하지 않았으면 어느 시기든 흠이고, 두 단계를
  모두 거쳐야 하는 사건이면 하나만 빠져도 흠이다. [법리 two_stage] 2000. 1. 1. 전의 국세 소송은 원칙적으로 심사청구와
  심판청구를 모두 거쳐야 한다(88누7996, 85누304). 정당한 사유(`Excused`)는 예외이고 여기서 부정하지 않는다.
* 지방세(지방세기본법 제98조 제3항. `Mandatory`인 2021. 1. 1. 이후 제소분에만 쓰인다): 심판청구를 하지 않았다. -/
def MissingStage (w : World) : Prop :=
  (w.tax = .national ∧
    (((w.claim .review).made = false ∧ (w.claim .tribunal).made = false) ∨
     (TwoTier w ∧ ((w.claim .review).made = false ∨ (w.claim .tribunal).made = false)))) ∨
  (w.tax = .localTax ∧ (w.claim .tribunal).made = false) ∨
  (w.byOffenceAct = true ∧
    (((w.claim .review).made = false ∧ (w.claim .tribunal).made = false) ∨
     (TwoTier w ∧ ((w.claim .review).made = false ∨ (w.claim .tribunal).made = false))))

/-- 단계 `s`의 청구에 대한 결정이 있었다(결정일이 있거나 결정 통지를 받았다). -/
def Decided (w : World) (s : Stage) : Prop :=
  (∃ d, (w.claim s).decided = some d) ∨ (∃ d, DecisionNoticed w s d)

/-- 단계 `s`까지의 청구가 모두 청구기간을 지켰다.
[법리 late_claim] 청구기간을 넘긴 이의신청과 그 후속 절차인 심사청구·심판청구는 모두 부적법하다(2000두1164). -/
def Proper (w : World) (s : Stage) : Prop :=
  (w.claim s).made = true ∧ ClaimTimely w s ∧
  ∀ p, Before p s → (w.claim p).made = true → ClaimTimely w p

/-- 다투는 국세 처분에 대하여 필요한 전심절차를 적법하게 거쳤다(본문 요건, 국세기본법 제56조 제2항).
청구기간(`Proper`)이 국세기본법의 것이므로 국세에만 쓴다. 2021. 1. 1. 이후 지방세 소송에서 심판청구를 거친
경우(지방세기본법 제98조 제3항, 청구기간은 같은 법 제91조)는 옮기지 않았다. -/
def Exhausted (w : World) : Prop :=
  w.tax = .national ∧
  ((Proper w .tribunal ∧ Decided w .tribunal ∧ (OneTier w ∨ (w.claim .review).made = true)) ∨
   (Proper w .review ∧ Decided w .review ∧ OneTier w))

/-- 앞 처분의 전심이 다투는 처분의 전심을 대신할 수 없는 짝이다(두 처분이 각기 독립한 별개의 처분이다).
* [법리 corporate_wage_pair] 같은 법인소득에 근거했더라도 법인세(방위세) 처분과 갑종근로소득세(방위세) 처분은 독립한 별개의
  처분이고 중복하여 전심절차를 거칠 필요가 없는 경우에 들지 않는다(99두8930, 85누139, 89누8026).
* [법리 corporate_owner_pair] 법인에 대한 법인세·인정상여처분과 그 귀속자 본인의 종합소득세 처분도 같다(2005두4106).
* [법리 income_notice_pair] 소득금액변동통지에 대한 청구는, 심리한 기관이 뒤의 납세고지처분의 당부까지 심리·판단했다는 등의
  사정이 없으면 그 납세고지처분의 전심이 되지 않는다(85누168, 88누6337). 변동통지가 처분이 아니라는 전제는 2002두1878
  전원합의체(2006. 4. 20.)가 바꾸었으므로 다투는 처분이 그 전에 있은 때에만 쓴다. -/
def IndependentPair (w : World) : Prop :=
  w.priorPair = some .corporateAndWage ∨ w.priorPair = some .corporateAndOwner ∨
  (w.priorPair = some .incomeNotice ∧ w.reviewedNext = some false ∧ ∃ d, w.dispDate = some d ∧ d < 20060420)

/-- 앞 처분의 전심에서 주장한 위법사유와 다투는 처분에 대하여 주장하는 위법사유가 공통된다.
[법리 superseding·interim_regular] 판결들은 "주장하는 위법사유가 공통된" 경우라고 하므로(96누17998 s7), 전심에서 한 주장을
그대로 유지하면 공통된다(96누17998 s8). "공통된다"고만 한 판결(2005두10170 s16)은 `commonGround`(평가)로 받는다. -/
def CommonPlea (w : World) : Prop := w.commonGround ∨ w.pleaCarried = true

/-- 전심절차를 다시 거치지 않아도 되는 정당한 사유가 있다.
[법리 excuse] 조세소송에는 행정소송법 제18조 제2항·제3항이 적용되지 않지만, 전심기관에 기본적 사실관계와 법률문제를
판단할 기회를 주었고 다시 전심절차를 거치게 하는 것이 가혹한 등 정당한 사유가 있으면 전심절차 없이 제소할 수 있다
(99두1557, 99두8039, 2005두10170, 2009두13436). 판결들이 드는 유형(단계적·발전적 과정의 관련 처분,
소송 중 처분 변경, 같은 처분으로 여럿이 같은 의무를 지는 경우)은 예시이고, 요건은 판단 기회와 가혹함이다.
정당한 사유가 없으면 전심절차 없이 한 제소는 부적법하다(2012두20618 s10, 91누247). 독립한 별개의 짝(`IndependentPair`)은
두 길에서 모두 뺀다. -/
inductive Excused (w : World) : Prop
  /-- 일반: 관련 처분에 대한 전심 본안 결정이 있었고, 전심기관에 판단 기회가 주어졌으며, 다시 거치게 하는 것이 가혹하다. -/
  | general : w.priorMerits = true → w.opportunity → w.harsh → ¬ IndependentPair w → Excused w
  /-- [법리 superseding] 증액경정처분(또는 소송 계속 중 변경된 처분)은 당초 처분에 대하여 적법한 전심절차를 거쳤고
  위법사유가 공통되면 다시 전심절차를 거치지 않아도 된다(99두1557, 98두18510, 2011두25005). [법리 secondary_separate]
  제2차 납세의무자에 대한 처분은 주된 납세의무자에 대한 처분과 독립된 처분이라 그 증액경정·변경이 아니다
  (2006두11750, 2012두20618). -/
  | superseding : w.supersedes = true → w.priorMerits = true → CommonPlea w → ¬ IndependentPair w →
      w.priorPair ≠ some .principalAndSecondary → Excused w

/-- 예정과세처분에 전심절차를 거쳤으므로 정기과세처분에 다시 거치지 않아도 된다(토지초과이득세).
[법리 interim_regular] 예정과세처분과 정기과세처분은 각기 독립한 처분이어서 전심 경유도 처분별로 보는 것이 원칙이지만, 예정과세처분에
대한 소송 중에 정기과세처분이 있고 주장하는 위법사유가 공통되며 예정과세처분에 적법한 전심절차를 거쳤으면, 정기과세처분에
다시 전심절차를 거치지 않고 제소할 수 있다(96누17998 s7). `Excused`(증액경정·소송 중 변경)와 달리 두 처분이 독립한
처분인 경우라 따로 둔다. 토지초과이득세법은 1998. 12. 28. 폐지되었다. -/
def InterimExcused (w : World) : Prop :=
  w.tax = .national ∧ w.regularLandGain = true ∧ w.duringInterimSuit = true ∧ w.priorMerits = true ∧ CommonPlea w

/-- 단계 `s`의 각하결정을 기각결정이 있었던 것으로 보아, 그 단계를 거친 것으로 다음 구제수단에 나아갈 수 있다.
[법리 evidence_dismissal] 국세기본법 제63조 제1항의 보정요구는 형식적 요건의 흠에 한하고 실질적 요건을 심리하기 위한 증빙자료 요구는
포함하지 않는다. 그런 증빙 보정요구에 응하지 않았다는 이유로 심사청구를 각하했으면 그 결정은 기각결정이 있었던 것으로
본다(88누3758 s9·s11·s12·s14). 증빙 미비를 보정사유로 정한 구 지방세법 제58조 제4항(83누620)과 달라 국세에만 쓴다.
청구기간을 지켰는지는 말하지 않는다(`ClaimTimely`가 따로 정한다). -/
def TreatedAsRejected (w : World) (s : Stage) : Prop :=
  w.tax = .national ∧ (w.claim s).made = true ∧ (w.claim s).dismissed = some .evidenceUnsubmitted

/-- 전심 요건을 갖추었다: 임의적 전치이거나, 전심절차를 적법하게 거쳤거나, 거치지 않아도 되는 정당한 사유가 있다. -/
def ExhaustOk (w : World) : Prop := Optional w ∨ Exhausted w ∨ Excused w

/-- 전심 요건(본문)에 흠이 있다. 필요적 전치인데 필요한 청구를 하지 않았거나, 국세에서 거친 청구가 청구기간을 넘겼다.
[법리 late_claim] 청구기간을 넘긴 청구는 부적법하고, 재결청이 이를 간과하여 본안 결정을 했더라도 적법한 전심절차를
거친 것이 아니다(2000두1164, 99두9346, 87누754, 88누4379, 81누358).
정당한 사유(`Excused`)는 예외이고 여기서 부정하지 않는다. -/
def NotExhausted (w : World) : Prop :=
  (Mandatory w ∧ MissingStage w) ∨ (w.tax = .national ∧ ∃ s, (w.claim s).made = true ∧ ClaimLate w s)

/-! ## 제소기간: 국세기본법 제56조 제3항·제4항, 행정소송법 제20조, 지방세기본법 제98조 제4항 -/

/-- 제소 전 마지막 전심 단계(실제로 거친 것 가운데 심판청구, 없으면 심사청구). -/
def Final (w : World) (s : Stage) : Prop :=
  (s = .tribunal ∧ (w.claim .tribunal).made = true) ∨
  (s = .review ∧ (w.claim .review).made = true ∧ (w.claim .tribunal).made = false)

/-- 제소기간을 지켰는지 따질 때의 제소일이 `f`이거나 그보다 이르다(지켰다는 쪽). -/
inductive SuitDateL (w : World) : Date → Prop
  /-- 청구취지 변경이 없으면 소 제기일. -/
  | filed (f : Date) : w.suitAmended = none → w.suitFiled = some f → SuitDateL w f
  /-- 청구취지를 변경하여 다투는 처분을 대상으로 삼았으면 그 변경일[법리 amended_claim](82누315, 2004두7023, 98두18510의 전제). -/
  | amended (a : Date) : w.suitAmended = some a → SuitDateL w a
  /-- [법리 corrected_claim] 위법사유가 공통된 증액경정처분으로 청구취지를 바로잡은 것이면 당초의 소 제기 시를 기준으로 한다
  (2011두25005). -/
  | corrected (f : Date) : w.supersedes = true → w.commonGround → w.suitFiled = some f → SuitDateL w f

/-- 제소일이 `f`이거나 그보다 늦다(넘겼다는 쪽). 소 제기일에 이미 기간이 지났으면 변경일에도 지났다.
[법리 amended_claim] 청구취지를 변경하거나 넓혀 다른 처분·부분을 대상으로 삼았으면 원칙적으로 그 변경 시가 기준이다.
청구취지 정정의 법리(`SuitDateL.corrected`)는 예외이고 여기서 부정하지 않는다. -/
inductive SuitDateU (w : World) : Date → Prop
  | filed (f : Date) : w.suitFiled = some f → SuitDateU w f
  | amended (a : Date) : w.suitAmended = some a → SuitDateU w a

/-- 국세 제소기간(제소일 `f`)의 기산일이 `b`이거나 그보다 늦다(지켰다는 쪽). -/
inductive SuitStartL (w : World) (f : Date) : Date → Prop
  /-- 제56조 제3항(1994년 개정 전 제2항) 본문: 심사청구 또는 심판청구에 대한 결정의 통지를 받은 날.
  [법리 raised_own_period] 증액경정처분에 대하여 따로 전심을 거쳤으면 그 처분에 대한 결정의 통지를 받은 날이다(98두18510, 2011두25005).
  [법리 raised_followup] 재조사결정의 후속 처분이 당초 처분을 증액한 것이면 그 후속 처분도 같다(2022두65160). -/
  | decision (s : Stage) (b : Date) : s ≠ .objection → (w.claim s).made = true →
      DecisionNoticed w s b → DeemedOff w s f b → SuitStartL w f b
  /-- [법리 reinvestigation] 재조사결정이면 후속 처분의 통지를 받은 날(2007두12514 전원합의체, 2011두14227).
  2017. 1. 1. 이후 제소분은 제56조 제4항 제1호(법률 제14382호, 부칙 제4조). -/
  | followup (s : Stage) (b : Date) : s ≠ .objection → (w.claim s).reinvest = true →
      (w.claim s).followup = some b → SuitStartL w f b
  /-- 제56조 제4항 제2호(2017. 1. 1. 이후 제소분): 후속 처분에 대하여 다시 심사청구·심판청구를 거쳤으면
  그 결정의 통지를 받은 날. -/
  | reclaim (s : Stage) (b : Date) : s ≠ .objection → (w.claim s).reinvest = true →
      20170101 ≤ f → w.reclaimNotice = some b → SuitStartL w f b
  /-- 구법: 마지막 단계가 기각 간주되었으면 그 결정기간이 지난 날부터 센다(86누805, 85누848, 90누6712). -/
  | deemed (s : Stage) (b : Date) : Final w s → DeemedAt w s f b → SuitStartL w f b

/-- 국세 제소기간(제소일 `f`)의 기산일이 `b`이거나 그보다 이르다(넘겼다는 쪽). 마지막 전심 단계를 기준으로 한다. -/
inductive SuitStartU (w : World) (f : Date) : Date → Prop
  /-- 제56조 제3항(1994년 개정 전 제2항) 본문. 기각 간주가 있었다면 기산일은 이보다 이르다.
  [법리 raised_own_period] 증액경정처분에 대하여 따로 전심을 거쳤으면 당초 처분이 아니라 그 처분에 대한 결정의 통지를 받은
  날이다(98두18510, 2011두25005). -/
  | decision (s : Stage) (b : Date) : Final w s → (w.claim s).reinvest = false →
      DecisionNoticed w s b → SuitStartU w f b
  /-- [법리 reinvestigation] 재조사결정의 후속 처분 통지일(2007두12514 전원합의체). [법리 no_second_claim] 2017. 1. 1. 전 제소분에서는 후속 처분에 대하여
  임의로 다시 한 심판청구가 제소기간의 진행을 막지 못한다(2011두14227). 그 뒤 제소분은 다시 청구하지 않은 때
  (제56조 제4항 제1호). -/
  | followup (s : Stage) (b : Date) : Final w s → (w.claim s).reinvest = true →
      (w.claim s).followup = some b → (f < 20170101 ∨ w.reclaimNotice = none) → SuitStartU w f b
  /-- 제56조 제4항 제2호(2017. 1. 1. 이후 제소분). -/
  | reclaim (s : Stage) (b : Date) : Final w s → (w.claim s).reinvest = true → 20170101 ≤ f →
      w.reclaimNotice = some b → SuitStartU w f b
  /-- 구법: 기각 간주. -/
  | deemed (s : Stage) (b : Date) : Final w s → DeemedAt w s f b → SuitStartU w f b

/-- 처분이 있음을 안 날(행정소송법 제20조 제1항 본문). [법리 service_known] 안 날은 처분이 있었다는 사실을 현실적으로 안 날이고,
처분서를 본인이 송달받은 때에는 반증이 없는 한 그날 안 것으로 추정한다(99두9742, 2002두3850. 2023두39939도 처분서 송달일부터
셌다). 본인이 아닌 사람이 받은 날은 넣지 않는다(2002두3850). -/
def Known (w : World) (d : Date) : Prop := w.dispKnown = some d ∨ w.dispNotice = some d

/-- 임의적 전치인 지방세 소송의 제소기간을 지켰다(행정소송법 제20조).
[법리 objection_only] 이의신청만 거친 경우 이의신청 결정을 송달받은 날부터 90일 안에 제소할 수 있다(2000두2662). -/
inductive HsaTimely (w : World) (f : Date) : Prop
  /-- 제1항 본문·제2항: 처분이 있음을 안 날부터 90일, 처분이 있은 날부터 1년. -/
  | known (b d0 : Date) : Known w b → HsaWithin w b f → w.dispDate = some d0 → f ≤ d0 + 10000 →
      HsaTimely w f
  /-- 제1항 단서·제2항 괄호: 행정심판청구(지방세 이의신청·심사청구·심판청구)가 있은 때에는 재결서(결정서)를
  송달받은 날부터 90일, 재결이 있은 날부터 1년. 재결일은 청구일보다 이르지 않으므로 청구일부터 1년 안이면
  1년 요건을 채운다.
  [법리 review_without_objection] 이의신청을 거치지 않은 심사청구는 부적법하여 그 결정 통지일부터 세지 못한다(2001두3525). 그래서
  심사청구의 결정 통지일을 쓰려면 이의신청을 했어야 한다. 그 밖에 청구 자체가 청구기간을 지켰는지는
  (지방세 고유의 청구기간을 옮기지 않아) 따지지 않는다. -/
  | decision (s : Stage) (b f0 : Date) : (w.claim s).made = true →
      (s = .review → (w.claim .objection).made = true) → DecisionNoticed w s b →
      HsaWithin w b f → (w.claim s).filed = some f0 → f ≤ f0 + 10000 → HsaTimely w f

/-- 임의적 전치인 지방세 소송이 제소기간(본문)을 넘겼다. 제20조 제2항 단서(정당한 사유)는 예외이고
여기서 부정하지 않는다. -/
inductive HsaLate (w : World) (f : Date) : Prop
  /-- 적법한 행정심판청구 없이 처분이 있음을 안 날부터 90일을 넘겼다.
  [법리 review_without_objection] 이의신청을 거치지 않은 심사청구는 부적법하여 전심절차 없이 제소한 경우와 같다(2001두3525). -/
  | known (b : Date) : (w.claim .objection).made = false → (w.claim .tribunal).made = false →
      Known w b → ¬ HsaWithin w b f → HsaLate w f
  /-- 이의신청만 거쳤고 그 결정을 송달받은 날부터 90일을 넘겼다(2000두2662의 반대 경우). -/
  | objection (b : Date) : (w.claim .objection).made = true → (w.claim .review).made = false →
      (w.claim .tribunal).made = false → (w.claim .objection).reinvest = false →
      DecisionNoticed w .objection b → ¬ HsaWithin w b f → HsaLate w f
  /-- 제2항 본문: 행정심판청구 없이 처분이 있은 날부터 1년을 넘겼다(말일이 공휴일이면 다음 날, 민법 제161조). -/
  | year (d0 : Date) : (w.claim .objection).made = false → (w.claim .tribunal).made = false →
      w.dispDate = some d0 →
      rollEnd (isOff 20080321 false w.hol) (toDays (d0 + 10000)) < toDays f → HsaLate w f

/-- 제소기간을 지켰다. -/
def SuitTimely (w : World) : Prop :=
  (Mandatory w ∧ ∃ b f, SuitDateL w f ∧ SuitStartL w f b ∧ SuitWithin w b f) ∨
  (Optional w ∧ ∃ f, SuitDateL w f ∧ HsaTimely w f)

/-- 제소기간(본문)을 넘겼다. -/
def SuitLate (w : World) : Prop :=
  (Mandatory w ∧ ∃ b f, SuitDateU w f ∧ SuitStartU w f b ∧ ¬ SuitWithin w b f) ∨
  (Optional w ∧ ∃ f, SuitDateU w f ∧ HsaLate w f)

/-! ## 결론 -/

/-- 소가 전심·기간 요건을 갖추어 적법하다. -/
def Lawful (w : World) : Prop := ExhaustOk w ∧ SuitTimely w

/-- 소가 전심·기간 요건(본문)의 흠으로 부적법하다: 전심 요건에 흠이 있거나 제소기간을 넘겼다.
예외(정당한 사유, 기한연장 사유, 청구취지 정정)는 `Excused`, `ClaimTimely.extended`, `SuitDateL.corrected`에
따로 있고, 법원이 예외를 인정한 쟁점은 `ExhaustOk w`·`SuitTimely w` 쪽을 증명한다. -/
def Unlawful (w : World) : Prop := NotExhausted w ∨ SuitLate w

/-! ## 규칙에 관한 일반 정리 -/

/-- 본인이 통지를 받았으면 그날이 통지를 받은 날이다. -/
theorem noticed_self (w : World) {n h : Option Date} {d : Date} (hn : n = some d) : Noticed w n h d :=
  Or.inl hn

/-- 수령권한을 위임받은 사람이 수령했으면 그날이 통지를 받은 날이다. -/
theorem noticed_handed (w : World) {n h : Option Date} {d : Date} (hh : h = some d)
    (ha : w.agentAuthorized) : Noticed w n h d :=
  Or.inr ⟨hh, Or.inl ha⟩

/-- 경비원 등이 관례적으로 서류를 수령해 전달해 왔고 이의가 없었으면, 그가 수령한 날이 통지를 받은 날이다. -/
theorem noticed_custom (w : World) {n h : Option Date} {d : Date} (hh : h = some d)
    (hc : w.customaryReceipt = true) (ho : w.noObjection = true) : Noticed w n h d :=
  Or.inr ⟨hh, Or.inr ⟨hc, ho⟩⟩

/-- 전심 요건의 흠이 있으면 부적법하다. -/
theorem unlawful_of_notExhausted (w : World) (h : NotExhausted w) : Unlawful w := Or.inl h

/-- 제소기간을 넘겼으면 부적법하다. -/
theorem unlawful_of_suitLate (w : World) (h : SuitLate w) : Unlawful w := Or.inr h

/-- 국세에서 심사청구도 심판청구도 하지 않았으면 전심 요건에 흠이 있다. -/
theorem notExhausted_of_none (w : World) (hn : w.tax = .national) (hr : (w.claim .review).made = false)
    (ht : (w.claim .tribunal).made = false) : NotExhausted w :=
  Or.inl ⟨Or.inl hn, Or.inl ⟨hn, Or.inl ⟨hr, ht⟩⟩⟩

/-- 두 단계를 모두 거쳐야 하는 국세 사건에서 심판청구를 하지 않았으면 전심 요건에 흠이 있다. -/
theorem notExhausted_of_noTribunal (w : World) (hn : w.tax = .national) (h2 : TwoTier w)
    (ht : (w.claim .tribunal).made = false) : NotExhausted w :=
  Or.inl ⟨Or.inl hn, Or.inl ⟨hn, Or.inr ⟨h2, Or.inr ht⟩⟩⟩

/-- 국세에서 거친 청구 하나가 청구기간을 넘겼으면 전심 요건에 흠이 있다. -/
theorem notExhausted_of_late (w : World) (s : Stage) (hn : w.tax = .national)
    (hm : (w.claim s).made = true) (hl : ClaimLate w s) : NotExhausted w :=
  Or.inr ⟨hn, s, hm, hl⟩

/-- 정당한 사유가 있으면 전심 요건을 갖춘 것이다. -/
theorem exhaustOk_of_excused (w : World) (h : Excused w) : ExhaustOk w := Or.inr (Or.inr h)

/-- 임의적 전치이면 전심 요건을 갖춘 것이다. -/
theorem exhaustOk_of_optional (w : World) (h : Optional w) : ExhaustOk w := Or.inl h

/-- 국세 소송이 마지막 전심 결정의 통지를 받은 날부터 세어 기간을 넘겼다. -/
theorem suitLate_decision (w : World) (s : Stage) (b f : Date) (hm : Mandatory w) (hs : SuitDateU w f)
    (hfin : Final w s) (hr : (w.claim s).reinvest = false) (hn : DecisionNoticed w s b)
    (hl : ¬ SuitWithin w b f) : SuitLate w :=
  Or.inl ⟨hm, b, f, hs, .decision s b hfin hr hn, hl⟩

/-- 국세 소송이 재조사결정의 후속 처분 통지일부터 세어 기간을 넘겼다. -/
theorem suitLate_followup (w : World) (s : Stage) (b f : Date) (hm : Mandatory w) (hs : SuitDateU w f)
    (hfin : Final w s) (hr : (w.claim s).reinvest = true) (hfu : (w.claim s).followup = some b)
    (h17 : f < 20170101 ∨ w.reclaimNotice = none) (hl : ¬ SuitWithin w b f) : SuitLate w :=
  Or.inl ⟨hm, b, f, hs, .followup s b hfin hr hfu h17, hl⟩

/-- 넘긴 말일은 원래 말일에서 엿새를 넘지 않는다. -/
theorem rollEnd_le (off : Nat → Bool) (e : Nat) : rollEnd off e ≤ e + 6 := by
  unfold rollEnd
  repeat' split
  all_goals omega

/-- 국세 청구기간·제소기간은 90일을 넘지 않는다. -/
theorem taxDays_le (base filed : Nat) : taxDays base filed ≤ 90 := by
  unfold taxDays
  repeat' split
  all_goals omega

/-- 기산일부터 `n + 6`일이 지난 뒤의 제기는 말일 특례(공휴일이 무엇이든)로도 기간 안이 될 수 없다. -/
theorem onTime_false_of_gap (satFrom : Nat) (labor : Bool) (hol : List Nat) (base n filed : Nat)
    (h : toDays base + n + 6 < toDays filed) : ¬ onTime satFrom labor hol base n filed = true := by
  intro ho
  have h1 := rollEnd_le (isOff satFrom labor hol) (toDays base + n)
  simp only [onTime, decide_eq_true_eq] at ho
  omega

/-- 넘긴 말일은 원래 말일보다 이르지 않다. -/
theorem le_rollEnd (off : Nat → Bool) (e : Nat) : e ≤ rollEnd off e := by
  unfold rollEnd
  repeat' split
  all_goals omega

/-- 기산일부터 `n`일째 날까지의 제기는 공휴일이 무엇이든 기간 안이다. -/
theorem onTime_of_le (satFrom : Nat) (labor : Bool) (hol : List Nat) (base n filed : Nat)
    (h : toDays filed ≤ toDays base + n) : onTime satFrom labor hol base n filed = true := by
  have h1 := le_rollEnd (isOff satFrom labor hol) (toDays base + n)
  simp only [onTime, decide_eq_true_eq]
  omega

/-- 국세 청구기간·제소기간은 60일보다 짧지 않다. -/
theorem le_taxDays (base filed : Nat) : 60 ≤ taxDays base filed := by
  unfold taxDays
  repeat' split
  all_goals omega

/-- 기산일부터 60일째 날까지의 청구는 어느 시기든 청구기간 안이다. -/
theorem claimWithin_of_le60 (w : World) (b f : Date) (h : toDays f ≤ toDays b + 60) : ClaimWithin w b f := by
  have := le_taxDays b f
  exact onTime_of_le _ _ _ _ _ _ (by omega)

/-- 기간이 `n`일(`taxDays`로 계산)이고 기산일부터 `n`일째 날까지 청구했으면 청구기간 안이다. -/
theorem claimWithin_of_le (w : World) (b f : Date) (n : Nat) (hn : taxDays b f = n)
    (h : toDays f ≤ toDays b + n) : ClaimWithin w b f :=
  onTime_of_le _ _ _ _ _ _ (by omega)

/-- 기산일부터 60일째 날까지의 제소는 어느 시기든 국세 제소기간 안이다. -/
theorem suitWithin_of_le60 (w : World) (b f : Date) (h : toDays f ≤ toDays b + 60) : SuitWithin w b f := by
  have := le_taxDays b f
  exact onTime_of_le _ _ _ _ _ _ (by omega)

/-- 기간이 `n`일(`taxDays`로 계산)이고 기산일부터 `n`일째 날까지 제소했으면 국세 제소기간 안이다. -/
theorem suitWithin_of_le (w : World) (b f : Date) (n : Nat) (hn : taxDays b f = n)
    (h : toDays f ≤ toDays b + n) : SuitWithin w b f :=
  onTime_of_le _ _ _ _ _ _ (by omega)

/-- 기산일부터 90일째 날까지의 제소는 행정소송법 제20조 제1항의 기간 안이다. -/
theorem hsaWithin_of_le (w : World) (b f : Date) (h : toDays f ≤ toDays b + 90) : HsaWithin w b f :=
  onTime_of_le _ _ _ _ _ _ h

/-- 쉬지 않는 날 `e0`이 원래 말일이거나 그 뒤이면, 넘긴 말일은 `e0`보다 늦지 않다. -/
theorem rollEnd_le_of_open (off : Nat → Bool) (e e0 : Nat) (h : e ≤ e0) (ho : off e0 = false) :
    rollEnd off e ≤ e0 := by
  by_cases h6 : e + 6 ≤ e0
  · have := rollEnd_le off e; omega
  · have hc : e0 = e ∨ e0 = e + 1 ∨ e0 = e + 2 ∨ e0 = e + 3 ∨ e0 = e + 4 ∨ e0 = e + 5 := by omega
    rcases hc with h1 | h1 | h1 | h1 | h1 | h1 <;> subst h1 <;> unfold rollEnd <;>
      repeat' split
    all_goals first | omega | simp_all

/-- 기산일부터 96일이 지난 뒤의 청구는 청구기간을 넘긴 것이다(판결문이 통지일의 상한만 말할 때 쓴다). -/
theorem not_claimWithin_of_gap (w : World) (b f : Date) (h : toDays b + 96 < toDays f) :
    ¬ ClaimWithin w b f := by
  have := taxDays_le b f
  exact onTime_false_of_gap _ _ _ _ _ _ (by omega)

/-- 기산일부터 96일이 지난 뒤의 제소는 국세 제소기간을 넘긴 것이다. -/
theorem not_suitWithin_of_gap (w : World) (b f : Date) (h : toDays b + 96 < toDays f) :
    ¬ SuitWithin w b f := by
  have := taxDays_le b f
  exact onTime_false_of_gap _ _ _ _ _ _ (by omega)

/-- 기산일부터 96일이 지난 뒤의 제소는 행정소송법 제20조 제1항의 기간을 넘긴 것이다. -/
theorem not_hsaWithin_of_gap (w : World) (b f : Date) (h : toDays b + 96 < toDays f) :
    ¬ HsaWithin w b f :=
  onTime_false_of_gap _ _ _ _ _ _ (by omega)

/-- 요건을 모두 갖추면 적법하다. -/
theorem lawful_intro (w : World) (he : ExhaustOk w) (hs : SuitTimely w) : Lawful w := ⟨he, hs⟩

/-! ### 날짜 계산의 점검 -/

example : ofDays (toDays 20000229) = 20000229 := by decide
example : addDays 20261231 1 = 20270101 := by decide
/-- 1970. 1. 1.은 목요일(1). -/
example : weekday 19700101 = 1 := by decide
/-- 초일불산입: 1997. 1. 23. 통지 → 60일째는 1997. 3. 24.(월요일). -/
example : onTime 20060428 true [] 19970123 60 19970324 = true := by decide
example : onTime 20060428 true [] 19970123 60 19970325 = false := by decide
/-- 말일이 일요일이면 다음 날까지: 2005. 3. 14. 통지 → 90일째 2005. 6. 12.(일) → 6. 13.까지. -/
example : onTime 20060428 true [] 20050314 90 20050613 = true := by decide
example : onTime 20060428 true [] 20050314 90 20050614 = false := by decide
/-- 판결문이 적은 공휴일(2010년 추석 연휴)도 넘긴다. -/
example : onTime 20060428 true [20100922, 20100923] 20100624 90 20100924 = true := by decide

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  tax := .national
  dispDate := none
  dispNotice := none
  dispHanded := none
  dispKnown := none
  claim := fun _ => {}
  reclaimNotice := none
  extEnd := none
  suitFiled := none
  suitAmended := none
  holidays := none
  priorMerits := false
  supersedes := false
  agentAuthorized := False
  extensionCause := False
  commonGround := False
  opportunity := False
  harsh := False

end VJK.NTS.Appeal

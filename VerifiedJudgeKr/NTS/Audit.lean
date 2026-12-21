import VerifiedJudgeKr.Basic

/-!
# 세무조사 절차와 과세전적부심사 (국세기본법 제81조의4, 제81조의6, 제81조의7, 제81조의15)

조문 원문은 `data/statutes/국세기본법/법률/제81조의3`~`제81조의15`, `시행령/제63조의2` 등, 버전표는 `docs/nts81/versions.md`.

질문: 세무조사 절차(재조사 금지, 조사권 남용 금지, 조사대상 선정, 사전통지)나 과세전적부심사 절차를 어겼다는 이유로
과세처분이 위법한가. 네 갈래를 따로 판정해 모두 통과해야 `lawful`이다.

1. 재조사 금지(구 제81조의3 → 2007. 1. 1.부터 제81조의4 제2항, 시행령 제63조의2): 같은 세목·같은 과세기간의 재조사는
   열거된 사유가 있어야 한다. 사유는 시행 시기를 날짜로 가른다.
2. 조사권 남용 금지(2002. 12. 18.~ 구 제81조의3 제1항 → 제81조의4 제1항)와 조사대상 선정사유(2002. 12. 18.~ 구 제81조의5
   제2항~제4항 → 제81조의6).
3. 사전통지(구 제81조의6 → 제81조의7 제1항): 조사 개시 7일 → 10일 → 15일 → 20일 전 통지.
4. 과세전적부심사(2000. 1. 1.~ 구 제81조의10 → 구 제81조의12 → 제81조의15): 청구가 있으면 결정 전 과세처분 유보
   (시행령), 제외 사유 열거, 2019. 1. 1.부터 과세예고통지 의무.

`literal`은 금지·의무 문언("할 수 없다", "하여서는 아니 된다", "하여야 한다")을 어기면 처분이 위법하다고 읽는다
(조문에는 위반의 효과가 적혀 있지 않다. 이 읽기 자체가 가정이다. README 한계). 수권 문언("세무조사를 할 수 있다")인
선정사유 조항은 `literal`에서 제한으로 읽지 않는다.

결론은 `lawful`, `unlawful`, `undetermined`. 판결이 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
-/

namespace VJK.NTS.Audit

structure Facts where
  /-- 기준일(YYYYMMDD). 재조사·선정·남용·사전통지: 문제된 세무조사 개시일. 과세전적부심사: 세무조사결과통지·과세예고통지일
  (통지가 없으면 처분일). 판결이 '구 국세기본법(… 개정되기 전의 것)'이라 적으면 그 개정 시행 전날을 넘지 않는다. -/
  date : Nat
  -- 재조사 금지
  /-- 종전에 같은 납세자에 대한 세무조사(질문·검사로 과세자료를 수집하는 행위)가 실제로 있었는가. -/
  priorAudit : Option Bool := none
  /-- 종전 조사와 세목이 같은가. -/
  sameItem : Option Bool := none
  /-- 종전 조사와 과세기간이 같은가. -/
  samePeriod : Option Bool := none
  /-- 나중 절차가 실지조사(질문·검사)인가. false: 실지조사 없이 기존 자료만으로 한 재경정. -/
  fieldAudit : Option Bool := none
  /-- 다투는 처분(부분)이 그 재조사로 얻은 과세자료에 기초했는가. -/
  basedOnReaudit : Option Bool := none
  /-- 재조사 착수 당시 조세탈루 혐의를 뒷받침한다는 자료(탈세제보, 감사 지적 등)가 있었는가. -/
  material : Option Bool := none
  /-- 그 자료가 객관성과 합리성이 있어 탈루 개연성이 상당한 정도로 인정되는가. -/
  materialObjective : Option Bool := none
  /-- 그 자료가 종전 세무조사에서 이미 조사된 자료가 아닌 새 자료인가. -/
  materialNew : Option Bool := none
  /-- 거래상대방에 대한 조사가 필요한 경우인가. -/
  counterparty : Option Bool := none
  /-- 2 이상의 사업연도(과세기간)와 관련하여 잘못이 있는 경우인가. -/
  multiPeriod : Option Bool := none
  /-- 불복·과세전적부심사의 재조사 결정에 따른 조사인가(결정서 주문 범위 안). -/
  reauditDecision : Option Bool := none
  /-- 납세자가 세무공무원에게 직무와 관련하여 금품을 제공하거나 알선했는가. -/
  bribe : Option Bool := none
  /-- 부분조사 후 그 조사에 포함되지 않은 부분에 대한 조사인가. -/
  partialAudit : Option Bool := none
  /-- 부동산투기·매점매석·무자료거래 등 경제질서 교란 탈세 혐의자에 대한 일제조사인가. -/
  sweep : Option Bool := none
  /-- 각종 과세자료의 처리를 위한 재조사인가. -/
  dataProcessing : Option Bool := none
  /-- 그 과세자료가 과세관청 외의 기관이 직무상 작성·취득해 제공한 것인가. -/
  dataFromOutside : Option Bool := none
  /-- 국세환급금 결정을 위한 확인조사인가. -/
  refundCheck : Option Bool := none
  /-- 조세범칙행위 혐의를 인정할 만한 명백한 자료가 있는가(심의위원회 무혐의 의결 자료 제외). -/
  criminalMaterial : Option Bool := none
  -- 조사권 남용·조사대상 선정
  /-- 과세 목적이 아닌 다른 목적을 위한 세무조사인가. -/
  otherPurpose : Option Bool := none
  /-- 납세협력의무(신고, 세금계산서·지급명세서 제출 등) 불이행. -/
  nonCompliance : Option Bool := none
  /-- 무자료거래, 위장·가공거래 등 거래 내용이 사실과 다른 혐의. -/
  falseTransaction : Option Bool := none
  /-- 납세자에 대한 구체적인 탈세제보. -/
  specificTip : Option Bool := none
  /-- 신고 내용에 탈루나 오류의 혐의를 인정할 만한 명백한 자료. -/
  clearError : Option Bool := none
  /-- 국세청장의 성실도 분석 결과 불성실 혐의. -/
  dishonestAnalysis : Option Bool := none
  /-- 4과세기간 이상 같은 세목 조사를 받지 않아 검증이 필요한 경우. -/
  longUnaudited : Option Bool := none
  /-- 무작위추출 표본조사. -/
  randomSample : Option Bool := none
  /-- 과세관청의 조사결정으로 과세표준과 세액이 확정되는 세목(상속세·증여세 등)의 결정을 위한 조사. -/
  assessedTax : Option Bool := none
  -- 사전통지
  /-- 세무조사 사전통지를 했는가. -/
  prenoticeGiven : Option Bool := none
  /-- 사전통지일(YYYYMMDD). -/
  prenoticeDate : Option Nat := none
  /-- 조세범칙사건 조사인가. -/
  criminalAudit : Option Bool := none
  /-- 사전통지하면 증거인멸 등으로 조사 목적을 달성할 수 없다고 인정되는가. -/
  evidenceRisk : Option Bool := none
  -- 과세전적부심사
  /-- 세무조사결과통지 또는 과세예고통지가 있었는가. -/
  noticeGiven : Option Bool := none
  /-- 납세자가 과세전적부심사를 청구했는가. -/
  requested : Option Bool := none
  /-- 과세처분 전에 그 청구에 대한 결정이 있었는가. -/
  decidedBefore : Option Bool := none
  /-- 처분 당시 납기 전(납부기한 전) 징수 사유나 수시부과 사유가 있었는가. -/
  earlyCollection : Option Bool := none
  /-- 조세범칙사건 조사(2010년까지) 또는 조세범 처벌법 위반 고발·통고처분(2011년부터)이 있었는가. -/
  criminalCase : Option Bool := none
  /-- 그 고발·통고처분이 다투는 세목·세액과 관련 있는가. -/
  criminalRelated : Option Bool := none
  /-- 국세부과 제척기간 만료일(YYYYMMDD). -/
  limitationEnd : Option Nat := none
  /-- 조세조약 상대국이 상호합의절차 개시를 요청했는가. -/
  mutualAgreement : Option Bool := none
  /-- 납세자가 조기결정을 신청했는가. -/
  earlyDecision : Option Bool := none
  /-- 고지하려는 세액(원). -/
  taxAmount : Option Nat := none
  /-- 과세예고통지 의무의 법정 제외 사유(감사원 시정요구 전 소명안내, 기한후신고와 같은 결정)가 있는가. -/
  noticeExempt : Option Bool := none
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def or2 : Option Bool → Option Bool → Option Bool
  | some true, _ => some true
  | _, some true => some true
  | some false, some false => some false
  | _, _ => none

def andAll (xs : List (Option Bool)) : Option Bool := xs.foldr and2 (some true)
def orAll (xs : List (Option Bool)) : Option Bool := xs.foldr or2 (some false)

def toVerdict : Option Bool → Verdict
  | some true => .lawful
  | some false => .unlawful
  | none => .undetermined

/-- 판결이 적지 않은 요건은 충족된 것으로 본다. -/
def given (x : Option Bool) : Option Bool := some (x.getD true)
/-- 판결이 인정한 경우에만 참. -/
def found (x : Option Bool) : Bool := x == some true

/-! ## 날짜 계산 -/

/-- `YYYYMMDD`를 일련 일수로 바꾼다(그레고리력). -/
def dayNum (d : Date) : Nat :=
  let y := d / 10000
  let m := d / 100 % 100
  let day := d % 100
  let y' := if m ≤ 2 then y - 1 else y
  let m' := if m ≤ 2 then m + 9 else m - 3
  365 * y' + y' / 4 - y' / 100 + y' / 400 + (153 * m' + 2) / 5 + day

/-- 날짜에 개월을 더한다(일자는 그대로). -/
def addMonths (d : Date) (m : Nat) : Date :=
  let t := d / 100 % 100 - 1 + m
  (d / 10000 + t / 12) * 10000 + (t % 12 + 1) * 100 + d % 100

/-! ## 1. 재조사 금지

- 법률 제5189호(1996. 12. 30. 시행) 구 제81조의3 신설: 명백한 자료, 거래상대방 조사, 2 이상 사업연도 잘못, 대통령령.
  문언은 "재경정·재조사"였고 법률 제7008호(2003. 12. 30.)부터 "재조사"만 금지한다.
- 시행령 제63조의2(1997. 1. 1.~): 일제조사, 과세자료 처리를 위한 재조사·환급 확인조사, 실지조사에 의하지 않은 재경정
  (2013. 2. 15. 삭제). 2014. 2. 21.~ 조세범칙행위 명백한 자료. 2019. 2. 12.~ 과세자료 처리는 "과세관청 외의 기관이
  직무상 작성·취득해 제공한 자료"로 좁혀졌다.
- 법률 제8830호(2008. 1. 1.) 재조사 결정에 따른 조사, 제13552호(2016. 1. 1.) 금품 제공, 제15220호(2018. 1. 1.) 부분조사 후 조사.

실지조사 없이 한 재경정(`fieldAudit = some false`)은 2003. 12. 29.까지는 시행령 제63조의2 제2호로 허용되고, 그 뒤로는
금지 대상("재조사")이 아니다. 어느 시기든 금지에 걸리지 않는다. -/

def reauditFrom : Nat := 19961230

/-- 금지되는 재조사인가: 종전 조사 ∧ 같은 세목 ∧ 같은 과세기간 ∧ 실지조사. 종전 조사가 적혀 있지 않으면 다툼 없음. -/
def isReaudit (f : Facts) : Option Bool :=
  if f.date < reauditFrom then some false
  else match f.priorAudit with
    | some true => andAll [given f.sameItem, given f.samePeriod, some (f.fieldAudit != some false)]
    | _ => some false

/-- '조세탈루의 혐의를 인정할 만한 명백한 자료'.
`literal`: 혐의를 뒷받침한다는 자료(제보 포함)가 있으면 충족.
`calibrated`: 탈루 개연성이 객관성과 합리성이 있는 자료로 상당한 정도 인정되어야 하고(2008두10461: 구체적인 탈세제보라는
사정만으로는 부족), 종전 세무조사에서 이미 조사된 자료는 제외한다(2010두6083). -/
def materialGround (calibrated : Bool) (f : Facts) : Option Bool :=
  if calibrated then
    andAll [some (found f.material), f.materialObjective, some (f.materialNew != some false)]
  else some (found f.material)

/-- `d`부터 시행된 사유. -/
def since (d : Nat) (f : Facts) (x : Option Bool) : Option Bool := some (decide (f.date ≥ d) && found x)

/-- 과세자료 처리를 위한 재조사: 1997. 1. 1.~, 2019. 2. 12.부터는 과세관청 외 기관 제공 자료에 한정. -/
def dataGround (f : Facts) : Option Bool :=
  if f.date ≥ 20190212 then some (found f.dataProcessing && f.dataFromOutside != some false)
  else since 19970101 f f.dataProcessing

def reauditException (calibrated : Bool) (f : Facts) : Option Bool :=
  orAll [materialGround calibrated f, some (found f.counterparty), some (found f.multiPeriod),
    since 20080101 f f.reauditDecision, since 20160101 f f.bribe, since 20180101 f f.partialAudit,
    since 19970101 f f.sweep, dataGround f, since 19970101 f f.refundCheck, since 20140221 f f.criminalMaterial]

/-- `calibrated`: 처분(부분)이 재조사와 무관하게 당초 처분의 오류를 바로잡은 것이면 재조사의 위법 여부와 상관없이
적법하다(2010두6083). `literal`은 재조사 뒤의 처분 전체를 본다. -/
def reauditOk (calibrated : Bool) (f : Facts) : Option Bool :=
  if calibrated && f.basedOnReaudit == some false then some true
  else match isReaudit f with
    | some false => some true
    | some true => reauditException calibrated f
    | none => none

/-! ## 2. 조사권 남용 금지, 조사대상 선정

법률 제6782호(2002. 12. 18.)가 남용 금지(구 제81조의3 제1항)와 선정사유 열거(구 제81조의5 제2항~제4항)를 두었다.
2007. 1. 1.부터 제81조의4 제1항, 제81조의6. 금품 제공 선정사유는 2016. 1. 1.부터. -/

def selectionFrom : Nat := 20021218

def abuseOk (f : Facts) : Option Bool :=
  some (!(decide (f.date ≥ selectionFrom) && found f.otherPurpose))

def selectionFields (f : Facts) : List (Option Bool) :=
  [f.nonCompliance, f.falseTransaction, f.specificTip, f.clearError, f.dishonestAnalysis, f.longUnaudited,
   f.randomSample, f.assessedTax]

/-- `calibrated`: 선정사유 조항이 생긴 뒤에는 개별 세법의 질문·조사권도 그 요건과 한계 안에서만 허용되고, 선정사유 없이
조사대상으로 선정해 수집한 과세자료에 기한 처분은 위법하다(2012두911). 선정사유가 다투어졌으면(어느 하나라도 판결이
판단) 판결이 인정한 사유가 하나는 있어야 한다. `literal`: "세무조사를 할 수 있다"는 수권 문언이라 제한으로 읽지 않는다. -/
def selectionOk (calibrated : Bool) (f : Facts) : Option Bool :=
  if !calibrated || f.date < selectionFrom then some true
  else if (selectionFields f).all (· == none) then some true
  else some ((selectionFields f).any found || (decide (f.date ≥ 20160101) && found f.bribe))

/-! ## 3. 사전통지

조사 개시 7일 전(법률 제5189호, 구 제81조의6) → 10일 전(제8139호, 2007. 1. 1., 제81조의7) → 15일 전(제15220호, 2018. 1. 1.)
→ 20일 전, 재조사 결정에 따른 재조사는 7일 전(제20611호, 2025. 1. 1.). 예외: 증거인멸 등 우려. 범칙사건 조사는 2018년까지
예외(2011년까지) 또는 적용 제외(2012~2018년), 2019. 1. 1.(제16097호)부터는 범칙조사도 사전통지 대상이다.
보정용 판례는 없다. `literal`과 `calibrated`가 같다. -/

/-- 적용례: 10일은 시행 후 최초로 사전통지하는 분(제8139호 부칙 제12조), 15일은 시행 이후 개시하는 세무조사(제15220호
부칙 제7조), 20일은 시행 이후 사전통지하는 경우(제20611호 부칙 제8조)부터. 사전통지일이 없으면 조사 개시일로 가른다. -/
def prenoticeDays (f : Facts) : Nat :=
  let noticed := f.prenoticeDate.getD f.date
  if noticed ≥ 20250101 then (if found f.reauditDecision then 7 else 20)
  else if f.date ≥ 20180101 then 15
  else if noticed ≥ 20070101 then 10
  else 7

def prenoticeOk (f : Facts) : Option Bool :=
  if f.date < reauditFrom then some true
  else if found f.evidenceRisk || (found f.criminalAudit && f.date < 20190101) then some true
  else if f.prenoticeGiven == some false then some false
  else match f.prenoticeDate with
    | some n => some (decide (dayNum f.date ≥ dayNum n + prenoticeDays f))
    | none => some true

/-! ## 4. 과세전적부심사

2000. 1. 1.(법률 제5993호, 구 제81조의10) 도입. 시행령(구 제63조의8 제4항 → 구 제63조의9 제4항 → 구 제63조의14 제4항 →
제63조의15 제4항)은 청구를 받으면 결정이 있을 때까지 과세처분을 유보하게 하고, 제외 사유가 있거나 조기결정 신청
(2009. 1. 1.~)이 있으면 그러지 않아도 되게 한다.

제외 사유: 납기 전 징수·수시부과 사유, 조세범칙사건 조사(2011. 1. 1.부터 고발·통고처분, 2024. 1. 1.부터 관련 없는
세목·세액 제외), 통지일부터 부과제척기간 만료일까지 3개월 이하, 상호합의절차 개시 요청, 재조사 결정에 따른 조사
(시행령, 2017. 2. 7.~).

납기 전 징수 사유는 처분 당시 있으면 된다. 청구 뒤에 생겼어도, 결정 기한(30일)을 넘긴 사이에 생겼어도 결정 전에
처분할 수 있다(2010두19713). 시행령 단서 문언과 같은 결론이라 `literal`과 `calibrated`가 같다.

2019. 1. 1.(법률 제16097호)부터 고지세액 100만원 이상 등이면 과세예고통지를 해야 한다(제81조의15 제1항). -/

def preReviewFrom : Nat := 20000101

def preReviewExcluded (f : Facts) : Bool :=
  found f.earlyCollection
  || (found f.criminalCase && (f.date < 20240101 || f.criminalRelated != some false))
  || (match f.limitationEnd with | some e => decide (e ≤ addMonths f.date 3) | none => false)
  || found f.mutualAgreement
  || (decide (f.date ≥ 20170207) && found f.reauditDecision)

def preReviewOk (f : Facts) : Option Bool :=
  if f.date < preReviewFrom then some true
  else
    let hold := !(found f.requested && f.decidedBefore == some false)
      || preReviewExcluded f || (decide (f.date ≥ 20090101) && found f.earlyDecision)
    let notice := !(decide (f.date ≥ 20190101) && f.noticeGiven == some false
      && decide (f.taxAmount.getD 1000000 ≥ 1000000) && !found f.noticeExempt)
    some (hold && notice)

/-! ## 결론 -/

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict (andAll [reauditOk calibrated f, abuseOk f, selectionOk calibrated f, prenoticeOk f, preReviewOk f])

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.NTS.Audit

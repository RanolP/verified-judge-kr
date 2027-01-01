import VerifiedJudgeKr.Basic

/-!
# 국세기본법 제7장의2: 재조사 금지, 세무조사의 적법 요건, 과세예고통지·과세전적부심사 (명제 규칙)

조문 원문은 싣지 않는다. 참조(경로·공포번호·sha256)는 `data/statutes/국세기본법/`과
`docs/nts81/rules.json`에 있다. 설계 이유와 한계는 `docs/nts81/rules_notes.md`에 있다.

조문은 시기에 따라 번호가 다르다(재조사 금지: 구 §81의3 → 2007. 1. 1.부터 §81의4②, 선정: 구 §81의5 → §81의6,
과세전적부심사: 구 §81의10 → 2007 §81의12 → 2010. 1. 1.부터 §81의15).

이 파일은 세 가지를 구분한다.

1. 원자 사실(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것.
2. 평가적 원시 술어(`World`의 `Prop` 필드): 판례 파일에서는 `Assessments`에만 쓴다.
3. 법령 규칙(`def`). 판례 법리에서 온 요건은 `[법리]`로 표시한다.

결론 술어는 "하자 사유"별로 나눈다(`…Defect`). 하자가 있으면 그에 기한 처분(또는 조사결정)이 위법하다.
하자가 없다는 것은 그 사유로는 위법하지 않다는 뜻일 뿐 처분 전체가 적법하다는 뜻이 아니다.

예외 사유는 "없다"를 전제로 둘 수 없으므로, 그 판결에서 다툰 사유의 목록(`…Raised`)을 두고
목록의 사유가 하나도 인정되지 않아야 하자가 된다. 다투지 않은 사유는 따지지 않는다(닫힌 세계 가정).
-/

namespace VJK.NTS81

/-! ## 원자 사실의 어휘 -/

/-- 세목. `withholding`은 원천징수하는 소득세·법인세다. -/
inductive Tax
  | income
  | corp
  | vat
  | gift
  | inheritance
  | withholding
  deriving Repr, DecidableEq

/-- 다투는 처분의 형식. -/
inductive Disposition
  /-- 세액을 결정·경정해 납세고지(납부고지)하는 처분. -/
  | assessment
  /-- 소득금액변동통지. -/
  | incomeNotice
  /-- 제2차 납세의무자에 대한 납부고지. -/
  | secondaryCharge
  /-- 세무조사결정. -/
  | auditDecision
  | other
  deriving Repr, DecidableEq

/-- 재조사 금지의 예외 사유. -/
inductive ReauditGround
  /-- 조세탈루 혐의를 인정할 만한 명백한 자료(법 §81의4② 제1호, 구 §81의3). -/
  | clearMaterial
  /-- 거래상대방 조사 필요(제2호). -/
  | counterparty
  /-- 2 이상 사업연도(2013. 1. 1.부터 과세기간)와 관련한 잘못(제3호). -/
  | multiPeriod
  /-- 불복 결정에 따른 조사(2008. 1. 1.부터). -/
  | reauditDecision
  /-- 금품 제공·알선(2016. 1. 1.부터). -/
  | bribe
  /-- 부분조사 후 포함되지 않은 부분의 조사(2018. 1. 1.부터). -/
  | partialAfter
  /-- 각종 과세자료의 처리를 위한 재조사(영 §63의2). -/
  | taxData
  /-- [법리] 당초 과세처분의 오류를 경정하는 데 불과하다는 특별한 사정(2016두55421). -/
  | mereCorrection
  /-- [법리] 당초 조사 때 모든 항목을 조사하는 것이 무리였다는 특별한 사정(2014두12062). -/
  | partialFirst
  /-- 판결이 "각 호의 예외"를 묶어 말한 경우. -/
  | anyStatutory
  deriving Repr, DecidableEq

/-- 세무조사 대상 선정사유(구 §81의5②~④ → §81의6). -/
inductive SelectionGround
  | cooperationBreach
  | falseTrade
  | tip
  | clearMaterial
  | diligenceAnalysis
  | longUnaudited
  | randomSample
  | decidedTax
  | bribe
  /-- [법리] 선정사유가 없어도 그 처분이 위법하다고 볼 수 없는 특별한 사정(2012두911의 "특별한 사정이 없는 한"). -/
  | special
  deriving Repr, DecidableEq

/-- 결정 전에 처분해도 되는 사유(법 §81의15③, 구 ②; 영 §63의15④, 구 §63의14④). -/
inductive WaitGround
  /-- 납기전징수(납부기한 전 징수)·수시부과 사유. -/
  | earlyCollection
  /-- 조세범 처벌법 위반으로 고발 또는 통고처분(2011. 1. 1.부터의 문언). -/
  | criminal
  /-- 통지일부터 제척기간 만료일까지 3개월 이하. -/
  | limitation
  /-- 상호합의절차 개시 요청, 조기결정 신청, 재조사 결정에 따른 조사 등 그 밖의 사유. -/
  | other
  deriving Repr, DecidableEq

/-- 처분 당시 과세전적부심사의 단계. -/
inductive ReviewStage
  /-- 청구기간이 지나지 않았고 청구도 없었다. -/
  | beforeClaimDeadline
  /-- 청구에 대한 심리가 계속 중이었다. -/
  | claimPending
  /-- 청구나 그에 대한 결정 전이었다. -/
  | beforeClaimOrDecision
  /-- 청구에 대한 결정이 있은 뒤였다. -/
  | decided
  deriving Repr, DecidableEq

/-- 과세예고통지를 하지 않은 것을 두고 내세우는 사유. -/
inductive NoticeGround
  /-- 감사원의 시정요구·처분지시에 따른 과세라는 사정. -/
  | auditBoardDirective
  /-- 통지일부터 제척기간 만료일까지 3개월 이하라는 사정. -/
  | limitation
  /-- [법리] 귀책사유 없는 부득이한 사정 등 통지를 생략해도 되는 특별한 사정(2023두41659). -/
  | special
  /-- [법리] 과세예고통지의 대상이 아니라는 사정(2015두52326). -/
  | notTarget
  deriving Repr, DecidableEq

/-- 조건을 어겨 감면세액을 추징하는 사유(사실). -/
inductive Clawback
  /-- 구 조세특례제한법 제63조의2 제2항으로 감면받은 지방이전법인이 수도권에 본사를 다시 두었다(같은 조 제7항 제3호). -/
  | hqReturn
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다. -/
structure World where
  -- 다투는 처분
  disposition : Disposition
  /-- 처분(또는 다투는 조사결정)의 세목. -/
  dispTax : Tax
  /-- 처분일. -/
  dispDate : Option Date
  -- 세무조사
  /-- 다투는(나중) 조사의 개시일 또는 조사결정일. -/
  auditStart : Option Date
  /-- 앞선 행위에서 과세관청이 질문하거나 자료를 검사·수집했다. -/
  priorCollected : Option Bool
  /-- 앞선 행위를 세무조사로 실시했다. -/
  priorFormalAudit : Bool
  /-- 앞선 행위: 사업장 등에서 납세자를 직접 접촉했다. -/
  priorDirectContact : Bool
  /-- 앞선 행위: 일정한 기간 동안의 장부·서류·물건을 검사·조사했다. -/
  priorInspected : Bool
  /-- 다투는 조사를 세무조사로 실시했다. -/
  laterFormalAudit : Bool
  /-- 앞선 조사의 대상(세목, 과세기간). 과세기간 번호는 판례 파일의 주석에 적는다. -/
  priorScope : List (Tax × Nat)
  /-- 다투는 조사의 대상(세목, 과세기간). -/
  laterScope : List (Tax × Nat)
  /-- 다투는 조사 뒤에 그 조사를 계기로(그 통보·결과에 따라) 처분이 이루어졌다. -/
  basedOnAudit : Bool
  /-- 이 판결에서 다툰 재조사 예외 사유. -/
  reauditRaised : Option (List ReauditGround)
  /-- 재조사의 근거 자료가 과세관청이 종전 세무조사에서 작성·취득한 것이다. -/
  materialFromPriorAudit : Bool
  /-- 잘못이 발생한 과세기간(사업연도). -/
  errorPeriods : List Nat
  /-- 이 판결에서 다툰 선정사유. -/
  selectionRaised : Option (List SelectionGround)
  /-- 세무공무원이 과세와 무관한 사적 분쟁에서 상대방을 세무조사로 압박하려고 조사를 일으키는 행위(탈세제보서 작성·접수 등)를 했다. -/
  privatePurpose : Bool
  /-- 그 행위(탈세제보)에 근거해 조사 대상이 선정되었다. -/
  auditLaunchedByIt : Bool := false
  /-- 다투는 처분이 재경정이면, 그것이 부과처분을 위한 실지조사에 의한 것인가. 판결문에 없으면 none. -/
  reassessedByFieldAudit : Option Bool := none
  -- 과세전 절차
  /-- 과세예고통지 없이 처분했다. -/
  noPreNotice : Bool
  /-- 통지 대상 세액(납세고지하려는 세액, 원). -/
  noticeAmount : Option Won
  /-- 과세예고통지·세무조사결과통지일. -/
  noticeDate : Option Date
  reviewStage : Option ReviewStage
  /-- 처분 전에 납세자의 국세 체납으로 그 재산이 압류되었다(구 국세징수법 §14① 제1호). -/
  seizedForDelinquency : Option Date
  /-- 부과제척기간 만료일. -/
  limitationEnd : Option Date
  /-- 처분이 추징한 감면세액의 추징 사유. -/
  clawback : Option Clawback := none
  /-- 추징 사유가 생긴 사업연도의 과세표준 신고기한 다음 날. -/
  breachYearDueNext : Option Date := none
  /-- 고발·통고처분의 대상이 된 (세목, 과세기간). -/
  accusedScope : List (Tax × Nat)
  /-- 처분의 과세기간. -/
  dispPeriods : List Nat
  waitRaised : Option (List WaitGround)
  noticeRaised : Option (List NoticeGround)
  -- 평가적 원시 술어
  /-- [평가] 앞선 행위의 질문·조사가 상당한 시일·기간에 걸쳤다. -/
  priorSubstantialDuration : Prop
  /-- [평가] 앞선 행위가 실질적으로 과세표준·세액을 결정·경정하기 위한 것이다. -/
  priorAimedAtAssessment : Prop
  /-- [평가] 다투는 조사행위(감사 중 질문조사, 현장 확인 등)가 세무조사다. -/
  laterAuditHeld : Prop
  /-- [평가] 증여세 조사가 종전 조사와 실질적으로 같은 과세요건사실에 대한 것이다. -/
  sameTaxableFacts : Prop
  /-- [평가] 재조사 예외 사유가 인정된다. -/
  reauditHeld : ReauditGround → Prop
  /-- [평가] 재조사의 근거가 종전 조사에서 획득한 자료뿐이고 새로 밝혀진 자료가 없다. -/
  materialOnlyPrior : Prop
  /-- [평가] 하나의 행위가 오류·누락의 원인이 되는 원칙을 정했고 이후 과세기간의 처리는 그 후속조치다. -/
  oneCauseDecided : Prop
  /-- [평가] 그런 경우임을 뒷받침하는 구체적 자료에 의해 재조사를 개시했다. -/
  concreteAtStart : Prop
  /-- [평가] 선정사유가 인정(증명)된다. -/
  selHeld : SelectionGround → Prop
  /-- [평가] 그 밖의 다른 목적을 위한 조사권 남용이다. -/
  otherPurposeHeld : Prop
  /-- [평가] 조사 전에 납세의무자라고 합리적으로 추정할 수 있었다(구 상증세법 §84 제1호). -/
  liablePresumed : Prop
  /-- [평가] 납세의무자가 아닌 질문·조사권 상대방(구 상증세법 §84 제2·3호)에 해당한다. -/
  otherCounterparty : Prop
  /-- [평가] 결정 전 처분 사유가 인정된다. -/
  waitHeld : WaitGround → Prop
  /-- [평가] 처분 부분이 고발·통고처분의 대상인 조세범칙행위와 동일성이 인정된다. -/
  sameAccusedAct : Prop
  /-- [평가] 과세관청의 귀책사유 없는 부득이한 사정으로 제척기간이 임박했다. -/
  noFaultReason : Prop
  /-- [평가] 통지를 생략해도 되는 사유가 인정된다. -/
  noticeHeld : NoticeGround → Prop
  /-- [평가] 세액 기준 밖의 통지 대상(업무감사 결과, 조사대상자 외의 자에 대한 과세자료)이다. -/
  otherNoticeTarget : Prop

/-! ## 재조사 금지 (법 §81의4②, 구 §81의3, 영 §63의2) -/

/-- 재조사 금지는 1996. 12. 30.(법률 제5189호)부터다. 2006년까지는 제81조의3, 2007. 1. 1.부터는 제81조의4 제2항이다. -/
def ReauditBanInForce (w : World) : Prop := ∃ d, w.auditStart = some d ∧ 19961230 ≤ d

/-- [법리 conduct] 사업장 등에서 직접 접촉해 상당한 시일에 걸쳐 질문하거나 일정한 기간 동안의 장부 등을 검사하며
실질적으로 세액을 결정·경정하려는 조사는 절차 명칭과 관계없이 세무조사다(2014두8360). -/
def AuditByConduct (w : World) : Prop :=
  w.priorDirectContact = true ∧ (w.priorSubstantialDuration ∨ w.priorInspected = true) ∧ w.priorAimedAtAssessment

/-- 앞선 세무조사가 있었다. [법리 audit_def] 세무조사는 질문검사권을 행사해 과세요건사실을 조사·확인하고 과세에 필요한 자료를
수집하는 행위이므로(2016두47659, 법 §81의2② 제1호), 질문·검사·수집 행위가 없으면 세무조사가 아니다. -/
def PriorAudit (w : World) : Prop :=
  w.priorCollected = some true ∧ (w.priorFormalAudit = true ∨ AuditByConduct w)

/-- 다투는 조사가 세무조사다. -/
def LaterAudit (w : World) : Prop := w.laterFormalAudit = true ∨ w.laterAuditHeld

/-- 처분 세목의 같은 과세기간을 두 번 조사했다(제81조의3, 제81조의4 제2항의 "같은 세목 및 같은 과세기간"). [법리 same_items] 조사 항목이 달라도 같다(2014두12062).
[법리] 증여세는 실질적으로 같은 과세요건사실이면 같다(2016두1240). -/
def SameScope (w : World) : Prop :=
  (∃ p, (w.dispTax, p) ∈ w.priorScope ∧ (w.dispTax, p) ∈ w.laterScope) ∨
  (w.dispTax = .gift ∧ w.sameTaxableFacts)

/-- [법리 multi_period] 하나의 원인으로 2개 이상 과세기간에 걸쳐 오류·누락이 생겼고, 그 자료에 의해 조사를 개시했다
(2014두6562). 같은 종류의 잘못이 되풀이된 것만으로는 부족하다. -/
def MultiPeriod (w : World) : Prop :=
  (∃ y ∈ w.errorPeriods, ∃ z ∈ w.errorPeriods, y ≠ z) ∧ w.oneCauseDecided ∧ w.concreteAtStart

/-- 예외 사유가 인정된다.
[법리 prior_material] 종전 조사에서 이미 조사된 자료는 명백한 자료가 아니다(2010두6083).
[법리 tax_data] 과세자료는 과세관청 외의 기관이 제공한 것이고 종전 조사의 자료는 아니다(2014두43257, 2016두1240). -/
def ReauditEstablished (w : World) : ReauditGround → Prop
  -- [법리] 종전 조사에서 이미 조사된 자료는 명백한 자료가 아니다(2010두6083).
  | .clearMaterial => w.reauditHeld .clearMaterial ∧ ¬ w.materialOnlyPrior
  | .multiPeriod => MultiPeriod w
  -- [법리] 과세자료는 과세관청 외의 기관이 제공한 것이고 종전 조사의 자료는 아니다(2014두43257).
  | .taxData => w.reauditHeld .taxData ∧ w.materialFromPriorAudit = false
  | g => w.reauditHeld g

/-- 다툰 예외 사유 가운데 하나가 인정된다. -/
def ReauditExcepted (w : World) : Prop :=
  ∃ l, w.reauditRaised = some l ∧ ∃ g ∈ l, ReauditEstablished w g

/-- 금지되는 재조사다. -/
def ReauditProhibited (w : World) : Prop :=
  ReauditBanInForce w ∧ PriorAudit w ∧ SameScope w ∧ ¬ ReauditExcepted w

/-- 금지되는 재조사에 기한 처분. [법리 reaudit_void] 위법하다(2004두12070). [법리] 재조사로 얻은 자료를 처분의 근거로 삼았는지,
그 자료를 빼고도 처분할 수 있는지는 따지지 않는다(2016두55421). 그래서 자료 사용을 요건으로 두지 않는다. -/
def ReauditDefect (w : World) : Prop :=
  ReauditProhibited w ∧ LaterAudit w ∧ w.basedOnAudit = true

/-- 구법은 재조사와 함께 재경정도 금지했고(제81조의3, 2003. 12. 30. 법률 제7008호 전), 시행령 제63조의2 제2호는 부과처분을 위한
실지조사에 의하지 않고 재경정하는 경우를 예외로 두었다. 그래서 실지조사에 의한 재경정만 하자가 된다. -/
def ReassessDefect (w : World) : Prop := w.reassessedByFieldAudit = some true

/-- 금지되는 재조사를 하겠다는 세무조사결정(조사 개시는 결정 자체로 본다). -/
def AuditDecisionDefect (w : World) : Prop :=
  w.disposition = .auditDecision ∧ ReauditProhibited w

/-! ## 세무조사의 적법 요건 (법 §81의4①, §81의6; 2002. 12. 18.부터) -/

def AuditRulesInForce (w : World) : Prop := ∃ d, w.auditStart = some d ∧ 20021218 ≤ d

/-- 선정사유가 인정된다. 과세관청의 조사결정으로 세액이 확정되는 세목이면 결정을 위해 조사할 수 있는데(법 §81의6④, 구 §81의5④),
상속세·증여세가 그렇고 소득세·법인세·부가가치세는 신고하는 때 확정되므로 아니다(국세기본법 시행령 제10조의2). -/
def SelectionEstablished (w : World) : SelectionGround → Prop
  | .decidedTax => w.dispTax = .gift ∨ w.dispTax = .inheritance
  | g => w.selHeld g

/-- 선정사유 없는 조사에 기한 처분. [법리 selection] 특별한 사정이 없는 한 위법하다(2012두911). 사유(특별한 사정 포함)를 다툰
경우에만 따진다. -/
def SelectionDefect (w : World) : Prop :=
  AuditRulesInForce w ∧ w.laterFormalAudit = true ∧
  (∃ l, w.selectionRaised = some l ∧ ∀ g ∈ l, ¬ SelectionEstablished w g) ∧ w.basedOnAudit = true

/-- 다른 목적을 위한 조사권 남용(법 제81조의4 제1항). [법리 abuse] 과세자료 수집이라는 본연의 목적이 아니라 부정한 목적을 위하여 한
조사로 얻은 자료에 기한 처분은 위법하다(2016두47659). 세무공무원이 사적 분쟁에서 상대방을 압박하려고 낸 탈세제보에 근거해 조사
대상이 선정되었으면 그런 경우다(같은 판결). 그 밖의 목적은 법원의 판단을 받는다. -/
def AbuseDefect (w : World) : Prop :=
  AuditRulesInForce w ∧ ((w.privatePurpose = true ∧ w.auditLaunchedByIt = true) ∨ w.otherPurposeHeld) ∧ w.basedOnAudit = true

/-- [법리 counterparty] 상속세·증여세 조사는 개별 세법의 질문·조사권 상대방에게만 할 수 있다(2021두32088). -/
def CounterpartyDefect (w : World) : Prop :=
  (w.dispTax = .gift ∨ w.dispTax = .inheritance) ∧ w.laterFormalAudit = true ∧
  ¬ w.liablePresumed ∧ ¬ w.otherCounterparty ∧ w.basedOnAudit = true

/-! ## 과세전적부심사와 과세예고통지 (2000. 1. 1.부터) -/

/-- YYYYMMDD에 석 달을 더한다. 말일 보정은 하지 않는다. -/
def addThreeMonths (d : Date) : Date :=
  if d / 100 % 100 ≤ 9 then d + 300 else d + 10000 - 900

/-- 통지일부터 제척기간 만료일까지 3개월 이하(제81조의15 제3항 제3호, 구 제2항 제3호: "통지를 하는 날부터"). -/
def WithinThreeMonths (w : World) : Prop :=
  ∃ n e, w.noticeDate = some n ∧ w.limitationEnd = some e ∧ e ≤ addThreeMonths n

/-- [법리 accusation_scope] 고발·통고처분 예외는 그 대상인 범칙행위 부분에만 미친다. 고발한 (세목, 과세기간)에 들어야 하고
(2017두51174), 그 안에서도 범칙행위와 동일성이 인정되는 부분이어야 한다(2022두45968). -/
def AccusationCovers (w : World) : Prop :=
  (∃ p ∈ w.dispPeriods, (w.dispTax, p) ∈ w.accusedScope) ∧ w.sameAccusedAct

/-- 그 사유로 결정 전에 처분할 수 있다. 국세의 체납으로 체납처분을 받으면 납기전징수 사유가 있다(구 국세징수법 제14조 제1항 제1호).
[법리 early_collection_after] 청구 뒤에 생긴 납기전징수 사유도 된다(2010두19713).
[법리 limitation_nofault] 3개월 이하라는 사유에는 과세관청의 귀책사유 없는 부득이한 사정이 있어야 한다(2025두33014, 2025두34403). -/
def WaitExcuse (w : World) : WaitGround → Prop
  -- [법리] 청구 뒤에 생긴 납기전징수 사유도 된다(2010두19713).
  | .earlyCollection =>
      (∃ s d, w.seizedForDelinquency = some s ∧ w.dispDate = some d ∧ s ≤ d) ∨ w.waitHeld .earlyCollection
  | .criminal => AccusationCovers w
  -- [법리] 귀책사유 없는 부득이한 사정이 있어야 한다(2025두33014).
  | .limitation => WithinThreeMonths w ∧ w.noFaultReason
  | .other => w.waitHeld .other

/-- 처분 시점이 심사 결정을 앞질렀다. 시행령 제63조의15 제4항은 "결정이 있을 때까지" 유보하라고 한다.
[법리 decision_not_service] 결정이 있은 뒤면 되고, 결정이 청구인에게 통지·송달될 때까지 유보할 필요는 없다(2026두30542). -/
def BeforeReview (w : World) : Prop := ∃ s, w.reviewStage = some s ∧ s ≠ .decided

/-- 과세전적부심사는 2000. 1. 1.(법률 제5993호)부터의 법정 절차다. 처분일이 판결문에 없어도, 법원이 청구기간이
지나기 전의 처분이라고 인정했으면 그 절차가 적용된 것으로 본다(모델링 가정, 2000년 전 훈령상 심사는 따지지 않는다). -/
def ReviewInForce (w : World) : Prop :=
  (∃ d, w.dispDate = some d ∧ 20000101 ≤ d) ∨ w.reviewStage = some .beforeClaimDeadline

/-- 심사 청구나 결정 전에 한 처분. [법리 wait_void] 예외사유 등 특별한 사정이 없는 한 위법(무효)하다(2016두49228, 2015두52326). -/
def WaitDefect (w : World) : Prop :=
  ReviewInForce w ∧ BeforeReview w ∧
  ∀ g ∈ w.waitRaised.getD [], ¬ WaitExcuse w g

/-- 세액 기준 통지 대상의 하한(원). 2006. 4. 28.부터 500만, 2009. 2. 6.부터 300만, 2015. 2. 3.부터 100만. -/
def noticeThreshold (d : Date) : Won :=
  if 20150203 ≤ d then 1000000 else if 20090206 ≤ d then 3000000 else 5000000

/-- 과세예고통지 대상이다(법 §81의15①, 2018년까지는 영 §63의14② 등). -/
def NoticeTarget (w : World) : Prop :=
  w.disposition = .assessment ∧
  ((∃ a d, w.noticeAmount = some a ∧ w.dispDate = some d ∧ 20060428 ≤ d ∧ noticeThreshold d ≤ a) ∨
    w.otherNoticeTarget)

/-- 그 사유로 통지를 생략할 수 있다.
[법리 limitation_not_notice] 제척기간 3개월 이하 규정은 심사의 예외일 뿐 통지의 예외가 아니다(제81조의15 제3항은 제2항만 적용하지
않는다고 한다. 2023두41659). -/
def NoticeExcuse (w : World) : NoticeGround → Prop
  -- [법리] 감사원 지시는 예외 사유가 아니다(2015두52326). 2017. 2. 7.부터는 감사원법 제33조 시정요구에 따른 처분에서
  -- 시정요구 전에 소명안내를 받았으면 세액 기준 통지(업무감사 결과·과세자료 통지는 아니다)를 하지 않는다:
  -- 국세기본법 시행령 제63조의14 제2항 제3호 단서(대통령령 제27833호, 부칙 제1조: 공포일 시행, 이 단서의 적용례는 없다),
  -- 2019. 1. 1.부터 법 제81조의15 제1항 제3호 단서(법률 제16097호, 부칙 제1조), 2025. 1. 1.부터 같은 호 가목
  -- (법률 제20611호, 부칙 제9조: 시행 이후 납부고지분). 소명안내를 받았는지 적을 칸이 없어, 이 시기에는 법원이
  -- `noticeHeld`로 판단한 때만 가른다.
  | .auditBoardDirective =>
      (∃ d, w.dispDate = some d ∧ 20170207 ≤ d) ∧ ¬ w.otherNoticeTarget ∧ w.noticeHeld .auditBoardDirective
  -- [법리] 3개월 규정은 심사의 예외일 뿐 통지의 예외가 아니다(2023두41659).
  | .limitation => False
  | .special => w.noticeHeld .special
  | .notTarget => w.noticeHeld .notTarget

/-- 과세예고통지 없이 심사 기회를 주지 않고 한 처분. [법리 notice_required] 특별한 사정이 없는 한 위법하다(2015두52326, 2023두41659). -/
def NoticeDefect (w : World) : Prop :=
  ReviewInForce w ∧ w.noPreNotice = true ∧ NoticeTarget w ∧
  ∀ g ∈ w.noticeRaised.getD [], ¬ NoticeExcuse w g

/-! ## 감면세액 추징의 부과제척기간 (2027-01 추가)

구 국세기본법 시행령 제12조의3(제29534호로 개정되기 전) 제2항 제3호: 감면세액 등을 의무불이행 등의 사유로 징수하면
"징수할 수 있는 사유가 발생한 날"이 기산일이다. -/

/-- 한 달의 날수. -/
def monthDays (y m : Nat) : Nat :=
  if m = 2 then (if y % 400 = 0 ∨ (y % 4 = 0 ∧ y % 100 ≠ 0) then 29 else 28)
  else if m = 4 ∨ m = 6 ∨ m = 9 ∨ m = 11 then 30 else 31

/-- 전날. -/
def dayBefore (d : Date) : Date :=
  let y := d / 10000
  let m := d / 100 % 100
  if d % 100 ≠ 1 then d - 1
  else if m = 1 then (y - 1) * 10000 + 1231
  else y * 10000 + (m - 1) * 100 + monthDays y (m - 1)

/-- 추징의 부과제척기간 기산일.
[법리 clawback_start] "징수할 수 있는 사유가 발생한 날"은 의무불이행이 있은 날이 아니라, 그것을 사유로 과세관청이 징수절차에 나아갈 수 있게
된 날이다(2025두34254 s15; clawback_start). 구 조세특례제한법 제63조의2 제7항은 그 사유가 발생한 과세연도의 과세표준신고를
할 때 납부하라고 하므로, 그 신고기한 다음 날이 기산일이다. -/
def clawbackStart (w : World) : Option Date :=
  match w.clawback with
  | some .hqReturn => w.breachYearDueNext
  | none => none

/-- 추징의 부과제척기간 만료일: 기산일부터 5년(구 국세기본법 제26조의2 제1항 제3호). 부정행위·무신고의 더 긴 기간은
만료일을 늦출 뿐이므로, 아래에서 "3개월을 넘는다"는 결론에는 5년이면 충분하다. -/
def clawbackEnd (w : World) : Option Date := (clawbackStart w).map fun s => dayBefore (s + 50000)

/-- 감면세액 추징 처분을 과세전적부심사 청구기간·결정 전에 했고, 내세운 예외가 "제척기간 만료일까지 3개월 이하"(법 제81조의15
제3항 제3호)뿐인데 기산일을 바로 잡으면 3개월을 넘는다. [법리] 위법하다(2016두49228, 2015두52326). `WaitDefect`와 같은 하자이고,
만료일을 사실로 받지 않고 기산일에서 계산하는 것만 다르다(`clawback_wait`). -/
def ClawbackWaitDefect (w : World) : Prop :=
  ReviewInForce w ∧ BeforeReview w ∧ w.waitRaised = some [.limitation] ∧
  ∃ n e, w.noticeDate = some n ∧ clawbackEnd w = some e ∧ addThreeMonths n < e

/-! ## 규칙에 관한 일반 정리 -/

/-- 따로 적은 만료일이 없거나 계산한 날보다 앞서지 않으면(더 긴 제척기간 포함) `ClawbackWaitDefect`는 `WaitDefect`다.
만료일이 계산한 날보다 앞서는 세계는 법이 허용하지 않으므로, 두 술어가 어긋나는 결론을 내지 않는다. -/
theorem clawback_wait (w : World) (h : ClawbackWaitDefect w)
    (he : ∀ e, w.limitationEnd = some e → ∃ c, clawbackEnd w = some c ∧ c ≤ e) : WaitDefect w := by
  obtain ⟨hr, hb, hw, n, e, hn, hc, hlt⟩ := h
  refine ⟨hr, hb, ?_⟩
  simp only [hw, Option.getD_some, List.mem_singleton, forall_eq]
  rintro ⟨⟨n', e', hn', he', hle⟩, _⟩
  obtain ⟨c, hc', hce⟩ := he e' he'
  rw [hn] at hn'; cases hn'
  rw [hc] at hc'; cases hc'
  exact absurd (Nat.le_trans hce hle) (Nat.not_le.mpr hlt)

theorem not_reaudit_of_not_prior (w : World) (h : ¬ PriorAudit w) : ¬ ReauditDefect w :=
  fun d => h d.1.2.1

theorem not_reaudit_of_scope (w : World) (h : ¬ SameScope w) : ¬ ReauditDefect w :=
  fun d => h d.1.2.2.1

theorem not_reaudit_of_excepted (w : World) (h : ReauditExcepted w) : ¬ ReauditDefect w :=
  fun d => d.1.2.2.2 h

theorem not_wait_of_decided (w : World) (h : w.reviewStage = some .decided) : ¬ WaitDefect w := by
  intro d
  obtain ⟨s, hs, hne⟩ := d.2.1
  rw [h] at hs
  cases hs
  exact hne rfl

/-- 모델을 적을 때 쓰는 기본값. -/
def World.base : World where
  disposition := .other
  dispTax := .income
  dispDate := none
  auditStart := none
  priorCollected := none
  priorFormalAudit := false
  priorDirectContact := false
  priorInspected := false
  laterFormalAudit := false
  priorScope := []
  laterScope := []
  basedOnAudit := false
  reauditRaised := none
  materialFromPriorAudit := false
  errorPeriods := []
  selectionRaised := none
  privatePurpose := false
  noPreNotice := false
  noticeAmount := none
  noticeDate := none
  reviewStage := none
  seizedForDelinquency := none
  limitationEnd := none
  accusedScope := []
  dispPeriods := []
  waitRaised := none
  noticeRaised := none
  priorSubstantialDuration := False
  priorAimedAtAssessment := False
  laterAuditHeld := False
  sameTaxableFacts := False
  reauditHeld := fun _ => False
  materialOnlyPrior := False
  oneCauseDecided := False
  concreteAtStart := False
  selHeld := fun _ => False
  otherPurposeHeld := False
  liablePresumed := False
  otherCounterparty := False
  waitHeld := fun _ => False
  sameAccusedAct := False
  noFaultReason := False
  noticeHeld := fun _ => False
  otherNoticeTarget := False

/-! ## 시험: 추징의 제척기간 -/

/-- 2018. 4. 1.에 기산하면 2023. 3. 31.에 끝난다. 3. 1. 기산의 만료일은 2월 말일이다. -/
example : dayBefore (20180401 + 50000) = 20230331 ∧ dayBefore (20190301 + 50000) = 20240229 ∧
    dayBefore (20200101 + 50000) = 20241231 := by decide

/-- 통지일부터 3개월이 되는 날에 끝나면 예외에 들 수 있어 하자가 서지 않고, 추징 사유를 모르면 정하지 않는다. -/
example :
    let w : World := { World.base with dispDate := some 20221231, reviewStage := some .beforeClaimDeadline, waitRaised := some [.limitation], breachYearDueNext := some 20180401, clawback := some .hqReturn }
    ¬ ClawbackWaitDefect { w with noticeDate := some 20221231 } ∧ ClawbackWaitDefect { w with noticeDate := some 20221230 } ∧
    ¬ ClawbackWaitDefect { w with noticeDate := some 20220621, clawback := none } ∧
    ¬ ClawbackWaitDefect { w with noticeDate := some 20220621, reviewStage := some .decided } := by
  simp [ClawbackWaitDefect, ReviewInForce, BeforeReview, World.base, clawbackEnd, clawbackStart, dayBefore, monthDays, addThreeMonths]

end VJK.NTS81

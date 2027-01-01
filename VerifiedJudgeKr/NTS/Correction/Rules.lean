import VerifiedJudgeKr.Basic

/-!
# 납세의무의 성립·확정과 경정의 효력 (nts22)

국세기본법 제21조(성립), 제22조와 구 시행령 제10조의2(확정), 구 제22조의2(경정의 효력),
제45조의2(경정청구기간), 제41조(사업양수인의 제2차 납세의무)와 이에 맞물린 조문.
조문 원문은 싣지 않는다. 버전 참조는 `docs/nts22/rules.json`의 `statutes`, 설계 이유는 `docs/nts22/rules_notes.md`.

`[법리]`는 조문 문언에 없고 판결이 일반 법리로 적은 것이다. 괄호의 사건번호가 출처다.
날짜는 `YYYYMMDD`. 판결이 적지 않은 사항은 `none` 또는 빈 목록이다.
-/

namespace VJK.NTS.Correction

/-- 세목. 성립·확정 방식이 갈리는 만큼만 나눈다. -/
inductive Tax
  | income          -- 소득세(양도소득 제외)
  | corp            -- 법인세
  | vat             -- 부가가치세
  | withholding     -- 원천징수·특별징수하는 조세
  | inheritance     -- 상속세
  | gift            -- 증여세
  | business        -- 영업세(폐지)
  | capitalGains    -- 양도소득세
  deriving Repr, DecidableEq

/-- 소득처분에서의 지위. -/
inductive Role
  | withholder      -- 원천징수의무자인 법인
  | recipient       -- 소득의 귀속자(원천납세의무자)
  deriving Repr, DecidableEq

/-- 당초 세액이 어떻게 정해졌는가. -/
inductive OriginalForm
  | taxReturn            -- 국세의 신고(불복 대상인 처분이 없다)
  | assessment           -- 과세관청의 부과처분
  | localSelfPayment     -- 지방세 신고납부(구 지방세법 제72조 제1항: 신고납부한 때에 처분이 있었던 것으로 본다)
  deriving Repr, DecidableEq

/-- 제2차 납세의무의 대상 항목. -/
inductive Item
  | vatPrincipal    -- 부가가치세 본세
  | unpaidPenalty   -- 납부불성실가산세
  | surcharge       -- 가산금·중가산금
  deriving Repr, DecidableEq

/-- 공한지 중과에서 납세의무자가 다툰 사유(구 지방세법 시행령(1979. 3. 21. 대통령령 제9439호) 제142조 제1항 제1호 (6)목). -/
inductive SurchargeDefense
  | actualUse         -- 지상정착물이 없어도 사실상 사용하는 토지다(일시적 사용은 아니다)
  | listedExclusion   -- 그 밖에 시행령·시행규칙이 공한지에서 빼는 토지(공장용 토지 등)다
  | ownerWorkshop     -- 토지소유자가 직접 석물 등의 제조장으로 쓰는 토지다(시행규칙 제78조의3 제5호)
  | buildingBanned    -- 법령으로 건축이나 그 용도에 따른 사용이 금지된 토지다(시행규칙 제78조의3 제1호)
  deriving Repr, DecidableEq

/-- 납세고지서의 납세의무자란이 원고를 어떻게 적었는가. -/
inductive NoticeAddressee
  | named           -- 원고의 이름을 적었다
  | countedOnly     -- 다른 사람의 이름 뒤에 "외 N인"이라고만 적었다(원고의 이름이 없다)
  deriving Repr, DecidableEq

structure World where
  -- 세목과 과세기간
  tax : Option Tax
  periodYear : Option Nat            -- 역년 과세기간(소득세)의 연도
  periodEnd : Option Date            -- 과세기간(사업연도) 종료일
  amendedOn : Option Date            -- 적용한 개정 규정의 공포·시행일
  rulingOn : Option Date             -- 과세에 적용한 해석을 담은 예규를 낸 날
  -- 지급, 회생·정리절차
  paidBy : Option Date               -- 소득 지급이 늦어도 이날까지 이루어졌다
  vatPeriods : List (Nat × Nat)      -- 부과한 부가가치세의 (연도, 기)
  reorgStartedOn : Option Date       -- 정리·회생절차개시결정일
  claimReported : Option Bool        -- 조세채권을 절차에 신고했는가
  planApprovedOn : Option Date       -- 정리·회생계획 인가일
  reorgClosedOn : Option Date        -- 회생절차종결결정일
  -- 소득처분과 소득금액변동통지
  disposedAsIncome : Option Bool     -- 과세관청이나 법인이 익금산입액을 소득처분했다
  noticeTo : Option Role             -- 소득금액변동통지를 받은 자
  noticedOn : Option Date            -- 통지일
  noticeZeroedOn : Option Date       -- 통지한 소득금액을 모두 0으로 정정 통지한 날
  renoticedBeforeCollection : Option Bool
  collectionOn : Option Date         -- 징수처분일
  ownDefectRaised : Option Bool      -- 징수처분 자체의 고유한 하자를 주장했는가
  plaintiffRole : Option Role        -- 다투는 사람의 지위
  recipientYears : List Nat          -- 귀속자에게 부과한 종합소득세의 귀속 연도
  recipientTaxedOn : Option Date     -- 그 종합소득세 부과처분일
  selfDisposed : Option Nat          -- 다투는 법인이 스스로 소득처분한 금액
  removedAmount : Option Nat         -- 과세관청이 그 금액에서 뺀 금액
  addedAmount : Option Nat           -- 과세관청이 더한 금액
  -- 예정신고·확정신고와 징수
  preliminaryReturnOn : Option Date
  unpaidByPreliminaryDue : Option Bool
  collectedBeforeFinalDue : Option Bool  -- 예정신고한 미납세액의 납세고지(징수처분)를 확정신고기한 전에 했다
  preliminaryBase : Option Nat
  preliminaryTax : Option Nat
  finalBase : Option Nat
  finalTax : Option Nat
  -- 경정
  originalForm : Option OriginalForm
  originalOn : Option Date           -- 당초 신고·처분일
  increaseMade : Option Bool         -- 당초 세액을 증액하는 경정(부과)처분이 있었다
  increaseOn : Option Date           -- 증액경정(부과)처분일
  laterIncreaseOn : Option Date      -- 그 뒤의 증액경정(부과)처분일
  suitTargetsOriginal : Option Bool  -- 당초 처분의 취소를 구한다
  appealedOriginal : Option Bool     -- 당초 처분(또는 앞선 경정)에 불복기간 안에 불복했는가
  filingDeadline : Option Date       -- 법정신고기한
  residentAbroad : Option Bool       -- 납세자가 외국에 주소를 두었다
  -- [평가] 불복기간을 원문으로 확인하지 못한 옛 처분에서 그 기간이 남아 있었다.
  earlyAppealOpen : Prop
  returnFiled : Option Bool          -- 당초 세액의 과세표준과 세액을 납세의무자가 신고했다
  increaseWithinThreeYears : Option Bool  -- 증액경정이 법정신고기한부터 3년 안에 있었다
  increaseAmount : Option Nat        -- 증액경정이 더한 세액
  reductionAmount : Option Nat       -- 그 증액분에서 감액한 세액
  netIncrease : Option Nat           -- 그 처분으로 실제로 늘어난 세액
  suitAmount : Option Nat            -- 원고가 그 처분에서 취소를 구하는 세액
  firstShares : List String          -- 양도 주식 가운데 앞선 징수처분이 고지 대상으로 삼은 부분
  secondShares : List String         -- 뒤의 징수처분이 고지 대상으로 삼은 부분
  -- 사업양수
  comprehensiveTransfer : Option Bool  -- 사업에 관한 권리와 의무를 포괄하여 양수
  transferredOn : Option Date          -- 사업 양도일
  returnFiledOn : Option Date          -- 그 세액의 신고(예정신고 포함)일
  imposedOn : Option Date              -- 가산세 부과처분일
  paymentDueOn : Option Date           -- 납부고지에서 정한 납부기한
  -- 고지
  noticeAddressee : Option NoticeAddressee  -- 납세고지서가 원고를 납세의무자로 적은 방식
  noticedToRepresentative : Option Bool -- 상속인 대표 등 1인에게 고지
  representativeQualifies : Option Bool -- 그 1인이 구 상속세법 시행령 제19조 제2항 각 호의 자인가
  originalNoticeComplete : Option Bool -- 당초 납세고지서에 과세표준·세율·세액·산출근거·납부기한을 모두 적었다
  decreaseOn : Option Date             -- 감액경정 통지일
  decreaseByCreditOnly : Option Bool   -- 감액은 이미 자진납부한 세액을 빼지 않은 것을 바로잡은 것뿐이다
  decidedOn : Option Date              -- 정부의 결정일
  objectedOn : Option Date             -- 이의신청일
  -- 그 밖의 과세요건
  noStructure : Option Bool            -- 지상에 건물이 없는 나대지다
  exclusionLapsed : Option Bool        -- 건축금지 해제 뒤 1년 6월이 지났다
  ownerUsesDirectly : Option Bool      -- 토지를 소유자가 직접 쓰는가(임차인이 쓰면 false)
  buildable : Option Bool              -- 그 토지에 건물을 지을 수 있다(높이 제한은 있어도)
  interimPaidOn : Option Date          -- 계약금 외 중도금을 받은 날
  acquiredOn : Option Date             -- 증여 부동산의 소유권이전등기일
  rescindedOn : Option Date            -- 증여계약의 합의해제일
  provisionalOn : Option Date          -- 수시부과처분일
  balanceUnpaid : Option Bool          -- 그때 양도대금이 청산되지 않았다
  specialSurtax : Option Bool          -- 법인세 특별부가세나 그에 부가하는 방위세다
  paidInFull : Option Bool             -- 매매대금이 모두 지급되었다
  surchargeRaised : Option (List SurchargeDefense)  -- 공한지 중과에서 다툰 사유(none: 다투지 않음)
  goodFaithRaised : Option Bool        -- 실권 주장이 신의칙에 반한다는 다툼(none: 다투지 않음)
  unawareRaised : Option Bool          -- 과세관청이 절차를 알지 못해 신고하지 못했다는 다툼(none: 다투지 않음)
  -- 평가적 원시 술어(법원의 판단을 전제로 받는다)
  newContract : Prop                   -- 뒤의 화해·지급이 기존계약의 연장·수정을 넘는 새로운 계약이다
  restatesPriorRulings : Prop          -- 뒤에 제정한 통칙은 이미 표명한 예규를 종합·정리한 것이다
  withinProperTax : Prop               -- 앞서 고지한 세액이 정당한 세액 범위를 넘지 않는다
  assetsInsufficient : Prop            -- 양도인의 재산으로 충당해도 부족이 있다
  noticeVoid : Prop                    -- 소득금액변동통지에 당연무효 사유가 있다
  noticeRevoked : Prop                 -- 과세관청이 소득금액변동통지를 취소하거나 철회했다
  extinctionPleaBarred : Prop          -- 납세자의 실권 주장이 신의성실의 원칙에 반한다(국기법 제15조)
  inActualUse : Prop                   -- 그 대지를 사실상 사용하고 있다(일시적 사용이 아니다)
  inListedExclusion : Prop             -- 그 대지는 그 밖에 시행령·시행규칙이 공한지에서 빼는 토지다
  unawareExcuse : Prop                 -- 과세관청이 절차를 몰랐고 관리인은 그 조세채권을 알았거나 쉽게 알 수 있었다

def World.base : World where
  tax := none
  periodYear := none
  periodEnd := none
  amendedOn := none
  rulingOn := none
  paidBy := none
  vatPeriods := []
  reorgStartedOn := none
  claimReported := none
  planApprovedOn := none
  reorgClosedOn := none
  disposedAsIncome := none
  noticeTo := none
  noticedOn := none
  noticeZeroedOn := none
  renoticedBeforeCollection := none
  collectionOn := none
  ownDefectRaised := none
  plaintiffRole := none
  recipientYears := []
  recipientTaxedOn := none
  selfDisposed := none
  removedAmount := none
  addedAmount := none
  preliminaryReturnOn := none
  unpaidByPreliminaryDue := none
  collectedBeforeFinalDue := none
  preliminaryBase := none
  preliminaryTax := none
  finalBase := none
  finalTax := none
  originalForm := none
  originalOn := none
  increaseMade := none
  increaseOn := none
  laterIncreaseOn := none
  suitTargetsOriginal := none
  appealedOriginal := none
  filingDeadline := none
  residentAbroad := none
  earlyAppealOpen := False
  returnFiled := none
  increaseWithinThreeYears := none
  increaseAmount := none
  reductionAmount := none
  netIncrease := none
  suitAmount := none
  firstShares := []
  secondShares := []
  comprehensiveTransfer := none
  transferredOn := none
  returnFiledOn := none
  imposedOn := none
  paymentDueOn := none
  noticeAddressee := none
  noticedToRepresentative := none
  representativeQualifies := none
  originalNoticeComplete := none
  decreaseOn := none
  decreaseByCreditOnly := none
  decidedOn := none
  objectedOn := none
  noStructure := none
  exclusionLapsed := none
  ownerUsesDirectly := none
  buildable := none
  interimPaidOn := none
  acquiredOn := none
  rescindedOn := none
  provisionalOn := none
  balanceUnpaid := none
  specialSurtax := none
  paidInFull := none
  surchargeRaised := none
  goodFaithRaised := none
  unawareRaised := none
  newContract := False
  restatesPriorRulings := False
  withinProperTax := False
  assetsInsufficient := False
  noticeVoid := False
  noticeRevoked := False
  extinctionPleaBarred := False
  inActualUse := False
  inListedExclusion := False
  unawareExcuse := False

/-- 날짜의 일련번호(그레고리력). 기간의 일수 계산에 쓴다. -/
def dayNumber (d : Date) : Nat :=
  let y := d / 10000
  let m := d / 100 % 100
  let y' := if m ≤ 2 then y - 1 else y
  let m' := if m ≤ 2 then m + 9 else m - 3
  365 * y' + y' / 4 - y' / 100 + y' / 400 + (153 * m' + 2) / 5 + d % 100

/-! ## 성립(국세기본법 제21조)과 소급과세 -/

/-- 국세기본법 제21조: 납세의무의 성립일. -/
inductive Accrues (w : World) : Date → Prop
  /-- 제1항 제1호, 소득세법(1993. 12. 31. 법률 제4661호) 제8조 제1항: 소득세는 1. 1.~12. 31. 과세기간이 끝나는 때. -/
  | incomeYear (y : Nat) : w.tax = some .income → w.periodYear = some y → Accrues w (y * 10000 + 1231)
  /-- 제1항 제1호·제7호: 법인세·부가가치세는 과세기간이 끝나는 때. -/
  | periodEnd (d : Date) : (w.tax = some .corp ∨ w.tax = some .vat) → w.periodEnd = some d → Accrues w d

/-- 개정 규정이 성립일 이전에 시행되었다(제18조 제2항이 금하는 소급과세가 아니다).
    [법리 law_at_period_end] 과세기간 도중 개정되면 그 과세기간 종료시의 법령이 납세의무의 범위를 정하므로 소급과세가 아니다
    (95누13067, 2000두8608, 2005두50). 신뢰보호원칙에 어긋나는지는 이 규칙이 정하지 않는다. -/
def NotRetroactive (w : World) : Prop := ∃ a e, Accrues w a ∧ w.amendedOn = some e ∧ e ≤ a

/-- [법리 ruling_before_accrual] 과세기간 진행 중에 표명된 새 해석을 그 과세기간 전체에 적용하는 것이 원칙이고, 소급과세가 아니다
    (91누13670, 제18조 제3항, 제21조 제1항 제1호). 뒤에 제정한 통칙은 그 해석을 정리한 것일 때에 한한다.
    납세자가 믿은 종전 해석·관행이 있었는지(제18조 제3항 전단)는 이 규칙이 정하지 않는다. -/
def NotRetroactiveRuling (w : World) : Prop :=
  ∃ i a, w.rulingOn = some i ∧ Accrues w a ∧ i ≤ a ∧ w.restatesPriorRulings

/-! ## 정리·회생절차 (회사정리법 제102조·제208조 제9호·제241조, 채무자회생법 제118조·제179조 제9호·제251조) -/

/-- 특별징수 주민세의 납부기한: 징수할 날이 속하는 달의 다음달 10일(구 지방세법 제179조의3 제2항·제3항). -/
def specialDue (paid : Date) : Date :=
  if paid / 100 % 100 = 12 then (paid / 10000 + 1) * 10000 + 110 else (paid / 100 + 1) * 100 + 10

/-- 부가가치세 과세기간의 종료일(제1기 6. 30., 제2기 12. 31.). -/
def vatPeriodEnd (p : Nat × Nat) : Date := p.1 * 10000 + (if p.2 = 1 then 630 else 1231)

/-- 부가가치세의 법정납부기한: 과세기간 종료 후 25일(부가가치세법(2003. 12. 30. 법률 제7007호) 제19조). -/
def vatDue (p : Nat × Nat) : Date := if p.2 = 1 then p.1 * 10000 + 725 else (p.1 + 1) * 10000 + 125

/-- 개시 전의 원인으로 생겼고 개시 당시 납부기한도 지나 공익채권이 아닌 정리·회생채권이다.
    [법리 reorg_cause] 개시 전의 원인으로 생긴 조세채권이란 개시결정 전에 과세요건이 충족된(성립한) 것이다(93누14417, 2010두27523).
    [법리 statutory_due] 공익채권인지를 가르는 납부기한은 원칙적으로 법정납부기한이다(2010두27523 전합. 예외를 든 판결은 찾지 못했다). -/
inductive PrePetitionClaim (w : World) : Prop
  /-- [법리 withheld_accrues_on_payment] 특별징수하는 주민세는 소득세를 원천징수하는 때, 곧 소득을 지급하는 때 성립한다
      (지방세법 제29조 제2항 제1호, 국세기본법 제21조 제2항 제1호). -/
  | withheld (paid s : Date) : w.tax = some .withholding → w.paidBy = some paid → w.reorgStartedOn = some s →
      paid < s → specialDue paid < s → PrePetitionClaim w
  /-- 부가가치세는 과세기간이 끝나는 때 성립한다(국세기본법 제21조 제1항 제7호). -/
  | vat (s : Date) : w.tax = some .vat → w.reorgStartedOn = some s → w.vatPeriods ≠ [] →
      (∀ p ∈ w.vatPeriods, vatPeriodEnd p < s ∧ vatDue p < s) → PrePetitionClaim w

/-- 계획이 인가되었다. 절차종결결정(채무자회생법 제283조)은 인가를 전제로 한다. -/
def PlanApproved (w : World) : Prop := (∃ d, w.planApprovedOn = some d) ∨ (∃ d, w.reorgClosedOn = some d)

/-- [법리 unfiled_extinguished] 신고하지 않은 정리·회생채권인 조세채권은 계획 인가로 실권·면책되고, 그 뒤에는 부과할 수 없다
    (93누14417, 2023두63079, 채무자회생법 제251조).
    실권 주장이 신의칙에 반한다는 다툼이 있으면 그 주장이 배척되어야 한다(국기법 제15조, 2003두8814).
    과세관청이 절차를 알지 못해 신고하지 못했고 관리인은 그 채권을 알았거나 쉽게 알 수 있었으면 실권되지 않는다(2023두63079).
    그런 다툼이 있으면 그것도 배척되어야 한다. -/
def ClaimExtinguished (w : World) : Prop :=
  PrePetitionClaim w ∧ w.claimReported = some false ∧ PlanApproved w ∧
    (w.goodFaithRaised = some true → ¬ w.extinctionPleaBarred) ∧
    (w.unawareRaised = some true → ¬ w.unawareExcuse)

/-! ## 소득처분과 원천징수 (소득세법 제135조 제4항, 시행령 제192조, 국기법 제21조 제2항 제1호·제22조 제2항) -/

/-- 소득처분 소득의 성립 계기. -/
inductive AccrualEvent
  | noticeReceipt    -- 통지서를 받은 날 지급한 것으로 의제
  | periodEnd        -- 귀속 과세기간 종료
  deriving Repr, DecidableEq

/-- 원천징수의무는 통지서를 받은 날, 귀속자의 납세의무는 귀속 과세기간 종료시에 성립한다
    (국기법 제21조 제1항 제1호·제2항 제1호, 소득세법 제39조 제1항, 시행령 제49조·제192조 제2항). -/
def accrualEvent : Role → AccrualEvent
  | .withholder => .noticeReceipt
  | .recipient => .periodEnd

/-- [법리 notice_disposition] 원천징수의무자인 법인에 대한 통지는 법인의 납세의무를 성립·확정시키므로 항고소송의 대상인 처분이다
    (2002두1878 전합, 2011두12917).
    [법리 recipient_notice] 귀속자에 대한 통지는 귀속자의 법률상 지위에 직접 변동을 가져오지 않으므로 처분이 아니다
    (2011두14227, 2013두9267). 귀속자의 납세의무는 [법리 recipient_period_end] 통지와 상관없이 성립한다(2004두9944). -/
def NoticeIsDisposition (w : World) : Prop :=
  w.disposedAsIncome = some true ∧ ∃ r, w.noticeTo = some r ∧ accrualEvent r = .noticeReceipt

/-- [법리 recipient_period_end] 귀속자의 납세의무는 법인에 대한 통지와 상관없이 과세기간 종료시에 성립한다
    (2004두4604, 2004두9944, 2006두187, 2012두27954). -/
def RecipientAccruesAtPeriodEnd (w : World) : Prop :=
  w.disposedAsIncome = some true ∧ ∃ r, w.plaintiffRole = some r ∧ r = .recipient ∧ accrualEvent r = .periodEnd

/-- 법인에 통지가 송달되지 않았어도 귀속자에게 그 소득의 종합소득세를 부과할 수 있다: 소득처분이 있고, 부과한 모든 귀속 연도의
    과세기간이 부과 전에 끝나 납세의무가 성립해 있었다(국세기본법 제21조 제1항 제1호).
    [법리 recipient_period_end] 성립은 법인에 대한 통지와 상관없다(2004두9944, 2012두27954).
    소득처분의 당부, 세액, 가산세는 이 규칙이 정하지 않는다. -/
def RecipientAssessable (w : World) : Prop :=
  RecipientAccruesAtPeriodEnd w ∧ w.recipientYears ≠ [] ∧
    ∃ d, w.recipientTaxedOn = some d ∧ ∀ y ∈ w.recipientYears, y * 10000 + 1231 < d

/-- [법리 notice_required] 통지가 있어야 원천징수의무가 성립·확정되고, 통지를 취소하거나 철회한 뒤 새 통지 없이는 징수처분을 할 수 없다
    (2006두3803). 금액을 0으로 정정한 통지가 취소·철회인지는 이 규칙이 정하지 않는다. -/
def CollectionWithoutNotice (w : World) : Prop :=
  w.disposedAsIncome = some true ∧ w.noticeRevoked ∧ (∃ c, w.collectionOn = some c) ∧
    w.renoticedBeforeCollection = some false

/-- [법리 reduced_disposal] 법인이 스스로 한 소득처분을 과세관청이 경정해 전체 금액이 줄면 그 통지의 취소를 구할 이익이 없다(2009두5510). -/
def NoInterestInReducedNotice (w : World) : Prop :=
  ∃ s r a, w.selfDisposed = some s ∧ w.removedAmount = some r ∧ w.addedAmount = some a ∧ r ≤ s ∧ s - r + a < s

/-- [법리 notice_disposition] 법인이 받은 통지로 원천징수세액이 확정되었고(2002두1878 전합), 그 뒤의 납세고지는 징수처분이다. -/
def FixedByNotice (w : World) : Prop :=
  w.disposedAsIncome = some true ∧ w.noticeTo = some .withholder ∧ ∃ n c, w.noticedOn = some n ∧
    w.collectionOn = some c ∧ n < c

/-- [법리 no_succession] 세액을 확정시킨 선행행위의 하자는 당연무효가 아닌 한 그 세액의 징수처분에 승계되지 않아, 징수처분 소송에서
    확정된 납세의무를 다툴 수 없다(98두9530, 2005두14394, 2009두14439). 징수처분 자체의 하자도 주장하지 않았으므로
    징수처분이 위법하다고 할 수 없다. -/
def NoticeDefectNotInherited (w : World) : Prop :=
  FixedByNotice w ∧ ¬ w.noticeVoid ∧ w.ownDefectRaised = some false

/-! ## 신고와 징수 (소득세법 제116조 제1항) -/

/-- 예정신고한 세액은 예정신고 때 내야 하고(소득세법(2007. 12. 31. 법률 제8825호) 제106조 제1항), 내지 않으면 그 납부기한이
    지난 날부터 3월 안에 징수한다(제116조 제1항). [법리 prelim_collect] 그러므로 확정신고기한 전에 한 징수고지도 적법하다(2009두22850).
    납세고지서의 기재는 따로 본다. -/
def PreliminaryCollectible (w : World) : Prop :=
  w.tax = some .capitalGains ∧ (∃ d, w.preliminaryReturnOn = some d) ∧ w.unpaidByPreliminaryDue = some true ∧
    w.collectedBeforeFinalDue = some true

/-- [법리 prelim_survives] 예정신고와 과세표준·산출세액이 같은 확정신고는 같은 내용의 신고이고, 예정신고에 기초한 징수처분은
    효력을 잃지 않는다(2009두22850). 다른 내용으로 확정신고를 하면 예정신고는 흡수되어 소멸한다(2006두1609). -/
def PreliminarySurvives (w : World) : Prop :=
  w.tax = some .capitalGains ∧ w.collectedBeforeFinalDue = some true ∧
    ∃ b t, w.preliminaryBase = some b ∧ w.finalBase = some b ∧ w.preliminaryTax = some t ∧ w.finalTax = some t

/-! ## 사업양수인의 제2차 납세의무 (국세기본법(2007. 7. 19. 법률 제8521호) 제41조) -/

/-- 그 항목이 확정되었거나 발생한 날이 양도일 이전이다. -/
inductive FixedByTransfer (w : World) (t : Date) : Item → Prop
  /-- 제22조, 구 시행령 제10조의2 제1호: 부가가치세는 신고하는 때. 
      [법리 vat_prelim_fixes] 예정신고도 신고이므로 예정신고한 세액도 그때 확정된다(95누15704, 2010두3428). -/
  | vat (d : Date) : w.returnFiledOn = some d → d ≤ t → FixedByTransfer w t .vatPrincipal
  /-- [법리 penalty_by_assessment] 납부불성실가산세는 부과처분이 있어야 확정된다(95누15704, 2010두3428). -/
  | penalty (d : Date) : w.imposedOn = some d → d ≤ t → FixedByTransfer w t .unpaidPenalty
  /-- [법리 surcharge_arises] 가산금·중가산금은 국세를 납부기한까지 내지 않으면 당연히 발생한다(국세징수법 제21조·제22조, 2000두2013). -/
  | surcharge (d : Date) : w.paymentDueOn = some d → d < t → FixedByTransfer w t .surcharge

/-- 국세기본법 제41조 제1항의 시기·승계 요건. 부족액 요건과 양수재산 한도는 따로다. -/
def InTransfereeScope (w : World) (i : Item) : Prop :=
  w.comprehensiveTransfer = some true ∧ ∃ t, w.transferredOn = some t ∧ FixedByTransfer w t i

/-- 제2차 납세의무: 시기·승계 요건과 양도인 재산의 부족. -/
def TransfereeLiable (w : World) (i : Item) : Prop := InTransfereeScope w i ∧ w.assetsInsufficient

/-! ## 경정의 효력 (구 제22조의2, 2002. 12. 18. 법률 제6782호 신설, 부칙: 시행 후 최초로 경정하는 분부터) -/

/-- [법리 absorption] 당초 신고·결정이 있고 그 세액을 늘리는 경정이 있으면 당초 신고·결정은 흡수되어, 원칙적으로 불복기간이
    지났는지와 상관없이 증액경정처분만이 심판대상이다. 구 제22조의2 시행 뒤에도 같다(2006두17390, 2008두17134, 2008두22280). -/
def Absorbed (w : World) : Prop := (∃ o, w.originalForm = some o) ∧ w.increaseMade = some true

/-- [법리 raise_original] 증액경정처분 소송에서 당초 신고·결정의 위법사유도 함께 주장할 수 있다(2006두17390, 2008두22280, 2011두4855).
    이미 다툴 수 없게 된 당초 세액까지 취소할 수 있는지는 `OriginalClosed`가 정한다. -/
def MayRaiseOriginalDefects (w : World) : Prop := Absorbed w

/-- [법리 absorption] 이미 흡수된 당초 처분의 취소를 구하는 부분은 심판대상이 아닌 처분을 다투는 것이어서 부적법하다. -/
def OriginalSuitMisdirected (w : World) : Prop := Absorbed w ∧ w.suitTargetsOriginal = some true

/-! ### 당초 세액을 더 다툴 수 있는가 -/

/-- 신고한 세액의 경정청구기간 만료일(국기법 제45조의2 제1항). 법정신고기한부터 2년, 2005. 7. 13. 개정
    (LEGALIZE_KR 법률 제7582호) 때 그 2년이 지나지 않았으면 3년, 2015. 1. 1.(법률 제12848호) 때 그 3년이 지나지
    않았으면 5년(각 부칙). 2001년 이후 신고기한에만 쓴다. 공휴일 순연은 하지 않는다. -/
def claimDeadline (f : Date) : Date :=
  if f + 20000 < 20050713 then f + 20000 else if f + 30000 < 20150101 then f + 30000 else f + 50000

/-- 증액경정 때 당초 신고분의 경정청구기간이 남아 있다. -/
inductive ClaimOpen (w : World) : Prop
  | byDeadline (f i : Date) : w.originalForm = some .taxReturn → w.filingDeadline = some f → 20010101 ≤ f →
      w.increaseOn = some i → i ≤ claimDeadline f → ClaimOpen w
  /-- [법리 claim_period_kept] 신고 뒤 결정·경정이 있어도 당초 신고분에는 3년의 경정청구기간이 남는다. 구 제45조의2 제1항(2007. 12. 31.
      법률 제8830호)의 '결정·경정이 있는 경우'의 단축은 증액된 부분에만 미친다(2012두12822). 당초 세액을 부과처분으로
      매긴 때만이다. 신고로 확정된 세액은 `byDeadline`, 경정청구 제도가 없던 지방세 신고납부는 불복기간만 본다.
      증액이 2006. 7. 13. 이후이고 기한부터 3년 안이면 신고기한은 2003. 7. 13. 이후라 2년이 아니라 3년 이상이 적용된다. -/
  | withinThreeYears (i : Date) : w.increaseOn = some i → 20060713 ≤ i →
      w.originalForm = some .assessment → w.returnFiled = some true → w.increaseWithinThreeYears = some true → ClaimOpen w

/-- 90일 전의 60일을 원문으로 확인한 구간의 시작일. 국세는 1976. 1. 1. 판 국세기본법 제61조①부터,
지방세는 1985. 1. 1. 시행(법률 제3757호) 구 지방세법 제58조①(뒤의 제73조①)부터 1998년까지의 판에서 확인했다
(그 사이 모든 판을 읽지는 않았다). 그 전 지방세는 30일인 판이 있고 어디까지인지 확인하지 않았다. -/
def appealVerifiedFrom : Option OriginalForm → Date
  | some .localSelfPayment => 19850101
  | _ => 19760101

/-- 1998. 11. 2. 전 처분의 불복기간. 외국에 주소를 둔 납세자는 90일이다(같은 조 괄호). -/
def oldAppealDays (w : World) : Nat := if w.residentAbroad = some true then 90 else 60

/-- 당초 처분(또는 앞선 경정)의 불복기간이 남아 있다. 불복기간은 90일(국기법 제61조·제68조, 구 지방세법 제73조). 90일은 1999. 1. 1. 시행
    때 종전 60일이 지나지 않은 처분, 곧 1998. 11. 2. 이후 처분부터다(법률 제5579호 부칙 제5조②, 지방세법 법률
    제5615호 부칙②). 그 전은 60일이다. 기간을 확인하지 못한 시기(`appealVerifiedFrom` 전)는 평가 전제
    `earlyAppealOpen`으로만 정해서, 남아 있다는 것도 지났다는 것도 규칙에서 나오지 않게 한다. -/
def AppealOpen (w : World) : Prop :=
  (w.originalForm = some .assessment ∨ w.originalForm = some .localSelfPayment) ∧
  ∃ o i, w.originalOn = some o ∧ w.increaseOn = some i ∧
    ((19981102 ≤ o ∧ dayNumber i ≤ dayNumber o + 90) ∨
      (appealVerifiedFrom w.originalForm ≤ o ∧ o < 19981102 ∧ dayNumber i ≤ dayNumber o + oldAppealDays w) ∨
      (o < appealVerifiedFrom w.originalForm ∧ w.earlyAppealOpen))

/-- [법리 open_original] 당초 세액은 불복기간과 경정청구기간이 모두 지나야 더 다툴 수 없고, 하나라도 남아 있으면 증액경정처분 소송에서
    당초 세액의 취소도 구할 수 있다(2011두4855, 2012두12822).
    불복기간이 지난 처분의 경정청구(지방세)는 2004년 당시 지방세법에 없다(수정신고만 있었다). -/
inductive OriginalCancellable (w : World) : Prop
  | claim : ClaimOpen w → OriginalCancellable w
  | appeal : AppealOpen w → OriginalCancellable w

/-- 당초 세액이 닫혔다: 불복하지 않은 채 불복기간이 지났고 경정청구도 할 수 없다.
    [법리 closed_original] 이렇게 확정된 당초 세액은 증액경정처분 소송에서 취소를 구할 수 없고, 증액된 세액을 한도로만 취소를
    구할 수 있다(구 국세기본법 제22조의2 제1항, 2008두22280, 2011두4855, 2018두57490). -/
inductive OriginalClosed (w : World) : Prop
  /-- 신고분: 처분이 없으므로 경정청구기간만 본다. -/
  | returned (f i : Date) : w.originalForm = some .taxReturn → w.filingDeadline = some f → 20010101 ≤ f →
      w.increaseOn = some i → claimDeadline f < i → OriginalClosed w
  /-- 지방세 신고납부: 신고납부한 때에 처분이 있었던 것으로 보므로(구 지방세법 제72조 제1항) 불복기간만 본다.
      [법리 local_applies] 국세기본법 제22조의2 제1항은 구 지방세법 제82조에 따라 지방세에도 준용된다(2008두22280). -/
  | localPaid (o i : Date) : w.originalForm = some .localSelfPayment → w.appealedOriginal = some false →
      w.originalOn = some o → w.increaseOn = some i → 19981102 ≤ o ∧ dayNumber o + 90 < dayNumber i → OriginalClosed w
  /-- 1998. 11. 2. 전의 지방세 신고납부. -/
  | localPaidBefore1999 (o i : Date) : w.originalForm = some .localSelfPayment → w.appealedOriginal = some false →
      w.originalOn = some o → w.increaseOn = some i →
      19850101 ≤ o ∧ o < 19981102 ∧ dayNumber o + oldAppealDays w < dayNumber i → OriginalClosed w
  /-- 앞선 부과처분분: 불복기간이 지났고, 법정신고기한부터 3년도 지났다. 결정·경정분의 경정청구기간은 당시
      불복기간과 같다(제45조의2 제1항, 2007. 12. 31. 법률 제8830호). 2015년부터는 청구기간이 5년일 수 있어
      "3년이 지남"은 2014년까지의 증액에만 쓴다(법률 제12848호 부칙 제7조). -/
  | assessed (o i : Date) : w.originalForm = some .assessment → w.appealedOriginal = some false →
      w.originalOn = some o → w.increaseOn = some i → 19981102 ≤ o ∧ dayNumber o + 90 < dayNumber i →
      w.increaseWithinThreeYears = some false → i < 20150101 → OriginalClosed w
  /-- 1998. 11. 2. 전의 앞선 부과처분분. -/
  | assessedBefore1999 (o i : Date) : w.originalForm = some .assessment → w.appealedOriginal = some false →
      w.originalOn = some o → w.increaseOn = some i →
      19760101 ≤ o ∧ o < 19981102 ∧ dayNumber o + oldAppealDays w < dayNumber i →
      w.increaseWithinThreeYears = some false → i < 20150101 → OriginalClosed w

/-- 닫힌 당초 세액은 취소를 구할 수 없고, 증액분도 모두 감액되어 취소를 구할 것이 남지 않는다. -/
def NothingLeftToCancel (w : World) : Prop :=
  OriginalClosed w ∧ ∃ a, w.increaseAmount = some a ∧ w.reductionAmount = some a

/-- [법리 closed_original] 닫힌 당초 세액이 있으면 그 처분으로 실제로 늘어난 세액을 한도로만 취소를 구할 수 있으므로, 취소를 구하는
    세액 가운데 그 한도를 넘는 부분은 부적법하다(2008두22280, 2018두57490).
    [법리 net_increase] 한 처분에서 증액과 감액이 함께 이루어졌으면 그 한도는 둘을 더하고 뺀 실제 증액분이다(2018두57490 s40·s41). -/
def ExcessOverNetBarred (w : World) : Prop :=
  OriginalClosed w ∧ ∃ c n, w.suitAmount = some c ∧ w.netIncrease = some n ∧ n < c

/-! ## 확정(제22조)과 고지 -/

/-- 정부의 결정으로 확정하는 국세가 원고에게 고지되었다. -/
inductive NoticedToPlaintiff (w : World) : Prop
  | named : w.noticeAddressee = some .named → NoticedToPlaintiff w
  /-- 구 상속세법 제25조의2 후단(1982. 12. 21. 법률 제3578호), 시행령 제19조 제2항: 상속세는 법정된 1인에 대한 통지가
      모두에게 미친다. -/
  | representative : w.tax = some .inheritance → w.noticedToRepresentative = some true →
      w.representativeQualifies = some true → NoticedToPlaintiff w

/-- [법리 taxpayer_notice] 부과과세 국세는 납세의무자에 대한 납세고지가 있어야 그에 대한 과세처분이 있다. 다른 사람의 이름 뒤에
    "외 N인"이라고만 적은 고지서는 나머지 사람을 납세의무자로 고지한 것이 아니다(78누143, 81누98, 83누534). -/
def ImposedOnPlaintiff (w : World) : Prop := NoticedToPlaintiff w

/-- 영업세는 신고·납부로 확정되지 않고 정부의 부과결정으로 확정되므로(영업세법 제29조, 국기법 제22조 제1항),
    그 결정을 다투는 이의신청은 결정일부터 60일 안이면 기간 안이다(국기법 제61조 제1항, 제66조).
    [법리 assessed_business_tax] (79누145) -/
def AssessmentChallengeTimely (w : World) : Prop :=
  w.tax = some .business ∧ ∃ d o, w.decidedOn = some d ∧ w.objectedOn = some o ∧ dayNumber o ≤ dayNumber d + 60

/-- [법리 full_notice_then_reduction] 당초 고지서에 과세표준·세율·산출근거 등을 모두 적었고 감액이 이미 낸 세액을 빼는 것뿐이면,
    감액경정 통지에 산출근거 등을 다시 적지 않아도 위법하지 않다(97누18479).
    [법리 original_survives_reduction] 당초 처분이 고지되었으면 감액경정의 통지가 어떻든 감액되고 남은 당초 처분은 유효하게
    존재한다(91누5662). -/
def RemainingOriginalStands (w : World) : Prop :=
  w.originalNoticeComplete = some true ∧ w.decreaseByCreditOnly = some true ∧ ∃ d, w.decreaseOn = some d

/-! ## 그 밖의 성립 -/

/-- 다툰 사유가 서는가. 소유자가 직접 쓰는지, 건물을 지을 수 있는지가 밝혀지지 않았으면 그 사유가 배척되었다고 보지 않는다.
    소유자가 직접 쓰지 않으면 시행규칙 제78조의3 제5호의 제조장이 아니고, 건물을 지을 수 있으면 제1호의 건축이 금지된 토지가 아니다. -/
def SurchargeDefenseHolds (w : World) : SurchargeDefense → Prop
  | .actualUse => w.inActualUse
  | .listedExclusion => w.inListedExclusion
  | .ownerWorkshop => w.ownerUsesDirectly ≠ some false
  | .buildingBanned => w.buildable ≠ some true

/-- 공한지는 지상정착물이 없고 사실상 사용하지 않는 대지이고(구 지방세법 시행령 제142조 제1항 제1호 (6)목), 건축금지가 풀린 날부터
    1년 6월이 지나지 않은 토지는 뺀다(시행규칙 제78조의3).
    [법리 accrual_automatic] 조세채무는 과세요건이 충족되면 과세관청이나 납세의무자의 행위 없이 당연히 성립하므로, 건축금지 해제 사실을
    알았는지는 요건이 아니다(83누43, 2008다84458).
    다른 요건(사실상 사용, 그 밖의 제외 토지, 건축금지)은 다툰 것만 본다. 다툰 사유는 모두 배척되어야 한다. -/
def PropertySurchargeArises (w : World) : Prop :=
  w.noStructure = some true ∧ w.exclusionLapsed = some true ∧ ∀ g ∈ w.surchargeRaised.getD [], ¬ SurchargeDefenseHolds w g

/-- 증여세는 증여로 재산을 취득하는 때 성립한다(제21조 제1항 제3호). 부동산은 등기일([법리] 88누8715).
    [법리 rescission_no_effect] 성립한 뒤의 합의해제는 이미 발생한 조세채권에 영향이 없다(87누607).
    주의: 뒤의 판결들(87누561, 90누8220, 91누12776, 91누10404)은 부과처분 전에 해제하고 말소등기까지 마치면 처음부터 증여가
    없었던 것으로 본다. 전원합의체로 바꾼 것은 아니지만 87누607의 사안(부과처분 전 해제)에서 결론이 갈린다.
    1993. 12. 31. 법률 제4662호는 신고기한 안의 합의해제에만 소급효를 인정했다(98두10738). 그래서 1994년 전의 해제에만 쓴다. -/
def GiftClaimSurvivesRescission (w : World) : Prop :=
  ∃ a r, w.acquiredOn = some a ∧ w.rescindedOn = some r ∧ a < r ∧ r < 19940101

/-- 부동산투기억제세는 중도금을 받은 때 과세요건이 완성되고(특별조치세법 제9조 제4항, 시행령 제19조), 1975. 1. 1.
    폐지 전에 성립한 것은 종전의 예에 따른다(폐지법률 부칙 제2항). 새 계약이 아니면 뒤에 대금이 지급되어도
    소득세법의 양도소득세를 부과할 수 없다. 대금이 지급되지 않으면 특별조치세법의 양도가 없었던 것이 된다.
    [법리 accrual_law] 부과는 성립 당시의 법률에 의한다(86누369, 90누7050).
    [법리 interim_payment_date] 양도시기는 중도금을 받은 날이다(81누417).
    [법리 later_payment_same_contract] 뒤의 대금 지급이 기존계약의 연장·수정이면 이미 성립한 과세요건에 적용할 법률을 바꾸지 않는다(86누369). -/
def CapitalGainsTaxInapplicable (w : World) : Prop :=
  ∃ d, w.interimPaidOn = some d ∧ d < 19750101 ∧ w.paidInFull = some true ∧ ¬ w.newContract

/-- 수시부과 국세는 수시부과 사유가 생긴 때 성립한다(제21조 제2항 제4호).
    [법리 special_surtax_settlement] 다만 양도소득에 대한 특별부가세(와 그 방위세)는 대금이 청산되어 소득이 확정되어야 한다(92누848). -/
def ProvisionallyAccrued (w : World) : Prop :=
  (∃ d, w.provisionalOn = some d) ∧ (w.specialSurtax = some true → w.balanceUnpaid = some false)

end VJK.NTS.Correction

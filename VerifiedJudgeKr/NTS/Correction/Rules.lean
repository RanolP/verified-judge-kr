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
  | listedExclusion   -- 시행령·시행규칙이 공한지에서 빼는 토지(직접 제조장 사용, 공장용 토지 등)다
  | buildingBanned    -- 법령으로 건축이나 그 용도에 따른 사용이 금지된 토지다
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
  plaintiffRole : Option Role        -- 다투는 사람의 지위
  selfDisposed : Option Nat          -- 다투는 법인이 스스로 소득처분한 금액
  removedAmount : Option Nat         -- 과세관청이 그 금액에서 뺀 금액
  addedAmount : Option Nat           -- 과세관청이 더한 금액
  -- 예정신고·확정신고와 징수
  preliminaryReturnOn : Option Date
  unpaidByPreliminaryDue : Option Bool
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
  firstShares : List String          -- 양도 주식 가운데 앞선 징수처분이 고지 대상으로 삼은 부분
  secondShares : List String         -- 뒤의 징수처분이 고지 대상으로 삼은 부분
  -- 사업양수
  comprehensiveTransfer : Option Bool  -- 사업에 관한 권리와 의무를 포괄하여 양수
  transferredOn : Option Date          -- 사업 양도일
  returnFiledOn : Option Date          -- 그 세액의 신고(예정신고 포함)일
  imposedOn : Option Date              -- 가산세 부과처분일
  paymentDueOn : Option Date           -- 납부고지에서 정한 납부기한
  -- 고지
  noticeNamesPlaintiff : Option Bool   -- 납세고지서가 원고를 납세의무자로 적었는가
  noticedToRepresentative : Option Bool -- 상속인 대표 등 1인에게 고지
  representativeQualifies : Option Bool -- 그 1인이 구 상속세법 시행령 제19조 제2항 각 호의 자인가
  originalNoticeComplete : Option Bool -- 당초 납세고지서에 과세표준·세율·세액·산출근거·납부기한을 모두 적었다
  decreaseOn : Option Date             -- 감액경정 통지일
  decidedOn : Option Date              -- 정부의 결정일
  objectedOn : Option Date             -- 이의신청일
  -- 그 밖의 과세요건
  exclusionLapsed : Option Bool        -- 건축금지 해제 뒤 1년 6월이 지났다
  interimPaidOn : Option Date          -- 계약금 외 중도금을 받은 날
  acquiredOn : Option Date             -- 증여 부동산의 소유권이전등기일
  rescindedOn : Option Date            -- 증여계약의 합의해제일
  provisionalOn : Option Date          -- 수시부과처분일
  balanceUnpaid : Option Bool          -- 그때 양도대금이 청산되지 않았다
  specialSurtax : Option Bool          -- 법인세 특별부가세나 그에 부가하는 방위세다
  paidInFull : Option Bool             -- 매매대금이 모두 지급되었다
  surchargeRaised : Option (List SurchargeDefense)  -- 공한지 중과에서 다툰 사유(none: 다투지 않음)
  goodFaithRaised : Option Bool        -- 실권 주장이 신의칙에 반한다는 다툼(none: 다투지 않음)
  -- 평가적 원시 술어(법원의 판단을 전제로 받는다)
  newContract : Prop                   -- 뒤의 화해·지급이 기존계약의 연장·수정을 넘는 새로운 계약이다
  restatesPriorRulings : Prop          -- 뒤에 제정한 통칙은 이미 표명한 예규를 종합·정리한 것이다
  withinProperTax : Prop               -- 앞서 고지한 세액이 정당한 세액 범위를 넘지 않는다
  assetsInsufficient : Prop            -- 양도인의 재산으로 충당해도 부족이 있다
  noticeVoid : Prop                    -- 소득금액변동통지에 당연무효 사유가 있다
  noticeRevoked : Prop                 -- 과세관청이 소득금액변동통지를 취소하거나 철회했다
  extinctionPleaBarred : Prop          -- 납세자의 실권 주장이 신의성실의 원칙에 반한다(국기법 제15조)
  inActualUse : Prop                   -- 그 대지를 사실상 사용하고 있다(일시적 사용이 아니다)
  inListedExclusion : Prop             -- 그 대지는 시행령·시행규칙이 공한지에서 빼는 토지다
  inBuildingBan : Prop                 -- 그 대지는 건축이나 용도에 따른 사용이 금지된 토지다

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
  plaintiffRole := none
  selfDisposed := none
  removedAmount := none
  addedAmount := none
  preliminaryReturnOn := none
  unpaidByPreliminaryDue := none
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
  firstShares := []
  secondShares := []
  comprehensiveTransfer := none
  transferredOn := none
  returnFiledOn := none
  imposedOn := none
  paymentDueOn := none
  noticeNamesPlaintiff := none
  noticedToRepresentative := none
  representativeQualifies := none
  originalNoticeComplete := none
  decreaseOn := none
  decidedOn := none
  objectedOn := none
  exclusionLapsed := none
  interimPaidOn := none
  acquiredOn := none
  rescindedOn := none
  provisionalOn := none
  balanceUnpaid := none
  specialSurtax := none
  paidInFull := none
  surchargeRaised := none
  goodFaithRaised := none
  newContract := False
  restatesPriorRulings := False
  withinProperTax := False
  assetsInsufficient := False
  noticeVoid := False
  noticeRevoked := False
  extinctionPleaBarred := False
  inActualUse := False
  inListedExclusion := False
  inBuildingBan := False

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
    [법리] 과세기간 도중 개정되면 그 과세기간 종료시의 법령이 납세의무의 범위를 정한다(2000두8608, 2005두50). -/
def NotRetroactive (w : World) : Prop := ∃ a e, Accrues w a ∧ w.amendedOn = some e ∧ e ≤ a

/-- [법리] 과세기간 진행 중에 표명된 해석을 그 과세기간 전체에 적용하는 것은 소급과세가 아니다(91누13670, 제21조 제1항 제1호).
    뒤에 제정한 통칙이 그 해석을 정리한 것일 때에 한한다. -/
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
    [법리] 개시 전의 원인이란 개시결정 전에 과세요건이 충족된 것이고, 납부기한은 법정납부기한이다(2010두27523 전합). -/
inductive PrePetitionClaim (w : World) : Prop
  | withheld (paid s : Date) : w.tax = some .withholding → w.paidBy = some paid → w.reorgStartedOn = some s →
      paid < s → specialDue paid < s → PrePetitionClaim w
  | vat (s : Date) : w.tax = some .vat → w.reorgStartedOn = some s → w.vatPeriods ≠ [] →
      (∀ p ∈ w.vatPeriods, vatPeriodEnd p < s ∧ vatDue p < s) → PrePetitionClaim w

/-- 계획이 인가되었다. 절차종결결정(채무자회생법 제283조)은 인가를 전제로 한다. -/
def PlanApproved (w : World) : Prop := (∃ d, w.planApprovedOn = some d) ∨ (∃ d, w.reorgClosedOn = some d)

/-- 신고하지 않은 정리·회생채권은 계획 인가로 실권·면책된다. 그 뒤에는 부과할 수 없다.
    실권 주장이 신의칙에 반한다는 다툼이 있으면 그 주장이 배척되어야 한다(국기법 제15조, 2003두8814). -/
def ClaimExtinguished (w : World) : Prop :=
  PrePetitionClaim w ∧ w.claimReported = some false ∧ PlanApproved w ∧
    (w.goodFaithRaised = some true → ¬ w.extinctionPleaBarred)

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

/-- [법리] 통지가 받는 자의 납세의무를 성립·확정시키면 항고소송의 대상인 처분이다(2002두1878 전합).
    귀속자의 납세의무는 통지와 상관없이 성립하므로 귀속자에 대한 통지는 처분이 아니다(2011두14227). -/
def NoticeIsDisposition (w : World) : Prop :=
  w.disposedAsIncome = some true ∧ ∃ r, w.noticeTo = some r ∧ accrualEvent r = .noticeReceipt

/-- [법리] 귀속자의 납세의무는 법인에 대한 통지와 상관없이 과세기간 종료시에 성립한다(2004두4604, 2004두9944, 2006두187). -/
def RecipientAccruesAtPeriodEnd (w : World) : Prop :=
  w.disposedAsIncome = some true ∧ ∃ r, w.plaintiffRole = some r ∧ r = .recipient ∧ accrualEvent r = .periodEnd

/-- [법리] 통지가 있어야 원천징수의무가 성립·확정되고, 통지를 취소하거나 철회한 뒤 새 통지 없이는 징수처분을 할 수 없다
    (2006두3803). 금액을 0으로 정정한 통지가 취소·철회인지는 이 규칙이 정하지 않는다. -/
def CollectionWithoutNotice (w : World) : Prop :=
  w.disposedAsIncome = some true ∧ w.noticeRevoked ∧ (∃ c, w.collectionOn = some c) ∧
    w.renoticedBeforeCollection = some false

/-- [법리] 법인이 스스로 한 소득처분을 과세관청이 경정해 전체 금액이 줄면 그 통지의 취소를 구할 이익이 없다(2009두5510). -/
def NoInterestInReducedNotice (w : World) : Prop :=
  ∃ s r a, w.selfDisposed = some s ∧ w.removedAmount = some r ∧ w.addedAmount = some a ∧ r ≤ s ∧ s - r + a < s

/-- 통지로 확정된 원천징수세액의 납세고지는 징수처분이다. -/
def FixedByNotice (w : World) : Prop :=
  w.disposedAsIncome = some true ∧ w.noticeTo = some .withholder ∧ ∃ n c, w.noticedOn = some n ∧
    w.collectionOn = some c ∧ n < c

/-- [법리] 통지에 당연무효 사유가 없으면 그 하자는 징수처분에 승계되지 않아, 징수처분 소송에서 통지로 확정된
    납세의무를 다툴 수 없다(2009두14439). -/
def NoticeDefectNotInherited (w : World) : Prop := FixedByNotice w ∧ ¬ w.noticeVoid

/-! ## 신고와 징수 (소득세법 제116조 제1항) -/

/-- 예정신고납부세액을 예정신고기한까지 내지 않으면 징수한다(소득세법(2007. 12. 31. 법률 제8825호) 제116조 제1항 후단).
    [법리] 확정신고기한 전이라도 징수할 수 있다(2009두22850). -/
def PreliminaryCollectible (w : World) : Prop :=
  w.tax = some .capitalGains ∧ (∃ d, w.preliminaryReturnOn = some d) ∧ w.unpaidByPreliminaryDue = some true

/-- [법리] 예정신고와 과세표준·산출세액이 같은 확정신고는 같은 내용의 신고이고, 예정신고에 기초한 징수처분은
    효력을 잃지 않는다(2009두22850). -/
def PreliminarySurvives (w : World) : Prop :=
  w.tax = some .capitalGains ∧ ∃ b t, w.preliminaryBase = some b ∧ w.finalBase = some b ∧ w.preliminaryTax = some t ∧ w.finalTax = some t

/-! ## 사업양수인의 제2차 납세의무 (국세기본법(2007. 7. 19. 법률 제8521호) 제41조) -/

/-- 그 항목이 확정되었거나 발생한 날이 양도일 이전이다. -/
inductive FixedByTransfer (w : World) (t : Date) : Item → Prop
  /-- 제22조, 구 시행령 제10조의2 제1호: 부가가치세는 신고하는 때. [법리] 예정신고도 신고다(2010두3428). -/
  | vat (d : Date) : w.returnFiledOn = some d → d ≤ t → FixedByTransfer w t .vatPrincipal
  /-- [법리] 납부불성실가산세는 부과처분이 있어야 확정된다(2010두3428). -/
  | penalty (d : Date) : w.imposedOn = some d → d ≤ t → FixedByTransfer w t .unpaidPenalty
  /-- 국세징수법 제21조·제22조: 가산금은 납부기한이 지나야 발생한다. -/
  | surcharge (d : Date) : w.paymentDueOn = some d → d < t → FixedByTransfer w t .surcharge

/-- 제41조 제1항의 시기·승계 요건. 부족액 요건과 양수재산 한도는 따로다. -/
def InTransfereeScope (w : World) (i : Item) : Prop :=
  w.comprehensiveTransfer = some true ∧ ∃ t, w.transferredOn = some t ∧ FixedByTransfer w t i

/-- 제2차 납세의무: 시기·승계 요건과 양도인 재산의 부족. -/
def TransfereeLiable (w : World) (i : Item) : Prop := InTransfereeScope w i ∧ w.assetsInsufficient

/-! ## 경정의 효력 (구 제22조의2, 2002. 12. 18. 법률 제6782호 신설, 부칙: 시행 후 최초로 경정하는 분부터) -/

/-- [법리] 증액경정이 있으면 당초 신고·결정은 흡수되어 증액경정처분만이 심판대상이다. 구 제22조의2 시행 뒤에도 같다
    (2006두17390, 2008두17134). -/
def Absorbed (w : World) : Prop := w.increaseMade = some true

/-- 흡수되므로 당초 신고·결정의 위법사유도 증액경정처분 소송에서 주장할 수 있다. [법리] (2006두17390) -/
def MayRaiseOriginalDefects (w : World) : Prop := Absorbed w

/-- 이미 흡수된 당초 처분의 취소를 구한다. -/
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
  /-- [법리] 신고 뒤 결정·경정이 있어도 당초 신고분에는 3년의 경정청구기간이 남는다. 구 제45조의2 제1항(2007. 12. 31.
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

/-- [법리] 당초 세액은 불복기간과 경정청구기간이 모두 지나야 더 다툴 수 없다(2011두4855, 2012두12822).
    불복기간이 지난 처분의 경정청구(지방세)는 2004년 당시 지방세법에 없다(수정신고만 있었다). -/
inductive OriginalCancellable (w : World) : Prop
  | claim : ClaimOpen w → OriginalCancellable w
  | appeal : AppealOpen w → OriginalCancellable w

/-- 당초 세액이 닫혔다: 불복하지 않은 채 불복기간이 지났고 경정청구도 할 수 없다. -/
inductive OriginalClosed (w : World) : Prop
  /-- 신고분: 처분이 없으므로 경정청구기간만 본다. -/
  | returned (f i : Date) : w.originalForm = some .taxReturn → w.filingDeadline = some f → 20010101 ≤ f →
      w.increaseOn = some i → claimDeadline f < i → OriginalClosed w
  /-- 지방세 신고납부: 불복기간만 본다. -/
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

/-- 닫힌 당초 세액이 있고 이번 처분에 감액이 섞여 있으면, 증액분에서 감액분을 뺀 한도를 넘는 부분은 다툴 수 없다.
    [법리] (2018두57490이 2010두9808을 들어 적은 증액 한도 법리) -/
def ExcessOverNetBarred (w : World) : Prop :=
  OriginalClosed w ∧ ∃ a r, w.increaseAmount = some a ∧ w.reductionAmount = some r ∧ 0 < r ∧ r ≤ a

/-! ## 확정(제22조)과 고지 -/

/-- 정부의 결정으로 확정하는 국세가 원고에게 고지되었다. -/
inductive NoticedToPlaintiff (w : World) : Prop
  | named : w.noticeNamesPlaintiff = some true → NoticedToPlaintiff w
  /-- 구 상속세법 제25조의2 후단(1982. 12. 21. 법률 제3578호), 시행령 제19조 제2항: 상속세는 법정된 1인에 대한 통지가
      모두에게 미친다. -/
  | representative : w.tax = some .inheritance → w.noticedToRepresentative = some true →
      w.representativeQualifies = some true → NoticedToPlaintiff w

/-- [법리] 부과과세 국세는 납세의무자에 대한 납세고지가 있어야 그에 대한 과세처분이 있다(78누143). -/
def ImposedOnPlaintiff (w : World) : Prop := NoticedToPlaintiff w

/-- 영업세는 신고·납부로 확정되지 않고 정부의 부과결정으로 확정되므로(영업세법 제29조, 국기법 제22조 제1항),
    그 결정을 다투는 이의신청은 결정일부터 60일 안이면 기간 안이다(국기법 제61조 제1항, 제66조). [법리] (79누145) -/
def AssessmentChallengeTimely (w : World) : Prop :=
  w.tax = some .business ∧ ∃ d o, w.decidedOn = some d ∧ w.objectedOn = some o ∧ dayNumber o ≤ dayNumber d + 60

/-- [법리] 당초 고지서에 필요한 사항을 모두 적었으면 감액경정 통지에 다시 적지 않아도 위법하지 않고, 취소대상은
    감액되고 남은 당초 처분이다(97누18479). -/
def RemainingOriginalStands (w : World) : Prop :=
  w.originalNoticeComplete = some true ∧ ∃ d, w.decreaseOn = some d

/-! ## 그 밖의 성립 -/

def SurchargeDefenseHolds (w : World) : SurchargeDefense → Prop
  | .actualUse => w.inActualUse
  | .listedExclusion => w.inListedExclusion
  | .buildingBanned => w.inBuildingBan

/-- [법리] 조세채무는 과세요건이 충족되면 당연히 성립한다. 건축금지 해제 사실을 알았는지는 요건이 아니다(83누43).
    공한지 중과의 다른 요건(사실상 사용, 그 밖의 제외 토지, 건축금지)은 다툰 것만 본다. 다툰 사유는 모두 배척되어야 한다. -/
def PropertySurchargeArises (w : World) : Prop :=
  w.exclusionLapsed = some true ∧ ∀ g ∈ w.surchargeRaised.getD [], ¬ SurchargeDefenseHolds w g

/-- 증여세는 증여로 재산을 취득하는 때 성립한다(제21조 제1항 제3호). 부동산은 등기일([법리] 88누8715).
    [법리] 성립한 뒤의 합의해제는 이미 발생한 조세채권에 영향이 없다(87누607). -/
def GiftClaimSurvivesRescission (w : World) : Prop :=
  ∃ a r, w.acquiredOn = some a ∧ w.rescindedOn = some r ∧ a < r

/-- 부동산투기억제세는 중도금을 받은 때 과세요건이 완성되고(특별조치세법 제9조 제4항, 시행령 제19조), 1975. 1. 1.
    폐지 전에 성립한 것은 종전의 예에 따른다(폐지법률 부칙 제2항). 새 계약이 아니면 뒤에 대금이 지급되어도
    소득세법의 양도소득세를 부과할 수 없다. 대금이 지급되지 않으면 특별조치세법의 양도가 없었던 것이 된다.
    [법리] 부과는 성립 당시의 법률에 의한다(86누369). -/
def CapitalGainsTaxInapplicable (w : World) : Prop :=
  ∃ d, w.interimPaidOn = some d ∧ d < 19750101 ∧ w.paidInFull = some true ∧ ¬ w.newContract

/-- 수시부과 국세는 수시부과 사유가 생긴 때 성립한다(제21조 제2항 제4호).
    [법리] 다만 양도소득에 대한 특별부가세(와 그 방위세)는 대금이 청산되어 소득이 확정되어야 한다(92누848). -/
def ProvisionallyAccrued (w : World) : Prop :=
  (∃ d, w.provisionalOn = some d) ∧ (w.specialSurtax = some true → w.balanceUnpaid = some false)

end VJK.NTS.Correction

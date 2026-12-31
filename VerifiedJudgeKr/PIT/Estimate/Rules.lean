import VerifiedJudgeKr.Basic

/-!
# 추계과세의 요건과 방법: 명제 규칙

소득세법 제80조 제3항·시행령 제143조·제144조, 법인세법 제66조 제3항·시행령 제104조와 그 구법
(구 소득세법 제119조·제120조, 구 시행령 제169조, 구 법인세법 제32조, 구 시행령 제93조·제94조).
조문 원문은 싣지 않는다. 참조는 `docs/pit80/rules.json`의 `statutes`에 있다.

1. **원자 사실**(`World`의 `Bool` 필드): 판결문의 인정사실 문장이 직접 말하는 것만.
   "실액을 계산할 수 있다/없다", "합리성이 없다"는 결론이나 그 정의라서 입력으로 받지 않는다.
   평가적 술어(`Prop` 필드)는 `futilityNotShown` 하나이며 `Assessments`에만 쓴다.
2. **법령 규칙**(`def`): 조문을 옮긴 명제. 판례에서 온 것은 `[법리]`로 표시한다.

각 규칙은 그 이름의 사정이 있다는 충분조건이다. 적지 않은 예외는 주석과 `rules_notes.md`에 있다.
사람 검토 전이다.
-/

namespace VJK.PIT.Estimate

/-- 표준소득률표의 업종 설명에 적힌 말과 납세자가 하는 일. 말 그대로만 적는다(비슷한지는 적지 않는다). -/
inductive Trade
  | naming          -- 작명
  | physiognomy     -- 관상
  | divination      -- 점술
  | shaman          -- 무당
  | fateReading     -- 운명감정원
  | geomancy        -- 지관(풍수)
  | other
  deriving Repr, DecidableEq

structure World where
  -- 장부·증빙의 상태
  booksDestroyed : Bool          -- 장부·증빙이 버려지거나 멸실되었다
  nothingSubmitted : Bool        -- 장부·증빙을 (끝까지) 내지 않았다
  evidenceFabricated : Bool      -- 허위 증빙자료를 만들어 냈다
  evidenceLost : Bool            -- 관련 증빙자료가 많이 사라져 없다
  booksFoundDefective : Bool     -- 장부·증빙의 내용이 미비 또는 허위라는 원심 인정
  completeDocuments : Bool       -- 거래 계약서·영수증 등 다른 증빙을 빠짐없이 갖고 있다
  revenueDocumented : Bool       -- 허위가 아닌 계약서 등 수입금액 증빙을 냈다
  -- 조사와 결정의 방법
  writtenReview : Bool           -- 서면조사결정이 있었다(구 법 제119조)
  omittedNeverReported : Bool    -- 그 수입금액은 신고에 처음부터 들어 있지 않았다
  revenueByAudit : Bool          -- 누락 수입금액을 실지조사 자료로 확인했다
  expensesByAudit : Bool         -- 대응 필요경비를 실지조사로 인정했다
  extraExpenseUnproven : Bool    -- 따로 지출한 비용을 인정할 증빙·증명이 없다
  revenueFromAccounts : Bool     -- 예금계좌 입금액으로 수입금액을 정했다
  depositsAdmitted : Bool        -- 납세자가 그 입금액을 인정한다(거래처 입금)
  noOtherIncomeSource : Bool     -- 그 일 말고는 별다른 수입원이 없다
  groundUndisputed : Bool        -- 납세자가 추계결정한 점은 다투지 않는다고 진술했다
  vatBaseByPeer : Bool           -- 영업세 과세표준을 동업자권형 등으로 결정했다
  sameObjectPartActual : Bool    -- 한 과세목적물의 일부는 실지조사로 정했다
  sameObjectPartEstimated : Bool -- 같은 과세목적물의 다른 일부는 추계로 정해 합쳤다
  estimated : Bool               -- 추계조사로 결정했다
  submittedForReview : Bool      -- 납세자가 장부·증빙을 제시·비치했다
  noDefectPointedOut : Bool      -- 부당성 지적·새 자료 요구 없이 추계했다
  booksNotExamined : Bool        -- 비치 장부로 필요경비를 계산해 보지 않았다
  usedPeer : Bool                -- 동업자권형으로 추계했다
  peerBasisUnproven : Bool       -- 비교 동업자 금액이 실지조사 등으로 산정됐다는 주장·증명이 없다
  rateOnlyToPunish : Bool        -- 적용한 율이 실액과 무관하게 응징 목적으로만 정해졌다
  usedStandardRate : Bool        -- 법인 표준소득률 방법으로 추계했다
  fxGainsAdded : Bool            -- 추계 과세표준에 외환차익·외화환산이익을 더했다
  usedStandardExpense : Bool     -- 기준경비율 방법으로 추계했다
  acquisitionTaxExcluded : Bool  -- 매입 부지의 취득세·등록세를 매입비용에서 뺐다
  residentialOfficetel : Bool    -- 분양한 것이 주거용 오피스텔이다
  nonResidentialRate : Bool      -- 비주거용 건물 업종의 경비율을 적용했다
  /-- [평가] 부당성을 지적하고 새 자료를 받아 실지조사를 하더라도 결정할 수 없음이 명백하다는 사정이 인정되지 않았다.
  추계의 필요는 과세관청이 증명하므로(84누49) "명백하지 않다"가 아니라 "인정되지 않았다"를 받는다. -/
  futilityNotShown : Prop := False
  -- 2027-01 규칙 추가에서 더한 것
  highRateUsed : Bool := false          -- 소득표준율의 기본율보다 높은 율(차등율)로 추계했다
  highRateOnlyForNoBooks : Bool := false -- 높은 율을 쓴 이유가 장부·증빙 미비나 그로 인한 계속 추계(실사기피자 분류)뿐이다
  /-- [평가] 그 높은 율이 납세자의 소득실액을 반영한다고 볼 다른 자료가 없다. 추계방법의 합리성은 과세관청이 증명한다. -/
  noOtherSupport : Prop := False
  revenueByConfirmation : Bool := false -- 누락 수입금액을 납세자가 낸 확인서·명세서에 적힌 금액으로 정했다
  confirmationItemized : Bool := false  -- 그 확인서 등이 월별 금액처럼 구체적인 내용을 적었다
  confirmationOwn : Bool := false       -- 납세자 스스로 작성했다(의사에 반해 강제로 작성된 것이 아니다)
  categoryRateUsed : Bool := false      -- 어떤 업종의 표준소득률을 그 납세자의 수입에 곱했다
  rateText : List Trade := []           -- 그 업종 표준소득률의 적용 범위로 표준소득률표가 적은 말
  trade : Option Trade := none          -- 납세자가 수입을 얻은 일

def World.base : World :=
  { booksDestroyed := false, nothingSubmitted := false, evidenceFabricated := false, evidenceLost := false,
    booksFoundDefective := false, completeDocuments := false, revenueDocumented := false,
    writtenReview := false, omittedNeverReported := false, revenueByAudit := false, expensesByAudit := false,
    extraExpenseUnproven := false, revenueFromAccounts := false, depositsAdmitted := false,
    noOtherIncomeSource := false, groundUndisputed := false, vatBaseByPeer := false,
    sameObjectPartActual := false, sameObjectPartEstimated := false, estimated := false,
    submittedForReview := false, noDefectPointedOut := false, booksNotExamined := false, usedPeer := false,
    peerBasisUnproven := false, rateOnlyToPunish := false, usedStandardRate := false, fxGainsAdded := false,
    usedStandardExpense := false, acquisitionTaxExcluded := false, residentialOfficetel := false,
    nonResidentialRate := false }

/-! ## 추계를 지지하는 규칙 -/

/-- 필요한 장부·증빙이 없거나 허위다(시행령 제143조 제1항 제1호, 구 제169조 제1항 제1호, 법인세법 시행령
    제104조 제1항 제1호의 첫 갈래). "없는 때"만 옮겼다. "중요한 부분이 미비 또는 허위"는 평가 요건이라 두지 않았다
    (일부 미비·불일치만으로는 여기에 들지 않는다: 83누444, 87누537).
    제2호·제3호(시설규모·조업상황에 비추어 허위)는 옮긴 판결에 쟁점이 없어 두지 않았다. -/
def NoBooks (w : World) : Prop :=
  w.booksDestroyed = true ∨ w.nothingSubmitted = true

/-- [법리] 서면조사결정 뒤에도 수입금액이 처음부터 탈루되었으면 경정할 수 있고(90누10445), 장부가 없으면 추계한다. -/
def EstimateAfterReview (w : World) : Prop :=
  w.writtenReview = true ∧ w.omittedNeverReported = true ∧ NoBooks w

/-- [법리] 실지조사로 누락수입을 밝혔으면, 대응 경비를 실지조사로 인정했거나 따로 지출한 비용의 증명이 없는 한
    그 경비만 추계하지 않는다(85누1004, 96누14418, 2000두9526). -/
def NoExpenseEstimate (w : World) : Prop :=
  w.revenueByAudit = true ∧ (w.expensesByAudit = true ∨ w.extraExpenseUnproven = true)

/-- 서면조사결정 뒤의 실지조사 경정(2001두4399). -/
def ActualAfterReview (w : World) : Prop :=
  w.writtenReview = true ∧ w.omittedNeverReported = true ∧ NoExpenseEstimate w

/-- [법리] 예금계좌 입금액 조사는 적법한 실지조사방법이다(97누9895). 입금이 수입이라는 점은 납세자의 인정이나
    다른 수입원이 없다는 사정으로 받친다. -/
def AccountAudit (w : World) : Prop :=
  w.revenueFromAccounts = true ∧ (w.depositsAdmitted = true ∨ w.noOtherIncomeSource = true)

def AccountAuditNoEstimate (w : World) : Prop := AccountAudit w ∧ NoExpenseEstimate w

/-- 영업세 과세표준을 동업자권형 등으로 정했으면 법인세 과세표준도 추계결정한다
    (구 법인세법 시행령 제94조 제1항 제2호, 제93조 제2항). -/
def CorpFollowsVat (w : World) : Prop := w.booksFoundDefective = true ∧ w.vatBaseByPeer = true

/-- [법리] 납세자가 스스로 작성하고 구체적인 내용이 든 확인서는 장부·증빙에 갈음하는 자료이고(96누14227, 92누1438),
    객관적인 방법이면 실지조사에 방법상 제한이 없다(97누9895). 그래서 그 확인서에 적힌 금액으로 수입금액을 정한 것은
    실지조사결정이다. 강제로 작성되었거나 내용이 미비한 확인서는 들지 않는다. -/
def ConfirmationAudit (w : World) : Prop :=
  w.revenueByConfirmation = true ∧ w.confirmationItemized = true ∧ w.confirmationOwn = true

/-! ## 처분을 지지하지 않는 규칙 -/

/-- [법리] 장부·증빙이 미비하거나 계속 추계결정을 받았다는 사실만으로는 기본율보다 높은 율로 추계한 것이 합리적이라고
    할 수 없다. 합리성은 과세관청이 증명하므로, 그 율이 소득실액을 반영한다고 볼 다른 자료가 없으면 위법하다
    (81누286, 83누163, 83누368. 위장소득자에 관한 82누36, 82누39도 같은 취지). -/
def HighRateUnsupported (w : World) : Prop :=
  w.highRateUsed = true ∧ w.highRateOnlyForNoBooks = true ∧ w.noOtherSupport

/-- [법리] 업종별 표준소득률은 세율과 비슷한 기능을 하고 정해진 절차로 결정되므로 문언 그대로 엄격하게 해석한다(2003두14284).
    표준소득률표가 그 업종의 범위로 적은 말에 들지 않는 일에는 그 율을 적용할 수 없다. 한국표준산업분류에서 같은
    업종이거나 비슷하다는 것은 이유가 되지 않는다. -/
def RateBeyondText (w : World) : Prop :=
  w.categoryRateUsed = true ∧ w.rateText ≠ [] ∧ ∃ x, w.trade = some x ∧ x ∉ w.rateText

/-- [법리] 단일 과세목적물에 실지조사와 추계를 섞을 수 없다(78누381, 84누216). -/
def Mixed (w : World) : Prop := w.sameObjectPartActual = true ∧ w.sameObjectPartEstimated = true

/-- [법리] 제시한 장부·증빙의 부당성을 지적해 새 자료를 받거나, 비치 장부를 조사해 보지 않고 추계할 수 없다
    (83누528, 84누788). 다만 그 절차를 밟아도 결정할 수 없음이 명백하면 생략해도 위법하지 않다(94누15202). -/
def ProcedureSkipped (w : World) : Prop :=
  w.estimated = true ∧ w.submittedForReview = true ∧ (w.noDefectPointedOut = true ∨ w.booksNotExamined = true) ∧
    w.futilityNotShown

/-- [법리] 장부가 없어도 다른 증빙으로 소득을 계산할 수 있으면 실지조사해야 한다(80누433). 여기서는 증빙이
    빠짐없이 있는 경우만 옮겼다. -/
def DocumentsSuffice (w : World) : Prop := w.estimated = true ∧ w.completeDocuments = true

/-- [법리] 동업자권형의 비교 금액은 정확한 장부에 따른 실액이어야 하고, 그 증명책임은 과세관청에 있다(83누37). -/
def PeerUnverified (w : World) : Prop := w.usedPeer = true ∧ w.peerBasisUnproven = true

/-- 수입금액을 증빙으로 잡을 수 있으면 총수입금액에 소득표준율을 곱하는 방법이 먼저고 동업자권형은 보충이다
    (구 소득세법 시행령 제169조 제2항, 80누29). -/
def PeerWhenDocumented (w : World) : Prop := w.usedPeer = true ∧ w.revenueDocumented = true

/-- 법인 표준소득률 방법에는 외환차익 등을 더할 근거가 없다(1999~2001 사업연도의 구 법인세법 시행령
    제104조 제2항 제1호). 사업외수익을 더하는 제③항은 대통령령 제23589호(2012. 2. 2.)부터다. 표준소득률
    방법은 2001년까지 개시한 사업연도에만 있으므로 `usedStandardRate`가 곧 그 전이라는 경계다. -/
def UnauthorizedAddition (w : World) : Prop := w.usedStandardRate = true ∧ w.fxGainsAdded = true

/-- [법리] 기준경비율 방법의 매입비용에는 취득세·등록세가 든다(2007두3107, 시행령 제143조 제3항 제1호). -/
def IncidentalCostOmitted (w : World) : Prop := w.usedStandardExpense = true ∧ w.acquisitionTaxExcluded = true

/-- [법리] 주거용 오피스텔은 '주거용 건물'이다(2024두42963). -/
def ResidentialMisclassified (w : World) : Prop :=
  w.residentialOfficetel = true ∧ w.nonResidentialRate = true

end VJK.PIT.Estimate

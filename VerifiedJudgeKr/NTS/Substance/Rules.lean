import VerifiedJudgeKr.Basic

/-!
# 실질과세 (국세기본법 제14조) — 문장 대장용 어휘와 규칙

조문: `data/statutes/국세기본법/법률/제14조/`, 버전표 `docs/nts14/versions.md`. 설계 이유 `docs/nts14/rules_notes.md`.

`World`의 값 필드는 원자 사실만 담는다. 평가적 판단은 `Prop` 필드이고 판례 쪽에서 `assessments`로만 쓴다.
`[법리]`는 판결문이 일반 법리로 적은 것이다.
-/

namespace VJK.NTS.Substance

/-- 쟁점에 나오는 사람. `holder`: 명의자·형식상 당사자, `behind`: 실질 주체로 지목된 사람, `third`: 그 밖. -/
inductive Actor | holder | behind | third
  deriving Repr, DecidableEq

structure World where
  -- 원자 사실
  date : Option Date := none              -- 거래·취득·지급일(판결문에 적힌 것)
  funded : List Actor := []               -- 자금·대금을 낸 사람
  managed : List Actor := []              -- 취득·관리·처분 업무를 실제 한 사람
  operated : List Actor := []             -- 사업·업무를 실제 수행한 사람
  received : List Actor := []             -- 대가·수익을 받은 사람
  titled : List Actor := []               -- 명의(등기·등록·명부·신고·계약 당사자)를 가진 사람
  holderNoStaff : Bool := false           -- 명의자에게 인적 조직·물적 시설이 없다
  holderCapital : Option Won := none
  nameAgreement : Bool := false           -- 명의신탁·명의사용 약정이 있다
  patentAttorneys : List Actor := []     -- 변리사인 사람
  estimatedAssessment : Bool := false     -- 법인세 과세표준을 추계조사·결정 방법으로 산정했다
  registeredCEO : List Actor := []       -- 법인등기부상 대표이사
  bonusShareFromRetained : Bool := false  -- 이익잉여금 자본전입으로 무상주가 배정되었다
  allottedProRata : Bool := false         -- 무상주가 명의수탁 주식 수에 비례해 배정되었다
  familyRegisteredPct : Option Nat := none  -- 주주명부상 본인·특수관계인 명의 지분율(%)
  nomineeTitledPct : Option Nat := none     -- 명의를 빌려준 사람 앞으로 된 지분율(%)
  reacquiredPct : Option Nat := none        -- 다시 과점주주가 된 때의 지분율(%)
  earlierDate : Option Date := none          -- 먼저 과점주주가 된 날
  disposedWithoutConsent : Bool := false     -- 명의수탁자가 신탁자의 위임·승낙 없이 임의로 처분했다
  recoveredByLitigation : Bool := false  -- 신탁자가 소송·강제집행 절차를 거쳐 대가 상당액을 받았다
  recoveryDate : Option Date := none     -- 그 절차에서 돈을 받은 날(판결문에 적힌 것)
  settlementDate : Option Date := none   -- 그 소송에서 조정이 성립한 날
  disposed : List Actor := []            -- 처분(매각·양도)을 실제 한 사람
  listedWithoutConsent : List Actor := [] -- 남이 승낙 없이 임의로 명부에 올린 사람
  noConsideration : Bool := false         -- 이전하면서 대가·이익을 받은 바 없다
  soldAsPropertyManager : List Actor := [] -- 남의 재산의 관리인으로 법원 허가를 받아 판 사람
  auctioned : Bool := false               -- 재산이 임의경매로 경락되고 대금이 납부됐다
  paidInFullBeforeDeath : Bool := false   -- 피상속인이 사망 전에 판 재산의 잔금까지 받았다
  filedInHolderName : Bool := false  -- 확정·예정신고와 납부를 명의자 이름으로 했다
  assessedGain : Option Won := none       -- 처분이 기준시가·시가표준액으로 산정한 양도차익
  actualTransferPrice : Option Won := none -- 법원이 확정한 실지양도가액
  owned : List Actor := []               -- 법원이 소유자라고 한 사람(명의와 구별)
  rescissionDate : Option Date := none    -- 명의자의 취득 원인 계약이 그 상대방(`behind`)과 합의해제된 날
  auctionPaidDate : Option Date := none   -- 경락대금이 완납된 날
  exchanged : Bool := false               -- 교환으로 넘겼다
  taxed : Option Actor := none            -- 다툰 처분이 과세한 사람(특정인의 납세의무를 말하는 규칙은 이 값을 요구한다)
  issuedBonds : List Actor := []          -- 자기 명의로 사채를 발행하고 원리금 지급을 약정한 사람
  lentToRelated : List Actor := []        -- 특수관계인에게 자금을 대여한 사람
  inherited : Bool := false               -- 상속인이 그 재산을 상속했다
  deemedGiftToThirdTaxed : Bool := false  -- 상속인이 넘긴 명의를 받은 제3자에게 증여의제 증여세가 확정됐다
  coOwned : Bool := false                 -- 둘 이상이 그 자산을 공유하기로 하고 공유지분등기를 마쳤다
  holderSharePct : Option Nat := none     -- 명의자의 공유지분(%)
  holderFundedPct : Option Nat := none    -- 명의자가 낸 취득 자금의 비율(%)
  soldOwn : List Actor := []              -- 남의 이름으로 등기된 재산을 자기가 매도인이 되어 제3자에게 판 사람(대리인·관리인으로 판 사람은 넣지 않는다)
  actualRecipient : Option Actor := none  -- 사외로 나간 금액이 실제로 귀속된 사람
  agreedNomineeInvoice : Bool := false    -- 실제 시공자가 명의자의 면허를 빌려 시공하고 세금계산서는 명의자 이름으로 주기로 공급받는 자도 함께 약정했고, 그에 따라 교부받았다
  contractMonthsBeforeDeath : Option Nat := none -- 피상속인이 그 재산을 팔기로 계약한 때가 사망 몇 달 전인가(넘는 날은 버린다)
  special : Option Bool := none           -- 판례 법리가 "특별한 사정이 없는 한"으로 남겨 둔 사정이 있다
  -- 평가적 원시 술어
  holderIncapable : Prop                  -- 명의자가 지배·관리할 능력이 없다
  behindControls : Prop                   -- 배후자가 지배권 등으로 실질적으로 지배·관리한다
  avoidanceGap : Prop                     -- 괴리가 조세회피 목적에서 비롯되었다
  sham : Prop                             -- 그 거래·계약이 가장행위다
  unfairBenefit : Prop                    -- 세법의 혜택을 부당하게 받기 위한 것이다
  recipientAtFault : Prop                 -- 공급받는 자가 명의상 공급자임을 알았거나 모른 데 과실이 있다
  recoveryTookLong : Prop                 -- 그 회수가 상당한 시간이 지난 뒤였다

def World.base : World :=
  { holderIncapable := False, behindControls := False, avoidanceGap := False, sham := False,
    unfairBenefit := False, recipientAtFault := False,
    recoveryTookLong := False }

/-- [법리] 2008두8499 전원합의체(2012. 1. 19.): 국세기본법 §14①의 귀속을 명의자 아닌 지배·관리자에게 돌리는 요건. -/
def ControlDoctrine (w : World) : Prop := w.holderIncapable ∧ w.behindControls ∧ w.avoidanceGap

/-- [법리 license_income] 2001두7855: 구 변리사법(2000. 1. 28. 법률 제6225호 개정 전)에는 법인 형태의 변리사업무 수행 근거가 없으므로, 변리사가 수행한 업무의 소득은 법인 명의여도 변리사 개인에게 귀속된다(국세기본법 §14①).
    날짜 조건은 개정법 공포일 전으로 좁게 잡았다. -/
def PatentIncomeToIndividual (w : World) : Prop :=
  (∃ d, w.date = some d ∧ d < 20000128) ∧ .behind ∈ w.patentAttorneys ∧ .behind ∈ w.operated ∧ .holder ∈ w.titled ∧ w.taxed = some .behind

/-- 구 법인세법 시행령 제106조(제17338호 판에서 확인): 익금에 산입한 금액의 소득을 얻은 것으로 보는 사람.
    추계조사·결정이 아니면 사외로 나간 금액은 실제 귀속자의 것이고(제1항 제1호), 추계조사·결정이면 "대표자에 대한 이익처분에 의한
    상여로 한다"(제2항). [법리 estimate_bonus] 추계이면 실제 귀속자를 묻지 않는다(89누8231).
    등기부상 대표이사를 대표자로 보는 것은 조문에도 89누8231에도 없는 이 규칙의 가정이다. 대표자를 법인등기부상 대표이사로 본 쟁점에만 쓴다. 대표자 자체가 다투어지는 쟁점은 증명하지 않는다.
    귀속이 불분명한 경우(제1항 제1호 단서)는 쟁점이 없어 넣지 않았다. -/
inductive BonusTo (w : World) : Actor → Prop
  | traced {a : Actor} (he : w.estimatedAssessment = false) (hr : w.actualRecipient = some a) : BonusTo w a
  | estimated {a : Actor} (he : w.estimatedAssessment = true) (hc : a ∈ w.registeredCEO) : BonusTo w a

/-- 과세받은 대표이사에게 상여로 귀속되고, 실제 귀속자가 누구로 밝혀지든 달라지지 않는다. -/
def EstimatedBonusToCEO (w : World) : Prop :=
  w.taxed = some .holder ∧ ∀ r : Option Actor, BonusTo { w with actualRecipient := r } .holder

/-- [법리 bonus_share] 2009두21352: 명의신탁 주식에 이익잉여금 자본전입으로 비례 배정된 무상주는 구 상증세법 §45조의2① 증여의제 대상이 아니다.
    "특별한 사정이 없는 한"이라는 유보는 목표 앞의 가정(`special`)으로 드러낸다. 자본준비금 전입의 무상주에 대한 앞선 판결은 2006두20600이다. -/
def BonusShareNotDeemedGift (w : World) : Prop :=
  w.nameAgreement = true ∧ w.bonusShareFromRetained = true ∧ w.allottedProRata = true

/-- 구 지방세법(2007. 12. 31. 법률 제8835호 개정 전) §105⑥, 시행령 §78③: 과점주주에서 벗어났다가 5년 안에 다시 과점주주가 되면 지분율이
    이전보다 늘어난 분만 과세한다. 늘지 않으면 과세 대상이 없다.
    [법리 oligopoly_real] 2011두26046, 2014두13706: 지분율은 주주명부가 아니라 주주권을 실질적으로 행사하는 주식으로 센다(`behindControls`: 명의주식의 권리를 실제 소유자가 행사). -/
def NoOligopolyIncrease (w : World) : Prop :=
  w.behindControls ∧ ∃ reg nom after d0 d1, w.familyRegisteredPct = some reg ∧ w.nomineeTitledPct = some nom ∧
    w.reacquiredPct = some after ∧ w.earlierDate = some d0 ∧ w.date = some d1 ∧ d1 < d0 + 50000 ∧ after ≤ reg + nom

/-- 소득세법(양도소득)·국세기본법 §14① · [법리 trustee_return] 88누10329, 98두7084, 2012두10710: 명의수탁자가 임의로 처분했고 대가가
    환원되지 않았으면 신탁자는 사실상 소득을 얻은 자가 아니다. [법리 litigation_recovery] 2012두10710: 신탁자가 소송을 거쳐 상당한 시간
    뒤에 회수한 것은 환원이 아니다. "특별한 사정이 없는 한"이라는 유보는 목표 앞의 가정(`special`)으로 드러낸다. -/
def TrusterNotTransferor (w : World) : Prop :=
  w.nameAgreement = true ∧ w.disposedWithoutConsent = true ∧ w.recoveredByLitigation = true ∧ w.recoveryTookLong ∧ w.taxed = some .behind

/-- [법리 forged_shareholder] 79누383: 주주의 세법상 부담은 진정한 주주이기 때문이므로, 남이 몰래 주주로 꾸민 사람은 그 부담을 지지 않는다. -/
def ForgedShareholderNotLiable (w : World) : Prop :=
  .holder ∈ w.listedWithoutConsent ∧ w.taxed = some .holder

/-- 등기명의자 아닌 사람(`behind`)이 양도의 주체인 갈래. 대리인·관리인이 명의자를 위해 판 경우는 어느 갈래에도 들지 않는다. -/
inductive SoldByAnother (w : World) : Prop
  /-- [법리 truster_own_sale] 명의신탁자가 자기 의사로 팔면 신탁자가 양도의 주체이고 명의수탁자가 아니다(80누545, 88누10329, 96누6387). -/
  | truster (hn : w.nameAgreement = true) (hd : .behind ∈ w.disposed)
  /-- [법리 nominal_transfer] 남의 이름으로 등기된 재산을 자기가 매도인이 되어 팔았으면 그 사람이 사실상 귀속자이고, 명목상의 귀속자인
  등기명의자에게는 과세할 수 없다(80누545). -/
  | ownSale (hs : .behind ∈ w.soldOwn)

/-- 국세기본법 §14① · 구 소득세법 §7①: 명의자 이름의 양도라도 양도의 주체가 따로 있으면 명의자는 납세의무자가 아니다.
    그에게 한 양도소득세 부과처분은 위법하다. -/
def TitledNonSellerNotTransferor (w : World) : Prop :=
  .holder ∈ w.titled ∧ SoldByAnother w ∧ w.taxed = some .holder

/-- 구 소득세법(1974. 12. 24. 법률 제2705호 이후) 제4조 제3항: "양도"는 자산이 유상으로 사실상 이전되는 것이다.
    대가 없는 이전은 양도가 아니다. -/
def NoConsiderationNotTransfer (w : World) : Prop :=
  w.noConsideration = true

/-- 구 소득세법(1976. 12. 22. 법률 제2933호) 제56조: 공동으로 사업을 경영하면 지분·손익분배 비율에 따라 각자 계산한다.
    명의자 혼자에게 전체를 과세할 수 없다. 조문의 "공유·합유" 갈래는 넣지 않았고 출자까지 요구해 조문보다 좁다. -/
def JointBusinessTaxedByShare (w : World) : Prop :=
  .holder ∈ w.funded ∧ .third ∈ w.funded ∧ .holder ∈ w.operated ∧ .third ∈ w.operated ∧ w.taxed = some .holder

/-- [법리 property_manager] 83누633: 부재자의 재산관리인은 소유자가 될 수 없어 허가받아 판 재산의 양도소득 귀속자가 아니다. -/
def PropertyManagerNotTransferor (w : World) : Prop :=
  .holder ∈ w.soldAsPropertyManager

/-- 국세기본법 §14② · 구 소득세법 §7② · [법리 gain_cap] 83누106, 84누457, 84누468: 기준시가로 산정한 양도차익은 실지양도가액을 넘을 수 없다.
    넘는 한도에서만 위법이다(처분 전부의 위법은 말하지 않는다). -/
def GainExceedsActualPrice (w : World) : Prop :=
  ∃ g p, w.assessedGain = some g ∧ w.actualTransferPrice = some p ∧ p < g

/-- 국세기본법 §14① · [법리 borrowed_name] 86누602, 87누362: 남의 명의를 빌려 실제 사업을 한 사람이 사실상 귀속자로서 납세의무자다. -/
def BorrowedNameOperatorTaxable (w : World) : Prop :=
  w.nameAgreement = true ∧ .holder ∈ w.titled ∧ .behind ∈ w.operated ∧ w.taxed = some .behind

/-- 국세기본법 §14① · [법리 borrowed_name] 86누602, 90누5979: 명의만 있고 사업은 다른 사람이 했으면 명의자는 납세의무자가 아니다. -/
def NameLenderNotTaxpayer (w : World) : Prop :=
  w.nameAgreement = true ∧ .holder ∈ w.titled ∧ .behind ∈ w.operated ∧ w.taxed = some .holder

/-- 경락대금이 완납된 때 경매 목적물의 소유자. -/
inductive AuctionOwner (w : World) : Actor → Prop
  /-- 법원이 소유자라고 한 사람. -/
  | owned {a : Actor} (h : a ∈ w.owned) : AuctionOwner w a
  /-- [법리 rescission_reverts] 취득 원인 계약이 합의해제되면 소유권은 등기와 관계없이 당연히 상대방에게 돌아간다(80다2968).
  [법리 seizure_relative] 경매개시로 압류된 뒤라도 경락대금 완납 전의 그 해제는 압류채권자와 경락인 밖의 사람에 대한 관계에서
  유효하다(94누1234. 2009다60336의 보충의견도 같은 말을 한다). -/
  | reverted (ht : .holder ∈ w.titled)
      (h : ∃ r p, w.rescissionDate = some r ∧ w.auctionPaidDate = some p ∧ r < p) : AuctionOwner w .behind

/-- 구 소득세법 §4③ · [법리 owner_auction] 85누736: 임의경매는 양도이고 경락대금은 소유자(물상보증인 포함)에게 귀속된다.
    그 소유자에게 한 양도소득세 과세다. -/
def OwnerAuctionIsTransfer (w : World) : Prop :=
  w.auctioned = true ∧ AuctionOwner w .holder ∧ w.taxed = some .holder

/-- 구 상속세법 §7의2 취지 · [법리 paid_sale_estate] 90누3393, 88누3185: 상속개시일 1년 이전에 매매계약 등으로 실질적으로 처분한 부동산은
    등기가 남아 있어도 상속재산이 아니다. 여기서는 계약이 사망 1년보다 전이고 사망 전에 대금까지 다 받은 경우로 좁혔다. -/
def PaidSaleNotInEstate (w : World) : Prop :=
  (∃ m, w.contractMonthsBeforeDeath = some m ∧ 12 < m) ∧ w.paidInFullBeforeDeath = true

/-- [법리 truster_own_sale] 88누10329, 98두7084: 신탁자가 자신의 의사로 명의신탁 재산을 양도하면 신탁자가 납세의무자다. -/
def TrusterOwnSaleTaxable (w : World) : Prop :=
  w.nameAgreement = true ∧ .holder ∈ w.titled ∧ .behind ∈ w.disposed ∧ w.taxed = some .behind

/-- 구 소득세법 §95·§96 · [법리 trustee_filing] 96누6387, 2018두37755: 신고·납부 의무자는 신탁자이므로 수탁자 명의의 신고·납부는 신탁자의 것으로 보지 않는다. -/
def TrusteeFilingNotCounted (w : World) : Prop :=
  TrusterOwnSaleTaxable w ∧ w.filedInHolderName = true

/-- [법리 owner_auction] 경락대금은 완납 때의 소유자에게 귀속된다(85누736). 등기만 가진 사람이 아니라 상대방이 그 소유자이면
    (`AuctionOwner.reverted`) 등기명의자에게 한 양도소득세 부과처분은 위법하다. [법리 reverted_auction_income] 등기를 되찾지 않은
    상대방에게도 경락 소득이 귀속된다는 마지막 걸음은 94누1234(s10·s11)에만 있다. -/
def RevertedBeforePaymentNotTransferor (w : World) : Prop :=
  w.auctioned = true ∧ .holder ∈ w.titled ∧ AuctionOwner w .behind ∧ w.taxed = some .holder

/-- 구 조세감면규제법 제67조의3 제1항 제1호: 면제는 학교법인이 "소유하는 기본재산"을 양도한 소득에만 있다.
    [법리 one_person_company] 주식 전부를 가진 주주라도 회사와 별개의 인격이므로 회사의 재산은 주주의 소유가 아니다(89도570).
    그래서 회사(`third`)가 소유하던 재산을 회사가 판 소득은 학교법인 주주의 기본재산 양도가 아니다(95누13838 s9·s10. 그 판결이 든
    93누12275는 원문을 찾지 못했다). 면제 주장 하나에 대한 결론이다. -/
def SubsidiaryAssetSaleNotExempt (w : World) : Prop :=
  .third ∈ w.owned ∧ .third ∈ w.disposed

/-- 상법 §469·§478·§491 · [법리] 97누18462: 사채를 발행한 회사가 채무자다(실제 사용자가 달라도 같다).
    특수관계인에게 그 돈을 빌려준 것으로 본다. 손금불산입액 계산은 말하지 않는다. -/
def BondIssuerLentToRelated (w : World) : Prop :=
  .holder ∈ w.issuedBonds ∧ .holder ∈ w.lentToRelated ∧ w.taxed = some .holder

/-- [법리 inheritance_gift] 98두17937: 상속재산의 명의를 넘겨받은 제3자의 증여의제 증여세와 상속세는 과세물건이 달라 중복과세가 아니다. -/
def InheritanceNotDoubleTaxed (w : World) : Prop :=
  w.inherited = true ∧ w.deemedGiftToThirdTaxed = true

/-- 부가가치세법 §17②1 · 국세기본법 §14① · [법리 actual_builder] 면허를 빌려 실제로 시공하고 대금을 받은 사람이 공급자이고 면허명의자가
    아니다(89누4444). [법리 false_invoice] 세금계산서의 공급자가 실제와 다른 것을 공급받는 자가 알았거나 모른 데 과실이 있으면
    매입세액을 공제할 수 없다(90누73, 94누13206). 명의자 이름으로 세금계산서를 주기로 공급받는 자도 함께 약정했으면 안 것이다. -/
def FalseSupplierNotDeductible (w : World) : Prop :=
  .holder ∈ w.titled ∧ .behind ∈ w.operated ∧ .behind ∈ w.received ∧
    (w.agreedNomineeInvoice = true ∨ w.recipientAtFault)

/-- 구 소득세법 제56조(1974. 12. 24. 법률 제2705호부터 문언이 같다. 1980. 12. 13. 개정 뒤에는 §56②. 1994. 12. 22. 전부개정 전): 양도소득 등이 있는 거주자가
    자산을 공유하면 "그 지분 … 의 비율에 의하여 분배되었거나 분배될 소득금액에 따라 각 거주자별로" 계산한다.
    공유자 한 사람의 소득 몫(%)은 그 사람의 지분이다. 취득 자금의 부담 비율은 조문의 기준이 아니다. -/
def coOwnerIncomePct (w : World) : Option Nat :=
  if w.coOwned then w.holderSharePct else none

/-- 위 조문: 공유자는 자기 지분만큼 소득의 귀속자이고, 취득 자금을 얼마씩 냈든 달라지지 않는다.
    소득 몫의 계산 기준만 말하고 처분 전부의 적법은 말하지 않는다.
    조문의 "합유"와 "공동으로 사업을 경영"(손익분배 비율) 갈래는 넣지 않았다(뒤의 것은 `JointBusinessTaxedByShare`).
    등기한 지분이 명의신탁이라는 다툼이 남은 사안에는 `coOwned`를 쓸 수 없다. -/
def CoOwnerIncomeByShare (w : World) : Prop :=
  ∃ p, 0 < p ∧ w.holderSharePct = some p ∧
    ∀ f : Option Nat, coOwnerIncomePct { w with holderFundedPct := f } = some p

end VJK.NTS.Substance

import VerifiedJudgeKr.Basic

/-!
# 소득세법의 "양도" (구 제4조 제3항·제4항, 제88조, 제23조) 명제 규칙

조문 원문은 싣지 않는다. 참조(경로·공포번호·sha256)는 `docs/pit88/rules.json`의 `statutes`에 있다.
설계 판단과 가정은 `docs/pit88/rules_notes.md`에 있다.

1. **원자 사실**(`World`의 값 필드): 판결문의 사실 문장이 직접 말하는 것.
2. **평가적 원시 술어**(`World`의 `Prop` 필드): 원자 사실로 풀지 못한 판단. `Assessments`에만 쓴다.
3. **법령 규칙**(`def`): 조문과 법리를 옮긴 명제. 판례에서 온 요건은 `[법리]`로 표시한다.

양도 = 요건(대상 자산 ∧ 유상 이전) ∧ 배제 사유 없음(해제·무효·수탁자의 임의처분).
`date`는 `yyyymmdd` 자연수다.

사람 검토 전이다.
-/

namespace VJK.PIT.Transfer

/-! ## 원자 사실의 어휘 -/

/-- 이전된 대상. -/
inductive Asset
  /-- 토지·건물(대금을 치른 사실상 소유권 포함). -/
  | realEstate
  /-- 대금을 치르는 중인 매수인의 지위(부동산을 취득할 수 있는 권리). -/
  | buyerPosition
  /-- 사업용 점포 임차인의 지위. -/
  | storeTenancy
  /-- 과세대상 주식(대주주의 주식 또는 비상장주식). -/
  | taxableShare
  deriving Repr, DecidableEq

/-- 소유 명의나 권리가 옮겨 간 법률상의 형식. -/
inductive Form
  | sale
  | exchange
  /-- 법인에 대한 현물출자. -/
  | corpContribution
  /-- 조합에 대한 현물출자. -/
  | partnershipContribution
  /-- 조합(동업)에서 탈퇴하며 대가를 받고 지분을 넘김. -/
  | partnershipWithdrawal
  /-- 저당권 실행 등의 경매. -/
  | auction
  /-- 수용 또는 공공용지 협의취득. -/
  | expropriation
  /-- 지장물의 가격으로 보상받고 철거를 수인함. -/
  | obstacleCompensation
  /-- 채무의 변제에 갈음한 이전. -/
  | dacion
  /-- 이혼 위자료·자녀양육비 지급에 갈음한 이전. -/
  | alimony
  /-- 이혼 재산분할. -/
  | propertyDivision
  /-- 공유물 분할. -/
  | coOwnedPartition
  /-- 채권 담보 목적의 소유 명의 이전. -/
  | securityTitle
  /-- 담보를 해제하며 소유 명의를 돌려줌. -/
  | securityReturn
  /-- 담보권자가 담보물을 처분해 채권에 충당함(환가정산). -/
  | securityLiquidation
  /-- 담보로 넘긴 자산이 채무불이행 등으로 변제에 충당되어 채무자가 잃음. -/
  | securityAppropriation
  /-- 명의신탁 해지에 따른 환원. -/
  | trustReturn
  | burdenedGift
  /-- 소송상 화해에 의한 이전. -/
  | settlement
  /-- 재개발 분양처분(권리변환). -/
  | redevelopmentAllotment
  /-- 재개발 청산금을 받고 소유권을 잃음. -/
  | redevelopmentCash
  deriving Repr, DecidableEq

/-- 부담부증여의 수증자. -/
inductive Recipient
  | spouseOrLineal
  | corporation
  | other
  deriving Repr, DecidableEq

/-- 이전 뒤에 이를 되돌리려 한 일. -/
inductive Undo
  | none
  /-- 채무불이행 등을 이유로 한 해제. -/
  | rescission
  | agreedRescission
  /-- 가장행위라는 다툼이 있는 합의해제. -/
  | disputedRescission
  /-- 환매 약정에 따른 새 매매. -/
  | repurchase
  /-- 나중에 다시 분양받기로 한 약정. -/
  | futureBuybackOption
  /-- 수용·경락 뒤 당사자 사이의 환원 약정이나 화해. -/
  | laterAgreement
  deriving Repr, DecidableEq

/-- 처분 행위를 누가 했는가(명의신탁 재산). -/
inductive Disposer
  | owner
  /-- 명의신탁자가 자기 의사로 처분. -/
  | truster
  /-- 명의수탁자가 신탁자의 위임·승낙 없이 처분. -/
  | trusteeUnauthorized
  deriving Repr, DecidableEq

/-- 교환을 한 목적(사실). -/
inductive ExchangePurpose
  /-- 이웃한 토지를 합치기(합병·합필) 위하여. -/
  | mergeParcels
  /-- 이미 약정한 소유관계에 등기 명의를 맞추기 위하여. -/
  | matchTitle
  deriving Repr, DecidableEq

/-- 양도 뒤에 생긴 사정(사실). -/
inductive LaterEvent
  /-- 경매된 물건의 소유자(물상보증인)가 채무자의 파산 등으로 구상권을 행사할 수 없게 되었다. -/
  | recourseLost
  /-- 양도의 원인이 된 계약이 해제권의 행사로 해제되었다. -/
  | contractRescinded
  deriving Repr, DecidableEq

/-- 같은 자산에 관하여 납세의무자가 이미 세금을 낸 소득의 종류(사실). -/
inductive TaxedIncome
  /-- 공동사업 등의 사업소득(종합소득세). -/
  | business
  /-- 그 자산의 양도소득. -/
  | transferIncome
  deriving Repr, DecidableEq

structure World where
  date : Option Nat
  /-- 경매된 물건이 납세의무자의 소유였음(물상보증·상속 포함). -/
  taxpayerOwned : Bool
  asset : Option Asset
  /-- 매수인 지위의 대상이 완성될 건물(과 부수 토지)을 취득할 권리임. -/
  unbuiltBuildingRight : Bool
  form : Option Form
  recipient : Option Recipient
  /-- 수증자가 증여자의 채무를 인수하기로 함(면책적·중첩적 인수 모두). -/
  debtAssumed : Bool
  /-- 배우자·직계존비속 간이지만 채무액이 증여세 과세가액에서 공제된 경우. -/
  debtDeducted : Bool
  /-- 증여자의 채권자가 수증자의 채무인수를 승낙함(면책적 인수). -/
  creditorConsented : Bool
  /-- 수증자의 무자력 등으로 채무변제가 이루어지지 않을 것이 명백함. -/
  evidentNonPayment : Bool
  /-- 분할 비율을 넘는 이전이나 차액 정산이 있었음. -/
  excessSettled : Bool
  undo : Undo
  /-- 매매 등 계약이 무효이거나 효력이 없음. -/
  void : Bool
  /-- 무효인 계약에 따라 마친 매수인(전매수인) 명의 등기가 남아 있음. -/
  registeredToBuyer : Bool
  /-- 받은 대금을 돌려주지 않고 보유함. -/
  priceKept : Bool
  disposer : Disposer
  /-- 임의처분 대금을 수령 즉시 자발적으로 신탁자에게 넘김. -/
  returnedPromptly : Bool
  /-- 평가: 매매대금의 거의 전부를 지급함. -/
  paidNearlyAll : Prop
  /-- 평가: 처음부터 토지거래허가를 배제·잠탈할 목적의 계약이었다. -/
  permitEvasion : Prop
  /-- 평가: 화해에 의한 이전이 명의의 회복에 불과하다. -/
  nameRecoveryOnly : Prop
  /-- 평가: 화해의 기초 법률관계에 비추어 무상이다. -/
  substantivelyGratuitous : Prop
  /-- 평가: 다툼이 있는 합의해제가 가장행위다. -/
  shamRescission : Prop
  /-- 미정: 1999년 전의 주식 양도가 당시 과세대상(비상장주식·특정주식)에 든다. 요건을 옮기지 않아
  어느 쪽 결론도 내지 않으려고 둔 자리다. 판결의 전제(`Findings`, `Assessments`)에 쓰지 않는다. -/
  shareTaxableBefore1999 : Prop
  -- 2027-01 규칙 추가에서 더한 원자 사실. 기본값은 모름(판결문이 말하지 않음)이다.
  /-- 교환을 한 목적. -/
  exchangePurpose : Option ExchangePurpose
  /-- 주식을 팔면서, 발행법인의 이익이 정한 수준에 못 미치면 양도대금에 정한 비율의 수익금을 가산해 되사거나 상환하기로 약정했다. -/
  returnGuarantee : Bool
  /-- 그 매매의 대금을 모두 받고 명의개서까지 마쳤다. -/
  saleCompleted : Bool
  /-- 뒤에 그 사유가 생겨, 당초 양도대금에 수익금을 가산한 금액을 대금으로 되샀다. -/
  boughtBackWithReturn : Bool
  /-- 양도 뒤에 생긴 사정. -/
  laterEvent : Option LaterEvent
  /-- 이혼하면서 배우자에게서 위자료에 갈음하여 받은 주택이다. -/
  gotAsAlimony : Bool
  /-- 납세의무자가 그 주택을 취득한 날과 다시 판 날. -/
  acquiredOn : Option Nat
  resoldOn : Option Nat
  /-- 구 시행령 제15조 제1항 단서 제3호: 거주기간의 제한을 받지 않는 부득이한 사유가 있다. -/
  hardshipMove : Bool
  /-- 같은 자산에 관하여 이미 세금을 낸 소득의 종류. -/
  taxedAlready : Option TaxedIncome
  /-- 화해에서 한쪽은 자산의 일부를 넘기고 다른 쪽은 나머지 청구를 포기했다(서로 양보). -/
  mutualConcession : Bool

/-! ## 법령 규칙 -/

/-- 양도소득세 과세대상 자산.
토지·건물은 구 소득세법 제23조 제1항 제1호(현행 제94조).
부동산을 취득할 수 있는 권리는 1978. 12. 30. 개정 시행령 제44조 제4항 제2호가 1979년부터 과세대상으로 했다.
그중 완성될 건물을 취득할 권리는 1978. 4. 24. 개정 시행령(대통령령 제8960호) 제44조 제4항과 부칙 ③이 그날부터
과세대상으로 했다.
점포임차인 지위는 시행령 제44조의2(대통령령 제10120호, 1981. 1. 1. 이후 양도분부터).
1996. 1. 1. 이후 양도분은 양도소득 자산이 아니다. 대통령령 제14860호가 시행령 제158조 제1항 제2호를
삭제했다("2\. 삭제<1995ㆍ12ㆍ30>"). 부칙 제1조 "이 영은 1996년 1월 1일부터 시행한다."(단서는 다른 조문),
부칙 제8조① "이 영중 양도소득에 관한 개정규정은 이 영 시행후 최초로 양도하는 분부터 적용한다."
과세대상 주식: 비상장주식은 1991. 1. 1.부터(법률 제4281호), 상장법인 대주주의 주식은 1999. 1. 1.부터
(법률 제5580호). 1981. 1. 1. 이후 양도분부터는 시행령 제44조의2(대통령령 제10120호)의 특정주식도 기타자산이다.
두 가지를 한 자산으로 두었으므로 1999년 이후만 요건으로 담는다. 그 전이거나 시기를 모르면 비상장·특정주식 요건을
옮기지 않았으므로 범위 안인지 밖인지 정하지 않는다(`shareTaxableBefore1999`). -/
def InScope (w : World) : Prop :=
  match w.asset with
  | some .realEstate => True
  | some .buyerPosition => w.paidNearlyAll ∨
      ∃ d, w.date = some d ∧ (19790101 ≤ d ∨ (w.unbuiltBuildingRight = true ∧ 19780424 ≤ d))
  | some .storeTenancy => ∃ d, w.date = some d ∧ 19810101 ≤ d ∧ d < 19960101
  | some .taxableShare => (∃ d, w.date = some d ∧ 19990101 ≤ d) ∨ w.shareTaxableBefore1999
  | none => False

/-- 부담부증여의 채무액 부분이 유상 이전으로 되는 요건.
1979. 1. 1.부터(1978. 12. 5. 개정 법 제4조 제3항 단서). 1983. 1. 1.부터는 배우자·직계존비속 간의
증여세법 해당분을 제외하되, 채무액이 증여세 과세가액에서 공제되면 제외하지 않는다.
[법리] 2016두45400: 채권자가 승낙하지 않은 중첩적 인수도 같다. 다만 수증자의 출재에 의한 변제가
이루어지지 않을 것이 명백하면 그렇지 않다. -/
def BurdenedDebtPart (w : World) : Prop :=
  w.debtAssumed = true ∧ (w.creditorConsented = true ∨ w.evidentNonPayment = false) ∧
    ∃ d, w.date = some d ∧ 19790101 ≤ d ∧
      (d < 19830101 ∨ w.debtDeducted = true ∨ ∃ r, w.recipient = some r ∧ r ≠ .spouseOrLineal)

/-- 유상 이전. 매도·교환·법인 현물출자는 법 제4조 제3항(제88조 제1항)의 예시이고 나머지는 [법리]다. -/
def Onerous (w : World) : Prop :=
  match w.form with
  | some .sale | some .exchange | some .corpContribution => True
  | some .partnershipContribution | some .partnershipWithdrawal => True
  | some .expropriation | some .obstacleCompensation => True
  /- [법리] 경매대금은 물건 소유자의 양도소득이다. 배당 잔액이 없거나 구상권 행사가 불가능해도 같다. -/
  | some .auction => w.taxpayerOwned = true
  /- 시행령 제45조 제2항(현행 제151조 제2항): 변제에 충당한 때에는 양도한 것으로 본다. -/
  | some .securityAppropriation => True
  | some .dacion | some .alimony => True
  /- [법리] 재개발 청산금은 환지처분(체비지 충당)이 아닌 유상 이전이다. -/
  | some .redevelopmentCash => True
  /- [법리] 분할은 정산이 없으면 소유형태의 변경일 뿐이다. -/
  | some .propertyDivision | some .coOwnedPartition => w.excessSettled = true
  | some .burdenedGift => BurdenedDebtPart w
  | some .settlement => ¬ w.nameRecoveryOnly ∧ ¬ w.substantivelyGratuitous
  /- [법리] 담보 목적의 이전·환원·환가처분, 명의신탁 환원은 유상 이전이 아니다. -/
  | some .securityTitle | some .securityReturn | some .securityLiquidation => False
  | some .trustReturn => False
  /- 분양처분은 환지처분으로 본다(법 제4조 제4항, 제88조 제2항; 도시재개발법 적용은 가정). -/
  | some .redevelopmentAllotment => False
  | none => False

/-- 양도의 적극 요건. -/
def TransferMet (w : World) : Prop := InScope w ∧ Onerous w

/-- [법리] 해제는 계약의 효력을 소급해 없앤다. 환매, 나중의 약정·화해는 해제가 아니다.
가장행위인 합의해제는 통정허위표시라서 효력이 없으므로, 다툼이 있으면 가장행위가 아니어야 한다. -/
def Undone (w : World) : Prop :=
  w.undo = .rescission ∨ w.undo = .agreedRescission ∨
    (w.undo = .disputedRescission ∧ ¬ w.shamRescission)

/-- [법리] 무효인 계약에 따른 이전은 양도가 아니다. 다만 허가 잠탈 목적 거래에서 등기가 남고 대금을
보유하면 과세한다(대법원 2011. 7. 21. 전원합의체). -/
def VoidDefeats (w : World) : Prop :=
  w.void = true ∧ ¬ (w.permitEvasion ∧ w.registeredToBuyer = true ∧ w.priceKept = true)

/-- [법리] 수탁자가 임의처분하고 대금이 곧바로 환원되지 않으면 신탁자의 양도가 아니다. -/
def TrustDefeats (w : World) : Prop :=
  w.disposer = .trusteeUnauthorized ∧ w.returnedPromptly = false

/-- 납세의무자의 양도(2011. 7. 21. 이후의 법리). -/
def Transfer (w : World) : Prop :=
  TransferMet w ∧ ¬ Undone w ∧ ¬ VoidDefeats w ∧ ¬ TrustDefeats w

/-- 2011. 7. 21. 전원합의체 전의 법리: 무효이면 예외 없이 양도가 아니다. -/
def TransferPre2011 (w : World) : Prop :=
  TransferMet w ∧ ¬ Undone w ∧ w.void = false ∧ ¬ TrustDefeats w

/-! ## 2027-01 규칙 추가

위의 정의는 바꾸지 않았다. 양도 요건(`TransferMet`)과 함께, 당사자가 양도를 부정하려고 든 사정이 양도를 없애지 못한다는 것을 말한다. -/

/-- [법리 merge_exchange, 85누756 s8, 96누16704 s8] 교환의 목적이 토지를 합치는 데 있었다고 하여 실질적인 교환이 아니라고 할 수 없다.
등기 명의를 맞추기 위한 교환인지는 이 규칙이 말하지 않는다. -/
def MergeExchange (w : World) : Prop :=
  w.form = some .exchange ∧ w.exchangePurpose = some .mergeParcels

/-- [법리 guaranteed_buyback, 2013두12652 s12] 주식을 팔면서 투자금 회수와 수익을 보장하기로 약정했다가, 양도가 끝난 뒤 발행법인의 수익이
줄어 당초 대금에 약정 수익금을 가산한 금액으로 되산 것은 별개의 매매다. 당초의 양도는 없어지지 않는다.
매매가격이나 수량을 사후에 조정하기로 한 약정에는 쓰지 않는다(같은 판결 s13). -/
def SeparateBuyback (w : World) : Prop :=
  w.form = some .sale ∧ w.saleCompleted = true ∧ w.returnGuarantee = true ∧ w.boughtBackWithReturn = true

/-- 양도 뒤의 사정이 양도소득세의 과세표준과 세액의 근거에 변동을 가져온다(국세기본법 제45조의2 제2항, 시행령 제25조의2).
* 원인이 된 계약이 해제권의 행사로 해제되면 그렇다(시행령 제25조의2 제2호).
* [법리 recourse_lost, 2020두53699 s13·s14, 85누968] 물상보증인의 구상권은 경매의 대가가 아니라 대위변제의 효과로 생기므로, 채무자의 파산 등으로
  구상권을 행사할 수 없게 되어도 변동이 없다. -/
def BasisMoved (w : World) : Prop :=
  match w.laterEvent with
  | some .contractRescinded => True
  | some .recourseLost => False
  | none => False

/-- [법리 own_exemption, 92누18191, 95누4599 s16·s18] 위자료로 받은 주택을 다시 판 것은 별개의 양도이고, 1세대 1주택 비과세 요건은 전 배우자와
관계없이 받은 사람만을 기준으로 본다. 구 시행령 제15조 제1항(대통령령 제13540호): 3년 이상 거주(본문), 5년 이상 보유(단서 제2호),
부득이한 사유(단서 제3호). 취득일부터 3년이 안 되어 팔았고 부득이한 사유가 없으면 어느 것도 갖추지 못한다.
날짜는 `yyyymmdd`라서 3년은 30000을 더한 것이다. 문언을 확인한 1989. 8. 1.~1992. 12. 31. 양도에만 쓴다. -/
def ResaleNotExempt (w : World) : Prop :=
  w.gotAsAlimony = true ∧ w.hardshipMove = false ∧
    ∃ a s, w.acquiredOn = some a ∧ w.resoldOn = some s ∧ s < a + 30000 ∧ 19890801 ≤ s ∧ s ≤ 19921231

/-- [법리 separate_income, 83누665 s10·s11] 소득세법은 양도소득과 사업소득을 따로 나누어(구법 제4조 제1항 제1호·제3호) 각각 과세한다.
같은 토지에 관하여 사업소득에 대한 종합소득세를 냈어도 그 토지의 양도소득이 두 번 과세되는 것은 아니다. -/
def TaxedTwice (w : World) : Prop := w.taxedAlready = some .transferIncome

/-- [법리 settlement, 98두199 s8] 서로 양보한 화해는 유상계약이다. 명의의 회복일 뿐이거나 실질이 무상이라는 특별한 사정이 없으면 화해에 의한
자산의 이전은 유상양도다. -/
def MutualSettlement (w : World) : Prop :=
  w.form = some .settlement ∧ w.mutualConcession = true ∧
    (¬ w.nameRecoveryOnly → ¬ w.substantivelyGratuitous → TransferMet w)

/-- 모델을 만들 때의 바탕값. 사실이 아니다. -/
def World.base : World where
  date := Option.none
  taxpayerOwned := false
  asset := Option.none
  unbuiltBuildingRight := false
  form := Option.none
  recipient := Option.none
  debtAssumed := false
  debtDeducted := false
  creditorConsented := false
  evidentNonPayment := false
  excessSettled := false
  paidNearlyAll := False
  undo := .none
  void := false
  registeredToBuyer := false
  priceKept := false
  disposer := .owner
  returnedPromptly := false
  permitEvasion := False
  nameRecoveryOnly := False
  substantivelyGratuitous := False
  shamRescission := False
  shareTaxableBefore1999 := False
  exchangePurpose := Option.none
  returnGuarantee := false
  saleCompleted := false
  boughtBackWithReturn := false
  laterEvent := Option.none
  gotAsAlimony := false
  acquiredOn := Option.none
  resoldOn := Option.none
  hardshipMove := false
  taxedAlready := Option.none
  mutualConcession := false

end VJK.PIT.Transfer

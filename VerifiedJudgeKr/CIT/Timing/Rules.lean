import VerifiedJudgeKr.Basic

/-!
# 법인세 손익 귀속시기 (법인세법 제40조·제43조, 구 법인세법 제17조, 시행령 제68~71조): 명제 규칙

조문 원문은 싣지 않는다. 버전 경계와 참조는 `docs/cit40/versions.md`, `docs/cit40/rules.json`.

구조: 거래 유형(`Item`)과 원자 사실(날짜)에서 조문·법리가 정하는 **귀속 기준일** `Ref w d`를 끌어내고,
그 날이 문제된 사업연도 안이면 `Attributed`, 밖이면 `NotAttributed`다. 처분이 전제한 귀속 방향(`disp`)과
합쳐 `Upheld`(처분의 귀속 판단이 맞다)·`Struck`(틀리다)를 정한다. 단서·예외의 부존재는 요구하지 않는다.
[법리] 표시는 판례 법리이고 출처는 `rules.json`의 `doctrines`. 사람 검토 전이다.
-/

namespace VJK.CIT.Timing

/-- 손익의 종류(사실). -/
inductive Item
  /-- 상품(부동산 제외)·제품·생산품의 판매. -/
  | goods
  /-- 그 밖의 자산(부동산·주식 등)의 양도·취득. -/
  | asset
  /-- 위탁매매. -/
  | consign
  /-- 자산의 임대(리스 포함). -/
  | lease
  /-- 금융기관이 아닌 법인의 이자. -/
  | interest
  /-- 금융기관의 이자·보험료·부금·보증료·수수료 수입. -/
  | finInterest
  /-- 용역·건설(인도·완료 기준이 문제 되는 것). -/
  | service
  /-- 장기도급 등 작업진행률이 문제 되는 건설·용역. -/
  | progress
  /-- 법률상 소멸한 채권의 대손금. -/
  | lossExtinct
  /-- 압수돼 있던 물건에 몰수판결이 선고돼 확정됨으로써 생긴 그 물건 가액만큼의 손실. -/
  | lossForfeited
  /-- 법률상 소멸하지 않은 채권의 대손금(결산상 대손처리). -/
  | lossClaim
  /-- 그 밖의 손금(지급의무). -/
  | cost
  /-- 그 밖의 익금(채권·권리). -/
  | claim
  /-- 금융기관이 아닌 법인의 지급이자(손금). -/
  | interestExpense
  /-- 법인이 수입하는 배당(잉여금 처분). -/
  | dividend
  | other
  deriving Repr, DecidableEq

/-- 후불 임대료(만료 때 이전받는 건물)를 처분이 익금에 넣은 방식(사실). -/
inductive RentIncluded
  /-- 만료 시의 건물 시가를 전체 임대차기간 중 그 사업연도의 비율로 안분한 금액. -/
  | endValueProrated
  /-- 만료 시의 건물 시가를 현재가치로 할인해 안분한 금액. -/
  | endValueDiscounted
  /-- 건물의 신축가액을 안분한 금액. -/
  | buildCostProrated
  deriving Repr, DecidableEq

/-- 특정한 판매에 들어간 비용(사실). -/
inductive SaleCost
  /-- 상품으로 판 부동산의 매입가액. -/
  | realEstatePrice
  /-- 판매계약이 있어야 지급되고 판매단가나 받은 계약금으로 액수가 정해지는 판매원 수수료. -/
  | commission
  /-- 상품을 사들이려고 주었다는 선급금. -/
  | goodsAdvance
  deriving Repr, DecidableEq

/-- 부채의 장부가액을 줄인 근거(사실). -/
inductive Markdown
  /-- 기업회계기준에 따른 현재가치 평가. -/
  | gaapPresentValue
  /-- 법 제42조 제1항 단서가 드는 평가. -/
  | listed
  deriving Repr, DecidableEq

/-- 계약이 해제된 사정(사실). -/
inductive CancelGround
  /-- 상대방이 대금 지급 등 계약상 의무를 이행하지 않았다(해제권의 행사). -/
  | breach
  /-- 계약 성립 뒤 생긴 부득이한 사유. -/
  | unavoidable
  /-- 그 밖의 합의해제. -/
  | agreed
  deriving Repr, DecidableEq

/-- 해제된 계약의 종류(사실). -/
inductive CancelContract
  /-- 아파트·상가 등의 분양계약. -/
  | presale
  /-- 경상적·반복적으로 해제가 생기는 상품판매계약. -/
  | routineGoods
  | other
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다. -/
structure World where
  /-- 문제된 사업연도의 개시일. -/
  yStart : Option Date
  /-- 문제된 사업연도의 종료일. -/
  yEnd : Option Date
  /-- 처분(과세·경정거부)이 "이 손익은 이 사업연도에 속한다"를 전제하면 `true`, "속하지 않는다"를 전제하면 `false`. -/
  disp : Bool
  item : Item
  -- 거래의 날짜(사실)
  /-- 상품·제품 인도일, 자산 인도일. -/
  delivered : Option Date
  /-- 대금을 청산한 날. -/
  paid : Option Date
  /-- 소유권이전등기(등록·명의개서)일. -/
  registered : Option Date
  /-- 사용수익일. -/
  used : Option Date
  /-- 계약금 외의 대금 일부를 영수한 날(1982년 이전 개시 사업연도 규정). -/
  partPaid : Option Date
  /-- 상품을 인도할 수 있는 상태(대금 일부를 받고 보관)가 된 날. -/
  deliverable : Option Date
  /-- 배당의 잉여금처분결의일. -/
  resolved : Option Date
  /-- 수탁자가 위탁자산을 매매한 날. -/
  consignSold : Option Date
  /-- 약정 지급일(임대료·이자). -/
  dueDate : Option Date
  /-- 실제로 받은 날. -/
  received : Option Date
  /-- 용역 제공 완료일·목적물 인도일. -/
  completed : Option Date
  /-- 작업진행률의 대상인 공사·용역을 수행한 날. -/
  worked : Option Date
  /-- 채권이 법률상 소멸한 날(소멸시효 완성 등). -/
  extinct : Option Date
  /-- 법인이 대손으로 회계처리한 날. -/
  writtenOff : Option Date
  /-- 계약·법령에 따라 지급의무가 생긴 날. -/
  obligationDate : Option Date
  /-- 가집행선고부 판결에 따라 금전을 실제로 수령한 날. -/
  provisionalReceived : Option Date
  /-- 채권·권리를 취득한(행사할 수 있게 된) 날. -/
  claimDate : Option Date
  /-- 부외자산 등을 실제로 취득한 날. -/
  acquired : Option Date
  /-- 채권의 존부·범위에 관한 소송의 판결이 확정된 날. -/
  litigationFinal : Option Date
  /-- 법인이 장부에 그 손익을 계상한 날. -/
  booked : Option Date
  /-- 계약 해제·대금 감액 등 후발적 사유가 생긴 날. -/
  cancelled : Option Date
  -- 평가적 원시 술어(법원의 판단을 전제로 받음)
  /-- 청산 전 등기·인도 등에서, `d`가 청산·등기·인도·사용수익 가운데 가장 먼저다. -/
  firstEvent : Date → Prop
  /-- 채권에 관한 분쟁이 채무자의 명백히 부당한 다툼이 아니다(상당한 분쟁이다). -/
  disputeReasonable : Prop
  /-- 채권의 행사에 법률상 제한이 있다. -/
  legalBar : Prop
  /-- 법인의 회계처리가 일반적으로 공정·타당한 기업회계기준·계속 적용한 관행에 따른 것이다. -/
  fairPractice : Prop
  /-- 작업진행률을 계산할 수 없다. -/
  progressUnknown : Prop
  /-- 채권의 회수불능이 명백하다. -/
  uncollectible : Prop
  /-- 후발적 사유(해제, 사업상 정당한 사유의 감액 등)로 그 소득이 실현되지 않는 것으로 확정되었다. -/
  unrealized : Prop
  -- 2027-01 규칙 추가에서 더한 원자 사실. 기본값은 모름(판결문이 말하지 않음)이다.
  /-- 문제된 사업연도의 이름: "1998 사업연도"의 연도 또는 "제100기"의 기수. 기간이 아니다. -/
  yName : Option Nat
  /-- 익금이나 자산이 아닌 것을 장부나 신고에 넣은(과대 계상한 익금, 가공의 채권) 사업연도의 이름(`yName`과 같은 방식의 이름).
  뒤 사업연도에 속할 익금·손금을 앞당겨 넣은 것은 여기에 옮기지 않는다. 그것은 뒤 사업연도에 속할 수 있다. -/
  errorName : Option Nat
  /-- 임차인이 빌린 토지에 건물을 신축해 쓰다가 임대차기간이 끝나면 그 소유권을 임대인에게 무상으로 이전하기로 한 임대차다. -/
  groundLease : Bool
  /-- 만료 때까지의 임대차기간(후불 임대료의 지급기간)이 1년을 넘는다. -/
  rentTermOverYear : Bool
  /-- 처분이 후불 임대료를 익금에 넣은 방식. -/
  rentIncluded : Option RentIncluded
  /-- 특정한 판매에 들어간 비용이면 그 종류. -/
  saleCost : Option SaleCost
  /-- 그 판매의 매출이 이 사업연도의 익금으로 잡혔으면 `some true`, 인도 전이라 아직 매출로 잡히지 않았으면 `some false`. -/
  saleRevenueIn : Option Bool
  /-- 할부판매한 대금의 회수기일이 이 사업연도에 오지 않았다. -/
  installmentNotDue : Bool
  /-- 매입 계약에서 확정된 매입가액(원). 매매대금에서 공제하기로 한 부분은 뺀다. -/
  priceFixed : Option Nat
  /-- 선급금에 상당하는 상품을 공급받지 못했다(선급금을 실제로 주었는지는 말하지 않는다). -/
  notSupplied : Bool
  /-- 사업연도 말의 재고여서 인도하지 않은 제품이다. -/
  endStock : Bool
  /-- 거래처와 제품의 종류·규격·수량을 정하지 않아, 출하요구가 있어야 제품이 특정된다. -/
  unspecified : Bool
  /-- 피합병법인의 주주로서 가지고 있던 주식에 갈음해 합병법인의 주식을 받은 합병의 날. -/
  mergerSwapOn : Option Date
  /-- 합병구주의 취득가액(원). -/
  swapOldCost : Option Nat
  /-- 받은 합병신주의 수. -/
  swapShares : Option Nat
  /-- 합병신주의 1주당 시가(원). -/
  swapPrice : Option Nat
  /-- 일정 기간의 근로에 대해 주는 상여금의 액수가 정해진 날(임금 인상 등). 다른 비용에는 쓰지 않는다. -/
  bonusFixedOn : Option Date
  /-- 대금 지급이 장래의 조건에 달린 권리에서, 그 사업연도 안에 조건이 이루어졌는지. -/
  conditionMet : Option Bool
  /-- 기업회계에서 비용·부채로 잡았으나 세무조정에서 손금불산입(유보)한 부채다. -/
  retainedLiability : Bool
  /-- 그 부채가 이 사업연도에 한 사업양도로 장부에서 없어졌다. -/
  goneByTransfer : Bool
  /-- 사채할인발행차금이고, 그 사채의 상환기간에 이 사업연도가 들어 있다. -/
  bondDiscountIn : Bool
  /-- 상환한 부채의 장부가액을 상환 전에 줄인 근거. -/
  markdown : Option Markdown
  /-- 상환 때까지 상각하지 않고 남은 평가차액이 평가 전 장부가액과 상환액의 차액에 해당한다(그만큼 덜 갚고 정산했다). -/
  markdownGap : Bool
  /-- 이 사업연도에 그 부채를 상환해 모두 정산한 날. -/
  repaidOn : Option Date
  /-- 배당한 회사가 유동화전문회사다. -/
  spcPayer : Bool
  /-- 자산유동화계획·정관이 유동화증권의 원리금을 모두 상환한 뒤에 배당금을 지급하도록 정했다. -/
  payReserved : Bool
  /-- 배당을 받을 자가 법인세를 내는 법인이다. -/
  corpReceiver : Bool
  /-- 계약이 해제된 사정. -/
  cancelGround : Option CancelGround
  /-- 해제된 계약의 종류. -/
  cancelContract : Option CancelContract
  /-- 이 사업연도가 시작되기 전에 생겨 그때까지 모두 지출된 부외부채에 관해, 처분이 이 사업연도 익금에 넣은 금액(원).
  어느 사업연도의 것인지는 말하지 않는다. -/
  priorDebtIncome : Option Nat
  /-- 같은 부외부채에 관해 처분이 이 사업연도 손금에 넣은 금액(원). -/
  priorDebtCost : Option Nat
  /-- [평가] 경상적·반복적 상품판매계약의 해제를, 기업회계의 기준이나 관행에 따라 해제일이 속한 사업연도에서 차감하는 방식으로
  신고해 왔다. -/
  cancelYearPractice : Prop
  /-- 압수돼 있던 물건에 대한 몰수판결이 확정된 날. -/
  forfeitedOn : Option Date
  /-- 그 대금은 장래의 조건이 이루어질 때에만 받기로 한 것이다. -/
  contingent : Bool
  /-- 미리 낸 돈의 이자를 따로 주고받지 않고, 본계약을 체결할 때 그 대금으로 대체해 정산하기로 했다. -/
  interestOffset : Bool
  /-- 그 정산을 한(할) 날. -/
  offsetOn : Option Date
  /-- [평가] 대금의 감액에 사업상 정당한 사유가 있다. -/
  priceCutJustified : Prop
  /-- [평가] 규칙의 근거가 "특별한 사정이 없는 한"이라고 남긴 사정 가운데 규칙이 따로 적지 않은 것이 있다.
  목표의 가정으로만 쓴다. -/
  specialReason : Prop

def World.base : World where
  yStart := none
  yEnd := none
  disp := true
  item := .other
  delivered := none
  paid := none
  registered := none
  used := none
  partPaid := none
  deliverable := none
  resolved := none
  consignSold := none
  dueDate := none
  received := none
  completed := none
  worked := none
  extinct := none
  writtenOff := none
  obligationDate := none
  provisionalReceived := none
  claimDate := none
  acquired := none
  litigationFinal := none
  booked := none
  cancelled := none
  firstEvent := fun _ => True
  disputeReasonable := True
  legalBar := False
  fairPractice := True
  progressUnknown := True
  uncollectible := True
  unrealized := True
  yName := none
  errorName := none
  groundLease := false
  rentTermOverYear := false
  rentIncluded := none
  saleCost := none
  saleRevenueIn := none
  installmentNotDue := false
  priceFixed := none
  notSupplied := false
  endStock := false
  unspecified := false
  mergerSwapOn := none
  swapOldCost := none
  swapShares := none
  swapPrice := none
  bonusFixedOn := none
  conditionMet := none
  retainedLiability := false
  goneByTransfer := false
  bondDiscountIn := false
  markdown := none
  markdownGap := false
  repaidOn := none
  spcPayer := false
  payReserved := false
  corpReceiver := false
  cancelGround := none
  cancelContract := none
  priorDebtIncome := none
  priorDebtCost := none
  cancelYearPractice := True
  forfeitedOn := none
  contingent := false
  interestOffset := false
  offsetOn := none
  priceCutJustified := True
  specialReason := False

/-! ## 사업연도 -/

/-- `d`가 문제된 사업연도 안이다(법 제40조①의 "속하는 사업연도"). -/
def InYear (w : World) (d : Date) : Prop :=
  ∃ s e, w.yStart = some s ∧ w.yEnd = some e ∧ s ≤ d ∧ d ≤ e

/-- `d`가 문제된 사업연도 밖이다. -/
def OutYear (w : World) (d : Date) : Prop :=
  (∃ s, w.yStart = some s ∧ d < s) ∨ (∃ e, w.yEnd = some e ∧ e < d)

/-- 사업연도 개시일이 `d` 이후다(법령 버전 경계). -/
def FyFrom (w : World) (d : Date) : Prop := ∃ s, w.yStart = some s ∧ d ≤ s

/-- 사업연도 개시일이 `d` 전이다. -/
def FyBefore (w : World) (d : Date) : Prop := ∃ s, w.yStart = some s ∧ s < d

/-! ## 귀속 기준일 -/

/-- 조문·법리가 정하는 귀속 기준일. -/
inductive Ref (w : World) : Date → Prop
  /-- 구법 제17조②(~1998 개정 전 시행령 제36조①1호), 시행령 제68조①1호: 상품 등은 인도한 날. -/
  | goods (d) (hi : w.item = .goods) (h : w.delivered = some d) : Ref w d
  /-- 구법 제17조② 단서: 인도 전이라도 인도할 수 있는 상태가 된 날. 단서를 지운 법률 제4664호는 부칙 제3조로
  1994. 1. 1. 이후 판매분부터 적용하므로, 사업연도가 아니라 거래 날짜(여기서는 `d`)로 끊는다. -/
  | goodsReady (d) (hi : w.item = .goods) (h : w.deliverable = some d) (hv : d < 19940101) : Ref w d
  /-- 구법 제17조③(법률 제1964호~제3473호): 1968. 1. 1. 이후 종료하고 1983. 1. 1. 전에 개시한 사업연도는
  계약금 외 대금 일부 영수일. -/
  | assetPart (d) (hi : w.item = .asset) (h : w.partPaid = some d) (he : ∃ e, w.yEnd = some e ∧ 19680101 ≤ e)
      (hv : FyBefore w 19830101) : Ref w d
  /-- 구법 제17조③(법률 제3577호, 1983~1985)과 [법리 earlierOfTwo]: 청산일과 이전등기일 중 먼저 이행된 날. -/
  | assetPaid83 (d r) (hi : w.item = .asset) (h : w.paid = some d) (hr : w.registered = some r) (hle : d ≤ r)
      (hv : FyFrom w 19830101) (hu : FyBefore w 19860101) : Ref w d
  | assetReg83 (d p) (hi : w.item = .asset) (h : w.registered = some d) (hp : w.paid = some p) (hle : d ≤ p)
      (hv : FyFrom w 19830101) (hu : FyBefore w 19860101) : Ref w d
  /-- 구법 제17조③(1986~1994), 구 시행령 제36조①2호(1995~1998), 시행령 제68조①(3호): 대금 청산일.
  청산 전 등기·인도 단서의 부존재는 요구하지 않는다. -/
  | assetPaid (d) (hi : w.item = .asset) (h : w.paid = some d) (hv : FyFrom w 19860101) : Ref w d
  /-- 청산 전 이전등기(가장 먼저라는 판단). 구법 제17조③(1983~1994), 구 시행령 제36조①2호, 시행령 제68조①. -/
  | assetFirst (d) (hi : w.item = .asset) (h : w.registered = some d) (hf : w.firstEvent d)
      (hv : FyFrom w 19830101) : Ref w d
  /-- 청산 전 인도. 인도 단서는 법률 제3794호(1986. 1. 1. 이후 개시 사업연도)부터다. -/
  | assetDelivered (d) (hi : w.item = .asset) (h : w.delivered = some d) (hf : w.firstEvent d)
      (hv : FyFrom w 19860101) : Ref w d
  /-- 청산 전 사용수익. 시행령 제68조①(대통령령 제15970호, 1999. 1. 1.)부터다. -/
  | assetUsed (d) (hi : w.item = .asset) (h : w.used = some d) (hf : w.firstEvent d)
      (hv : FyFrom w 19990101) : Ref w d
  /-- 구법 제17조④(~1994), 구 시행령 제36조①3호, 시행령 제68조①(4호): 수탁자의 매매일. -/
  | consign (d) (hi : w.item = .consign) (h : w.consignSold = some d) : Ref w d
  /-- 구법 제17조⑤(~1994), 구 시행령 제36조①4호, 시행령 제71조①1호: 계약상 지급일. -/
  | lease (d) (hi : w.item = .lease) (h : w.dueDate = some d) : Ref w d
  /-- 시행령 제70조①1호 → 소득세법 시행령 제45조: 약정 이자지급일. 1998년 이전은 구 시행령 제36조①8호와 구 시행규칙
  제14조의4②가 같은 제45조를 따르게 했다(2005두50 s27~s31). 비영업대금의 이익은 같은 조 9의2호다: 약정에 의한 이자지급일,
  약정이 없거나 그 전에 지급하면 지급일. -/
  | interest (d) (hi : w.item = .interest ∨ w.item = .interestExpense) (h : w.dueDate = some d) : Ref w d
  /-- [법리 interestOffset, 2005두50 s32] 소득세법 시행령 제45조 9의2호(비영업대금의 이익)를 이자를 대금으로 대체해 정산하기로 한 경우에
  쓴 것이다. 그 정산일이 약정에 의한 이자지급일이고(조문의 글이 아니라 해석이다), 이자지급일의 약정이 없는 것으로 보아도 대체하는 날이 이자지급일이므로 어느 쪽이든 정산일이다.
  법인에는 `interest`와 같은 조문(1998년 이전은 구 시행규칙 제14조의4②)으로 적용된다. -/
  | interestSettled (d) (hi : w.item = .interest) (ho : w.interestOffset = true) (h : w.offsetOn = some d) : Ref w d
  /-- 시행령 제70조①2호 단서: 지급이자를 결산에서 경과기간분으로 손금 계상하면 그 사업연도. -/
  | interestAccrued (d) (hi : w.item = .interestExpense) (h : w.booked = some d) (hv : FyFrom w 19990101) : Ref w d
  /-- 시행령 제70조② → 소득세법 시행령 제46조: 잉여금처분 배당은 처분결의일. -/
  | dividend (d) (hi : w.item = .dividend) (h : w.resolved = some d) (hv : FyFrom w 19990101) : Ref w d
  /-- 시행령 제71조①2호: 지급일이 정해지지 않은 임대료는 받은 날. -/
  | leaseReceived (d) (hi : w.item = .lease) (hn : w.dueDate = none) (h : w.received = some d)
      (hv : FyFrom w 19990101) : Ref w d
  /-- 시행령 제71조① 단서: 결산에서 경과기간분 임대료를 계상하면 그 사업연도. -/
  | leaseAccrued (d) (hi : w.item = .lease) (h : w.booked = some d) (hv : FyFrom w 19990101) : Ref w d
  /-- 구법 제17조⑨(~1994), 시행령 제70조①1호 단서·③(1999~): 금융기관은 실제 수입일. -/
  | finInterest (d) (hi : w.item = .finInterest) (h : w.received = some d) : Ref w d
  /-- 법 제40조①, 시행령 제69조①(1999~2010 원칙): 용역 완료일·인도일. -/
  -- 2010. 12. 30.이 속하는 사업연도부터는 진행률 원칙이므로, 종료일이 그 전인 사업연도에만 쓴다.
  | service (d) (hi : w.item = .service) (h : w.completed = some d)
      (hu : ∃ e, w.yEnd = some e ∧ e < 20101230) : Ref w d
  /-- 구법 제17조⑧, 구 시행령 제36조①7호, 시행령 제69조: 작업진행률 기준(수행한 사업연도).
  계약기간 요건은 `progress` 유형 선택에 담는다. -/
  | progress (d) (hi : w.item = .progress) (h : w.worked = some d) : Ref w d
  /-- 작업진행률을 계산할 수 없으면 인도일. 구 시행령 제36조①7호 단서(대통령령 제15192호, 1997)부터다. -/
  | progressDelivered (d) (hi : w.item = .progress) (h : w.completed = some d) (hu : w.progressUnknown)
      (hv : FyFrom w 19970101) : Ref w d
  /-- [법리 extinctLoss] 법률상 소멸한 채권의 대손은 소멸한 사업연도의 손금. -/
  | lossExtinct (d) (hi : w.item = .lossExtinct) (h : w.extinct = some d) : Ref w d
  /-- 구법 제17조①(손금이 확정된 날)과 [법리 forfeiture, 80도620]: 압수돼 있던 물건에 몰수판결이 확정되면 그와 동시에 국고에
  귀속되므로, 물건을 잃은 손실은 그날 확정된다. 그 가액이 손금이 되는지(벌과금인지)는 말하지 않는다. -/
  | lossForfeited (d) (hi : w.item = .lossForfeited) (h : w.forfeitedOn = some d) : Ref w d
  /-- [법리 writeOffLoss] 소멸하지 않은 채권의 대손은 대손처리한 사업연도의 손금. -/
  | lossClaim (d) (hi : w.item = .lossClaim) (h : w.writtenOff = some d) (hu : w.uncollectible) : Ref w d
  /-- 법 제40조① 권리의무확정주의: 지급의무가 생긴 날. -/
  | cost (d) (hi : w.item = .cost) (h : w.obligationDate = some d) : Ref w d
  /-- 법 제40조①, [법리 exercisable]: 법률상 제한 없이 행사할 수 있는 채권은 취득한 때 확정. -/
  | claim (d) (hi : w.item = .claim) (h : w.claimDate = some d) (hb : ¬ w.legalBar) : Ref w d
  /-- [법리 actualAcquisition] 부외자산의 익금은 실제 취득한 사업연도. -/
  | acquired (d) (h : w.acquired = some d) : Ref w d
  /-- [법리 disputedClaim] 상당한 분쟁이 있는 채권은 판결이 확정된 때. -/
  | disputed (d) (h : w.litigationFinal = some d) (hr : w.disputeReasonable) : Ref w d
  /-- [법리 provisionalReceipt] 가집행선고부 판결로 실제 수령한 금전은 본안 확정 전이라도 수령한 때 성숙·확정. -/
  | provisional (d) (h : w.provisionalReceived = some d) : Ref w d
  /-- 시행령 제69조③(대통령령 제23589호, 2012. 1. 1. 이후 개시 사업연도): 해약 차액은 해약일. -/
  | cancelYear (d) (hi : w.item = .progress) (h : w.cancelled = some d) (hv : FyFrom w 20120101) : Ref w d
  /-- 구법 제17조③(1995~1998), 법 제43조(1999~): 기업회계기준·관행에 따른 계상. [법리 gaap] -/
  | practice (d) (h : w.booked = some d) (hf : w.fairPractice) (hv : FyFrom w 19950101) : Ref w d

/-! ## 결론 -/

/-- [법리 postEvent] 권리 확정 뒤 후발적 사유로 실현되지 않는 것으로 확정되면 과세할 수 없다.
예외: 작업진행률 손익은 시행령 제69조③(2012. 1. 1. 이후 개시 사업연도)에 따라 해약일 사업연도에서 조정하므로
그 전에 개시한 사업연도만 해당한다. -/
def Voided (w : World) : Prop :=
  (∃ c, w.cancelled = some c ∧ w.unrealized) ∧ (w.item ≠ .progress ∨ FyBefore w 20120101)

/-- 그 손익은 문제된 사업연도에 속한다. -/
def Attributed (w : World) : Prop := ∃ d, Ref w d ∧ InYear w d

/-- 그 손익은 문제된 사업연도에 속하지 않는다(기준일이 다른 사업연도이거나 후발적 사유로 소멸). -/
def NotAttributed (w : World) : Prop := (∃ d, Ref w d ∧ OutYear w d) ∨ Voided w

/-- 처분이 전제한 귀속이 맞다. -/
def Upheld (w : World) : Prop := (w.disp = true ∧ Attributed w) ∨ (w.disp = false ∧ NotAttributed w)

/-- 처분이 전제한 귀속이 틀리다. -/
def Struck (w : World) : Prop := (w.disp = true ∧ NotAttributed w) ∨ (w.disp = false ∧ Attributed w)

/-! ## 2027-01 규칙 추가: 기준일의 날짜 없이 정해지는 귀속

위 `Ref`는 기준일의 날짜와 사업연도의 기간이 모두 있어야 쓸 수 있다. 여기서는 판결문이 "그 사업연도에 …했다"라고 직접 말하는 사실이나
사업연도의 이름만으로 정해지는 규칙을 더한다. 위의 정의는 바꾸지 않았다. -/

/-- 사업연도 이름이 `a` 이상 `b` 이하의 연도다. -/
def NameIn (w : World) (a b : Nat) : Prop := ∃ n, w.yName = some n ∧ a ≤ n ∧ n ≤ b

/-- 이 사업연도에 속한다고 보는 규칙. -/
inductive InRule (w : World) : Prop
  /-- 시행령 제71조① 단서(대통령령 제17457호, 2002 사업연도부터): 임대료 지급기간이 1년을 넘으면 이미 경과한 기간에 대응하는
  임대료 상당액이 그 사업연도의 익금이다. [법리 deferredRent, 2008두18939] 임차인이 신축한 건물을 만료 때 무상으로 이전받기로 했으면
  만료 시의 건물 시가(시행령 제72조, 취득 당시의 시가)가 후불 임대료이고 그 가운데 그 사업연도에 대응하는 부분을 익금에 넣는다.
  "대응하는 부분"을 현재가치로 할인하지 않고 기간의 비율로 안분한다는 것은 2022. 1. 27. 선고된 세 판결에만 있다.
  법인세법에서 현재가치 평가는 이를 인정하는 규정이 따로 있어야 하므로(같은 날 선고된 2017두52719 s21, 2017두51983 s29, 2018두39027 s23)
  현재가치로 할인한 금액을 안분한 것은 들지 않는다. 신축가액을 안분한 것도 들지 않는다(2008두18939). -/
  | deferredRent (hi : w.item = .lease) (hg : w.groundLease = true) (ht : w.rentTermOverYear = true)
      (hr : w.rentIncluded = some .endValueProrated) (hv : ∃ n, w.yName = some n ∧ 2002 ≤ n) : InRule w
  /-- 시행령 제68조①3호("양도로 인한 익금 및 손금"의 귀속은 같다)와 [법리 realEstateCost, 2010두17847 s9]: 상품으로 판 부동산의
  매입가액은 확정되었으면 대금을 실제로 치르지 않았어도 그 양도금액이 익금으로 귀속되는 사업연도의 손금이다.
  "특별한 사정이 없는 한"이라는 예외는 `specialReason`으로 드러낸다. -/
  | realEstateCost (hc : w.saleCost = some .realEstatePrice) (hr : w.saleRevenueIn = some true)
      (hp : ∃ p, w.priceFixed = some p) (hx : ¬ w.specialReason) : InRule w
  /-- [법리 retainedReversal, 2017두169 s24] 기업회계의 부채를 손금불산입(유보)했다가 사업양도로 그 부채가 없어지면
  그 사업연도에 손금산입하면서 부(-)의 유보로 조정한다. -/
  | retainedReversal (hr : w.retainedLiability = true) (hg : w.goneByTransfer = true) : InRule w
  /-- 구 시행령 제38조②6호(사채할인발행차금은 사채발행기간 안의 매 사업연도에 균등액을 상각하여야 한다). 1994. 12. 31. 대통령령
  제14468호가 이 호를 없앴고 1995. 1. 1. 이후 개시하는 사업연도분부터 적용하므로(부칙 제2조) 1989~1994 사업연도로 한정한다.
  조문은 앞 사업연도에 더 많이 손금산입한 것이 있는 경우를 따로 정하지 않는다. [법리 bondCatchUp, 2003두278 s11·s12] 제척기간이 지나
  그것을 바로잡지 못하는 때에도 그 뒤 사업연도에는 법령에 따른 상각액을 손금에 넣는다. -/
  | bondDiscount (hb : w.bondDiscountIn = true) (hv : NameIn w 1989 1994) : InRule w
  /-- 법 제42조①(1999~)과 [법리 markdownIgnored, 2007두19683 s8, 2013두25344]: 기업회계기준에 따른 현재가치 평가로 부채의 장부가액을
  줄였어도 법인세에서는 평가 전 가액이 장부가액이다. 그 부채를 평가 전 장부가액보다 적게 갚고 정산하면 그 차액에 해당하는 남은 평가차액은
  상환한 사업연도의 익금이다. 평가 전 장부가액을 모두 갚았으면 이익이 없으므로 들지 않는다.
  제42조① 단서가 드는 평가(`listed`)는 들지 않는다. -/
  | markdownRepaid (d) (hm : w.markdown = some .gaapPresentValue) (ha : w.markdownGap = true)
      (hr : w.repaidOn = some d) (hv : 19990101 ≤ d) : InRule w
  /-- 시행령 제70조②와 소득세법 시행령 제46조(잉여금처분 배당은 처분결의일), [법리 spcDividend, 2012두16299 s16]: 유동화전문회사가
  유동화증권을 모두 상환한 뒤 배당금을 지급하도록 정관 등에 정했어도 수입시기는 처분결의일이다.
  예외 가운데 이름이 적힌 것(대손금으로 처리할 수 없는 납세자)은 받는 자를 법인으로 한정해 빼고, 나머지 "등의 특별한 사정"은
  `specialReason`으로 드러낸다. 시행령 제70조② 단서
  (대통령령 제19328호, 2006. 2. 9.)가 생기기 전에 개시한 사업연도에만 쓴다. -/
  | spcDividend (d) (hi : w.item = .dividend) (hs : w.spcPayer = true) (hp : w.payReserved = true)
      (hc : w.corpReceiver = true) (h : w.resolved = some d) (hy : InYear w d)
      (hv : FyFrom w 19990101) (hu : FyBefore w 20060101) (hx : ¬ w.specialReason) : InRule w

/-- [법리 rescission, 2012두10611 s13·s14, 2016두60201 s8·s9] 해제권의 행사나 부득이한 사유로 계약이 해제되면 원칙적으로 당초 사업연도의
소득에서 빠진다. 예외는 둘이다. (1) 해제일이 속하는 사업연도에서 조정하도록 따로 정한 경우: 작업진행률 손익은 시행령 제69조③이 그렇게
정하지만, [법리 cancelYearScope, 2017두38119] 해제일과 관계없이 2012. 1. 1. 이후 개시하는 사업연도 분의 과세에만 적용된다.
(2) 경상적·반복적 상품판매계약의 해제를 기업회계의 기준이나 관행에 따라 해제일 사업연도에서 차감해 신고해 온 경우.
[법리 presaleNoPractice, 2017두38119, 2016두60201 s33] 아파트 등의 분양계약에는 (2)의 기준이나 관행이 있다고 볼 수 없다.
판결이 "등의 특별한 사정"이라고 남긴 나머지는 `OutRule.rescinded`에서 `specialReason`으로 드러낸다. -/
def Rescinded (w : World) : Prop :=
  (∃ d, w.cancelled = some d) ∧ (w.cancelGround = some .breach ∨ w.cancelGround = some .unavoidable) ∧
    (w.item ≠ .progress ∨ FyBefore w 20120101) ∧
    ∃ k, w.cancelContract = some k ∧ (k = .presale ∨ ¬ w.cancelYearPractice)

/-- 이 사업연도에 속하지 않는다고 보는 규칙. -/
inductive OutRule (w : World) : Prop
  | rescinded (h : Rescinded w) (hx : ¬ w.specialReason) : OutRule w
  /-- [법리 priceCut, 2011두18120 s21, 2011두1245 s31] 사업상 정당한 사유로 대금을 감액하면 특별한 사정이 없는 한 그 감액분은 대금에 대한
  권리가 확정된 사업연도의 소득에 넣을 수 없다. 작업진행률로 계상하는 것은 시행령 제69조③이 따로 있어 들지 않는다. -/
  | priceCut (d) (hi : w.item = .service) (h : w.cancelled = some d) (hj : w.priceCutJustified) (hx : ¬ w.specialReason) :
      OutRule w
  /-- 시행령 제68조①1호("판매로 인한 익금 및 손금"은 인도한 날)와 [법리 matchedCommission, 89누5744 s10, 2008두12320 s26]: 판매에 대응하는
  비용인 판매수수료는 그 판매가 아직 매출로 잡히지 않은 사업연도의 손금이 아니다. -/
  | saleNotRecognized (hc : w.saleCost = some .commission) (hr : w.saleRevenueIn = some false) : OutRule w
  /-- 구법 제17조⑥(~1994 사업연도): 할부판매는 각 사업연도에 회수하였거나 회수할 금액과 이에 대응하는 비용을 그 사업연도에 넣는다.
  회수기일이 오지 않은 매출에 대응하는 판매수수료는 그 사업연도의 손금이 아니다. [법리 matchedCommission]. 1974년 전의 문언은 확인하지 않아
  1975 사업연도부터로 한정한다. -/
  | installmentNotDue (hc : w.saleCost = some .commission) (hn : w.installmentNotDue = true) (hv : NameIn w 1975 1994) :
      OutRule w
  /-- 시행령 제19조 1호(손비는 "판매한 상품"의 매입가액)와 제68조①1호(판매로 인한 손금은 그 상품을 인도한 날): 상품을 사려고
  선급금을 주었더라도 그 상품을 공급받지 못했으면 대응하는 수익이 없어 매입가액이 손금이 되지 않는다([법리 advanceNotCost, 2007두1439 s17]).
  선급금 채권의 대손은 말하지 않는다. -/
  | notSupplied (hc : w.saleCost = some .goodsAdvance) (h : w.notSupplied = true) : OutRule w
  /-- 구법 제17조②과 구 시행규칙 제14조 1호(1975. 3. 3.~1987. 12. 30.의 문언): 인도하지 않은 제품은 대금의 일부를 받고 "당해 물품"을 보관하고 있는 때에만
  인도할 수 있는 상태다. [법리 unspecifiedStock, 81누347 s13] 아직 어느 제품인지 특정되지 않았으면 당해 물품을 보관한다고 할 수 없다. 1987. 12. 31. 개정으로
  "그에 상당한 물품"이 되었으므로 그 전에 끝난 사업연도에만 쓴다. -/
  | notReady (hi : w.item = .goods) (hs : w.endStock = true) (hu : w.unspecified = true)
      (hv : ∃ s, w.yStart = some s ∧ 19750303 ≤ s) (he : ∃ e, w.yEnd = some e ∧ e < 19871231) : OutRule w
  /-- 구법 제17조①과 [법리 priorError, 83누11 s12, 90누943 s10, 2003두6870 s12·s13]: 앞 사업연도에 잘못 계상한 것(과대 계상한 익금,
  가공의 채권)은 그 앞 사업연도의 소득금액을 바로잡을 일이고, 뒤 사업연도의 손금이나 익금 공제가 아니다.
  기업회계를 우선하게 된 1995 사업연도부터는 [법리 gaapPriorError] 구 시행령 제37조의2①5호가 전기오류수정손익을 기업회계 우선에서 뺀다. 이 호는
  1996 사업연도부터 적용되므로(2005두50 s14) 1995 사업연도는 뺀다. 기수로만 적힌 사업연도가 1995년인지는 가려내지 못한다(한계). -/
  | priorError (e n) (he : w.errorName = some e) (hn : w.yName = some n) (hlt : e < n) (hg : n ≠ 1995) : OutRule w
  /-- [법리 mergerSwap, 2008두2330 s13~s15] 합병으로 합병구주가 합병신주로 바뀐 때 신주의 시가가 구주의 취득가액에 못 미쳐도
  그 차액은 평가차손일 뿐 손금이 아니다. 근거가 전부 개정 전 구 법인세법에 손금산입 규정이 없다는 것도 들므로 1998. 12. 31.까지의 합병에만 쓴다. -/
  | mergerSwap (d c k p) (hm : w.mergerSwapOn = some d) (hv : d < 19990101) (hc : w.swapOldCost = some c) (hk : w.swapShares = some k)
      (hp : w.swapPrice = some p) (hlt : k * p < c) : OutRule w
  /-- 구법 제17조①("손금이 확정된 날")과 [법리 accruedBonus, 88누6412 s15]: 사업연도 안에 액수가 정해지지 않은 상여금은 경과한 기간의
  몫이라도 그 사업연도의 손금이 아니다. -/
  | amountLater (d) (hi : w.item = .cost) (h : w.bonusFixedOn = some d) (he : ∃ e, w.yEnd = some e ∧ e < d) : OutRule w
  /-- [법리 exercisableYear, 73누113, 91누1684 s11] 익금은 법률상 권리를 행사할 수 있게 된 사업연도에 속한다. 장래의 조건에 달린 대금은
  조건이 이루어지지 않은 사업연도의 익금이 아니다(민법 제147조①). -/
  | conditionPending (hi : w.item = .asset ∨ w.item = .claim) (hc : w.contingent = true) (h : w.conditionMet = some false) :
      OutRule w

/-- 넓힌 규칙에서 이 사업연도에 속한다. -/
def Inside (w : World) : Prop := Attributed w ∨ InRule w

/-- 넓힌 규칙에서 이 사업연도에 속하지 않는다. -/
def Outside (w : World) : Prop := NotAttributed w ∨ OutRule w

/-- 넓힌 규칙에서 처분이 전제한 귀속이 맞다. -/
def UpheldX (w : World) : Prop := (w.disp = true ∧ Inside w) ∨ (w.disp = false ∧ Outside w)

/-- 넓힌 규칙에서 처분이 전제한 귀속이 틀리다. -/
def StruckX (w : World) : Prop := (w.disp = true ∧ Outside w) ∨ (w.disp = false ∧ Inside w)

theorem upheldX_of_upheld {w : World} (h : Upheld w) : UpheldX w :=
  h.imp (fun ⟨a, b⟩ => ⟨a, Or.inl b⟩) (fun ⟨a, b⟩ => ⟨a, Or.inl b⟩)

theorem struckX_of_struck {w : World} (h : Struck w) : StruckX w :=
  h.imp (fun ⟨a, b⟩ => ⟨a, Or.inl b⟩) (fun ⟨a, b⟩ => ⟨a, Or.inl b⟩)

/-- 처분이 앞 사업연도의 부외부채를 이 사업연도의 익금과 손금에 함께 잘못 넣었어도 그 잘못 때문에 처분이 위법해지지는 않는다.
[법리 properTax, 95누5400] 과세처분의 적법 여부는 정당한 세액을 초과하는지에 따라 판단한다. 소득은 익금 총액에서 손금 총액을 뺀
금액이므로(구법 제9조①, 현행 제14조①), 잘못 넣은 것을 모두 뺀 소득보다 처분이 잡은 소득(`income - cost`)이 크지 않으면 이 잘못으로
정당한 세액을 넘지 않는다. 처분의 다른 부분은 말하지 않는다. -/
def LawfulDespiteError (w : World) : Prop :=
  ∃ a b, w.priorDebtIncome = some a ∧ w.priorDebtCost = some b ∧
    ∀ income cost : Int, income - cost ≤ (income - a) - (cost - b)

/- 반례: 손금보다 익금에 더 넣었으면 이 규칙으로 적법하다고 하지 않는다. -/
example : ¬ LawfulDespiteError { World.base with priorDebtIncome := some 2, priorDebtCost := some 1 } := by
  rintro ⟨a, b, ha, hb, h⟩
  cases ha; cases hb
  have := h 0 0; omega

end VJK.CIT.Timing

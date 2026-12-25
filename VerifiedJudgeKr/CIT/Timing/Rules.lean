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
  /-- 법률상 소멸한 채권의 대손금, 몰수 확정 등으로 권리를 잃은 자산의 손실. -/
  | lossExtinct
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
  /-- 채권·자산에 대한 권리가 법률상 소멸한 날(소멸시효 완성, 몰수 확정 등). -/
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
  /-- 시행령 제70조①1호 → 소득세법 시행령 제45조: 약정 이자지급일. 1998년 이전은 [법리 dueInterest]. -/
  | interest (d) (hi : w.item = .interest ∨ w.item = .interestExpense) (h : w.dueDate = some d) : Ref w d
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
  /-- [법리 extinctLoss] 법률상 소멸한 채권의 대손은 소멸한 사업연도의 손금. 몰수로 잃은 자산도 구법 제17조①의
  "손금이 확정된 날"로 같이 다룬다. -/
  | lossExtinct (d) (hi : w.item = .lossExtinct) (h : w.extinct = some d) : Ref w d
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

end VJK.CIT.Timing

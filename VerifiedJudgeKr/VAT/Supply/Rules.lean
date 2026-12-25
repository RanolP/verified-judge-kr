import VerifiedJudgeKr.Basic

/-!
# 부가가치세 재화의 공급 — 어휘와 규칙

구 부가가치세법(법률 제2934호~제11608호) 제6조, 2013. 7. 1. 이후(법률 제11873호) 제9조·제10조와 각 시행령.
조문 원문은 싣지 않는다. 참조와 버전은 `docs/vat6/rules.json`, 설계 이유는 `docs/vat6/rules_notes.md`.

값 필드는 법원이 인정할 수 있는 원자 사실이다. 판결문이 적지 않을 수 있으면 `none`이다.
`Prop` 필드는 사실로 풀지 않은 평가적 판단이다.
사업의 양도의 "동일성 유지"는 평가(`identityKept`)로만 받는다. 그 판단은 결론과 거의 겹치므로 그것으로 선 증명은 순환 표시를 한다.
-/

namespace VJK.VAT.Supply

/-- 목적물의 종류. -/
inductive Obj
  | realEstate          -- 토지·건물을 나누지 않은 '부동산'
  | building | land | movable | electricity | facilityRight | intangible
  deriving DecidableEq, Repr

/-- 인도·양도의 원인(계약 유형·법률상 원인). -/
inductive Cause
  | sale
  | transfer                     -- 계약 유형을 특정하지 않은 양도
  | exchange | inKind | auction | expropriation | loanReturn
  | processingOwnMaterial      -- 자기가 주요자재를 부담하는 가공계약
  | processingClientMaterial   -- 상대방이 주요자재를 부담하는 임가공
  | materialsToProcessor       -- 임가공을 맡기며 원자재를 내줌
  | securityProvision          -- 질권·저당권·양도담보 목적의 제공
  | taxInKind                  -- 조세 물납
  | trustForCreditor           -- 채무의 담보·변제를 위해 채권자를 수익자로 지정한 신탁 설정
  deriving DecidableEq, Repr

/-- 경매·공매의 종류. 2006. 2. 9.~2008. 2. 21.의 거래는 종류에 따라 공급 여부가 갈린다. -/
inductive AuctionKind
  | taxPublicSale   -- 국세징수법에 따른 공매(수의계약 매각 포함)
  | forced          -- 민사집행법에 따른 강제경매
  | otherCivil      -- 담보권 실행 경매 등 그 밖의 민사집행법상 경매
  deriving DecidableEq, Repr

/-- 그 인도·양도(처분)를 한 사람. `supplier`는 쟁점에서 공급자로 지목된 사람이다(원고가 양수인일 수도 있다).
`trustee`는 2017. 12. 31.까지의 신탁재산 처분에만 쓴다(`Transferred` 참조). -/
inductive Actor
  | supplier | trustee | other
  deriving DecidableEq, Repr

/-- 납세의무자가 영위한 과세사업. -/
inductive Biz
  | rental | manufacture | retail | construction | lodging | realEstateDealing | otherTaxable
  deriving DecidableEq, Repr

/-- 사업 관련 재화를 인도 대신 사용·소비·반출한 모습. -/
inductive Use
  | exemptBusiness     -- 면세사업에 사용·소비
  | nonBusinessCar     -- 영업용이 아닌 용도의 소형승용차 사용
  | otherSiteForSale   -- 직접 판매할 목적으로 다른 사업장에 반출
  | otherSiteMaterial  -- 원료로 쓰려고 다른 사업장에 반출
  | employeePersonal   -- 사업자·사용인 등이 개인 목적으로 사용
  | giftToCustomers    -- 고객·불특정다수인에게 무상 제공
  | sampleToBusiness   -- 다른 사업자에게 견본품 무상 인도
  deriving DecidableEq, Repr

/-- 사업양도에서 승계하지 않은 것. -/
inductive Item
  | receivables | payables | unrelatedRealEstate | employees | debts | contracts | stock | facilities
  deriving DecidableEq, Repr

structure World where
  date : Date                       -- 거래(공급·사용) 시점
  object : Option Obj
  cause : Option Cause
  auctionKind : Option AuctionKind  -- `cause = .auction`일 때의 종류
  demolitionCompensation : Option Bool  -- `cause = .expropriation`일 때, 소유자가 철거하는 조건으로 대가를 받았는가
  actor : Option Actor
  business : Option Biz             -- 법원이 인정한, 공급자가 영위한 과세사업
  usedInBusiness : Option Bool      -- 목적물이 그 사업에 쓰이거나 그 사업의 거래 대상이었는가
  acquisitionsInPeriod : Option Nat -- 한 과세기간의 부동산 취득 횟수(이상)
  salesInPeriod : Option Nat        -- 같은 과세기간의 부동산 판매 횟수(이상)
  closedOn : Option Date            -- 사업 폐지일
  contractedOn : Option Date        -- 공급의 상대방·시기·가액을 확정할 수 있는 계약 등이 성립한 날
  heldAtClosure : Option Bool       -- 폐업 때 남아 있던 재화인가
  inputDeducted : Option Bool       -- 취득 때 매입세액이 공제되었는가
  use : Option Use
  paid : Option Bool                -- 대가를 받았는가
  excluded : Option (List Item)     -- 사업양도에서 승계하지 않은 것의 전부
  transfereeSimplified : Option Bool     -- 양수인이 간이과세자(과세특례자)
  transfereeSameBusiness : Option Bool   -- 양수인이 양도인의 사업을 이어서 했는가
  sellingExpenseDeducted : Option Bool    -- 구입비를 판매부대비용으로 전액 손금산입
  vatCollectedAndPaid : Option Bool      -- 양도인이 세액을 거래징수해 신고·납부
  -- 평가적 원시 술어
  exemptBeforeCompletion : Bool  -- 건물의 준공취득 전에 그 부분을 면세사업용으로 쓰기로 확정했다
  leasedPendingSale : Prop          -- 분양 목적 건물을 분양될 때까지 일시적·잠정적으로 임대한 것이다
  businessPurpose : Prop            -- 사업상의 목적(시행규칙 제1조①)
  unrelatedToBusiness : Prop        -- 사업과 직접 관계없는 사용·소비
  priceInMainSupply : Prop          -- 증여 재화의 대가가 주된 공급대가에 포함
  propertyValue : Prop              -- 무체물의 재산적 가치
  identityKept : Prop               -- 사업장별 물적·인적 시설과 권리의무를 포괄 양도해 사업의 동일성을 유지하며 경영주체만 교체

def World.base : World where
  date := 19900101
  object := none
  cause := none
  auctionKind := none
  demolitionCompensation := none
  actor := none
  business := none
  usedInBusiness := none
  acquisitionsInPeriod := none
  salesInPeriod := none
  closedOn := none
  contractedOn := none
  heldAtClosure := none
  inputDeducted := none
  use := none
  paid := none
  excluded := none
  transfereeSimplified := none
  transfereeSameBusiness := none
  sellingExpenseDeducted := none
  vatCollectedAndPaid := none
  exemptBeforeCompletion := false
  leasedPendingSale := False
  businessPurpose := True
  unrelatedToBusiness := True
  priceInMainSupply := False
  propertyValue := True
  identityKept := False

/-! ## 재화 (법 제1조②, 시행령 제1조; 2013. 7. 1. 이후 법 제2조 제1호) -/

/-- 유체물과 동력은 재화다. 시설이용권·무체물은 재산적 가치가 있어야 한다. -/
def Goods (w : World) : Prop :=
  w.object = some .building ∨ w.object = some .land ∨ w.object = some .realEstate ∨
  w.object = some .movable ∨
  w.object = some .electricity ∨
  ((w.object = some .facilityRight ∨ w.object = some .intangible) ∧ w.propertyValue)

/-! ## 사업자 (법 제2조; 시행규칙 제1조①) -/

/-- 시행규칙 제1조① 후단: 사업상의 목적으로 1과세기간에 1회 이상 취득하고 2회 이상 판매. -/
def DealerByCount (w : World) : Prop :=
  w.businessPurpose ∧ (∃ a, w.acquisitionsInPeriod = some a ∧ 1 ≤ a) ∧
  (∃ s, w.salesInPeriod = some s ∧ 2 ≤ s)

/-- 사업자로서 그 목적물을 공급: 영위하던 과세사업의 재화이거나, 횟수 기준의 부동산매매업. -/
def AsBusiness (w : World) : Prop :=
  ((∃ b, w.business = some b) ∧ w.usedInBusiness = some true) ∨
  (DealerByCount w ∧ (w.object = some .building ∨ w.object = some .land ∨ w.object = some .realEstate))

/-! ## 공급 (법 제6조①·제9조①, 시행령 제14조①·제18조①) -/

/-- 인도·양도가 되는 원인. 임가공(시행령 제14조① 제2호의 반대해석)·원자재 반출·담보·물납은 뺀다.
[법리] 채무의 담보·변제를 위해 신탁을 설정하며 채권자를 수익자로 지정해도 위탁자의 수익자에 대한 별도의 공급은
없다(2014두6111, 2014두47099). -/
def TransferCause : Cause → Prop
  | .sale | .transfer | .exchange | .inKind | .auction | .expropriation | .loanReturn | .processingOwnMaterial => True
  | .processingClientMaterial | .materialsToProcessor | .securityProvision | .taxInKind | .trustForCreditor => False

/-- 경매가 공급이 되는 때. 시행령 제14조③(대통령령 제19330호, 2006. 2. 9. 신설)이 국세징수법 공매와 강제경매를,
대통령령 제20626호(2008. 2. 22.)가 담보권 실행 경매 등까지 공급에서 뺐다. 두 영 모두 부칙 제2조에 따라 시행 뒤 공급분부터 적용한다.
그 사이의 거래는 `otherCivil`임이 인정되어야 공급으로 증명된다. -/
def AuctionSupplies (w : World) : Prop :=
  w.date < 20060209 ∨ (w.date < 20080222 ∧ w.auctionKind = some .otherCivil)

/-- 수용이 공급이 되는 때. 시행령 제14조④(대통령령 제19892호, 2007. 2. 28. 신설, 부칙 제2조)는 수용절차에서 소유자가
재화를 철거하는 조건으로 대가를 받는 경우를 공급에서 뺐다. 대통령령 제24359호(2013. 2. 15. 시행, 부칙 제2조: 시행 후
공급분부터)가 "철거하는 조건"을 없애 그 뒤에는 대가를 받는 수용이 모두 공급이 아니다. -/
def ExpropriationSupplies (w : World) : Prop :=
  w.date < 20070228 ∨ (w.date < 20130215 ∧ w.demolitionCompensation = some false)

/-- 뒤 개정 때문에 이 규칙이 결론을 모르는 부분. 값이 감춰져 있어 긍정도 부정도 증명되지 않는다(공리가 아니다).
`amendment`는 그 개정의 공포번호다. 사건의 가정으로 받지 않는다. -/
opaque Undetermined (amendment : String) (w : World) : Prop

/-- 원인 `c`에 의한 인도·양도가 그 거래 시점에 공급의 원인이 된다. -/
def TransferredBy (w : World) : Cause → Prop
  | .auction => AuctionSupplies w
  | .expropriation => ExpropriationSupplies w
  | c => TransferCause c

/-- 지목된 공급자가 인도·양도했다. 수탁자가 처분한 신탁재산은 위탁자·수익자의 양도가 아니다
([법리] 신탁재산 처분의 공급자는 수탁자, 2012두22485). 이 법리는 2017. 12. 31.까지의 거래에만 맞다. 2018. 1. 1.부터는
법 제10조⑧(법률 제15223호)이 원칙적으로 위탁자를 공급자로 본다. 그 뒤 거래는 이 어휘의 범위 밖이다. -/
def Transferred (w : World) : Prop :=
  w.actor = some .supplier ∧ ∃ c, w.cause = some c ∧ TransferredBy w c

/-- 사업자의 재화 공급(법 제6조① 본문 요건). 제6조⑥의 제외는 `Excluded`로 따로 둔다. -/
def Supplied (w : World) : Prop := Goods w ∧ AsBusiness w ∧ Transferred w

/-- 공급 시점까지 폐업하지 않았다(폐업일이 거래일보다 뒤이거나 같다). -/
def OpenAtSupply (w : World) : Prop := ∃ d, w.closedOn = some d ∧ w.date ≤ d

/-- [법리] 공급의 원인(상대방·시기·가액을 확정할 수 있는 계약 등)이 폐업 전에 생겼으면 인도가 폐업 뒤여도
폐업 전에 공급한 것이다(구 시행령 제21조① 단서의 해석, 2005두10453). -/
def CausedBeforeClosure (w : World) : Prop :=
  ∃ c d, w.contractedOn = some c ∧ w.closedOn = some d ∧ c ≤ d

/-! ## 사업의 양도 (법 제6조⑥ 제2호·제10조⑧ 제2호, 시행령 제17조②·제23조) -/

/-- 승계에서 빼도 되는 것. 사업과 무관한 토지·건물은 1999. 1. 1.(대통령령 제15973호)부터. -/
def Omissible (d : Date) : Item → Prop
  | .receivables | .payables => True
  | .unrelatedRealEstate => 19990101 ≤ d
  | _ => False

/-- 사업양도. 승계하지 않은 것이 모두 문언상 빼도 되는 것이거나,
[법리] business_identity: 사업의 동일성을 유지하며 경영주체만 교체했다(종업원 등이 승계되지 않아도 된다, 2006두17895).
둘째 갈래 때문에 승계 목록만으로는 `¬ BusinessTransfer`가 나오지 않는다. 부정 결론은 `NotBusinessTransfer`로 말한다.
일반과세자→간이과세자 양도는 2000. 1. 1.~2006. 2. 8. 제외(대통령령 제16661호, 제19330호가 삭제).
1999. 1. 1.~2006. 12. 31.에는 양도인이 세액을 신고·납부하면 공급으로 본다(법 제6조⑥ 단서).
2014. 1. 1. 이후 양도는 대리납부 단서(법률 제12167호 부칙 제5조)를 말할 필드가 없어 사업양도라는 결론도 그 부정도 내지 않는다.
마지막 두 항은 `NotBusinessTransfer`의 셋째·넷째 갈래를 배제해 두 결론이 함께 서지 않게 한다. -/
def BusinessTransfer (w : World) : Prop :=
  ((∃ l, w.excluded = some l ∧ ∀ i ∈ l, Omissible w.date i) ∨ w.identityKept) ∧
  (20000101 ≤ w.date ∧ w.date < 20060209 → w.transfereeSimplified = some false) ∧
  (19990101 ≤ w.date ∧ w.date < 20070101 → w.vatCollectedAndPaid = some false) ∧
  (20140101 ≤ w.date → Undetermined "12167" w) ∧
  ¬ (w.date < 20060209 ∧ w.transfereeSameBusiness = some false) ∧
  ¬ (DealerByCount w ∧ (w.object = some .building ∨ w.object = some .realEstate))

/-- 사업양도가 아니라고 사실에서 말할 수 있는 경우. -/
def NotBusinessTransfer (w : World) : Prop :=
  -- 시행령 제17조② 괄호(대통령령 제16661호): 간이과세자 양수
  (20000101 ≤ w.date ∧ w.date < 20060209 ∧ w.transfereeSimplified = some true) ∨
  -- 법 제6조⑥ 제2호 단서(법률 제5585호~제8142호 전)
  (19990101 ≤ w.date ∧ w.date < 20070101 ∧ w.vatCollectedAndPaid = some true) ∨
  -- [법리] 동일성을 유지하며 경영주체만 바꾸는 것이어야 한다. 2006. 2. 9. 전에는 업종 변경 허용 조문이 없다.
  (w.date < 20060209 ∧ w.transfereeSameBusiness = some false) ∨
  -- [법리] 임대업 등록 뒤 일시 임대한 건물이라도 부동산매매업자의 사업활동으로 양도하면 사업양도가 아니다
  -- (95누92, 2010두29192). 부동산매매업은 횟수 기준(시행규칙 제1조①)으로만 끌어낸다.
  (DealerByCount w ∧ (w.object = some .building ∨ w.object = some .realEstate))

/-- 공급으로 보지 않는 것(법 제6조⑥ 각호). -/
def Excluded (w : World) : Prop :=
  BusinessTransfer w ∨ w.cause = some .securityProvision ∨
  (20000101 ≤ w.date ∧ w.cause = some .taxInKind)

/-! ## 공급 의제 (법 제6조②~④·제10조, 시행령 제15조·제16조) -/

/-- 매입세액 불공제 재화를 빼는 요건. `since` 전에는 조문에 요건이 없다. -/
def InputOk (since : Date) (w : World) : Prop := since ≤ w.date → w.inputDeducted = some true

/-- 폐업 시 잔존재화(법 제6조④). 조문이 "잔존하는 재화"라 하므로 재화여야 한다(`Goods`). 공제 요건은 2007. 1. 1.(법률 제8142호)부터.
폐업 전에 공급한 재화는 공급시기가 폐업 뒤여도 폐업일에 공급한 것이므로(법 제9조④, 시행령 제21조① 단서)
잔존재화가 아니다([법리] 95누12132, 91누6221, 2005두10453). -/
def ClosureSupply (w : World) : Prop :=
  Goods w ∧ (∃ b, w.business = some b) ∧ (∃ d, w.closedOn = some d) ∧ w.heldAtClosure = some true ∧
  InputOk 20070101 w ∧ ¬ CausedBeforeClosure w

/-- 자기 사업과 관련하여 생산·취득한 재화(법 제6조②③). 자가·개인적 공급과 사업상 증여의 공통 요건. -/
def OwnBusinessGoods (w : World) : Prop :=
  (∃ b, w.business = some b) ∧ w.usedInBusiness = some true

/-- 건물(토지와 나누지 않은 '부동산'을 포함). -/
def IsBuilding (w : World) : Prop := w.object = some .building ∨ w.object = some .realEstate

/-- 면세사업 사용이어도 자가공급이 아닌 건물.
* [법리] 분양될 때까지의 일시적·잠정적 임대(83누30, 90누2383).
* [법리] 준공취득 전에 면세사업용으로 확정했으면 과세사업용으로 취득해 전용한 것이 아니다(86누422. 제도가 과세사업을
  위해 취득한 재화의 전용을 겨냥한다는 점은 91누13229).
두 법리 모두 건물 사안에서 나와 건물에만 건다. 다른 재화의 취득 목적은 이 규칙이 묻지 않는다. -/
def NoConversion (w : World) : Prop := IsBuilding w ∧ (w.leasedPendingSale ∨ w.exemptBeforeCompletion = true)

/-- 자가공급. 면세사업 사용(시행령 제15조① 제1호, 공제 요건 2008. 2. 22.부터), 비영업용 소형승용차
(같은 항 제2호, 1979. 1. 1.부터 공제 요건), 판매목적 타사업장 반출(같은 조 ②). -/
def SelfSupply (w : World) : Prop :=
  OwnBusinessGoods w ∧
  ((w.use = some .exemptBusiness ∧ ¬ NoConversion w ∧ InputOk 20080222 w) ∨
   (w.use = some .nonBusinessCar ∧ InputOk 19790101 w) ∨
   (w.use = some .otherSiteForSale ∧ (19840101 ≤ w.date → Undetermined "11285" w)))

/-- 개인적 공급(시행령 제16조①). 공제 요건은 2002. 1. 1.(대통령령 제17460호)부터. 대가가 낮은 경우는
시가를 어휘에 두지 않아 무상만 다룬다. -/
def PersonalSupply (w : World) : Prop :=
  OwnBusinessGoods w ∧ w.use = some .employeePersonal ∧ w.unrelatedToBusiness ∧ w.paid = some false ∧ InputOk 20020101 w ∧
  (20190101 ≤ w.date → Undetermined "16101" w)

/-- 사업상 증여(시행령 제16조②). 주된 대가에 포함된 것과 견본품은 아니다. 공제 요건은 1983. 1. 1.부터.
[법리] 법인의 손금에 전액 산입되는 판매부대비용은 공급대가에 포함된다(96누5063). -/
def BusinessGift (w : World) : Prop :=
  OwnBusinessGoods w ∧ w.use = some .giftToCustomers ∧ ¬ w.priceInMainSupply ∧
  w.sellingExpenseDeducted ≠ some true ∧ InputOk 19830101 w ∧ (20120202 ≤ w.date → Undetermined "23595" w)

/-! ## 부정 결론에 쓰는 보조 정리 -/

theorem not_supplied_of_cause {w : World} {c : Cause} (h : w.cause = some c) (hc : ¬ TransferCause c) :
    ¬ Supplied w := by
  intro ⟨_, _, _, c', h', hc'⟩
  rw [h] at h'
  cases h'
  apply hc
  cases c <;> first | exact hc' | trivial

/-- 수탁자 처분(`a = .trustee`)은 법 제10조⑧ 시행(2018. 1. 1.) 전이어야 한다. -/
theorem not_supplied_of_actor {w : World} {a : Actor} (h : w.actor = some a) (ha : a ≠ .supplier)
    (_hd : a = .trustee → w.date < 20180101) : ¬ Supplied w := by
  intro ⟨_, _, h', _⟩
  rw [h] at h'
  exact ha (Option.some.inj h')

/-! ## 시기 조건의 경계 (전날과 시행일) -/

private def auctionSale (d : Date) (k : AuctionKind) : World :=
  { World.base with date := d, object := some .building, business := some .rental, usedInBusiness := some true,
                    cause := some .auction, auctionKind := some k, actor := some .supplier }

private def expropriated (d : Date) : World :=
  { auctionSale d .otherCivil with cause := some .expropriation, demolitionCompensation := some true }

private theorem sold_of (w : World) (ho : w.object = some .building) (hb : w.business = some .rental)
    (hu : w.usedInBusiness = some true) (ha : w.actor = some .supplier) {c : Cause} (hc : w.cause = some c)
    (h : TransferredBy w c) : Supplied w :=
  ⟨Or.inl ho, Or.inl ⟨⟨_, hb⟩, hu⟩, ha, c, hc, h⟩

example : Supplied (auctionSale 20060208 .forced) :=
  sold_of _ rfl rfl rfl rfl rfl (Or.inl (show (20060208 : Nat) < 20060209 by decide))
example : ¬ Supplied (auctionSale 20060209 .forced) := by
  intro ⟨_, _, _, c, hc, h⟩; cases hc
  simp [TransferredBy, AuctionSupplies, auctionSale, World.base] at h
example : Supplied (auctionSale 20080221 .otherCivil) :=
  sold_of _ rfl rfl rfl rfl rfl (Or.inr ⟨show (20080221 : Nat) < 20080222 by decide, rfl⟩)
example : ¬ Supplied (auctionSale 20080222 .otherCivil) := by
  intro ⟨_, _, _, c, hc, h⟩; cases hc
  simp [TransferredBy, AuctionSupplies, auctionSale, World.base] at h
example : Supplied (expropriated 20070227) :=
  sold_of _ rfl rfl rfl rfl rfl (Or.inl (show (20070227 : Nat) < 20070228 by decide))
example : ¬ Supplied (expropriated 20070228) := by
  intro ⟨_, _, _, c, hc, h⟩; cases hc
  simp [TransferredBy, ExpropriationSupplies, expropriated, auctionSale, World.base] at h
example : Supplied { expropriated 20130214 with demolitionCompensation := some false } :=
  sold_of _ rfl rfl rfl rfl rfl (Or.inr ⟨show (20130214 : Nat) < 20130215 by decide, rfl⟩)
example : ¬ Supplied { expropriated 20130215 with demolitionCompensation := some false } := by
  intro ⟨_, _, _, c, hc, h⟩; cases hc
  rcases h with h | ⟨h, _⟩
  · exact absurd h (show ¬ (20130215 : Nat) < 20070228 by decide)
  · exact absurd h (show ¬ (20130215 : Nat) < 20130215 by decide)

end VJK.VAT.Supply

import VerifiedJudgeKr.Basic

/-!
# 부가가치세 납세의무자(사업자) (명제 규칙)

조문 원문은 싣지 않는다. 참조(경로·공포번호·sha256)는 `docs/vat3/rules.json`에 있다.
판례 법리에서 온 규칙은 `[법리]`로 표시하고 출처를 `rules.json`의 `doctrines`에 적는다.

질문: 판단 대상자 X가 문제된 공급에 관하여 부가가치세를 납부할 의무가 있는가(`Liable`).
`Liable`은 면세·과세표준·세액을 보지 않는다. 그래서 `Liable w`는 처분 전체의 적법을 말하지 않는다.

조문이 영리 목적·사업자등록·거래징수 여부를 요건으로 두지 않으므로 그런 사실의 필드는 없다.

`World`의 `Prop` 필드는 원자 사실로 풀지 못한 평가적 판단이다. 사람 검토 전이다.
-/

namespace VJK.VAT.Taxpayer

/-- 문제된 공급의 거래행위를 누가 했는가(X 기준). -/
inductive Party
  /-- X 자신. -/
  | subject
  /-- X의 위탁을 받은 위탁매매인·대리인. -/
  | consignee
  /-- X가 다른 자의 명의를 빌려 거래했거나 명의만 다른 자의 것이다. -/
  | underOtherName
  /-- X가 스스로 거래(매도·납품)했고 그 거래의 명의만 다른 자의 것을 빌렸다. 누가 거래했는지가 사실로 인정된 경우다. -/
  | borrowedName
  /-- X와 따로 적힌 다른 사람·법인. -/
  | another
  /-- 신탁재산을 처분한 수탁자(X가 아니다). -/
  | trustee
  /-- X가 구성원인 단체(그 단체의 명의·계산). -/
  | organization
  /-- X와 공유하는 자(그의 지분). -/
  | coOwner
  deriving Repr, DecidableEq

/-- 단체의 종류(사실). -/
inductive OrgKind
  /-- 구 주택건설촉진법에 따라 설립된 재건축조합. -/
  | rebuildUnion
  | other
  deriving Repr, DecidableEq

structure World where
  -- 거래의 사실
  supplier : Option Party
  /-- X가 그 공급된 재산을 맡긴 신탁의 위탁자다. -/
  xIsSettlor : Bool
  /-- 처분이 과세한 과세기간의 연도 또는 공급 연도. 신탁 조문의 버전을 가른다. -/
  supplyYear : Option Nat
  /-- X가 공급한 재화·용역의 판매·제공 자체를 업으로 경영한다(예: 그 물품의 도매·소매업). -/
  runsSameLine : Bool
  /-- X가 (문제된 공급과 같은 업인지는 묻지 않고) 사업을 경영한다. -/
  runsBusiness : Bool
  /-- 공급한 것이 부동산(신축 판매 포함)이다. -/
  realEstate : Bool
  /-- 한 과세기간 안의 부동산 취득 횟수와 판매 횟수. -/
  acquisitionsInPeriod : Option Nat
  salesInPeriod : Option Nat
  /-- X가 공급받는 자에게서 부가가치세를 거래징수했는지. -/
  collected : Option Bool
  -- 단체의 사실
  orgKind : Option OrgKind
  /-- 단체가 주무관청의 허가를 받아 설립되었다. -/
  orgPermitted : Bool
  /-- 단체가 주무관청의 인가를 받아 설립되었거나 법령에 따라 주무관청에 등록했다. -/
  orgAuthorizedOrRegistered : Bool
  /-- 단체의 설립일. -/
  orgEstablished : Option Date
  -- 평가적 원시 술어
  /-- 단체가 법인으로 등기되지 않았다(법인격이 없다). -/
  unincorporated : Prop
  /-- `DeemedCorporation` 밖의 이유로, 단체가 구성원과 별개의 납세 주체다. -/
  separateGroup : Prop
  /-- 부가가치를 창출할 정도의 사업형태를 갖추었다. -/
  bizForm : Prop
  /-- 계속적·반복적인 의사로 공급한다. -/
  continuingIntent : Prop
  /-- 그 공급이 X가 영위하는 사업의 범위 안에서 이와 관련 또는 부수하여 이루어졌다. -/
  incidental : Prop
  /-- 부동산의 매매·중개를 사업목적으로 나타내어 판매했다. -/
  declaredSaleBusiness : Prop
  /-- 사업상의 목적으로 취득·공급했다. -/
  businessPurpose : Prop
  /-- 거래의 귀속이 명의일 뿐이고 사실상 X에게 귀속된다. -/
  substantivelyOwn : Prop
  /-- `another`로 적힌 공급자가 X와 같은 법인격이다. -/
  samePerson : Prop
  /-- 공유자가 그의 지분 공급에 관하여 사업자다. -/
  coOwnerIsBusiness : Prop
  /-- 2022. 1. 1. 이후 신탁 공급에서 위탁자를 납세의무자로 하는 사유(제3조 제3항, 법률 제17653호 부칙 제5조). -/
  settlorPaysUnderSec3 : Prop
  /-- 2018~2021년 담보신탁에서 수탁자가 위탁자의 채무이행을 위해 처분했다(구 제10조 제8항 단서). -/
  securityDisposal : Prop

def World.base : World where
  supplier := none
  xIsSettlor := false
  supplyYear := none
  runsSameLine := false
  runsBusiness := false
  realEstate := false
  acquisitionsInPeriod := none
  salesInPeriod := none
  collected := none
  orgKind := none
  orgPermitted := false
  orgAuthorizedOrRegistered := false
  orgEstablished := none
  unincorporated := False
  separateGroup := False
  bizForm := False
  continuingIntent := False
  incidental := False
  declaredSaleBusiness := False
  businessPurpose := False
  substantivelyOwn := False
  samePerson := False
  coOwnerIsBusiness := False
  settlorPaysUnderSec3 := False
  securityDisposal := False

/-- 뒤 개정 때문에 이 규칙이 결론을 모르는 부분. 값이 감춰져 있어 긍정도 부정도 증명되지 않는다(공리가 아니다).
`amendment`는 그 개정의 공포번호다. 사건의 가정으로 받지 않는다. -/
opaque Undetermined (amendment : String) (w : World) : Prop

/-! ## 단체 -/

/-- 인가·등록 단체를 법인으로 보는 것은 1994. 1. 1. 이후의 소득·행위부터다(대통령령 제14076호 부칙 ②).
그 날 이후에 설립한 단체의 공급은 모두 그 뒤의 것이므로 설립일로도 보일 수 있다. -/
def AuthorizedRuleApplies (w : World) : Prop :=
  (∃ y, w.supplyYear = some y ∧ 1994 ≤ y) ∨ ∃ d, w.orgEstablished = some d ∧ 19940101 ≤ d

/-- 법인격이 없는 사단이다: 법원이 그렇게 평가했거나, [법리 rebuild_union] 주택건설촉진법에 따라 설립된 재건축조합은 민법상의 비법인사단에
해당한다(2003다4969, 2000다10246). -/
def Unincorporated (w : World) : Prop := w.unincorporated ∨ w.orgKind = some .rebuildUnion

/-- 법인으로 보는 미등기 단체.
허가: 국세기본법 시행령 제8조 제1호(~1993), 1994. 1. 1.부터 같은 호(대통령령 제14076호), 1995. 1. 1.부터
국세기본법 제13조 제1항 제1호(법률 제4810호). 인가·등록: 1994. 1. 1. 이후.
2008년부터의 "수익을 구성원에게 분배하지 아니하는 것" 요건(법률 제8830호)과 제13조 제1항 제2호(재단),
제2항(신청·승인)은 옮기지 않았다. -/
def DeemedCorporation (w : World) : Prop :=
  Unincorporated w ∧
    (w.orgPermitted = true ∨ (w.orgAuthorizedOrRegistered = true ∧ AuthorizedRuleApplies w))

/-- 단체가 구성원과 별개의 납세 주체다(구 부가가치세법 제2조 제2항). -/
def SeparateEntity (w : World) : Prop := DeemedCorporation w ∨ w.separateGroup

/-! ## 누구의 공급인가 -/

/-- X가 그 공급을 한 자로 세법상 취급되는가. 열거한 길 밖에는 X의 공급이 아니다.
[법리 trust_supplier] 2012두22485: 납세의무자는 손익의 귀속이 아니라 거래행위를 기준으로 정하므로, 수탁자의 처분은
조문이 따로 정하지 않는 한 위탁자·수익자의 공급이 아니다. -/
inductive Supplies (w : World) : Prop
  /-- 구 제2조 제1항: 공급하는 자. -/
  | own : w.supplier = some .subject → Supplies w
  /-- 구 제6조 제5항: 위탁매매·대리에서는 위탁자·본인이 직접 공급한 것으로 본다. -/
  | consigned : w.supplier = some .consignee → Supplies w
  /-- 국세기본법 제14조 제1항: 명의가 아니라 사실상 귀속되는 자. -/
  | substance : w.supplier = some .underOtherName → w.substantivelyOwn → Supplies w
  /-- 국세기본법 제14조 제1항: 거래의 귀속이 명의일 뿐이고 사실상 귀속되는 자가 따로 있으면 그를 납세의무자로 한다. X가 스스로 거래하면서
  명의만 빌렸으면 그 거래가 사실상 귀속되는 자는 X다. -/
  | borrowed : w.supplier = some .borrowedName → Supplies w
  /-- 같은 법인격이면 X의 공급이다. -/
  | identity : w.supplier = some .another → w.samePerson → Supplies w
  /-- 단체가 별개의 주체가 아니면 구성원의 공동사업이다. -/
  | joint : w.supplier = some .organization → ¬ SeparateEntity w → Supplies w
  /-- 구 제10조 제8항(법률 제15223호, 2018. 1. 1.~2021. 12. 31. 공급분): 위탁자. -/
  | trust2018 (y : Nat) : w.supplier = some .trustee → w.xIsSettlor = true → w.supplyYear = some y → 2018 ≤ y → y < 2020 →
      ¬ w.securityDisposal → Supplies w
  /-- 2020. 1. 1. 이후 수탁자 명의 매매: 지정개발자 정비사업의 처분은 수탁자가 공급한다(법률 제16845호 부칙 제3조).
  그 사업인지 말할 필드가 없어 2020·2021년은 결론을 모른다. -/
  | trust2020 (y : Nat) : w.supplier = some .trustee → w.xIsSettlor = true → w.supplyYear = some y → 2020 ≤ y → y < 2022 →
      ¬ w.securityDisposal → Undetermined "16845" w → Supplies w
  /-- 제3조 제2항·제3항(법률 제17653호, 2022. 1. 1. 이후): 위탁자가 납세의무자인 사유가 있는 경우. -/
  | trust2022 (y : Nat) : w.supplier = some .trustee → w.xIsSettlor = true → w.supplyYear = some y →
      2022 ≤ y →
      w.settlorPaysUnderSec3 → Supplies w

/-! ## 사업자인가 -/

/-- 부동산매매업으로 보는 경우. 부가가치세법 시행규칙 제1조 제1항(재무부령 제1266호, 1977. 7. 1.~),
2001. 4. 3.부터 같은 조 제2항(재정경제부령 제193호), 2013. 7. 1.부터 제2조 제2항(기획재정부령 제355호).
요건은 같아 시행 기간을 나누지 않는다. -/
def DeemedRealEstateDealer (w : World) : Prop :=
  w.realEstate = true ∧
    (w.declaredSaleBusiness ∨
      (w.businessPurpose ∧ (∃ a, w.acquisitionsInPeriod = some a ∧ 1 ≤ a) ∧ ∃ s, w.salesInPeriod = some s ∧ 2 ≤ s))

/-- 그 공급에 관하여 "사업상 독립적으로 공급하는 자"인 길. 하나라도 서면 사업자다. -/
inductive InBusiness (w : World) : Prop
  /-- [법리] 84누629 등: 사업형태를 갖추고 계속적·반복적인 의사로 공급. -/
  | form : w.bizForm → w.continuingIntent → InBusiness w
  /-- 부가가치세법 제2조 제1항, [법리 self_supply] 86누622·88누11339: 당해 공급 자체를 사업으로 하는 자. -/
  | sameLine : w.runsSameLine = true → InBusiness w
  /-- [법리] 86누622·88누11339: 자기 사업의 범위 안에서 관련·부수하여 공급하는 자. -/
  | incidental : w.runsBusiness = true → w.incidental → InBusiness w
  /-- 시행규칙 제1조 제1항. -/
  | dealer : DeemedRealEstateDealer w → InBusiness w

/-- 국세기본법 제25조 제1항: 공유물에 관한 국세의 연대납세의무. 공유자 지분의 부가가치세는 그가 사업자일 때 생긴다. -/
def JointForCoOwner (w : World) : Prop := w.supplier = some .coOwner ∧ w.coOwnerIsBusiness

/-- X가 그 공급의 부가가치세를 납부할 의무가 있다. -/
def Liable (w : World) : Prop := (Supplies w ∧ InBusiness w) ∨ JointForCoOwner w

/-- [법리 collection_irrelevant] 사업자는 공급을 받는 자에게서 실제로 거래징수를 했는지에 관계없이 납세의무를 부담한다(2006두13855, 90누6958 s8).
거래징수를 했든 못 했든 납부할 의무가 있다는 꼴로 말한다. -/
def LiableRegardless (w : World) : Prop := ∀ b, Liable { w with collected := b }

/-! ## 보조 정리 -/

theorem not_liable_of_not_supplies {w : World} (h : ¬ Supplies w) (hc : w.supplier ≠ some .coOwner) :
    ¬ Liable w := fun
  | .inl ⟨hs, _⟩ => h hs
  | .inr ⟨hco, _⟩ => hc hco

end VJK.VAT.Taxpayer

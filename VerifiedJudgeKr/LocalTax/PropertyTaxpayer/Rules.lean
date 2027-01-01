import VerifiedJudgeKr.Basic

/-!
# 재산세(구 종합토지세 포함) 납세의무자 (명제 규칙)

대상 조문: 구 지방세법 제182조(1962~2004 재산세), 제234조의9(1990~2004 종합토지세), 제183조(2005~2010),
지방세법 제107조(2011~), 시행령 제73조(취득의 시기). 조문 원문은 싣지 않는다. 연혁표는 `docs/prop107/versions.md`.

* 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
* 납세의무는 여러 갈래의 선언이다. 갈래 하나를 부정하는 결론은 `rules.json`의 `weak_goals`에 든다.
* `[법리]`는 판결문이 일반 명제로 적은 해석이다. 출처는 `rules.json`의 `doctrines`에 있다.
* `ActualOwner`의 갈래는 이 영역 판결에 나온 취득·보유 관계 가운데 근거 규칙이 있는 것만 든다.
  갈래가 없다는 것은 사실상 소유자가 아니라는 뜻이 아니라 이 모형이 말하지 못한다는 뜻이다. 예외는 매수인의 미완납처럼
  갈래 안에 조건으로 적은 것뿐이다.
* 예외: `reservedLandOperator`와 `installmentBuyer`, `truster`는 일부러 `ActualOwner` 갈래를 두지 않았다.
  [법리 operator_not_owner], [법리 installment_use], [법리 trust_vests_in_trustee]가 소유자가 아니라고 말하는 관계다.
* 상속(주된 상속자), 종중, 신고하지 않은 공부상 소유자 특칙은 이 영역에 쟁점이 없어 넣지 않았다.
  그래서 `¬ Liable`은 처분 전체가 위법하다는 뜻으로 쓰지 않는다.
-/

namespace VJK.LocalTax.PropertyTaxpayer

/-- 과세대상 재산의 종류. 1990~2004년에는 토지(종합토지세)와 그 밖의 재산(재산세)의 조문이 다르다. -/
inductive Kind
  | land
  | structure_
  deriving Repr, DecidableEq

/-- 과세기준일 현재 납세의무자로 지목된 사람과 그 재산의 관계. 취득·처분 행위와 등기 상태를 적는다. -/
inductive Holding
  /-- 유상으로 사서 대금을 다 치르고 자기 앞으로 소유권이전등기를 마쳤다. -/
  | purchasedRegistered
  /-- 사서 자기 앞으로 등기한 뒤 매도인의 채권자가 낸 소송에서 사해행위취소·등기말소 판결이 확정되었다. -/
  | purchasedThenRevoked
  /-- 유상으로 사서 잔금을 다 치렀다(등기 전이라도). -/
  | paidBuyer
  /-- 건축주로서 자기 비용으로 건물을 완공했다. -/
  | builtAsOwner
  /-- 공유수면 매립으로 원시취득하는 토지의 매립자. -/
  | reclaimer
  /-- 조성이 끝난 매립지를 사업시행자·매립면허취득자로서, 또는 사업시행자인 지방자치단체에서 인수받아 자기 명의로 보유한다. -/
  | completedReclamation
  /-- 신탁을 원인으로 수탁자가 되어 자기 명의로 보유한다(위탁자가 아니다). -/
  | trustee
  /-- 신탁등기가 된 재산의 위탁자다. -/
  | truster
  /-- 신탁이 해지되어 신탁등기가 말소되고 자기 명의로 다시 소유권이전등기를 마쳤다. -/
  | reRegisteredAfterTrust
  /-- 자기 소유 향교재산을 관리하는 도 단위 향교재단 명의의 재산. -/
  | hyanggyoFoundation
  /-- 분양한 건축물의 등기·과세대장 명의를 아직 가지고 분양대금을 받는 중인 분양자. 체비지대장 명의를 매수인에게
  넘긴 매도인처럼 권능을 이미 넘긴 사람은 여기에 들지 않는다. -/
  | seller
  /-- 국가·지방자치단체(조합)와 연부로 매매계약을 맺고 대금을 완납하기 전인 매수인. -/
  | installmentBuyer
  /-- 환지처분 공고 전 체비지예정지를 관리하는 토지구획정리사업 시행자. -/
  | reservedLandOperator
  /-- 조합원용 주택을 신축한 주택조합(재건축조합 포함). -/
  | unionForMemberUnits
  /-- 도시개발법의 환지 방식 사업에서 환지예정지가 지정된 종전 토지의 소유자다. 이때 과세대상 재산은 그 환지예정지다. -/
  | replotPriorOwner
  deriving Repr, DecidableEq

/-- 연부 매수인이 받은 토지 사용 승낙의 범위. -/
inductive UseGrant
  /-- 건축 인·허가 업무 진행 같은 정해진 목적에 한한 승낙. -/
  | limitedPurpose
  /-- 독자적으로 사용·수익할 권리. -/
  | independent
  deriving Repr, DecidableEq

structure World where
  /-- 과세기준일(1986년 이전은 납기개시일). -/
  taxDate : Date
  kind : Option Kind
  holding : Option Holding
  /-- 신탁법에 따른 신탁등기가 마쳐져 있다. -/
  trustRegistered : Option Bool
  /-- 납세의무자로 지목된 사람 명의의 소유권보존·이전등기가 마쳐져 있다. -/
  titleRegistered : Option Bool
  /-- 납세의무자로 지목된 사람이 자기 비용으로 그 건물을 완공하였다. -/
  builtByHolder : Option Bool
  /-- 지역·직장주택조합이 조합원이 낸 금전으로 매수해 신탁등기한 재산이다. -/
  unionMemberMoney : Option Bool
  /-- 이 재산이 과세대장에 처음 오른 날(누구 명의든). -/
  ledgerFirstEntry : Option Date
  /-- 납세의무자로 지목된 사람이 과세대장에 소유자로 올라 있다. -/
  inLedger : Option Bool
  /-- 과세대장에 오른 사람의 권리에 양도 등의 변동이 생겼다. -/
  ledgerRightsChanged : Option Bool
  /-- 매수인이 잔금을 지급한 날(시행령 제73조의 취득일). -/
  balancePaidDate : Option Date
  /-- 매립 준공인가 전에 사용승낙·허가를 받은 날. -/
  usePermitDate : Option Date
  /-- 연부 매수인이 받은 사용 승낙. -/
  useGrant : Option UseGrant
  /-- 연부 매매대금의 사용권이 무상이다. -/
  useFree : Option Bool
  /-- 소유권의 귀속이 분명하지 않아 사실상 소유자를 확인할 수 없다. -/
  ownerUnascertainable : Option Bool
  /-- 납세의무자로 지목된 사람이 그 재산을 사용한다. -/
  uses : Option Bool
  /-- 환지예정지 지정의 효력이 발생한 날. -/
  replotEffectiveDate : Option Date := none
  /-- 매매(분양)대금 가운데 융자금으로 치르기로 한 부분이 대금(잔금)의 일부라고 약정했다. -/
  loanPartOfPrice : Option Bool := none
  /-- 그 융자금 부분이 지급되기 시작한 날(그 전에는 지급되지 않았다). -/
  loanPartPaidFrom : Option Date := none
  /-- 매립 준공인가에서 이 토지가 국가에 귀속되는 토지와 구분되어 매립면허취득자(사업시행자)에게 귀속되는 토지로 정해졌다. -/
  awardedToLicensee : Option Bool := none
  /-- 보유하는 동안 남에게 빌려주거나 경작하게 하고 사용료를 받았다. -/
  leasedOut : Option Bool := none
  -- 평가적 원시 술어
  /-- 주택조합이 조합원용 주택을 사실상 소유한다고 볼 특별한 사정. -/
  unionSpecialCircumstance : Prop
  /-- [평가] 1964. 1. 1.~1966. 8. 2.의 가옥 조항 "공공단체의 재산을 매수한 자"(제1514호)에 대금 완납 전의
  연부 매수인이 들어간다. 문언만으로 정해지지 않는다. -/
  earlyBuyerClause : Prop

/-- 신탁등기가 된 재산의 위탁자 과세 시기: 1994. 1. 1.~2013. 12. 31.(제4611호), 2021. 1. 1. 이후(제17769호). -/
def TrusterPeriod (d : Date) : Prop := (19940101 ≤ d ∧ d < 20140101) ∨ 20210101 ≤ d

/-- 신탁재산 수탁자 과세 시기: 2014. 1. 1.~2020. 12. 31.(제12153호). -/
def TrusteePeriod (d : Date) : Prop := 20140101 ≤ d ∧ d < 20210101

/-- 사실상 소유자(실질적 소유권을 가진 자). 근거 규칙이 있는 갈래만 든다. -/
inductive ActualOwner (w : World) : Prop
  /-- 사서 대금을 치르고 등기한 사람. -/
  | purchased (h : w.holding = some .purchasedRegistered)
  /-- [법리 cancel_relative] 사해행위취소·말소 판결은 채무자에게 권리를 돌려주지 않으므로 수익자가 그대로 소유자다
  (98두11458 s14, 2015다217980). -/
  | revoked (h : w.holding = some .purchasedThenRevoked)
  /-- [법리 acquisition_time] 시행령 제73조 제1항: 유상승계취득은 잔금지급일. -/
  | paidBuyer (h : w.holding = some .paidBuyer) (d : Date) (hp : w.balancePaidDate = some d) (hd : d ≤ w.taxDate)
  | built (h : w.holding = some .builtAsOwner)
  /-- [법리 acquisition_time] 사실상 소유자가 되는 때는 취득세의 취득 시기를 준용한다(94누13831). 시행령 제73조 제10항 단서:
  매립으로 원시취득하는 토지는 준공 전 사용허가일이 취득일이다. [법리 reclaimed_acquisition] 매립 원시취득에도 준용한다(98두14549). -/
  | reclaimed (h : w.holding = some .reclaimer) (d : Date) (hp : w.usePermitDate = some d) (hd : d ≤ w.taxDate)
  /-- [법리 reclaimed_land_owner] 한국농어촌공사(옛 농어촌진흥공사)가 매립지의 소유권을 취득했으면 국고로 사업비를 대고 국가가
  감독하더라도 소유권은 공사에 있다(98두17623, 2023두37315). 소유권 취득은 공유수면 관리 및 매립에 관한 법률 제46조 제1항에 따라
  준공인가에서 면허취득자에게 귀속되는 토지로 정해진 것으로 본다. 98두17623이 공사가 경작료를 받은 것을 함께 들었으므로
  사용료를 받은 토지로 좁혔다. -/
  | completedReclamation (h : w.holding = some .completedReclamation) (ha : w.awardedToLicensee = some true)
      (hl : w.leasedOut = some true)
  /-- [법리 trust_vests_in_trustee] 수탁자 앞으로 소유권등기를 마치면 대내외적으로 수탁자가 소유자다.
  [법리 trust_registered_only] 신탁등기가 없으면 위탁자 특칙이 적용되지 않는다. 1994년 전에는 특칙이 없었다. -/
  | trustee (h : w.holding = some .trustee)
      (ht : w.trustRegistered = some false ∨ w.taxDate < 19940101)
      (hr : w.titleRegistered = some true)
  /-- [법리 original_builder] 자기 비용으로 건물을 지은 사람은 등기 없이도 그 소유권을 원시취득한다(89다카18884, 91다34790). 지은 사람이
  수탁자여도 같다. [법리 trust_registered_only] 신탁등기가 없으면 위탁자 특칙이 적용되지 않는다. -/
  | trusteeBuilt (h : w.holding = some .trustee)
      (ht : w.trustRegistered = some false ∨ w.taxDate < 19940101)
      (hb : w.builtByHolder = some true)
  /-- 신탁이 끝나 소유권이 등기로 돌아온 사람은 지방세법 제107조 제1항의 "재산을 사실상 소유하고 있는 자"다. -/
  | reRegistered (h : w.holding = some .reRegisteredAfterTrust)
  /-- [법리 hyanggyo_property] 97누4203 -/
  | hyanggyo (h : w.holding = some .hyanggyoFoundation)
  /-- [법리 paid_means_transfer] 잔금을 다 받기 전의 매도인(93누22043, 98두11458).
  [법리 loan_part_unpaid] 대금의 일부인 융자금 부분이 과세기준일 뒤에야
  지급되기 시작했으면 과세기준일에는 잔금이 다 지급되지 않은 것이다. 매수인이 먼저 입주했는지는 묻지 않는다. -/
  | unpaidSeller (h : w.holding = some .seller) (hp : w.loanPartOfPrice = some true) (d : Date)
      (hd : w.loanPartPaidFrom = some d) (ht : w.taxDate < d)
  /-- [법리 union_not_owner] 조합원용 주택의 조합은 특별한 사정이 있어야 소유자다. -/
  | union (h : w.holding = some .unionForMemberUnits) (hs : w.unionSpecialCircumstance)
  /-- [법리 replot_prior_owner] 환지예정지 지정의 효력이 발생하면 종전 토지 소유자가 환지예정지를 사실상 소유한다
  (2023두30529 s9). 도시개발법 제36조 제1항(제11186호·제12641호 판에서 확인): 효력발생일부터 환지처분 공고일까지 종전과
  같은 내용의 권리를 행사한다. 공고 뒤에는 환지가 종전 토지로 보이므로(제42조 제1항) 끝나는 날을 요건으로 두지 않았다. -/
  | replotPriorOwner (h : w.holding = some .replotPriorOwner) (d : Date) (hp : w.replotEffectiveDate = some d)
      (hd : d ≤ w.taxDate)

/-- 과세대장과 무관하게 사실상 소유만으로 납세의무가 생기는 갈래. 1987년 전 재산세는 대장에 오른 재산이어야 한다
(제3878호로 고치기 전의 구 지방세법 제182조 제1호·제2호는 "과세대장에 등재된 소유자"에게 부과한다고 했고, 각호 단서는 대장 등재자의 권리 변동만 말한다). -/
def ActualRoute (w : World) : Prop :=
  (19870101 ≤ w.taxDate ∨ ∃ d, w.ledgerFirstEntry = some d ∧ d ≤ w.taxDate) ∧ ActualOwner w

/-- 2004년까지의 재산세(구 제182조, 1990년부터 토지는 종합토지세라 빠진다): 과세대장에 소유자로 올라 있고 그 권리에 변동이 없는 사람. 변동이 있으면 사실상
소유자 갈래로 간다. 위탁자 과세 시기의 신탁등기 재산은 위탁자가 납세의무자이므로 뺀다. [법리 ledger_required] -/
def LedgerTaxable (w : World) : Prop :=
  w.taxDate < 20050101 ∧ w.inLedger = some true ∧ w.ledgerRightsChanged = some false ∧
    (w.trustRegistered = some false ∨ w.taxDate < 19940101) ∧ (∃ d, w.ledgerFirstEntry = some d ∧ d ≤ w.taxDate) ∧
    (w.taxDate < 19900101 ∨ w.kind = some .structure_)

/-- 신탁등기된 재산의 위탁자(구 지방세법 제182조 ⑤, 제234조의9 ② 5호, 제183조 ② 5호, 제107조 ② 5호).
2013. 1. 1.(법 제11617호)부터 주택조합이 조합원 금전으로 매수해 신탁등기한 재산은 조합이 납세의무자이므로 뺀다.
[법리 trust_registered_only] 신탁계약의 특약은 묻지 않는다[법리 covenant_irrelevant]. -/
def TrusterLiable (w : World) : Prop :=
  w.holding = some .truster ∧ w.trustRegistered = some true ∧ TrusterPeriod w.taxDate ∧
    ¬ (w.unionMemberMoney = some true ∧ 20130101 ≤ w.taxDate)

/-- 위 단서의 주택조합(수탁자). 2014~2020년은 `TrusteeLiable`로도 된다. -/
def UnionTrusteeLiable (w : World) : Prop :=
  w.holding = some .trustee ∧ w.trustRegistered = some true ∧ w.unionMemberMoney = some true ∧ 20130101 ≤ w.taxDate

/-- 2014~2020년 신탁재산의 수탁자(제107조 ① 3호). -/
def TrusteeLiable (w : World) : Prop :=
  w.holding = some .trustee ∧ w.trustRegistered = some true ∧ TrusteePeriod w.taxDate

/-- 공공단체 매각 재산의 매수계약자 조항이 있는 시기. 토지·가옥의 "매수계약자" 문언은 1966. 8. 3. 개정(제1803호)부터다.
1964. 1. 1.(제1514호)에는 가옥에만 "매수한 자"가 있어 `earlyBuyerClause`에 맡기고, 토지와 그 전 시기에는 없다
(docs/prop107/versions.md). -/
def InstallmentClauseOn (w : World) : Prop :=
  19660803 ≤ w.taxDate ∨ (19640101 ≤ w.taxDate ∧ w.kind ≠ some .land ∧ w.earlyBuyerClause)

/-- 연부 매수인 특칙. 1987. 1. 1.(제3878호)부터는 사용권을 무상으로 받아야 한다. [법리 installment_use] 정해진 목적에
한한 승낙은 사용권이 아니다. -/
def InstallmentBuyerLiable (w : World) : Prop :=
  w.holding = some .installmentBuyer ∧ InstallmentClauseOn w ∧
    (w.taxDate < 19870101 ∨ (w.useGrant = some .independent ∧ w.useFree = some true))

/-- 1997. 10. 1.부터 체비지·보류지의 사업시행자(제234조의9 ② 6호, 제183조 ② 6호, 제107조 ② 6호). -/
def OperatorLiable (w : World) : Prop :=
  w.holding = some .reservedLandOperator ∧ 19971001 ≤ w.taxDate

/-- [법리 operator_temporary_manager] 토지구획정리사업 시행자는 환지처분 공고일까지 체비지예정지를 일시 관리하는
지위에 있을 뿐이다(93누1022 s20~s22, 93누2094). 일시 관리자의 다른 예는 옮기지 않았다. -/
def TemporaryManager (w : World) : Prop := w.holding = some .reservedLandOperator

/-- 사용자 납세의무. 토지는 1968. 1. 1.부터(1967. 11. 29. 개정), 건축물은 1977. 1. 1.부터(제2945호).
[법리 temporary_manager_not_user] 재산을 일시 관리하는 자는 여기의 '사용자'가 아니다(2014두2980 s24, 93누2094).
소유권의 귀속이 분명하지 않을 때만 있는 의무이므로, 국가·지방자치단체에서 사서 대금을 다 치르지 않은 사람(`installmentBuyer`)에게는 없다
(소유자는 매도인으로 분명하다). 1987년 전에는 사용자를 과세대장에 "등재된 소유자"로 본 것이므로(구 제182조 제1호·제2호의 괄호)
재산이 과세대장에 올라 있어야 한다. -/
def UserLiable (w : World) : Prop :=
  w.ownerUnascertainable = some true ∧ w.uses = some true ∧ 19680101 ≤ w.taxDate ∧
    (19770101 ≤ w.taxDate ∨ w.kind = some .land) ∧ ¬ TemporaryManager w ∧
    w.holding ≠ some .installmentBuyer ∧
    (19870101 ≤ w.taxDate ∨ ∃ d, w.ledgerFirstEntry = some d ∧ d ≤ w.taxDate)

def Liable (w : World) : Prop :=
  ActualRoute w ∨ LedgerTaxable w ∨ TrusterLiable w ∨ TrusteeLiable w ∨ InstallmentBuyerLiable w ∨ OperatorLiable w ∨
    UserLiable w ∨ UnionTrusteeLiable w

def World.base : World where
  taxDate := 0
  kind := none
  holding := none
  trustRegistered := none
  titleRegistered := none
  builtByHolder := none
  unionMemberMoney := none
  ledgerFirstEntry := none
  inLedger := none
  ledgerRightsChanged := none
  balancePaidDate := none
  usePermitDate := none
  useGrant := none
  useFree := none
  ownerUnascertainable := none
  uses := none
  unionSpecialCircumstance := False
  earlyBuyerClause := False

/-- [법리 paid_means_transfer] 연부 매수인은 대금을 다 치르기 전에는 사실상 소유자가 아니다(93누22043, 98두11458, 2013두15675 s9.
해당 관계에 소유자 갈래를 두지 않는다). -/
theorem not_owner_of_installmentBuyer (w : World) (h : w.holding = some .installmentBuyer) : ¬ ActualOwner w := by
  intro o; cases o <;> simp_all

/-- [법리 operator_not_owner] 환지처분 공고 전 체비지예정지의 시행자는 사실상 소유자가 아니다. -/
theorem not_owner_of_reservedLandOperator (w : World) (h : w.holding = some .reservedLandOperator) :
    ¬ ActualOwner w := by
  intro o; cases o <;> simp_all

/-- [법리 temporary_manager_not_user, operator_temporary_manager] 환지처분 공고 전 체비지예정지의 시행자는 사용자로서의
납세의무도 지지 않는다. 1997. 10. 1.부터의 시행자 과세(`OperatorLiable`)는 따로 본다. -/
theorem not_user_of_reservedLandOperator (w : World) (h : w.holding = some .reservedLandOperator) :
    ¬ UserLiable w :=
  fun hu => hu.2.2.2.2.1 h

end VJK.LocalTax.PropertyTaxpayer

import VerifiedJudgeKr.Basic

/-!
# 공익법인 출연재산의 과세가액 불산입·사후관리 (구 상속세법 제8조의2, 상속세 및 증여세법 제16조·제48조): 명제 규칙

조문 원문은 싣지 않는다. 참조는 `data/statutes/상속세및증여세법/`와 `docs/gift48/rules.json`에 있다.

* 원자 사실: `World`의 값 필드. 판결문이 직접 말하는 것.
* 평가적 원시 술어: `World`의 `Prop` 필드. 판례 파일에서는 `Assessments`에만 쓴다.
* 규칙: 아래의 `def`. `[법리]`는 판례 법리이며 출처는 `rules.json`의 `doctrines`에 있다.

처분 전체의 적법 여부는 정의하지 않는다. 판결문이 모든 요건을 적지 않으므로, 각 술어는 다툼이 된 한 갈래만
말하고 모두 약한 목표다.
-/

namespace VJK.Gift.PublicInterest

/-- 출연받은 자의 사업(사실). -/
inductive Kind
  | religious
  | school
  | scholarship
  | medical
  | other
  deriving Repr, DecidableEq

/-- 상속인이 내세운 출연 지연 사유(사실: 주장 내용). -/
inductive Excuse
  /-- 상속재산(출연 대상)이 있는지 몰랐다. -/
  | unawareOfAsset
  /-- 법령상·행정상 장애. -/
  | legalObstacle
  deriving Repr, DecidableEq

/-- 공익법인의 소득 하나와 그중 직접 공익목적사업에 사용한 비율(%). -/
structure IncomeUse where
  /-- 출연재산에서 생겼는가(출연재산으로 영위하는 수익사업 포함). -/
  fromContributed : Bool
  usedPct : Nat
  deriving Repr, DecidableEq

/-- 사용기간 연장 인정의 효력에 관해 판결이 판단한 다툼(사실: 무엇이 다투어졌는지). -/
inductive ExtDispute
  /-- 주무부장관의 인정 사실을 세무서장에게 보고하지 않았다. -/
  | notReported
  /-- 연장승인 신청을 사용기간이 지난 뒤에 했다. -/
  | lateApplication
  deriving Repr, DecidableEq

/-- 공익법인이 어떤 재산을 얻은 원인(사실). -/
inductive Acquisition
  /-- 증여(출연)를 받았다. -/
  | donation
  /-- 매매로 샀다. -/
  | purchase
  /-- 건물을 새로 지어 원시취득했다. -/
  | construction
  deriving Repr, DecidableEq

/-- 유언으로 출연한 재산의 종류(사실). -/
inductive WillAsset
  | claim
  | realEstate
  deriving Repr, DecidableEq

/-- 다투는 증여세 처분이 든 과세 근거(사실: 처분의 내용). -/
inductive ChargeBasis
  /-- 운용소득의 사용실적이 기준금액에 못 미친다. -/
  | incomeShort
  /-- 출연받은 자가 낼 증여세를 증여자가 연대하여 낼 의무가 있다. -/
  | donorJoint
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. -/
structure World where
  -- 상속세 과세가액 불산입
  inheritanceDate : Option Date := none
  /-- 피상속인이 생전에 그 재산을 공익사업에 증여하기로 약정했다. -/
  decedentPledged : Bool := false
  /-- 상속인이 상속재산을 (자기 의사로) 출연했다. -/
  heirContributed : Bool := false
  /-- 출연의 이행(지급·이전)이 있었다. -/
  performed : Option Bool := none
  performDate : Option Date := none
  recipient : Option Kind := none
  /-- 출연한 상속인이 그 공익법인의 이사(장)가 되었다. -/
  heirIsDirector : Option Bool := none
  excuse : Option Excuse := none
  /-- 공익신탁의 인수에 주무관청의 허가를 받았다. -/
  trustPermit : Option Bool := none
  /-- 유언으로 재단법인을 설립해 그 재산을 출연했다. -/
  byWill : Bool := false
  /-- 그 재단법인이 설립되었다. -/
  foundationEstablished : Bool := false
  /-- 유언으로 출연한 재산의 종류. -/
  willAsset : Option WillAsset := none
  -- 증여세 사후관리
  /-- 출연받은 재산을 직접 공익목적사업에 사용했다. -/
  used : Option Bool := none
  /-- 3년 이내에 사용하지 못한 것이 출연받을 때 있던 그 법령상 장애 때문이다. -/
  unusedForSameObstacle : Option Bool := none
  /-- 설립허가가 취소되었다. -/
  licenseRevoked : Bool := false
  /-- 사용에 장기간이 걸린다는 주무부장관의 인정(연장 승인)이 있었다. -/
  ministerRecognized : Option Bool := none
  /-- 인정받은 기간 안에 출연재산을 전부 출연목적에 사용했다. -/
  usedWithinRecognized : Option Bool := none
  /-- 판결문이 말하는 소득들과 각 사용 비율. -/
  incomes : List IncomeUse := []
  /-- 매각한 재산을 얻은 원인들(판결이 확정한 전부). -/
  soldAcquiredBy : Option (List Acquisition) := none
  /-- 처분이 든 과세 근거. -/
  charge : Option ChargeBasis := none
  /-- 그 재산을 출연받은 날. -/
  donationDate : Option Date := none
  -- 주식 보유 한도 (만분율)
  /-- 이번에 출연받은 주식의 지분율(만분율). -/
  receivedBp : Option Nat := none
  /-- 같은 출연자가 다른 공익법인등에 출연한 같은 내국법인 주식의 지분율(만분율). -/
  donorOtherBp : Option Nat := none
  /-- [평가] 출연받은 법인이 성실공익법인등(한도 10%)이라는 사정이 인정되지 않았다. -/
  higherLimitNotShown : Prop := False
  -- 평가적 원시 술어
  /-- [평가] 책임을 돌릴 수 없는 특별한 사정이 있다. -/
  specialCircumstance : Prop := False
  /-- [평가] 출연받을 때 법령상 장애를 알았거나 쉽게 알 수 있었다. -/
  knewObstacle : Prop := False
  /-- [평가] 그 장애가 장래에 해소될 가능성이 충분했다. -/
  obstacleResolvable : Prop := False
  /-- [평가] 법령상·행정상의 정당한 사유로 출연의 이행이 지연되었다. -/
  delayForLegalReason : Prop := False
  -- 2027-01에 더한 필드. 기본값은 모두 "모름"이다.
  /-- 재산을 증여하면서 그 이전 절차의 이행만을 (수증자가 아닌) 다른 사람에게 맡겼다. -/
  delegatedOnly : Option Bool := none
  /-- 연장 인정에 관해 판결이 판단한 다툼들. -/
  extDisputes : List ExtDispute := []
  /-- 주무부장관이 사용기간을 그 만료 전으로 소급하여 연장해 주었다. -/
  recognizedRetro : Option Bool := none
  /-- 출연받은 자가 외국에서 활동하는 단체다. -/
  abroad : Option Bool := none
  /-- [평가] 그 활동이 종교의 보급 기타 교화에 현저히 기여한다. 활동하는 곳이나 단체의 지위 때문에 공익법인등에서 빠지는지는
  말하지 않는다. -/
  religionPromoted : Prop := False

/-- 모든 필드가 기본값인 세계. -/
def World.base : World := {}

/-! ## 상속세 과세가액 불산입 -/

/-- 상속세 및 증여세법 시행(1997. 1. 1.) 전의 상속인가. -/
def OldLaw (w : World) : Prop := ∃ i, w.inheritanceDate = some i ∧ i < 19970101

/-- 구 상속세법 제8조의2 제1항 제1호의 공익사업(영 제3조의2 제2항) 가운데 이 규칙이 쓰는 것. -/
def ListedBusiness (w : World) : Prop :=
  w.recipient = some .religious ∨ w.recipient = some .school ∨ w.recipient = some .scholarship ∨
    w.recipient = some .medical

/-- 구법: 피상속인의 출연. 생전 약정을 상속인이 이행한 것도 피상속인의 출연이고 신고기한의 제한이 없다.
출연은 약정만으로는 부족하고 현실적인 이행까지 있어야 한다([법리 actual_performance] 90누1062). 피상속인의 약정을 상속인이 이행한 것도
여기에 든다([법리 pledge_by_heir] 2000두4156).
다만 법령상·행정상의 정당한 사유로 이행이 지연된 것이면 이행이 없다는 것만으로 부정하지 않는다(90누1062에서 다투어
배척됨. 구 상속세법의 해당 조문은 확인하지 못했다). -/
def OldDecedentRoute (w : World) : Prop :=
  OldLaw w ∧ w.decedentPledged = true ∧ (w.performed = some true ∨ w.delayForLegalReason) ∧ ListedBusiness w

/-- 구법: 상속인의 출연(구 영 제3조의2 제13항). 신고기한 안에 출연하고, 출연한 상속인이 이사가 되지 않아야 한다.
교육기관 운영 사업은 이사 요건을 보지 않는다. [법리 school_no_director_bar] 신고기한은 여기서 요구하지 않으므로
이 술어는 필요조건이고, 부정할 때에만 쓴다. -/
def OldHeirRoute (w : World) : Prop :=
  w.heirContributed = true ∧ (w.heirIsDirector = some false ∨ w.recipient = some .school)

/-- 상속세 과세표준 신고기한(법 제67조): 2009. 1. 1. 전 상속은 개시일부터 6월, 그 뒤는 개시일이 속하는 달의 말일부터
6월. 말일은 31일로 잡는다(기한보다 늦지 않게 잡지 않는다). 외국 주소의 9월은 넣지 않았다. -/
def filingDeadline (i : Date) : Date :=
  let y := i / 10000
  let m := i / 100 % 100
  let d := if i < 20090101 then i % 100 else 31
  if m + 6 ≤ 12 then y * 10000 + (m + 6) * 100 + d else (y + 1) * 10000 + (m + 6 - 12) * 100 + d

/-- 법 제16조 제1항, 영 제13조 제1항 단서: 신고기한 안에 출연했거나, 법령상·행정상의 사유로 소유권 이전이나 설립허가가
지연되었다. 상속재산의 존재를 몰랐다는 것은 영 제13조 제1항이 든 사유에 없다(2012두22706 s14도 같다). 사유가 끝난 뒤의 기간은
따지지 않으므로 필요조건이다. -/
def TimelyRoute (w : World) : Prop :=
  ∃ i p, w.inheritanceDate = some i ∧ w.performDate = some p ∧
    (p ≤ filingDeadline i ∨ w.excuse = some .legalObstacle)

/-- 법 제17조 제1항의 공익신탁: 인수에 주무관청의 허가가 필요하다(구 신탁법 제66조).
[법리 trust_not_delegation] 공익신탁은 위탁자·수탁자·수익자가 있는 신탁법상 법률관계여야 하므로, 재산을 증여하면서 절차의
이행만 남에게 맡긴 관계는 들지 않는다(2012두22706 s15). -/
def TrustRoute (w : World) : Prop := w.trustPermit = some true ∧ w.delegatedOnly ≠ some true

/-- 유언으로 설립한 재단법인의 출연재산은 사망한 때부터 법인에 속하고 상속재산이 아니다(민법 제48조 제2항, [법리 will_property]).
조문에 다른 조건이 없으므로 당사자가 평가액을 얼마로 적었는지, 상속인이 일부를 썼는지는 상관없다. 부동산은 제3자에 대한 관계에서
등기가 있어야 법인에 속하므로(93다8054) 채권에만 쓴다. -/
def NotInEstate (w : World) : Prop :=
  w.byWill = true ∧ w.foundationEstablished = true ∧ w.willAsset = some .claim

/-! ## 사후관리: 사용의무 -/

/-- 설립허가 취소로 사용할 수 없는 것이 확정되면, 앞서 주무부장관이 인정한 사유가 있었어도 과세할 수 있다.
[법리 revoked_confirms] (2011두12580) -/
def RevokedBreach (w : World) : Prop :=
  w.used = some false ∧ w.licenseRevoked = true ∧ ¬ w.specialCircumstance

/-- 출연받을 때 알았거나 알 수 있었던 법령상 장애 때문에 사용하지 못한 것은 부득이한 사유가 아니다. 장애가 해소될
가능성이 충분했던 경우는 다르다. [법리 known_obstacle] 2011두25807은 해소 가능성을 "등의 특별한 사정"의 보기로 든다. 그 밖의
특별한 사정은 보지 않는다. -/
def KnownObstacleBreach (w : World) : Prop :=
  w.used = some false ∧ w.unusedForSameObstacle = some true ∧ w.knewObstacle ∧ ¬ w.obstacleResolvable

/-- 구 상속세법(1997. 1. 1. 전)에서 출연받은 재산: 주무부장관이 인정한 기간 안에 전부 사용하면 과세대상에서 빠진다. 세무서장에게
보고했는지는 요건이 아니다. [법리 recognition_suffices] 상속세 및 증여세법에서는 부득이한 사유가 있는지에 따르고 주무부장관의
인정 여부로 정해지지 않으므로(2011두25807 s12, s17) 쓸 수 없다. -/
def LongTermExempt (w : World) : Prop :=
  (∃ d, w.donationDate = some d ∧ d < 19970101) ∧
    w.ministerRecognized = some true ∧ w.usedWithinRecognized = some true

/-- 연장 인정에 관한 다툼이 과세대상에서 빠지는 것을 막지 못한다.
* [법리 recognition_suffices] 인정이 있으면 당연히 빠지고 세무서장에게 보고해야 비로소 빠지는 것이 아니다(94누8600, 96누3494).
* [법리 retro_extension] 주무부장관이 사용기간을 그 만료 전으로 소급하여 연장해 주었으면, 신청이 만료 뒤였다는 것은
  상관없다(96누3494 s9). -/
def ExtRebutted (w : World) : ExtDispute → Prop
  | .notReported => True
  | .lateApplication => w.recognizedRetro = some true

/-- 주무부장관이 인정한 기간 안에 전부 사용했고, 판결이 판단한 다툼이 모두 서지 않는다. -/
def RecognitionStands (w : World) : Prop :=
  LongTermExempt w ∧ w.extDisputes ≠ [] ∧ ∀ o, o ∈ w.extDisputes → ExtRebutted w o

/-- 외국에서 활동하는 단체가 출연받은 재산도 증여세 과세가액에 산입하지 않는다(법 제48조 제1항 본문, 제16조 제1항, 영 제12조 제1호).
[법리 foreign_entity] 비거주자, 외국에 본점이나 주된 사무소가 있는 비영리법인, 법인격 없는 단체도, 외국에서 하는 사업도
빠지지 않는다(2025두30806 s17~s23). 단서의 주식 한도 등은 보지 않는다. -/
def ForeignReligiousExempt (w : World) : Prop :=
  w.recipient = some .religious ∧ w.abroad = some true ∧ w.religionPromoted

/-! ## 사후관리: 운용소득·매각대금·주식 -/

/-- 영 제38조: 운용소득 사용기준 비율(%). 사업연도 종료일 2000. 12. 31. 전 50, 2022. 12. 31. 전 70, 그 뒤 80. -/
def incomeStandardPct (fiscalEnd : Date) : Nat :=
  if fiscalEnd < 20001231 then 50 else if fiscalEnd < 20221231 then 70 else 80

/-- 출연재산에서 생긴 소득 가운데 어느 사업연도의 기준으로든 사용실적이 미달하는 것이 있다. 출연재산과 무관한 소득은
보지 않는다. 사업연도를 `World`에 두지 않았으므로 필요조건이고, 부정할 때에만 쓴다. [법리 contributed_income_only] -/
def IncomeShortfall (w : World) : Prop :=
  ∃ u ∈ w.incomes, u.fromContributed = true ∧ ∃ d, u.usedPct < incomeStandardPct d

theorem not_incomeShortfall_of_all {w : World}
    (h : ∀ u ∈ w.incomes, u.fromContributed = true → u.usedPct = 100) : ¬ IncomeShortfall w := by
  rintro ⟨u, hu, hc, d, hlt⟩
  rw [h u hu hc] at hlt
  unfold incomeStandardPct at hlt
  split at hlt
  · omega
  · split at hlt <;> omega

/-- 법 제48조 제2항 제4호의 '출연받은 재산의 매각대금'은 증여받은 당해 재산의 매각대금만이다. 사거나 새로 지은 재산은 출연재산이나
그 소득으로 얻었더라도 들지 않는다. [법리 donated_property_only] -/
def SaleDutyApplies (w : World) : Prop := ∃ l, w.soldAcquiredBy = some l ∧ .donation ∈ l

/-- 처분이 든 과세 근거가 서는가. 그 근거의 요건 가운데 하나만 보므로 필요조건이고, 부정할 때에만 쓴다.
* 운용소득 미달(법 제48조 제2항 제3호·제4호의2): 기준에 못 미치는 출연재산 소득이 있어야 한다.
* 증여자의 연대납부의무: 수증자에게 증여세 납부의무가 성립해야 한다. 증여세 과세가액에 산입하지 않는 재산이면 성립하지 않는다
  (2025두30806 s25). -/
def ChargeStands (w : World) : Prop :=
  match w.charge with
  | some .incomeShort => IncomeShortfall w
  | some .donorJoint => ¬ ForeignReligiousExempt w
  | none => True

/-- 법 제48조 제1항 단서(제2호): 출연받은 주식과 출연자가 다른 공익법인등에 출연한 주식을 합하면 5%를 넘는다.
성실공익법인등은 한도가 10%라서 그에 해당한다는 사정이 인정되지 않아야 한다. 10% 초과와 단서의 다른 제외 사유는 옮기지 않았다. -/
def OverFivePercent (w : World) : Prop :=
  ∃ a b, w.receivedBp = some a ∧ w.donorOtherBp = some b ∧ 500 < a + b ∧ w.higherLimitNotShown

/-! ## 2027-01에 더한 규칙의 반례 -/

/-- 허가를 받은 공익신탁은 그대로 서고, 절차만 맡긴 관계는 허가가 있어도 서지 않는다. -/
example : TrustRoute { World.base with trustPermit := some true } := by simp [TrustRoute, World.base]
example : ¬ TrustRoute { World.base with trustPermit := some true, delegatedOnly := some true } := by simp [TrustRoute]
/-- 신청이 늦었는데 소급 연장이 인정되지 않았으면 서지 않는다. -/
example : ¬ RecognitionStands { World.base with
    donationDate := some 19900903, ministerRecognized := some true, usedWithinRecognized := some true,
    extDisputes := [.lateApplication] } := by
  simp [RecognitionStands, ExtRebutted, World.base]
/-- 상속세 및 증여세법 시행 뒤에 출연받은 재산은 주무부장관의 인정만으로 빠지지 않는다. -/
example : ¬ LongTermExempt { World.base with
    donationDate := some 20031120, ministerRecognized := some true, usedWithinRecognized := some true } := by
  rintro ⟨⟨d, hd, hl⟩, -⟩
  cases hd
  exact absurd hl (by decide)
/-- 교화에 현저히 기여한다는 판단이 없으면 서지 않는다. -/
example : ¬ ForeignReligiousExempt { World.base with recipient := some .religious, abroad := some true } := by
  simp [ForeignReligiousExempt, World.base]

end VJK.Gift.PublicInterest

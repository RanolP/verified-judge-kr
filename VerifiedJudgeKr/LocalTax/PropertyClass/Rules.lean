import VerifiedJudgeKr.Basic

/-!
# 토지 과세대상 구분: 종합합산·별도합산·분리과세 (명제 규칙)

대상 조문: 구 지방세법 제234조의15와 구 시행령 제194조의14·제194조의15(종합토지세, 1990~2004),
구 지방세법 제182조와 구 시행령 제131조의2·제132조(2005~2010), 지방세법 제106조와 시행령 제101조~제103조(2011~).
조문 원문은 싣지 않는다. 참조는 `docs/ltx106/rules.json`, 연혁표는 `docs/ltx106/versions.md`에 있다.

* 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
* 정의 하나는 분리과세 또는 별도합산의 **한 갈래**(호)다. 한 갈래가 아니라는 결론은 다른 갈래를 말하지 않으므로
  `rules.json`의 `weak_goals`에 든다.
* `[법리]`는 판결문이 일반 명제로 적은 해석이다. 출처는 `rules.json`의 `doctrines`에 있다.
-/

namespace VJK.LocalTax.PropertyClass

/-- 분리과세 열거 임야가 있는 구역. -/
inductive ForestZone
  /-- 수도법에 의한 상수원보호구역 안 (구 영 제194조의15 ② 6호). -/
  | waterSource
  deriving Repr, DecidableEq

/-- 토지의 취득 원인. -/
inductive AcqMode
  | own
  | inheritance
  | merger
  deriving Repr, DecidableEq

/-- 건축물의 용도(사업). -/
inductive BuildingUse
  /-- 제조·가공. -/
  | manufacturing
  /-- 자동차정비(수선)사업에만 사용. -/
  | autoRepairOnly
  /-- 영업 목적의 물품 수선·인쇄(자동차정비 전용은 제외). -/
  | repairOrPrinting
  | other
  deriving Repr, DecidableEq

/-- 전기를 생산·공급하는 사업의 허가 근거. -/
inductive PowerLicence
  /-- 전기사업법에 따른 전기사업 허가. -/
  | electricityAct
  /-- 집단에너지사업법에 따른 집단에너지사업 허가(같은 법 제48조로 전기사업법의 발전사업 허가가 의제된 경우를
  포함한다). -/
  | collectiveEnergyActDeemed
  deriving Repr, DecidableEq

/-- 전원개발 특례법(촉진법) 제5조 제1항의 취득 경로. -/
inductive PowerAcq
  /-- 주무장관의 실시계획 승인을 얻어 취득. -/
  | approved
  /-- 특례법 시행 전에 취득. -/
  | beforeAct
  /-- 제5조 제1항 단서로 승인 없이 취득. -/
  | exempt
  deriving Repr, DecidableEq

/-- 개발사업이 따르는 법률. -/
inductive DevLaw
  | urbanDevelopmentAct
  /-- 경제자유구역의 지정 및 운영에 관한 특별법의 경제자유구역개발사업. -/
  | freeEconomicZoneAct
  /-- 종전의 도시계획법(시가지조성사업). -/
  | oldUrbanPlanningAct
  deriving Repr, DecidableEq

/-- 교육시설의 종류. -/
inductive SchoolKind
  /-- 초·중등교육법, 고등교육법의 학교. -/
  | school
  /-- 유아교육법의 유치원. -/
  | kindergarten
  deriving Repr, DecidableEq

structure World where
  /-- 과세기준일(매년 6월 1일). -/
  taxDate : Date
  -- 임야
  forest : Option ForestZone
  acqMode : Option AcqMode
  /-- 납세의무자가 토지를 취득한 날. -/
  acqDate : Option Date
  -- 농지
  /-- 과세기준일 현재 실제 경작에 사용. -/
  cultivated : Option Bool
  -- 건축물
  /-- 공사가 중단된 개월 수의 하한. -/
  haltedMonths : Option Nat
  /-- 건축물 시가표준액이 부속토지 시가표준액의 n%에 미달. -/
  ratioBelowPct : Option Nat
  buildingUse : Option BuildingUse
  /-- 주거용 건축물(주거 부분)이다. -/
  residential : Bool
  /-- 건축허가를 받거나 건축신고를 한 날(건축물마다 둘 가운데 하나). -/
  permitDate : Option Date
  /-- 공사에 착수한 날. -/
  commencedDate : Option Date
  -- 주택 부속토지
  /-- 특별시 지역. -/
  inSpecialCity : Bool
  /-- 담장·울타리로 주택과 함께 경계가 지워진 토지. -/
  enclosedWithHouse : Bool
  /-- 다투어진 토지의 면적(㎡). -/
  areaM2 : Option Nat
  /-- 시행규칙이 정하는 농가(2,970㎡ 이상 농지를 보유한 영농자의 영농용 주택)다. -/
  farmHouse : Option Bool
  /-- 토지면적이 "그 층 바닥면적 × 용도지역 적용배율" 이하인 층(지하는 음수). -/
  floorsCovering : List Int
  -- 발전·송변전
  powerLicence : Option PowerLicence
  powerAcq : Option PowerAcq
  /-- 발전시설·송변전시설 자체가 들어서 있는 토지다. -/
  facilityOnLand : Bool
  -- 주택건설사업
  /-- 주택법의 사업계획승인을 받았다. -/
  housingPlanApproved : Option Bool
  /-- 도시 및 주거환경정비법의 사업시행인가를 받았다. -/
  redevApproval : Bool
  /-- 상업지역(유통상업지역 제외) 또는 준주거지역이다. -/
  commercialOrSemiResidential : Bool
  households : Option Nat
  /-- 주택과 주택 외 시설을 동일건축물로 건축한다. -/
  mixedUseBuilding : Bool
  /-- 공동주택 1세대당 주택 규모의 최댓값(㎡). -/
  maxUnitM2 : Option Nat
  /-- 연면적에 대한 주택 연면적 합계의 비율이 n% 미만. -/
  housingRatioBelowPct : Option Nat
  -- 개발·공급 사업
  devLaw : Option DevLaw
  /-- 한국토지공사가 소유한다. -/
  ownerKlc : Bool
  /-- 임대하였다. -/
  leased : Bool
  /-- 분양받은 매수자의 취득일. -/
  buyerAcqDate : Option Date
  schoolKind : Option SchoolKind
  -- 평가적 원시 술어
  /-- [평가] 건축물이 완공되었다. -/
  completed : Prop
  /-- [평가] 6월 이상 공사 중단에 정당한 사유가 있다. -/
  haltJustified : Prop
  /-- [평가] 발전·송변전시설의 가동·운영에 필수불가결한 토지다. -/
  indispensable : Prop
  /-- [평가] 임대 후 매각할 예정이었다. -/
  saleAfterLease : Prop
  /-- [평가] 농지의 소유자·소재지·용도지역 요건(구 영 제194조의15 ① 2호 각 목)을 갖추었다. -/
  farmOwnerOk : Prop
  /-- [평가] 공장용지의 지역·공장입지기준면적 요건을 갖추었다. -/
  factoryAreaOk : Prop

/-! ## 임야 (구 영 제194조의15 ② 6호, ⑤) -/

/-- 소유 시기 요건: 1990. 5. 31. 이전부터 소유.
상속 취득 포함은 영 제14988호(1996. 4. 27.)부터, 법인합병 취득 포함은 영 제16673호(2000. 1. 1. 이후 과세기준일분)부터. -/
def ForestOwnedInTime (w : World) : Prop :=
  (∃ d, w.acqDate = some d ∧ d ≤ 19900531)
  ∨ (w.acqMode = some .inheritance ∧ 19960427 ≤ w.taxDate)
  ∨ (w.acqMode = some .merger ∧ 20000101 ≤ w.taxDate)

/-- 상수원보호구역 임야의 분리과세. 열거는 영 제14481호(1995. 1. 1.)부터. -/
def SepForest (w : World) : Prop :=
  w.forest = some .waterSource ∧ 19950101 ≤ w.taxDate ∧ ForestOwnedInTime w

/-! ## 농지 (구 영 제194조의15 ① 2호) -/

/-- [법리] `farm_actual`: 공부상 지목과 관계없이 사실상 현황이 경작에 이용되는 토지여야 한다
(정당한 사유로 경작하지 못해도 같다). 구 영 제194조의17의 현황부과와 함께 읽은 것이다. -/
def SepFarm (w : World) : Prop := w.cultivated = some true ∧ w.farmOwnerOk

/-! ## 건축물 부속토지의 별도합산 (구 영 제194조의14 ①, 제131조의2 ①, 영 제101조·제103조) -/

/-- 시가표준액 비율 기준(%): 1995년까지 10, 1996. 1. 1.(영 제14878호)부터 3,
2010. 6. 1.(영 제22178호) 이후 성립분부터 2. -/
def ratioThreshold (w : World) : Nat :=
  if w.taxDate < 19960101 then 10 else if w.taxDate < 20100601 then 3 else 2

/-- 비율 미달 건축물(2010. 6. 1. 이후에는 바닥면적을 뺀 부분만 제외되나 이 영역의 판결은 그 전이다). -/
def BelowRatio (w : World) : Prop := ∃ n, w.ratioBelowPct = some n ∧ n ≤ ratioThreshold w

/-- 건축 중인 건축물에서 빼는 것: 정당한 사유 없는 6월 이상 공사 중단(영 제13033호, 1990. 6. 29.부터
건축 중을 포함하면서 함께 둔 제외). -/
def HaltExcluded (w : World) : Prop := (∃ m, w.haltedMonths = some m ∧ 6 ≤ m) ∧ ¬ w.haltJustified

/-- 주거용 건축물의 부속토지는 2004년까지 별도합산에서 뺀다(구 영 제194조의14 ① 2호). 건축 중인지를 가리지 않는 문언이다. -/
def ResidentialExcluded (w : World) : Prop := w.residential = true ∧ w.taxDate < 20050101

/-- 건축물 부속토지의 별도합산: 완공되었거나 착공해 건축 중이고, 비율 미달·주거용 제외에 걸리지 않는다.
이 영역 판결이 다툰 요건만 옮겼다(무허가, 적용배율은 `WithinMultiplier`). -/
def AggBuilding (w : World) : Prop :=
  (w.completed ∨ (w.commencedDate.isSome ∧ ¬ HaltExcluded w)) ∧ ¬ BelowRatio w ∧ ¬ ResidentialExcluded w

/-- 적용배율 이내. [법리] `basement_floor`: 바닥면적은 지하층을 포함한 각 층 가운데 가장 넓은 것이므로,
어느 한 층(지하 포함)의 바닥면적 × 배율 이내이면 된다. -/
def WithinMultiplier (w : World) : Prop := ∃ f, f ∈ w.floorsCovering

/-- 건축법상 건축허가를 받거나 건축신고를 하고 과세기준일까지 착공한 건축물(영 제103조 ① 3호, 2019. 1. 1.~의 문언). -/
def PermittedConstruction (w : World) : Prop :=
  (∃ p, w.permitDate = some p ∧ p ≤ w.taxDate) ∧ (∃ c, w.commencedDate = some c ∧ c ≤ w.taxDate)

/-! ## 공장용지 분리과세 (구 영 제132조 ① 1호) -/

/-- 구 시행규칙 제72조: 영업 목적 물품의 제조·가공·수선·인쇄용 건축물. [법리] `repair_not_factory`:
자동차정비(수선)사업에만 쓰는 건축물은 분리과세하는 제조시설용 건축물이 아니다. -/
def SepFactory (w : World) : Prop :=
  (w.buildingUse = some .manufacturing ∨ w.buildingUse = some .repairOrPrinting) ∧ w.factoryAreaOk

/-! ## 주택 부속토지의 고율 분리과세 (구 영 제194조의15 ③ 3호) -/

/-- 특별시의 1구의 주택에 부속된 토지 가운데 662㎡ 초과 부분. 1990. 1. 1.~(영 제12783호).
농가는 뺀다(영 제13033호, 1990. 6. 1.부터).
[법리] `attached_by_enclosure`: 부속 토지는 담장·울타리로 경계가 지워진 토지다. -/
def SepHouseExcess (w : World) : Prop :=
  19900101 ≤ w.taxDate ∧ w.inSpecialCity = true ∧ w.enclosedWithHouse = true ∧ (∃ a, w.areaM2 = some a ∧ 662 < a)
  ∧ (w.taxDate < 19900601 ∨ w.farmHouse = some false)

/-! ## 발전·송변전 (구 영 제194조의15 ④ 5호, 제132조 ④ 5호, 영 제102조 ⑥ 5호) -/

/-- [법리] `direct_use`: 직접 사용 토지는 시설이 들어선 토지와 가동·운영에 필수불가결한 토지이고, 그 밖은 아니다. -/
def DirectUse (w : World) : Prop := w.facilityOnLand = true ∨ w.indispensable

/-- 취득 요건: 2003년까지 문언은 '승인을 얻어 취득', 영 제18194호(2004. 1. 1.)부터 '제5조 제1항에 의하여 취득'. -/
def PowerAcqOk (w : World) : Prop :=
  w.powerAcq = some .approved ∨ w.powerAcq = some .beforeAct ∨ (w.powerAcq = some .exempt ∧ 20040101 ≤ w.taxDate)

/-- [법리] `electricity_act_only`: 대상은 전기사업법의 규율을 받는 전기사업에 제공되는 토지로 제한된다. -/
def SepPower (w : World) : Prop :=
  w.powerLicence = some .electricityAct ∧ PowerAcqOk w ∧ DirectUse w

/-! ## 개발·공급 사업용 토지 -/

/-- 구 영 제132조 ⑤ 24호: 도시개발법의 도시개발사업 또는 경제자유구역개발사업에 제공하는 토지.
[법리] `dev_act_only`: 도시개발사업 갈래는 도시개발법의 규율을 받는 사업으로 제한된다(종전 도시계획법의 시가지조성사업 제외).
기간·용도 제한(가목 등)은 옮기지 않아 긍정 결론에 쓰지 않는다. -/
def SepDevSite (w : World) : Prop :=
  w.devLaw = some .urbanDevelopmentAct ∨ w.devLaw = some .freeEconomicZoneAct

/-- 한국토지공사의 공급 목적 토지(구 영 제132조 ⑤ 1호). [법리] `lease_not_supply`: 공급에는 소유권 처분이
따르지 않는 임대가 들지 않는다. 그래서 임대한 토지는 임대 후 매각 예정일 때만 남는다. -/
def SepKlcSupply (w : World) : Prop := w.ownerKlc = true ∧ (w.leased = true → w.saleAfterLease)

/-- 주택법 제16조 ① 단서, 시행령 제15조 ②: 상업·준주거지역의 300세대 미만 주상복합 가운데
세대 규모 297㎡ 이하, 주택 연면적 비율 90% 미만이면 사업계획승인 대상이 아니다(판결 2011두5551·2012두7073이 옮긴 문언). -/
def HousingPlanExempt (w : World) : Prop :=
  w.commercialOrSemiResidential = true ∧ (∃ n, w.households = some n ∧ n < 300) ∧ w.mixedUseBuilding = true
  ∧ (∃ m, w.maxUnitM2 = some m ∧ m ≤ 297) ∧ (∃ r, w.housingRatioBelowPct = some r ∧ r ≤ 90)

/-- 주택건설용 토지(구 영 제132조 ④ 8호, ⑤ 8호): 주택법의 사업계획승인을 받았거나, [법리] `plan_subject`에 따라
승인 대상인 사업이 사업시행인가로 승인 의제를 받은 토지. 대상이 아니면 의제되지 않는다. -/
def SepHousing (w : World) : Prop :=
  w.housingPlanApproved = some true ∨ (w.redevApproval = true ∧ ¬ HousingPlanExempt w)

/-- 산업단지개발사업 토지의 분리과세 기간(영 제102조 ⑦ 5호, 영 제31343호 2021. 1. 1.).
[법리] `supply_by_sale`: 분양이면 토지 공급 완료일은 매수자의 취득일이다. 준공인가 전후의 가·나목 모두
공급 완료일을 종기 후보로 두므로, 취득일이 지났으면 기간 밖이다. 다른 요건은 옮기지 않았다. -/
def SepIndustrialWindow (w : World) : Prop := ¬ ∃ d, w.buyerAcqDate = some d ∧ d < w.taxDate

/-- 비영리사업자 가운데 학교 경영자(영 제22조 2호)가 1995. 12. 31. 이전부터 소유한 토지(영 제102조 ⑤ 13호).
유아교육법의 유치원은 2호에 들지 않는다. -/
def SepSchoolOwned (w : World) : Prop :=
  w.schoolKind = some .school ∧ ∃ d, w.acqDate = some d ∧ d ≤ 19951231

def World.base : World where
  taxDate := 0
  forest := none
  acqMode := none
  acqDate := none
  cultivated := none
  haltedMonths := none
  ratioBelowPct := none
  buildingUse := none
  residential := false
  housingPlanApproved := none
  redevApproval := false
  commercialOrSemiResidential := false
  households := none
  mixedUseBuilding := false
  maxUnitM2 := none
  housingRatioBelowPct := none
  permitDate := none
  commencedDate := none
  inSpecialCity := false
  enclosedWithHouse := false
  areaM2 := none
  farmHouse := none
  floorsCovering := []
  powerLicence := none
  powerAcq := none
  facilityOnLand := false
  devLaw := none
  ownerKlc := false
  leased := false
  buyerAcqDate := none
  schoolKind := none
  completed := False
  haltJustified := False
  indispensable := False
  saleAfterLease := False
  farmOwnerOk := False
  factoryAreaOk := False

end VJK.LocalTax.PropertyClass

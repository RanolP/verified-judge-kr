import VerifiedJudgeKr.Basic

/-!
# 토지 과세대상의 구분: 종합합산·별도합산·분리과세
(지방세법 제106조, 시행령 제101조·제102조·제103조 / 구 지방세법 제182조(2005~2010), 구 시행령 제131조·제131조의2·제132조 /
 구 지방세법 제234조의15(종합토지세 1990~2004), 구 시행령 제194조의14·제194조의15)

조문 원문은 `data/statutes/지방세법/법률/제106조/`, `제182조/`, `제234조의15/`, `시행령/제101조/` 등, 버전표는 `docs/ltx106/versions.md`.

토지는 종합합산이 원칙이고, 시행령이 정한 건축물의 부속토지 등은 별도합산, 시행령이 한정해 열거한 토지는 분리과세한다.
이 모듈은 과세기준일(`date`, 매년 6월 1일) 현재의 현황으로 그 토지의 구분을 계산하고, 과세관청이 적용한 구분(`assessed`)과 같으면
처분이 적법하다고 본다. 조문이 날짜·비율·개월·배율로 정한 요건은 계산한다.

- 건축물 시가표준액 ÷ 부속토지 시가표준액 미달 비율: ~1995년 10%, 1996~2010. 5. 31. 3%, 2010. 6. 1.~ 2%.
- 건축 중인 건축물(1990. 6. 29.~): 정당한 사유 없이 6개월 이상 공사 중단이면 제외. 건축기간 경과 제외는 2010. 5. 31.까지.
- 주거용 건축물의 부속토지: 2004년까지 종합합산. 2005년부터는 주택분 재산세라 이 구분 밖(판단 유보).
- 농지(개인): 2001년까지 '소재지 거주·영농 목적 소유', 2002년부터 '실제 영농에 사용'. 시 이상 도시지역 안은 개발제한구역·녹지지역만.
- 종중·사회복지사업자 농지, 종중·상수원보호구역 임야: 1990. 5. 31. 이전부터 소유(1996. 4. 27.~ 상속, 2000. 1. 1.~ 합병 취득 포함).
  개발제한구역 등 임야: 1989. 12. 31. 이전부터 소유(같은 예외).
- 전기사업자 발전·송변전 시설 토지(1995~): 2003년까지 '승인을 얻어 취득', 2004년부터 '제5조 제1항에 의하여 취득'.
- 별도합산 건축물 부속토지 한도: 바닥면적 × 용도지역별 적용배율.

결론은 `lawful`, `unlawful`, `undetermined`. 판결이 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
`assessed`가 없으면 종합합산으로 과세한 것으로 본다(가정, `docs/ltx106/README.md` 한계).
-/

namespace VJK.LocalTax.PropertyClass

/-- 과세대상 구분: 종합합산 | 별도합산 | 분리과세. -/
inductive Class | general | special | separate
  deriving DecidableEq, Repr

/-- 다투어진 토지의 현황(판결이 인정한 것). -/
inductive Land
  | building        -- 공장용이 아닌 건축물의 부속토지(건축 중 포함)
  | farmland        -- 전·답·과수원
  | forest          -- 임야
  | factory         -- 공장용 건축물의 부속토지라고 주장·인정된 토지
  | power           -- 전기사업자의 발전·송전·변전 시설 관련 토지
  | listedSpecial   -- 시행령이 별도합산으로 열거한 토지라고 주장된 토지
  | listedSeparate  -- 시행령이 분리과세로 열거한 그 밖의 사업용 토지라고 주장된 토지
  | bare            -- 나대지 등
  deriving DecidableEq, Repr

inductive Zone | exclusiveResidential | commercial | generalResidential | industrial | green | unplanned | nonUrban
  deriving DecidableEq, Repr
inductive Owner | individual | farmCorp | clan | welfare | ruralCorp | reclaimCorp | other
  deriving DecidableEq, Repr
inductive ForestKind | managed | heritage | park | clan | restricted | waterSource | none
  deriving DecidableEq, Repr
inductive Acq | inherit | merger | other
  deriving DecidableEq, Repr
/-- 전기사업자의 토지 취득 근거: 승인 | 승인 면제 사업 | 특례법 시행 전 취득 | 전원개발사업과 무관. -/
inductive Approval | approved | exempt | preAct | none
  deriving DecidableEq, Repr
/-- 발전·송변전 토지의 이용: 시설 자체 부지 | 가동·운영에 필수불가결 | 관련만 있음. -/
inductive SiteUse | facility | indispensable | related
  deriving DecidableEq, Repr

structure Facts where
  /-- 과세기준일(YYYYMMDD). -/
  date : Nat
  /-- 처분이 적용한 구분. -/
  assessed : Class := .general
  land : Option Land := none
  -- 건축물 부속토지
  completed : Option Bool := none
  construction : Option Bool := none
  haltMonths : Option Nat := none
  haltJustified : Option Bool := none
  periodExpired : Option Bool := none
  permitted : Option Bool := none
  bldgValue : Option Nat := none
  landValue : Option Nat := none
  ratioBelow : Option Bool := none
  residential : Option Bool := none
  floorArea : Option Nat := none
  landArea : Option Nat := none
  zone : Option Zone := none
  -- 농지
  farmed : Option Bool := none
  owner : Option Owner := none
  residentFarmer : Option Bool := none
  urban : Option Bool := none
  greenZone : Option Bool := none
  -- 임야
  forestKind : Option ForestKind := none
  ownedSince : Option Nat := none
  acq : Option Acq := none
  -- 공장
  manufacturing : Option Bool := none
  sepZone : Option Bool := none
  withinStd : Option Bool := none
  -- 발전·송변전
  approval : Option Approval := none
  siteUse : Option SiteUse := none
  -- 그 밖의 열거 토지
  itemSubject : Option Bool := none
  itemUse : Option Bool := none
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

/-- 용도지역별 적용배율(현행 시행령 제101조 제2항, 구 제131조의2 제2항, 구 제194조의14 제2항). -/
def multiplier : Zone → Nat
  | .exclusiveResidential => 5
  | .commercial => 3
  | .generalResidential => 4
  | .industrial => 4
  | .green => 7
  | .unplanned => 4
  | .nonUrban => 7

/-- 별도합산 한도 면적 = 바닥면적 × 적용배율. -/
def areaLimit (floor : Nat) (z : Zone) : Nat := floor * multiplier z

/-- 건축물 시가표준액이 부속토지 시가표준액에 미달하면 별도합산에서 빠지는 비율(%), 과세기준일 기준.
구 영 제194조의14 ①3호 10%(~1995), 3%(영 제14878호, 1996. 1. 1.~), 2%(영 제22178호 부칙 제2조, 2010. 6. 1. 성립분~). -/
def ratioPct (d : Nat) : Nat := if d < 19960101 then 10 else if d < 20100601 then 3 else 2

/-- 금액이 있으면 계산하고, 없으면 판결의 미달 인정(`ratioBelow`)을 쓴다. -/
def belowRatio (f : Facts) : Bool :=
  match f.bldgValue, f.landValue with
  | some b, some l => decide (b * 100 < l * ratioPct f.date)
  | _, _ => f.ratioBelow.getD false

/-- 완공된 건축물이 있는가. 완공·건축 중 어느 쪽도 적혀 있지 않으면 있는 것으로 본다. -/
def isCompleted (f : Facts) : Bool := f.completed.getD f.construction.isNone

/-- 정당한 사유 없이 6개월 이상 공사 중단. -/
def halted (f : Facts) : Bool :=
  (match f.haltMonths with | some m => decide (m ≥ 6) | none => false) && !(f.haltJustified.getD false)

/-- 건축 중인 건축물로 인정되는가(영 제13033호, 1990. 6. 29.~). 건축기간 경과 제외는 2010. 5. 31.까지. -/
def underConstruction (f : Facts) : Bool :=
  !isCompleted f && f.construction == some true && decide (f.date ≥ 19900629) && !halted f
    && !(decide (f.date < 20100601) && f.periodExpired == some true)

def hasBuilding (f : Facts) : Bool := isCompleted f || underConstruction f

/-- 건축물(공장용 제외)의 부속토지.
`calibrated`: 건축 중인 주거용 건축물은 종합합산 대상인 '주거용 건축물'이 아니다(대법원 2007두14237). -/
def buildingClass (calibrated : Bool) (f : Facts) : Option Class :=
  if !hasBuilding f then some .general
  else if f.permitted == some false then some .general
  else if f.residential == some true && !(calibrated && !isCompleted f) then
    if f.date ≥ 20050105 then none else some .general
  else if isCompleted f && belowRatio f then some .general
  else match f.floorArea, f.landArea, f.zone with
    | some a, some l, some z => if l ≤ areaLimit a z then some .special else none
    | _, _, _ => some .special

/-- 시 이상 도시지역 안의 농지는 개발제한구역·녹지지역 안이어야 한다(단서). -/
def cityOk (f : Facts) : Option Bool :=
  match f.urban with
  | some true => f.greenZone
  | _ => some true

/-- 소유 시기 제한(구 영 제194조의15 ⑤, 현행 영 제102조 ⑨). 상속 예외는 영 제14988호(1996. 4. 27.),
합병 예외는 영 제16673호(2000. 1. 1. 이후 과세기준일분, 대법원 2000두5746도 같은 취지)부터. -/
def cutoffOk (cut : Nat) (from_ : Nat) (f : Facts) : Bool :=
  decide (f.date < from_) ||
  match f.ownedSince with
  | none => true
  | some s => decide (s ≤ cut) || (f.acq == some .inherit && decide (f.date ≥ 19960427))
      || (f.acq == some .merger && decide (f.date ≥ 20000101))

def sepIf (b : Bool) : Option Class := some (if b then .separate else .general)

/-- 전·답·과수원.
`calibrated`: 2001년까지의 문언('영농을 목적으로 소유')에서도 사실상 현황이 경작에 이용되는 토지여야 하고,
정당한 사유로 경작하지 못해도 같다(대법원 2000두9847). -/
def farmlandClass (calibrated : Bool) (f : Facts) : Option Class :=
  let farmed := f.farmed.getD true
  match f.owner.getD .individual with
  | .individual =>
    let base := if f.date < 20020101 then f.residentFarmer.getD true && (!calibrated || farmed) else farmed
    if !base then some .general else (cityOk f).bind sepIf
  | .farmCorp =>
    if f.date < 19900629 then some .general
    else if f.date < 20080101 then some .separate
    else if !farmed then some .general else (cityOk f).bind sepIf
  | .ruralCorp => sepIf (decide (f.date ≥ 19900629))
  | .welfare => sepIf (decide (f.date ≥ 19900629) && cutoffOk 19900531 19900629 f)
  | .clan => sepIf (decide (f.date ≥ 19900629) && cutoffOk 19900531 19900629 f)
  | .reclaimCorp =>
    if f.date < 19971001 || !farmed then some .general else (cityOk f).bind sepIf
  | .other => some .general

/-- 임야. 상수원보호구역 임야는 영 제14481호(1995. 1. 1.)부터, 개발제한구역 등 임야는 영 제13372호(1991. 5. 23.)부터. -/
def forestClass (f : Facts) : Option Class :=
  match f.forestKind with
  | none => some .general
  | some .none => some .general
  | some .managed => sepIf (f.urban != some true)
  | some .heritage => some .separate
  | some .park => some .separate
  | some .clan => sepIf (cutoffOk 19900531 19900629 f)
  | some .waterSource => sepIf (decide (f.date ≥ 19950101) && cutoffOk 19900531 19950101 f)
  | some .restricted => sepIf (decide (f.date ≥ 19910523) && cutoffOk 19891231 19910523 f)

/-- 공장용 건축물의 부속토지: 군·읍·면·산업단지·공업지역이면 공장입지기준면적 안은 분리과세(초과분은 종합합산),
그 밖의 시 지역이면 별도합산.
`calibrated`: 제조·가공 없이 수선(자동차정비)만 하는 건축물은 공장용 건축물이 아니다(대법원 2009두9390). -/
def factoryClass (calibrated : Bool) (f : Facts) : Option Class :=
  if calibrated && f.manufacturing == some false then buildingClass calibrated f
  else if !hasBuilding f then some .general
  else if f.sepZone.getD true then sepIf (f.withinStd.getD true)
  else some .special

/-- 전기사업자의 발전·송전·변전 시설 토지(구 영 제194조의15 ④5호, 구 영 제132조 ④5호, 현행 영 제102조 ⑥5호).
`calibrated`: (1) 승인이 면제되는 전원개발사업으로 승인 없이 취득한 토지도 2003년까지의 문언('승인을 얻어 취득한')에
포함된다(대법원 2006두2626). (2) '직접 사용하고 있는 토지'에는 시설의 가동·운영에 필수불가결한 토지가 포함되고
그 밖의 관련 토지는 포함되지 않는다(대법원 2009두5008). -/
def powerClass (calibrated : Bool) (f : Facts) : Option Class :=
  if f.date < 19950101 then some .general
  else
    let subject := match f.approval with
      | none => true
      | some .approved => true
      | some .preAct => true
      | some .exempt => calibrated || decide (f.date ≥ 20040101)
      | some .none => false
    let use := match f.siteUse with
      | none => true
      | some .facility => true
      | some .indispensable => calibrated
      | some .related => false
    sepIf (subject && use)

/-- 시행령이 열거한 토지: 그 호의 주체·사업 요건과 용도·목적 요건을 모두 갖추어야 한다.
열거는 한정적이다(대법원 2001두5101, 2011두19963: 문언과 같다). -/
def listedOk (f : Facts) : Bool := f.itemSubject.getD true && f.itemUse.getD true

/-- 그 토지의 구분. `none`은 판단 유보(토지 종류 미상, 종합토지세 시행 전, 2005년 이후 주택, 한도 초과로 구분이 섞임). -/
def classify (calibrated : Bool) (f : Facts) : Option Class :=
  if f.date < 19900101 then none
  else match f.land with
    | none => none
    | some .building => buildingClass calibrated f
    | some .farmland => farmlandClass calibrated f
    | some .forest => forestClass f
    | some .factory => factoryClass calibrated f
    | some .power => powerClass calibrated f
    | some .listedSpecial => some (if listedOk f then .special else .general)
    | some .listedSeparate => sepIf (listedOk f)
    | some .bare => some .general

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  match classify calibrated f with
  | none => .undetermined
  | some c => if c = f.assessed then .lawful else .unlawful

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.LocalTax.PropertyClass

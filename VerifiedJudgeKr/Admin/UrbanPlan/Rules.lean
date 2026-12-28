import VerifiedJudgeKr.Basic

/-!
# 도시계획시설의 실효·매수청구·시행자 지정·실시계획·수용, 개발행위허가 대상 (명제 규칙)

국토의 계획 및 이용에 관한 법률(국토계획법) 제47조·제48조·제56조·제86조·제88조·제95조·제96조와
옛 도시계획법의 대응 조문. 조문 원문은 싣지 않는다. 참조와 확인 범위는 `docs/plan48/versions.md`,
`docs/plan48/rules.json`에 있다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것.
2. **평가적 원시 술어**(`World`의 `Prop` 필드, `rules.json`의 `evaluative`): 판례 파일의 `Assessments`에만 쓴다.
3. **법령 규칙**(이 파일의 `def`). 판례 법리에서 온 것은 `[법리]`로 표시하고 출처를 `rules.json`의 `doctrines`에 적는다.

판결문이 말하지 않은 사실은 `World`에서 아무 값이나 될 수 있다. 정리는 모든 `w`에 대해 서야 하므로,
적히지 않은 사실에서 부정 결론이 나오지 않는다. 대장은 `필드 = none`을 전제로 쓰지 않는다.

## 다루지 않는 것
보상액·환매, 재개발·재건축, 이행강제금, 개발행위허가 기준(제58조)의 재량 판단, 도시계획시설결정 자체의 형량 하자,
도시계획시설채권, 형량.
-/

namespace VJK.Admin.UrbanPlan

/-- 법원이 적용한 법(사실: 판결문이 적은 적용 법조). -/
inductive Law
  /-- 국토계획법(2003. 1. 1. 시행 법률 제6655호부터). -/
  | land
  /-- 옛 도시계획법(2002. 12. 31.까지). -/
  | old
  deriving Repr, DecidableEq

/-- 시행자로 지정받는(받으려는) 자의 종류. 국토계획법 제86조 제7항 각 호, 시행령 제96조 제3항·제4항. -/
inductive Applicant
  /-- 국가 또는 지방자치단체(제1호). -/
  | state
  /-- 시행령 제96조 제3항이 드는 공공기관(제2호). -/
  | publicInst
  /-- 지방공사·지방공단(시행령 제96조 제4항 제1호). -/
  | localCorp
  /-- 다른 법률로 도시계획시설사업이 포함된 사업의 시행자로 지정된 자(같은 항 제2호). -/
  | otherLaw
  /-- 관리청에 무상으로 귀속되는 공공시설을 설치하려는 자(같은 항 제3호). -/
  | freeReversion
  /-- 기부를 조건으로 시설물을 설치하려는 자(같은 항 제4호). -/
  | donation
  /-- 위 어디에도 들지 않는 민간. -/
  | priv
  deriving Repr, DecidableEq

/-- 수용·사용하려는 대상(국토계획법 제95조 제1항). -/
inductive Target
  | land
  | building
  /-- 토지에 정착된 건축물 아닌 물건. -/
  | fixture
  /-- 소유권 외의 권리. -/
  | right
  deriving Repr, DecidableEq

/-- 개발행위의 종류(국토계획법 제56조 제1항 각 호). -/
inductive Act
  | build
  | structure_
  | landform
  | quarry
  | split
  | stack
  deriving Repr, DecidableEq

/-- 용도지역. -/
inductive Zone
  | residential | commercial | industrial | green
  | management | agriForest | natureReserve
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. -/
structure World where
  /-- 법원이 적용한 법. -/
  law : Option Law
  -- 도시계획시설결정과 실효
  /-- 도시계획시설결정의 (최초) 고시일. -/
  decidedOn : Option Date
  /-- 판단 기준일: 실효 여부가 문제 되는 날(처분일 등). -/
  asOf : Option Date
  /-- 실효일이 오기 전에 그 시설의 설치에 관한 사업이 시행됐는지(실시계획 인가 또는 그에 상당하는 절차 포함,
  제47조 제1항 괄호). `some false`는 법원이 시행되지 않았다고 인정한 것이다. -/
  startedInTime : Option Bool
  /-- 고시일(기산일)부터 10년이 지나도록 사업이 시행되지 않았다고 법원이 인정했는지. -/
  tenYearsIdle : Option Bool
  -- 매수청구
  /-- 그 토지의 지목이 대(垈)인지. -/
  isDae : Option Bool
  /-- 청구인이 그 토지의 소유자인지. -/
  ownsLand : Option Bool
  /-- 매수청구일. -/
  requestedOn : Option Date
  /-- 청구 상대방이 특별시장·광역시장·시장·군수 등(그 권한을 위임받은 자 포함)인지. -/
  toMayor : Option Bool
  /-- 시행자가 정해졌거나 설치·관리 의무자가 구체적으로 확정된 다른 사람이 있는지(제47조 제1항 단서).
  [법리] 의무자가 잠재적으로 있는 것만으로는 부족하고 구체적으로 확정돼야 한다(2006두4738). -/
  otherDutyFixed : Option Bool
  /-- 매수하지 않기로 결정했다고 법원이 인정했는지(제47조 제7항 제1호). -/
  purchaseRefused : Option Bool
  /-- 매수 결정을 알리고 2년이 지나도록 매수하지 않았는지. -/
  notBoughtIn2y : Option Bool
  -- 시행자 지정
  applicant : Option Applicant
  /-- 시행자가 행정청(제86조 제1항~제4항에 따라 스스로 시행)인지. -/
  selfExecuting : Option Bool
  /-- 시행자 지정(변경지정 포함)을 받았는지. -/
  designated : Option Bool
  /-- 지정 처분 당시 사업 대상 토지(국공유지 제외) 면적 가운데 신청인이 소유한 비율(분자, 분모).
  [법리] 소유는 민법상 소유권 취득을 기준으로 한다(2016두35120). -/
  ownShare : Option (Nat × Nat)
  /-- 지정 처분 당시 (동의한 토지 소유자 수, 토지 소유자 총수).
  [법리] 처분 시를 기준으로 공유자는 각각 한 사람으로 센다(2013두7025). -/
  consent : Option (Nat × Nat)
  -- 실시계획
  /-- 실시계획 인가가 필요 없는 시행자(국토교통부장관, 시ㆍ도지사, 대도시 시장)가 작성했는지. -/
  approvalExempt : Option Bool
  /-- 실시계획 인가를 받았는지. -/
  planApproved : Option Bool
  /-- 실시계획(인가)이 고시됐는지. -/
  planNoticed : Option Bool
  /-- 실시계획 인가일(작성일). -/
  planOn : Option Date
  /-- 실시계획 고시일. -/
  planNoticedOn : Option Date
  /-- 실시계획이 다른 법률에 따라 의제된 것인지. -/
  planDeemed : Option Bool
  /-- 실시계획에 사업시행기간 중 대상 토지를 제3자에게 팔고 그 제3자가 시설을 설치하게 하는 내용이 있는지. -/
  thirdPartyBuild : Option Bool
  /-- 실시계획이 폐지된 날. -/
  planAbolishedOn : Option Date
  /-- 실시계획 폐지·실효 뒤 다른 도시계획시설사업이 시행되는지. -/
  otherProject : Option Bool
  -- 수용
  target : Option Target
  /-- 실시계획에서 정한 사업시행기간의 끝 날(그 기간이 끝나기 전에 변경인가로 늘어났으면 늘어난 날). -/
  periodEnd : Option Date
  /-- (협의취득하지 못한) 그 토지에 관하여 수용재결을 신청한 날. -/
  appliedOn : Option Date
  /-- 그 토지에 관하여 시행기간 안에 재결신청을 했다/하지 않았다고 법원이 날짜 없이 인정했는지. -/
  appliedInPeriod : Option Bool
  /-- 시행기간이 끝난 뒤에 있은 변경인가의 고시일. -/
  reapprovedOn : Option Date
  /-- 그 변경인가가 정한 새 시행기간의 끝 날. -/
  reapprovedEnd : Option Date
  /-- `asOf`까지 재결신청이 없었는지(없었다고 인정하면 `some true`). -/
  noApplication : Option Bool
  /-- 실시계획 고시일부터 5년이 지나기 전에 필요한 토지 면적의 3분의 2 이상을 소유하거나 권원을 확보했는지. -/
  securedTwoThirds : Option Bool
  /-- 필요한 토지·건축물 등을 모두 소유하거나 권원을 확보했는지(제88조 제8항). -/
  securedAll : Option Bool
  -- 개발행위
  act : Option Act
  /-- 행위 토지가 도시계획구역 안인지(옛 도시계획법의 요건). -/
  inPlanArea : Option Bool
  zone : Option Zone
  /-- 행위한 날. -/
  actOn : Option Date
  /-- 절토·성토·정지·포장 등으로 토지의 형상을 사실상 변경했는지. -/
  shapeChanged : Option Bool
  /-- 포장했는지. -/
  paved : Option Bool
  /-- 절토·성토의 높이 또는 깊이(cm, 여러 차례면 누적). -/
  cutCm : Option Nat
  /-- 지목의 변경을 수반하는지. -/
  categoryChange : Option Bool
  /-- 조성이 완료된 기존 대지 안에서 건축물·공작물을 설치하기 위한 굴착인지. -/
  onFinishedLot : Option Bool
  /-- 그 굴착 말고 별도의 절토·성토·정지를 했는지. -/
  extraGrading : Option Bool
  /-- 2003. 1. 1. 당시 옛 도시계획구역 밖이던 땅인지(부칙 제18조 제1항). -/
  outsideOldArea : Option Bool
  /-- 2003. 1. 1. 당시 그 개발행위를 실제로 하고 있었는지. -/
  underwayIn2003 : Option Bool
  /-- 2003. 1. 1. 전에 그 행위에 필요한 관계 법령의 인허가를 받았는지. -/
  licensedBy2003 : Option Bool
  /-- 행위의 목적이 경작인지. -/
  forFarming : Option Bool
  /-- 도시계획(시설)사업에 의한 행위인지. -/
  byPlanProject : Option Bool
  /-- 재해복구·재난수습을 위한 응급조치인지. -/
  emergency : Option Bool
  /-- (분할) 건축물이 있는 대지의 분할인지. -/
  lotWithBuilding : Option Bool
  /-- (분할) 관계 법령에 따른 허가·인가 등을 받고 하는 분할인지. -/
  otherPermit : Option Bool
  /-- (분할) 건축법상 분할제한면적(옛 법에서는 건축법 등의 면적·건폐율·공지·너비 기준) 미만으로 나누는지. -/
  belowMinLot : Option Bool
  /-- (분할) 법원의 확정판결에 따른 분할인지(조정조서는 넣지 않는다). -/
  byJudgment : Option Bool
  /-- (적치) 물건을 1개월 이상 쌓아 놓는지. -/
  stackedMonth : Option Bool
  /-- (적치) 사용승인을 받은 건축물의 울타리 안(적법하게 조성된 대지)인지. -/
  insideFence : Option Bool
  /-- 그 행위에 관하여 개발행위허가(옛 법의 허가)를 받았는지. -/
  permitted : Option Bool
  -- 평가적 원시 술어
  /-- [평가] 지정 처분 요건 흠결을 중대하다고 볼 수 없는 특별한 사정이 있다(2016두35120). -/
  desigSpecial : Prop
  /-- [평가] 지정 처분 당시 관련 법령의 해석에 다툼의 여지가 없고 흠결이 객관적으로 드러난다. -/
  desigClear : Prop
  /-- [평가] 실시계획이 도시계획시설의 결정·구조·설치 기준과 도시계획시설결정에 맞다(제88조 제3항). -/
  planFits : Prop
  /-- [평가] 실시계획 인가의 흠이 법규의 중요한 부분을 위반한 중대한 것이다. -/
  planGrave : Prop
  /-- [평가] 실시계획 인가 당시 그 흠에 관한 법리가 명백히 밝혀져 해석에 다툼의 여지가 없었다(2012두12884). -/
  planClear : Prop
  /-- [평가] 선행 도시계획시설결정이 당연무효다. -/
  decisionVoid : Prop
  /-- [평가] 도시계획시설결정이 위법하다(당연무효인지는 묻지 않는다). -/
  decisionUnlawful : Prop
  /-- [평가] 그 대상이 도시계획시설사업에 필요하다(제95조 제1항). -/
  needed : Prop
  /-- [평가] 시행기간이 끝난 뒤의 변경인가가 새 인가로서의 요건을 갖췄다(취소사유가 있어도 당연무효가 아니면 된다). -/
  reapprovalMeets : Prop
  /-- [평가] 옛 도시계획법 제4조·제46조와 그 시행령의 적치 기준에 든다(원문 미확인이라 규칙으로 풀지 않았다). -/
  oldStackCovered : Prop
  /-- [평가][법리] 형상의 변경으로 원상회복이 어려운 상태에 있다(93도403, 94도3209). -/
  hardToRestore : Prop
  /-- [평가] 경작을 위한 형질변경의 범위 안에 있다(제56조 제1항 제2호 괄호, 시행령 제51조 제2항). -/
  farmingProper : Prop

/-! ## 기간 계산: `YYYYMMDD`에 햇수를 더한다

`t`가 `d`부터 `n`년이 되는 날의 다음 날 이후라는 것은 `addYears d n < t`다(민법 제157조 초일 불산입, 제160조).
2월 29일에서 시작해 해당일이 없으면 2월 28일이 끝 날이고, 그 다음 날은 3월 1일이라 같은 식이 선다. -/

def addYears (d : Date) (n : Nat) : Date := d + n * 10000

/-- `t`가 `d`부터 `n`년이 되는 날보다 뒤다. -/
def YearsPassed (d : Date) (n : Nat) (t : Date) : Prop := addYears d n < t

/-! ## 도시계획시설결정의 실효: 국토계획법 제48조 제1항, 옛 도시계획법 제41조, 부칙 제16조 제1항 -/

/-- 고시일이 `d`인 시설결정의 실효일이 `t`이거나 그 전이다(사업이 시행되지 않았을 때).
* 2000. 7. 2. 이후 고시: 고시일부터 20년이 되는 날의 다음 날.
* 2000. 7. 1. 이전 고시: 기산일이 2000. 7. 1.이다(법률 제6655호 부칙 제16조 제1항 제1호).
  기산일 당일을 넣어 20년이 되는 날은 2020. 6. 30., 실효일은 2020. 7. 1.로 본다. -/
def LapseDue (d t : Date) : Prop :=
  (d ≤ 20000701 ∧ 20200701 ≤ t) ∨ (20000701 < d ∧ YearsPassed d 20 t)

/-- 제48조 제1항에 따라 `asOf` 현재 시설결정이 효력을 잃었다. -/
def LapsedIdle (w : World) : Prop :=
  ∃ d t, w.decidedOn = some d ∧ w.asOf = some t ∧ LapseDue d t ∧ w.startedInTime = some false

/-- 장기미집행 시설의 실시계획이 `t` 현재 효력을 잃었다: 제88조 제7항·제8항(2020. 1. 1. 시행, 법률 제16492호).
* 시설결정 고시일부터 10년 뒤에 인가(작성)받은 실시계획만 해당한다. 다른 법률로 의제된 것은 제외한다.
* 고시일부터 5년 안에 재결신청이 없으면 5년이 지난 다음 날 실효한다. 그 전에 토지 3분의 2 이상을 확보했으면 7년이다.
* 부칙 제2조: 시행 당시 이미 인가받은 실시계획은 고시일 대신 시행일(2020. 1. 1.로 본다)부터 센다.
* 모든 토지 등을 확보했으면 실효하지 않는다(제8항). -/
def PlanLapsedAt (w : World) (t : Date) : Prop :=
  ∃ d p n, w.decidedOn = some d ∧ w.planOn = some p ∧ w.planNoticedOn = some n ∧
    addYears d 10 ≤ p ∧ w.planDeemed = some false ∧ w.noApplication = some true ∧
    w.securedAll = some false ∧
    (let base := if n < 20200101 then 20200101 else n
     (w.securedTwoThirds = some false ∧ YearsPassed base 5 t) ∨ YearsPassed base 7 t)

/-- 실시계획이 폐지되거나 실효해 시설결정이 효력을 잃었다: 제88조 제9항(2020. 1. 1. 시행).
20년이 되는 날의 다음 날 전에 폐지·실효하고 다른 사업이 없으면 그 다음 날, 뒤에 폐지·실효하면 그날 효력을 잃는다.
어느 쪽이든 `asOf`가 실효일 이후이고 폐지·실효가 `asOf` 이전이면 효력을 잃은 상태다. -/
def LapsedByPlan (w : World) : Prop :=
  ∃ d t, w.decidedOn = some d ∧ w.asOf = some t ∧ LapseDue d t ∧ w.otherProject = some false ∧
    ((∃ a, w.planAbolishedOn = some a ∧ 20200101 ≤ a ∧ a ≤ t) ∨ PlanLapsedAt w t)

/-- `asOf` 현재 도시계획시설결정이 효력을 잃었다. -/
def Lapsed (w : World) : Prop := LapsedIdle w ∨ LapsedByPlan w

/-! ## 매수청구: 국토계획법 제47조, 옛 도시계획법 제40조 -/

/-- 고시일부터 10년 이내에 사업이 시행되지 않았다. 법원이 그렇게 인정했거나 날짜로 선다.
날짜로 셀 때 고시일을 그대로 쓴다. 부칙 제16조 제1항은 본문에서 "실효"의 기산일만 정하고, 매수청구의 기산일은
제2항(국토이용관리법상 시설)에서만 함께 정한다. -/
def TenYearsIdle (w : World) : Prop :=
  w.tenYearsIdle = some true ∨
  (∃ d r, w.decidedOn = some d ∧ w.requestedOn = some r ∧ YearsPassed d 10 r ∧ w.startedInTime = some false)

/-- 청구 상대방이 맞다. 본문은 시장·군수 등이고, 단서의 의무자가 확정돼 있으면 그 사람이다. -/
def RightAddressee (w : World) : Prop :=
  (w.toMayor = some true ∧ w.otherDutyFixed = some false) ∨
  (w.toMayor = some false ∧ w.otherDutyFixed = some true)

/-- 그 토지의 매수를 청구할 수 있다. -/
def MayRequestPurchase (w : World) : Prop :=
  TenYearsIdle w ∧ w.isDae = some true ∧ w.ownsLand = some true ∧ RightAddressee w

/-- 매수 거부·지연으로 허가를 받아 건축물 등을 설치할 수 있는 상태다(제47조 제7항 각 호).
설치할 수 있는 건축물의 종류(시행령 제41조 제5항)는 보지 않는다. -/
def BuildAfterRefusal (w : World) : Prop :=
  MayRequestPurchase w ∧
    (w.purchaseRefused = some true ∨ w.notBoughtIn2y = some true)

/-! ## 민간 시행자 지정: 국토계획법 제86조 제5항·제7항, 시행령 제96조 제2항 -/

/-- 소유 비율이 3분의 2 이상이다. -/
def ShareOk (w : World) : Prop := ∃ a b, w.ownShare = some (a, b) ∧ 0 < b ∧ 2 * b ≤ 3 * a
/-- 소유 비율이 3분의 2에 못 미친다. -/
def ShareShort (w : World) : Prop := ∃ a b, w.ownShare = some (a, b) ∧ 3 * a < 2 * b
/-- 동의자가 토지 소유자 총수의 2분의 1 이상이다. -/
def ConsentOk (w : World) : Prop := ∃ a b, w.consent = some (a, b) ∧ 0 < b ∧ b ≤ 2 * a
/-- 동의자가 토지 소유자 총수의 2분의 1에 못 미친다. -/
def ConsentShort (w : World) : Prop := ∃ a b, w.consent = some (a, b) ∧ 2 * a < b

/-- 제86조 제7항 각 호에 들어 소유·동의 요건을 묻지 않는 자다. -/
def RatioExempt (w : World) : Prop := ∃ a, w.applicant = some a ∧ a ≠ .priv

/-- 시행자 지정의 소유·동의 요건을 갖췄다(또는 묻지 않는다). -/
def DesignationReqMet (w : World) : Prop :=
  w.law = some .land ∧ (RatioExempt w ∨ (ShareOk w ∧ ConsentOk w))

/-- 민간인데 소유 또는 동의 요건을 갖추지 못했다. 둘 가운데 하나만 못 갖춰도 흠이다. -/
def DesignationDefect (w : World) : Prop :=
  w.law = some .land ∧ w.applicant = some .priv ∧ (ShareShort w ∨ ConsentShort w)

/-- 시행자 지정 처분이 당연무효다.
[법리] 소유·동의 요건의 흠결은 특별한 사정이 없으면 중대하다(2016두35120). 명백성은 `desigClear`로 받는다. -/
def DesignationVoid (w : World) : Prop :=
  DesignationDefect w ∧ ¬ w.desigSpecial ∧ w.desigClear

/-- 그 사람이 사업시행자다: 행정청이 스스로 시행하거나(제86조 제1항~제4항) 지정을 받았다(제5항).
[법리] 지정이 당연무효면 시행자가 아니다(2020다280890). 사업 부지의 소유권을 넘겨받은 것만으로는 시행자 지위가 넘어오지 않는다(2024두49933). -/
def Implementer (w : World) : Prop :=
  w.selfExecuting = some true ∨ (w.designated = some true ∧ ¬ DesignationVoid w)

/-- 스스로 시행하는 행정청이거나 지정을 받았다. 지정이 당연무효인지는 묻지 않는다(약한 목표). -/
def Designated (w : World) : Prop := w.selfExecuting = some true ∨ w.designated = some true

/-! ## 실시계획의 인가: 국토계획법 제88조, 옛 도시계획법 제25조 -/

/-- 실시계획 인가에 위법이 있다.
* 시설의 결정·구조·설치 기준에 맞지 않는다(제88조 제3항).
* [법리] 시행기간 중 토지를 제3자에게 팔아 그 제3자가 시설을 설치하게 하는 내용이 들어 있다(2016두35120). -/
def PlanUnlawful (w : World) : Prop :=
  ¬ w.planFits ∨ (w.law = some .land ∧ w.applicant = some .priv ∧ w.thirdPartyBuild = some true)

/-- 실시계획 인가가 당연무효다.
[법리] 시행자 지정 또는 시설결정이 당연무효면 그것을 전제로 한 인가도 무효다(2016두35120, 2016두49938).
그 밖에는 인가 자체의 흠이 중대하고 명백해야 한다(2012두12884). -/
def PlanVoid (w : World) : Prop :=
  DesignationVoid w ∨ w.decisionVoid ∨ (PlanUnlawful w ∧ w.planGrave ∧ w.planClear)

/-- 시설결정의 흠을 실시계획 인가의 위법 사유로 주장할 수 있다.
[법리] 두 처분은 독립된 처분이라 시설결정이 당연무효가 아니면 흠이 승계되지 않는다(2016두49938, 2025두33478). -/
def DefectCarries (w : World) : Prop := w.decisionUnlawful ∧ w.decisionVoid

/-! ## 수용: 국토계획법 제95조·제96조, 옛 도시계획법 제29조·제30조 -/

/-- 유효하게 쓸 수 있는 실시계획이 있다: 인가를 받았거나 인가가 필요 없고, 고시됐다(사업인정·고시로 본다). -/
def PlanInPlace (w : World) : Prop :=
  (w.planApproved = some true ∨ w.approvalExempt = some true) ∧ w.planNoticed = some true

/-- 시행기간 안에 재결신청이 없어 그 토지에 대한 당초 실시계획 인가가 효력을 잃었다.
재결신청을 시행기간 안에 해야 한다는 것은 제96조 제2항 단서(옛 도시계획법 제30조 제2항 단서)다.
[법리] 기간 안에 협의취득도 재결신청도 없으면 인가는 기간 만료일의 다음 날 실효하고, 실효는 토지마다 본다
(90누9971, 95누15551, 97누2191). -/
def PlanExpired (w : World) : Prop :=
  w.appliedInPeriod = some false ∨ (∃ e a, w.periodEnd = some e ∧ w.appliedOn = some a ∧ e < a)

/-- [법리] 기간이 끝난 뒤의 변경인가는 실효한 인가를 소급해 살리지 못하지만, 새 인가의 요건을 갖췄으면
새 인가로서 효력이 있다(90누9971, 93누24230, 2003두9312). 재결신청이 그 새 기간 안에 있어야 한다. -/
def Renewed (w : World) : Prop :=
  ∃ n e a, w.reapprovedOn = some n ∧ w.reapprovedEnd = some e ∧ w.appliedOn = some a ∧ n ≤ a ∧ a ≤ e ∧
    w.reapprovalMeets

/-- 재결신청이 늦었다: 당초 인가가 실효했고 새 인가로 볼 변경인가도 없다. -/
def AppliedLate (w : World) : Prop := PlanExpired w ∧ ¬ Renewed w

/-- 재결신청이 시행기간 안에 있었다. -/
def AppliedInTime (w : World) : Prop :=
  (∃ e a, w.periodEnd = some e ∧ w.appliedOn = some a ∧ a ≤ e) ∨ w.appliedInPeriod = some true ∨ Renewed w

/-- 수용할 수 없는 사유가 있다. -/
def TakingBarred (w : World) : Prop :=
  PlanVoid w ∨ AppliedLate w ∨ w.planNoticed = some false ∨
  (w.selfExecuting = some false ∧ w.designated = some false) ∨
  (∃ t, w.asOf = some t ∧ PlanLapsedAt w t)

/-- 수용의 본문 요건을 갖췄다. 막는 사유(`TakingBarred`)가 없다는 것까지 말하지는 않는다.
`Target`의 네 갈래는 모두 제95조 제1항 각 호에 있다. 건축물은 토지나 정착물과 따로 수용할 수 있다(2005두9583). -/
def TakingReqMet (w : World) : Prop :=
  Designated w ∧ PlanInPlace w ∧ (∃ x, w.target = some x) ∧ w.needed

/-! ## 개발행위허가 대상: 국토계획법 제56조, 시행령 제51조·제53조, 옛 도시계획법 제4조·제46조 -/

/-- 토지의 형질변경이다. [법리] 형상을 사실상 변경하고 원상회복이 어려운 상태에 있어야 한다
(93도403, 94도3209. 국토계획법 시행령 제51조에 대해서도 같다: 2012두28926). -/
def LandformChange (w : World) : Prop := w.shapeChanged = some true ∧ w.hardToRestore

/-- 허가를 받아야 하는 토지분할이다(시행령 제51조 제1항 제5호 가목·나목). 다목(너비 5미터 이하)은 옮기지 않았다. -/
def SplitInScope (w : World) : Prop :=
  (∃ z, w.zone = some z ∧ (z = .green ∨ z = .management ∨ z = .agriForest ∨ z = .natureReserve) ∧
    w.otherPermit = some false) ∨ w.belowMinLot = some true

/-- 허가를 받아야 하는 적치다(제56조 제1항 제5호, 시행령 제51조 제1항 제6호). -/
def StackInScope (w : World) : Prop :=
  (∃ z, w.zone = some z ∧ (z = .green ∨ z = .management ∨ z = .natureReserve)) ∧
    w.stackedMonth = some true ∧ w.insideFence = some false

/-- 허가 대상 행위의 본문에 든다. 옛 도시계획법은 도시계획구역 안의 행위여야 한다.
옛 법의 분할은 판결이 인용한 기준(92누7542, 92누15949, 96누7519)대로 건축법 등의 기준에 미달하는 분할이고,
적치는 원문을 확인하지 못해 `oldStackCovered`로 받는다. 예외(`PermitExempt`)가 없다는 것까지 말하지는 않는다. -/
def InPermitScope (w : World) : Prop :=
  (w.law = some .land ∨ (w.law = some .old ∧ w.inPlanArea = some true)) ∧
  (match w.act with
   | some .build => True
   | some .structure_ => True
   | some .landform => LandformChange w
   | some .quarry => True
   | some .split => (w.law = some .land ∧ SplitInScope w) ∨ (w.law = some .old ∧ w.belowMinLot = some true)
   | some .stack => (w.law = some .land ∧ StackInScope w) ∨ (w.law = some .old ∧ w.oldStackCovered)
   | none => False)

/-- 경작을 위한 형질변경으로 허가가 필요 없다. 2012. 4. 10. 이후 행위는 지목 변경을 수반하거나 2미터 이상
절토·성토하면 해당하지 않는다(시행령 제51조 제2항 제3호·제4호. 전·답 사이 지목 변경, 조례는 보지 않는다). -/
def FarmingExempt (w : World) : Prop :=
  w.act = some .landform ∧ w.forFarming = some true ∧ w.farmingProper ∧
  ¬ ((∃ a, w.actOn = some a ∧ 20120410 ≤ a) ∧
     (w.categoryChange = some true ∨ ∃ h, w.cutCm = some h ∧ 200 ≤ h))

/-- 50센티미터 이내의 절토·성토·정지다(시행령 제53조 제3호 가목. 포장은 제외).
주거·상업·공업지역 밖에서는 지목 변경을 수반하지 않아야 한다. -/
def MinorCut (w : World) : Prop :=
  w.law = some .land ∧ w.act = some .landform ∧ (∃ h, w.cutCm = some h ∧ h ≤ 50) ∧ w.paved = some false ∧
  ((∃ z, w.zone = some z ∧ (z = .residential ∨ z = .commercial ∨ z = .industrial)) ∨ w.categoryChange = some false)

/-- 조성이 완료된 기존 대지에서 건축물 등을 설치하기 위한 굴착이다(시행령 제53조 제3호 다목, 옛 형질변경 규칙 제2조).
[법리] 별도의 절토·성토·정지가 필요하면 여기에 들지 않는다(98두14112, 2022두31143). -/
def LotExempt (w : World) : Prop :=
  w.act = some .landform ∧ w.onFinishedLot = some true ∧ w.extraGrading = some false

/-- 부칙(2002. 2. 4.) 제18조 제1항: 시행 당시 옛 도시계획구역 밖에서 개발행위를 하고 있는 자에게는 제56조를 적용하지
않는다. [법리] 이미 관계 법령의 인허가를 받은 사람도 포함한다(2012두28926). -/
def Grandfathered (w : World) : Prop :=
  w.law = some .land ∧ w.outsideOldArea = some true ∧
    (w.underwayIn2003 = some true ∨ w.licensedBy2003 = some true)

/-- [법리] 옛 도시계획법에서는 확정판결에 따른 토지분할에 허가가 필요 없다(92누15949, 96누7519).
국토계획법에서는 확정판결이 허가를 대신하지 못한다(2013두1621). -/
def JudgmentSplit (w : World) : Prop :=
  w.law = some .old ∧ w.act = some .split ∧ w.byJudgment = some true

/-- 허가를 받지 않아도 되는 사유가 있다: 도시계획사업에 의한 행위(제56조 제1항 단서), 경작, 응급조치(제4항 제1호),
기존 대지의 굴착, 부칙 제18조, 옛 법의 확정판결 분할,
50센티미터 이내의 절토·성토, 건축물이 있는 대지의 분할(제56조 제1항 제4호 괄호). 그 밖의 경미한 행위는 옮기지 않았다. -/
def PermitExempt (w : World) : Prop :=
  w.byPlanProject = some true ∨ FarmingExempt w ∨ w.emergency = some true ∨
  LotExempt w ∨ MinorCut w ∨ Grandfathered w ∨ JudgmentSplit w ∨
  (w.act = some .split ∧ w.lotWithBuilding = some true)

/-- 허가가 필요한 행위를 허가 없이 했다. -/
def Unpermitted (w : World) : Prop := InPermitScope w ∧ w.permitted = some false

/-! ## 일반 정리 -/

/-- 실효일이 오지 않았으면 효력을 잃지 않는다. -/
theorem not_lapsed_of_not_due (w : World) {d t : Date} (hd : w.decidedOn = some d) (ht : w.asOf = some t)
    (h : ¬ LapseDue d t) : ¬ Lapsed w := by
  rintro (⟨d', t', h1, h2, h3, _⟩ | ⟨d', t', h1, h2, h3, _⟩) <;>
  · rw [hd] at h1; rw [ht] at h2; cases h1; cases h2; exact h h3

/-- 소유 요건을 갖춘 것과 못 갖춘 것은 함께 서지 않는다. -/
theorem share_exclusive (w : World) : ¬ (ShareOk w ∧ ShareShort w) := by
  rintro ⟨⟨a, b, h1, _, h2⟩, ⟨a', b', h3, h4⟩⟩
  rw [h1] at h3; cases h3; omega

/-- 동의 요건도 같다. -/
theorem consent_exclusive (w : World) : ¬ (ConsentOk w ∧ ConsentShort w) := by
  rintro ⟨⟨a, b, h1, _, h2⟩, ⟨a', b', h3, h4⟩⟩
  rw [h1] at h3; cases h3; omega

/-- 요건을 갖춘 지정에는 소유·동의 요건의 흠이 없다. -/
theorem reqMet_not_defect (w : World) (h : DesignationReqMet w) : ¬ DesignationDefect w := by
  rintro ⟨_, hp, hs⟩
  rcases h with ⟨_, ⟨a, ha, hne⟩ | ⟨ho, hc⟩⟩
  · rw [hp] at ha; cases ha; exact hne rfl
  · rcases hs with hs | hs
    · exact share_exclusive w ⟨ho, hs⟩
    · exact consent_exclusive w ⟨hc, hs⟩

theorem not_reqMet_of_defect (w : World) (h : DesignationDefect w) : ¬ DesignationReqMet w :=
  fun r => reqMet_not_defect w r h

/-- 새 인가로 볼 변경인가의 기간 안에 신청했으면 늦은 신청이 아니다. -/
theorem not_late_of_renewed (w : World) (h : Renewed w) : ¬ AppliedLate w := fun l => l.2 h

/-- 행정청도 아니고 지정도 받지 않았으면 시행자가 아니다. -/
theorem not_implementer (w : World) (h1 : w.selfExecuting = some false) (h2 : w.designated = some false) :
    ¬ Implementer w := by simp [Implementer, h1, h2]

/-- 지목이 대가 아니면 매수를 청구할 수 없다. -/
theorem not_purchase_of_not_dae (w : World) (h : w.isDae = some false) : ¬ MayRequestPurchase w := by
  simp [MayRequestPurchase, h]

/-- 모델을 적을 때 쓰는 기본값. -/
def World.base : World where
  law := none
  decidedOn := none
  asOf := none
  startedInTime := none
  tenYearsIdle := none
  isDae := none
  ownsLand := none
  requestedOn := none
  toMayor := none
  otherDutyFixed := none
  purchaseRefused := none
  notBoughtIn2y := none
  applicant := none
  selfExecuting := none
  designated := none
  ownShare := none
  consent := none
  approvalExempt := none
  planApproved := none
  planNoticed := none
  planOn := none
  planNoticedOn := none
  planDeemed := none
  thirdPartyBuild := none
  planAbolishedOn := none
  otherProject := none
  target := none
  periodEnd := none
  appliedOn := none
  appliedInPeriod := none
  reapprovedOn := none
  reapprovedEnd := none
  noApplication := none
  securedTwoThirds := none
  securedAll := none
  act := none
  inPlanArea := none
  zone := none
  actOn := none
  shapeChanged := none
  paved := none
  cutCm := none
  categoryChange := none
  onFinishedLot := none
  extraGrading := none
  outsideOldArea := none
  underwayIn2003 := none
  licensedBy2003 := none
  forFarming := none
  byPlanProject := none
  emergency := none
  lotWithBuilding := none
  otherPermit := none
  belowMinLot := none
  byJudgment := none
  stackedMonth := none
  insideFence := none
  permitted := none
  desigSpecial := False
  desigClear := False
  planFits := False
  planGrave := False
  planClear := False
  decisionVoid := False
  decisionUnlawful := False
  needed := False
  reapprovalMeets := False
  oldStackCovered := False
  hardToRestore := False
  farmingProper := False

/-! ## 날짜 경계와 반례 -/

section Boundary
/- 2000. 7. 1. 이전 고시: 2020. 6. 30.에는 살아 있고 2020. 7. 1.에 실효한다. -/
example : ¬ LapseDue 19710407 20200630 := by simp [LapseDue, YearsPassed, addYears]
example : LapseDue 19710407 20200701 := by simp [LapseDue]
example : LapseDue 20000701 20200701 := by simp [LapseDue]
/- 2000. 7. 2. 고시: 20년이 되는 날(2020. 7. 2.)의 다음 날 실효한다. -/
example : ¬ LapseDue 20000702 20200702 := by simp [LapseDue, YearsPassed, addYears]
example : LapseDue 20000702 20200703 := by simp [LapseDue, YearsPassed, addYears]
/- 해당일이 없는 2월 29일: 10년이 되는 날은 2014. 2. 28.이고 3. 1.부터 지난 것이다. -/
example : ¬ YearsPassed 20040229 10 20140228 := by simp [YearsPassed, addYears]
example : YearsPassed 20040229 10 20140301 := by simp [YearsPassed, addYears]
/- 비율의 경계: 꼭 3분의 2와 꼭 2분의 1은 요건을 갖춘다. -/
example : ShareOk { World.base with ownShare := some (2, 3) } := ⟨2, 3, rfl, by decide, by decide⟩
example : ShareShort { World.base with ownShare := some (6666, 10000) } := ⟨6666, 10000, rfl, by decide⟩
example : ConsentOk { World.base with consent := some (5, 10) } := ⟨5, 10, rfl, by decide, by decide⟩
example : ConsentShort { World.base with consent := some (5, 11) } := ⟨5, 11, rfl, by decide⟩
/- 반례: 사업이 시행됐는지 판결문에 없으면 실효도 불실효도 이 규칙에서 나오지 않는다. -/
example : ∃ w v : World, w.decidedOn = some 19710407 ∧ w.asOf = some 20200701 ∧ Lapsed w ∧
    v.decidedOn = some 19710407 ∧ v.asOf = some 20200701 ∧ ¬ Lapsed v :=
  ⟨{ World.base with decidedOn := some 19710407, asOf := some 20200701, startedInTime := some false },
   { World.base with decidedOn := some 19710407, asOf := some 20200701, startedInTime := some true },
   rfl, rfl, Or.inl ⟨_, _, rfl, rfl, by simp [LapseDue], rfl⟩, rfl, rfl,
   by simp [Lapsed, LapsedIdle, LapsedByPlan, PlanLapsedAt, World.base]⟩
/- 반례: 소유 비율만 알면 지정 요건 충족은 나오지 않는다. -/
example : ∃ w : World, w.law = some .land ∧ w.applicant = some .priv ∧ ShareOk w ∧ ¬ DesignationReqMet w :=
  ⟨{ World.base with law := some .land, applicant := some .priv, ownShare := some (3, 4) },
   rfl, rfl, ⟨3, 4, rfl, by decide, by decide⟩, by simp [DesignationReqMet, RatioExempt, ConsentOk, World.base]⟩
/- 재결신청 기한: 끝 날 당일 신청은 기간 안이고 다음 날은 늦다. -/
example : AppliedInTime { World.base with periodEnd := some 19871220, appliedOn := some 19871220 } :=
  Or.inl ⟨_, _, rfl, rfl, by decide⟩
example : ¬ PlanExpired { World.base with periodEnd := some 19871220, appliedOn := some 19871220 } := by
  simp [PlanExpired, World.base]
example : PlanExpired { World.base with periodEnd := some 19871220, appliedOn := some 19871221 } :=
  Or.inr ⟨_, _, rfl, rfl, by decide⟩
/- 실시계획 실효(제88조 제7항): 2020. 1. 1. 전에 고시된 것은 2025. 1. 1.까지 살아 있고 2025. 1. 2. 실효한다. -/
example : YearsPassed 20200101 5 20250102 ∧ ¬ YearsPassed 20200101 5 20250101 := by
  simp [YearsPassed, addYears]
/- 반례: 옛 법의 적치는 기준에 드는지 모르면 허가 대상인지도 정해지지 않는다. -/
example : ∃ w v : World, w.law = v.law ∧ w.act = v.act ∧ w.inPlanArea = v.inPlanArea ∧
    InPermitScope w ∧ ¬ InPermitScope v :=
  ⟨{ World.base with law := some .old, act := some .stack, inPlanArea := some true, oldStackCovered := True },
   { World.base with law := some .old, act := some .stack, inPlanArea := some true },
   rfl, rfl, rfl, by simp [InPermitScope], by simp [InPermitScope, World.base]⟩
end Boundary

end VJK.Admin.UrbanPlan

import VerifiedJudgeKr.Basic

/-!
# 사치성 재산 중과 (명제 규칙)

구 지방세법 제112조 제2항·제112조의2 제1항·제188조 제1항, 구 시행령 제84조의3·제142조, 구 시행규칙
제78조의4·제46조의2, 지방세법 제13조 제5항·제16조 제1항·제111조 제1항, 시행령 제28조.

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/지방세법/`의 `index.tsv`와
`docs/lux13/rules.json`에 있다. 각 정의 옆에 조문 위치와 공포번호·시행일을 적는다.
버전표의 사실 자료는 `docs/lux13/versions.md`에서 왔다. 확인하지 못한 점은 `docs/lux13/rules_notes.md`에 있다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 날짜, 면적, 가액, 영업의 종류, 객실 수, 등록 여부 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드, `docs/lux13/rules.json`의 `evaluative`): 원자 사실로 풀지 못한 판단.
   판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓴다.
3. **법령 규칙**(이 파일의 `def`·`inductive`): 조문을 옮긴 명제. 판례 법리는 `[법리]`와 출처 사건번호를 적는다.

결론 술어는 `Heavy w`(처분이 근거로 삼은 재산 종류의 본문 요건), `Recaptured w`(취득 후 중과 대상이 되어 추징),
`Excepted w`(단서·판례가 정한 제외 사유)다. 단서는 본문과 따로 둔다. 사람 검토 전이다.
-/

namespace VJK.LocalTax.Luxury

/-! ## 원자 사실의 어휘 -/

/-- 세목. -/
inductive Tax
  /-- 취득세(구 제112조 제2항, 제13조 제5항). -/
  | acquisition
  /-- 재산세(구 제188조 제1항, 제111조 제1항). -/
  | property
  deriving Repr, DecidableEq

/-- 과세관청이 중과의 근거로 삼은 재산의 종류(처분의 내용). -/
inductive Category
  | villa
  | golf
  | house
  | entertainment
  | ship
  deriving Repr, DecidableEq

/-- 과세 물건의 종류. -/
inductive Obj
  | land
  | building
  /-- 입목에 관한 법률에 따라 등기된 입목. -/
  | registeredTrees
  | ship
  deriving Repr, DecidableEq

/-- 면적. 판결문이 적은 단위 그대로 적는다. -/
inductive Area
  /-- 제곱미터의 1만분의 1 단위(㎡ × 10000). 예: 288.56㎡ = `.m2 2885600`, 42.5308㎡ = `.m2 425308`. -/
  | m2 (x10000 : Nat)
  /-- 평의 100분의 1 단위(평 × 100). 1홉 = 0.1평, 1작 = 0.01평. 예: 104.03평 = `.pyeong 10403`. -/
  | pyeong (x100 : Nat)
  deriving Repr, DecidableEq

/-- 두 단위를 함께 비교하는 공통 단위(㎡ × 10000 × 121). 1평 = 400/121㎡(계량 단위 환산). -/
def Area.units : Area → Nat
  | .m2 x => x * 121
  | .pyeong p => p * 40000

/-- `n`㎡를 공통 단위로. -/
def sqmT (n : Nat) : Nat := n * 1210000

/-- `n`평을 공통 단위로. -/
def pyeongT (n : Nat) : Nat := n * 4000000

/-- 면적 합(공통 단위). -/
def sumUnits (l : List Area) : Nat := l.foldr (fun a s => a.units + s) 0

/-- 영업장·시설의 종류. 판결문이 사실로 적은 허가·신고 업종이나 실제 영업의 종류만 옮긴다. "룸살롱에 해당한다",
"고급오락장이다" 같은 법원의 포섭 판단은 옮기지 않는다. 중과 대상에 드는지는 `VenueListed`가 정한다. -/
inductive Venue
  /-- 카지노장(외국인전용이 아닌 것). -/
  | casino
  /-- 관광진흥법에 따라 허가된 외국인전용 카지노장. -/
  | foreignCasino
  /-- 자동도박기(파친코·슬롯머신 등)를 설치한 장소. -/
  | gamblingMachines
  /-- 골프연습장. -/
  | golfRange
  /-- 공중위생법 시행령의 복합목욕탕. -/
  | bathComplex
  /-- 특수목욕장 중 증기탕. -/
  | steamBath
  /-- 욕실 등을 부설한 미용실. -/
  | beautyBath
  /-- 식품위생법의 유흥음식점 중 무도유흥음식점(무도유흥접객업) 영업장. -/
  | danceBar
  /-- 그 밖의 유흥주점(유흥음식점) 영업장. 무도장·객실 등은 따로 적는다. -/
  | bar
  /-- 그 밖(단란주점, 일반음식점, 영업장이 아님 등). -/
  | other
  deriving Repr, DecidableEq

/-- 연면적에 넣을지가 문제된 건물 부분이 무엇인지(판결문이 적은 말). 1구의 건물에 드는지는 `FloorCounts`가 정한다. -/
inductive FloorUse
  /-- 공동주택의 전유부분(전용면적). -/
  | exclusive
  /-- 공동주택의 공용부분 가운데 그 호실에 배분된 면적(공용면적·공유면적). -/
  | common
  /-- 같은 단지의 부속 주차장 면적 가운데 그 호실에 분양·배분된 면적. -/
  | complexParking
  /-- `complexParking`인데, 수분양자들이 `agreed`(달까지만 적혀 있으면 그 달 1일)에 그 면적을 줄이기로 약정했다.
  면적은 약정 전의 것이다. -/
  | parkingCut (agreed : Date)
  /-- 공동주택이 아닌 주택 건물 한 채의 한 층(지하실 포함). -/
  | storey
  /-- 위와 같은 건물의 지하실로서 그 안에 물탱크·기름탱크·배관핏트 등의 구조물이 설치된 것. -/
  | basementWithTanks
  deriving Repr, DecidableEq

/-- 대지면적에 넣을지가 문제된 토지 부분이 무엇인지. 부속 대지인지는 `LandCounts`가 정한다. -/
inductive LandUse
  /-- 주택이 서 있고 그 대지로 실제 쓰이는 땅. -/
  | homeSite
  /-- 그 주택의 정원 등으로 주택 대지와 한 필지(한 울타리)의 외관으로 쓰이는 땅. -/
  | garden
  /-- 주택의 공부상 대지 가운데, 법령상 제한이 아니라 소유자가 이웃의 침범이나 담장 잠식을 내버려 두어 쓰지 않는 부분. -/
  | neglected
  deriving Repr, DecidableEq

/-- 골프장 조성에 들인 비용의 종류. -/
inductive CourseCost
  /-- 골프장 조성비(토목공사 등). -/
  | construction
  /-- 잔디의 파종·식재비. -/
  | turf
  /-- 수목의 구입·이식·식재비, 조경비. -/
  | trees
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다. -/
structure World where
  -- 조문 버전을 정하는 사실
  /-- 판결문이 "구 지방세법(… 법률 제n호로 개정되기 전의 것)"이라고 적은 n. 표기가 없으면 `none`. -/
  lawBefore : Option Nat
  /-- 판결문이 "구 지방세법 시행령(… 대통령령 제n호로 개정되기 전의 것)"이라고 적은 n. -/
  decreeBefore : Option Nat
  /-- 판결문이 "구 지방세법 시행규칙(… 내무부령 제n호로 개정(폐지)되기 전의 것)"이라고 적은 n. -/
  ruleBefore : Option Nat
  /-- 납세의무 성립일. 취득세는 취득일(지목변경 간주취득이면 그 시기, 취득 후 중과 대상이 된 추징 사안이면
  중과 대상이 된 날), 재산세는 과세기준일(납기개시일). 판결문에 없으면 `none`. 선고일은 쓰지 않는다. -/
  date : Option Date
  /-- 추징 사안에서 당초 취득일(구 제112조의2 제1항, 제16조 제1항). -/
  priorAcq : Option Date
  -- 처분
  tax : Tax
  /-- 과세관청이 중과의 근거로 삼은 재산의 종류. -/
  ground : Category
  /-- 문제된 과세 물건의 종류. -/
  object : Obj
  -- 고급주택
  /-- 주거용 건물이다. -/
  dwelling : Bool
  /-- 공동주택(아파트, 1994년부터 다가구용 주택의 가구별 구획 부분 포함)이다. -/
  collective : Bool
  /-- 판결문이 그 주택(1구의 건물)의 연면적으로 적은 값. 1995년 이후는 주차장면적을 뺀 값. -/
  floorArea : Option Area
  /-- 연면적에 넣을지가 문제된 건물 부분들의 면적(본건물, 차고, 전용면적, 공유면적, 주차장 등). -/
  floorParts : List Area
  /-- 판결문이 그 주택의 대지면적으로 적은 값. -/
  landArea : Option Area
  /-- 대지면적에 넣을지가 문제된 토지 부분들의 면적(필지, 지분 환산면적 등). -/
  landParts : List Area
  /-- 공동주택의 전용면적(공용면적을 뺀 연면적). -/
  exclusiveArea : Option Area
  /-- 복층형 공동주택이다. -/
  duplex : Bool
  /-- 복층형 공동주택의 한 층 면적(판결문이 적은 값). -/
  duplexFloor : Option Area
  /-- 건물(건축물)의 가액: 1975년 "가액", 1976~1995년 과세시가표준액, 1996~2004년 시가표준액,
  2005. 1. 5.~2020년 건축물 시가표준액 산식을 준용한 가액. -/
  bldgValue : Option Int
  /-- 주택(건축물과 부속토지)의 취득 당시 시가표준액(2008년부터의 6억원·9억원 기준). -/
  houseValue : Option Int
  /-- 1구의 건물에 엘리베이터가 설치되어 있다. -/
  elevator : Bool
  /-- 그 엘리베이터가 적재하중 200kg 이하의 소형이다. -/
  elevatorSmall : Bool
  /-- 에스컬레이터가 설치되어 있다. -/
  escalator : Bool
  /-- 설치된 풀장(수영장)의 면적. -/
  pool : Option Area
  /-- 승계취득이다. -/
  successive : Bool
  /-- 취득일부터, 주거용(고급오락장)이 아닌 용도로 쓰기 시작한 날 또는 그런 용도변경공사 착공일까지의 일수. -/
  daysToConversion : Option Nat
  -- 별장
  /-- 주거용에 쓸 수 있도록 건축된 건축물이다(숙식 시설을 갖춘 오피스텔 등 포함). -/
  habitable : Bool
  /-- 소유자·임차인 등 사용주체나 그 가족이 그 건물에 상시 거주한다. -/
  residedIn : Bool
  -- 골프장
  /-- 골프연습장(베이비골프장)이 아닌 골프장 안의 토지·건축물(지목변경 조성 토지 포함)이다. -/
  inGolfCourse : Bool
  /-- 체육시설의 설치·이용에 관한 법률의 회원제 골프장(회원제 골프장업)의 부동산이다. -/
  memberCourse : Bool
  /-- 시설을 갖추어 체육시설업 등록(증설에 따른 변경등록 포함)을 했다(하는 때의 취득이다). -/
  golfRegistered : Bool
  /-- 등록하지 않았어도 사실상 골프장으로 사용한다. -/
  golfInUse : Bool
  /-- 수도권정비계획법의 수도권 안에 있다. -/
  inCapitalArea : Bool
  /-- 과세기준일 현재 실제로 회원제 골프장으로 사용된다. -/
  usedAsMember : Bool
  /-- 급·배수시설 등 지방세법이 건축물로 보는 시설물이다(구 제104조 제4호·제180조 제2호). -/
  facility : Bool
  -- 고급오락장
  venue : Venue
  /-- 납세의무 성립일에 그 영업장으로 실제 영업(사용)하고 있다. -/
  operating : Bool
  /-- 영업장 안의 일정한 공간을 무도장으로 마련해 손님이 춤출 수 있게 한다. -/
  danceSpace : Bool
  /-- 객석과 구분된 무도장을 설치했다. -/
  danceFloorSeparated : Bool
  /-- 입장료를 받는다. -/
  entryFee : Bool
  /-- 별도로 (반영구적으로) 구획된 객실의 수. -/
  roomCount : Option Nat
  /-- 내무부령 제436호 시행(1985. 9. 2.) 전에 룸살롱 용도로 건축허가를 받았거나 영업허가를 신청한 토지·건축물이다
  (제436호 부칙 제2조). -/
  appliedBefore436 : Bool
  /-- 객실 면적의 합. -/
  roomArea : Option Area
  /-- 영업장 면적(2005. 1. 5.부터 공용면적 포함). -/
  venueArea : Option Area
  /-- 영업장 전용면적. -/
  venueExclusiveArea : Option Area
  /-- 유흥접객원(유흥종사자)을 둔다. -/
  hostesses : Bool
  -- 고급선박
  /-- 선박의 (과세)시가표준액. -/
  shipValue : Option Int
  -- 2027-01 강도 점검에서 더한 사실
  /-- `floorParts`의 각 부분이 무엇인지. -/
  floorUses : List (Area × FloorUse) := []
  /-- `landParts`의 각 부분이 무엇인지. -/
  landUses : List (Area × LandUse) := []
  /-- 골프코스의 잔디를 관리하려고 골프코스(지하 등)에 설치한 살수시설이다. -/
  courseSprinkler : Bool := false
  /-- 골프장 조성공사 준공 전에 들인 비용의 종류. -/
  costsBeforeCompletion : List CourseCost := []
  /-- 골프장 안의 자연상태 그대로인 조경지다. -/
  naturalLandscape : Bool := false
  /-- 그 토지가 문제된 건축물이 서 있는 대지다. -/
  siteOfBuilding : Bool := false
  /-- 휴업 중이지만 영업허가를 유지하려고 무도장 등 기본시설을 그대로 두었다. -/
  facilitiesKept : Bool := false
  /-- 휴업신고를 계속해 왔다(폐업하거나 허가가 취소되지 않았다). -/
  closureReported : Bool := false
  /-- 건축물이 서 있는 대지의 면적(안분 전). -/
  siteArea : Option Area := none
  /-- 그 건축물의 연면적. -/
  buildingTotal : Option Area := none
  /-- 그 가운데 고급오락장으로 쓰는 부분의 면적. -/
  venueBuilding : Option Area := none
  /-- 중과한 부속토지의 면적. -/
  taxedSite : Option Area := none
  /-- 취득 때부터 이 날까지 제3자가 점유하며 인도를 거부해 취득자가 부동산을 넘겨받지 못했다. -/
  occupiedUntil : Option Date := none
  /-- 토지만 사고 그 위의 시설(건축물)은 매매 목적물에서 뺐다. -/
  buildingExcluded : Bool := false
  /-- 매도인이 그 시설을 철거해 주기로 약정했다. -/
  demolitionAgreed : Bool := false
  /-- 시설을 설치한 제3자가 철거를 거부하고 토지를 점유해 영업을 계속한다. -/
  occupantRefuses : Bool := false
  /-- [평가] 자연상태의 조경지가 골프장의 운영 및 유지·관리에 활용되고 있다. -/
  landscapeInUse : Prop := False
  /-- [평가] 줄이기로 한 공용부분이 구조상·이용상 다른 부분과 독립되어 있지 않다(전유부분으로 바꿀 수 없다). -/
  notSeparable : Prop := False
  -- 평가적 원시 술어
  /-- [평가][법리] 그 건물 부분이 본건물과 전체로서 경제적 용법에 따라 하나의 주거(생활)용으로 제공되어
  1구의 건물을 이룬다(83누32, 96누3258, 96누8789). -/
  floorCounts : Area → Prop
  /-- [평가][법리] 그 토지 부분이 건물 사용을 위해 사실상 공여된 부속토지(1구의 건물의 대지)다
  (87누678, 92누12667, 93누7013, 84누263). -/
  landCounts : Area → Prop
  /-- [평가] 개인·가족(법인은 임직원) 등이 휴양·피서·위락 등의 용도로 사용한다. -/
  leisureUse : Prop
  /-- [평가] 산간·해변·강변 그 밖의 휴양지에 따로 소유한다(1989년까지의 구 시행령 제142조). -/
  resortArea : Prop
  /-- [평가] 체육시설법 시행령에 따른 (구분)등록의 대상이 되는 토지·건축물이다. -/
  registerTarget : Prop
  /-- [평가] 골프장의 용도에 직접 사용된다. -/
  golfDirectUse : Prop
  /-- [평가][법리] 현황이 객관적으로 그 영업장으로서의 실체를 갖추고 있다(85누263, 89누3922, 91누11889,
  92누15154, 2007두10303). -/
  inSubstance : Prop
  /-- [평가] 그 토지가 문제된 건축물의 부속토지다. -/
  attachedLand : Prop
  /-- [평가][법리] 손님이 춤출 수 있게 하는 것이 주된 영업형태이고 무도장이 그에 상응하는 규모다(2005두197). -/
  danceMain : Prop
  /-- [평가] 전체적인 영업형태가 객실을 위주로 한다. -/
  roomCentered : Prop
  /-- [평가][법리] 주거 이외의 용도에 공할 목적으로 취득했다(취득 당시 취득자의 의사를 객관적·합리적으로 판단, 89누138). -/
  nonResidentialPurpose : Prop
  /-- [평가][법리] 취득 전후의 객관적 사정에 비추어 취득 후 바로 고급오락장이 아닌 용도로 이용하려 했음이
  명확하다(2009두23938, 2017두56681). -/
  promptOtherUse : Prop
  /-- [평가][법리] 취득 후 짧은 기간 안에 실제로 고급오락장이 아닌 용도로 쓰기 위해 현황을 바꾸었다(2009두23938). -/
  changedShortly : Prop
  /-- [평가][법리] 책임질 수 없는 장애로 기한 안에 용도변경공사를 착공하지 못했다(2017두56681). -/
  blockedByObstacle : Prop
  /-- [평가][법리] 장애가 해소되는 즉시 용도변경공사를 착공하려는 의사가 명백하다(2017두56681). -/
  startOnRemoval : Prop
  /-- [평가][법리] 그 장애가 취득에 연이은 재산세 과세기준일까지 계속되었다(2017두56681). -/
  obstacleAtBaseDate : Prop
  /-- [평가][법리] 장애가 없었다면 과세기준일에 용도변경공사가 이루어졌을 것이다(2017두56681). -/
  wouldHaveConverted : Prop
  /-- [평가] 1998년까지 내무부령(구 시행규칙 제78조의4·제46조의2)이 정한 고급오락장의 호 가운데 이 파일이 문언을
  옮기지 못한 호(시기)에 해당한다. 그 문언을 확인하지 못했으므로 법원의 판단으로만 받는다. -/
  otherRuleItem : Prop
  /-- [평가] 비업무용 자가용 선박이다. -/
  nonBusinessShip : Prop
  /-- [평가] 실험·실습 등의 용도에 쓸 목적으로 취득한 선박이다. -/
  trainingShip : Prop

/-! ## 조문 버전

판결문에 "제n호로 개정되기 전의 것" 표기가 있으면 그 공포번호로(그 개정 직전의 문언), 없으면 납세의무 성립일로
버전을 고른다(`docs/lux13/versions.md` §6). 둘 다 없으면 어느 버전도 고를 수 없다. 선고일은 쓰지 않는다. -/

/-- 공포번호 `lo`의 개정으로 시작해 공포번호 `hi`의 개정 전까지인 문언(시행 `since` 이상 `till` 미만)이 적용된다. -/
def inForce (before : Option Nat) (date : Option Date) (lo hi : Nat) (since till : Date) : Prop :=
  match before with
  | some n => lo < n ∧ n ≤ hi
  | none =>
    match date with
    | some d => since ≤ d ∧ d < till
    | none => False

/-- 법률 버전. -/
def LawV (w : World) (lo hi : Nat) (since till : Date) : Prop :=
  inForce w.lawBefore w.date lo hi since till

/-- 시행령 버전. -/
def DecreeV (w : World) (lo hi : Nat) (since till : Date) : Prop :=
  inForce w.decreeBefore w.date lo hi since till

/-- 시행규칙 버전. -/
def RuleV (w : World) (lo hi : Nat) (since till : Date) : Prop :=
  inForce w.ruleBefore w.date lo hi since till

/-! ## 면적·가액 비교 -/

/-- 면적이 문턱 `t`(공통 단위)를 넘는다. 판결문이 적은 합계가 넘거나, 서로 다른 부분들로서 각각 포함되는
(`counts`) 것들의 합이 넘는다. -/
def Over (single : Option Area) (parts : List Area) (counts : Area → Prop) (t : Nat) : Prop :=
  (∃ a, single = some a ∧ t < a.units) ∨
  (∃ ps : List Area, ps.Nodup ∧ (∀ a, a ∈ ps → a ∈ parts ∧ counts a) ∧ t < sumUnits ps)

/-- 줄이기로 한 주차장 면적도 그대로 센다.
* [법리 at_acquisition] 고급주택인지는 취득한 때의 현황으로 정하므로 취득 뒤의 약정은 영향이 없다(구 시행령 제77조, 96누8789 s16).
  건축물을 새로 지은 경우 취득일은 준공검사일이나 그 전의 가사용 승인일이다(구 시행령 제73조 제4항).
* [법리 common_inseparable] 공용부분은 전유부분과 나누어 처분할 수 없고, 전유부분으로 바꾸려면 구조상·이용상 독립되어 있어야
  한다. 그렇지 않은 공용부분을 떼어 내기로 한 약정은 효력이 없다(94다4691, 96누8789 s17). -/
def CutIgnored (w : World) (agreed : Date) : Prop :=
  (∃ d, w.date = some d ∧ d ≤ agreed) ∨ w.notSeparable

/-- 그 건물 부분이 1구의 건물의 연면적에 든다.
* [법리 one_unit] 공동주택의 1구에는 전유부분뿐 아니라 그 호실에 배분된 공용부분도 들고, 같은 단지의 부속 주차장 면적도
  독점적·배타적으로 쓸 부분이 특정되어 있는지와 관계없이 공유면적으로 든다(89누2363, 96누3258, 96누8789). 조문이
  "공유면적을 포함한다"고 하던 시기(구 시행령 제84조의3 제1항 제2호 (4)목, 대통령령 제9702호~제14481호 전)에만 쓴다.
* [법리 basement_tanks] 주택 건물 한 채의 연면적은 각 층 면적의 합이고, 지하실 안에 설치된 물탱크·기름탱크·배관핏트는 거기서
  빼지 않는다(85누732).
* 그 밖의 부분은 법원의 판단(`floorCounts`)으로 받는다. -/
def FloorCounts (w : World) (a : Area) : Prop :=
  w.floorCounts a ∨
  (w.collective = true ∧ DecreeV w 9702 14481 19800101 19950101 ∧
    ((a, .exclusive) ∈ w.floorUses ∨ (a, .common) ∈ w.floorUses ∨ (a, .complexParking) ∈ w.floorUses ∨
     ∃ g, (a, .parkingCut g) ∈ w.floorUses ∧ CutIgnored w g)) ∨
  (a, .storey) ∈ w.floorUses ∨ (a, .basementWithTanks) ∈ w.floorUses

/-- 그 토지 부분이 1구의 건물의 대지면적에 든다.
* [법리 site_area] 건물 사용을 위해 사실상 공여된 부속토지면 필지 수나 소유관계를 묻지 않는다. 주택의 정원으로 쓰이는 이웃
  필지도 든다(87누678, 92누12667, 93누7013). 취득하지 못한 부분을 빼야 하는 특별한 사정(87누678의 경락 지분)은 여기서
  정하지 않는다.
* [법리 site_neglected] 공부상 대지 가운데 쓰지 않는 부분이 있어도, 법령상 제한이 아니라 소유자가 침범·잠식을 내버려 둔 것이면
  전체가 부속 대지다(84누263).
  뒤의 판결들은 공부상 면적이 아니라 현황과 이용실태(93누7013), 실제 담장의 경계(91누10985, 다른 조항의 같은 말)로 정한다고
  하므로 이 규칙과 어긋날 수 있다.
* 그 밖의 부분은 법원의 판단(`landCounts`)으로 받는다. -/
def LandCounts (w : World) (a : Area) : Prop :=
  w.landCounts a ∨ (a, .homeSite) ∈ w.landUses ∨ (a, .garden) ∈ w.landUses ∨ (a, .neglected) ∈ w.landUses

/-- 1구의 건물의 연면적이 `t`를 넘는다. -/
def FloorOver (w : World) (t : Nat) : Prop := Over w.floorArea w.floorParts (FloorCounts w) t

/-- 1구의 건물의 대지면적이 `t`를 넘는다. -/
def LandOver (w : World) (t : Nat) : Prop := Over w.landArea w.landParts (LandCounts w) t

/-- 가액이 문턱을 넘는다(문턱이 없는 버전이면 요구하지 않는다). -/
def ValueOver (v : Option Int) (t : Option Int) : Prop :=
  match t with
  | none => True
  | some t => ∃ x, v = some x ∧ t < x

/-! ## 고급주택: 구 시행령 제84조의3 제1항 제2호(1999년부터 제2항·제3항), 시행령 제28조 제4항

취득세만 중과한다(재산세 중과 대상이 아니다). -/

/-- 공동주택의 면적 기준. -/
inductive AptStd
  /-- 공유면적을 포함한(1975~1976년은 그런 한정이 없는) 1구의 연면적이 `t`를 넘는다. -/
  | total (t : Nat)
  /-- 전용면적이 `t`를 넘는다. 복층형은 `duplexT`, `cap`이면 한 층이 245㎡를 넘는 복층형은 `t`를 그대로 쓴다. -/
  | exclusive (t : Nat) (duplexT : Option Nat) (cap : Bool)
  deriving Repr, DecidableEq

/-- 한 시기의 고급주택 기준(모두 "초과", 풀장만 "이상"). -/
structure HouseStd where
  /-- 연면적 문턱. -/
  floorT : Nat
  /-- 대지면적 문턱. -/
  landT : Nat
  /-- 연면적형의 건물 가액 문턱. -/
  floorValue : Option Int
  /-- 대지면적형의 건물 가액 문턱. -/
  landValue : Option Int
  /-- 주택 시가표준액 문턱(2008년부터). -/
  houseValue : Option Int
  /-- 풀장 면적 문턱(이상). -/
  poolT : Nat
  /-- 부대시설형이 공동주택에도 적용된다(1994년까지). -/
  amenityCollective : Bool
  /-- 200kg 이하 소형엘리베이터를 뺀다(2000년부터). -/
  smallElevatorOut : Bool
  /-- 엘리베이터형에 주택 시가표준액 기준을 적용한다(2012년부터). -/
  elevatorNeedsValue : Bool
  apt : AptStd
  deriving Repr, DecidableEq

/-- 대통령령 제7532호·제7903호(1975. 1. 1.~1976. 12. 31.): 100평·1,000만원, 300평·500만원, 풀장 20평, 아파트 70평. -/
def std75 : HouseStd :=
  { floorT := pyeongT 100, landT := pyeongT 300, floorValue := some 10000000, landValue := some 5000000,
    houseValue := none, poolT := pyeongT 20, amenityCollective := true, smallElevatorOut := false,
    elevatorNeedsValue := false, apt := .total (pyeongT 70) }

/-- 제8339호·제9274호(1977. 1. 1.~1979. 12. 31.): 아파트(1979년부터 공동주택)는 전용면적 70평. -/
def std77 : HouseStd := { std75 with apt := .exclusive (pyeongT 70) none false }

/-- 제9702호(1980. 1. 1.~1984. 12. 31.): 가액 1,500만원, 공동주택은 공유면적 포함 90평. -/
def std80 : HouseStd :=
  { std75 with floorValue := some 15000000, landValue := some 15000000, apt := .total (pyeongT 90) }

/-- 제11571호(1985. 1. 1.~1994. 12. 31.): 331㎡, 662㎡, 풀장 67㎡, 공동주택 공유면적 포함 298㎡. -/
def std85 : HouseStd :=
  { std80 with floorT := sqmT 331, landT := sqmT 662, poolT := sqmT 67, apt := .total (sqmT 298) }

/-- 제14481호(1995. 1. 1.~1999. 12. 31.): 가액 2,500만원, 부대시설형에서 공동주택 제외, 공동주택 전용 245㎡. -/
def std95 : HouseStd :=
  { std85 with floorValue := some 25000000, landValue := some 25000000, amenityCollective := false,
               apt := .exclusive (sqmT 245) none false }

/-- 제16673호(2000. 1. 1.~2003. 12. 31.): 소형엘리베이터 제외, 복층형 274㎡. -/
def std00 : HouseStd :=
  { std95 with smallElevatorOut := true, apt := .exclusive (sqmT 245) (some (sqmT 274)) false }

/-- 제18194호(2004. 1. 1.~2005. 1. 4.): 가액 3,500만원, 한 층이 245㎡를 넘는 복층형은 특례 제외. -/
def std04 : HouseStd :=
  { std00 with floorValue := some 35000000, landValue := some 35000000,
               apt := .exclusive (sqmT 245) (some (sqmT 274)) true }

/-- 제18669호(2005. 1. 5.~2007. 12. 31.): 건물 가액 9,000만원. -/
def std05 : HouseStd := { std04 with floorValue := some 90000000, landValue := some 90000000 }

/-- 제20517호(2008. 1. 1.~2011. 12. 31.): 연면적형·대지면적형·공동주택은 시가표준액 6억원 초과에 한정. -/
def std08 : HouseStd := { std05 with houseValue := some 600000000 }

/-- 제23482호(2012. 1. 1.~2020. 12. 31.): 엘리베이터형에도 6억원 기준. -/
def std12 : HouseStd := { std08 with elevatorNeedsValue := true }

/-- 제31343호(2021. 1. 1.~): 건축물 가액 9,000만원 요건 삭제, 시가표준액 9억원. -/
def std21 : HouseStd :=
  { std12 with floorValue := none, landValue := none, houseValue := some 900000000 }

/-- 적용되는 고급주택 기준. -/
inductive HouseVer (w : World) : HouseStd → Prop
  | v75 : DecreeV w 7532 8339 19750101 19770101 → HouseVer w std75
  | v77 : DecreeV w 8339 9702 19770101 19800101 → HouseVer w std77
  | v80 : DecreeV w 9702 11571 19800101 19850101 → HouseVer w std80
  | v85 : DecreeV w 11571 14481 19850101 19950101 → HouseVer w std85
  | v95 : DecreeV w 14481 16673 19950101 20000101 → HouseVer w std95
  | v00 : DecreeV w 16673 18194 20000101 20040101 → HouseVer w std00
  | v04 : DecreeV w 18194 18669 20040101 20050105 → HouseVer w std04
  | v05 : DecreeV w 18669 20517 20050105 20080101 → HouseVer w std05
  | v08 : DecreeV w 20517 23482 20080101 20120101 → HouseVer w std08
  | v12 : DecreeV w 23482 31343 20120101 20210101 → HouseVer w std12
  | v21 : DecreeV w 31343 99999 20210101 99991231 → HouseVer w std21

/-- 공동주택 면적 기준을 넘는다. -/
def AptOver (w : World) : AptStd → Prop
  | .total t => FloorOver w t
  | .exclusive t duplexT cap =>
    ∃ a, w.exclusiveArea = some a ∧
      ((t < a.units ∧ (w.duplex = false ∨ duplexT = none ∨ (cap = true ∧ ∃ f, w.duplexFloor = some f ∧ sqmT 245 < f.units))) ∨
       (∃ dt, duplexT = some dt ∧ w.duplex = true ∧ dt < a.units))

/-- 연면적형((1)목, 제1호). -/
def HouseByFloor (w : World) (s : HouseStd) : Prop :=
  FloorOver w s.floorT ∧ ValueOver w.bldgValue s.floorValue ∧ ValueOver w.houseValue s.houseValue

/-- 대지면적형((2)목, 제2호). -/
def HouseByLand (w : World) (s : HouseStd) : Prop :=
  LandOver w s.landT ∧ ValueOver w.bldgValue s.landValue ∧ ValueOver w.houseValue s.houseValue

/-- 부대시설형((3)목, 제2호의2·제3호): 엘리베이터, 에스컬레이터, 일정 면적 이상의 풀장. -/
def HouseByAmenity (w : World) (s : HouseStd) : Prop :=
  (s.amenityCollective = true ∨ w.collective = false) ∧
  ((w.elevator = true ∧ (s.smallElevatorOut = false ∨ w.elevatorSmall = false) ∧
      (s.elevatorNeedsValue = false ∨ ValueOver w.houseValue s.houseValue)) ∨
   w.escalator = true ∨
   (∃ a, w.pool = some a ∧ s.poolT ≤ a.units))

/-- 공동주택형((4)목, 제4호). -/
def HouseByApt (w : World) (s : HouseStd) : Prop :=
  w.collective = true ∧ AptOver w s.apt ∧ ValueOver w.houseValue s.houseValue

/-- 고급주택에 해당한다(구 시행령 제84조의3 제1항 제2호, 시행령 제28조 제4항. 세목은 따지지 않는다).
* [법리] 1구의 건물인지는 등기·외형이 아니라 전체로서 하나의 주거용으로 제공되는지로 가린다(83누32).
  공동주택의 1구에는 공용부분도 들고, 독점적·배타적 사용 여부를 묻지 않는다(96누3258, 96누8789).
* [법리] 1구의 건물의 대지면적은 건물 사용을 위해 사실상 공여한 부속토지의 면적이고, 필지 수·소유관계를 묻지
  않는다(87누678, 92누12667, 93누7013). 취득하지 못한 지분면적은 특별한 사정이 없으면 넣지 않는다(87누678).
* [법리] 실제 주거용으로 쓰이지 않는 부분은 빼고 판단한다(90누9513).
* [법리 split_acquisition] 건물과 대지를 구분해 하나만 취득하거나 대지 일부만 취득해도 구분취득으로 중과한다(92누12667, 93누7013).
  그래서 취득한 물건이 주택 전부일 것을 요구하지 않는다(법 제112조 제2항 후단, 제13조 제5항 괄호). -/
abbrev HouseListed (w : World) : Prop :=
  w.dwelling = true ∧
  ∃ s, HouseVer w s ∧ (HouseByFloor w s ∨ HouseByLand w s ∨ HouseByAmenity w s ∨ HouseByApt w s)

/-- 고급주택으로 취득세를 중과한다. 재산세는 고급주택을 중과하지 않는다. -/
def LuxuryHouse (w : World) : Prop := w.tax = .acquisition ∧ HouseListed w

/-- 고급주택의 면적 요건만 갖췄다(법원이 면적만 판단한 쟁점에 쓴다). -/
def HouseAreaMet (w : World) : Prop :=
  w.dwelling = true ∧
  ∃ s, HouseVer w s ∧ (FloorOver w s.floorT ∨ LandOver w s.landT ∨ (w.collective = true ∧ AptOver w s.apt))

/-! ## 공통: 부속토지, 재산세의 토지 -/

/-- 토지라면 문제된 건축물의 부속토지여야 한다.
[법리] 건축물을 함께 취득하지 않았거나 건축물과 토지의 소유자가 달라도 부속토지는 중과 대상이다
(86누271, 2003두2847). 그래서 소유자가 같을 것을 요구하지 않는다. 그 건축물이 서 있는 대지면 부속토지다. -/
def Attached (w : World) : Prop := w.object ≠ .land ∨ w.siteOfBuilding = true ∨ w.attachedLand

/-- 고급오락장이 건축물의 일부에 있으면 그 부속토지는, 건축물에 부속된 토지 가운데 건축물 연면적에 대한 고급오락장 면적의
비율에 해당하는 토지다(구 시행규칙 제78조의4 제2항·제46조의2 제2항, 86누271). 0.01㎡ 아래는 버린다. -/
def SiteShare (w : World) : Prop :=
  ∃ s t v x, w.siteArea = some s ∧ w.buildingTotal = some t ∧ w.venueBuilding = some v ∧ w.taxedSite = some x ∧
    x.units * t.units ≤ s.units * v.units ∧ s.units * v.units < (x.units + 12100) * t.units

/-- 재산세에서 토지가 구 제188조·제111조의 대상인 시기다. 법률 제2743호(1975. 1. 1.)~제4128호 전(1989년까지)과
제7332호(2005. 1. 5.) 이후. 1990~2004년의 토지는 종합토지세 대상이라 이 영역 밖이다. -/
def PropLandOk (w : World) : Prop :=
  w.tax = .acquisition ∨ w.object ≠ .land ∨
  LawV w 2743 4128 19750101 19900101 ∨ LawV w 7332 99999 20050105 99991231

/-! ## 별장: 구 시행령 제142조(1973~1989), 제84조의3 제1항 제1호(1990~1998), 구법 제112조 제2항 제1호(1999~2010),
제13조 제5항 제1호(2011~2023. 3. 13.) -/

/-- 별장 중과 규정이 있는 시기다(법률 제19230호, 2023. 3. 14. 삭제). 법률 표기가 없고 시행령 표기만 있으면
제31343호(2020. 12. 31.) 이전 문언일 때 인정한다. -/
def VillaInForce (w : World) : Prop :=
  match w.lawBefore with
  | some n => n ≤ 19230
  | none =>
    match w.decreeBefore with
    | some n => n ≤ 31343
    | none =>
      match w.date with
      | some d => d < 20230314
      | none => False

/-- 별장이다.
[법리] 공부상 용도와 관계없이 주거용으로 쓸 수 있는 건축물을 사용주체가 상시 주거용으로 쓰지 않고 휴양·피서·위락
등에 쓰는 것이고, 취득 목적·위치·주거지와의 거리·시설·규모·가액·이용 형태 등을 종합해 판단한다
(93누21224, 2014두12529). 종합 판단이라 `leisureUse`를 원자 사실로 풀지 않는다. -/
def Villa (w : World) : Prop :=
  VillaInForce w ∧ Attached w ∧ PropLandOk w ∧
  ((DecreeV w 6667 12783 19730401 19900101 ∧ w.residedIn = false ∧ w.leisureUse ∧ w.resortArea) ∨
   (DecreeV w 12783 99999 19900101 99991231 ∧ w.habitable = true ∧ w.residedIn = false ∧ w.leisureUse))

/-! ## 골프장: 구 시행령 제142조(1973~1990. 5. 31.), 제84조의3 제1항 제1호의2(1990. 6. 1.~1998),
구법 제112조 제2항 제2호와 각 호 외의 부분 후단(1999~2010), 제13조 제5항 제2호(2011~) -/

/-- 등록 대상 범위.
[법리] 급·배수시설 등 건축물로 과세되는 시설물은 골프장의 용도에 직접 사용되면 실제 구분등록 여부와 관계없이
재산세 중과세율이 적용되는 골프장용 건축물이다(2011두25142, 2012두9192). 두 판결 모두 재산세(구 제188조 제1항
제2호 (가)목)에 관한 것이라 재산세에만 쓴다.
[법리 golf_facility] 골프코스의 잔디를 관리하려고 골프코스에 설치한 살수시설은 그런 급·배수시설로서 골프장의 용도에 직접
사용되는 것이다(2011두25142, 2012두9192).
[법리] 조경지는 자연상태의 것을 포함해 골프장의 운영 및 유지·관리에 활용되고 있어야 등록 대상이다(구 체육시설의
설치·이용에 관한 법률 시행령 제20조 제4항 제4호, 99두9919). -/
def GolfScope (w : World) : Prop :=
  (w.registerTarget ∧ (w.naturalLandscape = true → w.landscapeInUse)) ∨
  (w.tax = .property ∧ ((w.facility = true ∧ w.golfDirectUse) ∨ w.courseSprinkler = true))

/-- 재산세의 건축물이다. 급·배수시설은 건축물에 든다(구 지방세법 제180조 제2호, 제104조 제4호). -/
def TaxedAsBuilding (w : World) : Prop :=
  w.object = .building ∨ w.facility = true ∨ w.courseSprinkler = true

/-- 1990. 5. 31.까지의 정의: 골프연습장(베이비골프장)을 뺀 모든 골프장 안의 토지와 건축물.
[법리] 등기된 입목은 토지와 별개의 물건이라 골프장용 토지가 아니다(97누2245). -/
def GolfOpenDef (w : World) : Prop :=
  DecreeV w 6667 13033 19730401 19900601 ∧ w.inGolfCourse = true ∧ w.object ≠ .registeredTrees

/-- 1990. 6. 1.부터의 정의(대통령령 제13033호 부칙 제1조): 회원제 골프장용 부동산 중 등록 대상 토지·건축물.
입목은 법률 제7843호(2006. 1. 1.)부터 든다. -/
def GolfMemberDef (w : World) : Prop :=
  (DecreeV w 13033 15982 19900601 19990101 ∨ LawV w 5615 99999 19990101 99991231) ∧
  w.memberCourse = true ∧ GolfScope w ∧
  (w.object ≠ .registeredTrees ∨ LawV w 7843 99999 20060101 99991231)

/-- 골프장이다.
[법리] 골프장 조성에 따른 지목변경 간주취득은 조성공사가 준공된 때 이루어지고, 조성에 들인 비용(미등기 수목의
식재비 포함)은 골프장용 토지의 취득을 위한 것으로서 중과세율을 적용한다(89누5638, 96누12634, 97누2245, 99두9919).
그런 사안의 `date`는 준공일이다. -/
inductive Golf (w : World) : Prop
  /-- 취득세, 1990. 5. 31.까지. -/
  | acqOpen : w.tax = .acquisition → GolfOpenDef w → Golf w
  /-- 취득세, 1990. 6. 1.~1998. 12. 31. -/
  | acq90 : w.tax = .acquisition → DecreeV w 13033 15982 19900601 19990101 → GolfMemberDef w → Golf w
  /-- 취득세, 법률 제5615호(1999. 1. 1.~2004. 6. 30.): 체육시설업 등록(변경등록)을 하는 때에 한한다. -/
  | acq99 : w.tax = .acquisition → LawV w 5615 7013 19990101 20040701 → GolfMemberDef w →
      w.golfRegistered = true → Golf w
  /-- 취득세, 법률 제7013호 부칙 제1조 단서(2004. 7. 1.~2008. 9. 30.): 사실상 사용도 든다. -/
  | acq04 : w.tax = .acquisition → LawV w 7013 9133 20040701 20081001 → GolfMemberDef w →
      (w.golfRegistered = true ∨ w.golfInUse = true) → Golf w
  /-- 취득세, 법률 제9133호(2008. 10. 1.~2010. 12. 31.): 수도권 안의 골프장에 한한다. -/
  | acq08 : w.tax = .acquisition → LawV w 9133 10416 20081001 20110101 → GolfMemberDef w →
      (w.golfRegistered = true ∨ w.golfInUse = true) → w.inCapitalArea = true → Golf w
  /-- 취득세, 법률 제10416호(2011. 1. 1.~). -/
  | acq11 : w.tax = .acquisition → LawV w 10416 99999 20110101 99991231 → GolfMemberDef w →
      (w.golfRegistered = true ∨ w.golfInUse = true) → Golf w
  /-- 재산세, 법률 제2743호(1975. 1. 1.)~1989년: 골프장용 토지·가옥. -/
  | propOpen : w.tax = .property → LawV w 2743 4128 19750101 19900101 → GolfOpenDef w → Golf w
  /-- 재산세, 법률 제4128호(1990. 1. 1.~): 골프장용 건축물. 1999년부터 등록 여부를 묻지 않는다(구 제188조
  제1항 제2호가 제112조 제2항 후단을 적용하지 않는다). -/
  | propBuilding : w.tax = .property → TaxedAsBuilding w → LawV w 4128 99999 19900101 99991231 →
      (GolfOpenDef w ∨ GolfMemberDef w) → Golf w
  /-- 재산세, 법률 제7332호(2005. 1. 5.~): 골프장용 토지(분리과세).
  [법리] 회원제로 등록했어도 실제 회원제 골프장으로 사용되어야 한다(2012두11904). -/
  | propLand : w.tax = .property → w.object = .land → LawV w 7332 99999 20050105 99991231 →
      GolfMemberDef w → w.usedAsMember = true → Golf w

/-- [법리 golf_deemed] 골프장 조성공사가 준공될 때까지 들인 비용은 잔디 파종·식재비와 수목 식재비까지 모두 지목변경
간주취득의 과세표준에 들고 골프장용 토지의 취득을 위한 것으로서 중과세율이 적용된다(89누5638, 96누12634, 99두9919). -/
def CostHeavy (w : World) (c : CourseCost) : Prop :=
  Golf w ∧ w.tax = .acquisition ∧ w.object = .land ∧ c ∈ w.costsBeforeCompletion

/-! ## 고급오락장: 구 시행령 제142조 제1항 제2호 (4)목·제84조의3 제1항 제1호의3과 구 시행규칙 제78조의4·제46조의2
(1975~1998), 구법 제112조 제2항 제4호와 구 시행령 제84조의3 제3항(뒤에 제4항, 1999~2010), 제13조 제5항 제4호와
시행령 제28조 제5항(2011~)

1998년까지의 종류는 내무부령이 정했다. 시행규칙 이력은 확인하지 못해, 이 영역 판결문의 법령 문장이 적은 호만 옮겼다.
옮기지 못한 호와 시기는 `otherRuleItem`(법원의 판단)으로만 받는다. 그래서 1998년까지는 "어느 호에도 들지 않는다"
(`¬ VenueListed w`)를 사실만으로 증명할 수 없고, 법원이 판단한 호(`RoomVenue`, `DanceVenue`)에 들지 않는다는 것만 증명할 수 있다. -/

/-- 객실 기준(2001년부터): 객실 수 5개 이상이거나 객실 면적이 영업장 전용면적의 100분의 50 이상. -/
def RoomsMet (w : World) : Prop :=
  (∃ n, w.roomCount = some n ∧ 5 ≤ n) ∨
  (∃ r e, w.roomArea = some r ∧ w.venueExclusiveArea = some e ∧ e.units ≤ 2 * r.units)

/-- 영업장 면적이 `t`를 넘는다. -/
def VenueAreaOver (w : World) (t : Nat) : Prop := ∃ a, w.venueArea = some a ∧ t < a.units

/-- 1998년까지 고급오락장의 종류를 내무부령에 맡긴 시행령 문언(구 시행령 제142조 제1항 제2호 (4)목, 제84조의3
제1항 제1호의3)이 적용되고, 그 내무부령의 해당 문언이 적용된다. 내무부령 번호는 1998년에 행정자치부령으로 바뀌어
다시 매겨지므로 시행령 버전을 함께 본다. -/
def OldRule (w : World) (lo hi : Nat) (since till : Date) : Prop :=
  DecreeV w 7532 15982 19750101 19990101 ∧ RuleV w lo hi since till

/-- 제436호 부칙 제2조: 새로 넣은 룸살롱 호는, 시행 전 건축허가·영업허가 신청분에 취득세를 부과할 때에는
고급오락장으로 보지 않는다. 제499호(1990. 1. 1.) 뒤에도 이 경과조치가 이어지는지는 확인하지 못해 제436호 구간에만 둔다. -/
def Grandfathered436 (w : World) : Prop :=
  w.tax = .acquisition ∧ w.appliedBefore436 = true ∧ RuleV w 436 499 19850902 19900101

/-- 룸살롱·요정 등 객실을 둔 유흥주점 영업장소의 호에 든다. -/
inductive RoomVenue (w : World) : Prop
  /-- 구 시행규칙 제78조의4 제1항 제8호(내무부령 제436호, 1985. 9. 2.~)·제46조의2 제1항 제5호(제499호,
  1990. 1. 1.~제592호 전): 일반유흥음식점 중 룸살롱 영업장소.
  [법리] 손님이 격리된 장소에서 유흥을 즐길 수 있도록 객실이 설치된 것이면 되고 유흥종사자를 두는지는
  기준이 아니다(93누74, 97누7851). -/
  | roomOld : OldRule w 436 592 19850902 19930910 → (w.venue = .bar ∨ w.venue = .danceBar) →
      (∃ n, w.roomCount = some n ∧ 1 ≤ n) → ¬ Grandfathered436 w → RoomVenue w
  /-- 구 시행규칙 제46조의2 제1항 제5호 (2)목(내무부령 제592호~제668호 전): 반영구적으로 구획된 2개 이상의
  객실을 갖추고 유흥접객원을 두며 전체적인 영업형태가 객실 위주인 룸살롱·요정(97누9154). -/
  | room93 : OldRule w 592 668 19930910 19960101 → (w.venue = .bar ∨ w.venue = .danceBar) →
      (∃ n, w.roomCount = some n ∧ 2 ≤ n) → w.hostesses = true → w.roomCentered → RoomVenue w
  /-- 내무부령 제668호(1996. 1. 1. 시행)~1998년의 문언은 확인하지 못했다. 법원의 판단으로만 받는다. -/
  | roomGap : OldRule w 668 99999 19960101 19990101 → w.otherRuleItem → RoomVenue w
  /-- 구 시행령 제84조의3 제3항 제5호 (나)목(1999~2000): 객실 2개 이상, 유흥접객원, 객실 위주의 룸살롱·요정. -/
  | room99 : DecreeV w 15982 17052 19990101 20010101 → (w.venue = .bar ∨ w.venue = .danceBar) →
      (∃ n, w.roomCount = some n ∧ 2 ≤ n) → w.hostesses = true → w.roomCentered → RoomVenue w
  /-- 제5호 (나)목(제17052호, 2001년): 유흥접객원, 객실 기준, 영업장 면적 65㎡ 초과. -/
  | room01 : DecreeV w 17052 17447 20010101 20020101 → (w.venue = .bar ∨ w.venue = .danceBar) →
      w.hostesses = true → RoomsMet w → VenueAreaOver w (sqmT 65) → RoomVenue w
  /-- 제5호 (나)목(제17447호, 2002~), 시행령 제28조 제5항 제4호 나목: 영업장 면적 100㎡ 초과.
  제21217호(2009. 1. 1.)가 뺀 유흥접객원 요건은 제21498호 부칙 제2조 제2항이 2009. 1. 1. 이후 취득분부터
  되살렸으므로 계속 요구한다. -/
  | room02 : DecreeV w 17447 99999 20020101 99991231 → (w.venue = .bar ∨ w.venue = .danceBar) →
      w.hostesses = true → RoomsMet w → VenueAreaOver w (sqmT 100) → RoomVenue w

/-- 무도유흥음식점(무도유흥주점) 영업장소의 호에 든다. -/
inductive DanceVenue (w : World) : Prop
  /-- 구 시행규칙 제78조의4 제1항 제8호, 제46조의2 제1항 제5호(내무부령 제592호 전): 무도유흥음식점 영업장소.
  시작 시기는 확인하지 못해 이 영역 판결문에서 확인되는 가장 이른 날(86누271이 카바레 사용 개시일로 적은
  1982. 4. 24.)로 두었다.
  [법리] 허가 여부와 관계없이 영업장소 안의 일정한 공간을 무도장으로 마련해 손님이 춤출 수 있게 하는
  유흥음식점이면 든다. 목재 무도장이나 입장료는 요건이 아니다(93누74). -/
  | danceOld : OldRule w 0 592 19820424 19930910 →
      (w.venue = .danceBar ∨ (w.venue = .bar ∧ w.danceSpace = true)) → DanceVenue w
  /-- 내무부령 제592호(1993. 9. 10.)~1998년의 문언은 확인하지 못했다. 법원의 판단으로만 받는다. -/
  | danceGap : OldRule w 592 99999 19930910 19990101 → w.otherRuleItem → DanceVenue w
  /-- 구 시행령 제84조의3 제3항 제5호 (가)목(1999~2000): 무도장을 설치하고 입장료를 받는 무도유흥주점. -/
  | dance99 : DecreeV w 15982 17052 19990101 20010101 → (w.venue = .danceBar ∨ w.venue = .bar) →
      w.danceSpace = true → w.entryFee = true → DanceVenue w
  /-- 제5호 (가)목(대통령령 제17052호, 2001~), 시행령 제28조 제5항 제4호 가목: 객석과 구분된 무도장을 설치한
  무도유흥주점으로서 영업장 면적 100㎡ 초과.
  [법리] 춤추게 하는 것이 주된 영업형태이고 그에 상응하는 규모의 무도장이어야 한다(2005두197). -/
  | dance01 : DecreeV w 17052 99999 20010101 99991231 → (w.venue = .danceBar ∨ w.venue = .bar) →
      w.danceFloorSeparated = true → w.danceMain → VenueAreaOver w (sqmT 100) → DanceVenue w

/-- 유흥주점이 아닌 그 밖의 호에 든다. -/
inductive OtherVenue (w : World) : Prop
  /-- 구 시행령 제142조 제1항 제2호 (4)목, 제84조의3 제1항 제1호의3(1975~1998): 카지노장·자동도박기설치장. -/
  | gamblingOld : DecreeV w 7532 15982 19750101 19990101 →
      (w.venue = .casino ∨ w.venue = .gamblingMachines) → OtherVenue w
  /-- 구 시행규칙 제78조의4 제1항 제7호: 골프연습장. 내무부령 제322호(1980. 6. 10.)가 두었고
  제414호(1984. 5. 12.)에서 빠졌다(85누68은 제393호).
  [법리] 객관적으로 그런 시설을 설비한 장소면 구조·규모가 보잘것없어도 든다(85누68). -/
  | golfRange : OldRule w 322 414 19800610 19840512 → w.venue = .golfRange → OtherVenue w
  /-- 구 시행규칙 제46조의2 제1항 제3호(내무부령 제499호~): 복합목욕탕(92누15154). 종기는 확인하지 못해
  그 판결 무렵까지 확인되는 제592호 전(1993. 9. 9.)까지만 둔다. -/
  | bath : OldRule w 499 592 19900101 19930910 → w.venue = .bathComplex → OtherVenue w
  /-- 그 밖에 내무부령이 정한 호(문언 미확인). 법원의 판단으로만 받는다. -/
  | ruleOther : DecreeV w 7532 15982 19750101 19990101 → w.otherRuleItem → OtherVenue w
  /-- 구 시행령 제84조의3 제3항 제1·2·4호(대통령령 제15982호, 1999~), 시행령 제28조 제5항 제1~3호:
  카지노장(외국인전용 제외), 자동도박기 설치 장소, 욕실 등을 부설한 미용실. -/
  | listed99 : DecreeV w 15982 99999 19990101 99991231 →
      (w.venue = .casino ∨ w.venue = .gamblingMachines ∨ w.venue = .beautyBath) → OtherVenue w
  /-- 구 시행령 제84조의3 제3항 제3호(1999~2000, 제17052호로 삭제): 특수목욕장 중 증기탕. -/
  | steam99 : DecreeV w 15982 17052 19990101 20010101 → w.venue = .steamBath → OtherVenue w

/-- 법령이 정한 고급오락장의 종류에 든다. -/
def VenueListed (w : World) : Prop := RoomVenue w ∨ DanceVenue w ∨ OtherVenue w

/-- 그 용도에 사용된다. 실제 영업 중이거나,
[법리] 휴업 중이어도 현황이 객관적으로 영업장으로서의 실체를 갖추고 있으면 된다. 영업 인·허가를 받았는지,
건물주가 직접 영업하는지, 취득자의 취득 목적이 무엇인지는 묻지 않는다
(85누263, 89누3922, 91누11889, 92누15154, 97누9154, 2007두10303, 2009두23938).
[법리 closed_kept] 휴업 중이어도 영업허가를 유지하려고 무도장 등 기본시설을 그대로 두고 휴업신고를 계속하면 그 실체를 갖춘
것이다(89누3922). 시설을 모두 철거했으면 그렇지 않다(87누113). -/
def Used (w : World) : Prop :=
  w.operating = true ∨ (w.facilitiesKept = true ∧ w.closureReported = true) ∨ w.inSubstance

/-- 고급오락장이다.
[법리 venue_land] 영업장소가 고급오락장이면 무도장 부분만이 아니라 영업장소용 건축물 전부와 그 부속토지가 대상이다(93누74).
건축물의 일부에 시설된 경우 부속토지는 연면적 비율로 안분한다(구 시행규칙 제78조의4 제2항, 시행령 제28조 제5항
후단). 안분 계산은 `SiteShare`에 있다. -/
def Entertainment (w : World) : Prop := VenueListed w ∧ Used w ∧ Attached w ∧ PropLandOk w

/-! ## 고급선박: 구 시행령 제84조의3(1999년부터 제5항), 시행령 제28조 제6항 -/

/-- 적용되는 시가표준액 문턱. 100만원(1973. 4. 1.~), 5천만원(제19259호, 2006. 1. 1.~), 1억원(제21498호,
2009. 5. 21.~), 3억원(제27710호, 2017. 1. 1.~). -/
def ShipThreshold (w : World) (t : Int) : Prop :=
  (DecreeV w 6667 19259 19730401 20060101 ∧ t = 1000000) ∨
  (DecreeV w 19259 21498 20060101 20090521 ∧ t = 50000000) ∨
  (DecreeV w 21498 27710 20090521 20170101 ∧ t = 100000000) ∨
  (DecreeV w 27710 99999 20170101 99991231 ∧ t = 300000000)

/-- 고급선박이다. -/
def LuxuryShip (w : World) : Prop :=
  w.object = .ship ∧ w.nonBusinessShip ∧
  ∃ t v, ShipThreshold w t ∧ w.shipValue = some v ∧ t < v

/-! ## 결론: 구법 제112조 제2항·제188조 제1항, 제13조 제5항·제111조 제1항 -/

/-- 중과의 본문 요건을 갖췄다. 처분이 근거로 삼은 재산 종류(`ground`)의 요건을 본다.
고급주택은 취득세만 중과한다. 단서(`Excepted`)는 여기에 넣지 않는다. -/
def Heavy (w : World) : Prop :=
  match w.ground with
  | .villa => Villa w
  | .golf => Golf w
  | .house => LuxuryHouse w
  | .entertainment => Entertainment w
  | .ship => LuxuryShip w

/-- 추징(구법 제112조의2 제1항, 제16조 제1항): 토지나 건축물을 취득한 뒤 정해진 기간 안에 중과 대상이 되었다.
1975~1976년(법률 제2743호)은 토지만 5년, 1977~1984년(제2945호)은 토지만 2년(85누10), 제3757호(1985. 1. 1.)부터
토지·건축물 5년(96누12634, 제16조 제1항)이다. 제2743호의 증축·개축 조항은 옮기지 않았다.
`Date`가 `YYYYMMDD`이므로 2년 뒤 같은 날은 `+ 20000`, 5년 뒤는 `+ 50000`이다.
추징 대상은 토지·건축물이므로 고급선박은 들지 않는다.
[법리] 취득자가 직접 시설한 경우뿐 아니라 그로부터 사용승낙을 받은 제3자가 시설한 경우도 추징한다(85누10). -/
def Recaptured (w : World) : Prop :=
  Heavy w ∧ w.tax = .acquisition ∧ w.ground ≠ .ship ∧ w.object ≠ .ship ∧
  ∃ a d, w.priorAcq = some a ∧ w.date = some d ∧ a ≤ d ∧
    ((LawV w 0 3757 19750101 19850101 ∧ w.object = .land ∧
        (d ≤ a + 20000 ∨ (LawV w 0 2945 19750101 19770101 ∧ d ≤ a + 50000))) ∨
     (LawV w 3757 99999 19850101 99991231 ∧ d ≤ a + 50000))

/-- 법령·판례가 정한 제외 사유에 해당한다. -/
inductive Excepted (w : World) : Prop
  /-- 구 시행령 제84조의3 제1항 제2호 단서(대통령령 제8339호~제14041호 전, 1977~1993): 고급주택을 주거 이외의
  용도에 공할 목적으로 승계취득했다.
  [법리] 취득 당시 취득자의 의사를 객관적·합리적으로 판단하고, 주택을 멸실시키려는 취득도 든다(89누138, 90누7845). -/
  | housePurpose : w.ground = .house → DecreeV w 8339 14041 19770101 19940101 →
      w.successive = true → w.nonResidentialPurpose → Excepted w
  /-- 구 시행령 제84조의3 제1항 제2호 단서(제14041호, 1994~1998), 구법 제112조 제2항 제3호 단서(법률 제5615호,
  1999~), 제13조 제5항 제3호 단서: 취득일부터 30일 이내에 주거용이 아닌 용도로 쓰거나 용도변경공사를 착공했다. -/
  | houseConvert30 : w.ground = .house → w.tax = .acquisition →
      (DecreeV w 14041 15982 19940101 19990101 ∨ LawV w 5615 16194 19990101 20190101) →
      (∃ n, w.daysToConversion = some n ∧ n ≤ 30) → Excepted w
  /-- 제13조 제5항 제3호 단서(법률 제16194호, 2019. 1. 1.~): 60일. -/
  | houseConvert60 : w.ground = .house → w.tax = .acquisition → LawV w 16194 99999 20190101 99991231 →
      (∃ n, w.daysToConversion = some n ∧ n ≤ 60) → Excepted w
  /-- 구법 제112조 제2항 제4호 단서(법률 제8835호, 2008. 1. 1.~), 제13조 제5항 제4호 단서: 취득일부터 30일
  이내에 고급오락장이 아닌 용도로 쓰거나 용도변경공사를 착공했다. -/
  | venueConvert30 : w.ground = .entertainment → w.tax = .acquisition →
      LawV w 8835 16194 20080101 20190101 → (∃ n, w.daysToConversion = some n ∧ n ≤ 30) → Excepted w
  /-- 제13조 제5항 제4호 단서(법률 제16194호, 2019. 1. 1.~): 60일. -/
  | venueConvert60 : w.ground = .entertainment → w.tax = .acquisition →
      LawV w 16194 99999 20190101 99991231 → (∃ n, w.daysToConversion = some n ∧ n ≤ 60) → Excepted w
  /-- [법리] 단서가 없던 시기(법률 제8835호 전)의 고급오락장 취득: 취득 전후의 객관적 사정상 취득 후 바로 다른
  용도로 이용하려 함이 명확하고, 짧은 기간 안에 실제로 현황을 바꾸었으면 중과하지 않는다(2009두23938). -/
  | venuePrompt : w.ground = .entertainment → w.tax = .acquisition → LawV w 0 8835 19750101 20080101 →
      w.promptOtherUse → w.changedShortly → Excepted w
  /-- [법리] 단서가 있는 시기의 고급오락장 취득: 취득 후 바로 다른 용도로 이용하려 했으나 책임질 수 없는 장애로
  기한 안에 착공하지 못했고, 장애가 해소되는 즉시 착공하려는 의사가 명백하면 중과세율을 적용할 수 없는 정당한
  사유가 있다(2017두56681). -/
  | venueObstacle : w.ground = .entertainment → w.tax = .acquisition → LawV w 8835 99999 20080101 99991231 →
      w.promptOtherUse → w.blockedByObstacle → w.startOnRemoval → Excepted w
  /-- [법리] 위와 같이 취득세 중과세율을 적용할 수 없는 장애가 취득에 연이은 재산세 과세기준일까지 계속되었고
  장애가 없었다면 과세기준일에 용도변경공사가 이루어졌을 것이면 재산세 중과세율도 적용할 수 없다(2017두56681).
  판결이 "이와 같이 취득세 중과세율을 적용할 수 없는 장애"라고 했으므로 취득세 쪽 세 요건도 함께 요구한다. -/
  | venueObstacleProperty : w.ground = .entertainment → w.tax = .property →
      LawV w 8835 99999 20080101 99991231 → w.promptOtherUse → w.blockedByObstacle → w.startOnRemoval →
      (w.obstacleAtBaseDate ∨ ∃ d e, w.date = some d ∧ w.occupiedUntil = some e ∧ d ≤ e) →
      w.wouldHaveConverted → Excepted w
  /-- [법리 bare_land] 고급오락장 시설이 있는 토지라도, 시설은 매매 목적물에서 빼고 매도인이 철거해 주기로 약정해 토지만 샀는데
  시설을 설치한 제3자가 철거를 거부하고 점유해 영업을 계속하는 것이면, 부속토지가 아니라 나대지를 취득한 것이다(85누68).
  건축물을 함께 취득하지 않아도 중과한다는 86누271은 건축물이 정당하게 서 있는 경우다. -/
  | bareLand : w.ground = .entertainment → w.tax = .acquisition → w.object = .land →
      w.buildingExcluded = true → w.demolitionAgreed = true → w.occupantRefuses = true → Excepted w
  /-- 구 시행령 제84조의3(제13536호, 1992. 1. 1.~), 시행령 제28조 제6항 단서: 실험·실습용으로 취득한 선박. -/
  | shipTraining : w.ground = .ship → DecreeV w 13536 99999 19920101 99991231 →
      w.trainingShip → Excepted w

/-! ## 규칙에 관한 일반 정리 -/

/-- 고급오락장이 근거인 처분에서 법령이 정한 종류에 들지 않으면 중과하지 않는다. -/
theorem not_heavy_of_not_listed (w : World) (hg : w.ground = .entertainment) (h : ¬ VenueListed w) :
    ¬ Heavy w := by
  intro hh
  simp only [Heavy, hg] at hh
  exact h hh.1

/-- 고급오락장이 근거인 처분에서 그 용도에 사용되지 않으면(영업하지 않고 실체도 없으면) 중과하지 않는다. -/
theorem not_heavy_of_not_used (w : World) (hg : w.ground = .entertainment) (ho : w.operating = false)
    (hk : w.facilitiesKept = false) (hs : ¬ w.inSubstance) : ¬ Heavy w := by
  intro hh
  simp only [Heavy, hg] at hh
  rcases hh.2.1 with h | h | h
  · simp [ho] at h
  · simp [hk] at h
  · exact hs h

/-- 토지가 부속토지가 아니면 고급오락장으로 중과하지 않는다. -/
theorem not_heavy_of_not_attached (w : World) (hg : w.ground = .entertainment) (ho : w.object = .land)
    (hb : w.siteOfBuilding = false) (ha : ¬ w.attachedLand) : ¬ Heavy w := by
  intro hh
  simp only [Heavy, hg] at hh
  rcases hh.2.2.1 with h | h | h
  · exact h ho
  · simp [hb] at h
  · exact ha h

/-- 고급오락장의 요건을 모두 갖추면 중과한다. -/
theorem heavy_venue_intro (w : World) (hg : w.ground = .entertainment) (hl : VenueListed w) (hu : Used w)
    (ha : Attached w) (hp : PropLandOk w) : Heavy w := by
  simp only [Heavy, hg]
  exact ⟨hl, hu, ha, hp⟩

/-- 고급주택이 근거인 처분에서 재산세는 중과하지 않는다. -/
theorem not_heavy_house_property (w : World) (hg : w.ground = .house) (ht : w.tax = .property) :
    ¬ Heavy w := by
  intro hh
  simp only [Heavy, hg, LuxuryHouse, ht] at hh
  exact absurd hh.1 (by decide)

/-- 별장 규정이 삭제된 뒤에는 별장으로 중과하지 않는다. -/
theorem not_heavy_villa_repealed (w : World) (hg : w.ground = .villa) (h : ¬ VillaInForce w) :
    ¬ Heavy w := by
  intro hh
  simp only [Heavy, hg] at hh
  exact h hh.1

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  lawBefore := none
  decreeBefore := none
  ruleBefore := none
  date := none
  priorAcq := none
  tax := .acquisition
  ground := .entertainment
  object := .building
  dwelling := false
  collective := false
  floorArea := none
  floorParts := []
  landArea := none
  landParts := []
  exclusiveArea := none
  duplex := false
  duplexFloor := none
  bldgValue := none
  houseValue := none
  elevator := false
  elevatorSmall := false
  escalator := false
  pool := none
  successive := false
  daysToConversion := none
  habitable := false
  residedIn := false
  inGolfCourse := false
  memberCourse := false
  golfRegistered := false
  golfInUse := false
  inCapitalArea := false
  usedAsMember := false
  facility := false
  venue := .other
  operating := false
  danceSpace := false
  danceFloorSeparated := false
  entryFee := false
  roomCount := none
  appliedBefore436 := false
  roomArea := none
  venueArea := none
  venueExclusiveArea := none
  hostesses := false
  shipValue := none
  floorCounts := fun _ => False
  landCounts := fun _ => False
  leisureUse := False
  resortArea := False
  registerTarget := False
  golfDirectUse := False
  inSubstance := False
  attachedLand := False
  danceMain := False
  roomCentered := False
  nonResidentialPurpose := False
  promptOtherUse := False
  changedShortly := False
  blockedByObstacle := False
  startOnRemoval := False
  obstacleAtBaseDate := False
  wouldHaveConverted := False
  otherRuleItem := False
  nonBusinessShip := False
  trainingShip := False

end VJK.LocalTax.Luxury

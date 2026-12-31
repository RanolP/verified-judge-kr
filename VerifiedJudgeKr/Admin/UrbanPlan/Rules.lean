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

/-- 옛 도시계획법에서 확정판결에 따른 분할을 규율한 시기(사실: 판결문이 적은 적용 시행령 또는 신청일). -/
inductive SplitRegime
  /-- 1992. 7. 1. 개정 전 시행령 제5조 제3항 단서가 적용된다. -/
  | before199207
  /-- 그 단서가 없어진 뒤 1995. 4. 26. 개정 지적법시행규칙 시행 전. -/
  | gap
  /-- 1995. 4. 26.부터 2000. 6. 30.까지. -/
  | from199504
  /-- 2000. 7. 1. 전부개정 뒤. -/
  | from200007
  deriving Repr, DecidableEq

/-- 용도지역. -/
inductive Zone
  | residential | commercial | industrial | green
  | management | agriForest | natureReserve
  deriving Repr, DecidableEq

/-- 새로 설치하려는 도시계획시설의 종류. 앞의 넷은 국토계획법 제2조 제13호가 이름을 든 공공시설이다. -/
inductive Facility
  | road | park | railway | water
  /-- 체육시설(골프장 등). -/
  | sports
  | other
  deriving Repr, DecidableEq

/-- 골프장의 운영방식(체육시설의 설치ㆍ이용에 관한 법률의 구분). -/
inductive GolfKind
  | members | public_
  deriving Repr, DecidableEq

/-- 행정청의 층위. -/
inductive Office
  /-- 건설부장관(국토교통부장관 등). -/
  | minister
  /-- 특별시장ㆍ광역시장(직할시장)ㆍ도지사. -/
  | governor
  /-- 시장(대도시 시장인지는 여기서 가르지 않는다)ㆍ군수. -/
  | mayor
  /-- 자치구 구청장. -/
  | district
  /-- 행정청이 아닌 자. -/
  | nonAgency
  deriving Repr, DecidableEq

/-- 실시계획인가의 고시사항(옛 도시계획법 시행령 제27조 각 호). -/
inductive NoticeItem
  /-- 사업시행지의 위치, 사업의 종류ㆍ명칭, 면적ㆍ규모, 시행자, 시행기간(제1호~제5호). -/
  | main
  /-- 수용ㆍ사용할 토지ㆍ건물의 세목(제6호). -/
  | landSchedule
  /-- 소유자ㆍ관계인의 주소ㆍ성명(제7호). -/
  | owners
  deriving Repr, DecidableEq

/-- 시행자라고 내세우는 근거. -/
inductive StatusBasis
  /-- 자기 앞으로 된 시행자 지정(변경지정, 자기가 받은 승인에 따른 의제 포함). -/
  | ownDesignation
  /-- 시행자로 지정(의제)된 자에게서 사업 부지를 사거나 분양받았다는 것. -/
  | landPurchase
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. -/
structure World where
  /-- 법원이 적용한 법. -/
  law : Option Law
  -- 도시계획시설결정과 실효
  /-- 도시계획시설결정의 (최초) 고시일. -/
  decidedOn : Option Date
  /-- 판단 기준일: 실효 여부가 문제 되는 날(처분일, 수용이면 재결신청일 등). -/
  asOf : Option Date
  /-- 옛 국토이용관리법에 따라 설치되거나 입지가 고시된 시설인지(부칙 제15조 제2항·제16조 제2항).
  `some false`는 도시계획법이나 국토계획법에 따라 결정된 시설이라는 것이다. -/
  underOldNulp : Option Bool
  /-- 실효일이 오기 전에 그 시설의 설치에 관한 사업이 시행됐는지(실시계획 인가 또는 그에 상당하는 절차 포함,
  제47조 제1항 괄호). `some false`는 법원이 시행되지 않았다고 인정한 것이다. -/
  startedInTime : Option Bool
  /-- 고시일(기산일)부터 10년이 지났고 청구일까지 사업 시행이나 실시계획 인가가 없었다고 법원이 인정했는지. -/
  tenYearsIdle : Option Bool
  -- 매수청구
  /-- 그 토지의 지목이 대(垈)인지. -/
  isDae : Option Bool
  /-- 청구인이 그 토지의 소유자인지. -/
  ownsLand : Option Bool
  /-- 매수청구일 현재 그 시설결정이 효력이 있어 그 토지가 시설 부지인지. -/
  facilityInForce : Option Bool
  /-- 매수청구일. -/
  requestedOn : Option Date
  /-- 청구 상대방이 특별시장·광역시장·시장·군수 등(그 권한을 위임받은 자 포함)인지. -/
  toMayor : Option Bool
  /-- 시행자가 정해졌거나 설치·관리 의무자가 구체적으로 확정된 다른 사람이 있는지(제47조 제1항 단서).
  [법리] 의무자가 잠재적으로 있는 것만으로는 부족하고 구체적으로 확정돼야 한다(2006두4738). -/
  otherDutyFixed : Option Bool
  /-- 그 확정된 시행자·의무자(설치의무자와 관리의무자가 다르면 설치의무자)에게 청구했는지. -/
  toDutyHolder : Option Bool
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
  /-- (협의취득하지 못한) 그 토지에 관하여 수용재결을 처음 신청한 날. -/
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
  /-- 실시계획이 실효할 날 전에, 재결신청 없이 필요한 토지·건축물 등을 모두 확보했는지(제88조 제8항). -/
  securedAll : Option Bool
  -- 개발행위
  act : Option Act
  /-- 행위 토지가 도시계획구역 안인지(옛 도시계획법의 요건). -/
  inPlanArea : Option Bool
  zone : Option Zone
  /-- 절토·성토·정지·포장 등으로 토지의 형상을 사실상 변경했는지(공유수면 매립 포함). -/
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
  /-- (옛 법의 분할) 확정판결 분할을 규율한 시기. -/
  splitRegime : Option SplitRegime
  /-- (분할) 너비 5미터 이하로 나누는지(시행령 제51조 제1항 제5호 다목). -/
  narrowSplit : Option Bool
  /-- 아래 `PermitExempt`가 따로 적지 않은 예외에 드는지: 제56조 제3항(임도·사방·산지관리법), 제4항 제2호(시설 부지의
  신고 대상 개축 등), 시행령 제53조의 나머지 경미한 행위(조례 포함), 옛 법의 경미한 행위. -/
  otherExempt : Option Bool
  /-- (적치) 물건을 1개월 이상 쌓아 놓는지. -/
  stackedMonth : Option Bool
  /-- (적치) 사용승인을 받은 건축물의 울타리 안(적법하게 조성된 대지)인지. -/
  insideFence : Option Bool
  /-- 그 행위에 관하여 개발행위허가(옛 법의 허가)를 받았는지. -/
  permitted : Option Bool
  -- 2027-01에 더한 원자 사실
  /-- 판결문이 "구 도시계획법/국토계획법(… 법률 제n호로 개정되기 전의 것)"이라고 적은 n. -/
  lawBefore : Option Nat := none
  /-- 새로 설치하려는 도시계획시설의 종류. -/
  facility : Option Facility := none
  /-- 실시계획이 설치하려는 골프장의 운영방식. -/
  golf : Option GolfKind := none
  /-- 도로의 시설결정(실시계획 인가 전의 변경결정 포함)이 일반도로ㆍ보행자전용도로 등 도로의 종류를 정했는지.
  `some false`는 폭과 연장만 정했고 종류를 정하는 변경결정도 없었다는 것이다. -/
  roadKindDecided : Option Bool := none
  /-- 그 시행자 지정이 무효임을 확인하는 판결이 확정됐는지(사실: 확정판결의 존재). -/
  desigVoidJudgment : Option Bool := none
  /-- 실시계획인가ㆍ고시에 포함된 그 토지의 면적(㎡의 10분의 1). -/
  parcelDm2 : Option Nat := none
  /-- 그 가운데 재결을 신청해 수용한 면적(㎡의 10분의 1). -/
  takenDm2 : Option Nat := none
  /-- 시행자가 어느 행정청인지(또는 행정청이 아닌지). -/
  implementerOffice : Option Office := none
  /-- 실시계획(변경)인가나 시행(변경)허가를 한 행정청. -/
  approverOffice : Option Office := none
  /-- 실시계획의 작성ㆍ고시를 한 행정청이 그 사무를 시ㆍ도지사에게서 위임받았는지. -/
  noticeDelegated : Option Bool := none
  /-- 인가받은 실시계획이 새로 설치하는 도로들의 길이(m). -/
  planRoads : Option (List Nat) := none
  /-- 기간이 끝난 뒤의 변경인가 고시가 빠뜨린 고시사항 전부. -/
  omittedItems : Option (List NoticeItem) := none
  /-- 종전 시행자에서 다른 사람으로 시행자를 바꾸는 변경지정이 고시됐는지. -/
  movedToOther : Option Bool := none
  /-- 그 변경지정 뒤에 시행자를 다시 정하는 내용의 고시(처분)가 있었는지. -/
  laterRedesignation : Option Bool := none
  /-- 시행자라고 내세우는 근거. -/
  statusBasis : Option StatusBasis := none
  /-- [평가] 회원제 골프장이지만 운영방식에 달리 볼 특별한 사정이 있어 일반인의 이용에 제공하는 시설이다. -/
  golfSpecial : Prop := False
  -- 평가적 원시 술어
  /-- [평가] 지정 처분 요건 흠결을 중대하다고 볼 수 없는 특별한 사정이 있다(2016두35120). -/
  desigSpecial : Prop
  /-- [평가] 지정 처분 당시 관련 법령의 해석에 다툼의 여지가 없고 흠결이 객관적으로 드러난다. -/
  desigClear : Prop
  /-- [평가] 소유·동의 요건 말고 다른 사유로 시행자 지정이 당연무효다(2020다280890: 시설이 유원지에 맞지 않음). -/
  desigVoidOther : Prop
  /-- [평가] 기준 부적합과 제3자 설치 말고 다른 위법 사유(권한, 절차, 형량 등)가 실시계획 인가에 있다. -/
  planOtherDefect : Prop
  /-- [평가] 시설결정의 흠이 당연무효가 아니어도 인가에 승계되는 특별한 사정이 있다. -/
  carryException : Prop
  /-- [해석 미정] 실효의 20년을 셀 때 고시일 당일을 넣는다(2000. 7. 2. 이후 고시분. 하루 차이). -/
  countFirstDay : Prop
  /-- [해석 미정] 부칙(2019. 8. 20.) 제2조의 "이 법 시행일"이 2019. 8. 20.이다(아니면 2020. 1. 1.). -/
  transFrom2019 : Prop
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
  /-- [평가] 옛 도시계획법 제4조·제46조와 그 시행령이 정한 건축·공작물·토석채취·적치에 든다
  (원문 미확인이라 규칙으로 풀지 않았다). -/
  oldActCovered : Prop
  /-- [평가][법리] 형상의 변경으로 원상회복이 어려운 상태에 있다(93도403, 94도3209). -/
  hardToRestore : Prop
  /-- [평가] 경작을 위한 형질변경의 범위 안에 있다(제56조 제1항 제2호 괄호, 2012. 4. 10.부터는 시행령 제51조 제2항
  각 호에 해당하지 않는다는 것까지). 제2항은 여러 번 개정됐고 옛 문언을 보지 못해 사실로 풀지 않았다. -/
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

/-- 이 시설결정의 실효일이 `t`이거나 그 전이다. 옛 국토이용관리법상 시설은 2003. 1. 1.부터 센다(부칙 제16조 제2항).
2000. 7. 2. 이후 고시분의 초일 산입 여부가 정해지지 않은 하루는 `countFirstDay`에 달려 있다. -/
def FacilityDue (w : World) (d t : Date) : Prop :=
  (w.underOldNulp = some false ∧
    (LapseDue d t ∨ (20000701 < d ∧ w.countFirstDay ∧ addYears d 20 = t))) ∨
  (w.underOldNulp = some true ∧ (YearsPassed 20030101 20 t ∨ (w.countFirstDay ∧ addYears 20030101 20 = t)))

/-- 제48조 제1항에 따라 `asOf` 현재 시설결정이 효력을 잃었다. -/
def LapsedIdle (w : World) : Prop :=
  ∃ d t, w.decidedOn = some d ∧ w.asOf = some t ∧ FacilityDue w d t ∧ w.startedInTime = some false

/-- 제88조 제7항의 기간을 세기 시작하는 날. 시행 당시 이미 작성·인가된 실시계획은 고시일 대신 "이 법 시행일"이다
(법률 제16492호 부칙 제2조). 그날이 2019. 8. 20.인지 2020. 1. 1.인지는 `transFrom2019`로 남겼다. -/
def PlanBase (w : World) (p n b : Date) : Prop :=
  (w.transFrom2019 ∧ b = if p < 20190820 then 20190820 else n) ∨
  (¬ w.transFrom2019 ∧ b = if p < 20200101 then 20200101 else n)

/-- 장기미집행 시설의 실시계획이 `e`를 끝으로 다음 날 효력을 잃는다: 제88조 제7항·제8항(2020. 1. 1. 시행).
* 시설결정 고시일부터 10년 이후에 인가(작성)받은 실시계획만 해당한다. 다른 법률로 의제된 것은 제외한다.
* 5년 안에 재결신청이 없으면 실효한다. 5년이 지나기 전에 토지 3분의 2 이상을 확보했으면 7년이다.
  기간이 지난 뒤의 늦은 신청은 실효를 막지 못한다.
* 실효 전에 모든 토지 등을 확보했으면 효력을 유지한다(제8항). -/
def PlanLastDay (w : World) (e : Date) : Prop :=
  ∃ d p n b, w.decidedOn = some d ∧ w.planOn = some p ∧ w.planNoticedOn = some n ∧
    addYears d 10 ≤ p ∧ w.planDeemed = some false ∧ w.securedAll = some false ∧ PlanBase w p n b ∧
    e = addYears b (if w.securedTwoThirds = some false then 5 else 7) ∧
    (w.noApplication = some true ∨ ∃ a, w.appliedOn = some a ∧ e < a)

/-- `t` 현재 실시계획이 제88조 제7항에 따라 효력을 잃었다. -/
def PlanLapsedAt (w : World) (t : Date) : Prop := ∃ e, PlanLastDay w e ∧ e < t

/-- 실시계획이 폐지되거나 실효해 시설결정이 효력을 잃었다: 제88조 제9항(2020. 1. 1. 시행).
* 제1호: 20년이 되는 날의 다음 날 전에 폐지·실효하고 다른 사업이 없으면 그 다음 날 효력을 잃는다.
* 제2호: 그 다음 날 이후에 폐지·실효하면 그날 효력을 잃는다(다른 사업이 있는지는 묻지 않는다).
`x`는 폐지일 또는 실효일(마지막 날의 다음 수)이다. 2020년 전의 폐지에도 제1호가 미친다고 보았다. -/
def LapsedByPlan (w : World) : Prop :=
  ∃ d t x, w.decidedOn = some d ∧ w.asOf = some t ∧ x ≤ t ∧
    (w.planAbolishedOn = some x ∨ ∃ e, PlanLastDay w e ∧ x = e + 1) ∧
    (FacilityDue w d x ∨ (w.otherProject = some false ∧ FacilityDue w d t))

/-- `asOf` 현재 도시계획시설결정이 효력을 잃었다. -/
def Lapsed (w : World) : Prop := LapsedIdle w ∨ LapsedByPlan w

/-! ## 매수청구: 국토계획법 제47조, 옛 도시계획법 제40조 -/

/-- 고시일부터 10년 이내에 사업이 시행되지 않았다. 법원이 그렇게 인정했거나 날짜로 선다.
날짜로 셀 때 고시일을 그대로 쓴다. 부칙 제16조 제1항은 본문에서 "실효"의 기산일만 정하고, 매수청구의 기산일은
제2항(국토이용관리법상 시설)에서만 함께 정한다. -/
def TenYearsIdle (w : World) : Prop :=
  w.tenYearsIdle = some true ∨
  (∃ d r, w.decidedOn = some d ∧ w.requestedOn = some r ∧ w.startedInTime = some false ∧
    ((w.underOldNulp = some false ∧ YearsPassed d 10 r) ∨
     (w.underOldNulp = some true ∧ YearsPassed 20030101 10 r)))

/-- 청구 상대방이 맞다. 본문은 시장·군수 등이고, 단서의 의무자가 확정돼 있으면 그 사람이다. -/
def RightAddressee (w : World) : Prop :=
  (w.toMayor = some true ∧ w.otherDutyFixed = some false) ∨
  (w.toDutyHolder = some true ∧ w.otherDutyFixed = some true)

/-- 그 토지의 매수를 청구할 수 있다. 시설결정이 이미 실효했으면 시설 부지가 아니어서 청구할 수 없다. -/
def MayRequestPurchase (w : World) : Prop :=
  w.facilityInForce = some true ∧ TenYearsIdle w ∧ w.isDae = some true ∧ w.ownsLand = some true ∧ RightAddressee w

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

/-- 관리청에 무상으로 귀속되는 공공시설을 설치하려는 자라서 소유·동의 요건을 묻지 않는다
(법 제86조 제7항 제3호, 시행령 제96조 제4항 제3호).
국토계획법 제2조 제13호가 이름을 든 공공시설(도로ㆍ공원ㆍ철도ㆍ수도)을 도시계획시설사업으로 새로 설치하면
제99조ㆍ제65조에 따라 관리청에 무상귀속된다. 시행령이 정하는 나머지 공공시설은 옮기지 않았다.
`applicant`가 이미 분류된 값이라면, 이것은 그 분류(`freeReversion`)를 시설의 종류라는 사실에서 푼 것이다.
따라서 이런 자를 `applicant = some .priv`(각 호 어디에도 들지 않는 민간)로 적어서는 안 된다. -/
def RatioNotRequired (w : World) : Prop :=
  w.law = some .land ∧
    (w.facility = some .road ∨ w.facility = some .park ∨ w.facility = some .railway ∨ w.facility = some .water)

/-- 시행자 지정의 소유·동의 요건을 갖췄다(또는 묻지 않는다). -/
def DesignationReqMet (w : World) : Prop :=
  w.law = some .land ∧ (RatioExempt w ∨ (ShareOk w ∧ ConsentOk w))

/-- 민간인데 소유 또는 동의 요건을 갖추지 못했다. 둘 가운데 하나만 못 갖춰도 흠이다. -/
def DesignationDefect (w : World) : Prop :=
  w.law = some .land ∧ w.applicant = some .priv ∧ (ShareShort w ∨ ConsentShort w)

/-- 시행자 지정 처분이 당연무효다.
[법리] 소유·동의 요건의 흠결은 특별한 사정이 없으면 중대하다(2016두35120). 명백성은 `desigClear`로 받는다.
그 밖의 무효 사유는 `desigVoidOther`다.
지정이 무효임을 확인하는 판결이 확정됐으면 무효다. 그 판결은 제3자에게도 효력이 있다
(행정소송법 제38조 제1항이 준용하는 제29조 제1항). -/
def DesignationVoid (w : World) : Prop :=
  (DesignationDefect w ∧ ¬ w.desigSpecial ∧ w.desigClear) ∨ w.desigVoidOther ∨ w.desigVoidJudgment = some true

/-- 그 사람이 사업시행자다: 행정청이 스스로 시행하거나(제86조 제1항~제4항) 지정을 받았다(제5항).
[법리] 지정이 당연무효면 시행자가 아니다(2020다280890). 사업 부지의 소유권을 넘겨받은 것만으로는 시행자 지위가 넘어오지 않는다(2024두49933). -/
def Implementer (w : World) : Prop :=
  w.selfExecuting = some true ∨ (w.designated = some true ∧ ¬ DesignationVoid w)

/-- 스스로 시행하는 행정청이거나 지정을 받았다. 지정이 당연무효인지는 묻지 않는다(약한 목표). -/
def Designated (w : World) : Prop := w.selfExecuting = some true ∨ w.designated = some true

/-- 시행자를 다른 사람으로 바꾸는 변경지정으로 종전 시행자의 지위가 넘어갔고 그 뒤 시행자를 다시 정하지 않았다.
[법리] 지정은 특정인에게 시행 권한을 주는 처분이고, 시행자 지위는 변경지정과 그 고시로 이전된다(2024두49933). -/
def StatusMovedAway (w : World) : Prop := w.movedToOther = some true ∧ w.laterRedesignation = some false

/-- 내세운 근거로 시행자 지위가 선다.
[법리] 별도의 (변경)지정 없이 시행자에게서 부지를 넘겨받은 것만으로는 지위를 승계하지 않는다(2024두49933).
승인에 따라 의제된 지정도 승인을 받은 시행자에게만 미치고 부지를 분양받은 자에게 승계되지 않는다(2015두39590 s18).
다른 근거가 있는지는 말하지 않는다. -/
def StatusByBasis (w : World) : Prop := w.statusBasis = some .ownDesignation ∧ ¬ DesignationVoid w

/-! ## 실시계획의 인가: 국토계획법 제88조, 옛 도시계획법 제25조 -/

/-- [법리] 1971. 1. 19. 전부개정(법률 제2291호) 뒤의 도시계획법에서 도로의 실시계획을 인가하려면 일반도로ㆍ보행자전용도로 등
일곱 가지 도로 가운데 하나를 설치한다는 시설결정(변경결정)이 앞서야 한다. 폭과 연장만 정한 결정으로는 부족하다(93누9927 s18). -/
def RoadKindMissing (w : World) : Prop :=
  w.law = some .old ∧ (∃ n, w.lawBefore = some n ∧ 2291 < n) ∧ w.facility = some .road ∧ w.roadKindDecided = some false

/-- [법리] 골프장의 시설결정은 일반인의 이용에 제공하는 체육시설(시설기준규칙 제99조)인 범위에서만 적법하고, 회원제 골프장은
운영방식에 달리 볼 특별한 사정이 없으면 여기에 들지 않는다(2012두12884 s18·s22, 2012두15784).
제99조가 적용되는 국토계획법에만 쓴다. -/
def MembersGolfUnfit (w : World) : Prop :=
  w.law = some .land ∧ w.golf = some .members ∧ ¬ w.golfSpecial

/-- 실시계획 인가에 위법이 있다.
* 시설의 결정·구조·설치 기준에 맞지 않는다(제88조 제3항).
* [법리] 시행기간 중 토지를 제3자에게 팔아 그 제3자가 시설을 설치하게 하는 내용이 들어 있다(2016두35120. 사인인 시행자).
* 그 밖의 위법 사유는 `planOtherDefect`다.
* [법리] 도로의 종류를 정한 시설결정이 앞서지 않았다(`RoadKindMissing`), 회원제 골프장을 설치한다(`MembersGolfUnfit`). -/
def PlanUnlawful (w : World) : Prop :=
  ¬ w.planFits ∨ (w.planOtherDefect ∨ RoadKindMissing w ∨ MembersGolfUnfit w) ∨
  (w.law = some .land ∧ (w.applicant = some .priv ∨ w.applicant = some .freeReversion ∨ w.applicant = some .donation) ∧
    w.thirdPartyBuild = some true)

/-- 회원제 골프장이라는 흠에 관한 약한 목표: 달리 볼 특별한 사정이 없는 한 실시계획 인가가 위법하다. -/
def UnlawfulUnlessSpecial (w : World) : Prop := ¬ w.golfSpecial → PlanUnlawful w

/-- 체육시설을 기반시설로 정한 국토계획법 제2조 제6호 (라)목이 그 결정ㆍ인가에 적용된다(근거 조항의 상실이라는 흠이 없다).
[법리] 헌법불합치결정(2008헌바166, 2011. 6. 30.)이 2012. 12. 31.까지 계속 적용을 명했으므로 그 시한 전의 시설결정과
실시계획인가에는 이 조항이 적용된다(2011두16124, 2012두15784). 시한은 적용 법률의 표기로 가른다: 법률 제10599호로
개정되기 전의 법이 적용된 처분은 시한 전의 것이다. -/
def SportsClauseApplies (w : World) : Prop :=
  w.law = some .land ∧ w.facility = some .sports ∧ ∃ n, w.lawBefore = some n ∧ n ≤ 10599

/-- 도로 신설을 이유로 한 환경영향평가의 대상이 아니다(옛 환경ㆍ교통ㆍ재해 등에 관한 영향평가법 시행령 별표 1 제1호 (마)목:
국토계획법에 따른 4㎞ 이상의 도로 신설. 비고 제1호: 규모는 인가를 받으려는 사업의 규모).
[법리] 시설결정의 도로를 나누어 시행해도 인가받는 실시계획의 길이로 정한다(2007두19317 s24~s26).
대통령령 제19317호(2006. 2. 3.) 개정 전의 문언만 옮겼다. 다른 사업 유형이나 지역에 따른 대상 여부는 말하지 않는다. -/
def RoadEiaNotDue (w : World) : Prop :=
  w.law = some .land ∧ (∃ d, w.planOn = some d ∧ d < 20060203) ∧ ∃ rs, w.planRoads = some rs ∧ rs.sum < 4000

/-- 옛 도시계획법에서 그 (변경)인가ㆍ허가를 한 행정청이 권한을 위임받은 시ㆍ도지사다(제10조 제1항, 시행령 제6조 제1항).
[법리] 건설부장관이 스스로 시행하는 사업 등 단서의 예외를 빼고는 실시계획인가ㆍ변경인가와 행정청 아닌 자에 대한 시행허가의
변경 권한이 시ㆍ도지사에게 위임돼 있다(93누24230 s10, 2003두9312 s22). -/
def ApproverCompetent (w : World) : Prop :=
  w.law = some .old ∧ w.approverOffice = some .governor ∧ ∃ o, w.implementerOffice = some o ∧ o ≠ .minister

/-- 실시계획 인가가 당연무효다.
[법리] 시행자 지정 또는 시설결정이 당연무효면 그것을 전제로 한 인가도 무효다(2016두35120, 2016두49938).
그 밖에는 인가 자체의 흠이 중대하고 명백해야 한다(2012두12884). -/
def PlanVoid (w : World) : Prop :=
  DesignationVoid w ∨ w.decisionVoid ∨ (w.planGrave ∧ w.planClear)

/-- 시설결정의 흠을 실시계획 인가의 위법 사유로 주장할 수 있다.
[법리] 두 처분은 독립된 처분이라 시설결정이 당연무효가 아니면 원칙적으로 흠이 승계되지 않는다(2016두49938, 2025두33478). -/
def DefectCarries (w : World) : Prop := w.decisionUnlawful ∧ (w.decisionVoid ∨ w.carryException)

/-! ## 수용: 국토계획법 제95조·제96조, 옛 도시계획법 제29조·제30조 -/

/-- 유효하게 쓸 수 있는 실시계획이 있다: 인가를 받았거나 인가가 필요 없고, 고시됐다(사업인정·고시로 본다). -/
def PlanInPlace (w : World) : Prop :=
  (w.planApproved = some true ∨ w.approvalExempt = some true) ∧ w.planNoticed = some true

/-- 시ㆍ도지사가 시행자라 실시계획의 인가가 따로 필요 없고(옛 도시계획법 제61조 제2항, 국토계획법 제88조 제2항),
그 작성ㆍ고시는 사무를 위임받은 행정청이 했다(옛 도시계획법 제98조 제2항). `PlanInPlace`와 달리 인가를 묻지 않는 까닭을
시행자의 지위에서 끌어낸다. -/
def PlanByOffice (w : World) : Prop :=
  (w.implementerOffice = some .minister ∨ w.implementerOffice = some .governor) ∧
    w.planNoticed = some true ∧ w.noticeDelegated = some true

/-- 인가ㆍ고시된 토지의 일부만 수용한다.
[법리] 시행자는 수용권을 설정받을 뿐 인가ㆍ고시에 포함된 토지를 모두 수용할 의무를 지지 않는다(97누2191 s9.
옛 도시계획법 제29조 제1항은 필요한 토지를 "수용할 수 있다"고 한다). 필요성 등 다른 요건은 말하지 않는다. -/
def PartTakingAllowed (w : World) : Prop :=
  PlanInPlace w ∧ ∃ a b, w.parcelDm2 = some a ∧ w.takenDm2 = some b ∧ b ≤ a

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

/-- [법리] 변경인가 고시의 흠이 토지세목(제6호)과 소유자ㆍ관계인(제7호)의 누락뿐이면 절차상의 위법으로 취소사유에 지나지 않고
당연무효가 아니다(87누1141: 토지세목의 누락, 90누9971 s16: 두 호의 누락). 빠뜨린 사항 전부를 알아야 선다. -/
def OmissionOnlyVoidable (w : World) : Prop :=
  w.law = some .old ∧ ∃ os, w.omittedItems = some os ∧ os ≠ [] ∧ ∀ i ∈ os, i = .landSchedule ∨ i = .owners

/-- 기간이 끝난 뒤의 변경인가가 고시사항의 누락 말고는 고시를 갖췄고, 재결신청이 그 새 기간 안에 있었다.
새 인가로서의 요건(`reapprovalMeets`)을 고시사항의 사실에서 푼 것이다. 그 밖의 인가 요건은 말하지 않는다. -/
def TimelyByRenewal (w : World) : Prop :=
  OmissionOnlyVoidable w ∧ ∃ n e a, w.reapprovedOn = some n ∧ w.reapprovedEnd = some e ∧ w.appliedOn = some a ∧
    n ≤ a ∧ a ≤ e

/-- 재결신청이 늦었다: 당초 인가가 실효했고 새 인가로 볼 변경인가도 없다. -/
def AppliedLate (w : World) : Prop := PlanExpired w ∧ ¬ Renewed w

/-- 재결신청이 시행기간 안에 있었다. -/
def AppliedInTime (w : World) : Prop :=
  (∃ e a, w.periodEnd = some e ∧ w.appliedOn = some a ∧ a ≤ e) ∨ w.appliedInPeriod = some true ∨ Renewed w

/-- 수용할 수 없는 사유가 있다. `asOf`는 재결신청일이다. 시설결정이 실효했거나 실시계획이 폐지·실효했으면 수용할 수 없다. -/
def TakingBarred (w : World) : Prop :=
  PlanVoid w ∨ AppliedLate w ∨ w.planNoticed = some false ∨
  (w.selfExecuting = some false ∧ w.designated = some false) ∨
  Lapsed w ∨ (∃ t, w.asOf = some t ∧ (PlanLapsedAt w t ∨ ∃ a, w.planAbolishedOn = some a ∧ a ≤ t))

/-- 수용의 본문 요건을 갖췄다. 막는 사유(`TakingBarred`)가 없다는 것까지 말하지는 않는다.
`Target`의 네 갈래는 모두 제95조 제1항 각 호에 있다. 건축물은 토지나 정착물과 따로 수용할 수 있다(2005두9583). -/
def TakingReqMet (w : World) : Prop :=
  Designated w ∧ PlanInPlace w ∧ (∃ x, w.target = some x) ∧ w.needed

/-! ## 개발행위허가 대상: 국토계획법 제56조, 시행령 제51조·제53조, 옛 도시계획법 제4조·제46조 -/

/-- 토지의 형질변경이다. [법리] 형상을 사실상 변경하고 원상회복이 어려운 상태에 있어야 한다
(93도403, 94도3209. 국토계획법 시행령 제51조에 대해서도 같다: 2012두28926). -/
def LandformChange (w : World) : Prop := w.shapeChanged = some true ∧ w.hardToRestore

/-- 허가를 받아야 하는 토지분할이다(시행령 제51조 제1항 제5호 각 목). -/
def SplitInScope (w : World) : Prop :=
  (∃ z, w.zone = some z ∧ (z = .green ∨ z = .management ∨ z = .agriForest ∨ z = .natureReserve) ∧
    w.otherPermit = some false) ∨ w.belowMinLot = some true ∨
  (w.narrowSplit = some true ∧ w.otherPermit = some false)

/-- 허가를 받아야 하는 적치다(제56조 제1항 제5호, 시행령 제51조 제1항 제6호). -/
def StackInScope (w : World) : Prop :=
  (∃ z, w.zone = some z ∧ (z = .green ∨ z = .management ∨ z = .natureReserve)) ∧
    w.stackedMonth = some true ∧ w.insideFence = some false

/-- 허가 대상 행위의 본문에 든다. 옛 도시계획법은 도시계획구역 안의 행위여야 한다.
옛 법의 분할은 판결이 인용한 기준(92누15949, 96누7519)대로 건축법 등의 기준에 미달하는 분할이고,
건축·공작물·토석채취·적치는 원문을 확인하지 못해 `oldActCovered`로 받는다. 예외(`PermitExempt`)가 없다는 것까지 말하지는 않는다. -/
def InPermitScope (w : World) : Prop :=
  (w.law = some .land ∨ (w.law = some .old ∧ w.inPlanArea = some true)) ∧
  (match w.act with
   | some .build => w.law = some .land ∨ w.oldActCovered
   | some .structure_ => w.law = some .land ∨ w.oldActCovered
   | some .landform => LandformChange w
   | some .quarry => w.law = some .land ∨ w.oldActCovered
   | some .split => (w.law = some .land ∧ SplitInScope w) ∨ (w.law = some .old ∧ w.belowMinLot = some true)
   | some .stack => (w.law = some .land ∧ StackInScope w) ∨ (w.law = some .old ∧ w.oldActCovered)
   | none => False)

/-- 경작을 위한 형질변경으로 허가가 필요 없다. -/
def FarmingExempt (w : World) : Prop :=
  w.act = some .landform ∧ w.forFarming = some true ∧ w.farmingProper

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
않는다. [법리] 형질변경에서는 이미 관계 법령의 인허가를 받은 사람도 포함한다(2012두28926). -/
def Grandfathered (w : World) : Prop :=
  w.law = some .land ∧ w.outsideOldArea = some true ∧
    (w.underwayIn2003 = some true ∨ (w.act = some .landform ∧ w.licensedBy2003 = some true))

/-- [법리] 옛 도시계획법에서는 확정판결에 따른 토지분할에 허가가 필요 없다(92누15949, 96누7519).
두 판결이 말한 시기에만 둔다. 국토계획법에서는 확정판결이 허가를 대신하지 못한다(2013두1621). -/
def JudgmentSplit (w : World) : Prop :=
  w.law = some .old ∧ w.act = some .split ∧ w.byJudgment = some true ∧
    (w.splitRegime = some .before199207 ∨ w.splitRegime = some .from199504)

/-- 허가를 받지 않아도 되는 사유가 있다: 도시계획사업에 의한 행위(제56조 제1항 단서), 경작, 응급조치(제4항 제1호),
기존 대지의 굴착, 부칙 제18조, 옛 법의 확정판결 분할,
50센티미터 이내의 절토·성토, 건축물이 있는 대지의 분할(제56조 제1항 제4호 괄호). 나머지 예외는 `otherExempt`로 받는다.
따라서 `¬ PermitExempt w`는 나머지 예외에도 들지 않는다는 인정이 있어야 선다. -/
def PermitExempt (w : World) : Prop :=
  w.byPlanProject = some true ∨ FarmingExempt w ∨ w.emergency = some true ∨
  LotExempt w ∨ MinorCut w ∨ Grandfathered w ∨ JudgmentSplit w ∨
  (w.law = some .land ∧ w.act = some .split ∧ w.lotWithBuilding = some true) ∨ w.otherExempt = some true

/-- 허가가 필요한 행위를 허가 없이 했다. -/
def Unpermitted (w : World) : Prop := InPermitScope w ∧ w.permitted = some false

/-! ## 일반 정리 -/

/-- 실시계획이 폐지·실효한 적이 없고 20년의 실효일도 오지 않았으면 효력을 잃지 않는다. -/
theorem not_lapsed_of_not_due (w : World) {d t : Date} (hd : w.decidedOn = some d) (ht : w.asOf = some t)
    (h : ∀ x, x ≤ t → ¬ FacilityDue w d x) : ¬ Lapsed w := by
  rintro (⟨d', t', h1, h2, h3, _⟩ | ⟨d', t', x, h1, h2, hx, _, h3⟩)
  · rw [hd] at h1; rw [ht] at h2; cases h1; cases h2; exact h _ (Nat.le_refl _) h3
  · rw [hd] at h1; rw [ht] at h2; cases h1; cases h2
    rcases h3 with h3 | ⟨_, h3⟩
    · exact h _ hx h3
    · exact h _ (Nat.le_refl _) h3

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
  underOldNulp := none
  startedInTime := none
  tenYearsIdle := none
  isDae := none
  ownsLand := none
  facilityInForce := none
  requestedOn := none
  toMayor := none
  otherDutyFixed := none
  toDutyHolder := none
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
  splitRegime := none
  narrowSplit := none
  otherExempt := none
  stackedMonth := none
  insideFence := none
  permitted := none
  desigSpecial := False
  desigClear := False
  desigVoidOther := False
  planOtherDefect := False
  carryException := False
  countFirstDay := False
  transFrom2019 := False
  planFits := False
  planGrave := False
  planClear := False
  decisionVoid := False
  decisionUnlawful := False
  needed := False
  reapprovalMeets := False
  oldActCovered := False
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
  ⟨{ World.base with decidedOn := some 19710407, asOf := some 20200701, underOldNulp := some false,
                     startedInTime := some false },
   { World.base with decidedOn := some 19710407, asOf := some 20200701, underOldNulp := some false,
                     startedInTime := some true },
   rfl, rfl, Or.inl ⟨_, _, rfl, rfl, Or.inl ⟨rfl, Or.inl (by simp [LapseDue])⟩, rfl⟩, rfl, rfl,
   by simp [Lapsed, LapsedIdle, LapsedByPlan, PlanLastDay, World.base]⟩
/- 옛 국토이용관리법상 시설: 1995년에 고시됐어도 2020. 7. 1.에는 실효하지 않고 2023. 1. 2.에는 실효해 있다. -/
example : ¬ FacilityDue { World.base with underOldNulp := some true } 19950101 20200701 := by
  simp [FacilityDue, YearsPassed, addYears, World.base]
example : FacilityDue { World.base with underOldNulp := some true } 19950101 20230102 :=
  Or.inr ⟨rfl, Or.inl (by simp [YearsPassed, addYears])⟩
/- 5년이 지난 뒤의 늦은 재결신청은 실시계획의 실효를 막지 못한다. -/
example : PlanLapsedAt { World.base with
    decidedOn := some 19900101, planOn := some 20190701, planNoticedOn := some 20190701,
    planDeemed := some false, securedAll := some false, securedTwoThirds := some false,
    appliedOn := some 20260101 } 20260601 :=
  ⟨20250101, ⟨_, _, _, 20200101, rfl, rfl, rfl, by decide, rfl, rfl, Or.inr ⟨id, by decide⟩, by decide,
    Or.inr ⟨_, rfl, by decide⟩⟩, by decide⟩
/- 다른 사유로 무효인 지정을 받은 자는 시행자가 아니다. -/
example (w : World) (h1 : w.selfExecuting = some false) (h2 : w.desigVoidOther) : ¬ Implementer w := by
  simp [Implementer, DesignationVoid, h1, h2]
/- 실효한 시설결정에 터 잡은 수용은 막힌다. -/
example (w : World) (h : Lapsed w) : TakingBarred w := by simp [TakingBarred, h]
/- 다른 예외에 드는지 모르면 `¬ PermitExempt`가 서지 않는다. -/
example : ∃ w : World, w.byPlanProject = some false ∧ w.emergency = some false ∧ PermitExempt w :=
  ⟨{ World.base with byPlanProject := some false, emergency := some false, otherExempt := some true },
   rfl, rfl, by simp [PermitExempt]⟩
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
  ⟨{ World.base with law := some .old, act := some .stack, inPlanArea := some true, oldActCovered := True },
   { World.base with law := some .old, act := some .stack, inPlanArea := some true },
   rfl, rfl, rfl, by simp [InPermitScope], by simp [InPermitScope, World.base]⟩
/- 2027-01 규칙의 반례. 시설이 유원지처럼 이름을 든 공공시설이 아니면 소유·동의 요건을 면한다고 하지 않는다. -/
example : ¬ RatioNotRequired { World.base with law := some .land, facility := some .other } := by
  simp [RatioNotRequired]
/- 무효확인판결이 확정된 지정으로는 시행자가 아니다. 판결이 없으면 이 규칙으로 무효가 나오지 않는다. -/
example (w : World) (h1 : w.selfExecuting = some false) (h2 : w.desigVoidJudgment = some true) : ¬ Implementer w := by
  simp [Implementer, DesignationVoid, h1, h2]
example : ¬ DesignationVoid { World.base with desigVoidJudgment := some false } := by
  simp [DesignationVoid, DesignationDefect, World.base]
/- 도로의 종류를 정한 결정이 있으면 `RoadKindMissing`이 아니고, 1971년 전부개정 전의 법에서도 아니다. -/
example : ¬ RoadKindMissing { World.base with
    law := some .old, lawBefore := some 4427, facility := some .road,
    roadKindDecided := some true } := by simp [RoadKindMissing]
example : ¬ RoadKindMissing { World.base with
    law := some .old, lawBefore := some 2291, facility := some .road,
    roadKindDecided := some false } := by simp [RoadKindMissing]
/- 대중제 골프장, 특별한 사정이 있는 회원제 골프장은 여기서 위법하다고 하지 않는다. -/
example : ¬ PlanUnlawful { World.base with law := some .land, golf := some .public_, planFits := True } := by
  simp [PlanUnlawful, RoadKindMissing, MembersGolfUnfit, World.base]
example : ¬ PlanUnlawful { World.base with law := some .land, golf := some .members, golfSpecial := True, planFits := True } := by
  simp [PlanUnlawful, RoadKindMissing, MembersGolfUnfit, World.base]
/- 시한 뒤의 법이 적용된 처분에는 잠정적용을 말하지 않는다. -/
example : ¬ SportsClauseApplies { World.base with law := some .land, facility := some .sports, lawBefore := some 11579 } := by
  simp [SportsClauseApplies]
/- 4㎞ 이상이면 대상이 아니라고 하지 않는다. -/
example : ¬ RoadEiaNotDue { World.base with law := some .land, planOn := some 20051125, planRoads := some [4306] } := by
  simp [RoadEiaNotDue]
/- 구청장이 한 인가, 건설부장관이 시행하는 사업에는 위임을 말하지 않는다. -/
example : ¬ ApproverCompetent { World.base with
    law := some .old, approverOffice := some .district,
    implementerOffice := some .nonAgency } := by simp [ApproverCompetent]
example : ¬ ApproverCompetent { World.base with
    law := some .old, approverOffice := some .governor,
    implementerOffice := some .minister } := by simp [ApproverCompetent]
/- 시장·군수가 시행자이면 인가가 필요 없다고 하지 않는다. -/
example : ¬ PlanByOffice { World.base with
    implementerOffice := some .mayor, planNoticed := some true,
    noticeDelegated := some true } := by simp [PlanByOffice]
/- 시행기간 같은 본질적 고시사항이 빠졌거나 무엇이 빠졌는지 모르면 취소사유뿐이라고 하지 않는다. -/
example : ¬ OmissionOnlyVoidable { World.base with law := some .old, omittedItems := some [.main, .owners] } := by
  simp [OmissionOnlyVoidable]
example : ¬ OmissionOnlyVoidable { World.base with law := some .old } := by simp [OmissionOnlyVoidable, World.base]
/- 변경인가 전이나 새 기간 뒤의 신청은 `TimelyByRenewal`이 아니다. -/
example : ¬ TimelyByRenewal { World.base with
    law := some .old, omittedItems := some [.owners],
    reapprovedOn := some 19880420, reapprovedEnd := some 19880930, appliedOn := some 19881001 } := by
  simp [TimelyByRenewal]
/- 변경지정 뒤 다시 지정됐으면 종전 시행자의 지위가 넘어갔다고 하지 않는다. -/
example : ¬ StatusMovedAway { World.base with movedToOther := some true, laterRedesignation := some true } := by
  simp [StatusMovedAway]
/- 부지를 산 사람도 자기 앞으로 지정을 받았으면 지위가 선다. -/
example : StatusByBasis { World.base with statusBasis := some .ownDesignation } := by
  simp [StatusByBasis, DesignationVoid, DesignationDefect, World.base]
end Boundary

end VJK.Admin.UrbanPlan

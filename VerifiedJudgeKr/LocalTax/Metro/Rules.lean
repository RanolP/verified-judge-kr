import VerifiedJudgeKr.Basic

/-!
# 대도시 내 법인의 부동산 취득 중과 (명제 규칙)

구 지방세법 제138조 제1항 제3호·제4호(등록세, 1977. 1. 1.~2010. 12. 31.), 구 지방세법 제112조 제3항(취득세,
본점·주사무소 사업용 부동산과 공장 신·증설), 지방세법 제13조 제1항·제2항(취득세, 2011. 1. 1.~)과
구 시행령 제101조·제102조, 시행령 제25조·제26조·제27조를 옮긴다.

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/지방세법/…/index.tsv`와
`docs/metro13/rules.json`에, 개정 이력은 `docs/metro13/versions.md`에 있다. 각 정의 옆에 조문 번호와
개정 공포번호·시행일을 적는다. 2027-01 강도 점검에서 쓴 조문(구 법 제138조, 구 시행령 제101조·제102조 등)은
legalize-kr 이력의 옛 판과 대조했고, 나머지는 버전표와 판결문이 인용한 조문 문장으로 확인했다(`docs/metro13/rules_notes.md`).

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것. 날짜, 소재지, 세목, 처분의 근거 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드와 `docs/metro13/rules.json`의 `evaluative` 목록):
   "직접 그 업무에 사용", "관계되어 취득", "정당한 사유"처럼 원자 사실로 풀지 못한 판단.
   판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓸 수 있다.
3. **법령 규칙**(이 파일의 `def`): 조문을 옮긴 명제. 판례 법리에서 온 요건은 `[법리]`로 표시하고
   출처 판결을 `docs/metro13/rules.json`의 `doctrines`에 적는다.

판례 파일(`LocalTax/Metro/Cases/`)은 `Findings w`(인정사실)와 `Assessments w`(판단 전제)에서 `Heavy w`,
`¬ Heavy w`, `Excepted w` 등을 증명한다. 사람 검토 전이다.
-/

namespace VJK.LocalTax.Metro

/-! ## 원자 사실의 어휘 -/

/-- 중과된 세목. -/
inductive Tax
  /-- 등록세(구 지방세법 제138조, 2010. 12. 31.까지). -/
  | registration
  /-- 취득세(구 지방세법 제112조 제3항, 지방세법 제13조). -/
  | acquisition
  deriving Repr, DecidableEq

/-- 처분이 근거로 삼은 중과 사유(처분서·판결문에 적힌 근거 조항). -/
inductive Basis
  /-- 대도시 안 법인 설립·지점 설치·전입에 따른(또는 그 이후의) 부동산등기·취득:
  구 제138조 제1항 제3호, 제13조 제2항 제1호. -/
  | metroCorp
  /-- 본점·주사무소의 사업용 부동산 취득: 구 제112조 제3항, 제13조 제1항 전단. -/
  | headOffice
  /-- 공장의 신설·증설: 구 제138조 제1항 제4호, 구 제112조 제3항, 제13조 제1항 후단·제2항 제2호. -/
  | factory
  deriving Repr, DecidableEq

/-- 처분이 중과의 계기로 본 일. -/
inductive EventKind
  /-- 법인 설립(설립등기). -/
  | establishment
  /-- 이미 설립등기된 법인의 주식·지분을 인수한 일(휴면법인 인수가 문제된 경우). -/
  | takeover
  /-- 지점·분사무소의 설치. -/
  | branch
  /-- 본점·주사무소·지점·분사무소의 전입(이전). -/
  | relocation
  deriving Repr, DecidableEq

/-- 소재지. 판결문이 적은 시·도를 이 다섯 가지로 옮긴다. `capital`은 수도권정비계획법상 과밀억제권역
(1994. 4. 30. 전에는 구 시행령 제79조의6의 수도권)에 드는 서울 밖의 시·군(인천, 고양, 성남, 부천, 수원, 의정부 등)이다.
그 시·군이 권역에 드는지는 수도권정비계획법 시행령 별표의 열거로 정해지며 이 저장소에는 그 표가 없다.
판결문이 "대도시 내인 ○○시", "과밀억제권역인 ○○시"라고 적은 경우에 `capital`로 옮긴다. -/
inductive Place
  | seoul
  | capital
  | busan
  | daegu
  /-- 위 어디에도 들지 않는 곳. -/
  | outside
  deriving Repr, DecidableEq

/-- "당해 대도시"를 가르는 번호. [법리] 과밀억제권역에 속하는 도시들은 하나의 대도시다(2001두10974). -/
def Place.area : Place → Nat
  | .seoul => 1
  | .capital => 1
  | .busan => 2
  | .daegu => 3
  | .outside => 0

/-- 휴면법인의 사유(구 시행령 제102조 제9항, 시행령 제27조 제1항 각 호). -/
inductive DormantGround
  /-- 1호: 상법에 따라 해산한 법인. -/
  | dissolved
  /-- 2호: 상법에 따라 해산한 것으로 보는 법인. -/
  | deemedDissolved
  /-- 3호: 부가가치세법 시행령에 따라 폐업한 법인. -/
  | closed
  /-- 4호: 인수일 이전 1년 이내에 계속등기를 한 해산법인·해산간주법인. -/
  | continuedWithin1y
  /-- 5호: 인수일 이전 1년 이내에 다시 사업자등록을 한 폐업법인. -/
  | reRegisteredWithin1y
  /-- 6호: 인수일 이전 2년 이상 사업 실적이 없고 인수일 전후 1년 이내에 임원의 100분의 50 이상을 교체한 법인. -/
  | idleAndOfficersReplaced
  deriving Repr, DecidableEq

/-- 등기한 공장을 얻은 모양(구 시행규칙 제47조 제7호·제8호). 판결문이 양수한 것을 적은 문장에서만 옮긴다. -/
inductive FactoryOrigin
  /-- 종전부터 스스로 운영하던 자기 공장이다. -/
  | own
  /-- 남이 운영하던 기존 공장의 토지·건축물·생산설비를 모두 포괄적으로 양수했다(매매·경락 등). -/
  | whole
  /-- 남이 운영하던 기존 공장을 그 법인을 흡수합병하여 승계했다. -/
  | merger
  /-- 남이 운영하던 기존 공장 가운데 일부(예: 기계설비)를 빼고 양수했다. -/
  | part
  deriving Repr, DecidableEq

/-- 외자도입법에 따른 외국인투자기업의 인가·등록 상태(구 시행령 제101조 제3호). -/
inductive ForeignStatus
  /-- 제12조의 등록까지 마쳤다. -/
  | registered
  /-- 제7조 제1항의 투자인가를 받았으나 등록은 하지 않았다. -/
  | approvedOnly
  deriving Repr, DecidableEq

/-- 부동산을 취득한 목적 또는 취득한 뒤 실제로 쓴 용도. 판결문이 사실로 적은 것만 옮긴다. "직접 그 업무에 사용", "고정재산적
부동산" 같은 평가 문장에서 옮기지 않는다. -/
inductive UsePurpose
  /-- 그 법인의 본점·지점·사무소의 사무실로 썼다(쓰려고 취득했다). -/
  | ownOffice
  /-- 소속 임직원의 사택·주거용. -/
  | staffHousing
  /-- 목적사업인 부동산임대업의 임대 목적물. -/
  | leaseBusiness
  /-- 일부는 그 법인의 사무소로 쓰고 나머지는 목적사업인 임대업으로 임대했다. -/
  | officeAndLease
  /-- 건물(아파트·상가 등)을 지어 완공하면 분양받은 사람에게 양도하려고 취득했다(지은 건물의 보존등기 포함). -/
  | buildAndSell
  /-- 취득한 그날 남에게 팔았다. -/
  | resoldAtOnce
  /-- 자기가 빌려준 돈의 담보권을 실행해 경락취득했다. -/
  | loanRecovery
  deriving Repr, DecidableEq

/-- 그 부동산과 처분이 계기로 본 설립·설치 사이에 관하여 판결문이 적은 사실. "관련성이 있다/없다"는 결론 문장에서 옮기지 않는다. -/
inductive AcqLink
  /-- 계기가 된 지점·사무소가 그 부동산의 전부나 일부를 쓴다. 쟁점은 그 쓰는 부분이다. -/
  | usedByBranch
  /-- 설립된 그 법인이 자기 업무·목적사업에서 취득했다. -/
  | corpBusiness
  /-- 분양, 다른 지점의 사옥, 본점 사무실처럼 그 지점의 설치와 다른 목적으로 취득했고, 그 지점을 두게 된 사정은 취득한 뒤에 생겼다. -/
  | otherPurpose
  deriving Repr, DecidableEq

/-- 처분이 지점·분사무소로 본 곳의 운영 모습. "지점에 해당한다/해당하지 않는다"는 결론 문장에서 옮기지 않는다. -/
inductive OfficeFacts
  /-- 법원이 그 법인이 '지점'을 설치한 사실을 그 이름 그대로 인정했다. -/
  | opened
  /-- 본점 밖의 곳에 부서·임직원을 두고 법인의 업무를 처리하는 사무소를 두었다. -/
  | staffed
  /-- 그곳에 인적·물적 영업설비를 갖추어 영업한 사실을 인정했다. -/
  | equipped
  /-- 운영을 남에게 맡겼으나 법인이 업무감독권·지시권을 가지거나 핵심 거래를 직접 하고, 수입금과 운영실적을 보고받는다. -/
  | supervised
  /-- 운영을 맡은 자가 전적으로 책임지고 경영하며, 법인은 계약상 관여할 수 없고 실제로 관여한 흔적도 없다. -/
  | handsOff
  /-- 직원은 있으나 전산·경리·연구처럼 내부 업무만 하고 대외적 거래업무를 하지 않는다. -/
  | internalOnly
  deriving Repr, DecidableEq

/-- 그 부동산에서 하는 영업의 종류. 판결문이 적은 사업 내용이나 허가의 근거법에서 옮긴다. -/
inductive Industry
  /-- 관계 법률이 사회간접자본시설·사회기반시설로 든 시설(가스공급시설, 영화상영관 등)을 운영하는 사업. -/
  | infraOperation
  /-- 유통산업발전법 제2조 제1호의 농산물·공산품 등 도매·소매. -/
  | distribution
  /-- 도·소매업진흥법에 따른 허가를 받은 도·소매업(대규모소매점 등). -/
  | retailLicensed
  /-- 관광사업법·관광진흥법의 관광호텔업. -/
  | hotel
  /-- 시장법의 시장. -/
  | market
  deriving Repr, DecidableEq

/-- 그 부동산을 그 업종에 쓰는 모습. -/
inductive UseMode
  /-- 법인이 그 부동산에서 그 업종의 영업을 스스로 한다. -/
  | selfRun
  /-- 그 업종을 하기 위한 사무실로 쓴다. -/
  | officeOf
  /-- 그 업종의 매장으로 쓰는 건물의 일부를 판매시설 등의 용도로 남에게 임대했다. -/
  | storeLease
  /-- 관광호텔의 부대시설(나이트클럽·사우나 등)로 관광진흥법에 따른 사업계획(변경)승인을 받은 시설이다. -/
  | hotelAnnex
  deriving Repr, DecidableEq

/-- 본점 건물에서 문제된 부분의 용도. -/
inductive HqUse
  /-- 은행 본점의 영업장·유통업체의 매장과 그 부대시설. -/
  | salesFloor
  /-- 본점 부서 가운데 일부가 들어가 본점 업무의 일부를 처리하는 사무실. -/
  | department
  deriving Repr, DecidableEq

/-- 한 쟁점(부동산등기·취득 하나와 처분이 계기로 본 일 하나)의 세계.
값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다. -/
structure World where
  -- 조문 버전을 정하는 사실
  -- 판결문이 "구 지방세법(… 법률 제n호로 개정되기 전의 것)"이라고 적은 n. 표기가 없으면 none.
  lawBefore : Option Nat
  -- 판결문이 "구 지방세법 시행령(… 대통령령 제n호로 개정되기 전의 것)"이라고 적은 n.
  decreeBefore : Option Nat
  -- 판결문이 적용 시행령을 "대통령령 제n호(로 개정된 것)"이라고 적은 n.
  decreeAsOf : Option Nat
  -- 과세
  tax : Tax
  basis : Basis
  -- 부동산등기일.
  regDate : Option Date
  -- 부동산 취득일. 판결문이 취득일을 따로 적지 않았으면 none.
  acqDate : Option Date
  -- 부동산 소재지.
  propPlace : Option Place
  -- 부동산이 산업단지(구 공업단지) 안에 있다.
  inComplex : Bool
  -- 처분이 계기로 본 일(설립·인수·설치·전입)
  eventKind : EventKind
  -- 설립등기일, 주식·지분 인수일, 지점·분사무소 설치일, 전입일.
  eventDate : Option Date
  -- 설립·설치한 곳, 전입해 온 곳.
  eventPlace : Option Place
  -- 전입 전에 본점·지점 등이 있던 곳. 지점 갈래에서는 `branchIsMovedHq`가 some true일 때 종전 본점이 있던 곳.
  fromPlace : Option Place
  -- 법원이 본점·지점 등을 옮긴 사실을 인정했다(some true) / 옮겼다고 인정하지 않았다(some false).
  -- 등기부와 달리 "실질적으로 전입했다"는 판단은 여기에 넣지 않고 deFactoMove로 받는다.
  moved : Option Bool
  -- 그 사무소·사업장이 법인세법·부가가치세법·소득세법에 따라 등록된 사업장이다.
  -- 등록을 마쳤다고 볼 증거가 없다고 했으면 some false.
  branchRegistered : Option Bool
  -- 처분이 지점 설치로 본 곳이 따로 둔 지점이 아니라 옮겨 온 본점 자체다(some true: 지점설치등기는 형식이고 종전
  -- 본점을 폐쇄해 본점의 인적·물적 설비를 그곳으로 옮겼다) / 본점 이전이 아니라고 했다(some false).
  -- 판결문이 이를 말하지 않으면 none.
  branchIsMovedHq : Option Bool
  -- 인수된 법인의 인수 당시 상태(해산, 해산 간주, 폐업, 계속등기, 사업자 재등록, 사업 실적 없음과 임원 교체).
  -- 판결문이 그 상태를 사실로 적은 문장에서만 옮긴다. "휴면법인에 해당한다"는 결론 문장에서 옮기지 않는다.
  dormantGround : Option DormantGround
  -- 본점용 건축물
  -- 본점·주사무소용 건축물을 신축 또는 증축하는 경우의 취득이다(그 부속토지 포함. 기존 건축물의 승계취득이면 some false).
  newBuild : Option Bool
  -- 중과 제외 업종의 직접 사용 기한
  -- 그 업종이 등록된 주택건설사업이다(그 사업에 쓰려고 취득했다. 기한 3년).
  housing : Bool
  -- 그 부동산이 주택단지의 복리시설인데 주택건설 관련 법규가 필수시설로 규정한 것이 아니다.
  optionalWelfare : Bool
  -- 법원이 그날까지 그 부동산을 사용하지 않았다(주택건설은 착공하지 않았다)고 인정한 날.
  -- 어떤 사용이 "직접 사용"에 해당하는지를 따져야 하는 경우에는 여기에 넣지 않고 `NotUsedInTime`을 판단 전제로 받는다.
  unusedUntil : Option Date
  -- 합병
  mergerDate : Option Date
  -- 납세의무자 법인이 대도시 안에서 설립된 날.
  ownIncDate : Option Date
  -- 합병 상대 법인이 대도시 안에서 설립된 날.
  otherIncDate : Option Date
  -- 평가적 원시 술어
  -- [평가] 법인(지점 등)이 직접 그 업무·사업에 사용하기 위하여 취득했다(구 시행령 제102조 제2항, 1985. 8. 25.까지).
  -- [법리] 업무수행에 필요한 사무소·공장·창고 등으로 계속적·고정적으로 쓰이는 고정재산적 부동산(79누73, 80누98, 82누42, 85누630).
  ownUse : Prop
  -- [평가] 본점·주사무소·지점·분사무소의 용도로 직접 사용하기 위하여 취득했다(구 시행령 제102조 제2항 2009. 5. 21.~, 시행령 제27조 제3항 전단).
  officeUse : Prop
  -- [평가][법리] 그 부동산이 당해 법인(본점) 또는 당해 지점 등의 설립·설치·전입과 관계되어(관련하여) 취득되었다(2003두7620, 2005두6546, 2005두4205).
  related : Prop
  -- [평가] 인적·물적 설비를 갖추고 계속하여 사무 또는 사업이 행해지는 장소다(구 시행규칙 제55조의2, 시행규칙 제6조).
  -- [법리] 인적 설비는 당해 법인의 지휘·감독 아래 인원이 상주하는 것을 뜻한다(2008두18496, 2014두4023).
  branchSubstance : Prop
  -- [평가] 사업자등록이 없어도 사무소·사업장이 되는 곳이다: 세법상 비과세 또는 과세면제대상 사업장
  -- (구 시행규칙 제55조의2 괄호. 96누10539), 현행 시행규칙 제6조의 "등록대상 사업장".
  regExcused : Prop
  -- [평가][법리] 종전부터 있던 다른 법인의 사무소를 소속만 바꾸어 그대로 유지·존속시킨 것이다(89누466).
  continuedExisting : Prop
  -- [평가][법리] 등기부상 소재지와 달리 실질적으로 본점·주사무소가 옮겨 왔다(2006두2503).
  deFactoMove : Prop
  -- [평가] 서울에서 부산·대구로 옮긴 것이 구 시행령 제102조 제4항의 전입 제외
  -- (대통령령 제11751호~제14753호 전, 1985. 8. 26.~1995. 8. 20. 서울→부산·대구 본점 전입. 1991년부터는 서울 설립 후 2년 경과 법인)에
  -- 걸리지 않는 전입이다. 그 조문의 글자를 확인하지 못해 규칙으로 풀지 않았다.
  seoulExitEntry : Prop
  -- [평가] 그 업종이 대도시 중과 제외 업종(구 시행령 제101조 제1항, 시행령 제26조 제1항 각 호)이다.
  exemptIndustry : Prop
  -- [평가] 그 부동산을 그 업종에 직접 사용한다(직접 사용할 목적으로 취득했다).
  -- [법리] 법인이 그 부동산에서 그 업종을 직접 영위해야 하고 임대하면 해당하지 않는다(2000두7803).
  directUse : Prop
  -- [평가] 기한 안에 직접 사용하지 못한 데 정당한 사유가 있다(구 시행령 제101조 제2항, 제13조 제3항 제1호 가목).
  justCause : Prop
  -- [평가] 채권을 보전하거나 행사할 목적으로 한 등기·취득이다(구 시행령 제102조 제2항 괄호, 시행령 제27조 제3항 괄호).
  -- [법리] 담보를 취득하려는 등기, 변제받는 방법으로 하는 등기, 담보권 실행 과정의 등기 등을 말한다(2008두15091).
  creditPurpose : Prop
  -- [평가][법리] 합병 과정에서(피합병법인의 본점·지점 자리에 둔 지점에 관계되어) 취득한 부동산의 등기다(2011두12726).
  fromMerger : Prop
  -- [평가] 본점·주사무소의 사무소로 쓰는 부동산 또는 그 부대시설용 부동산이다(구 시행령 제84조의2 제3항, 시행령 제25조).
  -- [법리] 본점 사무소에 함께 둔 영업장소와 그 부대시설은 해당하지 않는다(2000두222).
  hqOfficeUse : Prop
  -- [평가] 공장을 신설하거나 증설하기 위한(함에 따른) 취득·등기다.
  factoryNew : Prop
  -- 2027-01 규칙 추가. 기본값은 "모름"이다.
  -- 등기한 공장을 얻은 모양.
  factoryOrigin : Option FactoryOrigin := none
  -- 공장의 영업종류를 바꾸었다.
  factoryLineChanged : Option Bool := none
  -- 원고가 이미 공유하던 부동산을 분할하면서 한 등기다.
  coOwnerPartition : Option Bool := none
  -- 취득한 토지(교환이 있으면 그 토지로 이룬 한 택지)에 주택건설을 착공한 날.
  housingStart : Option Date := none
  -- 착공 전에 취득한 토지의 일부를 인접 토지와 서로 교환하고, 남은 토지와 교환받은 토지를 한 택지로 하여 착공했다
  -- (some true) / 취득한 토지에 그대로 착공했다(some false).
  housingSwap : Option Bool := none
  -- [평가] 그 교환이 그대로 착공하는 것이 토지의 효율적 이용에 적합하지 않아서 한 것이다(95누2395 s9).
  swapFit : Prop := False
  -- 외국인투자기업의 인가·등록 상태.
  foreignStatus : Option ForeignStatus := none
  -- 2027-01 강도 점검에서 더한 사실. 값이 있으면 아래 규칙이 평가 술어를 대신한다(값이 none이면 평가 술어를 판단 전제로 받는다).
  -- 취득 목적·용도(`OwnUse`).
  usePurpose : Option UsePurpose := none
  -- 취득과 설립·설치의 관계에 관한 사실(`Related`).
  acqLink : Option AcqLink := none
  -- 처분이 지점으로 본 곳의 운영 모습(`Substance`).
  officeFacts : Option OfficeFacts := none
  -- 옮겨 왔다는 본점의 종전 자리에 (옮기기 전에) 인적·물적 영업설비가 있었고 그것을 새 자리로 옮겼다(some true) /
  -- 종전 자리에는 처음부터 설비가 없었다(some false).
  oldHqEquipped : Option Bool := none
  -- 옮겼다는 날 뒤에도 종전 본점 사무실을 계속 임차해 사업장으로 썼다.
  oldHqKept : Option Bool := none
  -- 처분이 지점 설치로 본 곳이 이미 있던 지점을 옮긴 곳이다(지점이전 절차와 이전등기). 종전 위치는 `fromPlace`.
  branchMoved : Option Bool := none
  -- 그 지점을 처음 설치한 날.
  branchFirstDate : Option Date := none
  -- 다른 법인의 영업(권리의무)을 넘겨받으면서 그 법인이 이미 그곳에 두고 있던 사무소를 그대로 자기 지점으로 유지했고,
  -- 문제된 부동산은 그때 함께 넘겨받은 그 사무소의 부동산이다.
  officeTakenOver : Option Bool := none
  -- 영업의 종류(`ExemptIndustry`)와 쓰는 모습(`DirectUse`).
  industry : Option Industry := none
  useMode : Option UseMode := none
  -- 법인이 스스로 그 부동산 전부에서 그 업종을 영위하기 시작한 날.
  usedFrom : Option Date := none
  -- 본점 건물에서 문제된 부분의 용도(`HqOfficeUse`).
  hqUse : Option HqUse := none
  -- 흡수합병을 하면서 소멸한 법인의 종전 본점·지점 자리에 존속법인의 지점을 두었고, 문제된 부동산은 그 지점의 영업에 쓰던 것이다.
  mergerBranch : Option Bool := none

/-! ## 조문 버전

판결문에 "제n호로 개정되기 전의 것" 표기가 있으면 그 공포번호로, 그리고 납세의무 성립일로 버전을 고른다.
납세의무 성립일은 등록세는 부동산등기일, 취득세는 취득일이다(각 개정 부칙의 일반 적용례. `versions.md` §6, §7).
[법리] 설립 등 이후의 부동산등기는 그 등기 때 중과 요건이 충족되어 납세의무가 성립하고, 세율도 그때 법령에 따른다
(2003두7620). 선고일은 쓰지 않는다. -/

/-- 납세의무 성립일(버전을 고르는 날). -/
def taxDate (w : World) : Option Date :=
  match w.tax with
  | .registration => w.regDate
  | .acquisition => w.acqDate

/-- 판결문 표기상 시행령이 개정 `n`(대통령령 공포번호)을 포함한다(표기가 없으면 날짜 조건만 본다). -/
def decreeHas (w : World) (n : Nat) : Prop :=
  match w.decreeBefore with
  | some b => n < b
  | none => True

/-- 판결문 표기상 시행령이 개정 `n` 전의 것이다. -/
def decreeLacks (w : World) (n : Nat) : Prop :=
  match w.decreeBefore with
  | some b => b ≤ n
  | none => False

def lawHas (w : World) (n : Nat) : Prop :=
  match w.lawBefore with
  | some b => n < b
  | none => True

def lawLacks (w : World) (n : Nat) : Prop :=
  match w.lawBefore with
  | some b => b ≤ n
  | none => False

/-- 시행령 개정 `n`(시행일 `d`)이 적용된다: 표기상 포함하고, 납세의무 성립일이 시행일 이후이거나
판결문이 적용 시행령을 그 개정 이후의 것으로 적었다. -/
def On (w : World) (n : Nat) (d : Date) : Prop :=
  decreeHas w n ∧ ((∃ t, taxDate w = some t ∧ d ≤ t) ∨ (∃ a, w.decreeAsOf = some a ∧ n ≤ a))

/-- 시행령 개정 `n`(시행일 `d`)이 적용되지 않는다. -/
def Off (w : World) (n : Nat) (d : Date) : Prop :=
  decreeLacks w n ∨ (∃ t, taxDate w = some t ∧ t < d)

/-- 시행령 개정 `n`(시행일 `d`)을 포함하는 판이다. 날짜가 없어도 판결문이 "제b호로 개정되기 전의 것"이라고 적었고 `b`가 `n`보다
뒤이면 그 표기가 가리키는 판(제b호 직전의 판)은 개정 `n`을 포함한다. -/
def DecreeFrom (w : World) (n : Nat) (d : Date) : Prop :=
  On w n d ∨ ∃ b, w.decreeBefore = some b ∧ n < b

/-- 법률 개정 `n`(시행일 `d`)이 적용된다. -/
def LawOn (w : World) (n : Nat) (d : Date) : Prop :=
  lawHas w n ∧ ∃ t, taxDate w = some t ∧ d ≤ t

/-- 법률 개정 `n`(시행일 `d`)이 적용되지 않는다. -/
def LawOff (w : World) (n : Nat) (d : Date) : Prop :=
  lawLacks w n ∨ (∃ t, taxDate w = some t ∧ t < d)

/-- 지방세법 제13조 제2항 체계다(법률 제10221호 전부개정·제10416호, 2011. 1. 1. 이후 취득분. 부칙 제5조).
2010. 12. 31.까지 설립 등에 따른 부동산 중과는 등록세(구 제138조)뿐이었으므로 세목으로 가른다. -/
def NewRegime (w : World) : Prop := w.basis = .metroCorp ∧ w.tax = .acquisition

/-- 구 지방세법 제138조 제1항 제3호 체계다(등록세). -/
def OldRegime (w : World) : Prop := w.basis = .metroCorp ∧ w.tax = .registration

/-! ## 평가 술어를 사실에서 끌어내는 규칙 (2027-01 강도 점검)

판결문이 사실을 적은 경우에는 규칙이 답을 정하고, 적지 않은 경우(`none`)에만 평가 술어를 판단 전제로 받는다. -/

/-- 그 용도의 취득이 구 시행령 제102조 제2항의 "직접 그 업무에 사용하기 위하여"(~1981. 12. 31.), "사업용에 각각 공하기 위하여"
(대통령령 제10663호, 1982. 1. 1.~), "그 사업에 사용하기 위하여"(제11399호, 1984. 4. 6.~1985. 8. 25.)에 든다.
* 사무소: [법리 fixed_asset_use] 업무수행에 필요한 사무소·공장·창고 등으로 계속적·고정적으로 쓰이는 고정재산적 부동산(84누214, 82누132, 85누658).
* 임직원 사택: [법리 staff_housing] 84누214, 83누357, 84누3.
* 임대업의 임대 목적물: [법리 lease_property_use] 82누498, 82누132, 84누687, 83누596.
* 지어서 분양할 부동산: [법리 sale_business_use] 1982. 1. 1.~1984. 4. 5.의 "사업용"에는 든다(84누66). 그 전에는 들지 않는다(`ResaleFree`).
  그 뒤의 문언("그 사업에 사용하기 위하여")에서는 평가 술어로 받는다.
* 취득한 날 되판 부동산: 계속적·고정적으로 쓰이지 않으므로 1981. 12. 31.까지는 들지 않는다. 그 뒤에는 평가 술어로 받는다.
* 담보권 실행으로 경락받은 부동산: [법리 loan_recovery] 1985. 8. 25.까지 들지 않는다(82누418, 85누630, 87누191 s17).
  "비업무용 토지를 포함한다"고 한 1982. 1. 1.~1984. 4. 5.에는 판결이 없어 평가 술어로 받는다. -/
def UseQualifies (w : World) : UsePurpose → Prop
  | .ownOffice | .staffHousing | .leaseBusiness | .officeAndLease => True
  | .buildAndSell => On w 10663 19820101 ∧ (Off w 11399 19840406 ∨ w.ownUse)
  | .resoldAtOnce => On w 10663 19820101 ∧ w.ownUse
  | .loanRecovery => On w 10663 19820101 ∧ Off w 11399 19840406 ∧ w.ownUse

/-- 직접 그 업무·사업에 쓰려고 취득했다. 용도 사실이 없으면 평가 술어로 받는다.
[법리 main_use_land] 건물 일부만 업무에 쓰는 대지는 그 면적이 근소하고 건물의 주된 사용목적이 그 용도에 있지 않으면 이에 들지 않는다
(82누293 s15). 면적이 얼마부터 근소한지는 정해져 있지 않아 규칙으로 옮기지 않았다. -/
@[simp] def OwnUse (w : World) : Prop :=
  match w.usePurpose with
  | some p => UseQualifies w p
  | none => w.ownUse

/-- 당해 법인 또는 당해 지점 등의 설립·설치와 관계되어(관련하여) 취득했다.
* [법리 branch_used_part] 지점을 설치한 뒤 취득한 부동산 가운데 그 지점이 쓰는 부분은 든다(98두1673, 2003두7620).
* [법리 corp_own_acquisition] 설립된 법인이 자기 업무에서 취득한 부동산은 용도를 묻지 않고 든다(95누14855, 87누191, 구 시행령 제102조 제2항).
  계기가 설립일 때만 쓴다.
* [법리 other_purpose_acquisition] 설치와 다른 목적으로 취득한 부동산을 그 뒤에 생긴 사정으로 지점으로 쓰게 된 경우는 들지 않는다
  (87누556, 99두1618, 97누9253). 취득할 때 전부를 지점으로 쓸 뜻이 있어야 하는 것은 아니므로, 지점을 두게 된 사정이 취득 뒤에 생겼다는 사실까지 있어야 한다. -/
@[simp] def Related (w : World) : Prop :=
  match w.acqLink with
  | some .usedByBranch => w.eventKind = .branch
  | some .corpBusiness => w.eventKind = .establishment
  | some .otherPurpose => False
  | none => w.related

/-- 사무소·사업장을 부령으로 정하기(대통령령 제11399호, 1984. 4. 6.) 전에 등기와 설치가 모두 끝났다. -/
def BeforeOfficeRule (w : World) : Prop :=
  Off w 11399 19840406 ∧ ∀ e, w.eventDate = some e → e < 19840406

/-- 인적·물적 설비를 갖추고 계속하여 사무 또는 사업이 행해지는 장소다(지점의 실질).
* 1984. 4. 6. 전에는 "지점 또는 분사무소의 설치"에 정의 규정이 없어, 지점을 설치했다고 인정한 사실이 있으면 그 문언에 든다.
* [법리 branch_office_meaning] 사업소·출장소 등 명칭에 관계없이 법인의 업무를 처리하기 위해 본점 이외에 따로 둔 사무소다(84누687, 87누881).
* [법리 branch_staff] 인적 설비는 당해 법인의 지휘·감독 아래 인원이 상주하는 것이다. 고용형식은 묻지 않는다(2005두13469, 98두2737, 2008두18496).
  그래서 법인이 관여할 수 없고 관여하지도 않은 사업장은 그 법인의 지점이 아니다(2014두4023).
* [법리 branch_outward] 대외적 거래와 관련 없는 내부 업무만 하는 곳은 지점이 아니다(92누10029). -/
@[simp] def Substance (w : World) : Prop :=
  match w.officeFacts with
  | some .opened => BeforeOfficeRule w
  | some .staffed | some .equipped | some .supervised => True
  | some .handsOff | some .internalOnly => False
  | none => w.branchSubstance

/-- 등기부와 달리 실질적으로 본점이 옮겨 왔다.
[법리 hq_move_requires_closing] 종전 본점을 폐쇄하고 그 인적·물적 설비를 철수해 옮긴 경우라야 한다(98두11786). 옮겼다는 날 뒤에도
종전 본점 사무실을 사업장으로 계속 썼으면 옮긴 것이 아니다. -/
@[simp] def DeFactoMove (w : World) : Prop :=
  match w.oldHqKept with
  | some true => False
  | _ => w.deFactoMove

/-- [법리 continued_office] 다른 법인의 영업을 넘겨받으면서 그 법인이 두고 있던 사무소를 소속만 바꾸어 자기 지점으로 유지하고, 그 사무소의
부동산을 함께 취득한 것은 새로운 지점 설치가 아니다(89누466, 92누12742). 합병 뒤에 그와 무관하게 다른 부동산을 취득한 경우에는
미치지 않는다(2003두6566). 설립 후 5년 이내의 취득에도 미치지 않는다(2005두13162). -/
@[simp] def ContinuedOffice (w : World) : Prop :=
  match w.officeTakenOver with
  | some b => b = true
  | none => w.continuedExisting

/-- 그 영업이 중과 제외 업종으로 열거되어 있다(구 시행령 제101조 제1항, 시행령 제26조 제1항).
* 사회간접자본시설사업·사회기반시설사업: 제3호, 대통령령 제15211호(1997. 1. 1.)~, 제26조 제1항 제1호. [법리 infra_operation] 시설의 신설·증설·개량뿐
  아니라 운영도 든다(2005두166. 1998. 12. 31. 뒤의 법률은 "운영"을 문언에 둔다). [법리 infra_no_procedure] 민간투자법의 방식과 절차로 시행했는지는
  묻지 않는다(2013두19844).
* 유통산업: 제26조 제1항 제6호.
* 도·소매업진흥법의 규정에 의한 도·소매업: 제8호, 대통령령 제13033호(1990. 6. 29.)~제14041호(1994. 1. 1.) 전. 그 앞뒤의 문언은 달라 옮기지 않았다.
* 관광호텔업: 제7호, 대통령령 제9702호(1980. 1. 1.)~제12573호(1989. 1. 1.) 전.
* 시장법의 시장: 제8호, 대통령령 제9702호(1980. 1. 1.)~. -/
def IndustryListed (w : World) : Industry → Prop
  | .infraOperation => NewRegime w ∨ DecreeFrom w 15211 19970101
  | .distribution => NewRegime w
  | .retailLicensed => DecreeFrom w 13033 19900629 ∧ Off w 14041 19940101
  | .hotel => DecreeFrom w 9702 19800101 ∧ Off w 12573 19890101
  | .market => DecreeFrom w 9702 19800101 ∧ Off w 12447 19880507

@[simp] def ExemptIndustry (w : World) : Prop :=
  match w.industry with
  | some i => IndustryListed w i
  | none => w.exemptIndustry

/-- 그 업종에 직접 사용한다.
* 스스로 그 업종의 영업을 한다: 문언 그대로다.
* [법리 exempt_business_facility] 그 업종의 업무수행에 필요한 시설물로 계속적·고정적으로 쓰이면 되고 주된 영업장소에 가까이 있을 것은 요하지 않는다
  (93누15113). 그 업종의 사무실이 이에 든다(2005두166).
* [법리 store_lease] 유통산업의 매장 일부를 임대한 부분도 직접 사용하는 것으로 본다(법 제13조 제4항, 시행령 제26조 제4항 제2호).
  대규모점포에 한하지 않는다(2019두39918).
* [법리 hotel_annex] 관광호텔의 부대시설로 사업계획승인을 받은 나이트클럽·사우나도 관광호텔업에 쓰는 것이다(97누7851). -/
@[simp] def DirectUse (w : World) : Prop :=
  match w.useMode with
  | some .selfRun | some .officeOf => True
  | some .storeLease => NewRegime w ∧ w.industry = some .distribution
  | some .hotelAnnex => w.industry = some .hotel
  | none => w.directUse

/-- 본점·주사무소의 사무소로 쓰는 부동산(또는 그 부대시설용 부동산)이다.
* [법리 hq_business_place] 본점 사무소에 함께 둔 영업장소와 그 부대시설은 들지 않는다(2000두222).
* [법리 hq_department] 본점이 권역 밖에 있어도 본점 부서의 업무 일부를 처리하는 사무소는 든다(93누17690). -/
@[simp] def HqOfficeUse (w : World) : Prop :=
  match w.hqUse with
  | some .salesFloor => False
  | some .department => True
  | none => w.hqOfficeUse

/-- 합병 과정에서 취득한 부동산의 등기다([법리 merger_branch] 2011두12726). -/
@[simp] def FromMerger (w : World) : Prop :=
  match w.mergerBranch with
  | some b => b = true
  | none => w.fromMerger

/-! ## 대도시의 범위

구 시행령 제79조의6·제102조 제1항, 구 법 제138조 제1항 단서(법률 제6312호, 2001. 1. 1.), 법 제13조 제2항 단서.
1977~1986년 제138조의 "대도시"를 정한 조문은 확인하지 못했다(`versions.md` §8-1). -/

/-- 그 소재지가 대도시다. 서울은 언제나, 서울 밖 수도권(과밀억제권역)은 1979. 1. 1.(대통령령 제9274호)부터,
부산·대구는 1995. 8. 20.(대통령령 제14753호 시행 전)까지다. -/
def InMetro (w : World) : Place → Prop
  | .seoul => True
  | .capital => NewRegime w ∨ On w 9274 19790101
  | .busan | .daegu => ¬ NewRegime w ∧ Off w 14753 19950821
  | .outside => False

/-! ## 설립·설치·전입: 구 법 제138조 제1항 제3호, 법 제13조 제2항 제1호 -/

/-- 휴면법인 인수를 설립에 포함한다(법률 제9924호, 2010. 1. 1. 시행. 부칙 제2조: 시행 후 납세의무 성립분부터). -/
def DormantOn (w : World) : Prop := NewRegime w ∨ LawOn w 9924 20100101

/-- 휴면법인 인수를 설립으로 보는 규정이 없다. -/
def DormantOff (w : World) : Prop := OldRegime w ∧ LawOff w 9924 20100101

/-- 지점·분사무소다(구 시행령 제102조 제2항·구 시행규칙 제55조의2, 시행규칙 제6조).
인적·물적 설비를 갖추고 계속하여 사무·사업이 행해지는 장소이고,
[법리] 형식적 요건으로 세법상 사업자등록을 마친 사업장이어야 하고, 비과세·과세면제대상 사업장은 예외다
(2005두6546, 96누10539). 현행 시행규칙 제6조는 "등록대상 사업장"이라고 한다(개정일은 확인하지 못했다).
등록이 없어도 되는 경우는 평가 술어 `regExcused`로 받는다.
사무소·사업장을 부령으로 정한 것은 대통령령 제11399호(1984. 4. 6.)부터이고, 구 시행규칙 제55조의2는 내무부령 제414호(1984. 5. 12.)로 신설되었다.
납세의무는 등기와 설치가 모두 있어야 성립하므로(91누10619) 등기일과 설치일이 모두 그 전일 때만 등록 요건을 뺀다. -/
def BranchOk (w : World) : Prop :=
  Substance w ∧ (w.branchRegistered = some true ∨ w.regExcused ∨ BeforeOfficeRule w)

/-- 수도권에서 서울 밖 지역에서 서울로 전입한 것을 대도시 내로의 전입으로 본다
(구 시행령 제102조 제2항 괄호: 대통령령 제9702호, 1980. 1. 1.~ / 시행령 제27조 제3항 괄호 / 법 제13조 제2항 제1호 괄호). -/
def DeemedSeoulEntry (w : World) : Prop :=
  w.eventKind = .relocation ∧ w.fromPlace = some .capital ∧ w.eventPlace = some .seoul

/-- 전입의 경로가 요건에 맞는다.
[법리] 전입은 당해 대도시 밖에서 당해 대도시 안으로 옮기는 것이다(구 시행령 제102조 제4항. 84누238, 85누1).
[법리] 과밀억제권역 안 도시 사이의 이전은 원칙적으로 전입이 아니다(2001두10974).
옮겨 오기 전의 곳이 그때 대도시가 아니었으면(예: 1979. 1. 1. 전의 서울 밖 수도권) 대도시 밖에서의 전입이다.
서울에서 부산·대구로의 본점 전입은 대통령령 제11751호~제14753호(1985. 8. 26.~1995. 8. 20.)에서 빠진다
(구 시행령 제102조 제4항 괄호. 제13190호, 1991. 1. 1.부터는 서울에서 설립 후 2년이 지난 법인만 빠진다). 전입 갈래는 그 기간의 그 경로를 평가 술어 `seoulExitEntry`가 있어야만
전입으로 끌어낸다. -/
def RouteOk (w : World) : Prop :=
  ∃ f p, w.fromPlace = some f ∧ w.eventPlace = some p ∧ InMetro w p ∧
    (((¬ InMetro w f ∨ f.area ≠ p.area) ∧
        (f ≠ .seoul ∨ p = .seoul ∨ Off w 11751 19850826 ∨ w.seoulExitEntry)) ∨
     (f = .capital ∧ p = .seoul ∧ (NewRegime w ∨ On w 9702 19800101)))

/-- 옮겨 온 본점의 종전 위치 `f`와 새 위치 `p`가 같은 대도시다. 대도시 밖에서 온 것은 여기에 들지 않는다.
서울 밖 수도권에서 서울로 옮긴 것은 대통령령 제9702호(1980. 1. 1.)부터 대도시 내로의 전입으로 보므로
(구 시행령 제102조 제2항 괄호, 법 제13조 제2항 제1호) 같은 대도시 안 이전이 아니다. -/
def SameMetroMove (w : World) (f p : Place) : Prop :=
  InMetro w f ∧ f.area = p.area ∧ ¬ (f = .capital ∧ p = .seoul ∧ (NewRegime w ∨ On w 9702 19800101))

/-- 대통령령 제11751호(1985. 8. 26.)~제14753호 시행 전(1995. 8. 20.)에 본점이 다른 대도시에서 옮겨 왔다.
이 기간의 옮겨 온 본점은 지점 설치로 중과를 세우지 않는다. 본점은 지점이 아니므로, 그 이전이 중과되는지는
전입 갈래(구 시행령 제102조 제4항)의 문제다. 제4항 괄호가 전입에서 빼는 것은 서울에서 부산·대구로 옮긴
경우뿐이다(제13190호, 1991. 1. 1.부터는 서울에서 설립 후 2년이 지난 법인). -/
def OtherMetroMove (w : World) (f p : Place) : Prop :=
  InMetro w f ∧ f.area ≠ p.area ∧ On w 11751 19850826 ∧ Off w 14753 19950821

/-- 지점으로 본 곳이 옮겨 온 본점이고, 그 이전이 지점 설치로 세울 수 없는 것이다:
같은 대도시 안 이전이거나([법리 moved_hq_not_branch] 89누7207, 98두11786), 1985. 8. 26.~1995. 8. 20.에 다른 대도시에서 옮겨 온 것이다
(구 시행령 제102조 제4항의 문제).
[법리 hq_move_requires_closing] 종전 본점의 설비를 철수해 옮긴 것이어야 하므로 종전 본점에 설비가 처음부터 없었으면 이에 들지 않는다(98두11786). -/
def MovedHqNotBranch (w : World) : Prop :=
  w.branchIsMovedHq = some true ∧ w.oldHqEquipped ≠ some false ∧
    ∃ f p, w.fromPlace = some f ∧ w.eventPlace = some p ∧ (SameMetroMove w f p ∨ OtherMetroMove w f p)

/-- 지점 설치로 본 곳이 같은 대도시 안에서 옮긴 기존 지점이고, 부동산은 그 지점을 처음 설치한 때부터 5년이 지나 취득했다.
[법리 moved_branch] 대도시 안에 설치된 지점이 동일성을 유지한 채 옮겨지고 처음 설치된 때부터 5년이 지난 뒤 그 이전에 따른 부동산을 취득한
때에는 중과하지 않는다(90누127, 85누636). -/
def MovedBranchNotNew (w : World) : Prop :=
  w.branchMoved = some true ∧
    (∃ f p, w.fromPlace = some f ∧ w.eventPlace = some p ∧ SameMetroMove w f p) ∧
    ∃ d a, w.branchFirstDate = some d ∧ w.acqDate = some a ∧ d + 50000 < a

/-- 처분이 계기로 본 일이 법 제138조 제1항 제3호(제13조 제2항 제1호)의 설립·설치·전입이다.
[법리 establishment_registration] 법인의 설립은 설립등기에 의한 설립이고, 폐업 상태 법인의 주식을 사서 임원·상호·목적을 바꾼 것은
(2010. 1. 1. 휴면법인 규정 전에는) 설립이 아니다(2007두26629, 2008두14067, 2008두4534). -/
def TriggerMet (w : World) : Prop :=
  match w.eventKind with
  /- 설립등기에 의한 설립이다. -/
  | .establishment => ∃ p, w.eventPlace = some p ∧ InMetro w p
  /- 휴면법인 인수(2010. 1. 1.~). 그 전에는 주식 인수와 임원·상호·목적 변경을 설립으로 볼 수 없다(2007두26629). -/
  | .takeover => DormantOn w ∧ (∃ g, w.dormantGround = some g) ∧ ∃ p, w.eventPlace = some p ∧ InMetro w p
  /- [법리] 지점·분사무소는 본점 이외에 따로 설치한 사업소다(84누687). 같은 대도시에 본점을 둔 법인이 지점설치등기를
  했어도 사실상 본점을 그곳으로 옮긴 것이면 지점 설치가 아니다(89누7207, 98두11786). -/
  | .branch => (∃ p, w.eventPlace = some p ∧ InMetro w p) ∧ BranchOk w ∧ ¬ MovedHqNotBranch w ∧ ¬ MovedBranchNotNew w
  /- [법리] 실질적인 본점 전입도 전입이다(2006두2503). -/
  | .relocation => RouteOk w ∧ (w.moved = some true ∨ DeFactoMove w)

/-! ## 부동산의 소재지 -/

/-- 부동산이 대도시 안에 있다.
[법리] 서울 밖 과밀억제권역에서 서울로 옮겨 전입으로 간주되는 경우에는 부동산이 서울 안에 있어야 한다(2001두10974). -/
def PropOk (w : World) : Prop :=
  ∃ p, w.propPlace = some p ∧ InMetro w p ∧ (DeemedSeoulEntry w → p = .seoul)

/-! ## 중과 대상 등기·취득의 범위: 구 시행령 제102조 제2항, 시행령 제27조 제3항 -/

/-- 설립·설치·전입 이후 5년 이내에 취득했다. 날짜는 `YYYYMMDD`라서 5년은 50000이다.
창의 끝점은 취득일이다(구 시행령 제102조 제2항 "5년 이내에 취득하는", 시행령 제27조 제3항 "5년 이내에 하는 … 취득").
판결문에 취득일이 없고 등기일만 있으면 이 술어를 날짜로 끌어내지 않는다(등기일을 취득일로 갈음하지 않는다).
판결문이 "5년 이내에 취득"이라고만 했으면 이 술어를 판단 전제로 받는다. -/
def Within5y (w : World) : Prop :=
  ∃ e a, w.eventDate = some e ∧ w.acqDate = some a ∧ e ≤ a ∧ a ≤ e + 50000

/-- 설립·설치·전입 이후 5년이 지나 취득했다. -/
def Over5y (w : World) : Prop :=
  ∃ e a, w.eventDate = some e ∧ w.acqDate = some a ∧ e + 50000 < a

/-- 설립·설치·전입 이후에 등기했다(대통령령 제8697호 전의 "그 설립·설치·전입 이후의 부동산등기". 기간 제한이 없었다). -/
def AfterEvent (w : World) : Prop :=
  ∃ e r, w.eventDate = some e ∧ w.regDate = some r ∧ e ≤ r

/-- 설립·설치·전입 이전에 취득했다. -/
def BeforeEvent (w : World) : Prop :=
  ∃ e a, w.eventDate = some e ∧ w.acqDate = some a ∧ a < e

/-- 설립 등 이전 취득분에서 시행령 개정 `n`(시행일 `d`)이 적용된다.
[법리] 부동산등기를 먼저 마치고 그 뒤에 지점 등이 설치되면 설치 때 비로소 과세요건이 충족되어 납세의무가 성립한다(91누10619).
그래서 등기일과 설립·설치·전입일 가운데 늦은 날이 시행일 이후이면 적용된다. -/
def OnB (w : World) (n : Nat) (d : Date) : Prop :=
  On w n d ∨ (decreeHas w n ∧ ∃ e, w.eventDate = some e ∧ d ≤ e)

/-- 설립 등 이전 취득분에서 시행령 개정 `n`(시행일 `d`)이 적용되지 않는다(등기일과 설립·설치·전입일이 모두 시행일 전이다). -/
def OffB (w : World) (n : Nat) (d : Date) : Prop :=
  decreeLacks w n ∨ ((∃ t, taxDate w = some t ∧ t < d) ∧ ∃ e, w.eventDate = some e ∧ e < d)

/-- "그 설립·설치·전입 이후의 부동산등기(취득)"의 범위.
* 제13조 제2항 체계(시행령 제27조 제3항 후단): 5년 이내에 하는 모든 부동산 취득.
  [법리] 5년 이내에 취득했다는 요건만 갖추면 용도를 묻지 않는다(2012두13511).
* 구 시행령 제102조 제2항 후단, 대통령령 제11751호(1985. 8. 26.)~: 5년 이내에 취득하는 업무용·비업무용,
  사업용·비사업용을 불문한 일체의 부동산등기.
  [법리] 당해 법인(본점) 또는 당해 지점 등과 관계되어 취득하는 부동산등기를 뜻한다(2003두7620).
* 대통령령 제8697호(1977. 9. 20.)~제11751호 전: 5년 이내의 취득등기로서 사업용에 공하기(그 사업에 사용하기) 위한 것
  (제10663호 1982. 1. 1.~, 제11399호 1984. 4. 6.~). 1977. 9. 20.~1981. 12. 31. 문언에는 용도 요건이 없으나
  [법리] 설립 등의 전후를 막론하고 법인의 업무수행에 쓰이는 부동산의 취득등기다(84누3, 80누98, 82누42).
* 대통령령 제8697호 전(1977. 1. 1.~9. 19.): 직접 그 업무에 사용하기 위하여 취득한 부동산등기로서 설립 등 이후의 등기
  (5년 제한 없음. 79누73). -/
def AfterScope (w : World) : Prop :=
  (NewRegime w ∧ Within5y w) ∨
  (OldRegime w ∧ On w 11751 19850826 ∧ Within5y w ∧ Related w) ∨
  (OldRegime w ∧ Off w 11751 19850826 ∧ On w 8697 19770920 ∧ Within5y w ∧ OwnUse w) ∨
  (OldRegime w ∧ Off w 8697 19770920 ∧ AfterEvent w ∧ OwnUse w)

/-- "설립·설치·전입에 따른 부동산등기(취득)"의 범위(설립 등 이전 취득분).
* 제13조 제2항 체계(시행령 제27조 제3항 전단)와 대통령령 제21498호(2009. 5. 21.)~: 본점·주사무소·지점·분사무소의
  용도로 직접 사용하기 위한 취득.
* 대통령령 제11399호(1984. 4. 6.)~제21498호 전: 이전에 취득하는 일체의 부동산등기.
  [법리] 그 설립·설치·전입과 관련하여 그 이전에 취득하는 부동산의 등기를 뜻한다(2005두6546, 2005두4205).
* 대통령령 제11399호 전: 직접 그 업무에 사용하기 위하여 이전에 취득하는 등기(제10663호 1982. 1. 1.~는 문언에서
  용도 요건이 빠졌으나 [법리] 전후를 막론하고 업무수행에 쓰이는 부동산의 취득등기다. 84누3).
* 버전은 등기일과 설립·설치·전입일 가운데 늦은 날로 고른다(`OnB`, `OffB`. 91누10619). -/
def BeforeScope (w : World) : Prop :=
  BeforeEvent w ∧
    ((NewRegime w ∧ w.officeUse) ∨
     (OldRegime w ∧ OnB w 21498 20090521 ∧ w.officeUse) ∨
     (OldRegime w ∧ OffB w 21498 20090521 ∧ OnB w 11399 19840406 ∧ Related w) ∨
     (OldRegime w ∧ OffB w 11399 19840406 ∧ OwnUse w))

/-- 중과 대상 등기·취득의 범위에 든다. -/
def Scope (w : World) : Prop := AfterScope w ∨ BeforeScope w

/-! ## 본문 요건 -/

/-- 구 법 제138조 제1항 제3호, 법 제13조 제2항 제1호의 본문 요건. -/
def CorpHeavy (w : World) : Prop := TriggerMet w ∧ PropOk w ∧ Scope w

/-- 구 법 제112조 제3항(법률 제4415호, 1992. 1. 1.~), 법 제13조 제1항 전단: 과밀억제권역 안 본점·주사무소의 사업용 부동산.
법률 제5615호(1999. 1. 1.)부터는 본점용 건축물을 신축·증축하는 경우와 그 부속토지에 한한다.
[법리] 신축·증축이면 같은 권역 안에서 본점을 옮기려는 취득이어도 해당한다(2012두6551).
1992~1994년의 권역(이전촉진권역·제한정비권역)은 `Place`로 가르지 못해 서울·수도권으로 근사한다. -/
def HeadOfficeHeavy (w : World) : Prop :=
  w.tax = .acquisition ∧ LawOn w 4415 19920101 ∧
    (w.propPlace = some .seoul ∨ w.propPlace = some .capital) ∧ HqOfficeUse w ∧
    (LawOff w 5615 19990101 ∨ w.newBuild = some true)

/-- 공장의 신설·증설에 따른 등기·취득(구 법 제138조 제1항 제4호, 구 법 제112조 제3항, 법 제13조 제1항 후단·제2항 제2호).
공장의 범위(부령)와 유치지역·공업지역 제외는 옮기지 않았다. -/
def FactoryHeavy (w : World) : Prop :=
  (∃ p, w.propPlace = some p ∧ InMetro w p) ∧ w.factoryNew

/-- 중과의 본문 요건을 갖췄다. 단서·제외(`Excepted`)는 여기에 넣지 않는다.
단서가 없다는 것은 판결문에 문장이 없는 한 전제할 수 없기 때문이다. -/
def Heavy (w : World) : Prop :=
  match w.basis with
  | .metroCorp => CorpHeavy w
  | .headOffice => HeadOfficeHeavy w
  | .factory => FactoryHeavy w

/-! ## 단서와 제외 -/

/-- [법리] 주택건설사업의 '주택건설용 부동산'에는 주택과 주택단지 필수 복리시설이 들고, 그 밖의 복리시설은
사업승인을 받아 설치했어도 들지 않는다(97누7899). 그 판결이 해석한 구 시행령(대통령령 제14447호,
1994. 12. 23. 개정 전) 제101조 제1항 제5호에만 적용한다. 주택건설사업은 대통령령 제11399호(1984. 4. 6.)부터
그 호에 있다. -/
def OutsideHousingUse (w : World) : Prop :=
  ¬ decreeLacks w 11399 ∧ (∀ a, w.acqDate = some a → 19840406 ≤ a) ∧ Off w 14447 19941223 ∧ w.housing = true ∧ w.optionalWelfare = true

/-- 대도시 중과 제외 업종에 직접 사용하는 부동산이다(구 법 제138조 제1항 단서·구 시행령 제101조 제1항,
법 제13조 제2항 단서·시행령 제26조 제1항). -/
def ExemptUse (w : World) : Prop := ExemptIndustry w ∧ DirectUse w

/-- 유예기간의 기산일 `b`. 구 시행령 제101조 제2항은 등기일부터, 시행령 제26조 제3항은 취득일부터 센다.
[법리] 구 체계에서 부동산등기가 지점 설치보다 앞선 경우에는 직접 사용이 가능하게 되는 지점설치일부터 센다(93누22135). -/
def GraceStart (w : World) (b : Date) : Prop :=
  ∃ t, taxDate w = some t ∧
    ((OldRegime w ∧ w.eventKind = .branch ∧ w.eventDate = some b ∧ t < b) ∨
     (b = t ∧ ¬ (OldRegime w ∧ w.eventKind = .branch ∧ ∃ e, w.eventDate = some e ∧ t < e)))

/-- 기산일(`GraceStart`)부터 기한이 지날 때까지 그 업종에 직접 사용하지 않았다.
기한은 1년이고, 주택건설사업은 3년이다(구 시행령 제101조 제2항: 대통령령 제14041호 1994. 1. 1.~, 시행령 제26조 제3항).
1984. 4. 6.~1993. 12. 31.의 주택건설사업은 "취득 후 3년 이내 착공분"만 업종에 드는 구조여서(대통령령 제11399호)
이 규칙으로 끌어내지 않는다. -/
def NotUsedInTime (w : World) : Prop :=
  ∃ b u, GraceStart w b ∧ w.unusedUntil = some u ∧
    ((w.housing = false ∧ b + 10000 ≤ u) ∨
     (w.housing = true ∧ (NewRegime w ∨ On w 14041 19940101) ∧ b + 30000 ≤ u))

/-- 제외 업종 부동산을 정당한 사유 없이 기한 안에 직접 사용하지 않아 본문을 적용한다
(구 시행령 제101조 제2항: 대통령령 제10663호 1982. 1. 1.~, 구 법 제138조 제2항 제2호 가목, 법 제13조 제3항 제1호 가목).
2년 이상 직접 사용하지 않고 매각·겸용한 경우(2001. 1. 1.~)와 1년 이내 다른 용도 겸용은 옮기지 않았다. -/
def Recaptured (w : World) : Prop :=
  (NewRegime w ∨ On w 10663 19820101) ∧ NotUsedInTime w ∧ ¬ w.justCause

/-- 기산일부터 1년 이내에 법인이 스스로 그 업종에 쓰기 시작했다.
[법리 grace_from_branch] 등기가 지점 설치보다 앞서면 지점설치일부터 세고, 그 기간 안에 업종의 요건을 갖추면 된다(93누22135). -/
def UsedInTime (w : World) : Prop :=
  ∃ b s, GraceStart w b ∧ w.usedFrom = some s ∧ s ≤ b + 10000

/-- 추징 규정(법 제13조 제3항)을 적용할 때 임대한 매장도 직접 사용하는 것으로 본다(같은 조 제4항, 시행령 제26조 제4항 제2호. [법리 store_lease] 2019두39918). -/
def LeaseDeemed (w : World) : Prop :=
  NewRegime w ∧ w.industry = some .distribution ∧ w.useMode = some .storeLease

/-- 중과 제외 업종 단서가 적용된다: 그 업종에 직접 사용하고 추징 사유가 없다(기한 안에 쓰기 시작했거나 직접 사용으로 간주되는 경우 포함). -/
def Exempt (w : World) : Prop :=
  ExemptUse w ∧ (¬ Recaptured w ∨ UsedInTime w ∨ LeaseDeemed w) ∧ ¬ OutsideHousingUse w

/-- 채권을 보전하거나 행사할 목적의 등기·취득은 범위에서 뺀다(대통령령 제17052호, 2001. 1. 1.~. 시행령 제27조 제3항 괄호).
[법리] 구 시행령의 괄호는 전입 이후 5년 이내 취득분에도 미친다(2008두15091이 그렇게 읽었다). -/
def CreditExcluded (w : World) : Prop :=
  (NewRegime w ∨ On w 17052 20010101) ∧ w.creditPurpose

/-- 기존법인(대도시 안에서 설립 후 5년이 지난 법인)끼리의 합병이다(구 시행령 제102조 제7항, 시행령 제27조 제5항). -/
def BothOld (w : World) : Prop :=
  ∃ m a b, w.mergerDate = some m ∧ w.ownIncDate = some a ∧ w.otherIncDate = some b ∧
    a + 50000 < m ∧ b + 50000 < m

/-- 기존법인끼리의 합병은 중과 대상으로 보지 않는다(대통령령 제17447호, 2002. 1. 1.~).
[법리] 합병 과정에서 피합병법인의 종전 본점·지점 자리에 존속법인의 지점을 두고 그때부터 5년 이내에
그 지점에 관계되는 부동산을 취득해 등기하는 경우에도 적용된다(2011두12726).
기존법인과 5년 미경과 법인의 합병(자산비율 부분 제외)은 옮기지 않았다. -/
def MergerExcluded (w : World) : Prop :=
  (NewRegime w ∨ On w 17447 20020101) ∧ BothOld w ∧ FromMerger w

/-- 산업단지(구 공업단지) 안의 부동산은 대도시의 범위에서 뺀다(구 시행령 제102조 제1항·제79조의6 단서: 대통령령
제12028호 1987. 1. 1.~, 구 법 제138조 제1항 단서, 법 제13조 제1항 후단·제2항 단서).
본점·주사무소 사업용 부동산(구 법 제112조 제3항, 법 제13조 제1항 전단)의 과밀억제권역에는 이 제외가 없다.
1986. 12. 31.까지의 제138조에는 대도시를 정한 조문을 확인하지 못해 끌어내지 않는다. -/
def ComplexExcluded (w : World) : Prop :=
  w.inComplex = true ∧ w.basis ≠ .headOffice ∧ (NewRegime w ∨ On w 12028 19870101)

/-- 법령·판례가 정한 중과 제외 사유에 해당한다.
* 산업단지(구 공업단지) 안의 부동산(`ComplexExcluded`).
* 중과 제외 업종에 직접 사용하는 부동산(`Exempt`).
* 채권 보전·행사 목적(`CreditExcluded`), 기존법인끼리의 합병(`MergerExcluded`).
* [법리] 종전부터 있던 사무소를 소속만 바꾸어 유지한 것은 새로운 지점 설치가 아니다(89누466).

사원주거용 부동산(1994~2020), 적격분할로 인한 설립(2001. 3. 28.~), 신탁재산의 위탁자 기준 판단(2020~)은 옮기지 않았다. -/
def Excepted (w : World) : Prop :=
  ComplexExcluded w ∨
  (w.basis = .metroCorp ∧
    (Exempt w ∨ CreditExcluded w ∨ MergerExcluded w ∨ (w.eventKind = .branch ∧ ContinuedOffice w)))

/-! ## 조문·판례가 등기 자체를 중과 대상에서 빼는 경우 (2027-01 규칙 추가)

`Excepted`의 뜻을 바꾸지 않으려고 따로 둔다. -/

/-- 공장의 승계취득이다: 기존 공장의 토지·건축물·생산설비를 포괄적으로 양수한 것(구 시행규칙 제47조 제7호,
내무부령 1977. 11. 24. 개정 전후로 같은 뜻. 1982. 3. 25. 개정은 "기계설비 및 동력장치 등 모두"를 덧붙였다).
[법리] 흡수합병은 소멸회사의 재산을 포괄하여 승계하므로(상법 제530조 제2항·제235조) 이에 든다. 합병을 승계취득이라고
한 판결은 81누189(s34)뿐이다. -/
def FactoryTakeover (w : World) : Prop :=
  w.factoryOrigin = some .whole ∨ w.factoryOrigin = some .merger

/-- 공장의 신설·증설에서 빠지는 승계취득 또는 업종변경이다(구 시행령 제84조의2 제2항 제1호·제3호, 등록세는 제102조 제3항·
구 시행규칙 제55조로 준용. 구 시행규칙 제47조 제7호·제8호). 업종변경은 자기 공장의 영업종류를 바꾸거나 승계취득한
공장의 업종을 바꾸는 것이다(제8호 괄호). 기존 공장을 양수한 경우에는 승계취득일 때만 업종변경도 빠진다.
제2호(당해 대도시 안 공장 이전)는 옮기지 않았다. -/
def FactoryExclusion (w : World) : Prop :=
  FactoryTakeover w ∨
    (w.factoryLineChanged = some true ∧ (w.factoryOrigin = some .own ∨ FactoryTakeover w))

/-- 공장의 승계취득에 따른 부동산등기는 등록세를 중과하지 않는다.
[법리] 제138조 제1항 제3호의 부동산등기는 제4호가 따로 정한 공장 등기를 뺀 것이고, 승계취득은 제4호의 신설·증설에서도
빠진다(81누333, 84누256). 대통령령 제11399호(1984. 4. 6.)가 제102조 제2항의 "일체의 부동산등기"에
공장의 승계취득을 넣었으므로 그 전의 등기에만 적용한다. -/
def FactoryTakeoverFree (w : World) : Prop :=
  w.tax = .registration ∧ Off w 11399 19840406 ∧ FactoryTakeover w

/-- 건물을 지어 분양(양도)하려고 취득한 부동산의 등기다. 1981. 12. 31.까지의 시행령 제102조 제2항에서
[법리] 직접 그 업무에 쓰는 고정재산적 부동산의 취득등기가 아니므로 중과 대상이 아니고, 설립·설치·전입의 전후를 가리지 않는다
(79누73, 80누98). 대통령령 제10663호(1982. 1. 1.)부터 문언이 바뀌어(비업무용 토지 포함) 그 뒤에는 적용하지 않는다.
판결문이 적용 시행령을 제n호로 적었으면 그 번호로, 아니면 등기일로 시기를 가른다. [법리 resale_building] -/
def ResaleFree (w : World) : Prop :=
  OldRegime w ∧ ((∃ a, w.decreeAsOf = some a ∧ a < 10663) ∨ Off w 10663 19820101) ∧ w.usePurpose = some .buildAndSell

/-- [법리] 대도시 내의 법인이 설립 후 5년 이내에 대도시 내의 공유 부동산을 분할함에 따라 하는 등기는 등록세 중과 대상이
아니다(2010두19812 s9). 그 판결이 해석한 문언("설립 후 5년 이내에 취득하는 일체의 부동산 등기", 대통령령 제11751호
1985. 8. 26.~)과 설립 후 5년 이내에 한 등기, 대도시 안의 부동산에만 둔다. -/
def PartitionFree (w : World) : Prop :=
  OldRegime w ∧ On w 11751 19850826 ∧ w.eventKind = .establishment ∧
    (∃ e r, w.eventDate = some e ∧ w.regDate = some r ∧ e ≤ r ∧ r ≤ e + 50000) ∧
    (∃ p, w.propPlace = some p ∧ InMetro w p) ∧ w.coOwnerPartition = some true

/-- 등록된 주택건설사업자가 주택건설용으로 취득·등기하고 취득 후 3년 이내에 주택건설에 착공한 부동산이다
(구 시행령 제101조 제1항 제5호, 대통령령 제11399호 1984. 4. 6.~). "주택건설용"이어야 하므로 필수시설이 아닌
복리시설용 부동산(`OutsideHousingUse`)은 뺀다.
[법리] 토지가 남의 인접 토지와 섞여 있고 그대로 착공하는 것이 토지의 효율적 이용에 적합하지 않아 일부를 인접 토지와 교환하고 나머지와 교환받은 토지를
한 택지로 하여 3년 이내에 착공한 경우도 같다(95누2395 s9). -/
def HousingStarted (w : World) : Prop :=
  w.tax = .registration ∧ w.housing = true ∧ w.optionalWelfare = false ∧
    (∃ a s, w.acqDate = some a ∧ w.housingStart = some s ∧ 19840406 ≤ a ∧ a ≤ s ∧ s ≤ a + 30000) ∧
    (w.housingSwap = some false ∨ (w.housingSwap = some true ∧ w.swapFit))

/-- 등기 자체가 등록세 중과 대상에서 빠진다. `Excepted`와 같은 자리의 소극 사유다. -/
def Removed (w : World) : Prop :=
  FactoryTakeoverFree w ∨ ResaleFree w ∨ PartitionFree w ∨ HousingStarted w

/-- 구 시행령 제101조 제3호(1986. 12. 31. 개정 전)의 외국인투자기업이다.
[법리] 외자도입법 제12조의 등록을 마친 기업뿐 아니라 제7조 제1항의 투자인가를 받은 기업도 포함한다(88누6955).
제3호의 문언은 "외국인투자기업이 영위하는 제조업"이다. 제조업인지는 여기서 말하지 않으므로 이것만으로 중과가 배제되지는 않는다. -/
def ForeignInvested (w : World) : Prop :=
  w.tax = .registration ∧ Off w 12028 19870101 ∧
    (w.foreignStatus = some .registered ∨ w.foreignStatus = some .approvedOnly)

/-! ## 규칙에 관한 일반 정리 -/

theorem on_not_off {w : World} {n : Nat} {d : Date} (h : On w n d) (hd : w.decreeAsOf = none) :
    ¬ Off w n d := by
  intro hoff
  obtain ⟨hh, hdate⟩ := h
  rcases hoff with hl | ⟨t, ht, hlt⟩
  · unfold decreeHas at hh
    unfold decreeLacks at hl
    cases hb : w.decreeBefore with
    | none => simp [hb] at hl
    | some b => simp [hb] at hh hl; omega
  · rcases hdate with ⟨t', ht', hle⟩ | ⟨a, ha, _⟩
    · rw [ht] at ht'
      cases ht'
      exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt hle)
    · rw [hd] at ha
      cases ha

/-- 설립·설치·전입이 없으면 중과하지 않는다. -/
theorem not_heavy_of_not_trigger (w : World) (hb : w.basis = .metroCorp) (h : ¬ TriggerMet w) : ¬ Heavy w := by
  intro hh
  simp only [Heavy, hb] at hh
  exact h hh.1

/-- 부동산 소재지 요건이 빠지면 중과하지 않는다. -/
theorem not_heavy_of_not_prop (w : World) (hb : w.basis = .metroCorp) (h : ¬ PropOk w) : ¬ Heavy w := by
  intro hh
  simp only [Heavy, hb] at hh
  exact h hh.2.1

/-- 범위에 들지 않으면 중과하지 않는다. -/
theorem not_heavy_of_not_scope (w : World) (hb : w.basis = .metroCorp) (h : ¬ Scope w) : ¬ Heavy w := by
  intro hh
  simp only [Heavy, hb] at hh
  exact h hh.2.2

theorem not_within_of_over {w : World} (h : Over5y w) : ¬ Within5y w := by
  intro ⟨e, a, he, ha, _, h2⟩
  obtain ⟨e', a', he', ha', h3⟩ := h
  rw [he] at he'
  rw [ha] at ha'
  cases he'
  cases ha'
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h3 h2)

theorem not_before_of_over {w : World} (h : Over5y w) : ¬ BeforeEvent w := by
  intro ⟨e, a, he, ha, h2⟩
  obtain ⟨e', a', he', ha', h3⟩ := h
  rw [he] at he'
  rw [ha] at ha'
  cases he'
  cases ha'
  exact Nat.lt_irrefl _ (Nat.lt_trans (Nat.lt_of_le_of_lt (Nat.le_add_right e 50000) h3) h2)

/-- 5년 창이 있는 버전(1977. 9. 20.~)에서 설립·설치·전입 후 5년이 지나 취득했으면 범위에 들지 않는다. -/
theorem not_scope_of_over (w : World) (h : Over5y w) (hv : ¬ Off w 8697 19770920) : ¬ Scope w := by
  intro hs
  have hw := not_within_of_over h
  have hbf := not_before_of_over h
  rcases hs with (⟨_, h1⟩ | ⟨_, _, h1, _⟩ | ⟨_, _, _, h1, _⟩ | ⟨_, h1, _⟩) | ⟨h1, _⟩
  · exact hw h1
  · exact hw h1
  · exact hw h1
  · exact hv h1
  · exact hbf h1

/-- 중과 제외 업종이 아니거나 직접 사용하지 않으면 단서가 적용되지 않는다. -/
theorem not_exemptUse_of_not_direct (w : World) (h : ¬ DirectUse w) : ¬ ExemptUse w :=
  fun e => h e.2

theorem not_exempt_of_outside_housing (w : World) (h : OutsideHousingUse w) : ¬ Exempt w :=
  fun e => e.2.2 h

theorem not_exemptUse_of_not_industry (w : World) (h : ¬ ExemptIndustry w) : ¬ ExemptUse w :=
  fun e => h e.1

/-- 정당한 사유가 있으면 추징하지 않는다. -/
theorem not_recaptured_of_cause (w : World) (h : w.justCause) : ¬ Recaptured w :=
  fun r => r.2.2 h

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  lawBefore := none
  decreeBefore := none
  decreeAsOf := none
  tax := .registration
  basis := .metroCorp
  regDate := none
  acqDate := none
  propPlace := none
  inComplex := false
  eventKind := .establishment
  eventDate := none
  eventPlace := none
  fromPlace := none
  moved := none
  branchRegistered := none
  branchIsMovedHq := none
  dormantGround := none
  newBuild := none
  housing := false
  optionalWelfare := false
  unusedUntil := none
  mergerDate := none
  ownIncDate := none
  otherIncDate := none
  ownUse := False
  officeUse := False
  related := False
  branchSubstance := False
  regExcused := False
  continuedExisting := False
  deFactoMove := False
  seoulExitEntry := False
  exemptIndustry := False
  directUse := False
  justCause := False
  creditPurpose := False
  fromMerger := False
  hqOfficeUse := False
  factoryNew := False

/-! ## 옮겨 온 본점의 경계 확인 -/

/-- 사업장 요건을 갖춘 "지점 설치" 처분이고, 지점으로 본 곳이 `f`에서 `p`로 옮겨 온 본점이다. -/
def World.movedHqModel (f p : Place) (d : Date) : World :=
  { World.base with
    eventKind := .branch, regDate := some d, acqDate := some d, eventDate := some d,
    eventPlace := some p, propPlace := some p, fromPlace := some f, branchIsMovedHq := some true,
    branchSubstance := True, branchRegistered := some true, related := True }

-- 수도권 → 서울: 시행 전날은 같은 대도시 안 이전, 시행일부터는 전입이라 요건이 선다.
example : ¬ TriggerMet (World.movedHqModel .capital .seoul 19791231) := by
  intro h
  refine h.2.2.1 ⟨rfl, by simp [World.movedHqModel, World.base], .capital, .seoul, rfl, rfl, Or.inl ⟨?_, rfl, ?_⟩⟩
  · exact Or.inr ⟨by simp [decreeHas, World.movedHqModel, World.base], Or.inl ⟨19791231, rfl, by decide⟩⟩
  · rintro ⟨_, _, h | ⟨_, h | ⟨_, h, _⟩⟩⟩
    · simp [NewRegime, World.movedHqModel, World.base] at h
    · rcases h with ⟨t, ht, hle⟩
      cases ht
      exact absurd hle (by decide)
    · cases h

example : TriggerMet (World.movedHqModel .capital .seoul 19800101) := by
  have on : On (World.movedHqModel .capital .seoul 19800101) 9702 19800101 :=
    ⟨by simp [decreeHas, World.movedHqModel, World.base], Or.inl ⟨19800101, rfl, by decide⟩⟩
  refine ⟨⟨.seoul, rfl, trivial⟩, ⟨trivial, Or.inl rfl⟩, ?_, by simp [MovedBranchNotNew, World.movedHqModel, World.base]⟩
  rintro ⟨_, _, f, p, hf, hp, h | h⟩
  · cases hf
    cases hp
    exact h.2.2 ⟨rfl, rfl, Or.inr on⟩
  · cases hf
    cases hp
    exact absurd h.2.1 (by decide)

-- 다른 대도시에서 옮겨 온 본점: 제11751호 시행 전날에는 지점 설치 요건이 서고, 시행일부터 서지 않는다.
example : TriggerMet (World.movedHqModel .seoul .busan 19850825) := by
  have hb : InMetro (World.movedHqModel .seoul .busan 19850825) .busan :=
    ⟨fun h => by simp [NewRegime, World.movedHqModel, World.base] at h, Or.inr ⟨19850825, rfl, by decide⟩⟩
  refine ⟨⟨.busan, rfl, hb⟩, ⟨trivial, Or.inl rfl⟩, ?_, by simp [MovedBranchNotNew, World.movedHqModel, World.base]⟩
  rintro ⟨_, _, f, p, hf, hp, h | h⟩
  · cases hf
    cases hp
    exact absurd h.2.1 (by decide)
  · rcases h.2.2.1 with ⟨_, ⟨t, ht, hle⟩ | ⟨_, h, _⟩⟩
    · cases ht
      exact absurd hle (by decide)
    · cases h

example : ¬ TriggerMet (World.movedHqModel .seoul .busan 19850826) := by
  intro h
  exact h.2.2.1 ⟨rfl, by simp [World.movedHqModel, World.base], .seoul, .busan, rfl, rfl, Or.inr ⟨trivial, by decide,
    ⟨by simp [decreeHas, World.movedHqModel, World.base], Or.inl ⟨19850826, rfl, by decide⟩⟩,
    Or.inr ⟨19850826, rfl, by decide⟩⟩⟩

example : ¬ Heavy (World.movedHqModel .seoul .busan 19860701) := by
  intro h
  exact h.1.2.2.1 ⟨rfl, by simp [World.movedHqModel, World.base], .seoul, .busan, rfl, rfl, Or.inr ⟨trivial, by decide,
    ⟨by simp [decreeHas, World.movedHqModel, World.base], Or.inl ⟨19860701, rfl, by decide⟩⟩,
    Or.inr ⟨19860701, rfl, by decide⟩⟩⟩

-- 서울이 아닌 곳에서 나간 경로도 같다(부산 → 서울, 대구 → 부산).
example : ¬ TriggerMet (World.movedHqModel .daegu .busan 19900101) := by
  intro h
  refine h.2.2.1 ⟨rfl, by simp [World.movedHqModel, World.base], .daegu, .busan, rfl, rfl, Or.inr ⟨?_, by decide,
    ⟨by simp [decreeHas, World.movedHqModel, World.base], Or.inl ⟨19900101, rfl, by decide⟩⟩,
    Or.inr ⟨19900101, rfl, by decide⟩⟩⟩
  exact ⟨fun h => by simp [NewRegime, World.movedHqModel, World.base] at h, Or.inr ⟨19900101, rfl, by decide⟩⟩

-- 끝: 마지막 날에는 서지 않고, 제14753호 시행일(부산이 대도시에서 빠진다)에는 선다.
example : ¬ TriggerMet (World.movedHqModel .busan .seoul 19950820) := by
  intro h
  refine h.2.2.1 ⟨rfl, by simp [World.movedHqModel, World.base], .busan, .seoul, rfl, rfl, Or.inr ⟨?_, by decide,
    ⟨by simp [decreeHas, World.movedHqModel, World.base], Or.inl ⟨19950820, rfl, by decide⟩⟩,
    Or.inr ⟨19950820, rfl, by decide⟩⟩⟩
  exact ⟨fun h => by simp [NewRegime, World.movedHqModel, World.base] at h, Or.inr ⟨19950820, rfl, by decide⟩⟩

example : TriggerMet (World.movedHqModel .busan .seoul 19950821) := by
  refine ⟨⟨.seoul, rfl, trivial⟩, ⟨trivial, Or.inl rfl⟩, ?_, by simp [MovedBranchNotNew, World.movedHqModel, World.base]⟩
  rintro ⟨_, _, f, p, hf, hp, h | h⟩
  · cases hf
    cases hp
    exact absurd h.2.1 (by decide)
  · cases hf
    cases hp
    rcases h.1.2 with h | ⟨t, ht, hlt⟩
    · exact h
    · cases ht
      exact absurd hlt (by decide)

end VJK.LocalTax.Metro

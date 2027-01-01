import VerifiedJudgeKr.Basic

/-!
# 주택임대차보호법 제3조·제3조의2·제8조: 대항력, 확정일자 우선변제권, 소액임차인 최우선변제권 (명제 규칙)

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/주택임대차보호법/`의 `index.tsv`와
`docs/lease3/rules.json`, 개정 이력은 `docs/lease3/versions.md`에 있다. 각 정의 옆에 조문 위치와 공포번호를 적는다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것. 날짜, 보증금, 소재지(행정구역), 상대방의 종류 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드와 `docs/lease3/rules.json`의 `evaluative` 목록): 원자 사실로 풀지 못한
   판단. 판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓸 수 있다.
3. **규칙**(이 파일의 `def`): 조문을 옮긴 명제. 판례 법리에서 온 것은 `[법리]`로 표시하고 출처 판결을
   `docs/lease3/rules.json`의 `doctrines`에 적는다.

결론 술어는 권리마다 셋씩이다.

* 요건 충족: `OppRequisites`(제3조 제1항), `PriRequisites`(제3조의2 제2항), `SmallRequisites`(제8조 제1항).
  조문 문언의 요건만 담는다. 막는 사유가 있어도 참일 수 있다.
* 주장할 수 있음: `Opposable`, `Priority`, `SmallPriority`. 요건 충족에 더해 막는 사유가 없어야 한다.
* 권리를 막는 사유: `OppDefeated`, `PriDefeated`, `SmallDefeated`. 법률의 단서와 판례 법리(통정허위표시,
  공시방법으로서 효력이 없는 주민등록, 대항요건의 상실, 금반언 등)를 담는다.

이런 사유가 "없다"는 것은 판결문에 문장이 없는 한 전제할 수 없다. 그래서 법원이 권리를 인정했지만 막는 사유가
없었다고 말하지 않은 쟁점은 요건 충족을 목표로 삼는다(법원의 결론보다 약한 목표, `rules.json`의 `weak_goals`).
요건이 빠져 부정한 쟁점은 `¬ Opposable` 등을, 막는 사유로 부정한 쟁점은 `…Defeated`를 증명한다. 사람 검토 전이다.

날짜를 묶는 변수는 `Nat`으로 적었다(`Date`는 `Nat`의 줄임이지만 `omega`가 `Date` 그대로는 읽지 못한다).
날짜 비교는 `by decide`·`by omega`나 아래 보조 정리로 증명한다.

다루지 않는 것: 배당요구를 하지 않은 임차인의 부당이득(민사소송법·민사집행법), 우선변제받는 금액(보증금 중 일정액, 주택가액 2분의 1 한도),
가정공동생활 임차인의 합산(시행령 제10조 제4항), 임차권등기(법 제3조의3·제3조의4),
금융기관의 우선변제권 승계(법 제3조의2 제7항~제9항), 임대인의 동의 없는 임차권의 양도·전대.
-/

namespace VJK.Civil.Lease

/-! ## 원자 사실의 어휘 -/

/-- 임대차 목적물이 판결문에 어떻게 적혀 있는가(사실). 법 제2조의 "주거용 건물"인지는 `Housing`이 정한다.
주택으로 적혀 있지 않은 건물(`mixed`, `nonDwelling`)이 주거용 건물인지는 이 값으로 정하지 않고 평가(`residentialUse`)로 받는다. -/
inductive Premises
  /-- 주택, 아파트, 다세대·다가구주택, 주택의 방 등 주거용 건물(또는 그 일부)로 적혀 있다. -/
  | dwelling
  /-- 주거와 주거 아닌 용도(점포, 사무실 등)를 함께 쓰는 건물로 적혀 있다. -/
  | mixed
  /-- 점포, 사무실, 공장, 여관 등으로 적혀 있다(공부상 용도나 건물의 이름이 주거용이 아니다). -/
  | nonDwelling
  deriving Repr, DecidableEq

/-- 임대인이 임대차계약 당시 그 주택의 소유자였는가(사실). -/
inductive Lessor
  | owner
  /-- 소유자가 아니다(매수인, 명의신탁자, 신탁의 위탁자, 전대인 등). 임대권한이 있는지는 평가다. -/
  | nonOwner
  deriving Repr, DecidableEq

/-- 임차인이 권리를 주장하는 상대방의 종류(사실). -/
inductive Rival
  /-- 임차주택의 양수인(매매·증여·교환 등으로 소유권을 취득한 사람). `rivalDate`는 소유권 취득일. -/
  | transferee
  /-- 경매·공매의 매수인(경락인, 낙찰자). `seniorDate`는 그 매각으로 소멸하는 최선순위 권리의 등기일. -/
  | auctionBuyer
  /-- 담보물권자(저당권자, 근저당권자, 전세권자, 담보가등기권자). `rivalDate`는 담보물권 취득(등기)일.
  [법리 security_title] 담보 목적으로 소유권보존등기를 마친 양도담보권자도 넣는다(2000다47682).
  주택에 대한 담보물권이다. 대지에 대한 저당권은 `landMortgage`로 적는다. -/
  | secured
  /-- 등기·등록된 그 밖의 권리자(가압류·압류채권자, 조세채권자 등). `rivalDate`는 그 권리의 순위 기준일. -/
  | creditor
  /-- 순위 기준일이 없는 일반채권자. -/
  | unsecured
  /-- 건물이 서 있는 대지의 소유자로서 토지소유권에 기해 청구하는 사람(건물은 취득하지 않았다). -/
  | landOwner
  deriving Repr, DecidableEq

/-- 주택 소재지(사실, 기준 시점의 행정구역). 판결문에 적힌 시·도, 시·군 이름만 옮긴다.
「수도권정비계획법」의 과밀억제권역에 드는지는 여기에 넣지 않는다(평가 `overcrowded`). -/
inductive Site
  /-- 서울특별시. -/
  | seoul
  /-- 인천광역시(직할시)의 군 아닌 지역. -/
  | incheon
  /-- 인천 아닌 광역시(직할시)의 군 아닌 지역. 그 시가 기준 시점에 광역시(직할시)였어야 한다. -/
  | metro
  /-- 광역시의 군지역(인천 포함). -/
  | metroCounty
  /-- 경기도의 시·군 가운데 아래에 따로 적지 않은 곳. -/
  | gyeonggi
  | sejong
  | ansan
  | yongin
  | gimpo
  /-- 경기도 광주시. -/
  | gwangjuSi
  | hwaseong
  | paju
  | icheon
  | pyeongtaek
  /-- 그 밖의 지역. -/
  | other
  deriving Repr, DecidableEq

/-- 시행령 제11조(구 제4조, 구 제3조 제1항) 각 호가 가르는 지역 구분. 사실이 아니라 `LocIs`가 소재지(`Site`)와
과밀억제권역 해당 여부(`overcrowded`)에서 정한다. -/
inductive Loc
  /-- 서울특별시. -/
  | seoul
  /-- 인천광역시(군지역 제외) 가운데 과밀억제권역에 든 곳. -/
  | incheonOvercrowded
  /-- 인천광역시 가운데 과밀억제권역에도 군지역에도 들지 않는 곳. -/
  | incheonOther
  /-- 인천 아닌 광역시(직할시)의 군 아닌 지역. -/
  | metro
  /-- 광역시의 군지역(인천 포함). -/
  | metroCounty
  /-- 경기도 가운데 과밀억제권역에 든 곳. -/
  | gyeonggiOvercrowded
  | sejong
  | ansan
  | yongin
  | gimpo
  /-- 경기도 광주시. -/
  | gwangjuSi
  | hwaseong
  | paju
  | icheon
  | pyeongtaek
  /-- 그 밖의 지역. -/
  | other
  deriving Repr, DecidableEq

/-- 앞선 경매절차에서 임차인이 보증금 전액에 관해 우선변제권을 행사한 방법(사실). -/
inductive Exercise
  /-- 배당요구를 했다. -/
  | demand
  /-- 보증금반환 확정판결 등 집행권원으로 스스로 강제경매를 신청했다. -/
  | ownAuction
  deriving Repr, DecidableEq

/-- 법인 임차인의 종류(사실). -/
inductive CorpKind
  /-- 법 제3조 제2항의 법인(전세임대주택을 지원하는 한국토지주택공사와 지방공사, 시행령 제2조). -/
  | publicHousing
  /-- 회사. -/
  | company
  /-- 그 밖의 법인. -/
  | otherCorp
  deriving Repr, DecidableEq

/-- 법인이 임차한 주택을 인도받고 주민등록을 한 사람의, 그때의 지위(사실). -/
inductive OccRole
  /-- 지방자치단체의 장이나 그 법인이 선정한 입주자(법 제3조 제2항). -/
  | designated
  /-- 그 법인에서 근무하는 사람으로서 대표이사·사내이사로 등기되지 않은 사람. -/
  | employee
  /-- 그 법인의 대표이사 또는 사내이사로 등기된 사람. -/
  | director
  | other
  deriving Repr, DecidableEq

/-- 세대별로 구분된 공동주택에서, 임차인 쪽의 처음 전입신고서와 동·호수(사실). -/
inductive UnitEntry
  /-- 동·호수를 적지 않은 전입신고서를 냈다. -/
  | notWritten
  /-- 동·호수를 적은 신고서를 냈다가 수리되기 전에 그 표시를 지운 신고서를 다시 냈고 그것이 수리되었다
  (지운 까닭이 담당공무원의 요구였는지는 묻지 않는다). -/
  | struckOut
  /-- 동·호수를 적은 신고서가 그대로 수리되었는데 담당공무원이 주민등록표에 빠뜨렸다. -/
  | clerkMissed
  deriving Repr, DecidableEq

/-- 주민등록에 적힌 지번이 임차건물의 어느 지번과 같은가(사실). 실제 지번은 전입신고를 한 때의 것이다(99다44762).
토지가 분할되어 등기부가 옛 지번으로 남아 있어도 대장의 지번대로 신고했으면 실제 지번과 같다(2001다63216). -/
inductive LotEntry
  /-- 실제 지번과 같다. -/
  | actual
  /-- 실제 지번과는 다르지만 등기부상 지번과 같다. -/
  | registry
  /-- 실제 지번과도 등기부상 지번과도 다르다. -/
  | neither
  deriving Repr, DecidableEq

/-- 상대방이 임차주택의 소유권이전등기를 받은 원인(사실). -/
inductive Acquisition
  | sale
  | gift
  | inheritance
  | expropriation
  | auction
  /-- 신탁법상의 신탁(담보신탁을 포함한다). 상대방은 수탁자다. -/
  | trust
  /-- 채권담보를 위한 소유권이전(양도담보). -/
  | security
  deriving Repr, DecidableEq

/-- 상대방이 대항력이 없다고 주장하는 것이 신의칙에 어긋난다면서 임차인이 든 사정(사실). 판결이 "그런 사정이 있더라도"라고
하여 그 사정만으로 판단한 경우에 적는다. -/
inductive DenialPlea
  /-- 상대방이 임차인이 있다는 것을 알고 담보권을 얻었거나 입찰했다는 것뿐이다(경매절차에서 주민등록을 바로잡는 것을 알게 된 것을
  포함한다). -/
  | knewLease
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다.
`Option` 필드의 `none`은 "그런 일이 없었다"는 뜻이다. `= none`을 인정사실로 적으려면 없었다고 말하는 구절이 있어야 한다. -/
structure World where
  -- 임대차
  -- 임차인이 임대인과 임대차계약을 맺었다(계약의 외형이 있다). 통정허위표시인지는 `sham`.
  leased : Bool
  premises : Premises
  lessor : Lessor
  -- 임대차보증금(원). 증액·감액이 있으면 그 쟁점에서 문제된 시점의 보증금.
  deposit : Option Nat
  -- 주택 소재지(행정구역).
  site : Option Site
  -- 대항요건(법 제3조 제1항)
  -- 임차인이 주택을 인도받은(입주한) 날. 그 쟁점에서 임차인이 내세우는 점유의 시작일.
  delivered : Option Date
  -- 주민등록(전입신고)을 마친 날. 다시 전입했으면 다시 전입한 날.
  -- [법리] 임차인 본인뿐 아니라 배우자·자녀 등 가족의 주민등록을 포함한다(87다카3093).
  registered : Option Date
  -- 위 인도·주민등록을 갖춘 뒤 임차인이 스스로 주민등록을 옮기거나 점유를 그만둔 날.
  -- 제3자가 임차인의 의사와 무관하게 주민등록을 옮긴 것(2000다37012)과 직권말소(2003다25461)는 여기에 넣지 않는다.
  lostDate : Option Date
  -- 임차인 본인이나 동거 가족이 외국인등록·체류지 변경신고(출입국관리법), 국내거소신고·거소이전신고
  -- (재외동포의 출입국과 법적 지위에 관한 법률)를 한 날.
  altReport : Option Date
  -- 주민등록이 다른 곳으로 옮겨진 날(임차인 스스로 옮긴 것인지는 묻지 않는 사실).
  movedDate : Option Date
  -- 임대차계약증서에 확정일자를 받은 날(법 제3조의2 제2항).
  fixedDate : Option Date
  -- 상대방
  rival : Rival
  -- 상대방의 권리 취득일(`Rival`의 설명을 본다). 경매 매수인이면 소유권 취득일(대금 납부일).
  rivalDate : Option Date
  -- 상대방의 취득이 가등기에 기한 본등기이면 그 가등기일.
  provisionalDate : Option Date
  -- 그 경매·공매로 소멸하는 최선순위 권리(저당권, 가압류, 압류 등)의 등기일. 아직 경매되지 않았으면 경매될 때 소멸할 권리의 것.
  seniorDate : Option Date
  -- 주택에 대한 경매신청의 등기(경매개시결정 기입등기)일(법 제8조 제1항 후단).
  auctionReg : Option Date
  -- 배당요구의 종기(2002. 7. 1. 전 민사소송법 절차에서는 경락기일).
  demandCutoff : Option Date
  -- 아래는 2027-01에 더한 사실 필드다. `Bool`의 `true`는 판결문이 그렇다고 인정한 것이고, `false`는 기본값일 뿐이다.
  -- 배당요구와 앞선 경매
  -- 임차인이 (상대방이 매수한) 그 경매절차에서 보증금 전액에 관해 배당요구를 했다.
  demandedAll : Bool
  -- [평가] 그 배당요구의 순위에 따라 배당이 실시될 경우 임차인이 배당받을 수 있는(있었던) 보증금액(원).
  -- 권리의 순위에 관한 판단이 든 값이어서 판례 파일에서는 `Assessments`로만 받는다.
  payable : Option Nat
  -- 이 쟁점의 경매보다 앞선 경매절차에서 (같은 임대차의) 보증금 전액에 관해 우선변제권을 행사한 방법.
  -- 매각 뒤 매수인과 새로 맺은 임대차의 우선변제권을 보는 쟁점에는 적지 않는다.
  priorExercise : Option Exercise
  -- 그 앞선 경매절차에서 임차주택이 매각(경락)되었다.
  priorSold : Bool
  -- 법인 임차인(법 제3조 제2항·제3항)
  corp : Option CorpKind
  -- 「중소기업기본법」 제2조의 중소기업에 해당하는 법인이다.
  smallBusiness : Bool
  occRole : Option OccRole
  -- 그 사람이 주택을 인도받은 날과 주민등록을 마친 날.
  occDelivered : Option Date
  occRegistered : Option Date
  -- 그 사람이 인도받은 것이 계약서에 적힌 호실이 아니라 같은 건물의 다른 호실이다.
  occOtherUnit : Bool
  -- 임차주택이 있는 건물이 다가구용 단독주택(하나의 단독주택)이다.
  multiFamily : Bool
  -- 대항요건인 주민등록을 한 사람(임차인 본인, 법 제3조 제2항의 입주자)이 대항요건을 갖춘 뒤 그 주택의 소유권이전등기를 마친 날.
  -- 임차하기 전의 소유(집을 팔고 임차한 경우)와 배당요구의 종기가 지난 뒤의 취득은 넣지 않는다.
  registrantOwned : Option Date
  -- 대지
  -- 상대방(대지 소유자)이 건물소유자를 상대로 건물 철거와 대지 인도를 명하는 확정판결을 받았다.
  demolition : Bool
  -- 대지에 관한 상대방의 저당권이 설정된 날과, 임차주택인 건물이 신축된 날.
  landMortgage : Option Date
  builtOn : Option Date
  -- 보증금을 증액하기로 합의하고 지급한 날과, 매수인에게 증액분으로 대항할 수 있는지를 가를 기준이 되는
  -- 저당권설정등기·체납처분 압류등기의 날(매각 전에 말소된 등기는 넣지 않는다).
  raisedOn : Option Date
  encumberedOn : Option Date
  -- 상대방이 소유권이전등기를 받은 원인.
  acquired : Option Acquisition
  -- 주민등록의 직권말소: 말소된 날, 재등록된 날, 임차인의 이의 제기로 재등록되었는지,
  -- 상대방이 그 주택에 관해 이해관계(임차권, 매각허가 등)를 맺은 날 모두.
  cancelledOn : Option Date
  restoredOn : Option Date
  restoredOnObjection : Bool
  rivalInterests : List Date
  -- 간접점유: 임차인이 직접 거주하지 않고 다른 사람(전차인 등)이 점유매개관계에 기해 거주한다. 임차인의 가족 등
  -- 점유보조자는 여기에 넣지 않는다. 그 사람의 인도일·주민등록일, 그 사람의 사용에 대한 임대인의 승낙.
  viaOther : Bool
  viaConsent : Bool
  viaDelivered : Option Date
  viaRegistered : Option Date
  -- 대항력을 갖춘 임차인이 전대·양도를 하고 퇴거한(주민등록을 옮긴) 날. `lostDate`에는 넣지 않는다.
  leftOnSublet : Option Date
  -- 임대인의 임대권원이 된 매매 등 계약이 해제된 날.
  rescindedOn : Option Date
  -- 개인회생: 임대인이 개인회생을 신청한 날, 면책결정이 확정된 날, 그 절차가 끝날 때까지 임차주택이 환가되지 않았다.
  rehabFiled : Option Date
  dischargedOn : Option Date
  notRealized : Bool
  -- 공동임차: 여럿이 공동임차인으로 한 임대차계약을 맺었다. 그 가운데 한 사람의 인도일·주민등록일.
  coTenancy : Bool
  coDelivered : Option Date
  coRegistered : Option Date
  -- 권리를 주장하는 사람이 임차인이 아니라, 임차권과 분리된 보증금반환채권만 양수한 사람이면 그 양수일.
  claimAssignedOn : Option Date
  -- 아래는 2027-01 강도 점검에서 더한 사실 필드다. `Bool`의 `false`는 기본값일 뿐이다.
  -- 임차인이 임대인에 대한 기존 채권을 변제받지 못하자 맺은 임대차다(기존 채권을 보증금으로 돌린 경우를 포함한다).
  debtLease : Bool
  -- 임차 부분 전부가 실제로 주거용 구조(방·부엌·화장실 등)로 되어 있고 주거로 임대되었거나 임차인이 거주한다.
  -- 점포 등 다른 용도를 겸하면 넣지 않는다(그때는 여러 사정을 아울러 정하므로 `residentialUse`로 받는다).
  usedAsHome : Bool
  -- 상대방의 담보물권이 설정된 뒤에 그 건물이 주거용으로 개조(용도 변경)되었다.
  convertedAfterLien : Bool
  -- 임차주택이 미등기다. 임대차가 성립할 때 대지가 임대인의 소유였다. 주택이 아니라 대지만 경매되었다.
  unregisteredHouse : Bool
  landByLessor : Bool
  landOnlySale : Bool
  -- 임차인이 보증금반환 확정판결 등 집행권원으로 이 쟁점의 경매를 스스로 신청했다. 그 경매에서 임차인이 대항요건과
  -- 확정일자를 갖췄다는 내용이 현황조사보고서와 매각물건명세서에 적힌 상태로 매각되었다.
  ownAuction : Bool
  tenantOnRecord : Bool
  -- 구 민사소송법 절차(2002. 7. 1. 전)에서 배당할 경락대금을 실제로 낸 경락인에 대한 경락기일. 앞선 경락이 취소되거나
  -- 대금을 내지 않아 다시 경매했으면 그 앞의 경락기일이 아니라 이 날이다.
  paidSaleDate : Option Date
  -- 임차주택이 세대별로 구분되는 다세대주택·아파트 등 공동주택이다(다가구용 단독주택은 아니다).
  unitHouse : Bool
  unitEntry : Option UnitEntry
  -- 주민등록표에 임차 부분의 동·호수가 (특수주소변경 등으로) 처음 오른 날.
  unitOnRecord : Option Date
  -- 임차인이 내세우는 주민등록에 적힌 지번. 뒤에 바로잡았으면 바로잡은 날을 `registered`로 하고 그때의 지번을 적는다.
  lotEntry : Option LotEntry
  -- 그 지번은 임차인 쪽이 신고한 대로다(바르게 신고했는데 담당공무원이 잘못 적은 것이 아니다. 91다18118).
  lotAsReported : Bool
  -- 전입신고 뒤에 소유권보존등기가 되면서 등기부에 주민등록과 다른 동·호수 표시가 오른 날과, 주민등록을 그 표시에
  -- 맞게 고친 날.
  relabeledOn : Option Date
  relabelFixedOn : Option Date
  -- 주민등록의 동·호수가 건물의 실제 표시(현관문 등)와 같다. 건축물대장의 표시와 같다. 등기부상 어느 호실의 표시와 같다.
  labelAsBuilt : Bool
  labelAsLedger : Bool
  labelAsRegistry : Bool
  -- 아래는 강도 점검의 뒤 몫에서 더한 사실 필드다. `Bool`의 `false`는 기본값일 뿐이다.
  denialPlea : Option DenialPlea
  -- 임차인이 배당받지 못하게 된(또는 대항력을 주장하게 된) 까닭이 임차인 스스로 한 일(담보권자에게 써 준 무상거주확인서,
  -- 배당요구 때의 주장을 뒤집은 것)이다. 순위가 늦어 배당받지 못한 경우는 넣지 않는다.
  shortfallByOwnAct : Bool
  -- 소유자가 아니던 임대인이 임대차계약 뒤에 그 주택의 소유권이전등기를 마친 날. 그 등기가 상대방의 기준일(`refDate`)에
  -- 등기된 권리보다 먼저 접수되었다(같은 날일 수 있다).
  lessorTitleOn : Option Date
  titleFirst : Bool
  -- 주민등록을 한 때부터, 그 주민등록을 한 사람이 그 주택의 소유자로 등기되어 있지 않았다.
  shownAsNonOwner : Bool
  -- 임대차를 맺은(임차권을 양수한) 때 임차인이나 함께 사는 배우자가 그 주택의 소유자로 등기되어 있었으면, 그 소유권등기가
  -- 다른 사람 앞으로 넘어가거나 말소된 날.
  ownerUntil : Option Date
  -- 대항요건을 갖춘 임차인 쪽의 주민등록이 다른 곳으로 옮겨진 날과 다시 전입한 날(제3자가 임의로 옮긴 것은 넣지 않는다.
  -- 2000다37012). 그 사이 임차인은 그 주택에 계속 거주하며 주민등록만 옮겼다.
  movedAway : Option Date
  movedBack : Option Date
  stayedOn : Bool
  -- 계약 때 보증금의 일부만 냈으면 나머지를 낸 날.
  balancePaid : Option Date
  -- 임대인이 매도인이 악의인 계약명의신탁의 명의수탁자여서 그 등기가 무효다. 상대방은 그 등기를 말소하고 매도인에게서
  -- 소유권이전등기를 받은 명의신탁자다.
  lessorNominee : Bool
  -- 상대방(`Rival.creditor`)의 권리가 가압류다.
  rivalAttaches : Bool
  -- 임차인이 그 경매에서 임차주택을 스스로 경락받아 대금을 낸 날.
  tenantBoughtOn : Option Date
  -- 평가적 원시 술어
  -- [평가] 주택으로 적혀 있지 않은 건물(겸용 건물, 공부상 비주거용 건물)이 실제로는 주거용 건물이다(법 제2조).
  residentialUse : Prop
  -- [평가][법리] 소유자 아닌 임대인에게 적법한 임대권한이 있다(2007다38908, 2012다45689, 2012다93794).
  lessorAuthorized : Prop
  -- [평가] 날짜 d에 일반 사회통념상 제3자가 그 주민등록으로 임차인이 그 주택에 임차권에 기해 주소를 가진 것으로
  -- 인식할 수 있다. 그래서 공시 효력이 있다·없다는 것은 이 술어를 쓰는 규칙(`NoNoticeBefore`, `RegNotice`)이 말한다.
  regPublic : Date → Prop
  -- [평가] 실제로 주택을 주거용으로 사용·수익할 목적 없이 임대차의 외관만 만들었다. 그런 계약이 통정허위표시로
  -- 무효라는 것은 규칙 `Sham`이 말한다.
  sham : Prop
  -- [평가][법리] 임대차계약의 주된 목적이 주택의 사용·수익이 아니라 소액임차인으로 보호받아 선순위 담보권자보다
  -- 먼저 채권을 회수하는 등 부당한 이득을 얻는 데 있다(2001다14733, 2013다62223).
  abusive : Prop
  -- [평가] 우선변제를 청구할 때 임대차가 종료되어 있다(구 법 제3조의2 제1항 단서. 97다28407).
  leaseOver : Prop
  -- [평가] 주택 소재지가 「수도권정비계획법」에 따른 과밀억제권역에 든다(시행령 제11조 각 호, 구 제4조 각 호).
  -- 서울특별시는 이 술어 없이 규칙이 정한다. 인천광역시와 경기도의 시·군에서만 쓰인다.
  overcrowded : Prop
  -- [평가] 이 파일의 기준표로 정하지 못하는 경우(`limitAt`이 `none`인 구간·소재지, 상대방이 담보물권자가 아닌 경우)에
  -- 임차인이 우선변제를 받을 임차인의 범위에 든다.
  smallInGap : Prop
  -- [평가] 1989. 12. 30. 전에 담보물권을 취득한 자와의 관계에서(법률 제4188호 부칙 제3항: 종전의 규정),
  -- 경매신청의 등기 전에 대항요건을 갖추지 않았어도 종전 제8조의 우선변제권이 있다.
  -- 종전(법률 제3682호) 제8조 제1항에 후문이 있었는지 조문 원문으로 확인하지 못해 법원의 판단으로만 받는다.
  oldLawUntimed : Prop
  -- [평가] 주민등록이 임차인의 의사에 의하지 않고, 임차인에게 책임을 물을 사유도 없이 옮겨졌다(2000다37012).
  againstWill : Prop
  -- [평가] 경매 매수인이 임차인의 권리신고·배당요구를 믿고, 보증금 전액이 배당되어 보증금반환채무를 인수하지 않을 것을 전제로
  -- 매수가격을 정했다. 그래서 뒤에 대항력을 주장하는 것이 신의칙에 어긋난다는 것은 규칙 `DemandEstoppel`이 말한다.
  buyerReliedOnDemand : Prop
  -- [평가] 상대방이 대항력이 없다고 주장하는 것이 신의칙에 어긋나거나 상대방에게 그 흠을 주장할 보호가치가 없다
  -- (민법 제2조. 99다59306, 89다카18648은 임차인이 있음을 알았다는 사정만으로는 아니라고 했다).
  denialBarred : Prop
  -- [평가] 양도담보권자가 주택의 사용수익권을 갖는 등 양수인으로 볼 특별한 사정이 있다(93다4083).
  securityMayLet : Prop
  -- [평가] 등기부의 동·호수 표시가 주민등록과 달라졌어도 그 주민등록으로 그 주택을 가리킨다고 인식할 수 있는 특별한
  -- 사정이 있다(건축물대장의 기재에 근거한 신고라는 등. 99다15597).
  labelStillClear : Prop
  -- [평가] 임차 부분이 따로 독립한 호실이 아니라 `labelAsRegistry`가 말하는 호실의 일부다.
  partOfUnit : Prop

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  leased := true
  premises := .dwelling
  lessor := .owner
  deposit := none
  site := none
  delivered := none
  registered := none
  lostDate := none
  altReport := none
  movedDate := none
  fixedDate := none
  rival := .transferee
  rivalDate := none
  provisionalDate := none
  seniorDate := none
  auctionReg := none
  demandCutoff := none
  residentialUse := True
  lessorAuthorized := True
  regPublic := fun _ => True
  sham := False
  abusive := False
  leaseOver := True
  overcrowded := False
  smallInGap := False
  oldLawUntimed := False
  againstWill := False
  buyerReliedOnDemand := False
  denialBarred := False
  securityMayLet := False
  demandedAll := false
  payable := none
  priorExercise := none
  priorSold := false
  corp := none
  smallBusiness := false
  occRole := none
  occDelivered := none
  occRegistered := none
  occOtherUnit := false
  multiFamily := false
  registrantOwned := none
  demolition := false
  landMortgage := none
  builtOn := none
  raisedOn := none
  encumberedOn := none
  acquired := none
  cancelledOn := none
  restoredOn := none
  restoredOnObjection := false
  rivalInterests := []
  viaOther := false
  viaConsent := false
  viaDelivered := none
  viaRegistered := none
  leftOnSublet := none
  rescindedOn := none
  rehabFiled := none
  dischargedOn := none
  notRealized := false
  coTenancy := false
  coDelivered := none
  coRegistered := none
  claimAssignedOn := none
  debtLease := false
  usedAsHome := false
  convertedAfterLien := false
  unregisteredHouse := false
  landByLessor := false
  landOnlySale := false
  ownAuction := false
  tenantOnRecord := false
  paidSaleDate := none
  unitHouse := false
  unitEntry := none
  unitOnRecord := none
  lotEntry := none
  lotAsReported := false
  relabeledOn := none
  relabelFixedOn := none
  labelAsBuilt := false
  labelAsLedger := false
  labelAsRegistry := false
  denialPlea := none
  shortfallByOwnAct := false
  lessorTitleOn := none
  titleFirst := false
  shownAsNonOwner := false
  ownerUntil := none
  movedAway := none
  movedBack := none
  stayedOn := false
  balancePaid := none
  lessorNominee := false
  rivalAttaches := false
  tenantBoughtOn := none
  labelStillClear := False
  partOfUnit := False

/-! ## 적용 범위: 법 제2조 -/

/-- 법 제2조: 주거용 건물의 전부 또는 일부의 임대차다. 일부가 주거 외의 목적으로 쓰여도 같다(후문).
[법리 actual_use] 주거용 건물인지는 공부상의 표시가 아니라 실지용도로 정한다(95다51953, 87다카2024).
임차 부분 전부가 주거로 쓰이면(`usedAsHome`) 주거용 건물이다. 겸용 건물처럼 여러 사정을 아울러 정하는 경우는
평가(`residentialUse`)로 받는다. -/
def Housing (w : World) : Prop :=
  w.premises = .dwelling ∨ (w.premises ≠ .dwelling ∧ w.residentialUse) ∨ w.usedAsHome = true

/-- 이 법이 적용되는 임대차다(법 제2조, 제3조 제1항 "임대차"). -/
def LeaseCovered (w : World) : Prop :=
  w.leased = true ∧ Housing w

/-- [법리 debt_deposit_lease] 기존 채권을 보증금으로 돌려 맺은 임대차라는 사정만으로 이 법의 보호 대상에서 빠지지 않는다
(2001다47535). 사용·수익할 목적 없이 외관만 만든 경우(`Sham`)와 소액임차인 제도를 악용한 경우(`Abuse`)는 따로 본다. -/
def DebtLeaseCovered (w : World) : Prop := LeaseCovered w ∧ w.debtLease = true

/-- [법리 use_change_after_lien] 담보물권이 설정된 뒤에 주거용으로 용도가 바뀐 건물의 임차인에게도 이 법이 적용된다
(2009다26879). 임대차 때의 용도만 본다(`Housing`). -/
def CoveredAfterConversion (w : World) : Prop := LeaseCovered w ∧ w.convertedAfterLien = true

/-! ## 대항력: 법 제3조 제1항 (법률 제3379호 1981. 3. 5. 시행, 문언은 제8923호까지 같은 뜻) -/

/-- 날짜 `d`까지 주택의 인도와 주민등록을 모두 마쳤다(제3조 제1항 전문의 요건). -/
def RequisitesBy (w : World) (d : Nat) : Prop :=
  ∃ x y : Nat, w.delivered = some x ∧ w.registered = some y ∧ x ≤ d ∧ y ≤ d

/-- 대항요건을 갖췄다(언제인지는 묻지 않는다). [법리 family_registration] 주민등록은 임차인 본인뿐 아니라 배우자·자녀 등 가족의
주민등록을 포함한다(87다카3093, 95다30338. `World.registered`의 설명). -/
def Perfected (w : World) : Prop := ∃ d : Nat, RequisitesBy w d

/-- 제3조 제1항: 인도와 주민등록을 마친 "그 다음 날부터" 제3자에 대하여 효력이 생긴다.
`r`일에 권리를 취득한 제3자에게 효력이 있으려면 `r` 전날까지 요건을 갖췄어야 한다.
[법리] 다음 날 오전 0시부터 효력이 생기므로 요건을 갖춘 다음 날 등기된 권리보다 앞선다(99다9981). -/
def EffectiveBefore (w : World) (r : Nat) : Prop :=
  ∃ d : Nat, d < r ∧ RequisitesBy w d

/-- 대항력을 견줄 기준일. 양수인·담보물권자·그 밖의 권리자에게는 그 권리 취득일이다.
[법리 auction_senior] 경매 매수인에게는 매각으로 소멸하는 최선순위 권리의 등기일이다. 그보다 뒤에 대항력을 갖춘 임차권은
함께 소멸하고 매수인은 제3조의 양수인이 아니다(99다59306, 86다카1936. 법 제3조의5 단서의 "대항력이 있는 임차권").
[법리 attachment_before_lease] 최선순위 권리가 가압류이고 그 본안판결의 집행으로 경매되었으면 가압류등기일이다. 그 뒤에 임차한
사람은 가압류의 처분금지효 때문에 경락인에게 임대차를 주장할 수 없다(83다카116). -/
def refDate (w : World) : Option Date :=
  match w.rival with
  | .auctionBuyer => w.seniorDate
  | _ => w.rivalDate

/-- [조문·법리 preact_provisional] 법률 제3379호 부칙 제2항 단서(제3조는 법 시행 전에 물권을 취득한 제3자에게 효력이 없다)의 짝이다.
상대방의 물권 취득이 1981. 3. 5. 전 가등기에 기한 본등기가 아니다. 본등기의 순위는 가등기일이므로
그런 상대방은 법 시행 전에 물권을 취득한 제3자다(83다카2131). 본등기로 취득할 수 있는 양수인·담보물권자에게만 묻는다. -/
def NotPreActProvisional (w : World) : Prop :=
  (w.rival = .transferee ∨ w.rival = .secured) → ∀ p : Nat, w.provisionalDate = some p → 19810305 ≤ p

theorem notPreAct_of_auctionBuyer (w : World) (h : w.rival = .auctionBuyer) : NotPreActProvisional w := by
  intro hk; rw [h] at hk; rcases hk with hk | hk <;> cases hk

/-! ## 권리를 막는 사유 (법리) -/

/-- [법리 sham_lease] 대항력·우선변제권을 얻은 것처럼 외관만 만들고 실제로 주거용으로 사용·수익할 목적이 없는 임대차계약은
통정허위표시여서 무효이고 이 법의 보호를 받지 못한다(2000다24184, 2003다21445. 민법 제108조 제1항). -/
def Sham (w : World) : Prop := w.leased = true ∧ w.sham

/-- [법리 lessor_authority] 이 법이 적용되는 임대차는 소유자인 임대인 또는 적법한 임대권한을 가진 임대인과 맺은 것이다
(2007다38908, 2012다45689). 소유자 아닌 임대인에게 적법한 임대권한이 없으면 대항력·우선변제권을 얻지 못한다
(2012다93794: 매각대금을 내지 않은 최고가매수신고인에게서 임차한 사람). -/
def NoTitle (w : World) : Prop := w.lessor = .nonOwner ∧ ¬ w.lessorAuthorized

/-- [법리 registration_notice] 주민등록이 임대차를 공시하는 효력이 있는지는 일반 사회통념상 그 주민등록으로 임차인이 그
건물에 주소를 가진 사람으로 등록되어 있다고 인식할 수 있는지에 따라 정한다(87다카1573, 2000다1549, 99다59306).
`r`일 전의 어느 날에도 그렇게 인식할 수 없었다. -/
def NoNoticeBefore (w : World) (r : Nat) : Prop := ∀ d : Nat, d < r → ¬ w.regPublic d

/-- [법리 requisites_kept] 대항요건은 대항력을 유지하기 위해서도 계속 있어야 한다(2000다37012, 2003다25461).
상대방이 권리를 취득하기 전에 임차인이 스스로 주민등록을 옮기거나 점유를 그만두었다(`lostDate`의 설명을 본다). -/
def OppLost (w : World) : Prop :=
  ∃ l r : Nat, w.lostDate = some l ∧ w.rivalDate = some r ∧ l < r

/-- [법리 demand_estoppel] 임차인이 보증금 전액의 배당요구를 했고, 매수인이 이를 믿어 보증금을 인수하지 않을 것을 전제로
매수했는데, 임차인이 스스로 한 일 때문에 배당받지 못하게 된 뒤 매수인에게 대항력을 주장하는 것은 금반언·신의칙(민법 제2조)에
어긋나 허용되지 않는다(2000다24078, 2016다248431). 순위가 늦어 배당받지 못한 잔액으로 대항하는 것은 막지 않는다(`Residual`).
입장 변경을 정당화할 특별한 사정(2000다24078)이 있는 경우는 보지 않는다. -/
def DemandEstoppel (w : World) : Prop :=
  w.rival = .auctionBuyer ∧ w.demandedAll = true ∧ w.shortfallByOwnAct = true ∧ w.buyerReliedOnDemand

/-- 대항력을 막는 사유가 있다. -/
def OppDefeated (w : World) : Prop :=
  Sham w ∨ NoTitle w ∨ (∃ r : Nat, refDate w = some r ∧ NoNoticeBefore w r) ∨ OppLost w ∨ DemandEstoppel w

/-! ## 권리를 막는 그 밖의 사유 (2027-01 추가)

`OppDefeated`·`PriDefeated`·`SmallDefeated`의 뜻은 바꾸지 않고, 새 사유를 `OppBarred`·`PriBarred`·`SmallBarred`에
따로 모은다. 두 묶음 모두 `Opposable` 등을 막는다. -/

/-- [법리 full_payment_no_residual] 대항력과 우선변제권을 겸유한 임차인이 우선변제권을 선택해 보증금 전액에 관해 배당요구를 했고 그 순위에
따라 전액을 배당받을 수 있으면, 매수인에게 보증금을 반환받을 때까지 임대차의 존속을 주장할 수 없다(97다11195).
임차권은 임차인에 대한 배당표가 확정될 때까지는 소멸하지 않아 그때까지 명도를 거절할 수 있다
(97다11195, 2003다23885). 이 술어는 그 유예를 말하지 않는다. 그래서 `OppBarred`에 넣지 않는다
(넣으면 배당표가 확정되기 전에도 `Opposable`이 거짓이 되어 위 법리와 어긋난다). 목표로 쓰면 약한 목표다. -/
def NoResidual (w : World) : Prop :=
  w.rival = .auctionBuyer ∧ w.demandedAll = true ∧
    ∃ dep p : Nat, w.deposit = some dep ∧ w.payable = some p ∧ dep ≤ p

/-- [법리 priority_ends_with_sale] 임차인이 앞선 경매절차에서 보증금 전액에 관해 우선변제권을 행사했으면, 전액을 배당받지 못했더라도
우선변제권은 그 경락으로 소멸하고 뒤의 경매절차에서 행사할 수 없다(98다2754, 98다4552, 2005다21166).
집행권원으로 스스로 강제경매를 신청한 것도 우선변제권의 행사다(2013다27831, 2005다21166). -/
def PriExtinguished (w : World) : Prop :=
  (∃ e : Exercise, w.priorExercise = some e) ∧ w.priorSold = true

/-- 법인 임차인이 이 법의 보호를 받는 예외. 제3조 제2항(법률 제8583호 2007. 11. 4. 시행): 전세임대주택을 지원하는 법인이
선정한 입주자가 인도와 주민등록을 마쳤다. 제3조 제3항(법률 제12043호 2014. 1. 1. 시행): 중소기업인 법인이 선정한
직원이 인도와 주민등록을 마쳤다. [법리 employee_not_director] 그 직원에는 대표이사·사내이사로 등기된 사람이 들지 않는다(2023다226866).
막는 쪽(`CorpBar`)에서 쓰므로 시행 시기는 묻지 않는다(시기를 넣으면 더 넓게 막게 된다). -/
def CorpExempt (w : World) : Prop :=
  (∃ x y : Nat, w.occDelivered = some x ∧ w.occRegistered = some y) ∧
  ((w.corp = some .publicHousing ∧ w.occRole = some .designated) ∨
   (w.smallBusiness = true ∧ w.occRole = some .employee))

/-- [법리 corp_no_registration] 법인은 주민등록을 할 수 없어, 제3조 제2항·제3항의 경우가 아니면 제3조의 보호를 받지 못한다
(96다7236, 2003다2918, 2024다215542). 제3조의2 제1항이 그 두 경우의 법인만 "임차인"에 넣고 "이하 같다"고 하므로, 제6조의3의
계약갱신 요구권도 없다(2023다226866). -/
def CorpBar (w : World) : Prop := (∃ k : CorpKind, w.corp = some k) ∧ ¬ CorpExempt w

/-- [법리 owner_extinguishes] 대항력을 갖춘 임차인이 임차주택의 소유자가 되면 그 주민등록은 소유권이전등기가 마쳐진 뒤에는 임대차의
공시방법이 될 수 없고 대항력은 소유권 취득 시에 소멸한다. 우선변제권도 잃는다(2025다213466).
[법리 occupant_owner_extinguishes] 제3조 제2항의 입주자가 소유자가 된 때도 같고, 이때 법인은 대항력과 우선변제권을 잃는다(2025다210305).
주민등록을 마친 뒤에 소유권을 취득한 경우만 말한다. 집을 팔고 임차한 사람은 여기에 들지 않는다. -/
def OwnerExtinguished (w : World) : Prop :=
  w.leased = true ∧ ∃ o y : Nat, w.registrantOwned = some o ∧
    (w.registered = some y ∨ w.occRegistered = some y) ∧ y < o

/-- [법리 land_owner_not_third_party] 건물 임차권의 대항력은 건물에 관한 것이다. 건물이 토지사용권을 갖추지 못해 토지소유자가 건물 철거와 대지
인도를 구할 수 있으면, 임차인은 대항력을 들어 토지소유자의 퇴거청구에 대항할 수 없다(2010다43801).
토지사용권이 없다는 점은 철거·인도를 명하는 확정판결이 있는 경우로 좁혀 적었다. -/
def LandOwnerBar (w : World) : Prop := w.rival = .landOwner ∧ w.demolition = true

/-- [법리 indirect_possessor_registration] 실제로 거주하지 않는 간접점유자인 임차인 자신의 주민등록은 대항요건이 되지 못한다. 점유매개관계에 기해
실제로 거주하는 직접점유자가 주민등록을 마쳐야 한다(2000다55645).
이 사유가 있어도 날짜만 보는 `Perfected`는 참일 수 있다. -/
def IndirectUnregistered (w : World) : Prop := w.viaOther = true ∧ w.viaRegistered = none

/-- [법리 claim_assignee] 임차권과 분리된 보증금반환채권만 양수한 사람은 제3조의2 제2항의 "임차인"이 아니어서 우선변제권을 행사할 수
없다(2010다10276). 법률 제12043호가 2013. 8. 13. 신설한 제3조의2 제7항은 금융기관 등의 승계를 인정하나 그날 이후
보증금반환채권을 양수한 경우부터 적용한다(부칙 제1조 단서·제4조). 그래서 그 전의 양수만 말한다. -/
def AssigneeBar (w : World) : Prop := ∃ d : Nat, w.claimAssignedOn = some d ∧ d < 20130813

/-! ### 주민등록의 기재에서 바로 공시 효력이 없다고 정해지는 경우 (2027-01 강도 점검)

`NoNoticeBefore`는 인식할 수 있는지를 평가(`regPublic`)로 받는다. 아래 다섯은 판례가 사안을 가려 정해 둔 것이어서
주민등록에 무엇이 적혔는지(사실)만으로 정해진다. 상대방이 그 주민등록이 그 주택을 가리킴을 알았는지, 임차인이 바르게
적으려 했는지는 따지지 않는다(2000다8069, 2003다10940. 신의칙에 어긋나는 경우는 `denialBarred`). -/

/-- [법리 unit_number_needed] 세대별로 구분된 공동주택의 임차인이 동·호수 없이 지번만으로 주민등록을 했으면, 제3자가 그
세대에 주소를 가진 것으로 인식할 수 없어 공시방법이 되지 못한다(95다46104, 95다48421). 동·호수가 오른 날부터 효력이 있다.
다가구용 단독주택은 지번만 적으면 된다(97다47828). 바르게 신고했는데 담당공무원이 빠뜨린 경우도 말하지 않는다(91다18118).
[법리 report_as_accepted] 신고서를 냈다가 수리되기 전에 고쳐 고친 신고서가 수리되었으면 고친 내용대로 신고한 것이다
(2006다17850, 2006다9255). -/
def UnitUnnoticed (w : World) (r : Nat) : Prop :=
  w.unitHouse = true ∧ (w.unitEntry = some .notWritten ∨ w.unitEntry = some .struckOut) ∧
    ∃ u : Nat, w.unitOnRecord = some u ∧ r ≤ u

/-- [법리 lot_number_wrong] 임차인 쪽이 신고한 대로 실제 지번과도 등기부상 지번과도 다른 지번에 된 주민등록은 공시방법이
되지 못한다. 실제 지번에 맞게 정리된 뒤에야 대항력이 생긴다(87다카1573, 2000다8069). -/
def LotUnnoticed (w : World) : Prop := w.lotEntry = some .neither ∧ w.lotAsReported = true

/-- [법리 relabeled_registry] 소유권보존등기 전에 마친 주민등록의 표시가 그때의 현황과 맞았더라도, 그 뒤 등기부의 표시가
달라졌으면 달라진 표시를 전제로 등기부상 이해관계를 가진 제3자에게는 공시방법이 되지 못한다. 건축물대장의 기재에 근거한
신고라는 등의 특별한 사정(`labelStillClear`)이 있으면 그렇지 않다(99다15597, 2003다10940). 다만 세대별로 구분된 공동주택으로
등기되었는데 주민등록에 동·호수가 아예 없으면, 그것으로는 어느 세대인지 인식할 수 없으므로(`UnitUnnoticed`의 법리) 그런 사정을 묻지
않는다. 건축물대장에 다가구용 단독주택으로 오른 건물은 지번만 적으면 되므로 여기의 공동주택이 아니다(2001다80204).
소유권보존등기 때 표시가 달라진 경우만 말한다. 다가구용 단독주택으로 등기되었다가 나중에 다세대주택으로 바뀐
경우는 여기에 들지 않는다. -/
def RelabelUnnoticed (w : World) (r : Nat) : Prop :=
  (∃ y c f : Nat, w.registered = some y ∧ w.relabeledOn = some c ∧ w.relabelFixedOn = some f ∧
    y < c ∧ c ≤ r ∧ r ≤ f) ∧
  (¬ w.labelStillClear ∨ (w.unitHouse = true ∧ w.unitEntry = some .notWritten))

/-- [법리 owner_registration] 주택의 소유자로 등기된 사람이 그 주택에 한 주민등록은, 소유권등기가 다른 사람에게 넘어가기 전에는
임차권을 매개로 한 점유임을 제3자가 인식하기 어려워 임대차의 공시방법이 되지 못한다(98다32939, 99다59306, 2024다268508).
넘어간 날에야 공시방법이 되므로 그날 등기된 권리보다 앞서지 못한다(99다59306). -/
def OwnerUnnoticed (w : World) (r : Nat) : Prop := ∃ t : Nat, w.ownerUntil = some t ∧ r ≤ t

/-- [법리 re_registration] 대항요건을 갖춘 임차인이 잠시라도 주민등록을 다른 곳으로 옮겼으면 대항력은 그때 소멸하고, 다시
전입해도 소급하여 회복되지 않으며 재전입한 때부터 새로운 대항력이 생긴다(97다43468, 98다34584). 그래서 재전입한 날까지
권리를 얻은 상대방에게는 주장할 수 없다. 확정일자를 언제 갖췄는지는 묻지 않는다. 다만 주민등록을 옮기기 전에 소유권을 취득한
양수인·매수인은 이미 임대인의 지위를 승계했으므로 여기에 들지 않는다(`OppLost`도 취득 전에 잃은 경우만 말한다). -/
def MovedBackLate (w : World) (r : Nat) : Prop :=
  ∃ m b : Nat, w.movedAway = some m ∧ w.movedBack = some b ∧ m < b ∧ r ≤ b ∧
    (w.rival = .transferee ∨ w.rival = .auctionBuyer → ∃ p : Nat, w.rivalDate = some p ∧ m < p)

/-- 기준일 `r`의 상대방에게 주민등록의 기재만으로 공시 효력이 없다고 정해진다. -/
def EntryUnnoticed (w : World) (r : Nat) : Prop :=
  UnitUnnoticed w r ∨ LotUnnoticed w ∨ RelabelUnnoticed w r ∨ OwnerUnnoticed w r ∨ MovedBackLate w r

/-- [법리 knowledge_not_bad_faith] 상대방이 임차인이 있음을 알고 담보권을 얻었거나 입찰했다는 사정만으로는, 그 상대방이 대항력이
없다고 주장하는 것이 신의칙에 어긋나지 않는다(89다카18648, 99다59306, 2007다33224). 임차인이 든 사정이 그것뿐이면 그 주장은 서지 않는다.
주민등록이 잘못된 것까지 알면서 그만큼 싼 값에 얻고 부당한 이익을 노린 경우 등은 `denialBarred`로 본다. -/
def PleaFails (w : World) : Prop := w.denialPlea = some .knewLease

/-- [법리 no_succession_without_opposability] 매수인이 소유권을 얻기 전에 임차인이 대항력을 잃었으면 임대인의 지위가 승계되지 않고
종전 임대인이 보증금반환의무를 진다(2020다276914). [법리 tenant_may_decline] 대항할 수 있는 임차인도 승계를 원하지 않으면 그
구속을 면할 수 있으므로(94다37646), 스스로 전출하고 종전 임대인에게 보증금을 청구하는 것은 신의칙에 어긋나지 않는다(2020다276914). -/
def PriorLessorLiable (w : World) : Prop := (w.rival = .transferee ∨ w.rival = .auctionBuyer) ∧ OppLost w

/-- 대항력을 막는 그 밖의 사유가 있다. -/
def OppBarred (w : World) : Prop :=
  CorpBar w ∨ OwnerExtinguished w ∨ LandOwnerBar w ∨ IndirectUnregistered w ∨
    ∃ r : Nat, refDate w = some r ∧ EntryUnnoticed w r

/-- 확정일자 우선변제권을 막는 그 밖의 사유가 있다. -/
def PriBarred (w : World) : Prop :=
  PriExtinguished w ∨ CorpBar w ∨ OwnerExtinguished w ∨ IndirectUnregistered w ∨ AssigneeBar w ∨
    ∃ r : Nat, w.rivalDate = some r ∧ EntryUnnoticed w r

/-! ## 대항력의 요건과 주장 -/

/-- 제3조 제1항의 요건 충족: 그 상대방의 기준일 전에 대항요건을 갖췄다. 막는 사유는 보지 않는다.
법률 제3379호 부칙 제2항 단서: 법 시행(1981. 3. 5.) 전에 물권을 취득한 제3자에게는 효력이 없다. -/
def OppRequisites (w : World) : Prop :=
  LeaseCovered w ∧ ∃ r : Nat, refDate w = some r ∧ EffectiveBefore w r ∧
    (w.rival = .creditor ∨ w.rival = .unsecured ∨ 19810305 ≤ r) ∧ NotPreActProvisional w

/-- 임차인이 그 상대방에게 임대차의 효력을 주장할 수 있다: 요건을 갖췄고 대항력을 막는 사유가 없다.
[법리] 신의칙·금반언 위반은 당사자의 주장이 없어도 법원이 직권으로 판단할 수 있다(88다카17181, 2023다214993).
그래서 상대방이 주장했는지를 조건으로 두지 않는다. 막는 사유는 `OppDefeated`와 `OppBarred`가 담은 것까지다. -/
def Opposable (w : World) : Prop := OppRequisites w ∧ ¬ OppDefeated w ∧ ¬ OppBarred w

/-! ## 다툰 점을 드러내는 명제

`Perfected`·`OppRequisites`·`PriRequisites`는 날짜 요건만 본다. 법원이 아래 점을 다툼 속에서 판단한 쟁점은
목표에 그 명제를 함께 적는다. 다투지 않은 쟁점에는 요구하지 않는다. -/

/-- [법리 registration_notice] 제3자가 그 주민등록으로 임차인이 그 주택에 주소를 가진 것으로 인식할 수 있으므로 주민등록이
임대차의 공시방법으로 유효하다(2000다1549, 99다59306). -/
def RegNotice (w : World) : Prop := ∃ y : Nat, w.registered = some y ∧ w.regPublic y

/-- [법리] 상대방의 기준일 전에 주민등록에 공시 효력이 있었다. -/
def Noticed (w : World) : Prop := ∃ r : Nat, refDate w = some r ∧ ∃ d : Nat, d < r ∧ w.regPublic d

/-- 주민등록의 동·호수 표시에서 바로 공시방법으로 유효하다고 정해지는 두 경우. 등기부의 표시와 글자가 똑같지 않아도 된다.
[법리 label_as_ledger] 건물의 실제 표시(현관문)와 건축물대장의 표시에 맞게 전입신고했으면, 등기부에 층 표시 등이 더 적혀
있어도 유효하다(2002다1796. 공동주택은 건축물대장에 의한 동·호수를 적는다: 구 주민등록법시행령 제5조 제5항).
[법리 unit_part_registration] 등기부상 한 호실의 일부를 임차했으면 그 호실로 한 전입신고가 유효하다(2002다20957). -/
def LabelNotice (w : World) : Prop :=
  (∃ y : Nat, w.registered = some y) ∧
    ((w.labelAsBuilt = true ∧ w.labelAsLedger = true) ∨ (w.labelAsRegistry = true ∧ w.partOfUnit))

/-- [법리 involuntary_move] 주민등록이 옮겨졌어도 임차인의 의사와 책임 없이 옮겨진 것이면 대항력이 유지된다(2000다37012). -/
def MovedAgainstWill (w : World) : Prop := (∃ m : Nat, w.movedDate = some m) ∧ w.againstWill

/-- [조문·법리 substitute_report] 외국인등록·체류지 변경신고(출입국관리법 제88조의2 제2항)와 국내거소신고·거소이전신고는
제3조 제1항의 주민등록과 같은 효력이 있다(2015다254224, 2014다218030). [법리 family_registration, alt_report_by_family]
주민등록에는 가족의 주민등록이 들고, 재외국민인 임차인의 동거 가족이 한 외국인등록·거소신고도 같다(2014다218030, 2015다14136).
* 제88조의2 제2항은 법률 제6745호(2002. 12. 5. 공포, 2003. 3. 6. 시행)가 신설했다. 부칙에는 시행일만 있다.
  그래서 신고일이 2003. 3. 6. 이후인 경우만 말한다. 그 전에 한 신고가 시행일부터 효력을 갖는지는 정하지 않았다.
* 외국국적동포의 국내거소신고는 재외동포법 제10조 제4항(법률 제6015호, 1999. 12. 3. 시행)이 외국인등록으로
  보아 제88조의2 제2항에 닿는다.
* 재외국민의 국내거소신고에는 이를 정한 조문이 없다(재외동포법 제9조는 증명서를 갈음할 뿐이고 제10조 제4항은
  외국국적동포만 말한다). [법리 overseas_national_report] 같은 효력은 법원의 유추적용이다(2015다254507). -/
def AltPerfected (w : World) : Prop :=
  ∃ x y : Nat, w.delivered = some x ∧ w.altReport = some y ∧ 20030306 ≤ y

/-! ## 확정일자 우선변제권: 법 제3조의2 제2항 (법률 제4188호 1989. 12. 30. 신설 당시 제1항, 제5641호부터 제2항) -/

/-- 임차인의 우선변제권이 `r`일에 취득된 권리보다 앞선다: `r` 전날까지 대항요건을 갖추고 `r` 전에 확정일자를 받았다.
[조문·법리 fixed_date_basis] 제3조의2 제2항(구 제1항). 확정일자를 대항요건과 같은 날 또는 그 전에 갖췄으면 우선변제권은 대항요건을 갖춘 다음 날을 기준으로
생긴다(97다22393, 98다26002). 확정일자와 상대방 권리의 등기가 같은 날이면 앞선다고 보지 않는다. -/
def PriorityBefore (w : World) (r : Nat) : Prop :=
  EffectiveBefore w r ∧ ∃ f : Nat, w.fixedDate = some f ∧ f < r

/-- [법리 deposit_not_needed] 우선변제권에는 대항요건과 확정일자만 있으면 되고 보증금이 모두 지급되어 있을 필요는 없다. 나머지를 상대방의
권리 취득 뒤에 냈어도 대항요건과 확정일자를 갖춘 때를 기준으로 전액에 관해 우선한다(2017다212194). 그런 사안이라는 것을 말한다. -/
def PaidLate (w : World) : Prop := ∃ b r : Nat, w.balancePaid = some b ∧ w.rivalDate = some r ∧ r ≤ b

/-- [법리 fixed_date_carries] 대항력이 재전입한 때부터 새로 생기더라도(`MovedBackLate`), 전출 전에 확정일자를 갖췄고 임대차가 동일성을
유지하면 확정일자를 다시 받을 필요가 없다(98다34584). 계속 거주하며 주민등록만 옮긴 경우로 좁혀 적었다. -/
def FixedDateCarried (w : World) : Prop :=
  w.stayedOn = true ∧ ∃ f m b : Nat, w.fixedDate = some f ∧ w.movedAway = some m ∧ w.movedBack = some b ∧ f ≤ m ∧ m < b

/-- [법리 equal_with_prior_attacher] 확정일자를 갖춰 우선변제권을 얻은 임차인은 담보권자와 비슷하므로, 확정일자보다 앞선 가압류채권자에게는
우선하지 못하고 채권액에 비례해 평등하게 배당받는다. 대항요건을 먼저 갖췄어도 확정일자를 받은 날로 선후를 정한다(92다30597). -/
def EqualWithAttacher (w : World) : Prop :=
  w.rival = .creditor ∧ w.rivalAttaches = true ∧ Perfected w ∧
    ∃ r f : Nat, w.rivalDate = some r ∧ w.fixedDate = some f ∧ r < f

/-- 우선변제의 요건이 이어져야 할 종기. 배당요구의 종기다.
[법리 last_sale_date] 구 민사소송법 절차에서 다시 경매했으면 그 종기인 경락기일은 배당할 경락대금을 낸 경락인에 대한
마지막 경락기일이다. 앞선 경락기일이 아니다(2000다61466). -/
def CutoffIs (w : World) (c : Nat) : Prop := w.demandCutoff = some c ∨ w.paidSaleDate = some c

/-- [법리 requisites_until_cutoff] 인도와 주민등록은 우선변제권 취득 때뿐 아니라 배당요구의 종기(구법: 경락기일)까지 계속
있어야 한다(95다44597, 2007다17475, 2000다61466). 그 종기가 되기 전에 임차인이 스스로 주민등록을 옮기거나 점유를 그만두었다.
종기 당일에 잃은 경우는 판결문으로 확인하지 못해 넣지 않는다. -/
def PriLost (w : World) : Prop :=
  ∃ l c : Nat, w.lostDate = some l ∧ CutoffIs w c ∧ l < c

/-- [법리 requisites_until_cutoff] 배당요구의 종기까지 요건을 유지했다: 요건을 잃은 날이 있더라도 종기 전이 아니다. -/
def KeptToCutoff (w : World) : Prop :=
  ∃ c : Nat, w.demandCutoff = some c ∧ ∀ l : Nat, w.lostDate = some l → c ≤ l

/-- 구 법 제3조의2 제1항 단서가 적용되는 시기(법률 제4188호 1989. 12. 30. 시행 ~ 제5641호 1999. 3. 1. 시행 전).
어느 날짜로 가르는지 부칙에 없어 배당요구의 종기(경락기일)로 가른다. -/
def ProvisoOn (w : World) : Prop :=
  ∃ c : Nat, w.demandCutoff = some c ∧ 19891230 ≤ c ∧ c < 19990301

/-- [법리 merger_ends_lease] 대항요건을 갖춘 임차인이 임차주택을 스스로 경락받아 대금을 내면, 임대인의 지위를 승계하여 보증금반환채권이
혼동으로 소멸하므로 임대차는 종료된 상태가 된다(97다28650, 혼동으로 채권이 소멸한다는 것은 96다38216). 그래서 `TermBar`에 걸리지 않는다.
경매가 아니라 매매로 취득해 뒤 순위 저당권이 남은 경우는 다르다(2000다12693). -/
def EndedByMerger (w : World) : Prop := Perfected w ∧ ∃ d : Nat, w.tenantBoughtOn = some d

/-- 구 법 제3조의2 제1항 단서(제8조 제2항이 준용): 임차인이 주택의 양수인에게 대항할 수 있으면 임대차가
종료된 뒤가 아니면 우선변제를 청구하지 못한다(97다28407이 옮긴 문언). -/
def TermBar (w : World) : Prop :=
  ProvisoOn w ∧ (∃ s : Nat, w.seniorDate = some s ∧ EffectiveBefore w s) ∧ ¬ w.leaseOver

/-- 확정일자 우선변제권을 막는 사유가 있다. -/
def PriDefeated (w : World) : Prop :=
  Sham w ∨ NoTitle w ∨ (∃ r : Nat, w.rivalDate = some r ∧ NoNoticeBefore w r) ∨ PriLost w ∨ TermBar w

/-- 제3조의2 제2항의 요건 충족: 대항요건과 확정일자를 그 상대방(후순위권리자 그 밖의 채권자)보다 앞서 갖췄다.
막는 사유는 보지 않는다.
법률 제4188호 부칙 제3항: 1989. 12. 30. 전에 담보물권을 취득한 자에게는 종전 규정(우선변제권 없음)에 의한다. -/
def PriRequisites (w : World) : Prop :=
  LeaseCovered w ∧
  ((w.rival = .unsecured ∧ Perfected w ∧ ∃ f : Nat, w.fixedDate = some f) ∨
   ((w.rival = .secured ∨ w.rival = .creditor) ∧
     ∃ r : Nat, w.rivalDate = some r ∧ PriorityBefore w r ∧ (w.rival = .secured → 19891230 ≤ r)))

/-- [조문·법리 land_proceeds] 제3조의2 제2항의 환가대금에는 대지의 환가대금이 들고, 주택과 따로 대지만 경매되어도 임차인은
대지의 환가대금에서 우선변제받는다. 임대차 성립 때 임대인의 소유였던 대지가 뒤에 양도되었어도 같다(2012다45689, 99다25532,
2004다26133 전원합의체). 대지 저당권 설정 때 건물이 이미 있었어야 한다(99다25532. 아니면 `LandBar`).
[법리 unregistered_house] 이 법은 주택이 등기를 마친 건물인지 가리지 않으므로 미등기 주택이어도 같다(2004다26133
전원합의체가 2001다39657을 변경했다). -/
def LandReach (w : World) : Prop :=
  w.landOnlySale = true ∧ w.landByLessor = true ∧
    ∃ m b : Nat, w.landMortgage = some m ∧ w.builtOn = some b ∧ b ≤ m

/-- [법리 own_auction_is_exercise] 우선변제권이 있는 임차인이 확정판결 등 집행권원으로 스스로 강제경매를 신청한 것은 우선변제권의
행사다(2005다21166, 2013다27831). [법리 own_auction_no_demand] 이때 대항요건과 확정일자가 현황조사보고서·매각물건명세서에 적힌
상태로 매각되었으면 따로 배당요구를 하지 않았어도 배당절차에서 우선하여 배당받는다(2013다27831). -/
def OwnAuctionClaim (w : World) : Prop := w.ownAuction = true ∧ w.tenantOnRecord = true

/-- 임차인이 환가대금에서 그 상대방보다 우선하여 보증금을 변제받을 수 있다: 요건을 갖췄고 막는 사유가 없다. -/
def Priority (w : World) : Prop := PriRequisites w ∧ ¬ PriDefeated w ∧ ¬ PriBarred w

/-! ## 대항력이 유지되거나 다른 방법으로 갖춰지는 경우 (2027-01 추가)

아래는 모두 막는 사유를 보지 않는다. 그래서 목표로 쓰면 약한 목표다. -/

/-- [법리 residual_opposable] 우선변제권을 선택해 보증금 전액에 관해 배당요구를 했어도 순위에 따른 배당으로 전액을 받을 수 없었으면,
배당받을 수 있었던 금액을 뺀 잔액에 관해 매수인에게 임대차의 존속을 주장할 수 있다
(96다53628, 97다11195, 98다4552, 2005다21166. 법률 제5641호가 신설한 제3조의5 단서가 같은 뜻을 명문으로 했다). -/
def Residual (w : World) : Prop :=
  OppRequisites w ∧ w.rival = .auctionBuyer ∧ w.demandedAll = true ∧
    ∃ dep p : Nat, w.deposit = some dep ∧ w.payable = some p ∧ p < dep

/-- [법리 cancel_restored] 직권말소된 주민등록이 임차인의 이의 제기로 재등록되어 주민등록을 유지할 의사가 드러났으면 대항력은 소급하여
유지된다. 다만 말소 뒤 재등록 전에 주민등록이 없는 것으로 믿고 새로 이해관계를 맺은 제3자에게는 주장할 수 없다
(2002다20957, 2003다25461, 2007다54023). 상대방의 이해관계가 모두 말소 전이거나 재등록 뒤인 경우만 말한다.
그 사이에 이해관계를 맺었으나 선의가 아닌 상대방의 경우는 정하지 않았다. -/
def CancelCured (w : World) : Prop :=
  ∃ c r : Nat, w.cancelledOn = some c ∧ w.restoredOn = some r ∧ w.restoredOnObjection = true ∧
    w.rivalInterests ≠ [] ∧ ∀ i : Nat, i ∈ w.rivalInterests → i < c ∨ r ≤ i

/-- [법리 hold_until_settled] 전액을 배당받을 수 있어 보증금 반환 때까지의 존속은 주장할 수 없는(`NoResidual`) 임차인이라도, 대항력을
갖췄으면 그 임차인에 대한 배당표가 확정될 때까지는 임차권이 소멸하지 않아 매수인에게 명도를 거절할 수 있다
(97다11195, 2003다23885). 두 가지를 함께 말한다. 배당표가 확정되었는지는 보지 않는다. -/
def HoldUntilSettled (w : World) : Prop := OppRequisites w ∧ NoResidual w

/-- [법리 later_title] 임대차계약 때 소유자가 아니던 임대인이 뒤에 소유권이전등기를 마쳤고, 그 전부터 임차인이 인도와 주민등록을
갖추고 있었으면, 소유자 아닌 사람이 거주하는 것으로 나타난 그 주민등록은 그때 이미 임대차를 공시하고 있었으므로 임차인은
그 등기 즉시 대항력을 취득한다. 그래서 같은 날 그 뒤에 접수된 등기보다도 앞선다(2000다58026, 2002다38361, 2018다44879). 부동산담보신탁의
위탁자가 수탁자의 승낙 없이 임대한 뒤 소유권을 회복한 경우도 같다(2018다44879). -/
def LaterTitle (w : World) : Prop :=
  LeaseCovered w ∧ w.shownAsNonOwner = true ∧ w.titleFirst = true ∧
    ∃ x y o s : Nat, w.delivered = some x ∧ w.registered = some y ∧ w.lessorTitleOn = some o ∧ refDate w = some s ∧
      x < o ∧ y < o ∧ o ≤ s ∧ 19810305 ≤ s

/-- [법리 auction_senior] 선순위 저당권보다 뒤에 대항력을 갖춘 임차권은 그 주택이 경매되면 함께 소멸한다(99다59306, 86다카1936).
아직 경매되지 않은 주택에서 그렇게 소멸할 임차권이라는 것을 말한다(99다51197). -/
def DoomedLease (w : World) : Prop := ∃ s : Nat, w.seniorDate = some s ∧ ¬ EffectiveBefore w s

/-- [법리 interested_tenant] 경매절차의 이해관계인인 "부동산 위의 권리자"(구 민사소송법 제607조 제4호)가 되는 임차인은 제3조 제1항의
인도와 주민등록을 마친 임차인이면 족하고 확정일자나 소액임차인의 요건은 필요 없다(94마2134). 매각허가 전에 스스로 권리를
증명해 신고해야 한다는 요건(99마3792, 2003마44)은 보지 않는다. 그래서 긍정하는 쪽의 목표로 쓰면 약한 목표다. -/
def InterestedTenant (w : World) : Prop := LeaseCovered w ∧ Perfected w

/-- [법리 sublessee_registration] 임차인이 직접 거주하지 않아도 임대인의 승낙을 받아 전대하고 전차인이 주택을 인도받아 자기 주민등록을 마치면
그때부터 임차인이 대항력을 취득한다(94다3155, 2005다64255. 간접점유와 직접점유자의 주민등록: 2000다55645).
기준일 전날까지 갖췄어야 하는 것은 제3조 제1항 "다음 날부터"와 같다. -/
def ViaRequisites (w : World) : Prop :=
  LeaseCovered w ∧ w.viaOther = true ∧ w.viaConsent = true ∧
    ∃ r x y : Nat, refDate w = some r ∧ w.viaDelivered = some x ∧ w.viaRegistered = some y ∧
      x < r ∧ y < r ∧ 19810305 ≤ r

/-- [법리 kept_by_sublet] 대항력을 갖춘 임차인이 임대인의 동의를 얻어 전대·양도한 경우, 전차인·양수인에게 점유가 승계되고 주민등록이
단절된 것으로 볼 수 없는 기간 안에 전입신고가 되었으면 원래의 대항력은 동일성을 유지하며 존속한다
(87다카2509, 2009다101275, 2005다64255). 임차인의 퇴거 전에 전입신고를 마쳐 단절이 전혀 없는 경우만 말한다.
전대·양도 전에 임차인이 대항요건을 갖췄어야 한다(`Perfected`). -/
def KeptBySublet (w : World) : Prop :=
  Perfected w ∧ w.viaOther = true ∧ w.viaConsent = true ∧ (∃ x : Nat, w.viaDelivered = some x) ∧
    ∃ y l : Nat, w.viaRegistered = some y ∧ w.leftOnSublet = some l ∧ y ≤ l

/-- [조문·법리] 임대인의 임대권원이 된 계약이 해제되기 전에 임차해 대항요건을 갖춘 임차인은 민법 제548조 제1항 단서의
제3자에 해당하여 해제에도 불구하고 임차권을 주장할 수 있다(96다17653, 2003다12717, 2008다65617).
[법리 rescission_third_party]
임대인에게 적법한 임대권한이 있었어야 한다. 매매계약의 이행으로 주택을 인도받은 매수인은 등기를 받기 전에도 적법하게 임대할 수
있지만(2007다38908), 해제를 해제조건으로 임대권한을 받았으면 해제로 권한을 잃어 대항할 수 없으므로(95다32037) 인도받았다는 것만으로
권한이 있다고 보지 않고 `lessorAuthorized`로 받는다. -/
def RescissionSafe (w : World) : Prop :=
  LeaseCovered w ∧ (w.lessor = .owner ∨ w.lessorAuthorized) ∧
    ∃ r : Nat, w.rescindedOn = some r ∧ EffectiveBefore w r

/-- [법리 cotenant_whole] 공동임차인 가운데 한 사람이라도 대항력 요건을 갖추면 그 대항력은 임대차 전체에 미친다. 공동임차인의 보증금
지분을 따로 정했어도 같다(2021다238650). 한 사람의 요건 구비만 말하고 상대방과의 선후는 보지 않는다. -/
def CoTenantPerfected (w : World) : Prop :=
  LeaseCovered w ∧ w.coTenancy = true ∧ ∃ x y : Nat, w.coDelivered = some x ∧ w.coRegistered = some y

/-- 제3조 제2항(법률 제8583호 2007. 11. 4. 시행): 전세임대주택을 지원하는 법인이 임차하고 선정한 입주자가 주택을 인도받고
주민등록을 마쳤다. [법리 other_unit_multifamily] 다가구용 단독주택이면 계약서에 적힌 호실과 다른 호실을 인도받았어도 된다(2025다211354).
시행 전에 인도받은 경우는 부칙에 정함이 없어 말하지 않는다. -/
def CorpPerfected (w : World) : Prop :=
  LeaseCovered w ∧ w.corp = some .publicHousing ∧ w.occRole = some .designated ∧
    (w.occOtherUnit = false ∨ w.multiFamily = true) ∧
    ∃ x y : Nat, w.occDelivered = some x ∧ w.occRegistered = some y ∧ 20071104 ≤ x

/-! ## 임대인 지위의 승계: 법 제3조 제4항(2007. 11. 3.까지 제2항, 2013. 12. 31.까지 제3항) (2027-01 추가) -/

/-- [법리 transferee_final, trustee_full_owner] "임차주택의 양수인"은 주택을 임대할 권리나 이를 수반하는 권리를 종국적·확정적으로 이전받는 사람이다.
매매·증여·경매·상속·공용징수로 소유권을 취득한 사람이 여기에 들고(93다4083), 신탁의 수탁자도 등기로 소유권을
대내외적으로 완전히 이전받으므로 든다(91다12608, 2000다70460, 2012다62561). 양도담보권자는 따로 본다. -/
def IsTransferee (w : World) : Prop := ∃ t : Acquisition, w.acquired = some t ∧ t ≠ .security

/-- [법리 security_transferee_not] 채권담보를 위해 소유권이전등기를 받은 양도담보권자는, 사용수익권을 갖는 등 특별한 사정이 없으면 양수인이
아니어서 임대인의 지위를 승계하지 않는다(93다4083). -/
def NotTransferee (w : World) : Prop := w.acquired = some .security ∧ ¬ w.securityMayLet

/-- 제3조 제4항: 대항요건을 갖춘 뒤에 임차주택을 양수한 사람은 임대인의 지위를 승계한 것으로 본다.
경매로 취득했으면 `refDate`와 같이 매각으로 소멸하는 최선순위 권리의 등기일보다 앞서야 한다(99다59306).
[법리 transferor_released] 그러면 양도인의 임대인 지위와 보증금반환채무는 소멸한다(96다38216, 95다35616, 2015다254224).
양수 전에 대항요건을 잃었으면 승계되지 않는다는 것(`PriorLessorLiable`)은 여기서 보지 않는다. -/
def LessorSucceeds (w : World) : Prop :=
  LeaseCovered w ∧ IsTransferee w ∧
    ∃ r : Nat, (if w.acquired = some .auction then w.seniorDate else w.rivalDate) = some r ∧ EffectiveBefore w r

/-- `LessorSucceeds`와 같으나, 주민등록 대신 그것과 효력이 같은 신고(`AltPerfected`)로 대항요건을 갖춘 경우다.
[법리 substitute_report, transferee_final, transferor_released] 임차주택의 소유권이 매매 등으로 넘어가기 전에 갖췄으면 양수인이 임대인의 지위를
승계하고 양도인의 보증금반환채무는 소멸한다(2015다254224). 경매로 취득한 경우는 말하지 않는다. -/
def AltSucceeds (w : World) : Prop :=
  LeaseCovered w ∧ IsTransferee w ∧ w.acquired ≠ some .auction ∧
    ∃ r x y : Nat, w.rivalDate = some r ∧ w.delivered = some x ∧ w.altReport = some y ∧ 20030306 ≤ y ∧ x < r ∧ y < r

/-- [조문·법리 nominee_lease] 명의신탁약정과 그에 따른 물권변동의 무효는 제3자에게 대항하지 못한다(부동산 실권리자명의 등기에 관한 법률
제4조 제3항). 매도인이 악의인 계약명의신탁의 명의수탁자에게서 임차해 대항요건을 갖춘 임차인은 그 제3자여서, 수탁자의 등기가
말소된 뒤 매도인에게서 소유권이전등기를 받은 명의신탁자에게 임차권을 대항할 수 있고, 그 명의신탁자는 제3조 제4항에 따라 임대인의 지위를
승계한다(2021다210720). -/
def NomineeTransferee (w : World) : Prop := w.lessorNominee = true ∧ LessorSucceeds w

/-! ## 권리가 미치는 범위 (2027-01 추가) -/

/-- [법리 increase_after_encumbrance] 저당권설정등기나 체납처분 압류등기 뒤에 임대인과 합의해 증액한 보증금으로는 그 매각의 매수인에게 대항할 수
없다(저당권: 90다카11377, 압류등기: 2010다12753). 증액 전 보증금으로 대항하는 것은 막지 않는다. -/
def IncreaseBar (w : World) : Prop :=
  w.rival = .auctionBuyer ∧ ∃ i s : Nat, w.raisedOn = some i ∧ w.encumberedOn = some s ∧ s < i

/-- [법리 land_mortgage_before_building] 대지에 저당권이 설정된 뒤에 건물이 신축되었으면 그 건물의 소액임차인·확정일자 임차인은 그 저당권자에 대한
관계에서 대지의 환가대금으로 우선변제받을 수 없다(99다25532, 2009다101275). 건물의 환가대금은 막지 않는다. -/
def LandBar (w : World) : Prop :=
  w.rival = .secured ∧ ∃ m b : Nat, w.landMortgage = some m ∧ w.builtOn = some b ∧ m < b

/-- [법리 new_building_base] 대지에 저당권이 설정된 뒤 신축된 건물에 다시 담보물권이 설정되어 함께 경매되었으면, 소액임차인의
범위를 정하는 시행령은 대지가 아니라 신축건물에 대해 담보물권을 취득한 때를 기준으로 고른다(2009다101275).
`SmallTenant`의 `rivalDate`가 그 날이다. 이 술어는 그 사안이라는 것만 말한다. -/
def NewBuildingLien (w : World) : Prop :=
  w.rival = .secured ∧ ∃ m b r : Nat, w.landMortgage = some m ∧ w.builtOn = some b ∧ w.rivalDate = some r ∧
    m < b ∧ m < r

/-- [조문·법리 rehab_discharge_limit] 구 개인채무자회생법 제46조 제1항·제84조 제2항 단서 제1호: 대항요건과 확정일자를 갖춘 임차인의
보증금반환채권은, 개인회생절차에서 임차주택이 환가되지 않은 채 면책결정이 확정되었어도 우선변제권의 한도 안에서는
면책되지 않는다(2014다32014). 구법은 법률 제7428호가 2006. 4. 1. 폐지했고 그 전에 신청한 사건에는
종전 법을 쓴다(부칙 제1조~제3조). 그래서 그 전의 신청만 말한다.
파산절차의 면책은 다르다(2022다247378). -/
def RehabSurvive (w : World) : Prop :=
  LeaseCovered w ∧ Perfected w ∧ (∃ f : Nat, w.fixedDate = some f) ∧ w.notRealized = true ∧
    (∃ d : Nat, w.dischargedOn = some d) ∧ ∃ a : Nat, w.rehabFiled = some a ∧ a < 20060401

/-! ## 소액임차인: 법 제8조, 시행령 제11조 (구 제4조, 구 제3조 제1항)

기준표는 `docs/lease3/versions.md` §5의 것이다. 상한은 지역 구분(`Loc`)별로 적고, 소재지에서 지역 구분을 정하는 것은 `LocIs`다. 현행(대통령령 제33254호)만 조문과 직접 대조했고, 그 전 구간은
legalize-kr 이력이 없어 `versions.md`와 `data/statutes`의 sha256 목록에 기댄다. -/

/-- 우선변제를 받을 임차인의 범위를 정한 시행령 구간. -/
inductive Tier
  /-- 대통령령 제11441호(1984. 6. 14.) 제3조 제1항. -/
  | k1
  /-- 제12283호(1987. 12. 1.) 제3조 제1항. -/
  | k2
  /-- 제12930호(1990. 2. 19.) 제4조. -/
  | k3
  /-- 제14785호(1995. 10. 19.) 제4조. -/
  | k4
  /-- 제17360호(2001. 9. 15.) 제4조. -/
  | k5
  /-- 제20971호(2008. 8. 21.) 제4조. -/
  | k6
  /-- 제22284호(2010. 7. 26. 시행) 제4조. -/
  | k7
  /-- 제25035호(2014. 1. 1. 시행) 제11조. -/
  | k8
  /-- 제27078호(2016. 3. 31.) 제11조. -/
  | k9
  /-- 제29162호(2018. 9. 18.) 제11조. -/
  | k10
  /-- 제31673호(2021. 5. 11.) 제11조. -/
  | k11
  /-- 제33254호(2023. 2. 21.) 제11조. -/
  | k12
  deriving Repr, DecidableEq

/-- 담보물권 취득일 `d`에 맞는 구간. 각 개정령 부칙의 경과조치(시행 전에 담보물권을 취득한 자에게는 종전 규정)에
따라 그 담보물권자와의 관계에서는 담보물권 취득 당시의 시행령을 쓴다.
`none`인 구간: 1984. 6. 14. 전(시행령을 확인하지 못함), 1989. 12. 30. ~ 1990. 2. 18.(법률 제4188호로 제8조가
바뀌었으나 제12930호에 경과조치가 없어 어느 기준인지 확인하지 못함). -/
def tierOf (d : Nat) : Option Tier :=
  if d < 19840614 then none
  else if d < 19871201 then some .k1
  else if d < 19891230 then some .k2
  else if d < 19900219 then none
  else if d < 19951019 then some .k3
  else if d < 20010915 then some .k4
  else if d < 20080821 then some .k5
  else if d < 20100726 then some .k6
  else if d < 20140101 then some .k7
  else if d < 20160331 then some .k8
  else if d < 20180918 then some .k9
  else if d < 20210511 then some .k10
  else if d < 20230221 then some .k11
  else some .k12

/-- 구간과 지역 구분에 따른 보증금 상한(원, "이하"). `none`은 그 구간의 문언으로 정하지 못하는 지역이다
(1995. 10. 19. 전 "직할시" 문언과 광역시 군지역). -/
def limit : Tier → Loc → Option Nat
  -- 서울특별시 및 직할시 / 기타
  | .k1, l => match l with
    | .seoul | .incheonOvercrowded | .incheonOther | .metro => some 3000000
    | .metroCounty => none
    | _ => some 2000000
  | .k2, l => match l with
    | .seoul | .incheonOvercrowded | .incheonOther | .metro => some 5000000
    | .metroCounty => none
    | _ => some 4000000
  | .k3, l => match l with
    | .seoul | .incheonOvercrowded | .incheonOther | .metro => some 20000000
    | .metroCounty => none
    | _ => some 15000000
  -- 특별시 및 광역시(군지역 제외) / 기타
  | .k4, l => match l with
    | .seoul | .incheonOvercrowded | .incheonOther | .metro => some 30000000
    | _ => some 20000000
  -- 과밀억제권역 / 광역시(군지역과 인천광역시지역 제외) / 그 밖
  | .k5, l => match l with
    | .seoul | .incheonOvercrowded | .gyeonggiOvercrowded => some 40000000
    | .metro => some 35000000
    | _ => some 30000000
  | .k6, l => match l with
    | .seoul | .incheonOvercrowded | .gyeonggiOvercrowded => some 60000000
    | .metro => some 50000000
    | _ => some 40000000
  -- 서울 / 과밀억제권역(서울 제외) / 광역시(과밀억제권역·군지역 제외), 안산·용인·김포·광주시 / 그 밖
  | .k7, l => match l with
    | .seoul => some 75000000
    | .incheonOvercrowded | .gyeonggiOvercrowded => some 65000000
    | .metro | .incheonOther | .ansan | .yongin | .gimpo | .gwangjuSi => some 55000000
    | _ => some 40000000
  | .k8, l => match l with
    | .seoul => some 95000000
    | .incheonOvercrowded | .gyeonggiOvercrowded => some 80000000
    | .metro | .incheonOther | .ansan | .yongin | .gimpo | .gwangjuSi => some 60000000
    | _ => some 45000000
  -- 제3호에 세종특별자치시 추가
  | .k9, l => match l with
    | .seoul => some 100000000
    | .incheonOvercrowded | .gyeonggiOvercrowded => some 80000000
    | .metro | .incheonOther | .sejong | .ansan | .yongin | .gimpo | .gwangjuSi => some 60000000
    | _ => some 50000000
  -- 제2호: 과밀억제권역, 세종·용인·화성 / 제3호: 광역시, 안산·김포·광주·파주
  | .k10, l => match l with
    | .seoul => some 110000000
    | .incheonOvercrowded | .gyeonggiOvercrowded | .sejong | .yongin | .hwaseong => some 100000000
    | .metro | .incheonOther | .ansan | .gimpo | .gwangjuSi | .paju => some 60000000
    | _ => some 50000000
  -- 제2호: 과밀억제권역, 세종·용인·화성·김포 / 제3호: 광역시, 안산·광주·파주·이천·평택
  | .k11, l => match l with
    | .seoul => some 150000000
    | .incheonOvercrowded | .gyeonggiOvercrowded | .sejong | .yongin | .hwaseong | .gimpo => some 130000000
    | .metro | .incheonOther | .ansan | .gwangjuSi | .paju | .icheon | .pyeongtaek => some 70000000
    | _ => some 60000000
  | .k12, l => match l with
    | .seoul => some 165000000
    | .incheonOvercrowded | .gyeonggiOvercrowded | .sejong | .yongin | .hwaseong | .gimpo => some 145000000
    | .metro | .incheonOther | .ansan | .gwangjuSi | .paju | .icheon | .pyeongtaek => some 85000000
    | _ => some 75000000

/-- 담보물권 취득일 `r`과 지역 구분 `l`에 맞는 보증금 상한. -/
def limitAt (r : Nat) (l : Loc) : Option Nat :=
  match tierOf r with
  | some t => limit t l
  | none => none

/-- 소재지(`site`)와 과밀억제권역 해당 여부(`overcrowded`)가 정하는 시행령의 지역 구분.
서울특별시는 그 자체로 한 구분이다. 인천광역시(군지역 제외)와 경기도의 시·군은 과밀억제권역에 드는지에 따라 갈린다.
그 밖의 소재지는 과밀억제권역과 무관하게 정해진다(시행령이 이름을 들어 정한 시, 광역시, 군지역, 그 밖의 지역). -/
def LocIs (w : World) (l : Loc) : Prop :=
  ∃ s : Site, w.site = some s ∧
    match s with
    | .seoul => l = .seoul
    | .incheon => (w.overcrowded ∧ l = .incheonOvercrowded) ∨ (¬ w.overcrowded ∧ l = .incheonOther)
    | .gyeonggi => (w.overcrowded ∧ l = .gyeonggiOvercrowded) ∨ (¬ w.overcrowded ∧ l = .other)
    | .metro => l = .metro
    | .metroCounty => l = .metroCounty
    | .sejong => l = .sejong
    | .ansan => l = .ansan
    | .yongin => l = .yongin
    | .gimpo => l = .gimpo
    | .gwangjuSi => l = .gwangjuSi
    | .hwaseong => l = .hwaseong
    | .paju => l = .paju
    | .icheon => l = .icheon
    | .pyeongtaek => l = .pyeongtaek
    | .other => l = .other

/-- 법 제8조 제3항, 시행령 제11조(구 제4조, 구 제3조 제1항): 우선변제를 받을 임차인의 범위에 든다.
상대방이 담보물권자이면 그 담보물권 취득일의 시행령 구간과 지역 구분의 상한으로 정한다.
법률 제3682호 부칙 제4항: 1984. 1. 1. 전에 담보물권을 취득한 자에게는 제8조를 적용하지 않는다.
기준표가 정하지 못하는 구간·소재지와 상대방이 담보물권자가 아닌 경우(어느 구간을 쓸지 부칙에 없다)에는
법원의 판단(`smallInGap`)을 받는다. -/
def SmallTenant (w : World) : Prop :=
  (w.rival = .secured ∧
    ∃ (r : Nat) (dep : Nat), w.rivalDate = some r ∧ w.deposit = some dep ∧ 19840101 ≤ r ∧
      ((∃ (l : Loc) (lim : Nat), LocIs w l ∧ limitAt r l = some lim ∧ dep ≤ lim) ∨
       ((tierOf r = none ∨ ∃ l : Loc, LocIs w l ∧ limitAt r l = none) ∧ w.smallInGap))) ∨
  (w.rival ≠ .secured ∧ w.smallInGap)

/-- 법 제8조 제1항 후문: 주택에 대한 경매신청의 등기 전에 제3조 제1항의 요건을 갖췄다. -/
def AuctionTimely (w : World) : Prop :=
  ∃ a d : Nat, w.auctionReg = some a ∧ d < a ∧ RequisitesBy w d

/-- 제8조 제1항 후문의 요건을 채웠거나, 1989. 12. 30. 전 담보물권자와의 관계에서 그 요건 없이도 종전 규정상
우선변제권이 있다고 법원이 판단했다(`oldLawUntimed`의 설명을 본다). -/
def SmallTiming (w : World) : Prop :=
  AuctionTimely w ∨
  (w.rival = .secured ∧ (∃ r : Nat, w.rivalDate = some r ∧ r < 19891230) ∧ w.oldLawUntimed)

/-- [법리 small_abuse] 주된 목적이 주택의 사용·수익이 아니라 소액임차인으로 보호받아 부당한 이득을 얻는 데 있는 임대차의
임차인은 소액임차인으로 보호하지 않는다(2001다14733, 2007다23203, 2013다62223). -/
def Abuse (w : World) : Prop := w.leased = true ∧ w.abusive

/-- 소액임차인의 우선변제권을 막는 사유가 있다. -/
def SmallDefeated (w : World) : Prop :=
  Sham w ∨ NoTitle w ∨ Abuse w ∨ (∃ a : Nat, w.auctionReg = some a ∧ NoNoticeBefore w a) ∨ PriLost w ∨ TermBar w

/-- [법리 old_decree_survives] 1989. 12. 30.(법률 제4188호 시행)부터 1990. 2. 18.까지 설정된 담보물권에 대해서는 새 시행령(제12930호)을
소급해 적용할 수 없고 종전 시행령(제12283호)이 새 시행령이 시행될 때까지 효력을 유지한다(2001다84824).
종전 시행령은 새 법의 취지에 반하지 않는 범위에서 효력을 유지한다. 종전 시행령의 어느 지역 상한도 넘는 보증금이면 소액임차인이 아니다(소재지를 몰라도 정해지는 경우만 말한다). -/
def GapOver (w : World) : Prop :=
  w.rival = .secured ∧ ∃ r dep : Nat, w.rivalDate = some r ∧ w.deposit = some dep ∧
    19891230 ≤ r ∧ r < 19900219 ∧ ∀ (l : Loc) (lim : Nat), limit .k2 l = some lim → lim < dep

/-- 소액임차인의 우선변제권을 막는 그 밖의 사유가 있다(2027-01 추가). -/
def SmallBarred (w : World) : Prop :=
  GapOver w ∨ CorpBar w ∨ OwnerExtinguished w ∨ IndirectUnregistered w ∨
    ∃ a : Nat, w.auctionReg = some a ∧ EntryUnnoticed w a

/-- 제8조 제1항의 요건 충족: 소액임차인이고 시기 요건을 갖췄다. 상대방은 조문상 "다른 담보물권자"다. 막는 사유는 보지 않는다. 상대방이 담보물권자가 아닌 경우는 `SmallTenant`가 법원의 판단에 맡긴다. -/
def SmallRequisites (w : World) : Prop :=
  LeaseCovered w ∧ SmallTenant w ∧ SmallTiming w

/-- 임차인이 보증금 중 일정액을 그 상대방보다 우선하여 변제받을 수 있다: 요건을 갖췄고 막는 사유가 없다. -/
def SmallPriority (w : World) : Prop := SmallRequisites w ∧ ¬ SmallDefeated w ∧ ¬ SmallBarred w

/-! ## 규칙에 관한 일반 정리 -/

/-- 주민등록을 `r`일 이후에 마쳤으면 `r` 전에 효력이 생기지 않는다. -/
theorem not_effective_of_registered_late (w : World) (r y : Nat) (hy : w.registered = some y) (h : r ≤ y) :
    ¬ EffectiveBefore w r := by
  intro ⟨d, hd, x, y', _, hy', _, hyd⟩
  rw [hy] at hy'
  cases hy'
  omega

/-- 주택을 `r`일 이후에 인도받았으면 `r` 전에 효력이 생기지 않는다. -/
theorem not_effective_of_delivered_late (w : World) (r x : Nat) (hx : w.delivered = some x) (h : r ≤ x) :
    ¬ EffectiveBefore w r := by
  intro ⟨d, hd, x', y, hx', _, hxd, _⟩
  rw [hx] at hx'
  cases hx'
  omega

/-- 주민등록을 마치지 않았으면 대항요건이 없다. -/
theorem not_perfected_of_no_registration (w : World) (h : w.registered = none) : ¬ Perfected w := by
  intro ⟨d, x, y, _, hy, _, _⟩
  rw [h] at hy
  cases hy

/-- 주택을 인도받지 않았으면 대항요건이 없다. -/
theorem not_perfected_of_no_delivery (w : World) (h : w.delivered = none) : ¬ Perfected w := by
  intro ⟨d, x, y, hx, _, _, _⟩
  rw [h] at hx
  cases hx

/-- `r` 전에 효력이 생겼으면 대항요건을 갖춘 것이다. -/
theorem perfected_of_effective (w : World) (r : Nat) (h : EffectiveBefore w r) : Perfected w :=
  let ⟨d, _, hd⟩ := h
  ⟨d, hd⟩

/-- 인도일 `x`, 주민등록일 `y`가 모두 `r` 전이면 `r` 전에 효력이 생긴다. -/
theorem effective_intro (w : World) (r x y : Nat) (hx : w.delivered = some x) (hy : w.registered = some y)
    (hxr : x < r) (hyr : y < r) : EffectiveBefore w r :=
  ⟨max x y, by omega, x, y, hx, hy, by omega, by omega⟩

/-- 기준일 전에 효력이 생기지 않았으면 대항할 수 없다. -/
theorem not_opposable_of_not_effective (w : World) (r : Nat) (hr : refDate w = some r)
    (h : ¬ EffectiveBefore w r) : ¬ Opposable w := by
  intro ⟨⟨_, r', hr', he⟩, _⟩
  rw [hr] at hr'
  cases hr'
  exact h he.1

/-- 이 법이 적용되는 임대차가 아니면 대항할 수 없다. -/
theorem not_opposable_of_not_covered (w : World) (h : ¬ LeaseCovered w) : ¬ Opposable w :=
  fun o => h o.1.1

/-- 확정일자가 없으면 우선변제권이 없다. -/
theorem not_priority_of_no_fixed_date (w : World) (h : w.fixedDate = none) : ¬ Priority w := by
  intro ⟨⟨_, hp⟩, _⟩
  rcases hp with ⟨_, _, f, hf⟩ | ⟨_, r, _, ⟨_, f, hf, _⟩, _⟩ <;> (rw [h] at hf; cases hf)

/-- 상대방(담보물권자·그 밖의 권리자)의 권리 취득일 전에 효력이 생기지 않았으면 그보다 우선하지 못한다. -/
theorem not_priority_of_not_effective (w : World) (r : Nat) (hk : w.rival = .secured ∨ w.rival = .creditor)
    (hr : w.rivalDate = some r) (h : ¬ EffectiveBefore w r) : ¬ Priority w := by
  intro ⟨⟨_, hp⟩, _⟩
  rcases hp with ⟨hu, _⟩ | ⟨_, r', hr', ⟨he, _⟩, _⟩
  · rcases hk with hk | hk <;> (rw [hk] at hu; cases hu)
  · rw [hr] at hr'
    cases hr'
    exact h he

/-- 확정일자가 상대방의 권리 취득일 이후면 그보다 우선하지 못한다. -/
theorem not_priority_of_fixed_late (w : World) (r f : Nat) (hk : w.rival = .secured ∨ w.rival = .creditor)
    (hr : w.rivalDate = some r) (hf : w.fixedDate = some f) (h : r ≤ f) : ¬ Priority w := by
  intro ⟨⟨_, hp⟩, _⟩
  rcases hp with ⟨hu, _⟩ | ⟨_, r', hr', ⟨_, f', hf', hlt⟩, _⟩
  · rcases hk with hk | hk <;> (rw [hk] at hu; cases hu)
  · rw [hr] at hr'
    cases hr'
    rw [hf] at hf'
    cases hf'
    omega

/-- 지역 구분은 하나로 정해진다. -/
theorem locIs_unique (w : World) (l l' : Loc) (h : LocIs w l) (h' : LocIs w l') : l = l' := by
  obtain ⟨s, hs, hm⟩ := h
  obtain ⟨s', hs', hm'⟩ := h'
  rw [hs] at hs'
  cases hs'
  cases s <;> simp only at hm hm'
  all_goals first
    | (rw [hm, hm'])
    | (rcases hm with ⟨ho, rfl⟩ | ⟨ho, rfl⟩ <;> rcases hm' with ⟨ho', rfl⟩ | ⟨ho', rfl⟩ <;>
        first | rfl | exact absurd ho ho' | exact absurd ho' ho)

/-- 과밀억제권역과 무관하게 정해지는 소재지의 지역 구분(서울, 인천 아닌 광역시, 군지역, 이름을 들어 정한 시, 그 밖).
`h`는 `rfl`로 닫는다. 예: `locIs_plain w .seoul .seoul hf.f3 rfl`. -/
theorem locIs_plain (w : World) (s : Site) (l : Loc) (hs : w.site = some s)
    (h : (match s with
      | .seoul => l = .seoul
      | .incheon => False
      | .gyeonggi => False
      | .metro => l = .metro
      | .metroCounty => l = .metroCounty
      | .sejong => l = .sejong
      | .ansan => l = .ansan
      | .yongin => l = .yongin
      | .gimpo => l = .gimpo
      | .gwangjuSi => l = .gwangjuSi
      | .hwaseong => l = .hwaseong
      | .paju => l = .paju
      | .icheon => l = .icheon
      | .pyeongtaek => l = .pyeongtaek
      | .other => l = .other)) : LocIs w l := by
  refine ⟨s, hs, ?_⟩
  cases s <;> simp only at h ⊢ <;> first | exact h | exact h.elim

/-- 인천광역시(군지역 제외)의 지역 구분은 과밀억제권역에 드는지에 따라 둘 중 하나다. -/
theorem locIs_incheon (w : World) (hs : w.site = some .incheon) :
    (w.overcrowded ∧ LocIs w .incheonOvercrowded) ∨ (¬ w.overcrowded ∧ LocIs w .incheonOther) := by
  by_cases ho : w.overcrowded
  · exact Or.inl ⟨ho, .incheon, hs, Or.inl ⟨ho, rfl⟩⟩
  · exact Or.inr ⟨ho, .incheon, hs, Or.inr ⟨ho, rfl⟩⟩

/-- 경기도 시·군의 지역 구분은 과밀억제권역에 드는지에 따라 둘 중 하나다. -/
theorem locIs_gyeonggi (w : World) (hs : w.site = some .gyeonggi) :
    (w.overcrowded ∧ LocIs w .gyeonggiOvercrowded) ∨ (¬ w.overcrowded ∧ LocIs w .other) := by
  by_cases ho : w.overcrowded
  · exact Or.inl ⟨ho, .gyeonggi, hs, Or.inl ⟨ho, rfl⟩⟩
  · exact Or.inr ⟨ho, .gyeonggi, hs, Or.inr ⟨ho, rfl⟩⟩

/-- 담보물권자에 대한 관계에서, 기준표로 보증금 상한이 정해지면 그 이하인 임차인은 소액임차인이다. -/
theorem smallTenant_intro (w : World) (r : Nat) (l : Loc) (dep lim : Nat) (hk : w.rival = .secured)
    (hr : w.rivalDate = some r) (hl : LocIs w l) (hd : w.deposit = some dep) (h84 : 19840101 ≤ r)
    (hlim : limitAt r l = some lim) (h : dep ≤ lim) : SmallTenant w :=
  Or.inl ⟨hk, r, dep, hr, hd, h84, Or.inl ⟨l, lim, hl, hlim, h⟩⟩

/-- 담보물권자에 대한 관계에서, 기준표로 정해진 보증금 상한을 넘으면 소액임차인이 아니다. -/
theorem not_smallTenant_of_over (w : World) (r : Nat) (l : Loc) (dep lim : Nat) (hk : w.rival = .secured)
    (hr : w.rivalDate = some r) (hl : LocIs w l) (hd : w.deposit = some dep) (hlim : limitAt r l = some lim)
    (h : lim < dep) : ¬ SmallTenant w := by
  intro hs
  rcases hs with ⟨_, r', dep', hr', hd', _, hm⟩ | ⟨hne, _⟩
  · rw [hr] at hr'
    rw [hd] at hd'
    cases hr'
    cases hd'
    rcases hm with ⟨l', lim', hl', hlim', hle⟩ | ⟨hgap, _⟩
    · have hll := locIs_unique w l l' hl hl'
      subst hll
      rw [hlim] at hlim'
      cases hlim'
      omega
    · rcases hgap with ht | ⟨l', hl', hnone⟩
      · simp [limitAt, ht] at hlim
      · have hll := locIs_unique w l l' hl hl'
        subst hll
        rw [hlim] at hnone
        cases hnone
  · exact hne hk

/-- 1984. 1. 1. 전에 담보물권을 취득한 자에게는 소액임차인의 우선변제권을 주장하지 못한다. -/
theorem not_smallTenant_of_pre1984 (w : World) (r : Nat) (hk : w.rival = .secured) (hr : w.rivalDate = some r)
    (h : r < 19840101) : ¬ SmallTenant w := by
  intro hs
  rcases hs with ⟨_, r', _, hr', _, h84, _⟩ | ⟨hne, _⟩
  · rw [hr] at hr'
    cases hr'
    omega
  · exact hne hk

/-- 소액임차인의 범위에 들지 않으면 제8조의 우선변제권이 없다. -/
theorem not_smallPriority_of_not_small (w : World) (h : ¬ SmallTenant w) : ¬ SmallPriority w :=
  fun s => h s.1.2.1

/-- 1989. 12. 30. 이후에 담보물권을 취득한 자에 대한 관계에서, 경매신청의 등기 전에 대항요건을 갖추지 못했으면
제8조의 우선변제권이 없다. -/
theorem not_smallPriority_of_not_timely (w : World) (r : Nat) (hr : w.rivalDate = some r) (h89 : 19891230 ≤ r)
    (h : ¬ AuctionTimely w) : ¬ SmallPriority w := by
  intro ⟨⟨_, _, ht⟩, _⟩
  rcases ht with ht | ⟨_, ⟨r', hr', hlt⟩, _⟩
  · exact h ht
  · rw [hr] at hr'
    cases hr'
    omega

/-- 상대방이 담보물권자가 아니면 후문의 요건(경매신청 등기 전 대항요건)은 시기를 가리지 않고 필요하다. -/
theorem not_smallPriority_of_not_timely_nonsecured (w : World) (hk : w.rival ≠ .secured)
    (h : ¬ AuctionTimely w) : ¬ SmallPriority w := by
  intro ⟨⟨_, _, ht⟩, _⟩
  rcases ht with ht | ⟨hs, _, _⟩
  · exact h ht
  · exact hk hs

/-- 대항력을 막는 사유가 있으면 주장할 수 없다. -/
theorem not_opposable_of_defeated (w : World) (h : OppDefeated w) : ¬ Opposable w :=
  fun o => o.2.1 h

theorem not_opposable_of_barred (w : World) (h : OppBarred w) : ¬ Opposable w :=
  fun o => o.2.2 h

theorem not_priority_of_defeated (w : World) (h : PriDefeated w) : ¬ Priority w :=
  fun o => o.2.1 h

theorem not_priority_of_barred (w : World) (h : PriBarred w) : ¬ Priority w :=
  fun o => o.2.2 h

theorem not_smallPriority_of_defeated (w : World) (h : SmallDefeated w) : ¬ SmallPriority w :=
  fun o => o.2.1 h

theorem not_smallPriority_of_barred (w : World) (h : SmallBarred w) : ¬ SmallPriority w :=
  fun o => o.2.2 h

/-! ## 2027-01에 더한 규칙의 반례 시험 -/

/-- 배당받을 수 있는 금액이 보증금과 같으면 잔액이 없고, 1원이라도 모자라면 잔액 대항이 남는다. 둘은 함께 서지 않는다. -/
theorem residual_excl (w : World) (h : NoResidual w) : ¬ Residual w := by
  intro ⟨_, _, _, dep, p, hd, hp, hlt⟩
  obtain ⟨_, _, dep', p', hd', hp', hle⟩ := h
  rw [hd] at hd'; rw [hp] at hp'; cases hd'; cases hp'
  omega

/-- 양수인이면서 양도담보권자로서 양수인이 아닐 수는 없다. -/
theorem transferee_excl (w : World) (h : NotTransferee w) : ¬ IsTransferee w := by
  intro ⟨t, ht, hne⟩; rw [h.1] at ht; cases ht; exact hne rfl

/-- 제3조 제2항으로 대항요건을 갖춘 법인은 법인이라는 이유로 막히지 않는다. -/
theorem corp_excl (w : World) (h : CorpPerfected w) : ¬ CorpBar w := by
  obtain ⟨_, hc, ho, _, x, y, hx, hy, _⟩ := h
  exact fun b => b.2 ⟨⟨x, y, hx, hy⟩, Or.inl ⟨hc, ho⟩⟩

/-- 전차인의 주민등록으로 요건을 갖췄으면 직접점유자의 주민등록이 없다는 사유는 없다. -/
theorem via_excl (w : World) (h : ViaRequisites w) : ¬ IndirectUnregistered w := by
  obtain ⟨_, _, _, _, _, y, _, _, hy, _⟩ := h
  intro b; rw [b.2] at hy; cases hy

example : ¬ OppBarred World.base := by
  simp [OppBarred, CorpBar, OwnerExtinguished, LandOwnerBar, IndirectUnregistered, refDate, World.base]
example : ¬ PriBarred World.base := by
  simp [PriBarred, PriExtinguished, CorpBar, OwnerExtinguished, IndirectUnregistered, AssigneeBar, World.base]
/-- 집을 팔고 임차한 사람(소유권 취득이 주민등록보다 앞선 사람)은 소유권 취득으로 막히지 않는다. -/
example : ¬ OwnerExtinguished { World.base with registered := some 20180412, registrantOwned := some 20100101 } := by
  simp [OwnerExtinguished, World.base]
/-- 매각으로 소멸하는 선순위 권리보다 늦게 대항요건을 갖췄으면 경매 매수인은 임대인의 지위를 승계하지 않는다. -/
example : ¬ LessorSucceeds { World.base with rival := .auctionBuyer, acquired := some .auction, seniorDate := some 20000101, rivalDate := some 20020101, delivered := some 20010101, registered := some 20010101 } := by
  intro ⟨_, _, r, hr, d, hd, x, y, hx, _, hxd, _⟩
  rw [if_pos rfl] at hr
  cases hr; cases hx
  exact absurd (Nat.lt_of_le_of_lt hxd hd) (by decide)
/-- 앞선 경매에서 매각되지 않았으면 우선변제권은 소멸하지 않는다. -/
example : ¬ PriExtinguished { World.base with priorExercise := some .demand } := by
  simp [PriExtinguished, World.base]
/-- 중소기업의 직원이 인도와 주민등록을 마쳤으면 막히지 않고, 등기된 이사이면 막힌다. -/
example : ¬ CorpBar { World.base with corp := some .company, smallBusiness := true, occRole := some .employee, occDelivered := some 20200101, occRegistered := some 20200101 } := by
  simp [CorpBar, CorpExempt]
example : CorpBar { World.base with corp := some .company, smallBusiness := true, occRole := some .director, occDelivered := some 20200101, occRegistered := some 20200101 } := by
  simp [CorpBar, CorpExempt]
/-- 대지 소유자라도 철거·인도 확정판결이 없으면 이 사유로 막지 않는다. -/
example : ¬ LandOwnerBar { World.base with rival := .landOwner } := by simp [LandOwnerBar, World.base]
/-- 2013. 8. 13. 이후의 채권양수는 이 사유로 막지 않는다. -/
example : ¬ AssigneeBar { World.base with claimAssignedOn := some 20130813 } := by simp [AssigneeBar]
/-- 말소 뒤 재등록 전에 이해관계를 맺은 상대방에게는 유지되지 않는다. 이해관계의 시기를 모르면 정하지 않는다. -/
example : ¬ CancelCured { World.base with cancelledOn := some 19990417, restoredOn := some 19990709, restoredOnObjection := true, rivalInterests := [19990501] } := by
  simp [CancelCured]
example : ¬ CancelCured { World.base with cancelledOn := some 19990417, restoredOn := some 19990709, restoredOnObjection := true } := by
  simp [CancelCured, World.base]
/-- 임대인의 승낙이 없으면 전차인의 주민등록으로 대항요건이 갖춰지지 않는다. -/
example : ¬ ViaRequisites { World.base with viaOther := true, viaDelivered := some 19901026, viaRegistered := some 19901026, rivalDate := some 19910729 } := by
  simp [ViaRequisites, World.base]
/-- 전차인의 전입신고가 임차인의 퇴거보다 늦으면 이 규칙으로는 유지되지 않는다. -/
example : ¬ KeptBySublet { World.base with viaOther := true, viaConsent := true, viaDelivered := some 19870101, viaRegistered := some 19870102, leftOnSublet := some 19870101 } := by
  simp [KeptBySublet]
/-- 해제된 날에 주민등록을 마쳤으면 해제 전에 대항요건을 갖춘 것이 아니다. -/
example : ¬ RescissionSafe { World.base with delivered := some 20050929, registered := some 20070327, rescindedOn := some 20070327 } := by
  intro ⟨_, _, r, hr, he⟩
  cases hr
  exact not_effective_of_registered_late _ 20070327 20070327 rfl (by decide) he
/-- 증액이 등기보다 앞서면 막지 않는다. 건물이 저당권 설정 때 이미 있었으면 대지 환가대금도 막지 않는다. -/
example : ¬ IncreaseBar { World.base with rival := .auctionBuyer, raisedOn := some 20000101, encumberedOn := some 20000102 } := by
  simp [IncreaseBar]
example : ¬ LandBar { World.base with rival := .secured, landMortgage := some 20000102, builtOn := some 20000101 } := by
  simp [LandBar]
/-- 구간 안이라도 종전 시행령의 가장 높은 상한(500만 원)과 같으면 이 사유로 막지 않는다. 구간 밖(1990. 2. 19.)도 같다. -/
example : ¬ GapOver { World.base with rival := .secured, rivalDate := some 19900208, deposit := some 5000000 } := by
  intro ⟨_, r, dep, _, hd, _, _, h⟩
  cases hd
  exact absurd (h .seoul 5000000 rfl) (by decide)
example : ¬ GapOver { World.base with rival := .secured, rivalDate := some 19900219, deposit := some 20000000 } := by
  intro ⟨_, r, dep, hr, _, _, h, _⟩
  cases hr
  exact absurd h (by decide)
/-- 개인채무자회생법이 폐지된 뒤의 신청은 이 규칙이 말하지 않는다. -/
example : ¬ RehabSurvive { World.base with delivered := some 20020731, registered := some 20020731, fixedDate := some 20020731, notRealized := true, dischargedOn := some 20120710, rehabFiled := some 20060401 } := by
  intro ⟨_, _, _, _, _, a, ha, hlt⟩
  cases ha
  exact absurd hlt (by decide)

/-! ## 2027-01 강도 점검에서 더한 규칙의 반례 시험 -/

/-- 동·호수가 상대방의 권리 취득 전에 올랐거나, 바르게 신고한 것을 담당공무원이 빠뜨렸거나, 공동주택이 아니면 막지 않는다. -/
example : ¬ UnitUnnoticed { World.base with unitHouse := true, unitEntry := some .struckOut, unitOnRecord := some 19970416 } 19970417 := by
  simp [UnitUnnoticed]
example : ¬ UnitUnnoticed { World.base with unitHouse := true, unitEntry := some .clerkMissed, unitOnRecord := some 19990311 } 19970417 := by
  simp [UnitUnnoticed]
example : ¬ UnitUnnoticed { World.base with unitEntry := some .notWritten, unitOnRecord := some 19990311 } 19970417 := by
  simp [UnitUnnoticed, World.base]
/-- 등기부상 지번과 같거나 담당공무원이 잘못 적은 지번이면 막지 않는다. -/
example : ¬ LotUnnoticed { World.base with lotEntry := some .registry, lotAsReported := true } := by simp [LotUnnoticed]
example : ¬ LotUnnoticed { World.base with lotEntry := some .neither } := by simp [LotUnnoticed, World.base]
/-- 등기부의 표시가 달라지기 전에 권리를 얻은 상대방이나, 특별한 사정이 있는 경우에는 막지 않는다. -/
example : ¬ RelabelUnnoticed { World.base with registered := some 19950509, relabeledOn := some 19950529, relabelFixedOn := some 19981012 } 19950520 := by
  simp [RelabelUnnoticed]
example : ¬ RelabelUnnoticed { World.base with registered := some 19950509, relabeledOn := some 19950529, relabelFixedOn := some 19981012, labelStillClear := True } 19950621 := by
  intro ⟨_, h⟩
  rcases h with h | ⟨h, _⟩
  · exact h True.intro
  · cases h
/-- 대지에 저당권이 설정된 뒤 지은 건물이면 대지의 환가대금에 미치지 않고, 이때 `LandBar`가 선다. 둘은 함께 서지 않는다. -/
theorem landReach_excl (w : World) (h : LandReach w) : ¬ LandBar w := by
  obtain ⟨_, _, m, b, hm, hb, hle⟩ := h
  intro ⟨_, m', b', hm', hb', hlt⟩
  rw [hm] at hm'; rw [hb] at hb'; cases hm'; cases hb'
  omega
/-- 재경매 뒤의 경락기일까지 남아 있었으면 잃은 것이 아니다. 종기까지 유지했으면 그 종기로는 잃은 것이 되지 않는다. -/
example : ¬ PriLost { World.base with lostDate := some 19980709, paidSaleDate := some 19980708 } := by
  simp [PriLost, CutoffIs, World.base]
/-- 소유권등기가 넘어간 다음 날 권리를 얻은 상대방, 재전입한 다음 날 권리를 얻은 상대방에게는 공시 효력이 있다. -/
example : ¬ OwnerUnnoticed { World.base with ownerUntil := some 19960507 } 19960508 := by simp [OwnerUnnoticed]
example : ¬ MovedBackLate { World.base with movedAway := some 19950605, movedBack := some 19950614 } 19951013 := by
  simp [MovedBackLate]
/-- 임차인이 주민등록을 옮기기 전에 소유권을 얻은 양수인에게는 이 사유로 막히지 않는다. -/
example : ¬ MovedBackLate { World.base with rivalDate := some 19950601, movedAway := some 19950605, movedBack := some 19950614 } 19950601 := by
  simp [MovedBackLate, World.base]
/-- 동·호수가 적혀 있고 특별한 사정이 있으면 표시가 달라졌어도 막지 않는다. 다가구용 단독주택이면 지번만 적었어도 같다. -/
example : ¬ RelabelUnnoticed { World.base with registered := some 19941018, relabeledOn := some 19950503, relabelFixedOn := some 19950525, unitEntry := some .notWritten, labelStillClear := True } 19950523 := by
  intro ⟨_, h⟩
  rcases h with h | ⟨h, _⟩
  · exact h True.intro
  · cases h
/-- 순위가 늦어 배당받지 못했을 뿐이면 금반언으로 막지 않는다. -/
example : ¬ DemandEstoppel { World.base with rival := .auctionBuyer, demandedAll := true, buyerReliedOnDemand := True } := by
  simp [DemandEstoppel, World.base]
/-- 임대인의 소유권이전등기가 기준이 되는 등기보다 먼저 접수되지 않았거나, 임차인이 소유자로 등기되어 있었으면 이 규칙으로는 대항할 수 없다. -/
example : ¬ LaterTitle { World.base with delivered := some 20140127, registered := some 20140127, lessorTitleOn := some 20140408, rivalDate := some 20140408, shownAsNonOwner := true } := by
  simp [LaterTitle, World.base]
example : ¬ LaterTitle { World.base with delivered := some 20140127, registered := some 20140127, lessorTitleOn := some 20140408, rivalDate := some 20140408, titleFirst := true } := by
  simp [LaterTitle, World.base]
/-- 확정일자가 가압류보다 앞서면 평등배당이 아니다. 전출한 뒤에 받은 확정일자는 이어지는 것이 아니다. -/
example : ¬ EqualWithAttacher { World.base with rival := .creditor, rivalAttaches := true, rivalDate := some 19900710, fixedDate := some 19890515 } := by
  simp [EqualWithAttacher]
example : ¬ FixedDateCarried { World.base with stayedOn := true, fixedDate := some 19950610, movedAway := some 19950605, movedBack := some 19950614 } := by
  simp [FixedDateCarried]
/-- 대항력을 잃은 날이 매수인의 소유권 취득보다 늦으면 종전 임대인에게 남지 않는다. -/
example : ¬ PriorLessorLiable { World.base with lostDate := some 20190525, rivalDate := some 20190524 } := by
  simp [PriorLessorLiable, OppLost]
theorem not_lost_of_kept (w : World) (h : KeptToCutoff w) (hp : w.paidSaleDate = none) : ¬ PriLost w := by
  obtain ⟨c, hc, hk⟩ := h
  intro ⟨l, c', hl, hc', hlt⟩
  rcases hc' with hc' | hc'
  · rw [hc] at hc'; cases hc'; have := hk l hl; omega
  · rw [hp] at hc'; cases hc'

end VJK.Civil.Lease

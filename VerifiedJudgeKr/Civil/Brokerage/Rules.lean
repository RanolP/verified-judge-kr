import VerifiedJudgeKr.Basic

/-!
# 공인중개사 보수·책임: 공인중개사법 제2조·제3조·제9조·제25조·제30조·제32조·제33조·제38조·제39조와 옛 부동산중개업법 (명제 규칙)

조문 원문은 싣지 않는다. 참조와 시행일은 `docs/broker33/rules.json`, `docs/broker33/versions.md`에 있다.

법의 이름과 조 번호는 다음과 같이 바뀌었다.
* 부동산중개업법(옛 법): 정의 제2조, 중개대상물 제3조, 개설등록 제4조, 고용인 제6조, 금지행위 제15조, 신의성실 제16조,
  확인·설명 제17조, 손해배상 제19조, 수수료 제20조, 등록취소·업무정지 제22조·제23조, 공제 제35조의2, 벌칙 제38조.
* 공인중개사의 업무 및 부동산 거래신고에 관한 법률: 2005. 7. 29. 법률 제7638호 전부개정, 2006. 1. 30. 시행.
* 공인중개사법: 2014. 1. 28. 법률 제12374호, 2014. 7. 29. 시행. "중개업자"가 "개업공인중개사", "수수료"가 "보수"로 바뀌었다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것.
2. **평가적 원시 술어**(`World`의 `Prop` 필드와 `docs/broker33/rules.json`의 `evaluative` 목록).
3. **규칙**(이 파일의 정의): 1·2에서 결론으로 가는 조문과 판례 법리. `[법리]`는 판례에서 온 것이다.

값 필드가 `none`이면 "판결문이 말하지 않는다"는 뜻이다. 정리는 모든 `w : World`에 대한 것이므로, 말하지 않은 사실에서는
부정 결론도 긍정 결론도 나오지 않는다.
-/

namespace VJK.Civil.Brokerage

/-! ## 원자 사실의 어휘 -/

/-- 중개한 거래의 목적물(사실). -/
inductive Obj
  /-- 토지. -/
  | land
  /-- 이미 있는 건축물(민법상 부동산인 것). -/
  | building
  /-- 판결문이 토지인지 건물인지 밝히지 않고 "부동산"이라고만 적은 것. -/
  | realEstate
  /-- 특정 동·호수에 대해 피분양자가 선정되었거나 분양계약이 체결된 뒤의, 장차 건축될 건물(분양권). -/
  | designatedUnit
  /-- 동·호수 추첨 전이지만 분양받는 것 자체는 보장되어 있고 대상 아파트 전체의 건축이 완료된 세대. -/
  | assuredUnit
  /-- 추첨에 당첨되거나 일정한 요건을 갖추면 분양·공급받을 수 있는 지위(입주권, 대토권, 조합원으로 충원될 지위). -/
  | chance
  /-- 토지에 정착하지 않아 민법상 부동산이 아닌 구조물. -/
  | movableStructure
  /-- 영업시설·비품, 거래처·신용·노하우·점포 위치의 이점 등 유·무형의 재산적 가치(권리금). -/
  | goodwill
  /-- 판결문이 "분양권"·"당첨권"이라고만 적고 동·호수가 특정되었는지 밝히지 않은 것. 중개대상물인지는 정해지지 않는다. -/
  | allotmentRight
  /-- 금전채권 자체. 근저당권을 설정하거나 이전하는 거래는 여기에 넣지 않는다. -/
  | monetaryClaim
  deriving Repr, DecidableEq

/-- 행위자가 그 거래에서 한 구실(사실). -/
inductive DealRole
  /-- 다른 사람들 사이의 거래를 알선했다. -/
  | intermediary
  /-- 자신이 거래의 직접 당사자(매도인·매수인·임대인·임차인)가 되었다. -/
  | principal
  deriving Repr, DecidableEq

/-- 문제 된 행위의 단계(사실). -/
inductive Stage
  /-- 계약의 체결을 알선하는 단계. -/
  | forming
  /-- 계약 체결 뒤 대금 지급·인도·등기 등 이행에 관여한 단계. -/
  | performance
  deriving Repr, DecidableEq

/-- 거래를 알선한 횟수·모습(사실). -/
inductive Pattern
  /-- 우연한 기회에 단 한 번 했다. -/
  | casualOnce
  /-- 여러 번 계속·반복해서 했다. -/
  | repeated
  deriving Repr, DecidableEq

/-- 책임을 지는지 문제 된 사람(사실). -/
inductive Defendant
  /-- 개업공인중개사(중개업자). -/
  | broker
  /-- 행위를 한 소속공인중개사·중개보조원 자신. -/
  | employee
  /-- 개업공인중개사도 그 고용인도 아닌 사람. -/
  | nonBroker
  /-- 공제사업을 하는 협회. -/
  | association
  deriving Repr, DecidableEq

/-- 손해를 일으킨 행위를 한 사람(사실). -/
inductive Actor
  /-- 개업공인중개사 자신. -/
  | broker
  /-- 그가 고용한 소속공인중개사·중개보조원. -/
  | employee
  /-- 그 밖의 사람(등록증을 빌린 사람, 사무소를 쓴 사람 등). -/
  | outsider
  deriving Repr, DecidableEq

/-- 손해를 입은 사람(사실). -/
inductive Victim
  /-- 중개된 거래의 당사자. -/
  | party
  /-- 거래당사자가 아닌 제3자. -/
  | third
  deriving Repr, DecidableEq

/-- 중개의뢰인의 쪽(사실). -/
inductive Side
  /-- 권리를 취득하려는 의뢰인(매수인·임차인 등). -/
  | acquirer
  /-- 권리를 이전하려는 의뢰인(매도인·임대인 등). -/
  | transferor
  deriving Repr, DecidableEq

/-- 확인·설명이 문제 된 사항(사실: 무엇에 관한 것인가). -/
inductive Item
  /-- 소재지·면적·용도·구조 등 기본 사항, 목적물의 상태. -/
  | condition
  /-- 입지. -/
  | location
  /-- 권리관계: 소유권·저당권·전세권·임차권·신탁 등. 처분하려는 사람이 진정한 권리자(대리인)인지도 든다.
  근저당권의 실제 피담보채무액은 여기가 아니라 `actualDebt`다. 상대방의 이행능력도 여기가 아니다.
  소송 관계인의 도움 없이는 쉽게 확인할 수 없는 소송자료의 내용은 여기가 아니라 `other`다([법리] 2007다44156). -/
  | rights
  /-- 같은 건물에 이미 살고 있는 다른 임차인의 보증금과 임대차의 시기·종기. 다가구주택인지, 공동저당권이 설정된 다세대주택인지는
  `multiHousehold`·`multiplex`·`jointMortgage`에 적는다. -/
  | otherTenancies
  /-- 토지이용계획, 공법상 거래규제·이용제한. -/
  | restriction
  /-- 주택 임대차의 관리비, 임대인의 정보 제시 의무·최우선변제, 전입세대확인서(2024년에 더한 사항). -/
  | leaseInfo2024
  /-- 민간임대주택의 임대보증금 보증(2024년에 더한 사항). -/
  | depositGuarantee
  /-- 근저당권의 채권최고액이 아니라 실제 피담보채무액. -/
  | actualDebt
  /-- 매수인이 매도인의 채무를 인수하는 약정의 법적 성격처럼, 법률사무에 속하는 사항. -/
  | legalNature
  /-- 그 밖의 사항. -/
  | other
  deriving Repr, DecidableEq

/-- 공소가 제기된 죄 또는 문제 된 금지행위. 괄호는 옛 부동산중개업법의 조항이다. -/
inductive Charge
  /-- 등록 없이 중개업을 한 죄: 제48조 제1호·제9조(옛 제38조 제1항 제1호·제4조). -/
  | unregistered
  /-- 보수·실비를 초과하여 금품을 받는 행위: 제33조 제1항 제3호(옛 제15조 제2호). -/
  | overFee
  /-- 거래상의 중요사항에 관한 거짓된 언행: 제33조 제1항 제4호(옛 제15조 제1호). -/
  | falseWords
  /-- 양도·알선이 금지된 부동산의 분양·임대와 관련 있는 증서의 매매 중개 등: 제33조 제1항 제5호(옛 제15조 제4호). -/
  | bannedPaper
  /-- 중개의뢰인과 직접 거래하는 행위: 제33조 제1항 제6호 앞부분(옛 제15조 제5호). -/
  | selfDeal
  /-- 거래당사자 쌍방을 대리하는 행위: 제33조 제1항 제6호 뒷부분. -/
  | dualAgency
  /-- 등록증·성명·상호 또는 공인중개사 자격증을 빌려주는 행위: 제19조 제1항·제49조 제1항 제7호, 제7조 제1항·제49조 제1항 제1호. -/
  | lending
  /-- 둘 이상의 중개사무소를 두는 행위: 제13조 제1항, 제49조 제1항 제4호(옛 제11조 제1항). -/
  | secondOffice
  /-- 탈세 등을 목적으로 등기를 하지 않은 부동산이나 전매 등이 제한된 부동산의 매매를 중개하는 등 부동산투기를 조장하는 행위:
  제33조 제1항 제7호, 제48조 제3호(옛 제15조 제6호). -/
  | speculation
  /-- 공인중개사가 아닌 사람이 공인중개사 또는 이와 유사한 명칭을 쓰는 행위: 제8조, 제49조 제1항 제2호(옛 제28조, 제38조 제2항 제7호). -/
  | similarTitle
  deriving Repr, DecidableEq

/-- 처분의 종류(사실). -/
inductive Sanction
  /-- 반드시 하여야 하는 등록취소: 제38조 제1항. -/
  | mustRevoke
  /-- 할 수 있는 등록취소: 제38조 제2항. -/
  | mayRevoke
  /-- 업무정지: 제39조 제1항. -/
  | suspend
  deriving Repr, DecidableEq

/-- 처분사유로 든 것(사실: 처분청이 무엇을 사유로 들었는가). -/
inductive Ground
  /-- 이 법을 위반하여 벌금형을 받은 결격사유: 제38조 제1항 제3호, 제10조 제1항 제11호. -/
  | finedUnderAct
  /-- 등록증 대여 등: 제38조 제1항 제6호. -/
  | lending
  /-- 업무정지기간 중의 중개업무: 제38조 제1항 제7호. -/
  | workedWhileSuspended
  /-- 둘 이상의 중개사무소: 제38조 제2항 제2호. -/
  | secondOffice
  /-- 제33조 제1항의 금지행위(`charge`가 어느 것인지 말한다): 제38조 제2항 제9호. -/
  | prohibitedAct
  /-- 확인·설명서의 미교부·미보존: 제39조 제1항 제6호. -/
  | noStatement
  /-- 확인·설명서나 거래계약서에 서명 및 날인을 하지 않음: 제39조 제1항 제7호·제9호. -/
  | noSignature
  /-- 그 밖의 사유. -/
  | other
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다. -/
structure World where
  -- 목적물과 행위
  /-- 거래의 목적물. -/
  object : Option Obj
  /-- 경매·공매 대상 부동산에 대한 권리분석 및 취득의 알선이었는지. -/
  auctionAid : Option Bool
  /-- 행위자의 구실. -/
  dealRole : Option DealRole
  /-- 행위의 단계. -/
  stage : Option Stage
  /-- 다른 사람의 의뢰를 받았는지. 직접 거래가 문제 된 사건에서는 그 거래의 상대방 본인(소유자 등)에게서 의뢰를 받았는지만 적고,
  그 대리인·수임인에게서 받은 것은 `requestedByAgent`에 적는다. -/
  requested : Option Bool
  /-- 직접 거래가 문제 된 사건에서, 그 거래의 상대방 본인에게서 대리권을 받은 대리인이나 사무의 처리를 위탁받은 수임인에게서
  의뢰를 받았는지. 그 사람도 중개의뢰인인지는 `Violation`의 규칙이 정한다. -/
  requestedByAgent : Option Bool
  /-- 거래를 알선한 횟수·모습. -/
  pattern : Option Pattern
  /-- 행위한 날(중개·계약·손해를 일으킨 행위). -/
  actDate : Option Date
  -- 지위
  /-- 중개사무소 개설등록을 했는지. -/
  registered : Option Bool
  /-- 공인중개사 자격이 있는지. -/
  licensed : Option Bool
  /-- 개업공인중개사·소속공인중개사·중개보조원·법인의 사원이나 임원(개업공인중개사등)인지. -/
  isBrokerEtc : Option Bool
  -- 보수
  /-- 중개대상물의 중개에 대한 보수로 약정한 금액(의뢰인 한쪽). -/
  feeAgreed : Option Won
  /-- 중개대상물의 중개에 대한 보수·사례 등 명목으로 현실로 받은 금액(의뢰인 한쪽). 권리금의 대가가 섞여 얼마인지 가를
  수 없으면 `none`이다. -/
  feeReceived : Option Won
  /-- 보수를 현실로 받았는지. 약속·요구에 그쳤으면 `some false`. -/
  feeActuallyReceived : Option Bool
  /-- [평가] 법원이 말한 법정 한도액(조례 등으로 계산한 값). -/
  capStated : Option Won
  /-- 목적물이 주택도, 시행규칙 제20조 제4항 제1호의 오피스텔도 아닌지. -/
  nonHousing : Option Bool
  /-- 매매대금 등 거래금액(임대차가 아닌 거래). -/
  salePrice : Option Won
  /-- 임대차 보증금. -/
  deposit : Option Won
  /-- 월 차임. -/
  monthlyRent : Option Won
  -- 확인·설명
  /-- 문제 된 사항. -/
  item : Option Item
  /-- 임대차 목적물이 다가구주택(의 일부)인지. -/
  multiHousehold : Option Bool
  /-- 임대차 목적물이 다세대주택 건물 가운데 임대의뢰인이 소유한 한 세대인지. -/
  multiplex : Option Bool
  /-- 그 목적물과, 같은 건물 안 임대의뢰인 소유의 다른 세대에 공동저당권(공동근저당권 포함)이 설정되어 있는지. -/
  jointMortgage : Option Bool
  /-- 의뢰인의 쪽. -/
  clientSide : Option Side
  /-- 그 사항을 설명했는지. 신탁관계가 설정된 부동산의 임대차에서는, 신탁사실을 알린 것만으로는 설명한 것이 아니고 신탁의 법적 의미와 효과
  (소유자가 수탁자이고, 수탁자의 승낙이 없으면 임대차로 대항할 수 없다는 것)까지 설명한 것이어야 `some true`다(2023다224327). -/
  explained : Option Bool
  /-- 임대인이 자료 요구에 불응했다거나 선순위 임차인이 있다는 것만 알리고, 보증금의 규모는 조사해 설명하지 않았는지. -/
  toldOnlyRefusal : Option Bool
  /-- 그 사항을 조사·확인했는지. -/
  investigated : Option Bool
  /-- 중개를 의뢰받은 날. -/
  requestDate : Option Date
  /-- 목적물이 민간임대주택인지. -/
  privateRental : Option Bool
  /-- 주택 임대차의 중개인지. -/
  housingLease : Option Bool
  /-- 사실과 다른 정보를 의뢰인에게 전달했는지. -/
  wrongInfo : Option Bool
  /-- 전달한 정보가 맞는지 확인했는지. -/
  verified : Option Bool
  /-- 의뢰인이 그 정보를 믿고 계약했는지. -/
  reliedOn : Option Bool
  /-- 자기가 중개하지 않은 계약인데 거래계약서 등을 작성·교부했는지. -/
  paperedWithoutDeal : Option Bool
  /-- 의뢰인이 중개보수를 지급했는지(결론에 쓰이지 않는다). -/
  feePaid : Option Bool
  -- 손해배상·공제
  /-- 책임이 문제 된 사람. -/
  defendant : Option Defendant
  /-- 손해를 일으킨 행위를 한 사람. -/
  actor : Option Actor
  /-- 손해를 입은 사람. -/
  victim : Option Victim
  /-- 거래당사자의 돈을 횡령·편취하는 등 고의로 손해를 입혔는지. -/
  misappropriated : Option Bool
  /-- 자기의 중개사무소를 그 행위의 장소로 제공했는지. -/
  placeProvided : Option Bool
  /-- 개업공인중개사가 협회의 공제에 가입했고 공제기간 안의 사고인지. -/
  poolCovered : Option Bool
  /-- [평가] 공제계약 당시 공제사고의 발생 여부가 이미 확정되어 있었는지. -/
  accidentSettled : Option Bool
  /-- 협회가 개업공인중개사의 기망을 이유로 공제계약을 취소했는지. -/
  poolRescinded : Option Bool
  /-- 거래당사자가 그 기망을 알았거나 알 수 있었는지. -/
  partyKnewFraud : Option Bool
  /-- 공제사고가 발생한 날. -/
  accidentDate : Option Date
  /-- [평가] 청구권자가 공제사고의 발생을 알았거나 알 수 있었던 날. -/
  knowableFrom : Option Date
  /-- 공제금을 재판상 청구한 날. -/
  suedOn : Option Date
  /-- 책임이 문제 된 사람(`defendant`) 자신이 고의로 그 불법행위를 저질렀거나 가담했는지. -/
  defendantIsCulprit : Option Bool
  /-- 협회에 공제금을 청구한 사건에서, 공제에 가입한 중개업자가 고의로 그 불법행위를 저질렀거나 가담했는지. -/
  memberIsCulprit : Option Bool
  -- 형사·금지행위
  /-- 문제 된 죄·금지행위. -/
  charge : Option Charge
  /-- 거짓된 말이나 행동을 하거나 사실을 숨기는 등 그 밖의 방법을 썼는지. -/
  falseStatement : Option Bool
  /-- 그 증서의 매매를 업으로 했는지. -/
  tradesPaper : Option Bool
  /-- 거래당사자 쌍방을 대리했는지. -/
  dualAgent : Option Bool
  /-- 자격이나 등록이 없는 사람이 그 명의로 중개업무를 실제로 수행했는지. -/
  outsiderWorked : Option Bool
  /-- 중개사무소등록증을 다른 사람에게 넘겨주거나 빌려주었는지. -/
  certHandedOver : Option Bool
  /-- 공인중개사 자격증을 다른 사람에게 넘겨주거나 빌려주었는지. -/
  licenseHandedOver : Option Bool
  /-- 중개업자가 그 사람이 그 명의로 중개업무를 하거나 하려는 것을 알고 있었는지. -/
  knewOutsider : Option Bool
  /-- 등록한 사무소 밖에 따로 둔 곳에 중개사무소임을 알 수 있는 표시가 있었는지. -/
  signShown : Option Bool
  /-- 그곳이 외부와 차단된 공간이었는지. -/
  enclosed : Option Bool
  /-- 그곳에 사무집기가 있었는지. -/
  furnished : Option Bool
  /-- [평가][법리] 표시·차단·집기 가운데 빠진 것이 있는데도 중개업을 영위하는 사무소로 볼 특별한 사정이 있다(2004도7264 s10의 유보). -/
  officeDespite : Prop
  -- 행정처분
  /-- 처분의 종류. -/
  sanction : Option Sanction
  /-- 처분사유. -/
  ground : Option Ground
  /-- 처분사유가 생긴 날. -/
  groundDate : Option Date
  /-- 처분한 날. -/
  sanctionDate : Option Date
  /-- 업무정지 기간(개월). -/
  suspendMonths : Option Nat
  /-- 받은 벌금액. -/
  fine : Option Won
  /-- 그 벌금이 고용인의 위반행위 때문에 양벌규정으로 받은 것인지. -/
  finedVicariously : Option Bool
  /-- 벌금형을 받은 날. -/
  finedOn : Option Date
  /-- 업무정지기간의 첫날과 끝날. -/
  suspendedFromTo : Option (Date × Date)
  /-- 업무정지기간에 했다는 중개업무의 날. -/
  workDate : Option Date
  /-- 거래당사자에게 교부한 서류에, 서명 및 날인할 의무가 있는 사람(관여한 소속공인중개사 포함) 모두가 서명했는지(중개업자가 보관하는 사본은 적지 않는다). -/
  signed : Option Bool
  /-- 거래당사자에게 교부한 서류에, 그 의무가 있는 사람 모두가 날인했는지(중개업자가 보관하는 사본은 적지 않는다). -/
  sealed : Option Bool
  /-- 확인·설명서를 교부했는지. -/
  statementGiven : Option Bool
  /-- 확인·설명서를 정해진 기간 보존했는지(공인전자문서센터에 보관한 경우 포함). -/
  statementKept : Option Bool
  -- 2027-01 규칙 추가(사실 필드)
  /-- 중개한 매매가, 파는 사람이 탈세 등 관계 법령을 위반할 목적으로 자기 앞으로 이전등기(보존등기)를 하지 않은 부동산의 전매인지. -/
  evasionResale : Option Bool
  /-- 중개한 매매의 목적물이 관계 법령의 규정에 의하여 전매 등 권리의 변동이 제한된 부동산인지. -/
  resaleRestricted : Option Bool
  /-- 피고인이 그 거래의 당사자로서 중개업자에게 중개를 의뢰한 사람이고, 문제 된 행위가 그 의뢰인지. -/
  askedAsClient : Option Bool
  /-- 중개사무소의 대표자를 가리키는 명칭(사무소 상호에 "대표"를 붙인 것 등)을 자기 명함 등에 썼는지. -/
  usesHeadTitle : Option Bool
  /-- 중개보조원 등 직접 손해를 입힌 사람 자신이 배상할 금액(과실상계 전 또는 그에 대한 과실상계 뒤의 금액). -/
  largerDebt : Option Won
  /-- 과실상계를 한 뒤 그를 고용한 개업공인중개사가 배상할 금액. -/
  smallerDebt : Option Won
  /-- 직접 손해를 입힌 사람(다액채무자)이 변제한 금액. -/
  paidByLarger : Option Won
  /-- 공제약관이 공제가입자의 고의로 인한 사고에도 공제금을 지급하도록 정했는지(`some false`: 고의 사고를 보상에서 뺐다). -/
  poolCoversIntent : Option Bool
  /-- 공제금을 청구하는 거래당사자가 중개업자의 그 고의 행위에 공모했거나 알면서도 묵인했는지(그 행위에 속은 사람이면 `some false`). -/
  claimantColluded : Option Bool
  /-- 공제에 가입한 중개업자가 공제금을 청구하는 거래당사자를 속여 돈을 가로채거나(사기) 그 돈을 횡령해 손해를 입혔는지. -/
  memberDefrauded : Option Bool
  /-- 법원이 정한 개업공인중개사의 책임비율(퍼센트). -/
  brokerSharePct : Option Nat
  /-- 법원이 정한, 그가 고용한 중개보조원의 책임비율(퍼센트). -/
  employeeSharePct : Option Nat
  /-- 중개하지 않고 작성한 거래계약서를 실제의 거래당사자가 아닌 사람에게 교부했는지. -/
  paperToOutsider : Option Bool
  /-- 매매·교환 등을 알선하는 행위를 종료한 날. -/
  brokerageEnded : Option Date
  /-- 공소가 제기된 날. -/
  indictedOn : Option Date
  -- 평가적 원시 술어
  /-- [평가] 목적물이 제3조의 중개대상물이다(`object`로 정해지지 않을 때). -/
  objectCovered : Prop
  /-- [평가][법리] 행위를 객관적으로 보아 사회통념상 거래의 알선·중개를 위한 행위로 인정된다(94다47261, 2005다32197). -/
  sociallyBrokerage : Prop
  /-- [평가][법리] 계약상 의무가 원만하게 이행되도록 주선할 것이 예정되어 있었다(2005다55008). -/
  followThroughPlanned : Prop
  /-- [평가] 알선을 업으로 했다(`pattern`으로 정해지지 않을 때). -/
  asBusiness : Prop
  /-- [평가] 자격은 있으나 등록하지 않은 사람의 보수 약정도 무효다(확인한 판결이 없어 열어 둔다). -/
  voidThoughLicensed : Prop
  /-- [평가] 보수가 부당하게 과다하여 신의성실·형평의 원칙에 반한다. -/
  unfairFee : Prop
  /-- [평가] 그 사항이 확인·설명할 사항이다(`item`으로 정해지지 않을 때). -/
  dutyItem : Prop
  /-- [평가] 아래 규칙이 담지 않은 다른 모습의 주의의무 위반이 있다. 결론 자체이므로 긍정하는 증명의 전제로 쓰지 않는다. -/
  otherBreach : Prop
  /-- [평가] 행위자에게 고의 또는 과실이 있다. -/
  negligent : Prop
  /-- [평가] 소속공인중개사·중개보조원의 행위가 업무상 행위다. -/
  onDuty : Prop
  /-- [평가] 재산상 손해가 생겼다. -/
  damage : Prop
  /-- [평가] 그 행위와 손해 사이에 인과관계가 있다. -/
  causation : Prop
  /-- [평가] 그 공제계약이 사무소 제공으로 인한 책임(제30조 제2항)도 보장한다. -/
  placePooled : Prop
  /-- [평가] 피해자에게 손해의 발생·확대에 관한 과실이 있다. -/
  victimCareless : Prop
  /-- [평가][법리] 그 고의의 불법행위가 피해자의 부주의를 이용한 것이다. -/
  exploitedCarelessness : Prop
  /-- [평가] 거짓된 언행이나 그릇된 정보의 대상이 거래상의 중요사항(계약체결 여부를 정하는 데 중요한 사항)이다. -/
  importantMatter : Prop
  /-- [평가] 그 언행으로 중개의뢰인의 판단을 그르치게 했다. -/
  misled : Prop
  /-- [평가] 관계 법령에서 양도·알선이 금지된 부동산의 분양·임대 등과 관련 있는 증서다. -/
  paperBanned : Prop
  /-- [평가] 벌금액의 하한이 없던 때의 결격사유 조항이 적용된다. -/
  oldFineRule : Prop
  /-- [평가] `Ground.other`로 든 처분사유가 있다. -/
  otherGround : Prop
  /-- [평가] 재량권을 일탈·남용했다. -/
  abuse : Prop
  /-- [평가] 공동가공의 의사와 기능적 행위지배로 중개업자의 범죄를 함께 실행했다(형법 제30조의 일반 요건). -/
  jointControl : Prop
  /-- [평가][법리] 쓴 명칭이 일반인으로 하여금 공인중개사로 오인하게 할 위험이 있다(2014도12437). -/
  titleMisleads : Prop
  /-- [평가] 고의 사고를 보상에서 뺀 공제약관 조항이 유효하고 그 사고에 적용된다. -/
  intentClauseValid : Prop

/-! ## 중개대상물: 제3조, 시행령 제2조 -/

/-- 목적물의 종류만으로 중개대상물인지 정해지는 범위.
* 토지, 건축물 그 밖의 토지의 정착물.
* [법리] 장차 건축될 건물도 동·호수가 특정되어 피분양자가 선정되거나 분양계약이 체결된 뒤에는 든다(2004도62, 2011다77870).
  [법리 assured_unit] 추첨 전이라도 분양이 보장되고 건축이 완료되었으면 든다(2010다16519).
* [법리] 당첨·공급될 수 있는 지위는 들지 않는다(89도1885, 2011다23682, 2013다14903).
* [법리] 민법상 부동산이 아닌 구조물과 권리금의 대상인 재산적 가치는 들지 않는다(2008도9427, 2005도6054).
  금전채권도 들지 않는다(2017도13559).
`allotmentRight`는 이것만으로 정해지지 않아 `ObjectOk`가 `objectCovered` 판단을 받는다(여기의 값은 쓰이지 않는다). -/
def Obj.Covered : Obj → Prop
  | .land | .building | .realEstate | .designatedUnit | .assuredUnit => True
  | .chance | .movableStructure | .goodwill | .monetaryClaim | .allotmentRight => False

/-- 거래의 목적물이 중개대상물이다. -/
def ObjectOk (w : World) : Prop :=
  match w.object with
  | some .allotmentRight | none => w.objectCovered
  | some o => o.Covered

/-! ## 중개행위: 제2조 제1호, 제30조 제1항 -/

/-- 중개행위다(제2조 제1호의 "중개").
* 목적물이 중개대상물이고, 다른 사람 사이의 거래를 알선했다. 자신이 직접 당사자가 된 거래는 알선이 아니다
  ([법리] 2010다101486, 2008다22276).
* [법리] 계약 체결의 알선이거나, 체결 뒤의 행위라도 이행의 주선이 예정되어 있었으면 든다(2005다55008, 2012다102940,
  2012다42154). 그 밖의 경우는 객관적으로 보아 사회통념상 알선·중개를 위한 행위인지에 따른다(2005다32197).
  중개업자의 주관적 의사는 묻지 않는다. -/
def BrokerageAct (w : World) : Prop :=
  ObjectOk w ∧ w.dealRole = some .intermediary ∧
    (w.stage = some .forming ∨ (w.stage = some .performance ∧ w.followThroughPlanned) ∨ w.sociallyBrokerage)

/-- 손해배상책임(제30조, 옛 제19조)에서 말하는 중개행위다.
[법리] 경매 대상 부동산의 권리분석 및 취득의 알선은 제2조의 "중개"는 아니지만(2001도790) 여기에는 든다(2005다40853).
공매 대상 부동산도 같고, 보수 한도도 이 행위에 적용된다(2017다243723). -/
def LiabilityAct (w : World) : Prop := BrokerageAct w ∨ w.auctionAid = some true

/-- 업으로 했다. [법리 casual_not_business] 우연한 기회에 단 한 번 한 것은 업으로 한 것이 아니다(2010다86525). -/
def Business (w : World) : Prop :=
  match w.pattern with
  | some .casualOnce => False
  | some .repeated => True
  | none => w.asBusiness

/-! ## 보수: 제32조, 시행규칙 제20조(옛 제20조) -/

/-- 임대차의 거래금액: 시행규칙 제20조 제5항 제1호.
보증금에 월 차임의 100배를 더하고, 그 합이 5천만원 미만이면 월 차임의 70배를 더한다(2006. 6. 15. 건설교통부령 제521호,
같은 날 이후 체결한 임대차부터. 부칙 ②). -/
def leaseAmount (deposit monthly : Won) : Won :=
  if deposit + monthly * 100 < 50000000 then deposit + monthly * 70 else deposit + monthly * 100

/-- 거래금액이 `a`다. 임대차는 2006. 6. 15. 이후의 것만 계산한다. -/
def DealAmount (w : World) (a : Won) : Prop :=
  w.salePrice = some a ∨
  w.salePrice = none ∧ ∃ d m t, w.deposit = some d ∧ w.monthlyRent = some m ∧ w.actDate = some t ∧ 20060615 ≤ t ∧ a = leaseAmount d m

/-- 금액 `f`가 법정 한도를 넘는다.
* 법원이 말한 한도액보다 크다(주택은 시·도 조례가 정하므로 여기서 계산하지 않는다).
* 매매와 임대차가 같은 기회에 있으면 매매 금액만 쓰는 특칙(시행규칙 제20조 제5항 제3호), 실비, 스스로 명시한 상한요율(제7항)은 옮기지 않았다.
* 주택 외의 중개대상물은 거래금액의 1천분의 9를 넘는다(시행규칙 제20조 제4항 제2호. 2006. 1. 30. 시행 뒤의 거래만 계산한다).
* 그 전의 매매는 중개대상물의 종류를 묻지 않고 거래가액의 0.9%를 넘는다. 옛 시행규칙 제23조의2 제1항이 의뢰인 한쪽에게서 받을 수 있는 한도를
  0.2%에서 0.9% 이내로 정하고 그 안에서 조례가 요율을 정하므로(2000다54406 s17, 2004도62 s7), 조례가 어떻든 0.9%를 넘으면 한도를 넘는다.
  이 요율을 정한 건설교통부령 제250호의 시행일(2000. 10. 1., 2000다54406 s17)부터의 거래만 계산한다. -/
def OverCap (w : World) (f : Won) : Prop :=
  (∃ c, w.capStated = some c ∧ c < f) ∨
  (w.nonHousing = some true ∧ ∃ a t, DealAmount w a ∧ w.actDate = some t ∧ 20060130 ≤ t ∧ 9 * a < 1000 * f) ∨
  (∃ a t, w.salePrice = some a ∧ w.actDate = some t ∧ 20001001 ≤ t ∧ t < 20060130 ∧ 9 * a < 1000 * f)

/-- 보수 약정 가운데 한도를 넘는 부분이 무효다.
[법리] 한도를 정한 규정은 강행법규여서 한도를 넘는 약정은 그 넘는 범위에서 무효다(2005다32159).
[법리] 중개대상물이 아닌 권리금 등의 거래에는 한도가 적용되지 않는다(2005도6054).
중개행위의 대가가 아니면(분양대행 등) 한도가 적용되지 않는다(2004도5271, 98도1914). -/
def ExcessVoid (w : World) : Prop :=
  ObjectOk w ∧ LiabilityAct w ∧ ∃ f, (w.feeAgreed = some f ∨ w.feeReceived = some f) ∧ OverCap w f

/-- 등록 없이 한 중개의 보수 약정이 전부 무효다.
[법리] 공인중개사 자격이 없는 사람이 개설등록 없이 중개업을 하면서 한 보수 약정은 강행법규 위반으로 무효다(2008다75119).
[법리 casual_once] 업으로 한 것이 아니면 무효가 아니다(2010다86525). -/
def AgreementVoid (w : World) : Prop :=
  BrokerageAct w ∧ w.registered = some false ∧ (w.licensed = some false ∨ w.voidThoughLicensed) ∧ Business w

/-- [법리] 무효가 아닌 약정도 보수가 부당하게 과다하면 상당한 범위로 감액된다(2010다86525). -/
def Reducible (w : World) : Prop := ¬ AgreementVoid w ∧ w.unfairFee

/-! ## 확인·설명의무: 제25조, 제29조 제1항, 시행령 제21조(옛 제16조·제17조) -/

/-- 확인·설명할 사항이다.
* 상태·입지·권리관계, 법령에 따른 거래·이용제한은 법률이 직접 든다(제25조 제1항 제1호·제2호, 옛 제17조 제1항).
  [법리] 권리관계에는 처분하려는 사람이 진정한 권리자인지도 든다(92다55350, 2007다44156).
* [법리] 다가구주택의 일부를 임차할 때 다른 임차인의 보증금과 임대차의 시기·종기도 든다(2011다63857).
  [법리] 다세대주택 가운데 임대의뢰인 소유의 한 세대를 임차할 때도, 그 세대와 같은 건물 안 임대의뢰인 소유의 다른 세대에
  공동저당권이 설정되어 있으면 그 다른 세대의 임차인의 보증금과 임대차의 시기·종기가 든다(2024다305087). 이 판결은 다른 세대의
  등기부에 표시된 선순위권리도 확인·설명하라고 하는데, 그것을 가리키는 `Item`은 두지 않았다.
  그 밖의 건물에서 드는지를 말한 판결은 확인하지 못해, 들지 않는다고 끌어내지 않고 `dutyItem` 판단을 받는다.
* 관리비, 정보 제시 의무 등은 주택 임대차에만, 2024. 7. 10. 이후 의뢰받은 것부터 든다(대통령령 제34401호 부칙 제1조·제2조).
* 민간임대주택의 임대보증금 보증도 같은 날부터 든다(영 제21조 제1항 제12호).
* [법리] 근저당권은 채권최고액을 설명하면 되고 실제 피담보채무액까지 설명할 의무는 없다(98다30667).
* [법리] 채무인수의 법적 성격 같은 법률사무에 속하는 사항은 들지 않는다(2024다239364, 2024다292525).
* 그 밖의 사항과 목적이 적히지 않은 사항은 `dutyItem` 판단을 받는다. -/
def DutyItem (w : World) : Prop :=
  match w.item with
  | some .condition | some .location | some .rights | some .restriction => True
  | some .otherTenancies =>
      w.multiHousehold = some true ∨ (w.multiplex = some true ∧ w.jointMortgage = some true) ∨ w.dutyItem
  | some .leaseInfo2024 => w.housingLease = some true ∧ ∃ d, w.requestDate = some d ∧ 20240710 ≤ d
  | some .depositGuarantee =>
      w.housingLease = some true ∧ w.privateRental = some true ∧ ∃ d, w.requestDate = some d ∧ 20240710 ≤ d
  | some .legalNature | some .actualDebt => False
  | some .other | none => w.dutyItem

/-- 확인·설명의무를 위반했다: 권리를 취득하려는 의뢰인에 대해 그 사항을 조사·확인하지 않았거나 설명하지 않았다
(제25조 제1항은 "확인하여 … 설명"하게 한다).
[법리] 다가구주택에서 임대인이 자료 요구에 불응했다는 것이나 선순위 임차인이 있다는 것만 알리고, 세대 수나 주변 시세 등으로
보증금의 규모를 조사해 설명하지 않은 것도 위반이다(2024다281297, 2024다283668). 다가구주택이 아닌 건물에는 넓히지 않는다.
현행법은 권리를 취득하려는 의뢰인에게 설명하게 한다. 옛 제17조를 인용한 판결은 "중개의뢰인에게"라고도 적으므로(92다55350),
옛 사건에서 의뢰인의 쪽만으로 위반이 아니라고 끌어내지 않는다. -/
def ExplanationBreach (w : World) : Prop :=
  DutyItem w ∧ w.clientSide = some .acquirer ∧
    (w.explained = some false ∨ w.investigated = some false ∨
      (w.item = some .otherTenancies ∧ w.multiHousehold = some true ∧ w.toldOnlyRefusal = some true))

/-- [법리] 설명할 의무가 없는 사항이라도 계약체결 여부를 정하는 데 중요하면, 그릇된 정보를 제대로 확인하지 않은 채 진실인 것처럼 전달해 의뢰인이 믿고 계약했으면
선량한 관리자의 주의의무 위반이다(98다30667, 2008다42836). -/
def MisinformationBreach (w : World) : Prop :=
  w.importantMatter ∧ w.wrongInfo = some true ∧ w.verified = some false ∧ w.reliedOn = some true

/-- 중개업자의 의무 위반이 있다.
[법리] 중개하지 않은 거래의 계약서 등을 작성·교부한 것도 위반이다(2009다78863).
보수를 받았는지는 묻지 않는다([법리] 2001다71484). -/
def DutyBreach (w : World) : Prop :=
  ExplanationBreach w ∨ MisinformationBreach w ∨ w.paperedWithoutDeal = some true ∨ w.otherBreach

/-! ## 손해배상책임: 제30조 제1항·제2항, 제15조 제2항(옛 제19조, 제6조 제5항) -/

/-- 행위가 개업공인중개사의 행위로 귀속된다: 스스로 했거나, 고용한 사람이 업무상 했다(제15조 제2항). -/
def Attributed (w : World) : Prop :=
  w.actor = some .broker ∨ (w.actor = some .employee ∧ w.onDuty)

/-- 고의 또는 과실이 있다. 의무 위반이 인정되면 과실도 있는 것으로 둔다. -/
def Fault (w : World) : Prop := w.misappropriated = some true ∨ DutyBreach w ∨ w.negligent

/-- 개업공인중개사에게 제30조 제1항의 책임을 물을 요건: 중개행위를 하면서 고의·과실로 거래당사자에게 재산상 손해를 입혔다. -/
def Art30Main (w : World) : Prop :=
  Attributed w ∧ LiabilityAct w ∧ Fault w ∧ w.victim = some .party ∧ w.damage ∧ w.causation

/-- 제30조 제2항의 요건: 자기의 중개사무소를 다른 사람의 중개행위의 장소로 제공해 거래당사자에게 손해를 입혔다.
고의·과실은 문언에 없다. 1993. 12. 27. 법률 제4628호가 새로 두었다(2005다58069). 그 법의 시행일은 원문을 보지 못해
공포일을 하한으로 둔다. -/
def Art30Place (w : World) : Prop :=
  w.placeProvided = some true ∧ w.actor = some .outsider ∧ LiabilityAct w ∧ w.victim = some .party ∧
  w.damage ∧ w.causation ∧ ∃ d, w.actDate = some d ∧ 19931227 ≤ d

/-- 개업공인중개사가 제30조에 따라 손해배상책임을 진다.
[법리] 책임을 지는 사람은 개업공인중개사에 한정된다(2007다44156). 제30조 제1항·제2항(옛 제19조 제1항·제2항)의 주어가 개업공인중개사뿐이다. -/
def BrokerLiable (w : World) : Prop :=
  w.defendant = some .broker ∧ (Art30Main w ∨ Art30Place w)

/-- [법리] 소속공인중개사·중개보조원 자신도 불법행위자로서 책임을 진다. 제15조 제2항은 그 책임을 면하게 하지 않는다
(2006다29945, 2011다77870). -/
def EmployeeLiable (w : World) : Prop :=
  w.defendant = some .employee ∧ w.actor = some .employee ∧ Fault w ∧ w.damage ∧ w.causation

/-! ## 공제: 제30조 제3항, 제42조(옛 제19조 제3항, 제35조의2) -/

/-- 협회가 공제금을 지급할 본문 요건: 공제에 가입한 개업공인중개사가 제30조 제1항 또는 제2항의 책임을 진다.
[법리] 제2항의 책임을 보장하는 공제도 할 수 있고, 보장하는지는 그 공제계약에 따른다(2005다58069). 공제계약의 무효·취소와 시효는 `PoolDefense`에 따로 둔다. -/
def PoolLiable (w : World) : Prop :=
  w.defendant = some .association ∧ w.poolCovered = some true ∧
    (Art30Main w ∨ (Art30Place w ∧ w.placePooled))

/-- [법리] 공제계약 당시 공제사고의 발생 여부가 확정되어 있었으면 공제계약은 무효다. 장래 사고를 일으킬 의도가 있었다는
것만으로는 무효가 아니다(2010다93035, 2014다212926). -/
def PoolVoid (w : World) : Prop := w.accidentSettled = some true

/-- [법리] 협회가 기망을 이유로 공제계약을 취소해도, 거래당사자가 그 기망을 알았거나 알 수 있었던 경우가 아니면
대항하지 못한다(2010다93035). -/
def RescissionBinds (w : World) : Prop := w.poolRescinded = some true ∧ w.partyKnewFraud = some true

/-! ### 기간

기간은 첫날을 넣지 않고 세어 햇수가 지난 날의 끝에 만료한다(민법 제157조·제160조). 말일이 토요일이나 공휴일이면 그 다음 날에
만료하는데(민법 제161조) 달력을 옮기지 않아 반영하지 않았다. 말일의 바로 다음 날이 문제 되는 사건에는 `Elapsed`를 쓰지 않는다. -/

/-- 윤년이다. -/
def isLeap (y : Nat) : Bool := (y % 4 == 0 && y % 100 != 0) || y % 400 == 0

/-- 그 달의 날 수. -/
def monthDays (y m : Nat) : Nat :=
  if m = 2 then (if isLeap y then 29 else 28) else if m = 4 ∨ m = 6 ∨ m = 9 ∨ m = 11 then 30 else 31

/-- 다음 날. -/
def nextDay (d : Date) : Date :=
  let y := d / 10000
  let m := d / 100 % 100
  if d % 100 < monthDays y m then d + 1
  else if m < 12 then y * 10000 + (m + 1) * 100 + 1
  else (y + 1) * 10000 + 101

/-- `from'`부터 `years`년의 기간이 `at'`에는 이미 지났다. -/
def Elapsed (from' : Date) (years : Nat) (at' : Date) : Prop := nextDay from' + years * 10000 ≤ at'

instance (a : Date) (n : Nat) (b : Date) : Decidable (Elapsed a n b) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- 공제금청구권의 시효 햇수: 상법 제662조(제664조로 공제에 준용). 2015. 3. 12. 전에 생긴 청구권은 2년, 그 뒤는 3년
(법률 제12397호 부칙 제1조·제2조 제1항·제4항). -/
def poolYears (accident : Date) : Nat := if 20150312 ≤ accident then 3 else 2

/-- 공제금청구권의 시효가 완성된 뒤에 청구했다.
[법리] 시효는 청구권자가 공제사고의 발생을 알았거나 알 수 있었던 때부터 진행한다(2011다53249). 중단 사유는 옮기지 않았다. -/
def PoolBarred (w : World) : Prop :=
  ∃ a s c, w.accidentDate = some a ∧ w.knowableFrom = some s ∧ w.suedOn = some c ∧ Elapsed s (poolYears a) c

/-- 협회가 지급을 거절할 사유가 있다. -/
def PoolDefense (w : World) : Prop := PoolVoid w ∨ RescissionBinds w ∨ PoolBarred w

/-- 손해를 메우는 제도의 성격. -/
inductive CoverKind
  /-- 보증보험적 성격: 다른 사람의 불법행위·채무불이행으로 인한 배상책임을 보증한다. -/
  | guarantee
  /-- 그 밖의 보험. -/
  | ordinary
  deriving Repr, DecidableEq

/-- [법리 pool_is_guarantee] 협회의 공제는 중개업자의 불법행위·채무불이행으로 인한 손해배상책임을 보증하는 보증보험적 성격의 제도다
(94다47261 s19. 2010다92407 s9·2011다77870 s19도 같다). -/
def associationCover : CoverKind := .guarantee

/-- 상법 제659조(보험계약자의 고의·중과실로 생긴 사고에 대한 보험자의 면책)가 적용된다.
[법리 guarantee_659] 보증보험에는 특별한 사정이 없는 한 적용되지 않는다(94다47261 s17·s18, 95다12613). 그 특별한 사정은 피보험자가
보험계약자의 사기행위에 공모했거나 알면서 묵인한 경우다(94다10511, 93다3417). 공제에서는 공제금을 청구하는 거래당사자가 피보험자의 자리에 선다.
[법리 pool_659] 보증보험에 관한 이 법리가 협회의 공제에도 미친다는 걸음은 94다47261에만 있다. -/
def Art659Applies (w : World) : CoverKind → Prop
  | .guarantee => w.claimantColluded = some true
  | .ordinary => True

/-- 협회가, 공제가입자의 고의로 인한 사고라는 이유로 지급을 거절할 수 있다: 상법 제659조 또는 고의 사고를 뺀 약관 조항.
약관 조항이 유효한지는 `intentClauseValid`(평가)에 맡긴다. 협회에 대한 청구에만 쓴다. -/
def IntentDefense (w : World) : Prop :=
  w.defendant = some .association ∧ w.memberIsCulprit = some true ∧
    (Art659Applies w associationCover ∨ (w.poolCoversIntent = some false ∧ w.intentClauseValid))

/-! ## 일부 변제의 효력 -/

/-- 중개보조원이 손해배상액의 일부를 변제해, 그를 고용한 개업공인중개사의 배상액에서 `r`만큼이 소멸한다.
[법리] 금액이 다른 부진정연대채무에서 다액채무자가 일부를 변제하면 그가 단독으로 부담하는 부분부터 소멸한다. 과실상계로 배상액이 줄어든
개업공인중개사와 중개보조원 사이에도 같다(2012다74236 전원합의체 s63~s65. 과실비율설을 따른 93다53696 등은 변경되었다).
그래서 공동으로 부담하는 부분은 변제액이 단독 부담부분(`l - s`)을 넘는 만큼만 소멸한다. -/
def SmallerReduction (w : World) (r : Won) : Prop :=
  w.defendant = some .broker ∧ w.actor = some .employee ∧
    ∃ l s p, w.largerDebt = some l ∧ w.smallerDebt = some s ∧ w.paidByLarger = some p ∧ s ≤ l ∧ p ≤ l ∧ r = max 0 (p - (l - s))

/-! ## 과실상계: 민법 제763조·제396조 -/

/-- [법리] 피해자의 부주의를 이용해 고의로 불법행위를 한 바로 그 사람에 대한 청구다(2005다32197).
협회에 대한 청구는 공제에 가입한 중개업자가 그런 사람인지로 본다(2005다32197, 2010다92407).
[법리 offset_pool] 그 중개업자가 거래당사자를 속이거나 그 돈을 횡령한 사고로 공제금을 청구한 것이면, 부주의를 이용했는지를 따로 묻지 않고
협회의 과실상계를 허용하지 않는다(2005다32197 s17. 사기·횡령 같은 영득행위에는 과실상계를 하지 않는다는 2010다34159 등과 같은 쪽이다).
협회가 아닌 사람에 대한 청구에는 이 둘째 경우를 쓰지 않는다. -/
def IntentionalExploiter (w : World) : Prop :=
  (((w.defendant = some .association ∧ w.memberIsCulprit = some true) ∨
    (w.defendant ≠ some .association ∧ w.defendantIsCulprit = some true)) ∧ w.exploitedCarelessness) ∨
  (w.defendant = some .association ∧ w.memberIsCulprit = some true ∧ w.memberDefrauded = some true)

/-- 과실상계를 한다.
[법리] 중개의뢰인에게 거래관계를 조사·확인할 책임을 게을리한 부주의가 있으면 참작한다(2012다69654).
[법리] 피해자의 부주의를 이용해 고의로 불법행위를 한 바로 그 사람은 과실상계를 주장하지 못하지만(`IntentionalExploiter`),
고용했을 뿐 가담하지 않은 중개업자에 대한 청구에서는 참작한다(2008다22276, 2011다21143). -/
def Offset (w : World) : Prop := w.victimCareless ∧ ¬ IntentionalExploiter w

/-- 개업공인중개사의 책임비율과 그가 고용한 중개보조원의 책임비율을 따로 정한 것이 허용된다.
[법리] 개업공인중개사가 사용자일 뿐 불법행위에 관여하지 않았다는 등의 개별 사정까지 고려하여 중개보조원보다 가볍게 책임을 제한할 수
있다(2015다242429 s18). 비율 자체가 형평에 반하는지(사실심의 재량)는 말하지 않는다. -/
def LighterLimitAllowed (w : World) : Prop :=
  w.defendant = some .broker ∧ w.victimCareless ∧ ∃ b e, w.brokerSharePct = some b ∧ w.employeeSharePct = some e ∧
    (b = e ∨ (b < e ∧ w.defendantIsCulprit = some false))

/-! ## 중개하지 않은 계약서의 작성·교부와 예견가능성 -/

/-- [법리] 중개업자가 자신의 중개로 계약이 체결되지 않았는데도 거래계약서를 작성해 실제의 거래당사자가 아닌 사람에게 교부하면, 제3자가
그 내용을 진실한 것으로 믿고 거래하게 될 가능성을 다른 특별한 사정이 없는 한 능히 짐작할 수 있다고 본다(2009다78863 s26).
특별한 사정은 따로 본다: 이 술어는 그런 사정이 없다는 것까지 말하지 않는다. -/
def PaperForeseeable (w : World) : Prop := w.paperedWithoutDeal = some true ∧ w.paperToOutsider = some true

/-! ## 금지행위와 벌칙: 제33조, 제48조, 제49조(옛 제15조, 제38조) -/

/-- 등록한 사무소 밖의 다른 중개사무소를 두었다: 제13조 제1항.
[법리] 등록기준에 맞는 건물일 필요는 없지만, 중개사무소임을 알 수 있는 표시와 함께 외부와 차단되고 사무집기를 갖춘 독립된
공간이어야 한다(2003도7508, 2004도7264). [법리 office_sufficient] 셋을 갖추면 건축법상 건물이 아니어도 사무소라는 말은 2003도7508에만
있다. 뒤의 판결이 "특별한 사정이 없는 한"이라고 유보하므로, 셋 가운데 빠진 것이 있어도 사무소로 볼
특별한 사정은 `officeDespite`로 남긴다.
개설등록을 한 사람에게만 적용된다. 법인이 신고한 분사무소의 예외(제13조 제3항)는 옮기지 않았다. -/
def SecondOffice (w : World) : Prop :=
  w.registered = some true ∧
    ((w.signShown = some true ∧ w.enclosed = some true ∧ w.furnished = some true) ∨ w.officeDespite)

/-- 등록증(성명·상호)을 빌려주었다: 제19조 제1항. 등록취소 사유다(제38조 제1항 제6호).
조문은 성명·상호를 사용하여 중개업무를 하게 하는 것과 등록증을 양도·대여하는 것을 나란히 든다.
[법리] 대여는 다른 사람이 공인중개사로 행세하며 업무를 하려는 것을 알면서 빌려주는 것이다(2006도9334, 2012도4542).
[법리] 무자격자가 실질적으로 그 명의로 중개업무를 수행하게 한 것이어야 하고, 경영 관여나 투자·이익분배만으로는 안 된다.
외관이 아니라 실질로 본다(2006도9334, 2012도4542). 무자격자가 한 일이 중개행위여야 한다(2012도4542). -/
def RegistrationLending (w : World) : Prop :=
  w.knewOutsider = some true ∧
    ((w.outsiderWorked = some true ∧ BrokerageAct w) ∨ w.certHandedOver = some true)

/-- 등록증이나 공인중개사 자격증을 빌려준 죄: 제19조 제1항 또는 제7조 제1항. 자격증만 빌려준 것은 등록취소 사유(제38조 제1항
제6호)가 아니므로 `GroundMet`은 `RegistrationLending`을 쓴다. -/
def Lending (w : World) : Prop :=
  RegistrationLending w ∨ (w.knewOutsider = some true ∧ w.licenseHandedOver = some true)

/-- 죄 또는 금지행위의 요건을 갖췄다. 고의와 위법성·책임 조각사유는 따로 보지 않는다.
* 무등록 중개업: 의뢰를 받아 보수를 받고 중개를 업으로 했다. [법리] 보수를 현실로 받지 않고 약속·요구에 그쳤으면 중개업이
  아니다(2006도4842, 2010도16970).
* 초과 보수: [법리] 사례비·수고비 등 명목을 묻지 않고, 받은 때에 기수가 되며 뒤에 돌려주어도 같다(2004도4136).
* 거짓된 언행: [법리] 중요사항에는 가격에 관한 사항도 든다(2007도9149).
* 증서: 그 매매·교환을 중개하거나 매매를 업으로 했다. [법리] 분양권이나 당첨권 자체의 거래는
  증서의 거래가 아니다(89도1885, 89도1886, 2021도17722). 공급받을 지위를 나타내는 증서(이른바 딱지 등)는 `paperBanned`로 본다.
  [법리 contract_paper] 분양권을 팔면서 분양계약서가 함께 넘어갔어도 같다(2021도17722 s44).
* 초과 보수에서 중개행위의 대가가 아닌 돈은 보수가 아니다([법리] 2004도5271).
* 직접 거래: [법리] 중개의뢰를 받았어야 하고, 의뢰받은 거래의 직접 상대방이 되어야 한다(2005도4494).
  [법리] 중개의뢰인에는 소유자만이 아니라 그 대리인이나 거래 사무의 처리를 위탁받은 수임인도 든다(90도1872).
* 투기조장(제33조 제1항 제7호, 옛 제15조 제6호): 조문이 든 두 가지(탈세 등 목적의 미등기 전매, 전매가 제한된 부동산)의 매매를 중개했다. [법리 no_gain_needed] 전매차익이
  생기지 않았어도 같다(90누4464). [법리] 처벌 대상은 중개행위이므로(2013도3246 s18) 자신이 당사자가 되어 판 것은 들지 않는다. 전매 제한은
  `resaleRestricted`(어느 법령이 제한하는지는 옮기지 않았다).
* 유사명칭: [법리] 중개사무소의 대표자를 가리키는 명칭은 공인중개사와 유사한 명칭이다(2006도9334 s9). 그 밖의 명칭은
  일반인이 공인중개사로 오인할 위험이 있는지에 따른다(2014도12437, `titleMisleads`). -/
def Violation (w : World) : Prop :=
  match w.charge with
  | some .unregistered =>
      w.registered = some false ∧ w.requested = some true ∧ BrokerageAct w ∧ Business w ∧ w.feeActuallyReceived = some true
  | some .overFee =>
      w.isBrokerEtc = some true ∧ ObjectOk w ∧ LiabilityAct w ∧ ∃ f, w.feeReceived = some f ∧ OverCap w f
  | some .falseWords =>
      w.isBrokerEtc = some true ∧ ObjectOk w ∧ w.falseStatement = some true ∧ w.importantMatter ∧ w.misled
  | some .bannedPaper =>
      w.isBrokerEtc = some true ∧ (w.dealRole = some .intermediary ∨ w.tradesPaper = some true) ∧
      (match w.object with
       | some .designatedUnit | some .assuredUnit | some .allotmentRight => False
       | _ => w.paperBanned)
  | some .selfDeal =>
      w.isBrokerEtc = some true ∧ (w.requested = some true ∨ w.requestedByAgent = some true) ∧
        w.dealRole = some .principal
  | some .dualAgency => w.isBrokerEtc = some true ∧ w.dualAgent = some true
  | some .lending => Lending w
  | some .secondOffice => SecondOffice w
  | some .speculation =>
      w.isBrokerEtc = some true ∧ (w.evasionResale = some true ∨ w.resaleRestricted = some true) ∧ BrokerageAct w
  | some .similarTitle => w.licensed = some false ∧ (w.usesHeadTitle = some true ∨ w.titleMisleads)
  | none => False

/-- 스스로 요건을 갖추지 못했어도 중개업자의 무등록 중개업·투기조장 행위의 공동정범으로 처벌할 수 있다.
[법리] 처벌 규정은 중개행위만 대상으로 삼고 중개의뢰행위는 중개행위에 대응하는 별개의 행위이므로, 거래당사자가 중개를 의뢰한 것을
중개행위의 공동정범으로 처벌할 수 없다(2013도3246 s17·s18. 대향범에 관한 2011도6287을 인용한다). -/
def JointlyGuilty (w : World) : Prop :=
  w.jointControl ∧
    ¬ (w.askedAsClient = some true ∧ (w.charge = some .unregistered ∨ w.charge = some .speculation))

/-- 증서 중개죄(제33조 제1항 제5호, 제48조 제3호)의 공소시효가 완성된 뒤에 공소가 제기되었다.
[법리] 시효는 거래당사자 사이의 매매·교환을 알선하는 행위를 종료한 때부터 진행한다(2011도6873 s13, 형사소송법 제252조 제1항).
기간은 3년이다(2007. 12. 21. 법률 제8730호 전 형사소송법 제249조 제1항. 그 전에 끝난 행위에만 둔다). 첫날을 넣어 센다(같은 법 제66조).
시효의 정지(같은 법 제253조)가 없었다는 것까지 말하지 않는다. -/
def ProsecutionBarred (w : World) : Prop :=
  w.charge = some .bannedPaper ∧ ∃ e c, w.brokerageEnded = some e ∧ w.indictedOn = some c ∧ e < 20071221 ∧ e + 30000 ≤ c

/-- 금지규정의 성질. -/
inductive NormKind
  /-- 효력규정(강행규정): 위반한 거래가 무효다. -/
  | mandatory
  /-- 단속규정: 위반해도 거래의 사법상 효력에는 영향이 없다. -/
  | regulatory
  deriving Repr, DecidableEq

/-- 금지행위 규정이 그에 위반한 거래계약의 효력에 관하여 어떤 규정인지. 판결로 확인한 것만 적는다.
[법리] 중개의뢰인과의 직접 거래를 금지한 제33조 제1항 제6호는 단속규정이다(2016다259677 s9). -/
def Charge.dealNorm : Charge → Option NormKind
  | .selfDeal => some .regulatory
  | _ => none

/-- 금지행위에 해당하지만, 그것만으로는 그 거래계약이 무효가 되지 않는다. 다른 무효·취소 사유는 말하지 않는다. -/
def DealSurvives (w : World) : Prop :=
  Violation w ∧ ∃ c, w.charge = some c ∧ c.dealNorm = some .regulatory

/-! ## 등록취소·업무정지: 제38조, 제39조(옛 제22조, 제23조) -/

/-- 이 법을 위반하여 벌금형을 받은 결격사유가 있다: 제10조 제1항 제11호(제38조 제1항 제3호).
300만원 이상의 벌금이고(하한이 없던 때의 조항이 적용되면 액수를 묻지 않는다) 선고받고 3년이 지나지 않았다.
[법리] 고용인의 위반행위로 양벌규정에 따라 받은 벌금은 들지 않는다(2007두26568). -/
def FinedUnderAct (w : World) : Prop :=
  w.finedVicariously = some false ∧ (∃ a, w.fine = some a ∧ (3000000 ≤ a ∨ w.oldFineRule)) ∧
  ∃ f s, w.finedOn = some f ∧ w.sanctionDate = some s ∧ f ≤ s ∧ ¬ Elapsed f 3 s

/-- 처분사유가 있다.
[법리] "서명 및 날인"은 둘 다 해야 하므로 어느 하나라도 빠지면 사유가 된다(2008두16698).
서명·날인할 서류는 거래당사자에게 교부하는 것이다(2022두57381). -/
def GroundMet (w : World) : Prop :=
  match w.ground with
  | some .finedUnderAct => FinedUnderAct w
  | some .lending => RegistrationLending w
  | some .workedWhileSuspended =>
      BrokerageAct w ∧ ∃ p d, w.suspendedFromTo = some p ∧ w.workDate = some d ∧ p.1 ≤ d ∧ d ≤ p.2
  | some .secondOffice => SecondOffice w
  | some .prohibitedAct =>
      Violation w ∧ (w.charge = some .overFee ∨ w.charge = some .falseWords ∨ w.charge = some .bannedPaper ∨
        w.charge = some .selfDeal ∨ w.charge = some .dualAgency ∨ w.charge = some .speculation)
  | some .noStatement => w.statementGiven = some false ∨ w.statementKept = some false
  | some .noSignature => w.signed = some false ∨ w.sealed = some false
  | some .other => w.otherGround
  | none => False

/-- 그 사유로 그 종류의 처분을 할 수 있다. 제38조 제2항의 사유는 업무정지 사유이기도 하다(제39조 제1항 제11호).
등록증 대여와 정지기간 중의 업무는 등록을 취소하여야 하는 사유이지만, 이 법과 이 법에 의한 처분을 위반한 것이기도 하므로
업무정지 사유에서 빼지 않는다(제39조 제1항 제14호).
업무정지는 6개월을 넘지 못한다(제39조 제1항). -/
def KindFits (w : World) : Prop :=
  match w.sanction, w.ground with
  | some .mustRevoke, some g => g = .finedUnderAct ∨ g = .lending ∨ g = .workedWhileSuspended ∨ g = .other
  | some .mayRevoke, some g => g = .secondOffice ∨ g = .prohibitedAct ∨ g = .other
  | some .suspend, some g =>
      (g = .lending ∨ g = .workedWhileSuspended ∨ g = .secondOffice ∨ g = .prohibitedAct ∨ g = .noStatement ∨ g = .noSignature ∨ g = .other) ∧
      ∃ m, w.suspendMonths = some m ∧ m ≤ 6
  | _, _ => False

/-- 처분의 본문 요건을 갖췄다. 재량권 일탈·남용과 제척기간은 따로 본다. -/
def SanctionBase (w : World) : Prop := GroundMet w ∧ KindFits w

/-- 업무정지를 할 수 있는 기간이 지났다: 제39조 제3항(2005. 12. 7. 법률 제7710호, 2006. 1. 30. 시행).
사유가 생긴 날부터 3년이다. 시행 전에 생긴 사유는 시행일부터 3년이다(부칙 ②·③). -/
def SuspensionBarred (w : World) : Prop :=
  w.sanction = some .suspend ∧ ∃ g s, w.groundDate = some g ∧ w.sanctionDate = some s ∧
    Elapsed (if 20060130 ≤ g then g else 20060130) 3 s

/-! ## 규칙에 관한 일반 정리 -/

theorem objectOk_of (w : World) {o : Obj} (h : w.object = some o) (hc : o.Covered) : ObjectOk w := by
  cases o <;> simp_all [ObjectOk, Obj.Covered]

theorem not_objectOk_of (w : World) {o : Obj} (h : w.object = some o) (hc : ¬ o.Covered)
    (ha : o ≠ .allotmentRight := by decide) : ¬ ObjectOk w := by
  cases o <;> simp_all [ObjectOk, Obj.Covered]

/-- 계약 체결의 알선은 중개행위다. -/
theorem brokerageAct_of_forming (w : World) (ho : ObjectOk w) (hr : w.dealRole = some .intermediary)
    (hs : w.stage = some .forming) : BrokerageAct w := ⟨ho, hr, Or.inl hs⟩

/-- 자신이 직접 당사자가 된 거래는 중개행위가 아니다. -/
theorem not_brokerageAct_of_principal (w : World) (h : w.dealRole = some .principal) : ¬ BrokerageAct w := by
  intro b; have := b.2.1; rw [h] at this; cases this

/-- 중개대상물이 아니면 중개행위가 아니다. -/
theorem not_brokerageAct_of_object (w : World) (h : ¬ ObjectOk w) : ¬ BrokerageAct w := fun b => h b.1

/-- 우연한 한 번의 중개는 업으로 한 것이 아니어서 보수 약정이 전부 무효가 되지는 않는다. -/
theorem not_agreementVoid_of_once (w : World) (h : w.pattern = some .casualOnce) : ¬ AgreementVoid w := by
  intro v; have := v.2.2.2; simp [Business, h] at this

/-- 중개대상물이 아닌 것의 거래에는 보수 한도가 적용되지 않는다. -/
theorem not_excessVoid_of_object (w : World) (h : ¬ ObjectOk w) : ¬ ExcessVoid w := fun v => h v.1

/-- 개업공인중개사가 아닌 사람은 제30조의 책임을 지지 않는다. -/
theorem not_brokerLiable_of (w : World) {d : Defendant} (h : w.defendant = some d) (hd : d ≠ .broker) :
    ¬ BrokerLiable w := by
  intro b; have := b.1; rw [h] at this; cases this; exact hd rfl

/-- 손해배상책임의 중개행위가 아니면 제30조의 책임도 공제금 지급의무도 없다. -/
theorem not_brokerLiable_of_act (w : World) (h : ¬ LiabilityAct w) : ¬ BrokerLiable w := by
  rintro ⟨_, h1 | h2⟩
  · exact h h1.2.1
  · exact h h2.2.2.1

theorem not_poolLiable_of_act (w : World) (h : ¬ LiabilityAct w) : ¬ PoolLiable w := by
  rintro ⟨_, _, h1 | h2⟩
  · exact h h1.2.1
  · exact h h2.1.2.2.1

/-- 보수를 현실로 받지 않았으면 무등록 중개업의 죄가 되지 않는다. -/
theorem not_violation_of_unpaid (w : World) (hc : w.charge = some .unregistered)
    (h : w.feeActuallyReceived = some false) : ¬ Violation w := by
  simp [Violation, hc, h]

/-- 양벌규정으로 받은 벌금은 결격사유가 아니다. -/
theorem not_fined_of_vicarious (w : World) (h : w.finedVicariously = some true) : ¬ FinedUnderAct w := by
  intro f; have := f.1; rw [h] at this; cases this

/-- 스스로 고의로 저지르지도 가담하지도 않은 중개업자·중개보조원에 대한 청구에서는 피해자의 과실을 참작한다. -/
theorem offset_of_innocent (w : World) (hv : w.victimCareless) (hc : w.defendantIsCulprit = some false)
    {d : Defendant} (hd : w.defendant = some d) (hn : d ≠ .association) : Offset w := by
  refine ⟨hv, ?_⟩
  rintro (⟨⟨h, _⟩ | ⟨_, h⟩, _⟩ | ⟨h, _, _⟩)
  · rw [hd] at h; exact hn (Option.some.inj h)
  · rw [hc] at h; cases h
  · rw [hd] at h; exact hn (Option.some.inj h)

/-- 공제에 가입한 중개업자가 고의로 저지르지도 가담하지도 않았으면, 협회에 대한 청구에서도 피해자의 과실을 참작한다. -/
theorem offset_of_innocent_member (w : World) (hv : w.victimCareless) (hd : w.defendant = some .association)
    (hc : w.memberIsCulprit = some false) : Offset w := by
  refine ⟨hv, ?_⟩
  rintro (⟨⟨_, h⟩ | ⟨h, _⟩, _⟩ | ⟨_, h, _⟩)
  · rw [hc] at h; cases h
  · exact h hd
  · rw [hc] at h; cases h

/-- 공제에 가입한 중개업자가 피해자의 부주의를 이용해 고의로 저질렀으면 협회도 과실상계를 주장하지 못한다. -/
theorem not_offset_of_member (w : World) (hd : w.defendant = some .association) (hc : w.memberIsCulprit = some true)
    (he : w.exploitedCarelessness) : ¬ Offset w := fun o => o.2 (Or.inl ⟨Or.inl ⟨hd, hc⟩, he⟩)

/-- 공제에 가입한 중개업자가 청구인을 속이거나 그 돈을 횡령했으면 협회는 과실상계를 주장하지 못한다. -/
theorem not_offset_of_fraud (w : World) (hd : w.defendant = some .association) (hc : w.memberIsCulprit = some true)
    (hf : w.memberDefrauded = some true) : ¬ Offset w := fun o => o.2 (Or.inr ⟨hd, hc, hf⟩)

/-- 보수를 지급했는지는 확인·설명의무에 영향이 없다. -/
theorem dutyBreach_feePaid (w : World) (b : Option Bool) :
    DutyBreach { w with feePaid := b } ↔ DutyBreach w := Iff.rfl

/-- 서로 어긋나지 않는 빈 세계. 판례 파일의 모델은 여기서 필드를 바꿔 만든다. -/
def World.base : World where
  object := none
  auctionAid := none
  dealRole := none
  stage := none
  requested := none
  requestedByAgent := none
  pattern := none
  actDate := none
  registered := none
  licensed := none
  isBrokerEtc := none
  feeAgreed := none
  feeReceived := none
  feeActuallyReceived := none
  capStated := none
  nonHousing := none
  salePrice := none
  deposit := none
  monthlyRent := none
  item := none
  multiHousehold := none
  multiplex := none
  jointMortgage := none
  clientSide := none
  explained := none
  investigated := none
  toldOnlyRefusal := none
  privateRental := none
  requestDate := none
  housingLease := none
  wrongInfo := none
  verified := none
  reliedOn := none
  paperedWithoutDeal := none
  feePaid := none
  defendant := none
  actor := none
  victim := none
  misappropriated := none
  placeProvided := none
  poolCovered := none
  accidentSettled := none
  poolRescinded := none
  partyKnewFraud := none
  accidentDate := none
  knowableFrom := none
  suedOn := none
  defendantIsCulprit := none
  memberIsCulprit := none
  charge := none
  falseStatement := none
  tradesPaper := none
  dualAgent := none
  outsiderWorked := none
  certHandedOver := none
  licenseHandedOver := none
  knewOutsider := none
  signShown := none
  enclosed := none
  furnished := none
  officeDespite := False
  sanction := none
  ground := none
  groundDate := none
  sanctionDate := none
  suspendMonths := none
  fine := none
  finedVicariously := none
  finedOn := none
  suspendedFromTo := none
  workDate := none
  signed := none
  sealed := none
  statementGiven := none
  statementKept := none
  evasionResale := none
  resaleRestricted := none
  askedAsClient := none
  usesHeadTitle := none
  largerDebt := none
  smallerDebt := none
  paidByLarger := none
  poolCoversIntent := none
  claimantColluded := none
  memberDefrauded := none
  brokerSharePct := none
  employeeSharePct := none
  paperToOutsider := none
  brokerageEnded := none
  indictedOn := none
  objectCovered := False
  sociallyBrokerage := False
  followThroughPlanned := False
  asBusiness := False
  voidThoughLicensed := False
  unfairFee := False
  dutyItem := False
  otherBreach := False
  negligent := False
  onDuty := False
  damage := False
  causation := False
  placePooled := False
  victimCareless := False
  exploitedCarelessness := False
  importantMatter := False
  misled := False
  paperBanned := False
  oldFineRule := False
  otherGround := False
  abuse := False
  jointControl := False
  titleMisleads := False
  intentClauseValid := False

end VJK.Civil.Brokerage

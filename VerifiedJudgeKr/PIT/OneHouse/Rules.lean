import VerifiedJudgeKr.Basic

/-!
# 1세대1주택 양도소득세 비과세 (명제 규칙)

소득세법 제89조 제1항 제3호·제2항(2005년까지 제89조 제3호, 1995년까지 구 법 제5조 제6호 (자)목),
시행령 제154조·제155조·제156조(1995년까지 구 시행령 제15조, 구 시행규칙 제6조).

조문 원문은 싣지 않는다. 참조(경로·조문·sha256)는 `docs/pit_onehouse/rules.json`과
`data/statutes/소득세법/`의 `index.tsv`에, 개정 연혁과 부칙 인용은 `docs/pit_onehouse/versions.md`에 있다.
각 정의 옆에 조문 위치와 개정 공포번호·적용 기준일을 적는다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 날짜, 기간, 면적, 금액, 누가 무엇을 언제 취득·처분했는지.
2. **평가적 원시 술어**(`World`의 `Prop` 필드, `rules.json`의 `evaluative`): 원자 사실로 풀지 못한 판단.
   판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓸 수 있다.
3. **법령 규칙**(이 파일의 `def`): 조문을 옮긴 명제. 판례 법리에서 온 요건은 `[법리]`와 출처 사건번호를 적는다.

결론 술어는 `OneHouse w`(본문 요건: 양도 자산 ∧ 양도일 현재 1주택 ∧ 보유·거주기간)이다.
기간 제한의 단서(`Excused`), 제외 사유(고급주택 `Luxury`, 겸용주택의 주택 외 부분 `MixedExcluded`),
고가주택 초과분 과세(`HighPrice`)는 본문 요건과 따로 둔다. 단서·제외 사유가 없다는 것은 판결문에 문장이 없는 한
전제할 수 없기 때문이다.

`Holding` 값을 통째로 적은 인정사실(`o ∈ w.others`)은 그 자산에 관해 판결문이 인정한 사실을 모두 적었다는 뜻이다
(`none`·`false`·`.unstated`는 "판결문에 그런 인정이 없다"). 판결문이 정하지 않은 필드가 결론을 좌우하면
`∃`로 적어 열어 둔다. 사람 검토 전이다.
-/

namespace VJK.PIT.OneHouse

/-- 날짜에 연 단위를 더한다(`YYYYMMDD`). -/
def plusYears (d : Date) (y : Nat) : Date := d + 10000 * y

/-- 날짜에 월 단위를 더한다(`YYYYMMDD`, 일은 그대로 둔다). -/
def plusMonths (d : Date) (m : Nat) : Date :=
  (d / 10000 + (d / 100 % 100 - 1 + m) / 12) * 10000 + ((d / 100 % 100 - 1 + m) % 12 + 1) * 100 + d % 100

/-! ## 원자 사실의 어휘 -/

/-- 양도 자산(쟁점 부분)의 종류(사실). -/
inductive Subject
  /-- 주택(과 함께 양도한 부수토지). -/
  | house
  /-- 재개발·재건축 조합원이 조합을 통해 취득한 입주자로 선정된 지위(조합원입주권, 판결문의 '분양권'). -/
  | memberRight
  /-- 그 밖의 부동산을 취득할 수 있는 권리(이주자택지 분양권 등). -/
  | right
  /-- 양도 당시 주택이 없는 토지, 또는 주택과 따로 다투어진 토지. -/
  | land
  deriving Repr, DecidableEq

/-- 세대가 가진 다른 자산의 종류(사실). -/
inductive Kind
  /-- 판결문이 주택이라고 적었고 주택인지가 다투어지지 않았다. -/
  | house
  /-- 주택인지가 다투어진 건물(놀이방으로 쓴 아파트, 종업원 숙소, 오피스텔, 퇴거·단전된 재건축아파트 등).
  주택인지는 `World.dwelling`(평가)이 정한다. -/
  | building
  /-- 조합원입주권. -/
  | memberRight
  /-- 분양권(주택 공급계약으로 취득한 권리). -/
  | presale
  deriving Repr, DecidableEq

/-- 다른 자산의 소유자. -/
inductive Owner
  /-- 양도자 본인. -/
  | self
  /-- 양도일 현재 법률상 배우자. -/
  | spouse
  /-- 그 밖의 가족(직계존비속·형제자매 등). 같은 세대인지는 `World.coLiving`(평가)이 정한다. -/
  | family
  /-- 법률상 배우자도 가족(직계존비속·형제자매)도 아닌 사람(이혼한 전 배우자, 사실혼 배우자 등). -/
  | outsider
  deriving Repr, DecidableEq

/-- 다른 자산을 갖게 된 경위(사실). -/
inductive How
  /-- 판결문이 경위를 적지 않았다("취득"이라고만 적은 경우 포함). -/
  | unstated
  /-- 매매·분양·경락. -/
  | bought
  /-- 신축. -/
  | built
  /-- 세대가 이미 가진 주택·대지를 재건축·재개발조합에 제공하고 그 사업으로 받은 신축 주택(2007두8973),
  또는 세대가 이미 가진 주택을 헐고 그 자리에 새로 지은 주택(98두13508). -/
  | rebuiltOwn
  /-- 상속. -/
  | inherited
  /-- 증여. -/
  | gift
  /-- 혼인으로 한 세대가 된 배우자가 혼인 전부터 가진 주택. -/
  | atMarriage
  /-- 세대를 합친 직계존속(또는 합친 상대방)이 합치기 전부터 가진 주택. -/
  | atMerge
  /-- 농어촌주택·귀농주택으로 취득. -/
  | rural
  deriving Repr, DecidableEq

/-- 상속에서 피상속인이 상속인에게 누구였는지(사실). -/
inductive Decedent
  /-- 상속인의 법률상 배우자. -/
  | spouse
  /-- 상속인(또는 그 배우자)의 직계존속. -/
  | ascendant
  /-- 그 밖의 사람. -/
  | other
  deriving Repr, DecidableEq

/-- 여러 상속인이 1주택을 공동으로 상속한 경우의 상속인 한 사람(사실). -/
structure CoHeir where
  /-- 상속지분(모든 상속인의 분모를 같게 했을 때의 분자). -/
  share : Nat
  /-- 이 사람이 양도자 본인이다. -/
  self : Bool
  /-- 그 공동상속주택에 거주한다. -/
  resident : Bool
  /-- 호주승계인이다. -/
  headHeir : Bool
  /-- 지분이 가장 큰 상속인 가운데 최연장자다. -/
  eldest : Bool
  deriving Repr, DecidableEq

/-- 양도 주택을 취득한 상속(사실). -/
structure Estate where
  /-- 피상속인. -/
  decedent : Decedent
  /-- 상속개시 당시 상속인 자신이 가지고 있던 주택의 수. -/
  heirHouses : Nat
  /-- 상속개시 당시 피상속인이 가지고 있던 주택의 수. -/
  decedentHouses : Nat
  deriving Repr, DecidableEq

/-- 매매의 대금 청산과 등기(사실). 날짜가 `none`이면 판결문이 말하지 않은 것이다. -/
structure Deal where
  /-- 대금을 청산한 날. -/
  paid : Option Date := none
  /-- 대금을 청산한 날이 분명하지 않다고 법원이 인정했다. -/
  unclear : Bool := false
  /-- 매매계약서에 적힌 잔금지급약정일. -/
  due : Option Date := none
  /-- 약정일부터 등기접수일까지 1월을 넘었다고 판결문이 적었다(약정일의 날짜를 적지 않은 경우에 쓴다). -/
  overMonth : Bool := false
  /-- 소유권이전등기 접수일. -/
  reg : Option Date := none
  deriving Repr, DecidableEq

/-- 한 건물을 이루는 부분의 쓰임(사실). -/
inductive UnitUse
  /-- 주택 부분. 남에게 임대한 주거 부분이라고 판결문이 인정한 것은 `letHome`이다. -/
  | home
  /-- 양도자 세대가 쓰지 않고 남에게 임대한 주거 부분. -/
  | letHome
  /-- 점포·사무실·다방·병원 등 주거가 아닌 쓰임. -/
  | business
  /-- 주택과 주택 외 부분이 함께 쓰는 부분(어느 한쪽만을 위해 쓰였다는 자료가 없는 부분 포함, 93누20764). -/
  | common
  deriving Repr, DecidableEq

/-- 한 건물을 이루는 부분 하나(면적 단위: 0.01㎡). -/
structure BuildingUnit where
  area : Nat
  use : UnitUse
  deriving Repr, DecidableEq

/-- 양도자 세대(또는 세대인지가 다투어진 사람)가 가진 다른 자산 하나. -/
structure Holding where
  kind : Kind := .house
  owner : Owner := .self
  how : How := .unstated
  /-- 취득일. 판결문에 없으면 `none`. -/
  acquired : Option Date := none
  /-- 처분일(양도·증여·멸실). 판결문에 처분 사실이 없으면 `none`. -/
  disposed : Option Date := none
  /-- 헐고 다시 지은(재건축조합에 제공하고 받은) 주택(`.rebuiltOwn`)이면, 헐린 종전 주택의 취득일. -/
  priorAcquired : Option Date := none
  /-- 조합원입주권이면 관리처분계획 인가일(구 주택건설촉진법의 재건축이면 사업계획 승인일).
  재건축조합에 제공된 재건축 대상 건물(`.building`)이면 그 인가일·승인일. -/
  approval : Option Date := none
  /-- 매매계약을 맺고 계약금을 낸 날. -/
  contract : Option Date := none
  /-- 세대가 이 주택으로 주거를 옮긴(전입한) 날. 옮긴 사실이 없으면 `none`. -/
  movedIn : Option Date := none
  /-- 취득 당시 이 주택에 살던 기존 임차인의 임대차기간이 끝나는 날(전 소유자와 임차인이 맺은 임대차계약의 종료일). -/
  tenantUntil : Option Date := none
  /-- 취득한 뒤 그 임차인과 맺은 약정으로 늘어난 종료일. 전입·양도 기한에는 쓰지 않는다(`TempWindow`). -/
  tenantExtended : Option Date := none
  /-- 이 주택의 취득일 현재 종전 주택과 이 주택이 모두 조정대상지역에 있다.
  제155조 제1항 제1호 괄호(조정대상지역 공고일 이전에 취득했거나 계약하고 계약금을 낸 경우 제외)는 옮기지 않았다.
  판결문이 그 괄호에 해당한다고 인정한 경우에는 이 값으로 2년 기간의 불충족을 증명하지 않는다. -/
  bothAdjusted : Bool := false
  /-- 상속받은 주택이면, 상속개시 당시 상속인과 피상속인이 1세대였다. -/
  decedentSameHousehold : Bool := false
  /-- 상속받은 주택이면, 피상속인이 누구였는지. 판결문에 없으면 `none`. -/
  decedent : Option Decedent := none
  /-- 수도권 밖의 읍·면 등에 있는 농어촌주택이라고 판결문이 인정했다(제155조 제7항이 문제될 수 있는 주택). -/
  ruralHouse : Bool := false
  /-- 제155조 제8항: 부득이한 사유로 취득한 수도권 밖 주택. -/
  unavoidableHouse : Bool := false
  /-- 제155조 제6항 제1호의 지정문화재(국가지정유산 등) 주택. 등록문화재는 `registeredHeritage`다. -/
  heritage : Bool := false
  /-- 제155조 제6항 제1호의 등록문화재 주택. -/
  registeredHeritage : Bool := false
  /-- 제155조 장기임대주택(거주주택 특례의 다른 주택)이라고 판결문이 인정했다. -/
  longRental : Bool := false
  /-- 주택인지가 다투어진 건물이면, 공부(건축물대장 등)상 용도가 주택인지. 판결문에 없으면 `none`. -/
  registeredHouse : Option Bool := none
  /-- 조합원입주권이면, 그 신축주택의 분양대금을 다 낸(거의 전부 이행한) 날. -/
  paidUp : Option Date := none
  /-- 조합원입주권이면, 그 신축주택의 소유권 등기를 한 날. -/
  newTitle : Option Date := none
  /-- 상속받은 주택이면, 그 주택을 상속한 사람이 상속개시 당시 양도자와 다른 세대였다. -/
  heirApart : Bool := false
  /-- 주택의 일부 지분만 가졌다. [법리 share_counts] 그래도 1주택으로 센다(92누886). 그래서 `IsHouse`는 이 값을 보지 않는다. -/
  partShare : Bool := false
  /-- 이 자산을 산 매매의 대금 청산과 등기. 적혀 있으면 취득일은 `Holding.dated`가 정한다. -/
  deal : Option Deal := none
  /-- 이 자산을 남에게 증여하기로 했다. 적혀 있으면 처분일은 `Holding.dated`가 정한다. -/
  givenAway : Bool := false
  /-- 그 증여에 따른 소유권이전등기일. `givenAway`가 참인데 `none`이면 등기를 하지 않았다는 사실이다. -/
  giftReg : Option Date := none
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다. -/
structure World where
  -- 조문 버전을 정하는 사실
  /-- 판결문이 "구 소득세법(… 법률 제n호로 개정되기 전의 것)"이라고 적은 n. 표기가 없으면 `none`. -/
  lawBefore : Option Nat
  /-- 판결문이 "구 소득세법 시행령(… 대통령령 제n호로 개정되기 전의 것)"이라고 적은 n. -/
  decreeBefore : Option Nat
  /-- 양도일(양도시기). 판결문에 없으면 `none`.
  취득시기·양도시기 자체가 다투어져 법원이 법령(구 시행령 제53조, 시행령 제162조)을 적용해 정한 날이면 여기에 바로 적지 않고,
  대금 청산일·등기일 사실(`saleDeal`, `settledOut` 등)에서 `World.soldDated`·`World.timedOut`으로 정한다.
  그 사실이 판결문에 없으면 날짜 명제를 판단(`Assessments`)에 적는다. -/
  transfer : Option Date
  -- 양도 자산
  subject : Subject
  /-- 양도 주택이 아파트다. -/
  apartment : Bool
  /-- 양도 주택이 단독주택이다. -/
  detached : Bool
  /-- 양도 주택(조합원입주권이면 기존주택)의 취득일(취득시기). 다투어져 법원이 정한 날이면 `transfer`와 같이 판단에 적는다. -/
  acquired : Option Date
  /-- 양도 주택의 매매계약을 맺고 계약금을 낸 날. -/
  contract : Option Date
  /-- 그 계약금 지급일 현재 세대가 주택을 보유하지 않았다. -/
  houselessAtContract : Bool
  /-- 양도 주택이 양도자가 신축한 주택이다. -/
  selfBuilt : Bool
  /-- 양도 주택이 세대가 살던 종전 주택을 소실·도괴·노후 등으로 헐고 그 자리에 다시 지은(또는 재개발·재건축으로 받은) 주택이다.
  헌 까닭이 낡아서인지 등은 판결문에서 확인해 적는다(92누8781: 헐고 지은 경위를 심리하라고 했다). -/
  rebuilt : Bool
  /-- 헐린 종전 주택의 취득일. -/
  priorAcquired : Option Date
  /-- 조합원입주권 양도에서 관리처분계획 인가일·사업계획 승인일(그 전에 철거되면 철거일).
  [법리 first_approval] 승인 뒤에 세부 계획의 변경승인이 있었어도 최초의 승인일이다(2004구단5945 s57). -/
  approval : Option Date
  /-- 쟁점 토지 위의 주택이 수용·협의매수된 날(잔존 부수토지 양도). -/
  takenOn : Option Date
  -- 거주
  /-- 양도자 세대가 양도 주택을 소유한 동안(취득일 이후) 그 주택에 거주한 기간(개월).
  취득일 전의 거주, 세대를 달리하는 가족의 거주는 넣지 않는다. -/
  resMonths : Option Nat
  /-- 헐린 종전 주택을 소유한 동안 세대가 그 주택에 거주한 기간(개월). -/
  priorResMonths : Option Nat
  /-- 서울특별시·과천시·분당·일산·평촌·산본·중동 신도시에 있는 주택이다(2002~2011 거주요건 지역). -/
  inResArea : Bool
  /-- 취득 당시 조정대상지역에 있는 주택이다(2017~ 거주요건). -/
  adjustedAtAcq : Bool
  -- 기간 제한의 예외가 되는 사실
  /-- 공익사업용으로 협의매수·수용되어 양도했다. -/
  expropriated : Bool
  /-- 양도 주택을 그 공익사업의 사업인정 고시일 전에 취득했다. -/
  beforeNotice : Bool
  /-- 해외이주로 세대 전원이 출국한 날. -/
  emigrated : Option Date
  -- 세대의 다른 자산
  /-- 판결문이 인정한, 양도자 세대(양도자·배우자·가족)나 세대인지가 다투어진 사람이 가진 다른 주택·입주권·분양권.
  양도일 현재 보유했는지는 각 자산의 취득일·처분일로 정한다. -/
  others : List Holding
  /-- 혼인한 날. -/
  marriage : Option Date
  /-- 직계존속과 세대를 합친 날. -/
  merge : Option Date
  -- 겸용주택(면적 단위: 0.01㎡)
  /-- 주택 부분의 면적. -/
  dwellingArea : Option Nat
  /-- 주택 외 부분의 면적. -/
  otherArea : Option Nat
  -- 고급주택·고가주택
  /-- 양도가액(실지거래가액), 원. -/
  price : Option Won
  /-- 단독주택이면 연면적, 공동주택이면 전용면적(0.01㎡). -/
  floorArea : Option Nat
  /-- 대지면적(0.01㎡). -/
  siteArea : Option Nat
  /-- 과세시가표준액(2001년부터 주택 기준시가), 원. -/
  stdValue : Option Won
  -- 평가적 원시 술어
  /-- [평가] 취학·질병 요양·근무·사업상 형편 등 시행규칙이 정한 부득이한 사유로 세대가 다른 시·군으로 퇴거했다
  (구 시행령 제15조 제1항 제3호·구 시행규칙 제6조 제4항, 시행령 제154조 제1항 제3호). -/
  unavoidable : Prop
  /-- [평가] 시행령 제154조 제1항 제2호 (다)목이 위임한 부령 사유(재개발·재건축 이사, 1년 이상 국외 거주 등)에 해당한다. -/
  ministryCase : Prop
  /-- [평가] 개정령 부칙의 경과조치(종전 규정 적용)가 이 양도에 적용된다. -/
  transitional : Prop
  /-- [평가] 제154조 제5항 단서(2021. 1. 1.~2022. 5. 9. 양도분, 최종 1주택이 된 날부터 기산)를 적용해도
  보유기간 요건을 갖추었다(단서가 적용되지 않는 경우 포함). -/
  recountMet : Prop
  /-- [평가][법리] 주택인지가 다투어진 건물이 주택이다(주거용으로서의 구조·기능, 2004두14960·2005두4304·2008두11310). -/
  dwelling : Holding → Prop
  /-- [평가] 그 자산의 소유자가 양도자와 동일한 주소·거소에서 생계를 같이하는 가족이다(같은 세대). -/
  coLiving : Holding → Prop
  /-- [평가] 그 자산에 이 파일이 요건을 옮기지 않은 특례(제155조 제2항·제3항 상속·공동상속주택, 제7항 농어촌·귀농주택,
  제156조의2·제156조의3 입주권·분양권 특례)가 적용된다. -/
  specialApplies : Holding → Prop
  /-- [평가] 직계존속을 동거봉양하기 위하여 세대를 합친 경우로서 제155조 제4항의 나이 요건 등을 갖추었다. -/
  supportMerge : Prop
  /-- [평가][법리] 쟁점 부분이 주택 외의 '다른 목적의 건물'(과 그 부수토지)이다(구 시행령 제15조 제3항, 제154조 제3항;
  타인에게 임대하는 독립 부분에 관하여 97누3712). -/
  otherPurpose : Prop
  /-- [평가] 쟁점 토지가 그 주택에 부수되는 토지다(배율 한도 안, 주택과 한 울타리). -/
  appurtenant : Prop
  /-- [평가] 양도 주택이 제155조의3 상생임대주택의 해당 시점 요건(임대계약·임대기간, 뒤의 판은 양도기한 포함)을 모두 갖췄다. -/
  coexistLease : Prop
  /-- 양도 주택의 매매계약·계약금 지급(증빙 확인)이 그 지역의 조정대상지역 공고일 이전이다. -/
  contractBeforeDesignation : Bool
  -- 2027-01 규칙 추가(사실 필드)
  /-- 같은 1세대의 세대원이 양도 주택을 먼저 취득해 가지고 있다가 양도자에게 증여 등으로 넘겼고, 그 세대원의 취득일부터
  양도일까지 양도자와 그 세대원이 1세대를 이루어 온 경우, 그 세대원의 취득일. 그런 인정이 없으면 `none`. -/
  memberAcquired : Option Date
  /-- 1주택의 위치를 특정해 둘 이상으로 나누어 양도하면서 먼저 양도한 부분이다(지분만 양도한 것은 아니다). -/
  splitSale : Bool
  /-- 나누어 양도하고 남은 부분에 주택 부분이 있다. -/
  dwellingRemains : Bool
  /-- 양도 주택이 여러 사람이 공동으로 상속한 1주택이면 그 상속인들. 아니거나 판결문에 없으면 `[]`. -/
  coHeirs : List CoHeir
  /-- 양도 주택을 상속으로 취득했으면 그 상속. -/
  estate : Option Estate
  /-- 쟁점 토지(주택의 부수토지)의 취득일. `acquired`는 주택의 취득일이다. -/
  landAcquired : Option Date
  -- 2027-01 강도 점검에서 더한 필드
  /-- 양도 자산의 양도대금을 청산받은 날. -/
  settledOut : Option Date
  /-- 양도 자산의 소유권이전등기(양수인 앞) 접수일. -/
  regOut : Option Date
  /-- 양도 주택(조합원입주권이면 기존주택)의 취득대금을 청산한 날. -/
  settledIn : Option Date
  /-- 양도 주택의 소유권이전등기(양도자 앞) 접수일. -/
  regIn : Option Date
  /-- 양도자 본인이 양도 주택을 소유한 동안 그 주택에 거주한 기간(개월). -/
  ownRes : Option Nat
  /-- 양도자 아닌 가족만 양도 주택에 거주한 기간(개월). -/
  kinRes : Option Nat
  /-- 그 가족은 양도 주택에 거주하는 동안 양도자와 다른 주소에서 따로 살았다. -/
  kinApart : Bool
  /-- 귀농 뒤 이 양도보다 먼저 양도한 일반주택마다, 그 양도 당시 세대가 가진 주택의 수(양도한 주택 포함).
  판결문이 앞선 양도를 모두 적지 않았으면 `none`. -/
  priorSales : Option (List Nat)
  /-- 양도 자산을 판 매매의 대금 청산과 등기. 적혀 있으면 양도일은 `World.soldDated`가 정한다. -/
  saleDeal : Option Deal
  /-- 이혼한 배우자가 위자료를 지급하기 위한 방법으로 양도 주택의 소유권을 양도자에게 이전해 준 날(등기한 날).
  적혀 있으면 취득일은 `World.received`가 정한다. -/
  inLieu : Option Date
  /-- 양도한 건물을 이루는 부분들. 판결문이 나누어 적지 않았으면 `[]`. -/
  units : List BuildingUnit
  /-- 쟁점 부분(과 그에 상응하는 부수토지)의 쓰임. 쟁점이 건물 전체이거나 판결문에 없으면 `none`. -/
  partUse : Option UnitUse
  /-- 양도한 건물이 다가구주택이다. -/
  multiHousehold : Bool
  /-- 과세관청이 이 양도의 양도소득금액을 처음 결정(부과처분)한 날.
  [법리 reduction_not_new] 뒤의 감액경정은 새로 결정한 것이 아니다(97누11171 s16, 94누5052). -/
  taxDecided : Option Date
  /-- [평가] 주택인지가 다투어진 건물이 본래 주거용으로서 주거용에 적합한 구조·기능·시설을 갖추고 유지되어 언제든지 주택으로
  쓸 수 있는 상태에 있다. -/
  livable : Holding → Prop
  /-- [평가] 재건축으로 철거를 앞두고 비운 아파트가 주거용으로서의 잠재적 기능을 여전히 보유한다. -/
  latent : Holding → Prop
  /-- [평가] 그 건물을 사실상 주거용으로 쓰는지 분명하지 않다(법 제88조 제7호 후문, 법률 제14389호). -/
  useUnclear : Holding → Prop
  /-- [평가] 제155조 제7항 제3호·제10항의 귀농주택 요건을 갖춘 농어촌주택이다. -/
  returnFarm : Holding → Prop

/-! ## 조문 버전

결정(docs/handoff.md, 2026-12-18): 판결문에 "제n호로 개정되기 전의 것" 표기가 있으면 그 공포번호로,
없으면 납세의무 성립 시점과 부칙 적용례로 버전을 고른다. 선고일은 쓰지 않는다.
이 조문들의 부칙 적용례는 거의 모두 "시행 후 (최초로) 양도하는 분부터"이므로 양도일과 부칙의 기준일을 비교한다
(연혁과 부칙 인용: `docs/pit_onehouse/versions.md`). -/

/-- 대통령령 제`no`호(양도일 `eff` 이후 적용)가 이 양도에 적용된다.
표기와 양도일이 모두 있으면 둘 다 맞아야 하고, 하나만 있으면 그것으로 정한다. 둘 다 없으면 정할 수 없다. -/
def On (w : World) (no : Nat) (eff : Date) : Prop :=
  match w.decreeBefore, w.transfer with
  | some n, some t => no < n ∧ eff ≤ t
  | some n, none => no < n
  | none, some t => eff ≤ t
  | none, none => False

/-- 대통령령 제`no`호가 이 양도에 적용되지 않는다. -/
def Off (w : World) (no : Nat) (eff : Date) : Prop :=
  match w.decreeBefore, w.transfer with
  | some n, some t => n ≤ no ∨ t < eff
  | some n, none => n ≤ no
  | none, some t => t < eff
  | none, none => False

/-- 법률 제`no`호(양도일 `eff` 이후 적용)가 이 양도에 적용된다. -/
def LawOn (w : World) (no : Nat) (eff : Date) : Prop :=
  match w.lawBefore, w.transfer with
  | some n, some t => no < n ∧ eff ≤ t
  | some n, none => no < n
  | none, some t => eff ≤ t
  | none, none => False

/-- 법률 제`no`호가 이 양도에 적용되지 않는다. -/
def LawOff (w : World) (no : Nat) (eff : Date) : Prop :=
  match w.lawBefore, w.transfer with
  | some n, some t => n ≤ no ∨ t < eff
  | some n, none => n ≤ no
  | none, some t => t < eff
  | none, none => False

/-! ## 양도일 현재 1주택: 구 시행령 제15조 제1항, 시행령 제154조 제1항 본문, 법 제89조 제2항 -/

/-- 그 자산을 날짜 `d` 현재 보유한다. 취득일이 판결문에 없으면 그 전부터 가진 것으로, 처분일이 없으면 계속 가진 것으로 본다. -/
def Holding.heldAt (o : Holding) (d : Date) : Prop :=
  (match o.acquired with
   | some a => a ≤ d
   | none => True) ∧
  (match o.disposed with
   | some x => d < x
   | none => True)

/-- 소유자가 양도자의 1세대에 속한다(구 시행령 제15조 제1항, 시행령 제154조 제1항·제6항, 2017년부터 법 제88조 제6호:
거주자 및 그 배우자가 동일한 주소·거소에서 생계를 같이하는 가족과 함께 구성하는 1세대).
[법리 legal_spouse] 배우자는 법률상 배우자만을 말한다(2016두35083).
[법리 spouse_same_household] 배우자는 그 사실만으로 1세대를 구성한다(97누19465). -/
def InHousehold (w : World) (o : Holding) : Prop :=
  o.owner = .self ∨ o.owner = .spouse ∨ (o.owner = .family ∧ w.coLiving o)

/-- 재건축조합에 제공된 건물이 구 주택건설촉진법의 사업계획승인으로 이미 부동산을 취득할 수 있는 권리로 바뀌었다.
[법리 rebuild_right] 사업계획승인이 있으면 종전 주택에 대한 권리는 신축주택을 분양받을 권리로 변환되고, 기존주택이 철거되기 전이어도 같다
(2005두5369). 구 주택건설촉진법의 재건축(도시 및 주거환경정비법 시행일 2003. 7. 1. 전의 승인)에만 둔다. -/
def TurnedRight (w : World) (o : Holding) : Prop :=
  ∃ ap t, o.approval = some ap ∧ w.transfer = some t ∧ ap ≤ t ∧ ap < 20030701

/-- 주택인지가 다투어진 건물이 주택이다.
* 법률 제14389호(2017. 1. 1.) 제88조 제7호: 허가 여부나 공부상의 용도구분에 관계없이 사실상 주거용으로 사용하는 건물.
  그 용도가 분명하지 않으면 공부상의 용도에 따른다.
* 그 전: 사실상 주거에 쓰는 건물(`dwelling`)이거나, [법리 dwelling_structure] 일시적으로 다른 용도로 쓰여도 언제든지 주택으로
  쓸 수 있는 상태의 건물(`livable`, 2004두14960·2005두4304)이다.
  [법리 rebuild_pending] 재건축으로 철거를 앞두고 비운 아파트도 관리처분계획 인가 전에 주거용으로서의 잠재적 기능을 보유하면
  주택이다(2008두11310).
* 사업계획승인으로 권리가 된 건물(`TurnedRight`)은 주택으로 세지 않는다. [법리 standing_rebuild_not_counted] 아직 철거되지 않고 주거에
  쓰이는 건물을 가진 채 다른 주택을 양도할 때도 같다(2004구단5150뿐이다). -/
def BuildingHouse (w : World) (o : Holding) : Prop :=
  ¬ TurnedRight w o ∧
  ((LawOn w 14389 20170101 ∧
      ((w.useUnclear o ∧ o.registeredHouse = some true) ∨ (¬ w.useUnclear o ∧ w.dwelling o))) ∨
   (¬ LawOn w 14389 20170101 ∧
      (w.dwelling o ∨ w.livable o ∨
        (w.latent o ∧ ∀ ap t, o.approval = some ap → w.transfer = some t → t < ap))))

/-- 조합원입주권이 양도일까지 신축주택이 되었다. [법리 right_until_owned] 조합원이 신축주택을 분양받을 권리는 그 주택의 소유권을
취득할 때까지 부동산을 취득할 수 있는 권리이고, 소유권의 취득은 등기를 하거나 분양대금을 거의 전부 낸 때다. 사용검사필증 교부일
(시행령 제162조 제1항 제4호)로 보지 않는다(2009두6537 s8·s16·s17). -/
def TurnedHouse (w : World) (o : Holding) : Prop :=
  ∃ t, w.transfer = some t ∧
    ((∃ p, o.paidUp = some p ∧ p ≤ t) ∨ (∃ r, o.newTitle = some r ∧ r ≤ t))

/-- 그 자산이 주택 수에 들어가는 종류다.
* 조합원입주권: 법 제89조 제2항(법률 제7837호, 2006. 1. 1. 이후 양도분), 부칙 제12조 제1항(2006. 1. 1. 이후 관리처분계획
  인가분)·제2항(그 전 인가분·구 주택건설촉진법의 사업계획승인분을 2006. 1. 1. 이후 매매·상속 등으로 승계취득한 것). 2009두13702.
  [법리 right_not_counted] 여기에 들지 않는 입주권은 부동산을 취득할 수 있는 권리일 뿐 주택이 아니어서 세지 않는다(2004두9456, 2009두6537).
  신축주택을 취득했으면(`TurnedHouse`) 주택이다.
* 분양권: 법 제89조 제2항(법률 제17477호, 2021. 1. 1. 이후 양도분), 부칙 제4조(2021. 1. 1. 이후 취득한 분양권). -/
def IsHouse (w : World) (o : Holding) : Prop :=
  match o.kind with
  | .house => True
  | .building => BuildingHouse w o
  | .memberRight =>
    (LawOn w 7837 20060101 ∧
      ((∃ ap, o.approval = some ap ∧ 20060101 ≤ ap) ∨
       ((o.how = .bought ∨ o.how = .inherited ∨ o.how = .gift) ∧ ∃ a, o.acquired = some a ∧ 20060101 ≤ a))) ∨
    TurnedHouse w o
  | .presale => LawOn w 17477 20210101 ∧ ∃ a, o.acquired = some a ∧ 20210101 ≤ a

/-- 양도일 현재 세대의 주택 수에 들어간다. 양도일이 판결문에 없으면 취득일·처분일 없이 적힌 자산만 센다. -/
def Counts (w : World) (o : Holding) : Prop :=
  InHousehold w o ∧ IsHouse w o ∧ ∀ t, w.transfer = some t → o.heldAt t

/-- 양도일 현재 양도 자산 말고는 세대에 주택이 없다. -/
def Alone (w : World) : Prop := ∀ o, o ∈ w.others → ¬ Counts w o

/-- 양도일 현재 세대의 다른 주택은 `o` 하나뿐이다. -/
def OnlyOther (w : World) (o : Holding) : Prop :=
  o ∈ w.others ∧ Counts w o ∧ ∀ o', o' ∈ w.others → Counts w o' → o' = o

/-- 날짜 `d` 현재 세대에 `o` 말고 다른 주택(양도 자산 제외)이 없다. -/
def SoleAt (w : World) (o : Holding) (d : Date) : Prop :=
  ∀ o', o' ∈ w.others → o' = o ∨ ¬ (InHousehold w o' ∧ IsHouse w o' ∧ o'.heldAt d)

/-! ## 보유·거주기간의 계산: 법 제95조 제4항, 구 시행령 제15조 제11항, 시행령 제154조 제5항·제8항 -/

/-- 기준일 `e`까지 보유기간이 `n`년 이상이다(법 제95조 제4항: 취득일부터).
재건축한 주택은 헐린 종전 주택의 보유기간을 통산한다(구 시행령 제15조 제11항, 시행령 제154조 제8항 제1호).
[법리] 영 제13194호 전 양도분에도 신·구주택의 거주기간을 통산한다(92누5713·92누8781). 두 판결이 말한 것은 거주기간이고,
그 거주가 헐린 주택을 소유한 동안의 거주이므로 보유기간도 같이 통산한다. 제11항도 "거주기간 또는 보유기간"을 통산한다고 적고,
그 항은 주의적 규정이다(93누10163).
[법리 rebuild_aggregate] 통산의 대상은 낡아서 헐고 다시 지은 주택이다.
[법리 allotted_no_aggregate] 공익사업에 협의매수된 종전 주택 대신 특별분양받은 아파트는 재개발로 받은 것이 아니어서 통산하지 않는다(92누14601). -/
def HoldBy (w : World) (e : Date) (n : Nat) : Prop :=
  ∃ a, (w.acquired = some a ∨ (w.rebuilt = true ∧ w.priorAcquired = some a)) ∧ plusYears a n ≤ e

/-- 기준일 `e`까지 보유기간이 `m`개월 이상이다. -/
def HoldByMonths (w : World) (e : Date) (m : Nat) : Prop :=
  ∃ a, (w.acquired = some a ∨ (w.rebuilt = true ∧ w.priorAcquired = some a)) ∧ plusMonths a m ≤ e

/-- 세대의 거주기간이 `m`개월 이상이다. 재건축한 주택은 헐린 종전 주택의 거주기간을 통산한다(구 시행령 제15조 제11항, 시행령 제154조 제8항 제1호;
[법리] 영 제13194호 전 양도분도 같다, 92누5713·92누8781. 93누12718: 종전 주택에서 요건을 채웠으면 신축 주택에서 채우지 못해도 된다). -/
def Res (w : World) (m : Nat) : Prop :=
  (∃ r, w.resMonths = some r ∧ m ≤ r) ∨
  (w.rebuilt = true ∧ ∃ p, w.priorResMonths = some p ∧ (m ≤ p ∨ ∃ r, w.resMonths = some r ∧ m ≤ r + p))

/-- 날짜 `d`에 세대가 양도 주택(헐고 다시 지은 주택이면 헐린 종전 주택)을 이미 가지고 있었다. -/
def Earlier (w : World) (d : Date) : Prop :=
  ∃ a, (w.acquired = some a ∨ (w.rebuilt = true ∧ w.priorAcquired = some a)) ∧ a ≤ d

/-! ## 일시적 2주택: 구 시행규칙 제6조 제1항, 시행령 제155조 제1항 -/

/-- 세대가 날짜 `d`까지 그 주택으로 주거를 옮겼다. -/
def MovedBy (o : Holding) (d : Date) : Prop := ∃ m, o.movedIn = some m ∧ m ≤ d

/-- 신규 주택의 취득(계약일이 있으면 계약)이 기준일 `cut` 이전이다(부칙의 종전 규정 적용 기준). -/
def BeforeCut (o : Holding) (a cut : Date) : Prop := a ≤ cut ∨ ∃ c, o.contract = some c ∧ c ≤ cut

/-- 신규 주택의 취득과 계약이 모두 기준일 `cut` 뒤다. 계약일이 판결문에 없으면 취득일로 판단한다. -/
def AfterCut (o : Holding) (a cut : Date) : Prop := cut < a ∧ ∀ c, o.contract = some c → cut < c

/-- 종전 주택을 취득한 날부터 1년 이상 지난 뒤 신규 주택을 취득했다(영 제23887호).
영 제24356호(2013. 2. 15. 이후 양도분): 제154조 제1항 제2호 (가)목(수용; 사업인정 고시일 전 취득분) 또는
제3호(1년 이상 거주한 주택을 부득이한 사유로 양도)에 해당하면 적용하지 않는다. 제1호(건설임대주택)는 옮기지 않았다. -/
def Gap (w : World) (a : Date) : Prop :=
  HoldBy w a 1 ∨
  (On w 24356 20130215 ∧
    ((w.expropriated = true ∧ w.beforeNotice = true) ∨
     (Res w 12 ∧ w.unavoidable)))

/-- 1988. 8. 25. 개정 시행규칙(재무부령 제1760호) 부칙 제3항의 경과조치.
시행 당시(1988. 8. 25.) 다른 주택을 취득해 이전했고 종전 2년 허용기간이 끝나지 않은 경우다.
취득일부터 시행일까지 1년(종전 주택이 아파트면 1년 6월)을 넘지 않으면 시행일부터 1년(아파트 1년 6월) 안, 넘으면 취득일부터 2년 안에
양도한다.
* 아파트의 '시행일부터 1년 6월'은 법령 저장소의 부칙 원문이다. 94구20398이 인용한 문언은 이 자리가 '6월'이다.
  원문을 따랐다(사람 확인 필요: 1년 6월이면 취득일부터 2년을 넘는 경우가 생긴다).
* 종전 주택이 전매제한 국민주택이면 제한 기간이 끝난 날부터 세는 괄호 부분은 옮기지 않았다. -/
def TempTransitional1988 (w : World) (o : Holding) (a t : Date) : Prop :=
  a ≤ 19880825 ∧ 19880825 ≤ plusYears a 2 ∧ MovedBy o 19880825 ∧
  ((w.apartment = true ∧ 19880825 ≤ plusMonths a 18 ∧ t ≤ plusMonths 19880825 18) ∨
   (w.apartment = true ∧ plusMonths a 18 < 19880825 ∧ t ≤ plusYears a 2) ∨
   (w.apartment = false ∧ 19880825 ≤ plusYears a 1 ∧ t ≤ plusYears 19880825 1) ∨
   (w.apartment = false ∧ plusYears a 1 < 19880825 ∧ t ≤ plusYears a 2))

/-- 신규 주택 취득일 `a`, 종전 주택 양도일 `t`가 적용 버전의 허용기간 안이다.
* 구 시행규칙 제6조 제1항(1994년까지 양도분): 1977. 4. 20.부터 1년, 1982. 2. 17.부터 1년 6월, 1986. 4. 4.부터 2년,
  1988. 8. 25.부터 1년(종전의 주택이 아파트인 경우에는 6월; 재무부령 제1760호 원문 확인).
  [법리 temp_text_only] 종전 주택에 거주하다가 옮겼을 것이나, 종전 주택이 기간 요건을 갖춘 뒤에 다른 주택을 취득했을 것은 요구하지 않는다.
  기간 요건은 종전 주택의 양도 시까지 갖추면 된다(91누9817, 93누5772, 87누971).
  [법리 temp_move_in] 그 기간 안에 실제로 다른 주택으로 주거를 이전해야 한다(91누9817, 94누7911, 95누10723, 96누9935).
  [법리] 다른 주택이 아파트여도 기간은 1년이다(95누10723).
  1988. 8. 25. 당시 이미 갈아타던 세대에는 부칙 경과조치(`TempTransitional1988`)도 적용한다.
* 영 제14467호 제155조 제1항·규칙 제72조 제1항(1995년 양도분): 1년.
* 영 제14860호(1996. 1. 1.): 1년. 영 제15747호(1998. 4. 1.): 2년. 영 제17555호(2002. 3. 30.): 1년
  (부칙 제3항 경과조치는 `transitional`). 영 제21138호(2008. 11. 28.): 2년.
* 영 제23887호(2012. 6. 29.): 3년, 종전 주택 취득 후 1년 뒤 취득(`Gap`).
* 조정대상지역 안 갈아타기: 영 제29242호(2018. 10. 23., 2018. 9. 13. 뒤 취득·계약) 2년,
  영 제30395호(2020. 2. 11., 2019. 12. 16. 뒤 취득·계약) 1년 안 전입과 양도(기존 임차인의 임대차기간이 취득일부터
  1년 뒤에 끝나면 그 종료일까지, 취득일부터 최대 2년),
  영 제32654호(2022. 5. 10. 이후 양도) 2년, 영 제33267호(2023. 1. 12. 이후 양도) 3년,
  영 제36737호(2026. 10. 1. 이후 양도, 2026. 8. 4. 이후 취득·계약) 2년.
  [법리 tenant_original_term] 그 종료일은 신규 주택을 취득한 시점에 존속하던 전 소유자와 임차인 사이의 임대차계약에서 정한 날이다.
  취득 뒤 임차인과 맺은 약정으로 늘어난 날(`tenantExtended`)은 보지 않는다(제155조 제1항 제2호 단서, 2026두30078). -/
def TempWindow (w : World) (o : Holding) (a t : Date) : Prop :=
  (Off w 14467 19950101 ∧ 19770420 ≤ t ∧ t < 19820217 ∧
    t ≤ plusYears a 1 ∧ MovedBy o (plusYears a 1)) ∨
  (Off w 14467 19950101 ∧ 19820217 ≤ t ∧ t < 19860404 ∧
    t ≤ plusMonths a 18 ∧ MovedBy o (plusMonths a 18)) ∨
  (Off w 14467 19950101 ∧ 19860404 ≤ t ∧ t < 19880825 ∧
    t ≤ plusYears a 2 ∧ MovedBy o (plusYears a 2)) ∨
  (Off w 14467 19950101 ∧ 19880825 ≤ t ∧
    ((t ≤ plusMonths a 6 ∧ MovedBy o (plusMonths a 6)) ∨
     (w.apartment = false ∧ t ≤ plusYears a 1 ∧ MovedBy o (plusYears a 1)) ∨
     TempTransitional1988 w o a t)) ∨
  (On w 14467 19950101 ∧ Off w 15747 19980401 ∧ t ≤ plusYears a 1) ∨
  (On w 15747 19980401 ∧ Off w 17555 20020330 ∧ t ≤ plusYears a 2) ∨
  (On w 17555 20020330 ∧ Off w 21138 20081128 ∧
    (t ≤ plusYears a 1 ∨ (a < 20020330 ∧ t ≤ plusYears a 2 ∧ w.transitional))) ∨
  (On w 21138 20081128 ∧ Off w 23887 20120629 ∧ t ≤ plusYears a 2) ∨
  (On w 23887 20120629 ∧ Gap w a ∧
    ((t ≤ plusYears a 3 ∧
        (o.bothAdjusted = false ∨ Off w 29242 20181023 ∨ BeforeCut o a 20180913 ∨
         (On w 33267 20230112 ∧ (Off w 36737 20261001 ∨ BeforeCut o a 20260803)))) ∨
     (t ≤ plusYears a 2 ∧ On w 29242 20181023 ∧
        (Off w 30395 20200211 ∨ BeforeCut o a 20191216 ∨ On w 32654 20220510)) ∨
     (On w 30395 20200211 ∧ Off w 32654 20220510 ∧ AfterCut o a 20191216 ∧
        ((t ≤ plusYears a 1 ∧ MovedBy o (plusYears a 1)) ∨
         (∃ e, o.tenantUntil = some e ∧ plusYears a 1 < e ∧
            ((e ≤ plusYears a 2 ∧ t ≤ e ∧ MovedBy o e) ∨
             (plusYears a 2 < e ∧ t ≤ plusYears a 2 ∧ MovedBy o (plusYears a 2))))))))

/-- "다른 주택을 취득한 날"로 보는 날. 헐고 다시 지은 주택은 종전 주택과 별개의 주택을 새로 취득한 것이 아니므로 헐린 종전 주택의
취득일이다([법리 rebuild_not_other] 98두13508, [법리 rebuild_union_not_other] 2007두8973). -/
@[simp] def Holding.tempAcquired (o : Holding) : Option Date :=
  if o.how = .rebuiltOwn then o.priorAcquired else o.acquired

/-- 일시적 2주택 특례가 적용된다. `o`가 신규(다른) 주택이다.
* 문언: "국내에 1주택을 소유한 1세대가 그 주택을 양도하기 전에 다른 주택을 취득함으로써 일시적으로 2주택이 된 경우".
  양도 주택이 먼저 가진 종전 주택이어야 하고(`Earlier`), 신규 주택 취득 당시 세대에 다른 주택이 없어야 한다
  (`SoleAt`; 2007두26544, 2024두55426).
* 신규 자산이 조합원입주권이면 적용하지 않는다. 문언은 "다른 주택을 취득"이고, 주택과 조합원입주권을 보유하다가 그 주택을
  양도하면 비과세를 배제하며(법 제89조 제2항) 예외는 시행령 제156조의2가 따로 정한다(`SpecialOk`). 2009두13702.
* 신규 자산이 분양권이어도 적용하지 않는다. 분양권은 2021. 1. 1. 이후 취득분부터 주택과 함께 보유하면 배제 사유이고
  (법 제89조 제2항, 법률 제17477호), 예외는 시행령 제156조의3(대통령령 제31442호, 2021. 2. 17.~)이 따로 정한다.
  제155조 제1항의 "신규 주택"은 어느 판에서도 분양권을 포함하지 않는다(`SpecialOk`).
* 혼인·동거봉양 합가로 세대에 들어온 주택은 세대가 "다른 주택을 취득"한 것이 아니다. 제4항·제5항이 따로 정한다.
  [법리 temp_one_house_text] 이 항은 1주택 세대가 2주택이 된 경우에만 문언대로 적용한다(2007두26544, 2024두55426).
* [법리 rebuild_not_other] 기존 주택을 헐고 그 자리에 지은 주택은 '다른 주택의 취득'이 아니다(98두13508).
  [법리 rebuild_union_not_other] 재건축조합에 제공한 기존 주택·대지로 받은 신축 주택도 같다(2007두8973).
  그래서 신축일이 아니라 헐린 주택의 취득일부터 센다(`tempAcquired`). 헐린 주택을 취득한 날부터 기간 안이면 특례를 막지 않는다. -/
def TempOk (w : World) (o : Holding) : Prop :=
  (o.kind ≠ .memberRight ∧ o.kind ≠ .presale ∧ o.how ≠ .atMarriage ∧ o.how ≠ .atMerge) ∧
  ∃ a t, o.tempAcquired = some a ∧ w.transfer = some t ∧ Earlier w a ∧ SoleAt w o a ∧ TempWindow w o a t

/-! ## 혼인·동거봉양 합가: 구 시행령 제15조 제12항·제13항, 시행령 제155조 제4항·제5항 -/

/-- 혼인 합가 특례. `o`는 배우자가 혼인 전부터 가진 주택이다.
"1주택을 보유하는 자가 1주택을 보유하는 자와 혼인함으로써 1세대가 2주택을 보유하게 되는 경우"
([법리 marriage_one_house_text] 문언대로, 2007두26544. 시행령 제155조 제5항).
영 제13896호(1993. 5. 27.) 1년, 영 제16664호(2000. 1. 1.) 2년(영 제17751호 전에는 보유 3년 이상 주택에 한함),
영 제21301호(2009. 2. 4.) 5년, 영 제34990호(2024. 11. 12.) 10년. -/
def MarriageOk (w : World) (o : Holding) : Prop :=
  o.how = .atMarriage ∧ o.owner = .spouse ∧
  ∃ m t, w.marriage = some m ∧ w.transfer = some t ∧ Earlier w m ∧ SoleAt w o m ∧
    ((On w 13896 19930527 ∧ Off w 16664 20000101 ∧ t ≤ plusYears m 1) ∨
     (On w 16664 20000101 ∧ Off w 17751 20021001 ∧ t ≤ plusYears m 2 ∧ HoldBy w t 3) ∨
     (On w 17751 20021001 ∧ Off w 21301 20090204 ∧ t ≤ plusYears m 2) ∨
     (On w 21301 20090204 ∧ Off w 34990 20241112 ∧ t ≤ plusYears m 5) ∨
     (On w 34990 20241112 ∧ t ≤ plusYears m 10))

/-- 동거봉양 합가 특례. `o`는 합친 직계존속(또는 상대방)이 합치기 전부터 가진 주택이다.
영 제13802호(1993. 1. 1.) 1년, 영 제16664호(2000. 1. 1.) 2년(영 제17751호 전에는 보유 3년 이상 주택에 한함),
영 제21301호(2009. 2. 4.) 5년, 영 제28637호(2018. 2. 13.) 10년.
동거봉양 목적과 나이 요건은 `supportMerge`(평가)다. -/
def MergeOk (w : World) (o : Holding) : Prop :=
  o.how = .atMerge ∧ w.supportMerge ∧
  ∃ m t, w.merge = some m ∧ w.transfer = some t ∧ Earlier w m ∧ SoleAt w o m ∧
    ((On w 13802 19930101 ∧ Off w 16664 20000101 ∧ t ≤ plusYears m 1) ∨
     (On w 16664 20000101 ∧ Off w 17751 20021001 ∧ t ≤ plusYears m 2 ∧ HoldBy w t 3) ∨
     (On w 17751 20021001 ∧ Off w 21301 20090204 ∧ t ≤ plusYears m 2) ∨
     (On w 21301 20090204 ∧ Off w 28637 20180213 ∧ t ≤ plusYears m 5) ∨
     (On w 28637 20180213 ∧ t ≤ plusYears m 10))

/-- 요건을 옮기지 않은 특례의 적용 여부(`specialApplies`, 평가)에, 조문과 판례가 적용을 배제하는 경우를 더한 것이다.
* 다른 자산이 조합원입주권인데 양도 자산도 조합원입주권이면 적용될 특례가 없다. 시행령 제156조의2는 "그 주택을 양도하는 경우"만
  정한다(제2항~제11항). 입주권 양도에는 구 제155조 제16항·제17항(현행 법 제89조 제1항 제4호)만 있다.
* 상속개시 당시 피상속인과 상속인이 1세대였으면 상속주택(제155조 제2항)·공동상속주택(제3항) 특례를 적용하지 않는다:
  영 제22034호(2010. 2. 18.)가 더한 제2항 단서와 이를 준용하는 제3항, [법리 inherit_same_household] 2023두53799 s14.
  - 단서의 예외는 직계존속을 동거봉양하려고 합친 경우다. 그래서 피상속인이 직계존속이거나 누구인지 모르면 `specialApplies`에 맡긴다.
    2023두53799는 그 밖의 "특별한 사정"도 유보했으나 내용을 말하지 않아 옮기지 않았다.
  - 배우자는 그 사실만으로 1세대를 구성한다([법리 spouse_same_household] 97누19465).
  - 상속과 무관한 다른 특례(농어촌주택 제7항, 장기임대, 문화재, 부득이한 사유의 주택, 입주권·분양권)가 문제되는 자산은 배제하지 않는다. -/
@[simp] def SpecialGate (w : World) (o : Holding) : Prop :=
  match o.kind, o.decedent with
  | .memberRight, _ => w.specialApplies o ∧ w.subject ≠ .memberRight
  | .house, some .spouse =>
      w.specialApplies o ∧ (Off w 22034 20100218 ∨ o.how ≠ .inherited ∨ o.ruralHouse = true ∨ o.longRental = true ∨
        o.heritage = true ∨ o.registeredHeritage = true ∨ o.unavoidableHouse = true)
  | .house, some .other =>
      w.specialApplies o ∧ (o.decedentSameHousehold = false ∨ Off w 22034 20100218 ∨ o.how ≠ .inherited ∨
        o.ruralHouse = true ∨ o.longRental = true ∨ o.heritage = true ∨ o.registeredHeritage = true ∨
        o.unavoidableHouse = true)
  | _, _ => w.specialApplies o

/-- 귀농주택과 일반주택을 1개씩 가진 세대가 일반주택을 양도한다(제155조 제7항 제3호). 귀농 후 최초로 양도하는 1개의 일반주택에 한한다
(같은 조 제11항).
[법리 return_first_sale] 귀농주택 1개·일반주택 1개를 가져 제7항의 요건이 갖추어진 상태가 아니었던(예: 3주택) 앞선 양도는 '귀농 후 최초의
양도'로 세지 않는다(2004두10869 s8). 귀농 뒤 3년 영농의 사후 요건(제12항)은 옮기지 않았다. -/
@[simp] def RuralReturnOk (w : World) (o : Holding) : Prop :=
  (o.how = .rural ∨ o.ruralHouse = true) ∧ On w 14860 19960101 ∧ w.subject = .house ∧ w.returnFarm o ∧
    ∃ l, w.priorSales = some l ∧ ∀ n, n ∈ l → n ≠ 2

/-- 구 시행령 제15조 제6항(영 제8652호 ~ 제155조 제2항이 시행된 1996. 1. 1. 전)의 상속주택 특례가 문제될 수 있는 경우인지.
문언은 "제1항의 규정에 해당하는 자가 상속에 의하여 주택을 취득하는 경우에는 먼저 양도하는 주택을 1세대1주택으로 본다"이다.
[법리 inherit_after_one_house] 그래서 1주택을 가진 세대가 그 뒤에 상속으로 주택을 취득한 경우에만 적용한다. 이미 상속받아 가진 상태에서
양도 주택을 산 경우(92누886)나, 상속받은 사람과 나중에 한 세대가 된 경우(98두7404, 92누15680)는 여기에 들지 않는다.
상속과 무관한 다른 특례(문화재 등)가 문제되는 자산은 배제하지 않는다. -/
@[simp] def OldInheritGate (w : World) (o : Holding) : Prop :=
  On w 14467 19960101 ∨ o.how ≠ .inherited ∨ o.ruralHouse = true ∨ o.longRental = true ∨ o.heritage = true ∨
    o.registeredHeritage = true ∨ o.unavoidableHouse = true ∨
    (o.heirApart = false ∧ ∀ a, o.acquired = some a → Earlier w a)

/-- 이 파일이 요건을 옮기지 않은 특례(상속·공동상속·농어촌·귀농주택, 입주권·분양권 특례).
판결문이 그 자산을 상속·귀농주택이나 입주권·분양권으로 인정한 경우에만 문제된다. 적용 여부는 `specialApplies`(평가)이고,
조문·판례가 적용을 배제하는 경우는 `SpecialGate`와 `OldInheritGate`가 뺀다. 귀농주택(제7항 제3호)은 `RuralReturnOk`가 요건을 나눈다. -/
def SpecialOk (w : World) (o : Holding) : Prop :=
  (o.how = .inherited ∨ o.how = .rural ∨ o.kind = .memberRight ∨ o.kind = .presale ∨
    -- 장기임대주택과 거주주택(영 제23218호 부칙 제2조: 2011. 10. 14. 이후 양도분, 거주주택 2년 거주).
    -- 상생임대주택은 거주기간 제한이 없다(영 제155조의3 제1항, 제32830호: 2022. 8. 2. 이후 양도분).
    -- 임대 요건·횟수 제한 등 나머지는 `specialApplies`.
    (o.longRental = true ∧ On w 23218 20111014 ∧ (Res w 24 ∨ (On w 32830 20220802 ∧ w.coexistLease))) ∨
    -- 지정문화재 주택: 영 제14860호 판에서 확인(부칙 제8조 제1항: 1996. 1. 1. 이후 양도분). 그 전 판은 확인하지 않았다.
    (o.heritage = true ∧ On w 14860 19960101) ∨
    -- 등록문화재 주택: 영 제17825호로 추가(부칙 제4조: 2003. 1. 1. 이후 양도분).
    (o.registeredHeritage = true ∧ On w 17825 20030101) ∨
    -- 부득이한 사유의 수도권 밖 주택: 영 제21138호 신설(부칙 제2조: 2008. 11. 28. 이후 양도분). 해소 후 3년 등은 `specialApplies`.
    (o.unavoidableHouse = true ∧ On w 21138 20081128)) ∧
    ((SpecialGate w o ∧ OldInheritGate w o) ∨ RuralReturnOk w o)

/-- 양도일 현재 1주택이거나, 특례로 1주택으로 본다.
조합원입주권 양도에는 "양도일 현재 다른 주택이 없는 경우"(구 제155조 제16항)와
[법리 member_right_temp] 일시적 2주택(2004두9456, 2007두10501; 영 제19254호부터 제16항 제2호)만 둔다. -/
def Single (w : World) : Prop :=
  Alone w ∨
  ∃ o, OnlyOther w o ∧
    (TempOk w o ∨ SpecialOk w o ∨ (w.subject ≠ .memberRight ∧ (MarriageOk w o ∨ MergeOk w o)))

/-- 양도일 현재 다른 주택이 하나 있지만 특례(제155조, 제156조의2·3)로 1주택으로 본다. -/
def TwoHouseExcused (w : World) : Prop :=
  ∃ o, OnlyOther w o ∧
    (TempOk w o ∨ SpecialOk w o ∨ (w.subject ≠ .memberRight ∧ (MarriageOk w o ∨ MergeOk w o)))

/-! ## 보유·거주기간 요건: 구 시행령 제15조 제1항, 시행령 제154조 제1항 -/

/-- 해외이주로 세대 전원이 출국했다(시행령 제154조 제1항 제2호 (나)목).
영 제19327호: 출국일부터 2년 이내 양도(부칙 제30조 제2항으로 2007. 12. 31.까지 양도분은 종전 규정). -/
def Emigrated (w : World) : Prop :=
  ∃ x, w.emigrated = some x ∧ (Off w 19327 20080101 ∨ ∃ t, w.transfer = some t ∧ t ≤ plusYears x 2)

/-- 보유·거주기간의 제한을 받지 않는다(구 시행령 제15조 제1항 각 호, 시행령 제154조 제1항 단서 각 호).
* 구 시행령(1995년까지 양도분): 제3호 부득이한 사유([법리] 거주한 사실이 있는지 묻지 않는다, 92누16546·96누9935·96누12559),
  제1호 단독주택을 신축하여 양도(영 제12767호 전, 91누9817), 수용(구 시행규칙 제6조 제4항 제3호, 1993. 3. 2.부터).
* 시행령 제154조 제1항 단서(영 제14860호, 1996. 1. 1.): 제2호 (가)목 수용·협의매수(영 제19327호, 2006. 2. 9.부터
  사업인정 고시일 전에 취득한 주택에 한함; 부칙 제30조 제1항 경과조치는 `transitional`), (나)목 해외이주, (다)목 부령 사유,
  제3호 1년 이상 거주하고 부득이한 사유로 양도. -/
def Excused (w : World) : Prop :=
  (Off w 14860 19960101 ∧
    (w.unavoidable ∨
     (w.selfBuilt = true ∧ w.detached = true ∧ Off w 12767 19890801) ∨
     (w.expropriated = true ∧ ∃ t, w.transfer = some t ∧ 19930302 ≤ t))) ∨
  (On w 14860 19960101 ∧
    ((w.expropriated = true ∧ (Off w 19327 20060209 ∨ w.beforeNotice = true ∨ w.transitional)) ∨
     Emigrated w ∨ w.ministryCase ∨ (Res w 12 ∧ w.unavoidable)))

/-- 2002~2011년 거주요건(시행령 제154조 제1항 본문 괄호): 서울·과천·5대 신도시 주택.
영 제17751호(부칙 제3조 제1항으로 2003. 10. 2. 양도분부터) 1년, 영 제18127호(2004. 1. 1.) 2년, 영 제22950호(2011. 6. 3.) 삭제.
부칙의 종전 규정 적용(영 제17751호 부칙 제3조, 영 제18127호 부칙 제3조)은 `transitional`이다.
[법리 residence_at_transfer] 거주요건 도입 전에 취득한 주택에도 양도일 기준으로 적용한다(2008두2736; 영 제18127호 부칙 제2조). -/
def ResArea (w : World) : Prop :=
  Off w 17751 20031002 ∨ w.inResArea = false ∨ On w 22950 20110603 ∨
  (On w 17751 20031002 ∧ Off w 18127 20040101 ∧ (Res w 12 ∨ w.transitional)) ∨
  (On w 18127 20040101 ∧ Off w 22950 20110603 ∧ (Res w 24 ∨ (Res w 12 ∧ w.transitional)))

/-- 2017년 거주요건(영 제28293호, 2017. 9. 19. 이후 양도분): 취득 당시 조정대상지역 주택은 2년 거주.
부칙 제2조 제2항: 2017. 8. 2. 이전 취득, 또는 그날 이전 계약·계약금 지급(당시 무주택 세대)은 종전 규정. -/
def ResAdj (w : World) : Prop :=
  Off w 28293 20170919 ∨ w.adjustedAtAcq = false ∨ (∃ a, w.acquired = some a ∧ a ≤ 20170802) ∨
  (∃ c, w.contract = some c ∧ c ≤ 20170802 ∧ w.houselessAtContract = true) ∨ Res w 24 ∨
  -- 제154조 제1항 제5호(영 제28293호 부칙 제2조 제1항: 2017. 9. 19. 이후 양도분): 공고 전 계약, 계약금 지급일 무주택
  (On w 28293 20170919 ∧ w.contractBeforeDesignation = true ∧ w.houselessAtContract = true) ∨
  -- 제155조의3 (영 제32420호 부칙 제2조 제2항: 2022. 2. 15. 이후 양도분): 1년 거주한 것으로 본다
  (On w 32420 20220215 ∧ Off w 32830 20220802 ∧ w.coexistLease ∧ Res w 12) ∨
  -- 영 제32830호(2022. 8. 2.): 거주기간 제한이 없다(부칙 제2조: 2021. 12. 20. 뒤 계약분에도 적용)
  (On w 32830 20220802 ∧ w.coexistLease)

/-- 제154조 제5항 단서(영 제29523호, 2021. 1. 1.~2022. 5. 9. 양도분)가 문제되지 않거나 평가로 충족된다.
그 기간에 양도했고 세대가 처분한 다른 주택이 있으면 `recountMet`(평가)에 따른다. -/
def Recount (w : World) : Prop :=
  Off w 29523 20210101 ∨ On w 32654 20220510 ∨ (∀ o, o ∈ w.others → o.disposed = none) ∨ w.recountMet

/-- 기준일 `e` 현재 적용 버전의 보유·거주기간 요건을 갖추었다.
* 영 제10120호(1981. 1. 1.): 6월 거주 또는 2년 보유. 영 제11156호(1983. 7. 1.): 1년 거주 또는 3년 보유.
  [법리 residence_while_owned] 거주는 그 주택을 소유한 동안의 거주다("1개의 주택을 소유하고 취득일 이후 3년 이상 거주한 것임을 요한다",
  95누10150, 91누5693): 보유기간이 거주 요건 기간에 못 미치면 거주 여부를 따질 것 없이 요건을 갖추지 못한다.
* 영 제12509호(1988. 8. 25.): 3년 거주 또는 5년 보유. 부칙 제3항(시행일부터 6월 이내에 양도·등기)은 `transitional`.
  초일을 산입하지 않으므로(국세기본법 제4조, 민법 제157조·제160조) 1989. 2. 25.까지다. 전매제한 국민주택의 괄호는 옮기지 않았다.
  [법리 hold5_only_house] 5년 보유는 양도 당시 세대의 유일한 주택이면 충분하다(93누3011).
* 영 제14860호(1996. 1. 1.): 3년 보유. 구 제155조 제17항(영 제15969호~영 제18173호 부칙 제24조):
  1999년에 계약하고 계약금을 낸 주택은 1년 보유(2004. 12. 31.까지 양도).
* 영 제23887호(2012. 6. 29.): 2년 보유. -/
def PeriodBy (w : World) (e : Date) : Prop :=
  (On w 10120 19810101 ∧ Off w 11156 19830701 ∧ ((Res w 6 ∧ HoldByMonths w e 6) ∨ HoldBy w e 2)) ∨
  (On w 11156 19830701 ∧ Off w 12509 19880825 ∧ ((Res w 12 ∧ HoldBy w e 1) ∨ HoldBy w e 3)) ∨
  (On w 12509 19880825 ∧ Off w 14860 19960101 ∧
    ((Res w 36 ∧ HoldBy w e 3) ∨ HoldBy w e 5 ∨
     ((∀ t, w.transfer = some t → t ≤ 19890225) ∧ w.transitional ∧
        ((Res w 12 ∧ HoldBy w e 1) ∨ HoldBy w e 3)))) ∨
  (On w 14860 19960101 ∧ Off w 23887 20120629 ∧ ResArea w ∧
    (HoldBy w e 3 ∨
     (On w 15969 19990101 ∧ Off w 18173 20050101 ∧ HoldBy w e 1 ∧
        ∃ c, w.contract = some c ∧ 19990101 ≤ c ∧ c ≤ 19991231))) ∨
  (On w 23887 20120629 ∧ HoldBy w e 2 ∧ ResAdj w ∧ Recount w)

/-- 기준일이 될 날짜를 모를 때의 `RefDate`. 값을 정하지 않는다. -/
opaque UnknownDateRef : World → Date → Prop

/-- 기간 요건을 판단하는 기준일.
주택은 양도일. 조합원입주권은 구 제155조 제16항(영 제15969호, 1999. 1. 1.)부터 관리처분계획 인가일·사업계획 승인일
(그 전에 철거되면 철거일), 그 전에는 [법리] 양도일(98두3051, 93누17324).
[법리 right_no_single_at_approval] 인가일·승인일 현재에는 기존주택의 기간 요건만 보고, 그날 세대가 1주택일 것은 요구하지 않는다
(2007두10501 s16·s17). 1주택인지는 `Single`이 양도일 현재로 본다.
기준이 되는 날짜를 판결문이 말하지 않으면(`none`) 성립 여부를 정하지 않는다(`UnknownDateRef`): '모름'에서 긍정도 부정도
나오지 않게 한다. -/
def RefDate (w : World) (e : Date) : Prop :=
  (w.transfer = some e ∧ (w.subject ≠ .memberRight ∨ Off w 15969 19990101)) ∨
  (w.subject = .memberRight ∧ On w 15969 19990101 ∧ w.approval = some e) ∨
  (w.transfer = none ∧ (w.subject ≠ .memberRight ∨ Off w 15969 19990101) ∧ UnknownDateRef w e) ∨
  (w.subject = .memberRight ∧ On w 15969 19990101 ∧ w.approval = none ∧ UnknownDateRef w e)

/-- 보유·거주기간의 본문 요건을 갖추었다. 단서(`Excused`)는 여기에 넣지 않는다. -/
def PeriodOk (w : World) : Prop :=
  ∃ e, RefDate w e ∧ PeriodBy w e

/-! ## 양도 자산 -/

/-- 양도일을 모를 때의 `RemnantOk`. 값을 정하지 않는다. -/
opaque UnknownDateRemnant : World → Prop

/-- 수용 뒤 남은 부수토지의 양도 기한(시행령 제154조 제1항 제2호 (가)목 후단).
영 제16664호(2000. 1. 1.) 2년, 영 제24356호(2013. 2. 15.) 5년.
2013두12782는 수용 뒤 남은 부수토지의 2년 기한의 근거를 시행규칙 제72조 제2항으로 들었다(시행령 단서 제2호 (가)목을
근거로 든 원심 이유는 적절하지 않다고 했다). 기한은 같아서 여기서는 시행령의 개정 시점으로 갈랐다.
[법리] 기한 안에 양도하지 못한 데 부득이한 사유(처분 제한)가 있어도 같다(2013두12782).
영 제16664호 전 양도분의 기한은 확인하지 못해 제한 없이 두었다.
수용일은 있는데 양도일을 모르면 성립 여부를 정하지 않는다(`UnknownDateRemnant`). -/
def RemnantOk (w : World) : Prop :=
  match w.takenOn with
  | none => True
  | some x =>
    Off w 16664 20000101 ∨
    ∃ t, w.transfer = some t ∧
      ((On w 16664 20000101 ∧ Off w 24356 20130215 ∧ t ≤ plusYears x 2) ∨
       (On w 24356 20130215 ∧ t ≤ plusYears x 5)) ∨
    (w.transfer = none ∧ UnknownDateRemnant w)

/-- 양도 자산이 1세대1주택 비과세의 대상이 되는 종류다.
* 주택과 그 부수토지(법 제89조 제1항 제3호, 구 법 제5조 제6호 (자)목).
* 조합원입주권: 구 시행령 제155조 제16항(영 제15969호)·제17항, 법 제89조 제1항 제4호(법률 제14389호).
  [법리 member_right_house] 그 전에도 조합원이 받은 분양권·조합원 지위는 1세대1주택과 부수토지로 본다(90누10346, 93누17324, 98두3051).
  [법리 member_right_before_plan] 주택이 철거된 뒤 남은 부수토지와 함께 조합원 지위를 관리처분계획 인가 전에 양도해도 같다(98두3051).
* [법리 right_not_house] 그 밖의 부동산을 취득할 수 있는 권리는 주택이 아니다(95누17007, 2004두9456).
* 주택 없는 토지는 부수토지여야 한다(`appurtenant`, 평가). -/
def SubjectOk (w : World) : Prop :=
  match w.subject with
  | .house => True
  | .memberRight => True
  | .right => False
  | .land => w.appurtenant ∧ RemnantOk w

/-! ## 결론: 본문 요건 -/

/-- 1세대1주택 비과세의 본문 요건을 갖추었다.
법 제89조 제1항 제3호(구 법 제5조 제6호 (자)목), 시행령 제154조 제1항(구 시행령 제15조 제1항), 제155조.
기간 제한의 단서(`Excused`), 제외 사유(`Luxury`, `MixedExcluded`), 고가주택 초과분 과세(`HighPrice`)는 넣지 않는다.
단서·제외 사유가 없다는 것은 판결문에 문장이 없는 한 전제할 수 없기 때문이다.
법원이 비과세로 본 쟁점은 `OneHouse w`(단서로 비과세한 쟁점은 `OneHouseExcused w`)를,
본문 요건이 빠져 과세로 본 쟁점은 `¬ OneHouse w`를, 제외 사유로 과세한 쟁점은 `Luxury w` 또는 `MixedExcluded w`를 증명한다. -/
def OneHouse (w : World) : Prop :=
  SubjectOk w ∧ Single w ∧ PeriodOk w

/-- 기간 제한을 받지 않는 단서에 해당하여 1세대1주택으로 비과세한다(구 시행령 제15조 제1항 각 호, 시행령 제154조 제1항 단서).
[법리 excuse_needs_single] 양도 자산과 양도일 현재 1주택 요건은 그대로다(2007두8973, 2006두798; 제154조 제1항 단서).
[법리] 조합원입주권은 인가일 현재 기간을 채우지 못했어도 양도 당시 단서 사유가 있으면 된다(2006두16397). -/
def OneHouseExcused (w : World) : Prop :=
  SubjectOk w ∧ Single w ∧ Excused w

/-! ## 제외 사유와 고가주택 -/

/-- 겸용주택에서 주택 면적이 주택 외 면적보다 크다: 전부를 주택으로 본다
(구 시행령 제15조 제3항 본문, 시행령 제154조 제3항 본문).
[법리 whole_house_high_price] 고가주택의 양도차익을 계산할 때도 같다(2015두37235 s15). -/
def WholeHouse (w : World) : Prop :=
  ∃ d o, w.dwellingArea = some d ∧ w.otherArea = some o ∧ o < d

/-- 겸용주택에서 주택 면적이 주택 외 면적보다 작거나 같고 쟁점 부분이 주택 외 부분이다: 주택으로 보지 않는다
(구 시행령 제15조 제3항 단서, 시행령 제154조 제3항 단서). 문언은 "점포 등 다른 목적의 건물"이므로, 쟁점 부분이 주거가 아닌 쓰임(`.business`)이면
평가 없이 주택 외 부분이다. -/
def MixedExcluded (w : World) : Prop :=
  (w.otherPurpose ∨ w.partUse = some .business) ∧ ∃ d o, w.dwellingArea = some d ∧ w.otherArea = some o ∧ d ≤ o

/-- 쓰임이 `p`인 부분들의 면적 합. -/
@[simp] def useArea (p : UnitUse → Bool) : List BuildingUnit → Nat
  | [] => 0
  | u :: us => (if p u.use then u.area else 0) + useArea p us

/-- 주택 부분의 면적과 주택 외 부분의 면적을 부분별 쓰임에서 정한다(구 시행령 제15조 제3항·제4항).
* [법리 other_purpose_rent] 주택은 양도자와 그 가족이 거주용으로 쓰는 공간이고, 사람이 사는 공간이라도 남에게 임대하는 부분(`.letHome`)은
  '다른 목적의 건물'이다(88누1004, 90누6385, 97누3712).
* [법리 common_area_split] 함께 쓰는 부분(`.common`)은 두 면적의 비율로 나눈다(90누677, 93누20764). 비율대로 나누면 대소가 바뀌지 않으므로
  비교에서는 뺀다. -/
@[simp] def homeArea (w : World) : Nat := useArea (· == .home) w.units
/-- 주택 외 부분의 면적(`homeArea`의 주석). -/
@[simp] def restArea (w : World) : Nat := useArea (fun u => u == .letHome || u == .business) w.units

/-- 부분별 쓰임으로 본 겸용주택의 과세 부분: 주택 면적이 주택 외 면적보다 작거나 같고, 쟁점 부분이 남에게 임대한 주거 부분이거나 주거가 아닌
부분이다(구 시행령 제15조 제3항 단서, 제4항). 영 제14860호(1996. 1. 1.) 전의 양도에만 둔다. 그 영이 더한 제155조 제15항은 다가구주택을
한꺼번에 양도하면 단독주택으로 보고, 시행 뒤 양도소득금액을 결정하는 것부터 적용하므로(부칙 제8조 제2항), 다가구주택이면 그 전에 결정했어야 한다. -/
def MixedByUnits (w : World) : Prop :=
  Off w 14860 19960101 ∧ (w.multiHousehold = true → ∃ d, w.taxDecided = some d ∧ d < 19960101) ∧ (w.partUse = some .letHome ∨ w.partUse = some .business) ∧ w.units ≠ [] ∧ homeArea w ≤ restArea w

/-- 부분별 쓰임으로 본 겸용주택에서 주택 면적이 주택 외 면적보다 커서 전부를 주택으로 본다(구 시행령 제15조 제3항 본문). 시기는 `MixedByUnits`와 같다. -/
def WholeByUnits (w : World) : Prop :=
  Off w 14860 19960101 ∧ restArea w < homeArea w

/-- 고급주택의 가액 기준(구 시행령 제15조 제5항, 시행령 제156조).
영 제12767호(1990. 1. 1.) 1억 8천만 원 이상, 영 제13194호(1991. 1. 1.) 5억 원 이상,
영 제14860호(1996. 1. 1.) 5억 원 초과, 영 제16556호(1999. 9. 18.) 실지거래가액 6억 원 초과. -/
def LuxPrice (w : World) (p : Won) : Prop :=
  (On w 12767 19900101 ∧ Off w 13194 19910101 ∧ 180000000 ≤ p) ∨
  (On w 13194 19910101 ∧ Off w 14860 19960101 ∧ 500000000 ≤ p) ∨
  (On w 14860 19960101 ∧ Off w 16556 19990918 ∧ 500000000 < p) ∨
  (On w 16556 19990918 ∧ 600000000 < p)

/-- 고급주택이다(2002년까지 양도분, 비과세에서 제외; 법률 제6781호 전 법 제89조 제3호 괄호).
양도 당시를 기준으로 판단한다(2000두10465).
* 단독주택: 과세시가표준액 2천만 원 이상(영 제17032호, 2001. 1. 1.부터 기준시가 4천만 원 이상)이고,
  연면적 264㎡ 이상 또는 대지 495㎡ 이상이며, 가액 기준 충족.
* 공동주택: 전용면적 165㎡ 이상(영 제17751호, 2002. 10. 1.부터 149㎡ 이상; 부칙 제4조 제1항 경과조치는 `transitional`)이고
  가액 기준 충족. 공동주택 가운데 아파트(`apartment`)만 옮겼다.
엘리베이터·수영장 등 시설 기준과 1989년 전 기준은 옮기지 않았다. -/
def Luxury (w : World) : Prop :=
  LawOff w 6781 20030101 ∧ ∃ p, w.price = some p ∧ LuxPrice w p ∧
    ((w.detached = true ∧
        (∃ s, w.stdValue = some s ∧
          ((Off w 17032 20010101 ∧ 20000000 ≤ s) ∨ (On w 17032 20010101 ∧ 40000000 ≤ s))) ∧
        ((∃ f, w.floorArea = some f ∧ 26400 ≤ f) ∨ (∃ g, w.siteArea = some g ∧ 49500 ≤ g))) ∨
     (w.apartment = true ∧ ∃ f, w.floorArea = some f ∧
        ((Off w 17751 20021001 ∧ 16500 ≤ f) ∨
         (On w 17751 20021001 ∧ (16500 ≤ f ∨ (14900 ≤ f ∧ ¬ w.transitional))))))

/-- 고가주택이다(법률 제6781호, 2003. 1. 1. 이후 양도분; 시행령 제156조).
실지거래가액 6억 원 초과, 영 제21062호(2008. 10. 7.) 9억 원 초과, 법률 제18578호(2021. 12. 8.) 12억 원 초과.
[법리 high_price_right] 주택으로 보는 조합원입주권도 같다(2006두16854, 2017두52504). -/
def HighPrice (w : World) : Prop :=
  ∃ p, w.price = some p ∧
    ((LawOn w 6781 20030101 ∧ Off w 21062 20081007 ∧ 600000000 < p) ∨
     (On w 21062 20081007 ∧ LawOff w 18578 20211208 ∧ 900000000 < p) ∨
     (LawOn w 18578 20211208 ∧ 1200000000 < p))

/-- 1세대1주택 요건은 갖추었으나 고가주택이어서 기준금액 초과분만 과세한다(법 제95조 제3항, 시행령 제160조). -/
def ExcessOnly (w : World) : Prop :=
  OneHouse w ∧ HighPrice w

/-! ## 본문과 따로 두는 규칙 (2027-01 추가)

아래 술어는 `OneHouse`·`¬ OneHouse`와 따로 읽는다. `¬ OneHouse w`는 `OneHouseByHousehold w`나
`DeemedOwnerOther w`가 아니라는 것까지 말하지 않고,
`OneHouse w`는 `SplitSoldFirst w`·`LandShort w`·`RightSaleDenied w`가 아니라는 것까지 말하지 않는다(고급주택·겸용주택과 같은 약속). -/

/-- [법리 household_unit] 1세대 1주택의 소유·거주요건은 1세대를 단위로 본다. 세대원 사이의 증여 등으로 소유자가 달라져도 그 전후를 통하여 1세대를
구성하는 이상 소유자별로 따로 보지 않는다(94누15530 s8, 원심의 법리를 대법원이 옳다고 했다. 구 시행령 제15조 제1항).
그래서 먼저 가진 세대원의 취득일을 취득일로 하여 본문 요건을 본다. 그 판결이 적용한 구 시행령(영 제14467호 전)에만 둔다. -/
def OneHouseByHousehold (w : World) : Prop :=
  Off w 14467 19950101 ∧ ∃ a, w.memberAcquired = some a ∧ OneHouse { w with acquired := some a }

/-- 1주택을 둘 이상으로 나누어 양도한 경우 먼저 양도하는 부분의 주택은 1세대1주택으로 보지 않는다
(구 시행규칙 제6조 제2항 본문 후단, 시행규칙 제72조 제2항 본문 후단). 1994. 7. 1., 1995. 5. 3., 2000. 4. 3. 판과 현행에서 확인했다.
* [법리 split_sold_first] 남는 건물에 주택 부분이 있는 한 그렇다(80누165, 84누553; 97누19199 s8).
* 단서: 공익사업용으로 협의매수·수용되는 경우는 제외한다(1993. 3. 2. 신설). 그 전 양도분에는 이 규칙을 두지 않는다. -/
def SplitSoldFirst (w : World) : Prop :=
  w.subject = .house ∧ w.splitSale = true ∧ w.dwellingRemains = true ∧ w.expropriated = false ∧
    ∃ t, w.transfer = some t ∧ 19930302 ≤ t

/-- 상속인 가운데 지분이 가장 크다. -/
def MaxShare (l : List CoHeir) (h : CoHeir) : Prop := h ∈ l ∧ ∀ k, k ∈ l → k.share ≤ h.share

/-- 공동상속주택의 소유자로 보는 상속인: 지분이 가장 큰 상속인. 둘 이상이면 그 가운데 당해 주택에 거주하는 자, 호주승계인,
최연장자의 순서(구 시행령 제15조 제14항, 영 제13896호 신설). -/
def DeemedOwner (l : List CoHeir) (h : CoHeir) : Prop :=
  MaxShare l h ∧
    ((∀ k, MaxShare l k → k = h) ∨
     (h.resident = true ∧ ∀ k, MaxShare l k → k.resident = true → k = h) ∨
     ((∀ k, MaxShare l k → k.resident = false) ∧ h.headHeir = true) ∨
     ((∀ k, MaxShare l k → k.resident = false ∧ k.headHeir = false) ∧ h.eldest = true))

/-- 양도한 공동상속주택의 소유자로 보는 사람이 양도자가 아니다. 이때 양도자를 그 주택과 다른 주택을 가진 2주택자로 볼 수 없다.
구 시행령 제15조 제14항(영 제13896호, 1993. 5. 27. ~ 영 제14467호 전).
[법리 co_heir_house_sold] 이 규정은 공동상속주택 외의 다른 주택을 양도할 때만이 아니라 공동상속주택 자체를 양도할 때에도 적용된다(97누13306 s8).
영 제14860호 뒤의 제155조 제3항은 "외의 다른 주택을 양도하는 때"로 한정하므로 여기에 넣지 않는다.
주택 수를 세는 규칙(`Counts`·`Alone`)에는 반영하지 않았다: 이 술어가 서는 양도에서는 `¬ OneHouse w`를 과세의 근거로 쓰지 않는다. -/
def DeemedOwnerOther (w : World) : Prop :=
  On w 13896 19930527 ∧ Off w 14467 19950101 ∧ w.subject = .house ∧
    ∃ h, DeemedOwner w.coHeirs h ∧ h.self = false

/-- 법 제89조 제2항 본문(법률 제7837호): 1세대가 주택과 조합원입주권을 보유하다가 그 주택을 양도하면 제1항의 비과세를 적용하지 않는다.
2006. 1. 1. 이후 관리처분계획이 인가된 것부터이고(부칙 제12조 제1항) 사업시행인가일은 묻지 않는다(`IsHouse`).
같은 항 단서(시행령 제156조의2의 특례)는 따로 본다: 단서에 해당하지 않는다는 것까지 말하지 않는다. -/
def RightDenied (w : World) : Prop :=
  w.subject = .house ∧ LawOn w 7837 20060101 ∧ ∃ o, o ∈ w.others ∧ o.kind = .memberRight ∧ Counts w o

/-- 양도일 현재 다른 조합원입주권이 있어, 구 제155조 제16항으로 조합원입주권의 양도를 1세대1주택으로 볼 수 없다.
[법리 right_sale_other_right] 제16항의 "양도일 현재 다른 주택이 없는 경우"는 다른 주택뿐 아니라 다른 조합원입주권도 없는 경우를 말한다(2010두13807 s39).
그 판결이 해석한 판(영 제15969호 신설부터 영 제18850호, 2005. 5. 31. 개정 전)에만 둔다. 부칙 제4조로 종전 규정이 적용되는 양도는
`decreeBefore`가 18850이다. 다른 입주권의 인가일은 묻지 않는다(법 제89조 제2항으로 주택 수에 넣는 `IsHouse`와 다른 규칙이다). -/
def RightSaleDenied (w : World) : Prop :=
  On w 15969 19990101 ∧ Off w 18850 20050531 ∧ w.subject = .memberRight ∧
    ∃ o t, o ∈ w.others ∧ o.kind = .memberRight ∧ InHousehold w o ∧ w.transfer = some t ∧ o.heldAt t

/-- 상속개시 당시 상속인의 1세대가 가진 주택의 수. 배우자는 그 사실만으로 1세대를 구성하므로([법리 spouse_same_household] 97누19465) 피상속인이 배우자면
그의 주택도 센다. 그 밖의 피상속인은 같은 세대였는지를 여기서 정하지 않고 세지 않는다. -/
def Estate.householdHouses (e : Estate) : Nat :=
  match e.decedent with
  | .spouse => e.heirHouses + e.decedentHouses
  | _ => e.heirHouses

/-- 상속받은 주택을 1세대1주택으로 보는 구 제155조 제2항(영 제17825호 전)의 요건 "1주택을 소유한 1세대(상속개시일 현재 무주택세대를
포함한다)가 상속에 의하여 … 취득한 경우"에 해당하지 않는다: 상속개시 당시 이미 1세대가 2주택 이상을 가지고 있었다.
문언은 영 제15604호·제15969호·제16664호·제17456호·제17751호 판에서 확인했고, 규칙은 2000. 1. 1. 이후 양도분에만 둔다.
다른 특례(제7항 등)가 적용되지 않는다는 뜻은 아니다. -/
def InheritedSaleBarred (w : World) : Prop :=
  On w 16664 20000101 ∧ Off w 17825 20030101 ∧ w.subject = .house ∧
    ∃ e, w.estate = some e ∧ 2 ≤ e.householdHouses

/-- [법리 land_one_year] 구 시행령 제15조 제1항 본문의 "1개의 주택을 소유하고 1년 이상 거주"는 주택과 부수토지를 각 1년 이상 소유하고 1년 이상
거주하는 것을 말한다. 주택을 1년 이상 소유했어도 1년 이상 소유하지 않은 토지의 양도소득은 비과세가 아니다(91누5693 s14).
거주기간이 1년이던 판(영 제11156호 ~ 영 제12509호 전)에만 둔다. 거주기간 제한의 단서(`Excused`)와의 관계는 그 판결이 말하지 않았다. -/
def LandShort (w : World) : Prop :=
  On w 11156 19830701 ∧ Off w 12509 19880825 ∧ w.subject = .land ∧
    ∃ a t, w.landAcquired = some a ∧ w.transfer = some t ∧ t < plusYears a 1

/-! ## 낮은 사실에서 양도·취득일과 거주기간을 정하는 규칙 (2027-01 강도 점검)

법원이 양도시기·취득시기나 거주기간을 다투어 정한 사건에서, 그 값을 전제로 받지 않고 대금청산일·등기일이나 누가 살았는지에서 정한다.
이 값을 적은 사건은 `w` 대신 아래 변환을 거친 세계에 대해 결론을 말한다. -/

/-- 대금을 청산한 날과 등기접수일에서 정한 양도·취득시기: 대금을 청산한 날이고, 그 전에 소유권이전등기를 했으면 등기접수일이다
(구 법 제98조, 시행령 제162조 제1항 본문·제2호. 1995년까지 구 법 제27조, 구 시행령 제53조 제1항). 대금청산일이 분명하지 않은 경우(제1호)와
장기할부조건(제3호) 등 나머지 호는 옮기지 않았다. -/
def settleDate : Option Date → Option Date → Option Date
  | some p, some r => if r < p then some r else some p
  | some p, none => some p
  | none, _ => none

/-- 대금을 청산하기 전에 소유권이전등기를 하지 않았다(시행령 제162조 제1항 제2호에 해당하지 않는다). -/
def PaidFirst (paid reg : Option Date) : Prop :=
  ∀ p r, paid = some p → reg = some r → p ≤ r

theorem settleDate_of_paidFirst {p : Date} {paid reg : Option Date} (hp : paid = some p) (h : PaidFirst paid reg) :
    settleDate paid reg = some p := by
  cases reg with
  | none => simp [settleDate, hp]
  | some r =>
    have := h p r hp rfl
    simp [settleDate, hp, Nat.not_lt.mpr this]

/-- 양도일을 대금청산일·등기접수일로 정한 세계.
[법리 transfer_timing] 1세대1주택 요건의 양도일·취득일에도 소득세법 제98조, 시행령 제162조 제1항이 그대로 적용된다(84누144, 95누10150). -/
def World.timedOut (w : World) : World := { w with transfer := settleDate w.settledOut w.regOut }

/-- 취득일을 대금청산일·등기접수일로 정한 세계.
[법리 transfer_timing] 1세대1주택 요건의 양도일·취득일에도 소득세법 제98조, 시행령 제162조 제1항이 그대로 적용된다(84누144, 95누10150). -/
def World.timedIn (w : World) : World := { w with acquired := settleDate w.settledIn w.regIn }

/-- 세대의 거주기간을 누가 살았는지에서 정한 세계. 1세대는 거주자·배우자와 "동일한 주소 또는 거소에서 생계를 같이하는 가족"이 구성하므로
(시행령 제154조 제1항), 다른 주소에서 따로 산 가족이 양도 주택에 산 기간은 넣지 않는다
([법리 kin_residence] 2008두2736 s33~s35). -/
def World.housed (w : World) : World :=
  { w with resMonths := w.ownRes.map fun n => n + if w.kinApart then 0 else w.kinRes.getD 0 }

/-- 매매의 양도·취득일(구 시행령 제53조 제1항 본문·제1호·제2호, 시행령 제162조 제1항 본문·제1호·제2호).
대금을 청산한 날이고, 그 전에 등기를 했으면 등기접수일이다(`settleDate`). 청산한 날이 분명하지 않으면 계약서의 잔금지급약정일이되,
약정일이 확인되지 않거나 약정일부터 등기접수일까지 1월을 넘으면 등기접수일이다. 이 문언은 영 제12767호(1989. 8. 1.)부터이고,
그 전 판(등기원인일 기준)에는 쓰지 않는다. 약정일보다 먼저 등기한 경우는 옮기지 않았다(`none`). -/
def dealDate (d : Deal) : Option Date :=
  if d.unclear = true then
    if d.overMonth = true then d.reg else
    match d.due, d.reg with
    | none, r => r
    | some u, some r => if plusMonths u 1 < r then some r else if r < u then none else some u
    | some u, none => some u
  else settleDate d.paid d.reg

/-- 다른 자산의 취득일을 그 매매의 대금 청산·등기에서, 증여로 넘긴 날을 등기일에서 정한 것.
[법리 transfer_timing] 1세대1주택 요건에서 다른 주택의 취득·양도시기도 소득세법 제98조(구 제27조)의 시기에 따른다(84누144, 97누16404, 98두19155).
[법리 gift_at_registration] 증여를 받은 날(구 시행령 제53조 제1항 제5호)은 등기를 요하는 재산이면 소유권이전등기를 한 날이다(90누66, 98두19155).
그래서 증여하기로 했어도 등기하지 않았으면 여전히 가지고 있다. -/
@[simp] def Holding.dated (o : Holding) : Holding :=
  { o with
    acquired := match o.deal with
      | some d => dealDate d
      | none => o.acquired
    disposed := if o.givenAway = true then o.giftReg else o.disposed }

/-- 양도일을 그 매매의 대금 청산·등기(`saleDeal`)에서 정한 세계.
[법리 transfer_timing] 84누144, 95누10150, 97누16404. 소득세법 제98조(구 제27조), 구 시행령 제53조 제1항. -/
def World.soldDated (w : World) : World :=
  match w.saleDeal with
  | some d => { w with transfer := dealDate d }
  | none => w

/-- 세대의 다른 자산의 취득일·처분일을 `Holding.dated`로 정한 세계. -/
def World.othersDated (w : World) : World := { w with others := w.others.map Holding.dated }

/-- 이혼한 배우자에게서 위자료에 갈음해 이전받은 주택의 취득일을 정한 세계.
[법리 divorce_transfer] 이혼 위자료에 갈음한 주택의 이전은 유상양도이므로, 이전받은 사람이 다시 양도할 때의 1세대1주택 여부는 전 배우자와 관계없이
이전받은 사람만을 기준으로 본다(92누18191, 95누4599). 그래서 취득일은 이전받은 날이고, 전 배우자가 가졌던 기간이나 그가 헐고 지은 종전 주택의
기간은 넣지 않는다. -/
def World.received (w : World) : World :=
  match w.inLieu with
  | some d => { w with acquired := some d, rebuilt := false, priorAcquired := none, priorResMonths := none }
  | none => w

/-- 양도 자산의 대금을 청산하기 전에 소유권이전등기를 하지 않았다(구 시행령 제53조 제1항 제2호에 해당하지 않는다). -/
def SalePaidFirst (w : World) : Prop := ∀ d, w.saleDeal = some d → PaidFirst d.paid d.reg

/-! ## 규칙에 관한 일반 정리 -/

/-- 취득일이 있으면 그날 이전, 처분일이 있으면 그날 뒤라면 그날 현재 보유한다. -/
theorem heldAt_of {o : Holding} {d : Date} (h1 : ∀ a, o.acquired = some a → a ≤ d)
    (h2 : ∀ x, o.disposed = some x → d < x) : o.heldAt d := by
  constructor
  · cases h : o.acquired with
    | none => trivial
    | some a => exact h1 a h
  · cases h : o.disposed with
    | none => trivial
    | some x => exact h2 x h

/-- 다른 주택의 취득일로 보는 날부터 3년이 지난 1995년 이후 양도에는 어느 판의 일시적 2주택 기간도 맞지 않는다. -/
theorem not_temp_of_late {w : World} {o : Holding} {a t : Date} (ha : o.tempAcquired = some a)
    (ht : w.transfer = some t) (h95 : 19950101 ≤ t) (h6 : plusMonths a 6 < t) (h3 : plusYears a 3 < t) :
    ¬ TempOk w o := by
  rintro ⟨-, a', t', ha', ht', -, -, hw⟩
  rw [ha] at ha'; rw [ht] at ht'
  cases ha'; cases ht'
  have e18 : plusMonths 19880825 18 = 19900225 := by decide
  have l2 : ¬ t ≤ plusYears a 2 := fun h =>
    Nat.lt_irrefl _ (Nat.lt_of_le_of_lt (Nat.le_trans h (Nat.add_le_add_left (by decide) a)) h3)
  have l1 : ¬ t ≤ plusYears a 1 := fun h =>
    Nat.lt_irrefl _ (Nat.lt_of_le_of_lt (Nat.le_trans h (Nat.add_le_add_left (by decide) a)) h3)
  have l3 : ¬ t ≤ plusYears a 3 := Nat.not_le.mpr h3
  have l6 : ¬ t ≤ plusMonths a 6 := Nat.not_le.mpr h6
  have m1 : ¬ t < 19820217 := Nat.not_lt.mpr (Nat.le_trans (by decide) h95)
  have m2 : ¬ t < 19860404 := Nat.not_lt.mpr (Nat.le_trans (by decide) h95)
  have m3 : ¬ t < 19880825 := Nat.not_lt.mpr (Nat.le_trans (by decide) h95)
  have m4 : ¬ t ≤ 19900225 := Nat.not_le.mpr (Nat.lt_of_lt_of_le (by decide) h95)
  have m5 : ¬ t ≤ plusYears 19880825 1 := Nat.not_le.mpr (Nat.lt_of_lt_of_le (by decide) h95)
  simp only [TempWindow, TempTransitional1988, e18, l1, l2, l3, l6, m1, m2, m3, m4, m5, false_and, and_false,
    false_or, or_false] at hw
  obtain ⟨_, _, _, _, _, e, _, _, he, hte, _⟩ := hw
  exact l2 (Nat.le_trans hte he)

/-- 양도일 현재 세대에 다른 주택이 있고 특례에도 해당하지 않으면 본문 요건을 갖추지 못한다. -/
theorem not_oneHouse_of_other (w : World) {o : Holding} (ho : o ∈ w.others) (hc : Counts w o)
    (hx : ¬ TwoHouseExcused w) : ¬ OneHouse w := by
  rintro ⟨_, h | h, _⟩
  · exact h o ho hc
  · exact hx h

/-- 적용 기준일 전에 양도했으면 그 영은 적용되지 않는다. -/
theorem not_on_of_lt {w : World} {t eff : Date} {no : Nat} (ht : w.transfer = some t) (h : t < eff) : ¬ On w no eff := by
  have h' : ¬ eff ≤ t := Nat.not_le.mpr h
  cases hd : w.decreeBefore <;> simp [On, hd, ht, h']

/-- 1988. 8. 25.부터 1994년까지의 양도에서, 다른 주택을 취득한 날부터 1년(6월)이 지나도록 그 주택으로 옮기지 않았고 1988. 8. 25.까지도
옮기지 않았으면 구 시행규칙 제6조 제1항의 일시적 2주택이 아니다. -/
theorem not_temp_of_not_moved {w : World} {o : Holding} {a t : Date} (ha : o.tempAcquired = some a)
    (ht : w.transfer = some t) (h88 : 19880825 ≤ t) (h95 : t < 19950101)
    (hm : ∀ d, o.movedIn = some d → plusYears a 1 < d ∧ plusMonths a 6 < d ∧ 19880825 < d) : ¬ TempOk w o := by
  rintro ⟨-, a', t', ha', ht', -, -, hw⟩
  rw [ha] at ha'; rw [ht] at ht'
  cases ha'; cases ht'
  have n1 : ¬ t < 19820217 := Nat.not_lt.mpr (Nat.le_trans (by decide) h88)
  have n2 : ¬ t < 19860404 := Nat.not_lt.mpr (Nat.le_trans (by decide) h88)
  have n3 : ¬ t < 19880825 := Nat.not_lt.mpr h88
  have m1 : ¬ MovedBy o (plusYears a 1) := fun ⟨d, hd, h⟩ => Nat.not_lt.mpr h (hm d hd).1
  have m6 : ¬ MovedBy o (plusMonths a 6) := fun ⟨d, hd, h⟩ => Nat.not_lt.mpr h (hm d hd).2.1
  have m8 : ¬ MovedBy o 19880825 := fun ⟨d, hd, h⟩ => Nat.not_lt.mpr h (hm d hd).2.2
  have o1 := not_on_of_lt (no := 14467) ht h95
  have o2 := not_on_of_lt (no := 15747) (eff := 19980401) ht (Nat.lt_trans h95 (by decide))
  have o3 := not_on_of_lt (no := 17555) (eff := 20020330) ht (Nat.lt_trans h95 (by decide))
  have o4 := not_on_of_lt (no := 21138) (eff := 20081128) ht (Nat.lt_trans h95 (by decide))
  have o5 := not_on_of_lt (no := 23887) (eff := 20120629) ht (Nat.lt_trans h95 (by decide))
  simp [TempWindow, TempTransitional1988, n1, n2, n3, m1, m6, m8, o1, o2, o3, o4, o5] at hw

/-- 대금을 청산한 날이 있으면 취득·양도일은 늦어도 그날이다(먼저 등기했으면 등기접수일). -/
theorem dealDate_le {d : Deal} {p : Date} (hu : d.unclear = false) (hp : d.paid = some p) :
    ∃ a, dealDate d = some a ∧ a ≤ p ∧ (a = p ∨ d.reg = some a) := by
  cases hr : d.reg with
  | none => exact ⟨p, by simp [dealDate, settleDate, hu, hp, hr], Nat.le_refl _, Or.inl rfl⟩
  | some r =>
    by_cases h : r < p
    · exact ⟨r, by simp [dealDate, settleDate, hu, hp, hr, h], Nat.le_of_lt h, Or.inr rfl⟩
    · exact ⟨p, by simp [dealDate, settleDate, hu, hp, hr, h], Nat.le_refl _, Or.inl rfl⟩

/-- 판 날이 `t`로, 다른 자산이 `o` 하나로 정해진 세계. -/
theorem dated_eq {w : World} {d : Deal} {t : Date} {o : Holding} (hs : w.saleDeal = some d) (ht : dealDate d = some t)
    (ho : w.others = [o]) : w.soldDated.othersDated = { w with transfer := some t, others := [o.dated] } := by
  simp [World.soldDated, World.othersDated, hs, ht, ho]

/-- 다른 자산이 인정되지 않았으면 양도일 현재 1주택이다. -/
theorem alone_of_nil (w : World) (h : w.others = []) : Alone w := by
  intro o ho
  simp [h] at ho

theorem single_of_alone (w : World) (h : Alone w) : Single w := Or.inl h

/-- 요건을 모두 갖추면 본문 요건 충족이다. -/
theorem oneHouse_intro (w : World) (hs : SubjectOk w) (h1 : Single w) (hp : PeriodOk w) : OneHouse w :=
  ⟨hs, h1, hp⟩

/-- 양도 자산이 대상이 아니면 본문 요건을 갖추지 못한다. -/
theorem not_oneHouse_of_not_subject (w : World) (h : ¬ SubjectOk w) : ¬ OneHouse w :=
  fun d => h d.1

/-- 양도일 현재 1주택(특례 포함)이 아니면 본문 요건을 갖추지 못한다. -/
theorem not_oneHouse_of_not_single (w : World) (h : ¬ Single w) : ¬ OneHouse w :=
  fun d => h d.2.1

/-- 기간의 본문 요건을 갖추지 못하면 본문 요건을 갖추지 못한다. -/
theorem not_oneHouse_of_not_period (w : World) (h : ¬ PeriodOk w) : ¬ OneHouse w :=
  fun d => h d.2.2

/-- 2017년 전의 법에서, 권리로 바뀌지 않은 건물이 주택이라고 보는 한 가지 길. -/
theorem buildingHouse_of_old {w : World} {o : Holding} (h1 : ¬ TurnedRight w o) (h2 : ¬ LawOn w 14389 20170101)
    (h : w.dwelling o ∨ w.livable o ∨ (w.latent o ∧ ∀ ap t, o.approval = some ap → w.transfer = some t → t < ap)) :
    BuildingHouse w o := ⟨h1, Or.inr ⟨h2, h⟩⟩

/-- 다른 주택이 `o` 하나로 정해지면, 1주택 여부는 `o`에 대한 특례 적용 여부로 정해진다. -/
theorem not_single_of_only (w : World) (o : Holding) (ho : OnlyOther w o)
    (h : ¬ (TempOk w o ∨ SpecialOk w o ∨ (w.subject ≠ .memberRight ∧ (MarriageOk w o ∨ MergeOk w o)))) :
    ¬ Single w := by
  intro hs
  cases hs with
  | inl ha => exact ha o ho.1 ho.2.1
  | inr hx =>
    obtain ⟨o', ho', hr⟩ := hx
    have : o' = o := ho.2.2 o' ho'.1 ho'.2.1
    subst this
    exact h hr

/-- 양도일 현재 세대의 다른 주택이 둘 이상이면 어느 특례로도 1주택이 아니다
(일시적 2주택·혼인·동거봉양 특례는 모두 2주택이 된 경우를 전제한다; 2007두26544). -/
theorem not_single_of_two (w : World) (o₁ o₂ : Holding) (h₁ : o₁ ∈ w.others) (h₂ : o₂ ∈ w.others)
    (c₁ : Counts w o₁) (c₂ : Counts w o₂) (hne : o₁ ≠ o₂) : ¬ Single w := by
  intro hs
  cases hs with
  | inl ha => exact ha o₁ h₁ c₁
  | inr hx =>
    obtain ⟨o, ho, _⟩ := hx
    exact hne ((ho.2.2 o₁ h₁ c₁).trans (ho.2.2 o₂ h₂ c₂).symm)

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  lawBefore := none
  decreeBefore := none
  transfer := none
  subject := .house
  apartment := false
  detached := false
  acquired := none
  contract := none
  houselessAtContract := false
  selfBuilt := false
  rebuilt := false
  priorAcquired := none
  approval := none
  takenOn := none
  resMonths := none
  priorResMonths := none
  inResArea := false
  adjustedAtAcq := false
  expropriated := false
  beforeNotice := false
  emigrated := none
  others := []
  marriage := none
  merge := none
  dwellingArea := none
  otherArea := none
  price := none
  floorArea := none
  siteArea := none
  stdValue := none
  unavoidable := False
  ministryCase := False
  transitional := False
  recountMet := False
  dwelling := fun _ => True
  coLiving := fun _ => True
  specialApplies := fun _ => False
  supportMerge := False
  otherPurpose := False
  appurtenant := True
  saleDeal := none
  inLieu := none
  units := []
  partUse := none
  multiHousehold := false
  taxDecided := none
  coexistLease := False
  contractBeforeDesignation := false
  memberAcquired := none
  splitSale := false
  dwellingRemains := false
  coHeirs := []
  estate := none
  landAcquired := none
  settledOut := none
  regOut := none
  settledIn := none
  regIn := none
  ownRes := none
  kinRes := none
  kinApart := false
  priorSales := none
  livable := fun _ => False
  latent := fun _ => False
  useUnclear := fun _ => False
  returnFarm := fun _ => False

/-! ## 경계일 검사: 영 제12509호 부칙 제3항(시행일 1988. 8. 25.부터 6월 이내) -/

/-- 개정 전 요건(1년 거주)만 갖춘 주택을 `t`에 양도한다. -/
private def transitionalProbe (t : Date) : World :=
  { World.base with
    decreeBefore := some 14467, transfer := some t, acquired := some 19870101, resMonths := some 12, transitional := True }

example : PeriodOk (transitionalProbe 19890225) := by
  refine ⟨19890225, Or.inl ⟨rfl, Or.inl (by simp [transitionalProbe, World.base])⟩, ?_⟩
  simp [PeriodBy, On, Off, HoldBy, Res, transitionalProbe, World.base, plusYears]

example : ¬ PeriodOk (transitionalProbe 19890226) := by
  rintro ⟨e, h, hp⟩
  simp [RefDate, On, Off, transitionalProbe, World.base] at h
  subst h
  simp [PeriodBy, On, Off, HoldBy, Res, transitionalProbe, World.base, plusYears] at hp

end VJK.PIT.OneHouse

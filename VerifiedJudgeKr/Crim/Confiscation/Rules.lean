import VerifiedJudgeKr.Basic

/-!
# 몰수·추징: 형법 제48조·제49조·제134조, 마약류관리법 제67조, 범죄수익은닉규제법 제8조~제10조, 변호사법 제116조

조문 원문은 싣지 않는다. 조문 위치·공포번호·시행일은 각 정의 옆과 `docs/confisc48/rules.json`에 적는다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 무엇이 몰수·추징의 대상으로 문제되었는지, 누구 것인지, 그 돈이 어떻게 됐는지 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드, `rules.json`의 `evaluative`): 원자 사실로 풀지 못한 판단.
   판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓴다.
3. **규칙**(이 파일의 `def`): 조문을 옮긴 명제. 판례에서 온 것은 `[법리]`로 표시하고 출처를 `doctrines`에 적는다.

`World` 하나는 **피고인 한 사람과 재산(또는 금액) 한 몫**이다. 한 피고인이 받은 돈이라도 일부는 공범에게 가고 일부는
비용으로 나갔으면 몫마다 따로 본다. 값이 `none`이면 "판결문이 말하지 않았다"이지 "없다"가 아니다.
정리는 `Findings w`를 만족하는 모든 `w`에 대한 것이므로, 말하지 않은 필드는 아무 값이나 될 수 있고
그 침묵에서 부정 결론이 나오지 않는다.

## 다루지 않는 것

* 범죄 성립 여부, 증거능력, 압수절차의 적법성.
* 관세법·외국환거래법·성매매처벌법·정치자금법·부패재산몰수법·공무원범죄몰수법·마약거래방지법의 몰수·추징.
* 몰수보전·추징보전, 집행, 2027. 9. 9. 시행되는 독립몰수(범죄수익은닉규제법 법률 제21886호 제14조~제24조).
* 불이익변경금지, 상소의 범위(일부 상소).
-/

namespace VJK.Crim.Confiscation

/-! ## 원자 사실의 어휘 -/

/-- 몰수·추징의 근거 조항(사실: 판결문이 적용했거나 적용 여부를 판단한 조항). -/
inductive Basis
  /-- 형법 제48조. -/
  | code48
  /-- 형법 제134조. -/
  | bribe134
  /-- 마약류관리법 제67조. -/
  | drug67
  /-- 범죄수익은닉규제법 제8조·제9조·제10조. -/
  | poca
  /-- 변호사법 제116조(2000. 7. 29. 전에는 같은 취지의 구 변호사법 제94조, 그 전 제82조). -/
  | attorney116
  deriving Repr, DecidableEq

/-- 재산의 종류(사실). -/
inductive Asset
  /-- 유체물: 현금, 수표, 자동차, 기계, 부동산, 마약류 등. -/
  | tangible
  /-- 저장매체에 저장된 전자기록. -/
  | record
  /-- 계좌로 송금·이체받은 돈(예금채권). -/
  | account
  /-- 가상자산 등 무형의 재산. 재산적 가치가 있는지는 `hasValue`로 따로 받는다. -/
  | virtual
  /-- 빌려 받은 돈의 원금. -/
  | loanPrincipal
  /-- 금융이익, 채무 면제, 용역처럼 물건이 아닌 이익. -/
  | benefit
  deriving Repr, DecidableEq

/-- 재산과 범죄행위의 관계(사실). -/
inductive Link
  /-- 범죄의 실행행위에 사용했다. -/
  | usedDuring
  /-- 실행의 착수 전이나 종료 후의 행위에 사용했다. -/
  | usedAround
  /-- 유죄로 인정된 그 범죄에 쓰려고 준비했으나 쓰지 못했다. -/
  | prepared
  /-- 유죄로 인정된 범죄가 아닌 다른 범죄(장차 하려던 범죄 포함)에 쓰려고 준비했다. -/
  | preparedOther
  /-- 범죄행위로 비로소 생겨났다. -/
  | generated
  /-- 범죄행위로 취득했다. -/
  | acquired
  /-- 범죄행위와 무관하게, 또는 범죄가 되지 않는 별개의 행위로 취득했다. -/
  | acquiredOtherwise
  /-- 위 물건의 대가로 취득했다. -/
  | exchanged
  /-- 범죄행위의 보수로 받았다. -/
  | reward
  /-- 범죄수익의 과실·대가, 그 보유·처분으로 얻었다. -/
  | derived
  /-- 범죄수익은닉규제법 제2조 제2호 나목이 드는 죄에 관계된 자금 또는 재산이다. -/
  | listedFund
  /-- 은닉·가장·수수 범죄(범죄수익은닉규제법 제3조·제4조)에 관계된 범죄수익등이거나 그 범죄로 얻었다. -/
  | concealed
  /-- 뇌물로 받았다. -/
  | bribeTaken
  /-- 뇌물로 제공하려 했다(약속·공여 의사표시에 그쳤다). -/
  | bribeOffered
  /-- 변호사법 제116조가 드는 죄로 받았다. -/
  | fee
  /-- 마약류관리법에 규정된 죄에 제공한 마약류·시설·장비·자금·운반수단이다. -/
  | drugItem
  /-- 마약류관리법에 규정된 죄로 인한 수익금이다. -/
  | drugProceeds
  deriving Repr, DecidableEq

/-- 소유·귀속(사실). -/
inductive Owner
  | defendant
  /-- 공범자. 기소되지 않았거나 유죄의 죄책을 지지 않는 공범자도 같다. -/
  | accomplice
  /-- 범인이 아닌 제3자. -/
  | third
  /-- 누구의 소유도 될 수 없거나 소유자가 없다. -/
  | nobody
  deriving Repr, DecidableEq

/-- 몰수·추징의 원인이 된 범죄사실에 대한 재판(사실). -/
inductive CrimeFact
  /-- 유죄로 인정되어 형을 선고했다. -/
  | convicted
  /-- 유죄이나 주형의 선고를 유예했다. -/
  | suspended
  /-- 공소시효 완성, 확정판결 등으로 면소했다. -/
  | menso
  /-- 면소했으나 실체를 심리해 범죄사실은 인정했다. -/
  | mensoFactFound
  /-- 범죄사실은 인정되나 책임이 없는 등의 이유로 무죄다. -/
  | notGuiltyFactFound
  /-- 공소사실이 인정되지 않는다. -/
  | notProven
  /-- 유죄를 선고한 이 재판의 범죄사실에 들어 있지 않다(공소가 제기되었는지는 말하지 않았다). 무죄·면소로 끝난 공소사실과
  관련된 사실이면 형법 제49조 단서가 걸리므로(92도700, 2020도960) 이 값이 아니라 위의 값들로 적는다. -/
  | notInFindings
  /-- 공소가 제기되지 않은 별개의 범죄사실이다. -/
  | uncharged
  deriving Repr, DecidableEq

/-- 그 몫이 어떻게 되었는지(사실). -/
inductive Flow
  /-- 피고인이 취득했다(혼자 받았거나 분배받았다). -/
  | toDefendant
  /-- 공범이 취득했고 피고인에게 분배되지 않았다. -/
  | toAccomplice
  /-- 받은 취지에 따라 그대로 다른 사람에게 건넸다. -/
  | passedAsIntended
  /-- 피고인이 독자적인 판단으로 사용하거나 다른 사람에게 주었다. -/
  | spentOwn
  /-- 취득하는 데 비용으로 썼다. -/
  | cost
  /-- 받은 그것을 그대로 보관하다가 준 사람에게 돌려주었다. -/
  | returnedSame
  /-- 받은 것을 소비·예금 등으로 처분한 뒤 같은 금액을 돌려주었다. -/
  | returnedEquivalent
  /-- 피고인을 거치지 않고 처음부터 제3자에게 직접 건네졌다. -/
  | neverReceived
  /-- 직원인 피고인이 주범에게서 급여로 받았다. -/
  | wageReceived
  /-- 주범인 피고인이 직원에게 급여로 주었다. -/
  | wagePaid
  deriving Repr, DecidableEq

/-- 그 재산이 지금 몰수할 수 있는 상태인지(사실). -/
inductive State
  /-- 피고인이나 공범 쪽에 현존하거나 압수되어 있다(압수물을 환가한 대가를 보관하는 경우 포함). -/
  | present
  /-- 소비·처분·예금·분실 등으로 그 재산 자체가 없다. -/
  | gone
  /-- 처음부터 물건으로 존재하지 않는 이익이다. -/
  | neverThing
  /-- 다른 취급자(소유자·최종소지인)로부터 이미 몰수되었다. -/
  | takenFromOther
  /-- 수사기관이 압수해 감정에 쓰거나 폐기했다. -/
  | destroyedByAuthority
  deriving Repr, DecidableEq

/-- 피고인이 준 쪽인지 받은 쪽인지(사실). 마약류·일반 범죄에서는 `taker`가 "취급·취득한 사람"이다. -/
inductive Side
  | taker
  | giver
  deriving Repr, DecidableEq

/-- 범죄수익은닉규제법에서 전제가 되는 범죄의 종류(사실). -/
inductive Predicate
  /-- 별표(중대범죄)에 이름이 적힌 죄다(행위 당시의 별표). -/
  | listed
  /-- 별표에 적혀 있지 않지만 법정형이 장기 3년 이상의 징역·금고다. -/
  | heavy
  /-- 별표에 없고 법정형도 장기 3년에 미치지 않는다. -/
  | neither
  deriving Repr, DecidableEq

/-- 문제된 재산을 낳은 범죄의 보호법익(사실: 법원이 범죄수익의 원인으로 든 죄). -/
inductive SourceCrime
  /-- 사기·횡령·배임 등 재산에 관한 죄. -/
  | property
  /-- 범죄단체 조직·활동의 죄. -/
  | organization
  /-- 재산에 관한 죄는 아니나 범죄수익은닉규제법 제8조 제3항이 이름을 든 죄
  (특정범죄가중법 제5조의2 제1항 제1호·제2항 제1호, 채무자회생법 제650조·제652조·제654조). -/
  | listedVictim
  /-- 그 밖의 죄. -/
  | other
  deriving Repr, DecidableEq

/-- 공범 사이의 분배(사실). -/
inductive Split
  /-- 혼자 받았다. -/
  | sole
  /-- 여럿이 받았고 피고인의 몫이 이 금액으로 밝혀졌다. -/
  | known (own : Won)
  /-- 여럿(`n`명)이 받았고 각자의 몫을 알 수 없다. -/
  | unknown (n : Nat)
  deriving Repr, DecidableEq

/-- 법원이 가액을 매긴 시점(사실). -/
inductive ValueTime
  /-- 재판(판결) 선고시. -/
  | ruling
  /-- 범행·취득 당시의 가격으로 매겼다(그 뒤 가격이 실제로 변했는지는 말하지 않는다). -/
  | crime
  /-- 재판 선고일에 가까운 날. -/
  | nearRuling
  /-- 이미 처분한 물건의 실제 처분가액으로 매겼다. -/
  | salePrice
  /-- 처분했으나 처분가액을 알 수 없어, 시가가 가장 낮았던 때. -/
  | lowestUnknownSale
  /-- 재판 선고 전의 다른 시점(몰수할 수 없게 된 때 등)의 가격으로 매겼다. -/
  | otherTime
  deriving Repr, DecidableEq

/-- 형법 제48조와 특별법의 관계(사실). -/
inductive Special
  /-- 특별법이 그 재산에 관해 몰수·추징의 성격이나 범위를 형법과 달리 정했고 그 요건도 갖췄다. -/
  | governs
  /-- 특별법의 요건은 갖추지 못했다. -/
  | unmet
  deriving Repr, DecidableEq

/-- 피고인 한 사람과 재산 한 몫의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다. -/
structure World where
  /-- 근거 조항. -/
  basis : Basis
  /-- 범죄행위의 날(여러 날이면 문제된 재산을 얻은 행위의 날). `link`가 `concealed`이면 은닉·수수 행위의 날이다
  (법률 제6517호 부칙 제2항: 시행 전에 생긴 범죄수익이라도 시행 후의 은닉·수수에 적용). 판결문에 없으면 `none`. -/
  crimeDate : Option Date
  asset : Option Asset
  link : Option Link
  /-- 뇌물로 제공하려 한 금품이나 몰수할 물건이 특정되었는지. -/
  specified : Option Bool
  /-- 소유자. 이미 처분했으면 처분하기 전의 소유자다. -/
  owner : Option Owner
  /-- 제3자가 범죄 후 사정을 알면서 취득했는지. -/
  thirdKnew : Option Bool
  crimeFact : Option CrimeFact
  state : Option State
  side : Option Side
  flow : Option Flow
  /-- 제3자가 직접 받은 것(`neverReceived`)을 피고인이 나중에 그 제3자로부터 건네받아 보유하게 되었는지. -/
  laterHeld : Option Bool
  /-- 경제적 가치를 디지털로 표상하여 전자적으로 이전·저장·거래할 수 있는 가상자산인지(가상자산의 성질에 관한 사실). -/
  tradableToken : Option Bool
  /-- 피고인이 그 마약류를 취급한 범위에 이 몫이 든다. -/
  handled : Option Bool
  /-- 이 몫은 이미 가액을 추징한 바로 그 마약류를 다시 취급한 것이다. -/
  sameItemAgain : Option Bool
  /-- 추징할 금액(범죄수익)을 특정할 수 있는지. `some false`는 법원이 특정할 수 없다고 인정한 것이다. -/
  quantifiable : Option Bool
  predicate : Option Predicate
  sourceCrime : Option SourceCrime
  /-- 범죄의 피해자로부터 취득한 재산이거나 그 재산의 보유·처분으로 얻은 재산인지. -/
  fromVictim : Option Bool
  special : Option Special
  /-- 받은 금액 전체(공범이 함께 받은 것 포함). -/
  total : Option Won
  /-- `total` 가운데 받은 취지에 따라 그대로 건넨 금액. -/
  passed : Option Won
  split : Option Split
  /-- 원심(또는 이 법원)이 이 피고인에게 추징을 명한 금액. -/
  ordered : Option Won
  valuedAt : Option ValueTime
  /-- 주형의 선고를 유예했는지. -/
  mainSuspended : Option Bool
  -- 평가적 원시 술어
  /-- [평가] 실행행위 전후의 사용이 범죄행위의 수행에 실질적으로 기여했다. -/
  contributed : Prop
  /-- [평가] 형법 제48조에서 피고인이 스스로 취득하지 않은 몫도 피고인으로부터 추징한다. -/
  attributed48 : Prop
  /-- [평가] 형법 제48조에서 공범이 함께 얻은 가액 가운데 이 금액이 피고인의 몫이다. -/
  share48 : Won → Prop
  /-- [평가] 급여로 받은 몫이 범죄수익의 분배이거나 범죄행위의 보수여서 직원에게 귀속된 범죄수익이다. -/
  wageIsProceeds : Prop
  /-- [평가] 제3자 소유의 마약류·자금 등도 마약류관리법 제67조로 몰수한다. -/
  third67 : Prop
  /-- [평가] 범죄수익은닉규제법에서, 받은 그대로 돌려준 사람으로부터도 추징한다. 어느 쪽인지 조문에 없다. -/
  returnedStill : Prop
  /-- [평가] 재산의 성질·사용 상황 등에 비추어 몰수하는 것이 적절하지 않다(범죄수익은닉규제법 제10조 제1항). -/
  inappropriate : Prop
  /-- [평가] 유죄는 아니지만 형법 제49조 단서에 따라 몰수·추징만 선고할 수 있는 경우다. -/
  standaloneFits : Prop
  /-- [평가] 실체판단 없이 면소하면서도 몰수·추징만 선고할 수 있는 예외 사정이 있다(2007도4556은 "원칙적으로" 할 수 없다고만 했다). -/
  mensoSpecial : Prop
  /-- [평가] 재판 선고시의 가격을 기준으로 하지 않을 다른 특별한 사정이 있다(2008도6944, 2020도2883). -/
  timeSpecial : Prop
  /-- [평가] 그런 특별한 사정이 있는 사건에서 실제로 쓴 산정 시점이 옳다. -/
  specialTimeFits : Prop
  /-- [평가] 제3자의 취득이 범죄수익은닉규제법 제4조 단서(법령상 의무 이행 등)에 해당한다. -/
  section4Proviso : Prop
  /-- [평가] 처분가액으로 매긴 것이 옳다. -/
  salePriceFits : Prop
  /-- [평가] 받은 취지에 따라 다른 사람에게 넘긴 것이 없다. -/
  nothingPassed : Prop
  /-- [평가] 마약류 범죄의 수익금을 공범이 나누었어도 각자에게서 전액을 추징한다. -/
  proceedsWhole : Prop
  /-- [평가] 행위일을 판결문이 적지 않았으나 장기 3년 이상 기준이 적용되는 범죄다. -/
  heavyApplies : Prop
  /-- [평가] 물건도 예금도 아닌 재산(가상자산, 이익)에 재산적 가치가 인정된다. -/
  hasValue : Prop
  /-- [평가] 몰수가 비례의 원칙에 어긋난다. -/
  disproportionate : Prop

/-! ## 시행일 -/

/-- 근거 조항의 시행일.
* 형법 제48조·제134조: 1953. 10. 3. (법률 제293호)
* 마약류관리법 제67조: 2000. 7. 1. (법률 제6146호 부칙 제1조)
* 범죄수익은닉규제법: 법률 제6517호(2001. 9. 27. 공포) 부칙 제1항 "공포후 2월이 경과한 날" → 2001. 11. 28.
* 변호사법 제116조: 법률 제6207호(2000. 1. 28. 공포) 부칙 제1조 "공포후 6월이 경과한 날" → 2000. 7. 29.
  그 전의 행위에는 부칙 제4조에 따라 종전 규정(구 제94조, 그 전 제82조)을 쓴다. 판결문 인용으로 보면 필요적
  몰수·추징이라는 점이 같아 시행일로 막지 않는다. 구 조문의 원문은 보지 못했다. -/
def Basis.start : Basis → Date
  | .code48 => 19531003
  | .bribe134 => 19531003
  | .drug67 => 20000701
  | .poca => 20011128
  | .attorney116 => 0

/-- 행위 당시 근거 조항이 시행되고 있었다. 판결문 어디에도 행위일이 없으면 시기를 묻지 않는다. -/
def InForce (w : World) : Prop :=
  match w.crimeDate with
  | some d => w.basis.start ≤ d
  | none => True

/-! ## 필요적·임의적 -/

/-- 법원이 반드시 몰수·추징해야 한다. 형법 제134조, 마약류관리법 제67조, 변호사법 제116조는 "몰수한다",
"추징한다"고 적는다. -/
def Mandatory (w : World) : Prop :=
  w.basis = .bribe134 ∨ w.basis = .drug67 ∨ w.basis = .attorney116

/-- 몰수·추징 여부가 법원의 재량이다. 형법 제48조 제1항, 범죄수익은닉규제법 제8조 제1항·제10조 제1항은 "할 수 있다"고 적는다.
[법리] 형법 제48조 제2항은 "추징한다"고 적지만 제1항의 몰수가 재량이므로 그에 갈음하는 추징도 재량이다(2000도515). -/
def Discretionary (w : World) : Prop :=
  w.basis = .code48 ∨ w.basis = .poca

/-! ## 대상 -/

/-- 물건이다.
[법리] 형법 제48조의 물건은 민법 제98조의 물건, 곧 유체물과 관리할 수 있는 자연력이다. 무형의
재산은 물건이 아니고(2021도7168), 계좌로 송금받은 돈도 물건이 아니다([법리 account_not_thing] 2020도2154). [법리] 저장매체에 든 전자기록은 물건으로 몰수할 수 있다(2017도5905). -/
def IsThing (w : World) : Prop :=
  w.asset = some .tangible ∨ w.asset = some .record

/-- 형법 제48조 제1항 제1호: 범죄행위에 제공했거나 제공하려고 했다.
[법리] 착수 전이나 종료 후의 행위에 쓴 물건도 범죄의 수행에 실질적으로 기여했으면 든다(2006도4075).
[법리] 제공하려고 한 물건은 유죄로 인정되는 바로 그 범죄에 쓰려던 것이어야 한다(2007도10034). -/
def Provided (w : World) : Prop :=
  w.link = some .usedDuring ∨ (w.link = some .usedAround ∧ w.contributed) ∨ w.link = some .prepared

/-- 형법 제48조 제1항 제2호·제3호: 범죄행위로 생겼거나 취득한 물건, 제1호·제2호의 대가로 취득한 물건.
보수·뇌물·청탁 금품·마약 수익금으로 받은 물건도 범죄행위로 취득한 물건이다. -/
def Obtained (w : World) : Prop :=
  w.link = some .generated ∨ w.link = some .acquired ∨ w.link = some .exchanged ∨ w.link = some .reward ∨
  w.link = some .bribeTaken ∨ w.link = some .fee ∨ w.link = some .drugProceeds

/-- 별표의 죄이거나, 2022. 1. 4. 이후의 행위로 법정형이 장기 3년 이상이다.
범죄수익은닉규제법 제2조 제1호. 장기 3년 기준은 2022. 1. 4. 시행 법률 제18672호가 넣었고 부칙 제2조에 따라
시행 후 발생한 범죄행위부터 적용한다. 규칙은 시행일(공포일) 당일의 행위도 넣고 있으나, 당일을 새 법으로 볼지는
사람이 정할 일로 남겨 둔다(`docs/confisc48/ledger_gaps.txt`). -/
def MajorCrime (w : World) : Prop :=
  match w.predicate with
  | some .listed => True
  | some .heavy =>
    (match w.crimeDate with
     | some d => 20220104 ≤ d
     | none => w.heavyApplies)
  | some .neither => False
  | none => False

/-- 범죄수익은닉규제법의 재산이다. 유체물에 한하지 않는다.
[법리 intangible] 재산적 가치가 인정되면 무형재산도 든다(2018도3619). 재산의 종류를 판결문에서 옮기지 못했으면 서지 않는다.
[법리 token_value] 경제적 가치를 디지털로 표상하여 전자적으로 이전·저장·거래할 수 있는 가상자산은 재산상 이익이므로(2021도9855)
재산적 가치가 있는지를 따로 판단받지 않는다(`tradableToken`). 그 밖의 무형재산은 `hasValue`를 판단으로 받는다. -/
def PocaProperty (w : World) : Prop :=
  ∃ a, w.asset = some a ∧
    (a = .virtual ∨ a = .benefit → w.hasValue ∨ (a = .virtual ∧ w.tradableToken = some true))

/-- 범죄수익은닉규제법 제8조 제1항 각 호의 재산(`PocaProperty`)이다.
[법리 acquired_included] 범죄행위에 의하여 생긴 재산에는 그 범죄행위로 취득한 재산도 든다(2004도5652).
제2조 제2호 나목의 죄에 관계된 자금·재산과 제3호·제4호의 은닉·수수 범죄에 관계된 재산은 중대범죄를 다시 묻지 않는다.
제2조 제1호의 "재산상의 부정한 이익을 취득할 목적"은 따로 요건으로 두지 않았다(한계). -/
def PocaObject (w : World) : Prop :=
  PocaProperty w ∧ ((MajorCrime w ∧ (w.link = some .generated ∨ w.link = some .acquired ∨ w.link = some .reward ∨
    w.link = some .derived ∨ w.link = some .exchanged ∨ w.link = some .bribeTaken ∨ w.link = some .fee ∨
    w.link = some .drugProceeds)) ∨ w.link = some .listedFund ∨ w.link = some .concealed)

/-- 빌려 받은 돈의 원금이 아니다.
[법리 loan_interest] 이자와 반환의 약정 없이 금품을 빌려 받은 것이 이익이면 몰수·추징의 대상은 원금이 아니라 금융이익 상당액이다
(2001도1570, 2014도1547). -/
def NotPrincipal (w : World) : Prop :=
  ∃ a, w.asset = some a ∧ a ≠ .loanPrincipal

/-- 근거 조항이 정한 몰수·추징의 대상이다.
[법리] 뇌물로 제공하려 한 금품은 특정된 것이어야 한다(96도221). 형법 제48조의 물건도 특정되지 않으면 몰수도
추징도 할 수 없다(2025도4876). -/
def ObjectOk (w : World) : Prop :=
  match w.basis with
  | .code48 => IsThing w ∧ w.specified = some true ∧ (Provided w ∨ Obtained w)
  | .bribe134 => NotPrincipal w ∧
      (w.link = some .bribeTaken ∨ (w.link = some .bribeOffered ∧ w.specified = some true))
  | .drug67 => w.link = some .drugItem ∨ w.link = some .drugProceeds
  | .poca => PocaObject w
  | .attorney116 => NotPrincipal w ∧ w.link = some .fee

/-! ## 소유·귀속: 형법 제48조 제1항, 범죄수익은닉규제법 제9조 제1항 -/

/-- 범인 외의 자의 것이 아니거나, 제3자가 범죄 후 사정을 알면서 취득했다.
[법리] 범인에는 공범자가 들고, 그 공범자가 기소되었거나 유죄여야 하는 것은 아니다(2006도5586). -/
def OwnerOk (w : World) : Prop :=
  w.owner = some .defendant ∨ w.owner = some .accomplice ∨ w.owner = some .nobody ∨
  (w.owner = some .third ∧ ((w.thirdKnew = some true ∧ (w.basis = .poca → ¬ w.section4Proviso)) ∨ (w.basis = .drug67 ∧ w.third67)))

/-! ## 부가성: 형법 제49조 -/

/-- 몰수·추징의 원인 사실이 이 재판에서 다룰 수 있는 것이다.
본문: 유죄의 형에 붙인다. 단서: 유죄의 재판을 하지 않을 때에도 요건이 있으면 몰수만 할 수 있다(추징도 같다: 92도700).
* [법리] 주형의 선고를 유예하는 경우가 단서에 든다(73도1133).
* [법리 adjunct_no_guilt] 공소시효가 완성되어 유죄를 선고할 수 없으면 할 수 없다(92도700). 실체판단에 들어가지 않은 면소도
  "원칙적으로" 같다(2007도4556). 그 말이 남긴 예외 사정은 `mensoSpecial`로 드러낸다.
  실체를 심리해 범죄사실을 인정한 면소와 책임이 없는 무죄는 `standaloneFits`로 받는다. 공소사실이 인정되지 않는 경우(`notProven`)도 막는다.
* [법리 adjunct_not_found] 법원이 (유죄로 인정한) 범죄사실에서 인정하지 않은 사실로는 할 수 없다(2009도4391, 2016도16170).
* [법리 adjunct_uncharged] 공소가 제기되지 않은 별개의 범죄사실로는 할 수 없다(92도700, 2009도11732). -/
def NexusOk (w : World) : Prop :=
  w.crimeFact = some .convicted ∨ w.crimeFact = some .suspended ∨
  ((w.crimeFact = some .mensoFactFound ∨ w.crimeFact = some .notGuiltyFactFound) ∧ w.standaloneFits) ∨
  (w.crimeFact = some .menso ∧ w.mensoSpecial)

/-! ## 범죄피해재산: 범죄수익은닉규제법 제8조 제3항, 제10조 제2항 -/

/-- 재산에 관한 죄로 그 피해자로부터 취득한 재산이다.
[법리] 재산에 관한 죄와 별개의 법익을 침해하는 범죄(범죄단체 조직·활동, 정보훼손 등)로도 생긴 재산이면, 피해자로부터
취득했더라도 막히지 않는다(2017도8600, 2025도6485, 2024도4234). 그런 재산은 `sourceCrime`에 그 별개의 죄를 적는다. -/
def VictimBar (w : World) : Prop :=
  w.basis = .poca ∧ w.fromVictim = some true ∧
  (w.sourceCrime = some .property ∨ w.sourceCrime = some .listedVictim)

/-! ## 형법 제48조와 특별법 -/

/-- [법리] 특별법이 몰수·추징의 성격이나 범위를 형법과 달리 정하면 형법 제48조는 적용되지 않는다. 다만 특별법의
요건을 갖추지 못했고 형법 제48조의 요건을 갖췄으면 형법으로 할 수 있다(2018도8194). -/
def SpecialExcludes (w : World) : Prop :=
  w.basis = .code48 ∧ w.special = some .governs

/-! ## 몰수 -/

/-- 몰수할 수 있다(필요적이면 몰수해야 한다). 비례의 원칙은 여기에 넣지 않는다(`ProportionBar`). -/
def Confiscable (w : World) : Prop :=
  InForce w ∧ ObjectOk w ∧ OwnerOk w ∧ NexusOk w ∧ w.state = some .present ∧
  ¬ VictimBar w ∧ ¬ SpecialExcludes w

/-- [법리] 임의적 몰수는 비례의 원칙에 따른 제한을 받는다(2021도5723). -/
def ProportionBar (w : World) : Prop := Discretionary w ∧ w.disproportionate

/-! ## 추징 -/

/-- 몰수할 수 없다: 그 재산 자체가 없거나 처음부터 물건이 아니다. 범죄수익은닉규제법 제10조 제1항은 몰수하는 것이
적절하지 않은 때도 든다.
[법리] 받은 돈을 예금하거나 소비한 뒤 같은 금액을 돌려준 것은 그것을 돌려준 것이 아니므로 몰수할 수 없는 때다(69도2461).
다른 취급자로부터 이미 몰수되었거나 수사기관이 압수해 폐기한 것은 추징할 "몰수할 수 없는 때"가 아니다
([법리 drug_taken_from_other] 2009도2819, [법리 drug_destroyed] 2025도6739).
형법 제134조 후단, 마약류관리법 제67조 단서, 변호사법 제116조 후단이 모두 "몰수할 수 없는 때"에 추징하게 한다. -/
def CannotConfiscate (w : World) : Prop :=
  w.state = some .gone ∨ w.state = some .neverThing ∨ (w.basis = .poca ∧ w.inappropriate)

/-- 추징의 성질이 징벌적이다. [법리] 마약류관리법 제67조의 추징은 이익을 빼앗는 데 그치지 않는 징벌적 처분이라
이득이 없어도 취급한 범위에서 가액 전부를 추징한다(2006도9314). -/
def Punitive (w : World) : Prop := w.basis = .drug67

/-- 부정한 이익을 빼앗는 추징: 형법 제134조, 변호사법 제116조, 범죄수익은닉규제법 제10조.
[법리] 여럿이 함께 받아 나누었으면 각자 실제로 분배받은 것만 추징한다(93도2056, 98도4374, 2007도635). -/
def Recovery (w : World) : Prop :=
  w.basis = .bribe134 ∨ w.basis = .attorney116 ∨ w.basis = .poca

/-- 받은 쪽에게 그 몫이 귀속되었다.
* 비용으로 쓴 몫도 귀속된다. [법리] 받는 데 지출한 부수적 비용은 빼지 않는다(99도1638, 뇌물 사건).
* 독자적인 판단으로 쓴 몫도 귀속된다. [법리] (99도963) 뇌물을 받은 사람이 써 버린 몫도 같다([법리 spent_bribe] 2011도9585).
* 써 버린 뒤 같은 금액을 돌려준 것은 뇌물 그 자체를 돌려준 것이 아니어서 귀속이 그대로다([법리 returned_equivalent] 69도2461, 98도3584).
* 공범에게 분배된 몫은 그 공범의 것이다([법리 share_bribe] 93도2056, [법리 share_attorney] 98도4374, [법리 share_poca] 2007도635).
* 받은 취지에 따라 그대로 건넨 몫은 귀속되지 않는다. [법리] (2002도1283)
* 그대로 돌려준 뇌물은 받은 쪽에 귀속되지 않는다. [법리 returned_same] 준 사람으로부터 몰수·추징한다(83도2783).
  뇌물 사건의 법리다. 변호사법에서는 의뢰인에게 돌려주었어도 추징한다([법리] 87도1051, 원물 반환인지는 구분하지 않았다).
  범죄수익은닉규제법은 정한 것이 없어 `returnedStill`로 받는다.
* 급여는 직원에게 귀속된 범죄수익이면(`wageIsProceeds`) 직원의 몫이고, 단순한 비용이면 주범의 몫에서 빼지 않는다.
* 피고인을 거치지 않고 제3자가 직접 받은 몫은, 피고인이 나중에 그 제3자로부터 건네받아 보유한 때(`laterHeld`)가 아니면
  귀속되지 않는다. [법리 never_received] (98도4313) -/
def TakerKeeps (w : World) : Prop :=
  match w.flow with
  | some .toDefendant => True
  | some .spentOwn => True
  | some .cost => True
  | some .returnedEquivalent => True
  | some .wageReceived => w.wageIsProceeds
  | some .wagePaid => ¬ w.wageIsProceeds
  | some .toAccomplice => False
  | some .passedAsIntended => False
  | some .returnedSame => w.basis = .attorney116 ∨ (w.basis = .poca ∧ w.returnedStill)
  | some .neverReceived => w.laterHeld = some true
  | none => False

/-- 피고인이 스스로 취득한 몫이다. 취득한 뒤 쓰거나, 취득하는 데 비용을 들였거나, 처분한 뒤 같은 금액을 돌려주었어도 같다. -/
def OwnGain (w : World) : Prop :=
  w.flow = some .toDefendant ∨ w.flow = some .spentOwn ∨ w.flow = some .cost ∨ w.flow = some .returnedEquivalent

/-- 그 몫을 이 피고인으로부터 추징할 근거가 있다.
형법 제48조에서도 취득한 뒤 처분한 몫과 취득의 대가로 치른 몫은 피고인의 것이다. [법리] (2003도4293) 처분한 뒤 같은 금액을
돌려준 몫(`returnedEquivalent`)을 형법 제48조에서 정면으로 말한 판결은 찾지 못했고, 뇌물의 법리(69도2461)를 넓힌 것이다.
준 사람은 형법 제134조에서만 대상이다: 제공하려 한 금품이거나, 준 것을 그대로 돌려받았을 때. -/
def Attributed (w : World) : Prop :=
  match w.basis with
  | .drug67 => (w.link = some .drugItem ∧ w.handled = some true) ∨
      (w.link = some .drugProceeds ∧ (OwnGain w ∨ w.proceedsWhole))
  | .code48 => OwnGain w ∨ w.attributed48
  | _ =>
    (match w.side with
     | some .taker => TakerKeeps w
     | some .giver => w.basis = .bribe134 ∧ (w.flow = some .returnedSame ∨ w.link = some .bribeOffered)
     | none => False)

/-- 추징할 수 있다(필요적이면 추징해야 한다).
* 형법 제48조의 추징은 몰수할 수 있었던 물건에 갈음하므로 처분 전의 소유도 본다(`OwnerOk`).
* [법리] 추징할 범죄수익을 특정할 수 없으면 추징할 수 없다(2007도2451).
* [법리] 같은 마약류를 거듭 취급했어도 가액은 한 번만 추징한다(2000도546은 구 향정신성의약품관리법).
  `sameItemAgain`은 마약류관리법에서 마약류 자체에만 묻는다. 마약류의 가액과 수익금은 각각 추징할 수 있다
  ([법리] 2025도6739). -/
def Collectible (w : World) : Prop :=
  InForce w ∧ (ObjectOk w ∧ (w.basis = .code48 → OwnerOk w)) ∧ NexusOk w ∧ CannotConfiscate w ∧ Attributed w ∧
  w.quantifiable = some true ∧ (w.basis = .drug67 → w.link = some .drugProceeds ∨ w.sameItemAgain = some false) ∧
  ¬ VictimBar w ∧ ¬ SpecialExcludes w

/-! ## 추징액 -/

/-- 받은 금액 `t`에서 받은 취지에 따라 건넨 금액을 뺀 것이 `x`다. 건넨 금액을 말하지 않았으면 0으로 보지 않고
`nothingPassed` 판단이 있어야 한다. -/
def Net (w : World) (t x : Won) : Prop :=
  (∃ p, w.passed = some p ∧ x = t - p) ∨ (w.passed = none ∧ w.nothingPassed ∧ x = t)

/-- 이 피고인으로부터 추징할 금액이 `a`다. `total`에서 받은 취지에 따라 건넨 금액을 빼고 나눈다.
* 징벌적 추징은 나누지 않고 가액 전부를 각자에게서 추징한다. [법리 punitive_drug] (2006도9314) 그 법리는 마약류의 가액에 관한
  것이라, 공범이 나눈 수익금 전액을 추징하려면 `proceedsWhole`을 받는다. 그 판단이 아니고 피고인의 몫이 밝혀졌으면 그 몫이다
  (수익금을 나눈 사건을 정면으로 다룬 판결은 찾지 못한 해석이다). 몫을 모르는 수익금의 금액은 정하지 않았다(한계).
* 이익을 빼앗는 추징은 혼자 받았으면 전부, 나누었으면 분배받은 금액이다. [법리 share_bribe] (형법 제134조: 93도2056),
  [법리 share_attorney] (변호사법: 98도4374), [법리 share_poca] (범죄수익은닉규제법: 2007도635)
* [법리] 각자의 몫을 알 수 없으면 똑같이 나눈다(73도1963, 2007도170). 원 미만은 버린다. -/
def DueAmount (w : World) (a : Won) : Prop :=
  ∃ t, w.total = some t ∧
  (match w.basis, w.split with
   | .drug67, _ => (a = t ∧ (w.link = some .drugProceeds → w.split = some .sole ∨ w.proceedsWhole)) ∨
       (w.link = some .drugProceeds ∧ ¬ w.proceedsWhole ∧ w.split = some (.known a))
   | _, some .sole => Net w t a
   | .code48, _ => w.share48 a
   | _, some (.known own) => a = own
   | _, some (.unknown n) => 0 < n ∧ ∃ x, Net w t x ∧ a * (n : Int) ≤ x ∧ x < (a + 1) * (n : Int)
   | _, none => False)

/-- 명한 추징액이 규칙이 정한 금액과 맞는다. 필요적 추징이면 같아야 하고, 임의적 추징이면 넘지 않으면 된다
(형법 제48조 제1항 "전부 또는 일부", 범죄수익은닉규제법 제10조 "추징할 수 있다"에서 끌어낸 해석이다). -/
def AmountMatches (w : World) : Prop :=
  ∃ a d, w.ordered = some a ∧ DueAmount w d ∧ (a = d ∨ (Discretionary w ∧ 0 ≤ a ∧ a ≤ d))

/-- 명한 추징이 옳다: 추징의 요건을 갖췄고 금액도 맞는다. -/
def AmountRight (w : World) : Prop := Collectible w ∧ AmountMatches w

theorem not_right_of_mismatch (w : World) (h : ¬ AmountMatches w) : ¬ AmountRight w := fun c => h c.2

/-! ## 가액 산정의 시점 -/

/-- 가액을 옳은 시점으로 매겼다.
[법리 value_at_ruling] 추징은 몰수에 갈음하므로 범인이 그 물건을 가지고 있다가 몰수의 선고를 받았더라면 잃었을 이득, 곧
재판 선고시의 가격이 기준이다(91도352). [법리 value_near_ruling] 선고일에 가까운 날의 가격(환율)도 된다(91도352, 2020도2883).
뒤의 판결은 "다른 특별한 사정이 없는 한"이라는 말을 붙였다(2008도6944, 2020도2883). 그 사정은 `timeSpecial`로 드러내고, 그런 사정이
있는 사건에서는 쓴 시점이 옳은지를 판단(`specialTimeFits`)으로 받는다. [법리 value_lowest] 이미 처분했고 처분가액을 정확히 알 수 없으면 가장 낮은 때의
시가로 해도 된다(2003도4293). -/
def TimeRight (w : World) : Prop :=
  (¬ w.timeSpecial ∧ (w.valuedAt = some .ruling ∨ w.valuedAt = some .nearRuling)) ∨
  w.valuedAt = some .lowestUnknownSale ∨ (w.valuedAt = some .salePrice ∧ w.salePriceFits) ∨
  (w.timeSpecial ∧ w.specialTimeFits)

/-! ## 선고유예 -/

/-- 몰수·추징의 선고를 유예할 수 있다. [법리 suspend_with_main] 부가형이므로 주형의 선고를 유예할 때에만 함께 유예할 수 있다(78도3098).
형법 제59조 제2항. -/
def SuspensionOk (w : World) : Prop := w.mainSuspended = some true

/-! ## 규칙에 관한 일반 정리 -/

theorem not_confiscable_of_nexus (w : World) (h : ¬ NexusOk w) : ¬ Confiscable w :=
  fun c => h c.2.2.2.1

theorem not_confiscable_of_object (w : World) (h : ¬ ObjectOk w) : ¬ Confiscable w :=
  fun c => h c.2.1

theorem not_confiscable_of_owner (w : World) (h : ¬ OwnerOk w) : ¬ Confiscable w :=
  fun c => h c.2.2.1

theorem not_collectible_of_nexus (w : World) (h : ¬ NexusOk w) : ¬ Collectible w :=
  fun c => h c.2.2.1

theorem not_collectible_of_object (w : World) (h : ¬ ObjectOk w) : ¬ Collectible w :=
  fun c => h c.2.1.1

theorem not_collectible_of_state (w : World) (h : ¬ CannotConfiscate w) : ¬ Collectible w :=
  fun c => h c.2.2.2.1

theorem not_collectible_of_attribution (w : World) (h : ¬ Attributed w) : ¬ Collectible w :=
  fun c => h c.2.2.2.2.1

theorem not_collectible_of_amount (w : World) (h : w.quantifiable = some false) : ¬ Collectible w :=
  fun c => by have := c.2.2.2.2.2.1; simp [h] at this

theorem not_collectible_of_victim (w : World) (h : VictimBar w) : ¬ Collectible w :=
  fun c => c.2.2.2.2.2.2.2.1 h

/-- 물건이 아니면 형법 제48조로는 몰수도 추징도 할 수 없다(2021도7168). -/
theorem not_object48_of_asset (w : World) {a : Asset} (hb : w.basis = .code48) (ha : w.asset = some a)
    (h1 : a ≠ .tangible) (h2 : a ≠ .record) : ¬ ObjectOk w := by
  simp only [ObjectOk, hb, IsThing, ha]
  rintro ⟨h | h, _⟩ <;> cases h
  · exact h1 rfl
  · exact h2 rfl

theorem net_unique {w : World} {t x y : Won} (hx : Net w t x) (hy : Net w t y) : x = y := by
  rcases hx with ⟨p, hp, rfl⟩ | ⟨hp, _, rfl⟩ <;> rcases hy with ⟨q, hq, rfl⟩ | ⟨hq, _, rfl⟩ <;> simp_all

/-- 추징할 금액은 하나뿐이다(형법 제48조에서 공범이 나눈 경우는 빼고). -/
theorem due_unique (w : World) {a b : Won} (hb : w.basis ≠ .code48) (ha : DueAmount w a) (hc : DueAmount w b) :
    a = b := by
  obtain ⟨t, ht, ha⟩ := ha
  obtain ⟨t', ht', hc⟩ := hc
  rw [ht] at ht'; cases ht'
  by_cases hD : w.basis = .drug67
  · simp only [hD] at ha hc
    rcases ha with ⟨rfl, ha⟩ | ⟨la, pa, sa⟩ <;> rcases hc with ⟨rfl, hc⟩ | ⟨lc, pc, sc⟩
    · rfl
    · rcases ha lc with h | h
      · rw [h] at sc; cases sc
      · exact absurd h pc
    · rcases hc la with h | h
      · rw [h] at sa; cases sa
      · exact absurd h pa
    · rw [sa] at sc; cases sc; rfl
  cases hB : w.basis <;> cases hS : w.split with
  | none => simp_all
  | some s =>
    cases s with
    | sole =>
      simp only [hB, hS] at ha hc
      first
        | exact absurd hB hb
        | exact absurd hB hD
        | exact net_unique ha hc
    | known own => simp_all
    | unknown n =>
      simp only [hB, hS] at ha hc
      first
        | exact absurd hB hb
        | exact absurd hB hD
        | (obtain ⟨hn, x, hx, h1, h2⟩ := ha
           obtain ⟨_, y, hy, h3, h4⟩ := hc
           cases net_unique hx hy
           have hn' : (0 : Int) ≤ (n : Int) := by omega
           have e1 : a < b + 1 := Int.lt_of_mul_lt_mul_right (Int.lt_of_le_of_lt h1 h4) hn'
           have e2 : b < a + 1 := Int.lt_of_mul_lt_mul_right (Int.lt_of_le_of_lt h3 h2) hn'
           exact Int.le_antisymm (Int.lt_add_one_iff.mp e1) (Int.lt_add_one_iff.mp e2))

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  basis := .code48
  crimeDate := none
  asset := none
  link := none
  specified := none
  owner := none
  thirdKnew := none
  crimeFact := none
  state := none
  side := none
  flow := none
  laterHeld := none
  tradableToken := none
  handled := none
  sameItemAgain := none
  quantifiable := none
  predicate := none
  sourceCrime := none
  fromVictim := none
  special := none
  total := none
  passed := none
  split := none
  ordered := none
  valuedAt := none
  mainSuspended := none
  contributed := False
  attributed48 := False
  share48 := fun _ => False
  wageIsProceeds := False
  third67 := False
  returnedStill := False
  inappropriate := False
  standaloneFits := False
  mensoSpecial := False
  timeSpecial := False
  specialTimeFits := False
  section4Proviso := False
  salePriceFits := False
  nothingPassed := False
  proceedsWhole := False
  heavyApplies := False
  hasValue := False
  disproportionate := False

/-! ## 날짜 경계와 반례 -/

section Checks

/-- 범죄수익은닉규제법: 별표에 없는 장기 3년 이상의 죄로 취득한 재산. 날짜만 바꾼다. -/
private def heavyOn (d : Date) : World :=
  { World.base with basis := .poca, crimeDate := some d, asset := some .tangible, predicate := some .heavy, link := some .acquired }

/-- 2022. 1. 4.의 행위는 들고 2022. 1. 3.의 행위는 들지 않는다. -/
example : ObjectOk (heavyOn 20220104) := by simp [ObjectOk, PocaObject, PocaProperty, MajorCrime, heavyOn]
example : ¬ ObjectOk (heavyOn 20220103) := by simp [ObjectOk, PocaObject, MajorCrime, heavyOn]

/-- 행위일을 모르면 어느 쪽도 정해지지 않는다(규칙이 침묵을 부정으로 읽지 않는다). -/
example : ∃ w v : World, w.crimeDate = none ∧ v.crimeDate = none ∧ w.predicate = some .heavy ∧
    v.predicate = some .heavy ∧ MajorCrime w ∧ ¬ MajorCrime v :=
  ⟨{ World.base with predicate := some .heavy, heavyApplies := True },
   { World.base with predicate := some .heavy }, by simp [MajorCrime, World.base]⟩

/-- 시행일의 경계. -/
example : InForce { World.base with basis := .drug67, crimeDate := some 20000701 } := by
  simp [InForce, Basis.start]
example : ¬ InForce { World.base with basis := .drug67, crimeDate := some 20000630 } := by
  simp [InForce, Basis.start]
example : InForce { World.base with basis := .poca, crimeDate := some 20011128 } := by
  simp [InForce, Basis.start]
example : ¬ InForce { World.base with basis := .poca, crimeDate := some 20011127 } := by
  simp [InForce, Basis.start]

/-- 뇌물을 소비한 뒤 같은 금액을 돌려준 사람. -/
private def spentThenRepaid : World :=
  { World.base with
      basis := .bribe134
      asset := some .tangible
      link := some .bribeTaken
      crimeFact := some .convicted
      state := some .gone
      side := some .taker
      flow := some .returnedEquivalent
      quantifiable := some true }

/-- 같은 금액을 돌려준 사람은 추징을 면하지 못하고, 받은 것을 그대로 돌려준 사람은 면한다. -/
example : Collectible spentThenRepaid := by
  simp [Collectible, spentThenRepaid, World.base, InForce, ObjectOk, NotPrincipal, NexusOk, CannotConfiscate,
    Attributed, TakerKeeps, VictimBar, SpecialExcludes]
example : ¬ Collectible { spentThenRepaid with flow := some .returnedSame } := by
  simp [Collectible, spentThenRepaid, World.base, Attributed, TakerKeeps]

/-- 범죄행위로 취득한 물건을 피고인이 처분해 써 버렸다(형법 제48조). 전에는 `toDefendant`만 보아 이 몫을 추징할 수 없다고 나왔다. -/
private def spent48 : World :=
  { World.base with
      asset := some .tangible
      link := some .acquired
      specified := some true
      owner := some .defendant
      crimeFact := some .convicted
      state := some .gone
      flow := some .spentOwn
      quantifiable := some true }
example : Collectible spent48 := by
  simp [Collectible, spent48, World.base, InForce, ObjectOk, IsThing, Obtained, OwnerOk, NexusOk, CannotConfiscate,
    Attributed, OwnGain, VictimBar, SpecialExcludes]
example : Collectible { spent48 with flow := some .cost } := by
  simp [Collectible, spent48, World.base, InForce, ObjectOk, IsThing, Obtained, OwnerOk, NexusOk, CannotConfiscate,
    Attributed, OwnGain, VictimBar, SpecialExcludes]
example : Collectible { spent48 with flow := some .returnedEquivalent } := by
  simp [Collectible, spent48, World.base, InForce, ObjectOk, IsThing, Obtained, OwnerOk, NexusOk, CannotConfiscate,
    Attributed, OwnGain, VictimBar, SpecialExcludes]
/-- 공범이 가져가 피고인이 취득하지 않은 몫은 그대로 `attributed48` 판단이 있어야 한다. -/
example : ¬ Collectible { spent48 with flow := some .toAccomplice } := by
  simp [Collectible, spent48, World.base, Attributed, OwnGain]

/-- 계좌로 받은 돈은 형법 제48조로는 안 되지만 범죄수익은닉규제법으로는 된다. -/
example : ¬ ObjectOk { World.base with asset := some .account, link := some .acquired } := by
  simp [ObjectOk, IsThing, World.base]
example : ObjectOk { World.base with
      basis := .poca
      predicate := some .listed
      asset := some .account
      link := some .acquired } := by
  simp [ObjectOk, PocaObject, PocaProperty, MajorCrime]

/-- 범죄로 취득해 압수된 무형의 재산. 재산적 가치가 인정되지 않거나 무엇인지 모르면 몰수할 수 있다고 나오지 않는다.
전에는 재산의 종류를 묻지 않아 둘 다 몰수할 수 있다고 나왔다. -/
private def intangible (a : Option Asset) (v : Prop) : World :=
  { World.base with
      basis := .poca
      asset := a
      hasValue := v
      predicate := some .listed
      link := some .acquired
      owner := some .defendant
      crimeFact := some .convicted
      state := some .present }
example : Confiscable (intangible (some .virtual) True) := by
  simp [Confiscable, intangible, World.base, InForce, ObjectOk, PocaObject, PocaProperty, MajorCrime, OwnerOk, NexusOk,
    VictimBar, SpecialExcludes]
example : ¬ Confiscable (intangible (some .virtual) False) := by
  simp [Confiscable, intangible, World.base, ObjectOk, PocaObject, PocaProperty]
/-- 전자적으로 이전·저장·거래할 수 있는 가상자산은 재산적 가치 판단 없이 든다. 그 성질은 가상자산에만 쓴다. -/
example : Confiscable { intangible (some .virtual) False with tradableToken := some true } := by
  simp [Confiscable, intangible, World.base, InForce, ObjectOk, PocaObject, PocaProperty, MajorCrime, OwnerOk, NexusOk,
    VictimBar, SpecialExcludes]
example : ¬ Confiscable { intangible (some .benefit) False with tradableToken := some true } := by
  simp [Confiscable, intangible, World.base, ObjectOk, PocaObject, PocaProperty]
example : ¬ Confiscable (intangible none True) := by
  simp [Confiscable, intangible, ObjectOk, PocaObject, PocaProperty]

/-- 세 사람이 함께 100만 원을 받고 몫을 모르면 333,333원씩이다(원 미만 버림). 마약류의 가액은 나누지 않는다. -/
private def three (b : Basis) (o : Won) : World :=
  { World.base with
      basis := b
      total := some 1000000
      passed := some 0
      split := some (.unknown 3)
      ordered := some o }
example : AmountMatches (three .attorney116 333333) :=
  ⟨333333, 333333, rfl, ⟨1000000, rfl, by decide, 1000000, Or.inl ⟨0, rfl, by decide⟩, by decide, by decide⟩, Or.inl rfl⟩
example : ¬ AmountMatches (three .drug67 333333) := by
  simp [AmountMatches, DueAmount, three, World.base, Discretionary]

/-- 공범이 나눈 마약류 수익금 100 가운데 피고인의 몫이 30으로 밝혀졌다. 전에는 맞는 금액이 하나도 없어 30을 명해도 틀렸다고 나왔다. -/
private def drugShare (l : Link) (o : Won) : World :=
  { World.base with
      basis := .drug67
      link := some l
      total := some 100
      split := some (.known 30)
      ordered := some o }
example : AmountMatches (drugShare .drugProceeds 30) :=
  ⟨30, 30, rfl, ⟨100, rfl, Or.inr ⟨rfl, id, rfl⟩⟩, Or.inl rfl⟩
example : ¬ AmountMatches (drugShare .drugProceeds 100) := by
  simp [AmountMatches, DueAmount, drugShare, World.base, Discretionary]
/-- 마약류 자체의 가액은 나누지 않는다. -/
example : ¬ AmountMatches (drugShare .drugItem 30) := by
  simp [AmountMatches, DueAmount, drugShare, World.base, Discretionary]

/-- 임의적 추징은 일부만 명해도 되고, 필요적 추징은 안 된다. -/
private def soleGot (b : Basis) (o : Won) : World :=
  { World.base with
      basis := b
      total := some 100
      passed := some 0
      split := some .sole
      ordered := some o }
example : AmountMatches (soleGot .poca 60) :=
  ⟨60, 100, rfl, ⟨100, rfl, Or.inl ⟨0, rfl, by decide⟩⟩, Or.inr ⟨Or.inr rfl, by decide, by decide⟩⟩
example : ¬ AmountMatches (soleGot .bribe134 60) := by
  simp [AmountMatches, DueAmount, Net, soleGot, World.base, Discretionary]

/-- 몰수 대상이 아니라는 결론은 "모른다"에서 나오지 않는다: 같은 사실(근거 조항과 물건이라는 것)을 갖고도
몰수할 수 있는 세계와 없는 세계가 모두 있다. -/
example : ∃ w v : World, w.basis = v.basis ∧ w.asset = v.asset ∧ Confiscable w ∧ ¬ Confiscable v :=
  ⟨{ World.base with
      asset := some .tangible
      specified := some true
      link := some .usedDuring
      owner := some .defendant
      crimeFact := some .convicted
      state := some .present },
   { World.base with asset := some .tangible },
   by simp [Confiscable, InForce, ObjectOk, IsThing, Provided, Obtained, OwnerOk, NexusOk, VictimBar,
     SpecialExcludes, World.base]⟩

end Checks

end VJK.Crim.Confiscation

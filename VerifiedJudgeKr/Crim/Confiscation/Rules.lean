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
  /-- 가상자산 등 재산적 가치가 있는 무형의 재산. -/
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
  /-- 공소사실이 인정되지 않는다. -/
  | notProven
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
  /-- 취득하는 과정에서 비용·세금 등으로 썼다. -/
  | cost
  /-- 받은 그것을 그대로 보관하다가 준 사람에게 돌려주었다. -/
  | returnedSame
  /-- 받은 것을 소비·예금 등으로 처분한 뒤 같은 금액을 돌려주었다. -/
  | returnedEquivalent
  /-- 피고인을 거치지 않고 처음부터 제3자에게 직접 건네졌다. -/
  | neverReceived
  /-- 주범이 직원에게 급여로 주었다. -/
  | wage
  deriving Repr, DecidableEq

/-- 그 재산이 지금 몰수할 수 있는 상태인지(사실). -/
inductive State
  /-- 피고인이나 공범 쪽에 현존하거나 압수되어 있다. -/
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
  /-- 범행·취득 당시. -/
  | crime
  /-- 재판 선고일에 가까운 날. -/
  | nearRuling
  /-- 처분했으나 처분가액을 알 수 없어, 시가가 가장 낮았던 때. -/
  | lowestUnknownSale
  /-- 그 밖의 때(재판 선고 전의 다른 시점). -/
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
  /-- 범죄행위의 날(여러 날이면 문제된 재산을 얻은 행위의 날). 판결문에 없으면 `none`. -/
  crimeDate : Option Date
  asset : Option Asset
  link : Option Link
  /-- 뇌물로 제공하려 한 금품이 특정되었는지. -/
  specified : Option Bool
  owner : Option Owner
  /-- 제3자가 범죄 후 사정을 알면서 취득했는지. -/
  thirdKnew : Option Bool
  crimeFact : Option CrimeFact
  state : Option State
  side : Option Side
  flow : Option Flow
  /-- 피고인이 그 마약류를 취급한 범위에 이 몫이 든다. -/
  handled : Option Bool
  /-- 이 몫은 이미 가액을 추징한 바로 그 마약류를 다시 취급한 것이다. -/
  sameItemAgain : Option Bool
  /-- 추징할 금액(범죄수익)을 특정할 수 있는지. `some false`는 법원이 특정할 수 없다고 인정한 것이다. -/
  quantifiable : Option Bool
  predicate : Option Predicate
  sourceCrime : Option SourceCrime
  /-- 범죄의 피해자로부터 취득한 재산인지. -/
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
  /-- [평가] 뇌물이 아닌 금품을 받은 그대로 돌려준 사람으로부터도 추징한다. 뇌물 밖에서 어느 쪽인지 조문에 없다. -/
  returnedStill : Prop
  /-- [평가] 마약류 범죄의 수익금을 공범이 나누었어도 각자에게서 전액을 추징한다. -/
  proceedsWhole : Prop
  /-- [평가] 행위일을 판결문이 적지 않았으나 장기 3년 이상 기준이 적용되는 범죄다. -/
  heavyApplies : Prop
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
재산은 물건이 아니고(2021도7168), 계좌로 송금받은 돈도 물건이 아니다(2020도2154). [법리] 저장매체에 든 전자기록은 물건으로 몰수할 수 있다(2017도5905). -/
def IsThing (w : World) : Prop :=
  w.asset = some .tangible ∨ w.asset = some .record

/-- 형법 제48조 제1항 제1호: 범죄행위에 제공했거나 제공하려고 했다.
[법리] 착수 전이나 종료 후의 행위에 쓴 물건도 범죄의 수행에 실질적으로 기여했으면 든다(2006도4075).
[법리] 제공하려고 한 물건은 유죄로 인정되는 바로 그 범죄에 쓰려던 것이어야 한다(2007도10034). -/
def Provided (w : World) : Prop :=
  w.link = some .usedDuring ∨ (w.link = some .usedAround ∧ w.contributed) ∨ w.link = some .prepared

/-- 형법 제48조 제1항 제2호·제3호: 범죄행위로 생겼거나 취득한 물건, 제1호·제2호의 대가로 취득한 물건. -/
def Obtained (w : World) : Prop :=
  w.link = some .generated ∨ w.link = some .acquired ∨ w.link = some .exchanged

/-- 별표의 죄이거나, 2022. 1. 4. 이후의 행위로 법정형이 장기 3년 이상이다.
범죄수익은닉규제법 제2조 제1호. 장기 3년 기준은 2022. 1. 4. 시행 법률 제18672호가 넣었고 부칙 제2조에 따라
시행 후 발생한 범죄행위부터 적용한다. 시행일은 공포일이라 그날의 행위도 든다. -/
def MajorCrime (w : World) : Prop :=
  match w.predicate with
  | some .listed => True
  | some .heavy =>
    (match w.crimeDate with
     | some d => 20220104 ≤ d
     | none => w.heavyApplies)
  | some .neither => False
  | none => False

/-- 범죄수익은닉규제법 제8조 제1항 각 호.
[법리] 범죄행위에 의하여 생긴 재산에는 그 범죄행위로 취득한 재산도 든다(2004도5652).
[법리] 재산적 가치가 인정되면 무형재산도 든다(2018도3619).
제2조 제2호 나목의 죄에 관계된 자금·재산과 제3호·제4호의 은닉·수수 범죄에 관계된 재산은 중대범죄를 다시 묻지 않는다.
제2조 제1호의 "재산상의 부정한 이익을 취득할 목적"은 따로 요건으로 두지 않았다(한계). -/
def PocaObject (w : World) : Prop :=
  (MajorCrime w ∧ (w.link = some .generated ∨ w.link = some .acquired ∨ w.link = some .reward ∨
    w.link = some .derived)) ∨ w.link = some .listedFund ∨ w.link = some .concealed

/-- 빌려 받은 돈의 원금이 아니다.
[법리] 금품을 무상으로 빌려 받은 것이 이익이면 몰수·추징의 대상은 원금이 아니라 금융이익 상당액이다
(2001도1570, 2014도1547). -/
def NotPrincipal (w : World) : Prop :=
  ∃ a, w.asset = some a ∧ a ≠ .loanPrincipal

/-- 근거 조항이 정한 몰수·추징의 대상이다.
[법리] 뇌물로 제공하려 한 금품은 특정된 것이어야 한다(96도221). -/
def ObjectOk (w : World) : Prop :=
  match w.basis with
  | .code48 => IsThing w ∧ (Provided w ∨ Obtained w)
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
  (w.owner = some .third ∧ (w.thirdKnew = some true ∨ (w.basis = .drug67 ∧ w.third67)))

/-! ## 부가성: 형법 제49조 -/

/-- 몰수·추징의 원인 사실이 이 재판에서 다룰 수 있는 것이다.
본문: 유죄의 형에 붙인다. 단서: 유죄의 재판을 하지 않을 때에도 요건이 있으면 몰수만 할 수 있다(추징도 같다: 92도700).
* [법리] 주형의 선고를 유예하는 경우가 단서에 든다(73도1133).
* [법리] 공소시효가 완성되어 유죄를 선고할 수 없으면 할 수 없다(92도700). 면소도 "원칙적으로" 같다(2007도4556).
  그 판결의 "원칙적으로"에 드는 예외는 옮기지 않았다. 공소사실이 인정되지 않는 경우(`notProven`)도 막는다.
* [법리] 공소가 제기되지 않은 별개의 범죄사실로는 할 수 없다(92도700, 2009도11732). -/
def NexusOk (w : World) : Prop :=
  w.crimeFact = some .convicted ∨ w.crimeFact = some .suspended

/-! ## 범죄피해재산: 범죄수익은닉규제법 제8조 제3항, 제10조 제2항 -/

/-- 재산에 관한 죄로 그 피해자로부터 취득한 재산이다.
[법리] 재산에 관한 죄와 별개의 법익을 침해하는 범죄(범죄단체 조직·활동, 정보훼손 등)로도 생긴 재산이면, 피해자로부터
취득했더라도 막히지 않는다(2017도8600, 2025도6485, 2024도4234). 그런 재산은 `sourceCrime`에 그 별개의 죄를 적는다. -/
def VictimBar (w : World) : Prop :=
  w.basis = .poca ∧ w.fromVictim = some true ∧ w.sourceCrime = some .property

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

/-- 몰수할 수 없다: 그 재산 자체가 없거나 처음부터 물건이 아니다.
[법리] 받은 돈을 예금하거나 소비한 뒤 같은 금액을 돌려준 것은 그것을 돌려준 것이 아니므로 몰수할 수 없는 때다(69도2461).
다른 취급자로부터 이미 몰수되었거나 수사기관이 압수해 폐기한 것은 추징할 "몰수할 수 없는 때"가 아니다
([법리] 2009도2819, 2025도6739). -/
def CannotConfiscate (w : World) : Prop :=
  w.state = some .gone ∨ w.state = some .neverThing

/-- 추징의 성질이 징벌적이다. [법리] 마약류관리법 제67조의 추징은 이익을 빼앗는 데 그치지 않는 징벌적 처분이라
이득이 없어도 취급한 범위에서 가액 전부를 추징한다(2006도9314). -/
def Punitive (w : World) : Prop := w.basis = .drug67

/-- 부정한 이익을 빼앗는 추징: 형법 제134조, 변호사법 제116조, 범죄수익은닉규제법 제10조.
[법리] 여럿이 함께 받아 나누었으면 각자 실제로 분배받은 것만 추징한다(93도2056, 98도4374, 2007도635). -/
def Recovery (w : World) : Prop :=
  w.basis = .bribe134 ∨ w.basis = .attorney116 ∨ w.basis = .poca

/-- 받은 쪽에게 그 몫이 귀속되었다.
* 비용으로 쓴 몫도 귀속된다. [법리] 취득 과정의 비용은 범죄수익을 쓰는 방법일 뿐이라 빼지 않는다(99도1638).
* 독자적인 판단으로 쓴 몫도 귀속된다. [법리] (99도963)
* 받은 취지에 따라 그대로 건넨 몫은 귀속되지 않는다. [법리] (2002도1283)
* 그대로 돌려준 뇌물은 받은 쪽에 귀속되지 않는다. [법리] 준 사람으로부터 몰수·추징한다(83도2783).
  뇌물 사건의 법리라 다른 조항에서는 `returnedStill`로 받는다(변호사법에 관한 87도1051은 반대 취지로 읽힌다).
* 피고인을 거치지 않고 제3자가 직접 받은 몫은 귀속되지 않는다. [법리] (98도4313) -/
def TakerKeeps (w : World) : Prop :=
  match w.flow with
  | some .toDefendant => True
  | some .spentOwn => True
  | some .cost => True
  | some .returnedEquivalent => True
  | some .wage => w.wageIsProceeds
  | some .toAccomplice => False
  | some .passedAsIntended => False
  | some .returnedSame => w.basis ≠ .bribe134 ∧ w.returnedStill
  | some .neverReceived => False
  | none => False

/-- 그 몫을 이 피고인으로부터 추징할 근거가 있다. -/
def Attributed (w : World) : Prop :=
  match w.basis with
  | .drug67 => w.handled = some true ∨ (w.link = some .drugProceeds ∧ w.flow = some .toDefendant)
  | .code48 => w.flow = some .toDefendant ∨ w.attributed48
  | _ =>
    (match w.side with
     | some .taker => TakerKeeps w
     | some .giver => w.flow = some .returnedSame ∧ (w.basis = .bribe134 ∨ ¬ w.returnedStill)
     | none => False)

/-- 추징할 수 있다(필요적이면 추징해야 한다).
* [법리] 추징할 범죄수익을 특정할 수 없으면 추징할 수 없다(2007도2451).
* [법리] 같은 마약류를 거듭 취급했어도 가액은 한 번만 추징한다(2000도546은 구 향정신성의약품관리법).
  `sameItemAgain`은 마약류관리법에서 마약류 자체에만 묻는다. 마약류의 가액과 수익금은 각각 추징할 수 있다
  ([법리] 2025도6739). -/
def Collectible (w : World) : Prop :=
  InForce w ∧ ObjectOk w ∧ NexusOk w ∧ CannotConfiscate w ∧ Attributed w ∧
  w.quantifiable = some true ∧ (w.basis = .drug67 → w.link = some .drugProceeds ∨ w.sameItemAgain = some false) ∧
  ¬ VictimBar w ∧ ¬ SpecialExcludes w

/-! ## 추징액 -/

/-- 이 피고인으로부터 추징할 금액이 `a`다. `total`에서 받은 취지에 따라 건넨 금액을 빼고 나눈다.
* 징벌적 추징은 나누지 않고 가액 전부를 각자에게서 추징한다. [법리] (2006도9314) 그 법리는 마약류의 가액에 관한
  것이라, 공범이 나눈 수익금에는 `proceedsWhole`을 받는다.
* 이익을 빼앗는 추징은 혼자 받았으면 전부, 나누었으면 분배받은 금액이다. [법리] (93도2056)
* [법리] 각자의 몫을 알 수 없으면 똑같이 나눈다(73도1963, 2007도170). 나누어떨어지는 경우만 적는다. -/
def DueAmount (w : World) (a : Won) : Prop :=
  ∃ t, w.total = some t ∧
  (match w.basis, w.split with
   | .drug67, _ => a = t ∧ (w.link = some .drugProceeds → w.split = some .sole ∨ w.proceedsWhole)
   | _, some .sole => a = t - w.passed.getD 0
   | .code48, _ => w.share48 a
   | _, some (.known own) => a = own
   | _, some (.unknown n) => 0 < n ∧ a * (n : Int) = t - w.passed.getD 0
   | _, none => False)

/-- 명한 추징액이 규칙이 정한 금액과 같다. -/
def AmountRight (w : World) : Prop := ∃ a, w.ordered = some a ∧ DueAmount w a

/-! ## 가액 산정의 시점 -/

/-- 가액을 옳은 시점으로 매겼다.
[법리] 추징은 몰수에 갈음하므로 범인이 그 물건을 가지고 있다가 몰수의 선고를 받았더라면 잃었을 이득, 곧
재판 선고시의 가격이 기준이다(91도352). [법리] 선고일에 가까운 날의 가격(환율)도 된다(2020도2883). [법리] 이미 처분했고 처분가액을 정확히 알 수 없으면 가장 낮은 때의
시가로 해도 된다(2003도4293). -/
def TimeRight (w : World) : Prop :=
  w.valuedAt = some .ruling ∨ w.valuedAt = some .nearRuling ∨ w.valuedAt = some .lowestUnknownSale

/-! ## 선고유예 -/

/-- 몰수·추징의 선고를 유예할 수 있다. [법리] 부가형이므로 주형의 선고를 유예할 때에만 함께 유예할 수 있다(78도3098).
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
  fun c => h c.2.1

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

/-- 추징할 금액은 하나뿐이다(형법 제48조에서 공범이 나눈 경우는 빼고). -/
theorem due_unique (w : World) {a b : Won} (hb : w.basis ≠ .code48) (ha : DueAmount w a) (hc : DueAmount w b) :
    a = b := by
  obtain ⟨t, ht, ha⟩ := ha
  obtain ⟨t', ht', hc⟩ := hc
  rw [ht] at ht'; cases ht'
  cases hB : w.basis <;> cases hS : w.split with
  | none => simp_all
  | some s =>
    cases s with
    | sole => simp_all
    | known own => simp_all
    | unknown n =>
      simp only [hB, hS] at ha hc
      first
        | exact absurd hB hb
        | (exact ha.trans hc.symm)
        | (exact ha.1.trans hc.1.symm)
        | (obtain ⟨hn, ha⟩ := ha
           have hn' : (n : Int) ≠ 0 := by omega
           exact Int.eq_of_mul_eq_mul_right hn' (ha.trans hc.2.symm))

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
  proceedsWhole := False
  heavyApplies := False
  disproportionate := False

/-! ## 날짜 경계와 반례 -/

section Checks

/-- 범죄수익은닉규제법: 별표에 없는 장기 3년 이상의 죄로 취득한 재산. 날짜만 바꾼다. -/
private def heavyOn (d : Date) : World :=
  { World.base with basis := .poca, crimeDate := some d, predicate := some .heavy, link := some .acquired }

/-- 2022. 1. 4.의 행위는 들고 2022. 1. 3.의 행위는 들지 않는다. -/
example : ObjectOk (heavyOn 20220104) := by simp [ObjectOk, PocaObject, MajorCrime, heavyOn]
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

/-- 계좌로 받은 돈은 형법 제48조로는 안 되지만 범죄수익은닉규제법으로는 된다. -/
example : ¬ ObjectOk { World.base with asset := some .account, link := some .acquired } := by
  simp [ObjectOk, IsThing, World.base]
example : ObjectOk { World.base with
      basis := .poca
      predicate := some .listed
      asset := some .account
      link := some .acquired } := by
  simp [ObjectOk, PocaObject, MajorCrime]

/-- 세 사람이 함께 900만 원을 받고 몫을 모르면 300만 원씩이다. 마약류 추징은 나누지 않는다. -/
example : AmountRight { World.base with
      basis := .attorney116
      total := some 9000000
      split := some (.unknown 3)
      ordered := some 3000000 } :=
  ⟨3000000, rfl, 9000000, rfl, by simp [World.base]⟩
example : ¬ AmountRight { World.base with
      basis := .drug67
      total := some 9000000
      split := some (.unknown 3)
      ordered := some 3000000 } := by
  simp [AmountRight, DueAmount, World.base]

/-- 몰수 대상이 아니라는 결론은 "모른다"에서 나오지 않는다: 같은 사실(근거 조항과 물건이라는 것)을 갖고도
몰수할 수 있는 세계와 없는 세계가 모두 있다. -/
example : ∃ w v : World, w.basis = v.basis ∧ w.asset = v.asset ∧ Confiscable w ∧ ¬ Confiscable v :=
  ⟨{ World.base with
      asset := some .tangible
      link := some .usedDuring
      owner := some .defendant
      crimeFact := some .convicted
      state := some .present },
   { World.base with asset := some .tangible },
   by simp [Confiscable, InForce, ObjectOk, IsThing, Provided, Obtained, OwnerOk, NexusOk, VictimBar,
     SpecialExcludes, World.base]⟩

end Checks

end VJK.Crim.Confiscation

import VerifiedJudgeKr.Basic

/-!
# 공유물의 관리·분할: 민법 제263조~제270조 (명제 규칙)

조문 원문은 싣지 않는다. 참조는 `docs/coown265/rules.json`에 있다.

1. **원자 사실**: `World`의 값 필드. 판결문의 인정사실 문장이 직접 말하는 것.
   `Option`은 판결문에 없으면 `none`이다. 없다는 것에서 결론을 끌어내지 않는다: 부정 결론은 `some false`나
   `some …`처럼 법원이 인정한 값이 있어야만 나온다.
2. **평가적 원시 술어**: `World`의 `Prop` 필드. 판례 파일에서는 `Assessments`에만 쓴다.
3. **법령 규칙**: 이 파일의 `def`. 판례 법리에서 온 것은 `[법리]`로 표시하고 출처를 `rules.json`의 `doctrines`에 적는다.

## 시행일과 적용 시기

* 제263조~제270조는 1960. 1. 1. 시행(1958. 2. 22. 법률 제471호) 뒤 고친 흔적이 없다. 현행본 조문에 개정 표시가 없고,
  부칙 가운데 이 조문들을 고친 것이 없다. 옛 법령본 자체는 보지 못했다. 1960. 1. 1. 전의 일(의용 민법)은 다루지 않는다.
* 조문은 같지만 **해석이 바뀌었다**. 대법원 2020. 5. 21. 선고 2018다287522 전원합의체 판결은 소수지분권자가 보존행위로
  다른 소수지분권자에게 공유물의 인도를 청구할 수 있다는 종전 해석(93다9392 전원합의체 등)을 버렸다.
  판례의 변경은 경과규정이 없어 사실이 언제 있었는지가 아니라 **선고일**로 나눈다(`DeliveryAt`).

## 다루지 않는 것

집합건물의 공용부분·대지(condo9), 점유취득시효(acqp245), 상속재산 분할, 합유·총유, 세법상 공유물 분할의 취급.
동산 공유의 지분 포기, 선의 점유자의 과실취득(제201조), 과반수가 종전 관리 특약을 바꾸는 요건, 제270조 담보책임,
공유자들이 함께 지는 채무가 불가분채무인지(공동 점유의 부당이득만 `JointGainWhole`로 2027-01에 더했다), 오전 0시부터 시작하는 불분할 약정(제157조 단서)도 옮기지 않았다.

## 부정형 목표를 읽는 법

`¬ …` 목표는 `∀ w, Findings w → …`로 증명한다. 적지 않은 필드는 아무 값이나 될 수 있으므로, 판결이 말하지 않은 것에서는
부정 결론이 나오지 않는다. `w.x = none`은 인정사실로 받지 않는다(`rules.json`의 `whole_text_fields`가 비어 있다).
`World.base` 같은 구체적 모델에서 `¬ …`가 참인 것은 증거가 아니다.
-/

namespace VJK.Civil.CoOwnership

/-! ## 원자 사실의 어휘 -/

/-- 지분 `num/den`. -/
structure Share where
  num : Nat
  den : Nat
  deriving Repr, DecidableEq

/-- 과반수: 2분의 1을 **넘는다**. 꼭 2분의 1이면 과반수가 아니다(제265조 본문). -/
def Share.Majority (s : Share) : Prop := s.den < 2 * s.num

/-- 과반수에 미치지 못하는 지분(2분의 1 포함). 분모가 0이면 지분이 아니다. -/
def Share.Minority (s : Share) : Prop := 0 < s.den ∧ 2 * s.num ≤ s.den

instance (s : Share) : Decidable s.Majority := inferInstanceAs (Decidable (_ < _))
instance (s : Share) : Decidable s.Minority := inferInstanceAs (Decidable (_ ∧ _))

/-- 판결문이 말한 지분: 숫자이거나, 숫자 없이 "과반수 지분"·"소수지분"이라고만 적은 것. -/
inductive Holding
  | frac (num den : Nat)
  /-- 판결문이 숫자 없이 과반수(지분권자)라고 적었다. -/
  | overHalf
  /-- 판결문이 숫자 없이 소수지분(권자)·과반수 미달이라고 적었다. -/
  | notOverHalf
  deriving Repr, DecidableEq

def Holding.Majority : Holding → Prop
  | .frac n d => (Share.mk n d).Majority
  | .overHalf => True
  | .notOverHalf => False

def Holding.Minority : Holding → Prop
  | .frac n d => (Share.mk n d).Minority
  | .overHalf => False
  | .notOverHalf => True

/-- 상대방(점유자·사용자·등기명의자)이 누구인가. -/
inductive Party
  /-- 다른 공유자. -/
  | coOwner
  /-- 공유자에게서 점유·사용을 허락받은 제3자(임차인 등). 허락한 쪽의 지분은 `backing…` 필드에 적는다. -/
  | licensee
  /-- 공유자도 아니고 공유자에게서 허락받지도 않은 제3자. -/
  | stranger
  deriving Repr, DecidableEq

/-- 공유물에 관한 행위. 이름으로 종류가 정해지는 것과, 평가가 필요한 `other`를 나눈다. -/
inductive Act
  /-- 공유물 전부(또는 특정 부분)의 양도. -/
  | sale
  /-- 공유물 전부에 대한 저당권·전세권·지상권 등 담보·용익물권의 설정. -/
  | encumber
  /-- 건물이 없는 공유 토지에 건물을 새로 짓는 것. -/
  | buildOnBareLand
  /-- 공유 건물의 철거. -/
  | demolish
  /-- 공유물의 임대. -/
  | lease
  /-- 공유물 임대차의 해지·갱신 거절. -/
  | endLease
  /-- 공유물(의 특정 부분)을 누가 어떻게 사용·수익할지 정하는 것. -/
  | assignUse
  /-- 자기 지분만의 처분(양도·담보). -/
  | ownShare
  /-- 그 밖의 행위. 종류는 평가(`isManagement`, `isDisposal`)로 받는다. -/
  | other
  deriving Repr, DecidableEq

/-- 공유자 한 사람이 혼자 한 청구의 종류. -/
inductive SoloClaim
  /-- 원인무효 등기의 말소(또는 이를 갈음하는 진정명의회복 이전등기). -/
  | cancelVoidReg
  /-- 다른 공유자의 지분권을 대외적으로 주장하는 것(다른 공유자의 지분 확인 등). -/
  | assertOthersShare
  /-- 공유물 침해로 생긴 손해배상·부당이득 등 금전의 지급. -/
  | money
  deriving Repr, DecidableEq

/-- 재판상 분할에서 명한 방법. -/
inductive Method
  /-- 현물분할. -/
  | inKind
  /-- 경매하여 대금을 나눔(대금분할). -/
  | auction
  /-- 일부 공유자가 공유물을 갖고 다른 공유자에게 지분 가액을 배상함(가격배상). -/
  | compensation
  deriving Repr, DecidableEq

/-- 분할이 이루어진 경위. -/
inductive PartitionBy
  /-- 확정된 형성판결. -/
  | judgment
  /-- 협의. -/
  | agreement
  /-- 분할 소송에서 한 조정·재판상 화해. -/
  | mediation
  deriving Repr, DecidableEq

/-- 구분소유적 공유에서 다툰 부분을 누가 쓰고 있는가. -/
inductive PartHolder
  /-- 청구인(그 앞사람 포함). -/
  | claimant
  /-- 상대방. -/
  | opponent
  deriving Repr, DecidableEq

/-- 분할 판결이 등기의 말소를 명한 상대가 그 등기와 어떤 관계인가. -/
inductive CancelTarget
  /-- 그 등기의 명의인. -/
  | registrant
  /-- 등기명의인의 포괄승계인. -/
  | universalSuccessor
  /-- 자기 지분에 다른 사람 앞으로 그 등기(근저당권, 가등기 등)를 마쳐 준 지분권자. -/
  | grantor
  deriving Repr, DecidableEq

/-- 무단 임대를 이유로 돈으로 구하는 것. -/
inductive MoneySought
  /-- 차임 상당액(보증금의 이자 상당액 포함) 가운데 지분 비율에 해당하는 돈. -/
  | rentShare
  /-- 임대차보증금 자체 가운데 지분 비율에 해당하는 돈. -/
  | depositShare
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
"청구인"은 쟁점이 된 권리를 주장하는 사람, "상대방"은 그 상대다. -/
structure World where
  -- 지분
  /-- 청구인이 그 물건의 공유자다(지분 소유자임이 인정되었다). -/
  claimantCoOwner : Option Bool
  /-- 청구인의 지분(함께 청구하는 공유자들이면 그 합). -/
  claimantShare : Option Holding
  /-- 상대방이 누구인가. -/
  party : Option Party
  /-- 상대방의 점유를 뒷받침하는 지분: 상대방이 공유자면 그 지분, 허락받은 제3자면 허락한 공유자들 지분의 합. -/
  backingShare : Option Holding
  -- 점유와 관리 결정
  /-- 상대방이 공유물의 전부 또는 일부를 배타적·독점적으로 점유·사용한다. -/
  exclusive : Option Bool
  /-- 청구인은 공유물을 전혀 사용·수익하지 못한다. -/
  claimantUsesNone : Option Bool
  /-- 상대방의 점유·사용을 정한 공유자들의 협의나 지분 과반수의 결정이 있었는지. `some false`는 없었다고 인정한 것이다. -/
  decidedForParty : Option Bool
  /-- 청구인이 상대방의 (무상) 사용에 동의했다. `some false`는 동의하지 않았다고 인정한 것이다. -/
  claimantConsented : Option Bool
  -- 행위의 효력
  /-- 문제 된 행위. -/
  act : Option Act
  /-- 그 행위에 찬성한 공유자들 **전원**의 지분 합. 전원이 동의했으면 1이므로, 과반수에 못 미치는 값과
  `allConsent = some true`를 함께 적으면 서로 모순인 입력이다. -/
  approving : Option Holding
  /-- 공유자 전원이 그 행위에 동의했다. `some false`는 동의하지 않은 공유자가 있다는 것이다. -/
  allConsent : Option Bool
  -- 혼자 한 청구
  /-- 공유자가 혼자 한 청구의 종류. -/
  solo : Option SoloClaim
  /-- 말소를 구하는 등기가 청구인 자신의 지분에도 미친다. `some false`는 다른 공유자의 지분에만 마쳐졌다는 것이다. -/
  regHitsClaimant : Option Bool
  /-- 그 청구가 다른 공유자의 이해와 충돌한다(다른 공유자가 그 등기를 유지하기를 원한다). -/
  conflictsOthers : Option Bool
  -- 관리 특약
  /-- 공유자 사이에 사용·수익·관리에 관한 특약이 있다. -/
  pact : Option Bool
  /-- 특약의 효력을 받는지 문제 된 사람이 특약 뒤에 지분을 특정승계한 사람이다. -/
  pactSuccessor : Option Bool
  /-- 그 특정승계인이 특약의 내용을 알고 지분을 취득했다. -/
  successorKnew : Option Bool
  -- 비용
  /-- 청구인이 공유물의 관리비용 기타 의무를 자기 부담 부분을 넘어 치렀다. -/
  costPaid : Option Bool
  /-- 공유자가 관리비용 부담 의무를 지체한 달수(제266조 제2항). -/
  delayMonths : Option Nat
  /-- 매수하려는 공유자가 지체한 공유자의 지분 전부의 가액을 제공했다. -/
  priceTendered : Option Bool
  /-- 청구를 받은 공유자가 제3자와 관리 계약을 맺은 당사자다. -/
  contractParty : Option Bool
  -- 지분의 포기 등
  /-- 공유자가 지분을 포기한다는 의사표시가 다른 공유자에게 이르렀다. -/
  waived : Option Bool
  /-- 포기한 지분에 관하여 다른 공유자 앞으로 등기를 마쳤다. `some false`는 마치지 않았다는 것이다. -/
  waiverRegistered : Option Bool
  /-- 공유자가 상속인 없이 사망했다. -/
  heirlessDeath : Option Bool
  -- 분할 청구
  /-- 분할을 판단하는 기준일(청구한 날 또는 사실심 변론종결일). -/
  asOf : Option Date
  /-- 분할하지 않기로 약정한 날(갱신했으면 갱신한 날). -/
  noPartOn : Option Date
  /-- 약정한 불분할 기간(년). -/
  noPartYears : Option Nat
  /-- 불분할 약정이 있었는지. `some false`는 그런 약정이 없었다고 인정한 것이다. -/
  noPartAgreed : Option Bool
  /-- 약정한 사람이 청구인 자신이거나, 약정이 등기되어 승계인인 청구인에게도 주장할 수 있다. -/
  noPartOpposable : Option Bool
  /-- 물건을 특정 부분으로 나누어 각자 배타적으로 쓰기로 합의했다. -/
  dividedByAgreement : Option Bool
  /-- 합의대로 각자 특정 부분을 배타적으로 써 왔다(그 위에 각자 건물을 지은 것 포함). -/
  dividedUse : Option Bool
  /-- 등기만은 (편의상) 공유지분으로 했다. -/
  shareRegOnly : Option Bool
  /-- 나누어 쓴 물건이 토지다. 건물의 일부는 구조상·이용상 독립성이 더 필요해 여기서 다루지 않는다. -/
  isLand : Option Bool
  /-- 청구인이 공유지분권자의 지위에서 분할을 구한다. `some false`는 특정 부분의 소유자라고 하면서 구한다는 것이다. -/
  claimsAsCoOwner : Option Bool
  /-- 분할 방법에 관한 협의가 이미 성립했다. `some false`는 성립하지 않았다는 것이다. -/
  agreementReached : Option Bool
  /-- 분할의 소에 (사실심 변론종결 때의) 공유자 전원이 당사자가 되었다. `some false`는 빠진 공유자가 있다는 것이다. -/
  allParties : Option Bool
  /-- 공유자의 금전채권자가 공유자를 대위해 분할을 청구했다. -/
  byMoneyCreditor : Option Bool
  -- 분할 방법
  /-- 법원(원심)이 명한 분할 방법. -/
  method : Option Method
  /-- 분할을 구한 공유자의 지분 일부를 상대방과의 공유로 남겨 두었다. -/
  claimantLeftWithOpponent : Option Bool
  /-- 청구인과 상대방 사이의 공유는 풀었지만, 어느 한쪽 사람들(청구인들끼리 또는 상대방들끼리)은 공유로 남겼다. -/
  sameSideLeft : Option Bool
  /-- 그렇게 남은 공유자들이 공유로 남는 데 반대했다. -/
  leftOpposed : Option Bool
  /-- 현물로 나눈 결과의 경제적 가치가 지분 비율과 맞는다. -/
  valueMatchesShare : Option Bool
  /-- 가치의 차이를 돈으로 조정하게 했다. -/
  moneyAdjusted : Option Bool
  -- 분할의 효과
  /-- 분할이 이루어진 경위. -/
  partitionBy : Option PartitionBy
  /-- 분할에 따른 등기를 마쳤다. `some false`는 마치지 않았다는 것이다. -/
  partitionRegistered : Option Bool
  /-- 분할 전에 한 공유자의 지분에 저당권(근저당권)이 설정되어 있었다. -/
  shareMortgage : Option Bool
  /-- 그 저당권을 분할된 어느 부분에 모으기로 하는 등의 합의가 있었다. -/
  mortgagePact : Option Bool
  -- 2027-01에 더한 사실
  /-- 구분소유적 공유에서 청구인이 합의의 당사자이거나, 구분된 특정 부분을 매수하면서 등기만 공유지분으로 이전받은 사람이다. -/
  heldSpecificPart : Option Bool
  /-- 구분소유적 공유에서 면적의 비율이 아니라, 각자 지어 쓰고 있는 현황대로 나누어 쓰기로 합의했다. -/
  boundaryAsUsed : Option Bool
  /-- 다툰 부분(돌려 달라는 땅, 상대방 명의의 지분등기가 미치는 땅)을 누가 특정하여 쓰고 있는가. 누구의 부분이라는 판단은 담지 않는다. -/
  disputedUsedBy : Option PartHolder
  /-- 분할 판결이 공유지분에 마친 등기의 말소를 명한 상대. -/
  cancelTarget : Option CancelTarget
  /-- 공유물분할의 소다. -/
  partitionAction : Option Bool
  /-- 제1심의 공동소송인 전원이 항소했다. `some false`는 일부만 항소했다는 것이다. -/
  allAppealed : Option Bool
  /-- 항소심이 항소하지 않은 공동소송인도 당사자로 하여 심리·판단했다. `some false`는 빼고 심판했다는 것이다. -/
  nonAppellantsTried : Option Bool
  /-- 상대방이 다른 사람과 공동으로(건물의 공동소유자로서 등) 공유물을 점유·사용했다. -/
  jointlyUsed : Option Bool
  /-- 상대방(점유자)이 점유취득시효로 이전등기를 받겠다는 지분. 시효가 완성되었는지는 `PrescriptionMet`으로 끌어낸다. -/
  prescribedShare : Option Holding
  /-- 상대방의 점유가 20년이 된 뒤에 청구인이 취득한 지분(상대방이 위 등기를 마치면 청구인에게 남을 지분). -/
  residualShare : Option Holding
  /-- 분할(경매)을 명한 목적물에 공유물이 아닌 물건이 들어 있다. -/
  nonCommonIncluded : Option Bool
  /-- 말소를 구하는 부분이 (등기명의인 아닌) 다른 공유자의 지분에 관한 것이다. -/
  forOthersShare : Option Bool
  /-- 그 다른 공유자가 등기를 유지하기를 원한다는 등 이해가 충돌한다고 볼 자료가 드러났다. `some false`는 그 입장을
  알 수 있는 자료가 없다고 인정한 것이다(`conflictsOthers = some true`와 함께 적으면 모순인 입력이다). -/
  conflictShown : Option Bool
  /-- 상대방이 공유물을 남에게 임대하고 보증금을 받았다. -/
  leasedByParty : Option Bool
  /-- 청구인이 그 임대에 동의했다. `some false`는 동의하지 않았다고 인정한 것이다. -/
  leaseConsented : Option Bool
  /-- 그 임대를 이유로 구하는 돈. -/
  moneySought : Option MoneySought
  -- 2027-01 강도 점검에서 더한 사실
  /-- 청구인이 공유물을 점유하기로 한 공유자들의 협의나 지분 과반수의 결정이 있었다. -/
  decidedForClaimant : Option Bool
  /-- 청구인이 상대방의 그런 사용에 동의했다거나 공유자 사이에 그렇게 쓰기로 했다고 볼 사유가 드러났다.
  `some false`는 그런 사유를 찾아볼 수 없다고 한 것이다(동의가 없었다고 인정한 것은 `claimantConsented = some false`). -/
  useAgreementShown : Option Bool
  /-- 다툰 공유물이 집합건물의 대지이고 상대방은 그 구분소유자다. -/
  unitLand : Option Bool
  /-- 상대방이 인접한 토지를 사면서 다툰 부분을 그 토지의 일부로 믿고 점유했다. -/
  believedOwn : Option Bool
  /-- 상대방이 그렇게 계속 점유한 햇수. -/
  possessedYears : Option Nat
  /-- 그 점유가 평온·공연했다. -/
  peaceful : Option Bool
  /-- 공동으로 쓴 사람들의 부당이득 반환채무를 나누어 지게 할 특별한 사정이 있다. -/
  jointSpecial : Option Bool
  /-- 상대방이 공유물 전부를 씀으로써 얻는 한 달 차임 상당액(원). -/
  monthlyGain : Option Nat
  /-- 청구인이 다른 공유자의 소송대리인이나 선정당사자로서 그 몫까지 구할 지위에 있다. -/
  claimsForOthers : Option Bool
  /-- 상대방의 채무를 공유자들에게 나눌 수 없는 것으로 하는 의사표시가 있었다(제409조). -/
  indivisibleAgreed : Option Bool
  /-- 확인을 구하는 다른 공유자의 지분 관계가 청구인 자신의 권리관계에 영향을 준다. -/
  affectsOwnRight : Option Bool
  /-- 특약으로 사용권을 얻은 쪽의 지분을 특약 뒤에 특정승계한 사람이 상대방이다. -/
  beneficiarySuccessor : Option Bool
  /-- 상대방 쪽이 산 일이 없는데 산 것처럼 관계서류를 위조하여 등기를 마쳤다. -/
  regForged : Option Bool
  /-- 분할할 건물이 등기되어 있다. `some false`는 미등기라는 것이다. -/
  buildingRegistered : Option Bool
  /-- 그 건물에 건축허가나 건축신고가 있었다. `some false`는 허가도 신고도 없이 지었다는 것이다. -/
  buildingPermitted : Option Bool
  -- 평가적 원시 술어
  /-- [평가] 상대방 쪽의 점유·사용이 공유자들에 대한 부당이득이 된다(성립 자체. 채무자 사이의 관계는 말하지 않는다). -/
  gainEstablished : Prop
  /-- [평가] 허락받지 않은 제3자에게 공유자들에게 대항할 점유·사용 권원이 있다. -/
  partyTitle : Prop
  /-- [평가] 상대방의 사용이 관리의 범위를 넘어 처분·변경에 이른다(나대지에 건물을 새로 지은 경우 등). -/
  useExceedsManagement : Prop
  /-- [평가] `other` 행위가 공유물의 이용·개량에 관한 관리 사항이다. -/
  isManagement : Prop
  /-- [평가] `other` 행위가 공유물의 처분이나 변경이다. -/
  isDisposal : Prop
  /-- [평가] 말소를 구하는 등기가 원인무효다. -/
  regVoid : Prop
  /-- [평가] 특약이 사용수익권을 사실상 포기하게 하는 등 지분권의 본질적 부분을 침해한다. -/
  pactGutsShare : Prop
  /-- [평가] 치른 돈이 공유물의 관리비용 기타 공유물의 부담이다. -/
  isCost : Prop
  /-- [평가] 현물로 나눌 수 없다(물리적으로뿐 아니라 이용 상황·가치 등에 비추어 곤란·부적당한 경우 포함). -/
  inKindImpracticable : Prop
  /-- [평가] 현물로 나누면 가액이 현저히 줄어들 염려가 있다. 공유자 한 사람의 몫만 현저히 줄어드는 경우도 들고
  (92다30603), 돈으로 조정해 풀리는 차이는 들지 않는다. -/
  severeLoss : Prop
  /-- [평가] 공유물을 특정한 공유자에게 갖게 하는 것이 상당하다. -/
  awardProper : Prop
  /-- [평가] 다른 공유자에게 지분 가격을 갖게 해도 공유자 사이의 실질적 공평을 해치지 않는다(적정한 가격 배상 포함). -/
  compensationFair : Prop
  /-- [평가] 금전채권자의 대위 분할청구에 보전의 필요성을 인정할 특별한 사정이 있다. -/
  subrogationNeed : Prop

/-! ## 지분의 과반수 -/

/-- 청구인이 과반수 지분을 가졌다. -/
def ClaimantMajority (w : World) : Prop :=
  ∃ s, w.claimantShare = some s ∧ s.Majority

/-- 청구인의 지분이 과반수에 미치지 못한다고 인정되었다. -/
def ClaimantMinority (w : World) : Prop :=
  ∃ s, w.claimantShare = some s ∧ s.Minority

/-- 상대방의 점유가 과반수 지분에 터 잡았다. -/
def BackedByMajority (w : World) : Prop :=
  ∃ s, w.backingShare = some s ∧ s.Majority

/-- 상대방의 점유를 뒷받침하는 지분이 과반수에 미치지 못한다고 인정되었다. -/
def BackedByMinority (w : World) : Prop :=
  ∃ s, w.backingShare = some s ∧ s.Minority

/-- 행위에 찬성한 지분이 과반수다. -/
def ApprovedByMajority (w : World) : Prop :=
  (w.approving = none ∧ w.allConsent = some true) ∨ ∃ s, w.approving = some s ∧ s.Majority

/-- 행위에 찬성한 지분이 과반수에 미치지 못한다고 인정되었다. -/
def NotApprovedByMajority (w : World) : Prop :=
  ∃ s, w.approving = some s ∧ s.Minority

/-! ## 공유물의 인도·방해배제: 제263조, 제265조 -/

/-- 상대방이 관리 결정에 따라 점유할 권리가 있다: 상대방이 과반수 지분권자이거나 과반수 지분권자에게서 허락받았거나,
협의·과반수 결정이 있다(제265조 본문).
[법리] 과반수 지분권자는 미리 협의가 없어도 관리 사항을 단독으로 정할 수 있고, 특정 부분을 배타적으로 쓰기로
정하는 것도 관리방법으로 적법하다(2002다9738).
이것을 목표로 쓰면 "점유가 관리 결정에 터 잡았다"까지만 말한다. 그 사용이 관리의 범위를 넘지 않는다는 것은 말하지 않는다. -/
def EntitledByManagement (w : World) : Prop :=
  (w.party = some .coOwner ∨ w.party = some .licensee) ∧ (BackedByMajority w ∨ w.decidedForParty = some true)

/-- 공유자(또는 그에게서 허락받은 사람)가 과반수의 뒷받침 없이 혼자 점유한다.
협의·결정이 없었다는 인정(`some false`)까지 있어야 한다.
[법리 no_solo_exclusive] 지분 과반수의 합의가 없으면 공유자 한 사람이 공유물의 전부나 특정 부분을 배타적으로 점유·사용할 수
없다(제265조 본문. 2000다13948, 2018다287522). 그래서 이 술어가 서면 그 배타적 사용은 정당하지 않다. -/
def UnbackedExclusive (w : World) : Prop :=
  (w.party = some .coOwner ∨ w.party = some .licensee) ∧ w.exclusive = some true ∧
  BackedByMinority w ∧ w.decidedForParty = some false

/-- 과반수 지분권자가 관리행위로 다른 공유자(또는 그에게서 허락받은 사람)의 점유를 배제한다(제265조 본문).
[법리] 상대방은 제263조의 사용·수익권으로 거부할 수 없다(2022다253243). 상대방의 점유가 과반수의 뒷받침을
받지 않고 그 사용을 정한 협의·결정도 없었다는 인정이 있어야 한다. 종전 특약을 새 과반수가 바꾸려면 따로 요건이
필요하므로(2005다1827) 특약이 있을 수 있는 채로는 강한 결론을 내지 않는다. 그때는 `MajorityDemand`까지만 말한다. -/
def ByMajorityOwner (w : World) : Prop :=
  (w.party = some .coOwner ∨ w.party = some .licensee) ∧ ClaimantMajority w ∧ BackedByMinority w ∧
  w.decidedForParty = some false ∧ w.exclusive = some true

/-- 과반수 지분권자가 과반수에 못 미치는 공유자 쪽 점유자에게 관리행위로 인도를 구한다(약한 목표).
상대방의 사용을 정한 종전 협의·특약이 없다는 것까지는 말하지 않는다. -/
def MajorityDemand (w : World) : Prop :=
  w.claimantCoOwner = some true ∧ (w.party = some .coOwner ∨ w.party = some .licensee) ∧
  ClaimantMajority w ∧ BackedByMinority w ∧ w.exclusive = some true

/-- 공유자들의 협의나 과반수의 결정으로 공유물을 점유하기로 된 공유자가 그 결정에 따라 인도를 구한다(제265조 본문).
[법리 new_minority_no_delivery] 소수지분권자가 인도를 구하지 못하는 것은 "공유물의 관리에 관한 결정이 없는 이상"이다
(2018다287522 s39). 지분이 얼마인지는 묻지 않는다. -/
def ByDecision (w : World) : Prop :=
  (w.party = some .coOwner ∨ w.party = some .licensee) ∧ w.exclusive = some true ∧ w.decidedForClaimant = some true

/-- 2020. 5. 21. **전**의 해석에서 공유자의 인도청구.
* 상대가 아무 권원 없는 제3자면 보존행위로 각자 전부의 인도를 구한다(제265조 단서).
* 상대가 과반수의 뒷받침 없이 혼자 점유하는 공유자 쪽이면, 청구인의 지분이 얼마든 보존행위로 인도를 구한다
  [법리](93다9392 전원합의체).
* 과반수 지분권자는 관리행위로, 관리 결정으로 점유하게 된 공유자는 그 결정에 따라 인도를 구한다(제265조 본문). -/
def DeliveryOld (w : World) : Prop :=
  w.claimantCoOwner = some true ∧
  ((w.party = some .stranger ∧ w.exclusive = some true ∧ ¬ w.partyTitle) ∨ UnbackedExclusive w ∨ ByMajorityOwner w ∨
   ByDecision w)

/-- 2020. 5. 21. **이후**의 해석에서 공유자의 인도청구.
* 제3자에 대한 보존행위, 과반수 지분권자의 관리행위, 관리 결정에 따른 인도는 전과 같다.
* [법리 new_minority_no_delivery] 소수지분권자는 과반수의 뒷받침 없이 혼자 점유하는 다른 소수지분권자에게 보존행위로 인도를 구할 수 없다
  (2018다287522 전원합의체). 소수지분권자에게서 점유를 넘겨받은 사람도 같다(2017다204810). -/
def DeliveryNew (w : World) : Prop :=
  w.claimantCoOwner = some true ∧
  ((w.party = some .stranger ∧ w.exclusive = some true ∧ ¬ w.partyTitle) ∨ ByMajorityOwner w ∨ ByDecision w)

/-- 선고일 `d`의 해석으로 본 인도청구. 전원합의체 판결은 선고한 날부터 새 해석이다. -/
def DeliveryAt (d : Date) (w : World) : Prop :=
  if d < 20200521 then DeliveryOld w else DeliveryNew w

/-- 지분권에 기한 방해배제(지상물 철거 등)와 공동 점유 방해금지.
[법리] 소수지분권자도 혼자 점유하는 다른 소수지분권자에게 자신의 지분권에 기해 방해 상태의 제거나 방해 금지를
구할 수 있다(2018다287522 전원합의체). 전의 해석에서도 보존행위로 철거를 구할 수 있었으므로 시기를 나누지 않는다.
[법리 minority_licensee_void] 과반수에 못 미치는 공유자가 한 임대·사용허락은 다른 공유자에 대하여 효력이 없으므로(62다1),
그에게서 점유를 넘겨받은 사람에게도 같다(2017다204810).
마지막 갈래: 과반수가 뒷받침해도 관리의 범위를 넘는 사용(나대지에 건물 신축 등)은 전원의 동의가 없으면 정당하지 않다
(제264조와 2000다33638의 방론에서 끌어낸 해석). -/
def Exclusion (w : World) : Prop :=
  w.claimantCoOwner = some true ∧
  ((w.party = some .stranger ∧ w.exclusive = some true ∧ ¬ w.partyTitle) ∨ UnbackedExclusive w ∨ ByMajorityOwner w ∨
   ((w.party = some .coOwner ∨ w.party = some .licensee) ∧ w.exclusive = some true ∧
     w.useExceedsManagement ∧ w.allConsent = some false))

/-! ## 사용·수익과 부당이득: 제263조 -/

/-- 상대방이 청구인의 지분만큼 차임 상당 이득을 돌려주어야 한다.
* [법리] 공유자가 공유물을 혼자 쓰면 과반수 지분권자라도 전혀 쓰지 못한 공유자에게 지분만큼 돌려준다(2000다13948, 2002다9738).
* [법리] 과반수 지분권자에게서 허락받은 제3자의 점유는 적법하므로 부당이득이 아니다(2002다9738).
* 청구인이 그 (무상) 사용에 동의했으면 법률상 원인이 있다. 동의가 없었다는 인정이나, 그렇게 쓰기로 했다고 볼 사유가 없다는
  판시가 있어야 한다. 뒤의 것으로 되는 까닭은 [법리 infringement_burden] 남의 권리를 침해하여 얻은 이익이면 그 이익을 가질 권원이
  있다는 점을 상대방이 증명해야 하기 때문이다(2017다37324).
* 집합건물의 대지에는 쓰지 않는다(2017다257067 전원합의체). 그때는 `UnitLandGainAt`을 본다. -/
def UnjustGain (w : World) : Prop :=
  w.claimantCoOwner = some true ∧ w.exclusive = some true ∧
  (w.claimantConsented = some false ∨ w.useAgreementShown = some false) ∧
  ((w.party = some .coOwner ∧ w.claimantUsesNone = some true) ∨
   (w.party = some .licensee ∧ BackedByMinority w ∧ w.decidedForParty = some false) ∨
   (w.party = some .stranger ∧ ¬ w.partyTitle))

/-- 청구인이 전혀 쓰지 못했는지와 동의했는지는 묻지 않은 부당이득의 나머지 요건(약한 목표).
[법리 coowner_gain] `UnjustGain`에서 온 것이다(2000다13948, 2002다9738). -/
def GainElements (w : World) : Prop :=
  w.claimantCoOwner = some true ∧ w.exclusive = some true ∧
  (w.party = some .coOwner ∨
   (w.party = some .licensee ∧ BackedByMinority w ∧ w.decidedForParty = some false) ∨
   (w.party = some .stranger ∧ ¬ w.partyTitle))

/-- 집합건물의 대지: 대지 지분만 가지고 대지를 전혀 쓰지 못하는 공유자에게 구분소유자인 공유자들이 지분만큼 돌려주어야 한다.
[법리 unit_land_gain] 2022. 8. 25. 전의 해석이다(2010다108210, 2011다58701). 2017다257067 전원합의체 판결은 전유부분 면적 비율에
맞는 대지 지분을 가진 구분소유자에게는 구할 수 없다고 바꾸었다. 그날부터의 결론은 말하지 않는다. 무상 사용의 동의·특약이 있으면 아니다. -/
def UnitLandGainAt (d : Date) (w : World) : Prop :=
  d < 20220825 ∧ w.unitLand = some true ∧ w.claimantCoOwner = some true ∧ w.party = some .coOwner ∧
  w.exclusive = some true ∧ w.claimantUsesNone = some true ∧ w.claimantConsented ≠ some true

/-- 허락받은 제3자의 점유가 과반수 지분에 터 잡아 부당이득이 아니다(2002다9738). -/
def LawfulLicensee (w : World) : Prop :=
  w.party = some .licensee ∧ (BackedByMajority w ∨ w.decidedForParty = some true)

/-! ## 처분·변경·관리·보존: 제263조, 제264조, 제265조 -/

/-- 처분이나 변경이다(제264조).
[법리] 나대지에 건물을 새로 짓는 것은 관리의 범위를 넘는다(2000다33638). -/
def Disposal (w : World) : Prop :=
  w.act = some .sale ∨ w.act = some .encumber ∨ w.act = some .buildOnBareLand ∨ w.act = some .demolish ∨
  (w.act = some .other ∧ w.isDisposal)

/-- 관리 사항이다(제265조 본문).
[법리] 임대, 임대차의 해지·갱신 거절은 관리행위다(2010다37905). 사용·수익의 구체적 방법을 정하는 것도 같다(2002다9738). -/
def Management (w : World) : Prop :=
  w.act = some .lease ∨ w.act = some .endLease ∨ w.act = some .assignUse ∨
  (w.act = some .other ∧ w.isManagement ∧ ¬ w.isDisposal)

/-- 행위가 공유물 전부에 관하여 다른 공유자에게도 효력이 있다.
처분·변경은 전원의 동의, 관리는 지분의 과반수가 있어야 한다. -/
def ActEffective (w : World) : Prop :=
  (Disposal w ∧ w.allConsent = some true) ∨ (Management w ∧ ApprovedByMajority w)

/-- 행위가 공유물 전부에 관한 효력을 갖추지 못했다(자기 지분 범위의 효력은 말하지 않는다): 처분·변경인데 동의하지 않은 공유자가 있거나, 관리인데 찬성 지분이 과반수에 못 미친다. -/
def ActIneffective (w : World) : Prop :=
  (Disposal w ∧ w.allConsent = some false) ∨ (Management w ∧ NotApprovedByMajority w)

/-- 자기 지분의 처분은 다른 공유자의 동의 없이 유효하다(제263조 앞부분). -/
def OwnShareFree (w : World) : Prop := w.act = some .ownShare

/-- 원인무효 등기의 말소를 공유자가 혼자 구하는 청구의 공통 요건(약한 목표의 재료). -/
def SoloCancel (w : World) : Prop :=
  w.claimantCoOwner = some true ∧ w.solo = some .cancelVoidReg ∧ w.regVoid

/-- 보존행위로 되는 말소청구다.
[법리] 등기로 자신의 지분이 침해된 공유자에 한한다(2023다273206).
[법리] 다른 공유자의 이해와 충돌하면 보존행위가 될 수 없다(93다54736, 2014다49425). -/
def Preserving (w : World) : Prop :=
  w.regHitsClaimant = some true ∧ w.conflictsOthers = some false

/-- 공유자가 혼자서 공유물 전부에 관하여 말소를 구할 수 있다(제265조 단서 보존행위).
[법리] 제3자 앞으로 된 원인무효 등기는 공유자 한 사람이 전부의 말소를 구할 수 있다(92다52870).
등기명의자도 공유자면 그의 지분을 뺀 나머지에 대해서만 된다(`SoloExceptShare`). -/
def SoloWhole (w : World) : Prop :=
  SoloCancel w ∧ Preserving w ∧ w.party = some .stranger

/-- 등기명의자가 다른 공유자여서 그 사람의 지분을 뺀 나머지에 관하여 말소를 구할 수 있다(87다카961). -/
def SoloExceptShare (w : World) : Prop :=
  SoloCancel w ∧ Preserving w ∧ w.party = some .coOwner

/-- 위 둘에서 보존행위의 한계(`Preserving`)를 묻지 않은 나머지 요건(약한 목표). -/
def SoloWholeElements (w : World) : Prop := SoloCancel w ∧ w.party = some .stranger
def SoloExceptElements (w : World) : Prop := SoloCancel w ∧ w.party = some .coOwner

/-- 등기가 다른 공유자의 지분에만 마쳐졌거나 다른 공유자의 이해와 충돌해 보존행위로 말소 등을 구할 수 없다.
[법리 harmed_owner_only] 등기로 자신의 지분이 침해된 공유자에 한한다(2009다67429, 2023다273206).
[법리 preservation_conflict] 다른 공유자의 이해와 충돌하면 보존행위가 아니다(93다54736). -/
def SoloNotPreserving (w : World) : Prop :=
  w.solo = some .cancelVoidReg ∧ (w.regHitsClaimant = some false ∨ w.conflictsOthers = some true)

/-- 보존행위가 아니어서 혼자 공유물 전부에 관하여 청구할 수 없고 자기 지분에 그친다.
[법리] 다른 공유자의 지분권을 대외적으로 주장하는 것은 보존행위가 아니다(94다35008). 자기 권리관계에 영향이 있어
다른 공유자의 지분 확인을 구할 이익이 따로 있는 경우는 여기서 다루지 않는다.
금전채권은 지분 비율로 나뉘어 귀속한다(제263조, 2021다257255). -/
def SoloOwnShareOnly (w : World) : Prop :=
  w.solo = some .assertOthersShare ∨ w.solo = some .money

/-- 공유자가 혼자 구한 차임 상당 부당이득은 한 달 `amt`원까지만 받는다.
[법리 money_divided] 공유자는 특단의 사정이 없는 한 지분에 대응하는 비율의 범위에서만 구할 수 있다(78다2088, 2021다257255).
불가분채권이 되려면 급부를 성질이나 의사표시로 나눌 수 없어야 하는데(제409조) 돈은 성질로는 나눌 수 있으므로, 남는 특단의 사정은
나누지 않기로 한 의사표시다. 다른 공유자의 몫은 소송대리인이나 선정당사자가 아니면 구할 수 없다(2021다257255 s26). -/
def MoneyOwnPart (amt : Nat) (w : World) : Prop :=
  w.claimantCoOwner = some true ∧ w.solo = some .money ∧ w.claimsForOthers = some false ∧
  w.indivisibleAgreed ≠ some true ∧
  ∃ n d t, w.claimantShare = some (.frac n d) ∧ w.monthlyGain = some t ∧ 0 < d ∧ amt * d = t * n

/-- 공유자 일부가 제3자를 상대로 다른 공유자의 지분의 확인을 구하는 것은 보존행위가 아니고 확인의 이익이 없다.
[법리 others_share_not_preservation] 다른 공유자의 지분권을 대외적으로 주장하는 것은 보존행위가 아니다(94다35008, 2009다67429).
[법리 confirm_interest] 남의 권리관계의 확인이므로 그것이 자기의 권리관계에 영향을 미치는 경우에 한하여 확인의 이익이 있다
(94다35008, 2025다211120). -/
def NoConfirmInterest (w : World) : Prop :=
  w.solo = some .assertOthersShare ∧ w.affectsOwnRight ≠ some true

/-- 관리 특약이 그 사람을 묶는다.
[법리] 특약은 특정승계인에게도 승계되지만, 지분권의 본질적 부분을 침해하면 그 사실을 알고 취득했다는 등의
특별한 사정이 없는 한 승계되지 않는다(2009다54294). -/
def PactBinds (w : World) : Prop :=
  w.pact = some true ∧
  (w.pactSuccessor = some false ∨ (w.pactSuccessor = some true ∧ (¬ w.pactGutsShare ∨ w.successorKnew = some true)))

/-- 특약이 두 쪽 승계인을 모두 묶는다: 사용을 내준 쪽의 지분을 이어받은 청구인(`PactBinds`)과, 사용권을 얻은 쪽의 지분을 이어받은
상대방. [법리 pact_succession] 특약은 특정승계인에게 승계된다(2005다1827, 2009다54294). 승계되지 않는 예외는 특약이 그 승계인의
지분권을 침해하는 경우여서, 사용권을 얻은 쪽의 승계인에게는 문제 되지 않는다. -/
def PactBindsBoth (w : World) : Prop := PactBinds w ∧ w.beneficiarySuccessor = some true

/-- 본질적 부분을 침해하는 특약이고 승계인이 알고 취득한 것이 아니어서 묶이지 않는다. -/
def PactNotBinding (w : World) : Prop :=
  w.pact = some true ∧ w.pactSuccessor = some true ∧ w.pactGutsShare ∧ w.successorKnew = some false

/-! ## 부담과 지분의 귀속: 제266조, 제267조 -/

/-- 공유자 사이의 상환: 관리비용 등을 치른 공유자가 다른 공유자에게 지분 비율만큼 구한다(제266조 제1항). -/
def CostShared (w : World) : Prop :=
  w.claimantCoOwner = some true ∧ w.party = some .coOwner ∧ w.costPaid = some true ∧ w.isCost

/-- 제3자에 대한 관리비용 책임은 계약으로 정해진다. 지분 비율 부담은 내부 관계일 뿐이다 [법리](2009다54034). -/
def OuterLiable (w : World) : Prop := w.contractParty = some true

/-- 부담을 1년 이상 지체한 공유자의 지분 매수(제266조 제2항).
[법리] 매수하려면 지분 전부의 매매대금을 제공해야 한다(92다25656). -/
def BuyOut (w : World) : Prop :=
  w.claimantCoOwner = some true ∧ (∃ m, w.delayMonths = some m ∧ 12 ≤ m) ∧ w.priceTendered = some true

/-- 매수할 수 없다: 지체가 1년에 못 미치거나 지분 전부의 가액을 제공하지 않았다고 인정되었다. -/
def BuyOutRefused (w : World) : Prop :=
  (∃ m, w.delayMonths = some m ∧ m < 12) ∨ w.priceTendered = some false

/-- 지분이 다른 공유자에게 옮겨 갔다(제267조).
[법리] 포기는 법률행위여서 부동산이면 등기해야 물권변동이 생긴다(2015다52978).
상속인 없는 사망은 법률의 규정에 따른 귀속이다(제187조). -/
def ShareAccrued (w : World) : Prop :=
  (w.waived = some true ∧ w.waiverRegistered = some true) ∨ w.heirlessDeath = some true

/-- 포기했지만 등기하지 않아 아직 옮겨 가지 않았다[법리 waiver_registration](2015다52978, 제186조). 상속인 없는 사망도 아니라는 인정은 따로 요구하지 않는다:
이 술어는 "포기로는" 옮겨 가지 않았다고만 말한다. -/
def WaiverPending (w : World) : Prop :=
  w.waived = some true ∧ w.waiverRegistered = some false

/-! ## 분할 청구와 불분할 약정: 제268조 -/

/-- 윤년. -/
def leap (y : Nat) : Bool := (y % 4 == 0 && y % 100 != 0) || y % 400 == 0

/-- 불분할 기간의 말일. 약정한 날(갱신한 날)부터 5년을 넘지 못한다(제268조 제1항 단서·제2항).
* 초일을 넣지 않으므로(제157조) 말일은 `y`년 뒤 같은 달 같은 날이다(제160조 제2항). `YYYYMMDD`에서 연 자리에 더한다.
* 평년 2월 28일의 약정은 기산일이 3월 1일이어서, 끝나는 해가 윤년이면 말일이 2월 29일이다.
* 윤년 2월 29일의 약정도 기산일이 3월 1일이다. 끝나는 해가 평년이면 값이 실제로 없는 2월 29일이 되지만,
  2월 28일까지 효력이 있고 3월 1일부터 끝난 것이 되어 비교 결과는 맞다.
* 5년을 넘게 약정하면 5년으로 줄여 본다. 조문은 그 효과를 적지 않아 문언에서 끌어낸 해석이다(확신 낮음). -/
def noPartEnd (a y : Nat) : Date :=
  let e := a + min y 5 * 10000
  if a % 10000 = 228 ∧ leap (a / 10000) = false ∧ leap (e / 10000) = true then e + 1 else e

/-- 불분할 약정이 기준일에 효력이 있고, 청구인에게 주장할 수 있다.
등기하지 않은 약정은 지분을 특정승계한 청구인에게 주장하지 못하므로(부동산등기법 제67조) `noPartOpposable`을 요구한다. -/
def NoPartitionActive (w : World) : Prop :=
  w.noPartOpposable = some true ∧
  ∃ a y d, w.noPartOn = some a ∧ w.noPartYears = some y ∧ w.asOf = some d ∧ a ≤ d ∧ d ≤ noPartEnd a y

/-- 불분할 약정이 없거나 기간이 끝났다고 인정되었다. -/
def NoPartitionOver (w : World) : Prop :=
  w.noPartAgreed = some false ∨
  ∃ a y d, w.noPartOn = some a ∧ w.noPartYears = some y ∧ w.asOf = some d ∧ noPartEnd a y < d

/-- 토지의 구분소유적 공유(상호명의신탁): 특정 부분으로 나누어 각자 배타적으로 쓰기로 합의하고 그렇게 쓰면서
등기만 공유지분으로 했다. [법리](91다44216, 2011다42430). 이 관계에서는 공유물분할이 아니라 명의신탁 해지를
원인으로 한 지분이전등기를 구해야 한다. 법원의 결론("상호명의신탁관계가 성립")이 아니라 개별 사실로 받는다. -/
def SpecificOwnership (w : World) : Prop :=
  w.isLand = some true ∧ w.dividedByAgreement = some true ∧ w.dividedUse = some true ∧ w.shareRegOnly = some true

/-- 구분소유적 공유관계에 있는 사람은 공유물분할을 구할 수 없다.
[법리 specific_ownership] 특정 부분으로 나누어 쓰기로 하고 등기만 공유지분으로 한 것이 구분소유적 공유관계다(91다44216, 2006다68810).
[법리 specific_succession] 특정 부분을 현상대로 사면서 공유지분등기를 받은 사람에게 그 관계가 승계된다(2006다68810).
[법리 specific_no_partition] 그 관계에서는 명의신탁 해지를 원인으로 지분이전등기를 구할 수 있을 뿐이다(2022다229219, 2006다84171). -/
def SpecificBarsPartition (w : World) : Prop := SpecificOwnership w ∧ w.heldSpecificPart = some true

/-- 구분소유적 공유에서 청구인의 특정 부분에 관한 상대방 명의의 지분등기는 명의신탁등기다.
[법리 specific_ownership] `SpecificOwnership`과 같다(2006다68810). [법리 specific_succession] 전전매수인에게도 승계된다.
[법리 specific_share_trust] 특정 부분 이외의 부분에 관한 등기는 상호 명의신탁을 하고 있는 것이다(93다42986, 2000다33638). -/
def ShareRegTrust (w : World) : Prop :=
  SpecificOwnership w ∧ w.heldSpecificPart = some true ∧ w.party = some .coOwner ∧ w.disputedUsedBy = some .claimant

/-- 인정사실 하나로 분할의 소가 막힌다(약한 목표).
* [법리] 공유지분권이 아니라 특정 부분의 소유권을 내세우면 분할을 구할 수 없다(88다카10517, 95다8430).
* [법리] 이미 분할 협의가 성립했으면 분할의 소를 낼 수 없다(94다30348, 제269조 제1항).
* [법리 necessary_parties] 공유자 전원이 당사자가 되어야 하는 고유필수적 공동소송이다(2003다44615_44622). 변론종결 전에 지분이 이전되었는데
  이전받은 사람이 당사자가 되지 않았으면 소송 전부가 부적법하다(2013다78556, 2020다210686). -/
def PartitionBarred (w : World) : Prop :=
  w.claimsAsCoOwner = some false ∨ w.agreementReached = some true ∨ w.allParties = some false

/-- 금전채권자의 대위 분할청구가 막힌다. 판례가 바뀌어 선고일로 나눈다.
[법리] 2020. 5. 21.부터: 극히 예외적인 경우가 아니면 보전의 필요성이 없다(2018다879 전원합의체).
그 전에는 허용한 판결이 있다(2013다56297). 그 전의 결론은 말하지 않는다. -/
def SubrogationBarred (d : Date) (w : World) : Prop :=
  20200521 ≤ d ∧ w.byMoneyCreditor = some true ∧ ¬ w.subrogationNeed

/-- 분할의 소를 낼 수 있다: 공유자이고, 협의가 성립하지 않았고(제269조 제1항), 불분할 약정이 없거나 끝났다. -/
def PartitionSuit (w : World) : Prop :=
  w.claimantCoOwner = some true ∧ w.agreementReached = some false ∧ NoPartitionOver w ∧
  w.claimsAsCoOwner = some true ∧ w.allParties = some true ∧ w.byMoneyCreditor = some false ∧ ¬ SpecificOwnership w

/-- 불분할 약정이 없다는 인정까지는 받지 않은 분할 청구(약한 목표). -/
def PartitionElements (w : World) : Prop :=
  w.claimantCoOwner = some true ∧ w.agreementReached = some false

/-! ## 분할의 방법: 제269조 -/

/-- 경매를 명할 수 있다(제269조 제2항). -/
def AuctionAllowed (w : World) : Prop := w.inKindImpracticable ∨ w.severeLoss

/-- [법리] 가격배상(전면적 가액보상)도 현물분할의 하나로 허용된다(2004다30583). -/
def CompensationAllowed (w : World) : Prop := w.awardProper ∧ w.compensationFair

/-- 명한 분할 방법이 위법하다.
* 경매인데 현물분할이 곤란하지도 않고 가액이 현저히 줄 염려도 없다(제269조 제2항).
* [법리] 현물분할인데 현물로 나눌 수 없거나 현저한 감손 염려가 있다(92다30603).
* 가격배상인데 상당성이나 공평의 요건이 없다(2004다30583).
* [법리] 분할을 구한 공유자의 지분 일부를 상대방과의 공유로 남겼다. 반대했는지는 묻지 않는다(2009다79811).
* [법리 no_forced_coownership] 한쪽 사람들이 원하지 않는데 그들끼리 공유로 남겼다(청구인들 2014다88888, 상대방들 2014다233428). 바탕은 두 법리다.
  [법리 sole_each] 현물분할이면 각 공유자의 단독소유권을 인정하는 판결을 해야 한다(93다27819).
  [법리 leave_if_unwilling] 공유로 남길 수 있는 것은 분할을 원하지 않는 나머지 공유자다(91다27228, 93다27819).
* [법리] 현물분할의 결과가 지분 비율의 가치와 맞지 않는데 돈으로 조정하지도 않았다(92다30603, 91다27228). -/
def MethodUnlawful (w : World) : Prop :=
  (w.method = some .auction ∧ ¬ AuctionAllowed w) ∨
  (w.method = some .inKind ∧ AuctionAllowed w) ∨
  (w.method = some .compensation ∧ ¬ CompensationAllowed w) ∨
  ((w.method = some .inKind ∨ w.method = some .compensation) ∧
    (w.claimantLeftWithOpponent = some true ∨ (w.sameSideLeft = some true ∧ w.leftOpposed = some true))) ∨
  (w.method = some .inKind ∧ w.valueMatchesShare = some false ∧ w.moneyAdjusted = some false)

/-- 공유관계를 제대로 풀었다: 청구인을 상대방과의 공유에 남기지 않았고, 남은 사람들은 반대하지 않았다. -/
def Severed (w : World) : Prop :=
  w.claimantLeftWithOpponent = some false ∧ (w.sameSideLeft = some false ∨ w.leftOpposed = some false)

/-- 분할을 명한 목적물이 분할의 대상을 넘었다. 제268조·제269조는 공유물의 분할을 정한다.
[법리] 분할의 대상이 되는 것은 어디까지나 공유물이다(98다17183, 2002다4580). -/
def BeyondCommon (w : World) : Prop := w.method = some .auction ∧ w.nonCommonIncluded = some true

/-- 경매에 의한 분할을 할 수 없는 건물에 경매를 명했다. 민사집행법 제81조 제1항 제2호 단서는 미등기 건물의 경매신청에
건축허가나 건축신고를 증명할 서류를 붙이게 하고, 제274조 제1항·제268조가 이를 공유물분할을 위한 경매에도 쓰게 한다.
[법리] 그래서 허가도 신고도 없이 지은 미등기 건물은 경매로 분할할 수 없다(2011다69190 s13. 조문은 붙일 서류만 말한다). -/
def AuctionUnavailable (w : World) : Prop :=
  w.method = some .auction ∧ w.buildingRegistered = some false ∧ w.buildingPermitted = some false

/-- 명한 분할 방법이 적법하다. 경매는 가격배상으로 풀 수 있는 경우가 아니어야 한다(제269조 제2항의 보충성).
공유물이 아닌 것까지 경매하거나 경매할 수 없는 건물이면 적법하지 않다(2027-01에 더한 조건). -/
def MethodLawful (w : World) : Prop :=
  (w.method = some .auction ∧ AuctionAllowed w ∧ ¬ CompensationAllowed w ∧ ¬ BeyondCommon w ∧ ¬ AuctionUnavailable w) ∨
  (w.method = some .compensation ∧ CompensationAllowed w ∧ Severed w) ∨
  (w.method = some .inKind ∧ ¬ AuctionAllowed w ∧ Severed w ∧
    (w.valueMatchesShare = some true ∨ w.moneyAdjusted = some true))

/-- 적법한 방법과 위법한 방법은 겹치지 않는다(현물분할에서 가치가 맞는다고도, 안 맞고 조정도 없다고도 한 모순 제외는
값 필드가 하나씩이어서 저절로 된다). -/
theorem not_unlawful_of_lawful (w : World) (h : MethodLawful w) : ¬ MethodUnlawful w := by
  rintro u
  rcases h with ⟨m, ha, -⟩ | ⟨m, hc, h1, h2⟩ | ⟨m, ha, ⟨h1, h2⟩, h3⟩ <;>
    simp_all [MethodUnlawful] <;> rcases h2 with h2 | h2 <;> simp_all <;> rcases h3 with h3 | h3 <;> simp_all

/-! ## 분할의 효과: 제270조, 제186조, 제187조 -/

/-- 분할로 각자 단독소유권을 얻었다.
현물분할을 명한 확정판결은 등기 없이(제187조), 협의나 분할 소송에서 한 조정은 등기해야(제186조) 효력이 생긴다
[법리](2011두1917 전원합의체). 경매를 명한 판결은 매각되어 대금을 낼 때까지 소유관계를 바꾸지 않으므로 넣지 않았다. 가격배상을 명한
판결의 물권변동 시기도 확인하지 못해 넣지 않았다. -/
def SoleOwnership (w : World) : Prop :=
  (w.partitionBy = some .judgment ∧ w.method = some .inKind) ∨
  ((w.partitionBy = some .agreement ∨ w.partitionBy = some .mediation) ∧ w.partitionRegistered = some true)

/-- 협의나 조정만 있고 등기가 없어 아직 단독소유가 아니다(제186조).
[법리 mediation_needs_registration] 분할 소송에서 현물로 나누기로 한 조정도 형성판결과 같지 않아 등기해야 한다(2011두1917 전원합의체). -/
def StillCoOwned (w : World) : Prop :=
  (w.partitionBy = some .agreement ∨ w.partitionBy = some .mediation) ∧ w.partitionRegistered = some false

/-- [법리] 현물분할이 되어도 분할 전 한 공유자의 지분에 있던 저당권은 특약이 없으면 분할된 각 부분에 지분 비율대로
남는다(88다카24868). 특약이 없었다는 인정을 요구한다. -/
def MortgageRemains (w : World) : Prop :=
  w.shareMortgage = some true ∧ w.mortgagePact = some false ∧ SoleOwnership w

/-! ## 2027-01에 더한 규칙

위의 정의는 `MethodLawful`의 경매 갈래에 `BeyondCommon`·`AuctionUnavailable`이 아니라는 조건을 더한 것(더 좁힘, 이를 쓰는
증명은 없다) 말고는 바꾸지 않았다. 그 두 술어는 `MethodLawful` 앞에 있다. -/

/-- 구분소유적 공유에서 상대방의 특정 부분은 인도·철거를 구할 수 없다.
[법리 specific_part_exclusive] 지분권자는 내부관계에서 특정 부분에 한하여 소유권을 취득하고 이를 배타적으로 사용·수익한다(93다42986).
[법리 specific_succession] 특정 부분을 처분하면서 그 표상으로 지분을 이전하면 구분소유적 공유관계가 승계된다(2006다68810).
다툰 부분이 상대방의 부분이라는 것은 받지 않고 끌어낸다: 각자 쓰고 있는 현황대로 나누기로 합의했고 상대방이 그 부분을 쓰고 있다. -/
def OpponentPartKept (w : World) : Prop :=
  SpecificOwnership w ∧ w.heldSpecificPart = some true ∧ w.boundaryAsUsed = some true ∧
  w.disputedUsedBy = some .opponent

/-- 분할 판결에서 등기의 말소를 명한 것이 위법하다.
[법리] 공유물분할의 소에서 법원의 재량으로도 등기의무자(등기명의인이거나 그 포괄승계인)가 아닌 사람에게 등기의
말소를 명할 수 없다(2018다241410). 자기 지분에 남 앞으로 등기를 마쳐 준 지분권자는 등기의무자가 아니다. -/
def CancelOrderUnlawful (w : World) : Prop := w.cancelTarget = some .grantor

/-- 항소심의 심판이 위법하다(분할의 당부는 말하지 않는다).
[법리] 공유물분할의 소는 고유필수적 공동소송이고(99다31124), 필수적 공동소송에서 공동소송인 일부의 상소는 전원에게
효력이 미치므로 상소심은 전원에 대하여 심리·판단해야 한다(민사소송법 제67조, 68다414, 2003다44615). -/
def AppealTrialUnlawful (w : World) : Prop :=
  w.partitionAction = some true ∧ w.allAppealed = some false ∧ w.nonAppellantsTried = some false

/-- 공동으로 점유·사용한 사람 각자가 부당이득 전부를 돌려주어야 한다.
[법리] 여러 사람이 공동으로 법률상 원인 없이 남의 재산을 사용한 경우의 반환채무는 특별한 사정이 없는 한
불가분채무여서 각자가 전부를 이행해야 한다(80다2587, 92누2202). 부당이득이 되는지는 `gainEstablished`로 받는다.
집합건물의 여러 구분소유자 사이의 관계는 말하지 않는다: 실무는 나눌 수 있는 채무로 본다(2017다257067). -/
def JointGainWhole (w : World) : Prop :=
  w.jointlyUsed = some true ∧ w.gainEstablished ∧ w.jointSpecial ≠ some true

/-- 점유취득시효가 완성되었다(제245조 제1항): 20년간 소유의 의사로 평온·공연하게 점유했다.
[법리 mistaken_boundary] 토지를 매수하면서 인접 토지의 일부를 매수한 토지에 속하는 것으로 믿고 점유했으면 그 점유는 소유의 의사에
기한 것이다(92다2844, 98다32878). 그래서 소유의 의사는 받지 않고 그렇게 믿었다는 인정에서 끌어낸다. -/
def PrescriptionMet (w : World) : Prop :=
  w.believedOwn = some true ∧ w.peaceful = some true ∧ ∃ y, w.possessedYears = some y ∧ 20 ≤ y

/-- 과반수 지분의 시효를 완성한 점유자에게 점유배제(인도·철거)를 구할 수 없다.
[법리 prescriber_majority] 시효완성 당시의 공유자 일부로부터 과반수에 미치지 못하는 지분을 취득한 사람은, 나머지 과반수 지분에 관하여
이전등기를 받아 과반수 지분권자가 될 지위에 있는 점유자에게 점유배제를 구할 수 없다(95다24586. 청구인이 완성 당시 나머지 지분의
등기명의인이기도 한 경우까지는 2000다33638만 말한다).
과반수 지분권자라도 관리의 범위를 넘어 쓸 수는 없으므로(2000다33638) 그렇지 않을 것을 요구한다. -/
def PrescriberKeeps (w : World) : Prop :=
  w.exclusive = some true ∧ PrescriptionMet w ∧ (∃ s, w.prescribedShare = some s ∧ s.Majority) ∧
    (∃ r, w.residualShare = some r ∧ r.Minority) ∧ ¬ w.useExceedsManagement

/-- 등기명의인이 공유자인데 산 것처럼 관계서류를 위조하여 마친 등기이고, 다툰 부분은 다른 공유자의 지분이다.
[법리 void_beyond_own] 상속인 한 사람이 권한 없이 공동상속재산 전부에 관하여 마치게 한 등기는 그의 상속지분을 넘는 부분이 원인무효다(91다21671).
위조서류로 마친 등기도 명의자가 진정한 권리자이면 실체관계에 부합하여 유효하지만(65다365), 그 부분의 권리자가 다른 공유자라는
인정이 있으면(`forOthersShare`) 그 예외는 들어갈 자리가 없다. -/
def ForgedBeyondOwn (w : World) : Prop :=
  w.regForged = some true ∧ w.party = some .coOwner ∧ w.forOthersShare = some true

/-- 등기명의인이 공유자일 때, 다른 공유자의 지분에 관해서도 보존행위로 말소를 구할 수 있다.
[법리 cancel_all_but_registrant] 공유자(공동상속인) 한 사람은 등기명의인의 지분을 뺀 나머지 전부의 말소를 구할 수 있다
(87다카961, 81다464, 2014다49425).
[법리 preservation_conflict] 그 행사가 다른 공유자의 이해와 충돌하면 보존행위가 될 수 없다(93다54736). 충돌이 드러났으면 아니라는
조건으로 둔다. -/
def OthersPartCancel (w : World) : Prop :=
  w.claimantCoOwner = some true ∧ w.solo = some .cancelVoidReg ∧ (w.regVoid ∨ ForgedBeyondOwn w) ∧
  w.regHitsClaimant = some true ∧ w.party = some .coOwner ∧ w.forOthersShare = some true ∧
  w.conflictsOthers ≠ some true ∧ w.conflictShown ≠ some true

/-- `OthersPartCancel`에서 충돌한다고 볼 자료가 없다는 판시까지 있는 경우
([법리 cancel_all_but_registrant] 87다카961, 2014다49425. [법리 preservation_conflict] 93다54736). 충돌이 없다고 단정하는 것은 아니다(약한 목표). -/
def SoloOthersPart (w : World) : Prop :=
  SoloCancel w ∧ w.regHitsClaimant = some true ∧ w.party = some .coOwner ∧
    w.forOthersShare = some true ∧ w.conflictShown = some false

/-- 보증금 자체의 지분 비율 상당액은 구할 수 없다.
[법리] 공유자가 다른 공유자의 동의 없이 공유물을 임대했으면 부당이득 반환이나 손해배상의 범위는 차임 상당액이고,
임대차보증금 자체에 대한 지분 비율 상당액은 구할 수 없다(91다23639, 94다15318, 2018다261889). -/
def DepositBarred (w : World) : Prop :=
  w.claimantCoOwner = some true ∧ w.party = some .coOwner ∧ w.leasedByParty = some true ∧
    w.leaseConsented = some false ∧ w.moneySought = some .depositShare

/-! ## 규칙에 관한 일반 정리 -/

theorem Holding.not_majority_of_minority {s : Holding} (h : s.Minority) : ¬ s.Majority := by
  cases s <;> simp_all [Holding.Minority, Holding.Majority, Share.Minority, Share.Majority]

theorem backed_excl (w : World) (h : BackedByMajority w) : ¬ BackedByMinority w := by
  rintro ⟨s, hs, hm⟩
  obtain ⟨t, ht, hM⟩ := h
  rw [hs] at ht; cases ht
  exact Holding.not_majority_of_minority hm hM

theorem claimant_excl (w : World) (h : ClaimantMinority w) : ¬ ClaimantMajority w := by
  rintro ⟨s, hs, hM⟩
  obtain ⟨t, ht, hm⟩ := h
  rw [hs] at ht; cases ht
  exact Holding.not_majority_of_minority hm hM

/-- 상대방의 점유가 과반수 지분에 터 잡으면 어느 시기에도 인도를 구하지 못한다(청구인 쪽의 관리 결정이 없는 한). -/
theorem not_deliveryAt_of_backed (d : Date) (w : World)
    (hp : w.party = some .coOwner ∨ w.party = some .licensee) (h : BackedByMajority w)
    (hd : w.decidedForClaimant ≠ some true) : ¬ DeliveryAt d w := by
  have hb := backed_excl w h
  have hs : w.party ≠ some .stranger := by rcases hp with hp | hp <;> simp [hp]
  unfold DeliveryAt; split
  · rintro ⟨-, o | o | o | o⟩
    · exact hs o.1
    · exact hb o.2.2.1
    · exact hb o.2.2.1
    · exact hd o.2.2
  · rintro ⟨-, o | o | o⟩
    · exact hs o.1
    · exact hb o.2.2.1
    · exact hd o.2.2

/-- 상대방의 점유가 과반수 지분에 터 잡고 그 사용이 관리의 범위를 넘지 않으면 방해배제도 구하지 못한다.
[법리 majority_manages] 과반수 지분권자와 그에게서 허락받은 점유자에 대하여 소수지분권자는 철거·퇴거 등 점유배제를 구할 수 없다
(2002다9738, 2009다22235). 관리의 범위를 넘는 사용은 빼 두었다(2000다33638 괄호). -/
theorem not_exclusion_of_backed (w : World)
    (hp : w.party = some .coOwner ∨ w.party = some .licensee) (h : BackedByMajority w)
    (hu : ¬ w.useExceedsManagement) : ¬ Exclusion w := by
  have hb := backed_excl w h
  have hs : w.party ≠ some .stranger := by rcases hp with hp | hp <;> simp [hp]
  rintro ⟨-, o | o | o | o⟩
  · exact hs o.1
  · exact hb o.2.2.1
  · exact hb o.2.2.1
  · exact hu o.2.2.1

/-- 새 해석: 소수지분권자는 공유자 쪽 점유자에게 인도를 구하지 못한다. 자기가 점유하기로 한 관리 결정이 있으면 다르다.
[법리 new_minority_no_delivery] 2018다287522 전원합의체. -/
theorem not_deliveryNew_of_minority (w : World) (hp : w.party = some .coOwner ∨ w.party = some .licensee)
    (hm : ClaimantMinority w) (hd : w.decidedForClaimant ≠ some true) : ¬ DeliveryNew w := by
  rintro ⟨-, h | h | h⟩
  · rcases hp with hp | hp <;> simp [hp] at h
  · exact claimant_excl w hm h.2.1
  · exact hd h.2.2

/-! ## 경계와 반례의 확인 -/

/-- 꼭 2분의 1은 과반수가 아니다. -/
example : ¬ (Share.mk 1 2).Majority := by decide
example : (Share.mk 1 2).Minority := by decide
example : (Share.mk 51 100).Majority := by decide
/-- 분모가 0인 값은 과반수 미달로 치지 않는다. -/
example : ¬ (Share.mk 0 0).Minority := by decide

/-- 모델을 적을 때 쓰는 기본값. -/
def World.base : World where
  claimantCoOwner := none
  claimantShare := none
  party := none
  backingShare := none
  exclusive := none
  decidedForParty := none
  claimantConsented := none
  claimantUsesNone := none
  act := none
  approving := none
  allConsent := none
  solo := none
  regHitsClaimant := none
  conflictsOthers := none
  pact := none
  pactSuccessor := none
  successorKnew := none
  costPaid := none
  delayMonths := none
  priceTendered := none
  contractParty := none
  waived := none
  waiverRegistered := none
  heirlessDeath := none
  asOf := none
  noPartOn := none
  noPartYears := none
  noPartAgreed := none
  noPartOpposable := none
  dividedByAgreement := none
  dividedUse := none
  shareRegOnly := none
  isLand := none
  claimsAsCoOwner := none
  agreementReached := none
  allParties := none
  byMoneyCreditor := none
  method := none
  claimantLeftWithOpponent := none
  sameSideLeft := none
  leftOpposed := none
  valueMatchesShare := none
  moneyAdjusted := none
  partitionBy := none
  partitionRegistered := none
  shareMortgage := none
  mortgagePact := none
  heldSpecificPart := none
  boundaryAsUsed := none
  disputedUsedBy := none
  cancelTarget := none
  partitionAction := none
  allAppealed := none
  nonAppellantsTried := none
  jointlyUsed := none
  prescribedShare := none
  residualShare := none
  nonCommonIncluded := none
  forOthersShare := none
  conflictShown := none
  leasedByParty := none
  leaseConsented := none
  moneySought := none
  decidedForClaimant := none
  useAgreementShown := none
  unitLand := none
  believedOwn := none
  possessedYears := none
  peaceful := none
  jointSpecial := none
  monthlyGain := none
  claimsForOthers := none
  indivisibleAgreed := none
  affectsOwnRight := none
  beneficiarySuccessor := none
  regForged := none
  buildingRegistered := none
  buildingPermitted := none
  gainEstablished := False
  partyTitle := False
  useExceedsManagement := False
  isManagement := False
  isDisposal := False
  regVoid := False
  pactGutsShare := False
  isCost := False
  inKindImpracticable := False
  severeLoss := False
  awardProper := False
  compensationFair := False
  subrogationNeed := False

/-- 1/2 지분권자끼리, 협의 없이 상대가 혼자 점유하는 사안. -/
def World.halfHalf : World :=
  { World.base with
    claimantCoOwner := some true, claimantShare := some (.frac 1 2), party := some .coOwner
    backingShare := some (.frac 1 2), exclusive := some true, decidedForParty := some false }

/-- 같은 사실이라도 전원합의체 선고 전날까지는 인도청구가 되고 선고일부터는 안 된다. 방해배제는 그대로 된다. -/
example : DeliveryAt 20200520 .halfHalf := by
  simp [DeliveryAt, DeliveryOld, UnbackedExclusive, BackedByMinority,
    World.halfHalf, World.base, Holding.Minority, Share.Minority]
example : ¬ DeliveryAt 20200521 .halfHalf := by
  have : ¬ DeliveryNew .halfHalf := not_deliveryNew_of_minority _ (Or.inl rfl)
    ⟨_, rfl, by simp [Holding.Minority, Share.Minority]⟩ (by simp [World.halfHalf, World.base])
  simpa [DeliveryAt] using this
example : Exclusion .halfHalf := by
  simp [Exclusion, UnbackedExclusive, BackedByMinority,
    World.halfHalf, World.base, Holding.Minority, Share.Minority]

/-- 같은 51/100이라도 상대방의 사용을 정한 협의가 있으면 이 규칙으로는 인도를 구하지 못한다. -/
example : ¬ DeliveryAt 20200521 { World.base with
    claimantCoOwner := some true, claimantShare := some (.frac 51 100)
    party := some .coOwner, backingShare := some (.frac 49 100), decidedForParty := some true } := by
  simp [DeliveryAt, DeliveryNew, ByMajorityOwner, ByDecision, World.base]

/-- 51/100 지분권자는 49/100 지분권자에게 선고일과 관계없이 인도를 구한다. -/
example (d : Date) : DeliveryAt d { World.base with
    claimantCoOwner := some true, claimantShare := some (.frac 51 100)
    party := some .coOwner, backingShare := some (.frac 49 100), decidedForParty := some false, exclusive := some true } := by
  unfold DeliveryAt; split <;>
  simp [DeliveryOld, DeliveryNew, ByMajorityOwner, ClaimantMajority, BackedByMinority, World.base,
    Holding.Majority, Holding.Minority, Share.Majority, Share.Minority]

/-- 상대방이 점유하지 않으면 과반수 지분권자라도 인도나 방해배제를 구할 것이 없다. -/
example : ¬ DeliveryAt 20200521 { World.base with
    claimantCoOwner := some true, claimantShare := some (.frac 51 100), party := some .coOwner
    backingShare := some (.frac 49 100), decidedForParty := some false, exclusive := some false } := by
  simp [DeliveryAt, DeliveryNew, ByMajorityOwner, ByDecision, World.base]
example : ¬ Exclusion { World.base with
    claimantCoOwner := some true, party := some .stranger, exclusive := some false } := by
  simp [Exclusion, UnbackedExclusive, ByMajorityOwner, World.base]

/-- 아무 사실도 없는 세계에서는 결론이 어느 쪽으로도 나오지 않는다. -/
example : ¬ ActEffective .base ∧ ¬ ActIneffective .base := by
  simp [ActEffective, ActIneffective, Disposal, Management, World.base]
example : ¬ PartitionSuit .base ∧ ¬ PartitionBarred .base := by
  simp [PartitionSuit, PartitionBarred, World.base]
example : ¬ MethodLawful .base ∧ ¬ MethodUnlawful .base := by
  simp [MethodLawful, MethodUnlawful, World.base]

/-- 불분할 약정이 있는 세계: `a`에 `y`년을 약정했고 기준일이 `d`다. -/
def World.pactOf (a y d : Nat) : World :=
  { World.base with noPartOpposable := some true, noPartOn := some a, noPartYears := some y, asOf := some d }

/-- 10년을 약정해도 5년까지만 막는다. 2015. 3. 2. 약정이면 2020. 3. 2.까지 막고 2020. 3. 3.부터 풀린다. -/
example : NoPartitionActive (.pactOf 20150302 10 20200302) := ⟨rfl, _, _, _, rfl, rfl, rfl, by decide, by decide⟩
example : NoPartitionOver (.pactOf 20150302 10 20200303) := Or.inr ⟨_, _, _, rfl, rfl, rfl, by decide⟩
/-- 3년 약정은 3년만 막는다. -/
example : NoPartitionOver (.pactOf 20150302 3 20180303) := Or.inr ⟨_, _, _, rfl, rfl, rfl, by decide⟩
/-- 2019. 2. 28. 약정은 2024. 2. 29.까지 막고 3. 1.부터 풀린다. -/
example : NoPartitionActive (.pactOf 20190228 5 20240229) := ⟨rfl, _, _, _, rfl, rfl, rfl, by decide, by decide⟩
example : NoPartitionOver (.pactOf 20190228 5 20240301) := Or.inr ⟨_, _, _, rfl, rfl, rfl, by decide⟩
/-- 2020. 2. 29. 약정은 2025. 2. 28.까지 막고 3. 1.부터 풀린다. -/
example : NoPartitionActive (.pactOf 20200229 5 20250228) := ⟨rfl, _, _, _, rfl, rfl, rfl, by decide, by decide⟩
example : NoPartitionOver (.pactOf 20200229 5 20250301) := Or.inr ⟨_, _, _, rfl, rfl, rfl, by decide⟩

/-- 경매분할 판결만으로는 단독소유가 나오지 않는다. -/
example : ¬ SoleOwnership { World.base with partitionBy := some .judgment, method := some .auction } := by
  simp [SoleOwnership, World.base]
/-- 금전채권자의 대위청구는 전원합의체 선고 전날까지는 막히지 않는다. -/
example (w : World) : ¬ SubrogationBarred 20200520 w := fun h => absurd h.1 (by decide)

/-- 지체가 11개월이면 매수청구가 안 되고 12개월이면 된다. -/
example : ¬ BuyOut { World.base with
    claimantCoOwner := some true, delayMonths := some 11, priceTendered := some true } := by
  simp [BuyOut, World.base]
example : BuyOut { World.base with
    claimantCoOwner := some true, delayMonths := some 12, priceTendered := some true } :=
  ⟨rfl, ⟨_, rfl, by decide⟩, rfl⟩

/-! ## 2027-01에 더한 규칙의 반례 시험 -/

/-- 구분소유적 공유의 사실이 다 있어도 다툰 부분이 청구인의 부분이면 상대방의 부분이라는 결론은 나오지 않는다. -/
example : ¬ OpponentPartKept { World.base with
    isLand := some true, dividedByAgreement := some true, dividedUse := some true, shareRegOnly := some true
    heldSpecificPart := some true, boundaryAsUsed := some true, disputedUsedBy := some .claimant } := by
  simp [OpponentPartKept]
/-- 등기명의인에게 말소를 명한 것은 이 규칙으로 위법하지 않다. -/
example : ¬ CancelOrderUnlawful { World.base with cancelTarget := some .registrant } := by
  simp [CancelOrderUnlawful]
/-- 항소하지 않은 공동소송인도 심판했거나, 전원이 항소했으면 위법하지 않다. -/
example : ¬ AppealTrialUnlawful { World.base with
    partitionAction := some true, allAppealed := some false, nonAppellantsTried := some true } := by
  simp [AppealTrialUnlawful]
/-- 공동으로 썼어도 부당이득이 되지 않으면 반환채무가 없다. -/
example : ¬ JointGainWhole { World.base with jointlyUsed := some true } := by
  simp [JointGainWhole, World.base]
/-- 시효를 완성한 지분이 꼭 2분의 1이면 과반수 지분권자가 될 지위가 아니다. -/
example : ¬ PrescriberKeeps { World.base with
    exclusive := some true, prescribedShare := some (.frac 1 2), residualShare := some (.frac 1 2) } := by
  rintro ⟨_, _, ⟨s, hs, hm⟩, _⟩
  cases hs; exact absurd hm (by simp [Holding.Majority, Share.Majority])
/-- 시효가 완성되지 않았으면 막지 못한다. 점유한 햇수가 19년이면 완성되지 않았다. -/
example (w : World) (h : ¬ PrescriptionMet w) : ¬ PrescriberKeeps w := fun k => h k.2.1
example (w : World) (h : w.possessedYears = some 19) : ¬ PrescriptionMet w := by
  rintro ⟨_, _, y, hy, h20⟩; rw [h] at hy; cases hy; exact absurd h20 (by decide)
/-- 공유물 아닌 것까지 경매하거나 경매할 수 없는 건물을 경매하면 적법한 방법이 아니다. -/
example (w : World) (h : BeyondCommon w ∨ AuctionUnavailable w) : ¬ MethodLawful w := by
  have m : w.method = some .auction := h.elim (·.1) (·.1)
  rintro (⟨_, _, _, h1, h2⟩ | ⟨m', _⟩ | ⟨m', _⟩)
  · exact h.elim h1 h2
  · rw [m] at m'; cases m'
  · rw [m] at m'; cases m'
/-- 공유물만 경매에 부쳤으면 대상을 넘지 않았다. -/
example : ¬ BeyondCommon { World.base with method := some .auction, nonCommonIncluded := some false } := by
  simp [BeyondCommon]
/-- 이해가 충돌한다고 볼 자료가 드러났으면 다른 공유자의 지분에 관해서는 구할 수 없다. -/
example (w : World) (h : w.conflictShown = some true) : ¬ SoloOthersPart w := by
  rintro ⟨_, _, _, _, hc⟩; rw [h] at hc; cases hc
/-- 이해가 충돌한다고 인정되었거나 그렇게 볼 자료가 드러났으면 `OthersPartCancel`도 서지 않는다. -/
example (w : World) (h : w.conflictsOthers = some true ∨ w.conflictShown = some true) : ¬ OthersPartCancel w := by
  rintro ⟨_, _, _, _, _, _, h1, h2⟩; exact h.elim h1 h2
/-- 절반 지분이면 330만 원 가운데 165만 원까지이고 전부는 아니다. 나누지 않기로 한 의사표시가 있으면 이 규칙은 말하지 않는다. -/
example (w : World) (hs : w.claimantShare = some (.frac 1 2)) (hg : w.monthlyGain = some 3300000) :
    ¬ MoneyOwnPart 3300000 w := by
  rintro ⟨_, _, _, _, n, d, t, h1, h2, h3, h4⟩
  rw [hs] at h1; rw [hg] at h2; cases h1; cases h2; exact absurd h4 (by decide)
example (w : World) (h : w.indivisibleAgreed = some true) (a : Nat) : ¬ MoneyOwnPart a w := fun k => k.2.2.2.1 h
/-- 관리 결정으로 점유하게 된 소수지분권자는 새 해석에서도 인도를 구할 수 있다. -/
example : DeliveryAt 20200521 { World.halfHalf with decidedForClaimant := some true } :=
  show DeliveryNew _ from ⟨rfl, Or.inr (Or.inr ⟨Or.inl rfl, rfl, rfl⟩)⟩
/-- 집합건물 대지의 옛 해석은 전원합의체 선고일부터 쓰지 않는다. -/
example (w : World) : ¬ UnitLandGainAt 20220825 w := fun h => absurd h.1 (by decide)
/-- 차임 상당액의 청구는 막히지 않는다. -/
example (w : World) (h : w.moneySought = some .rentShare) : ¬ DepositBarred w := by
  rintro ⟨_, _, _, _, hc⟩; rw [h] at hc; cases hc
/-- 허가를 받은 미등기 건물은 이 규칙으로 막히지 않는다. -/
example : ¬ AuctionUnavailable { World.base with
    method := some .auction, buildingRegistered := some false, buildingPermitted := some true } := by
  simp [AuctionUnavailable]
end VJK.Civil.CoOwnership

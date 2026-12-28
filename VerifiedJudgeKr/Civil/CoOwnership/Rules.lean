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
  /-- 상대방의 점유·사용을 정한 공유자들의 협의나 지분 과반수의 결정이 있었는지. `some false`는 없었다고 인정한 것이다. -/
  decidedForParty : Option Bool
  /-- 청구인이 상대방의 (무상) 사용에 동의했다. `some false`는 동의하지 않았다고 인정한 것이다. -/
  claimantConsented : Option Bool
  -- 행위의 효력
  /-- 문제 된 행위. -/
  act : Option Act
  /-- 그 행위에 찬성한 공유자들의 지분 합. -/
  approving : Option Holding
  /-- 공유자 전원이 그 행위에 동의했다. `some false`는 동의하지 않은 공유자가 있다는 것이다. -/
  allConsent : Option Bool
  -- 혼자 한 청구
  /-- 공유자가 혼자 한 청구의 종류. -/
  solo : Option SoloClaim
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
  /-- 각자 특정 부분을 구분소유하면서 등기만 공유로 했다(구분소유적 공유, 상호명의신탁). -/
  specificOwned : Option Bool
  /-- 분할 방법에 관한 협의가 이미 성립했다. `some false`는 성립하지 않았다는 것이다. -/
  agreementReached : Option Bool
  /-- 분할의 소에 공유자 전원이 당사자가 되었다. `some false`는 빠진 공유자가 있다는 것이다. -/
  allParties : Option Bool
  /-- 공유자의 금전채권자가 공유자를 대위해 분할을 청구했다. -/
  byMoneyCreditor : Option Bool
  -- 분할 방법
  /-- 법원(원심)이 명한 분할 방법. -/
  method : Option Method
  /-- 분할을 구하는 공유자의 지분을 다른 공유자와 공유로 남겨 두었다. -/
  leavesClaimantCoOwned : Option Bool
  /-- 그 공유자가 공유로 남는 데 동의했다(남기를 원했다). -/
  consentsToRemain : Option Bool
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
  -- 평가적 원시 술어
  /-- [평가] 허락받지 않은 제3자에게 공유자들에게 대항할 점유·사용 권원이 있다. -/
  partyTitle : Prop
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
  /-- [평가] 현물로 나누면 가액이 현저히 줄어들 염려가 있다. -/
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
  w.allConsent = some true ∨ ∃ s, w.approving = some s ∧ s.Majority

/-- 행위에 찬성한 지분이 과반수에 미치지 못한다고 인정되었다. -/
def NotApprovedByMajority (w : World) : Prop :=
  ∃ s, w.approving = some s ∧ s.Minority

/-! ## 공유물의 인도·방해배제: 제263조, 제265조 -/

/-- 상대방이 관리 결정에 따라 점유할 권리가 있다: 상대방이 과반수 지분권자이거나 과반수 지분권자에게서 허락받았거나,
협의·과반수 결정이 있다(제265조 본문).
[법리] 과반수 지분권자는 미리 협의가 없어도 관리 사항을 단독으로 정할 수 있고, 특정 부분을 배타적으로 쓰기로
정하는 것도 관리방법으로 적법하다(2002다9738). -/
def EntitledByManagement (w : World) : Prop :=
  (w.party = some .coOwner ∨ w.party = some .licensee) ∧ (BackedByMajority w ∨ w.decidedForParty = some true)

/-- 공유자(또는 그에게서 허락받은 사람)가 과반수의 뒷받침 없이 혼자 점유한다.
협의·결정이 없었다는 인정(`some false`)까지 있어야 한다. -/
def UnbackedExclusive (w : World) : Prop :=
  (w.party = some .coOwner ∨ w.party = some .licensee) ∧ w.exclusive = some true ∧
  BackedByMinority w ∧ w.decidedForParty = some false

/-- 과반수 지분권자가 관리행위로 다른 공유자(또는 그에게서 허락받은 사람)의 점유를 배제한다(제265조 본문).
[법리] 상대방은 제263조의 사용·수익권으로 거부할 수 없다(2022다253243). 상대방의 점유가 과반수의 뒷받침을
받지 않는다는 인정도 있어야 한다: 종전에 과반수가 정한 사용을 새 과반수가 바꾸는 경우는 여기서 다루지 않는다. -/
def ByMajorityOwner (w : World) : Prop :=
  (w.party = some .coOwner ∨ w.party = some .licensee) ∧ ClaimantMajority w ∧ BackedByMinority w

/-- 2020. 5. 21. **전**의 해석에서 공유자의 인도청구.
* 상대가 아무 권원 없는 제3자면 보존행위로 각자 전부의 인도를 구한다(제265조 단서).
* 상대가 과반수의 뒷받침 없이 혼자 점유하는 공유자 쪽이면, 청구인의 지분이 얼마든 보존행위로 인도를 구한다
  [법리](93다9392 전원합의체).
* 과반수 지분권자는 관리행위로 인도를 구한다(제265조 본문). -/
def DeliveryOld (w : World) : Prop :=
  w.claimantCoOwner = some true ∧
  ((w.party = some .stranger ∧ ¬ w.partyTitle) ∨ UnbackedExclusive w ∨ ByMajorityOwner w)

/-- 2020. 5. 21. **이후**의 해석에서 공유자의 인도청구.
* 제3자에 대한 보존행위와 과반수 지분권자의 관리행위는 전과 같다.
* [법리] 소수지분권자는 과반수의 뒷받침 없이 혼자 점유하는 다른 소수지분권자에게 보존행위로 인도를 구할 수 없다
  (2018다287522 전원합의체). 소수지분권자에게서 점유를 넘겨받은 사람도 같다(2017다204810). -/
def DeliveryNew (w : World) : Prop :=
  w.claimantCoOwner = some true ∧
  ((w.party = some .stranger ∧ ¬ w.partyTitle) ∨ ByMajorityOwner w)

/-- 선고일 `d`의 해석으로 본 인도청구. 전원합의체 판결은 선고한 날부터 새 해석이다. -/
def DeliveryAt (d : Date) (w : World) : Prop :=
  if d < 20200521 then DeliveryOld w else DeliveryNew w

/-- 지분권에 기한 방해배제(지상물 철거 등)와 공동 점유 방해금지.
[법리] 소수지분권자도 혼자 점유하는 다른 소수지분권자에게 자신의 지분권에 기해 방해 상태의 제거나 방해 금지를
구할 수 있다(2018다287522 전원합의체). 전의 해석에서도 보존행위로 철거를 구할 수 있었으므로 시기를 나누지 않는다. -/
def Exclusion (w : World) : Prop :=
  w.claimantCoOwner = some true ∧
  ((w.party = some .stranger ∧ ¬ w.partyTitle) ∨ UnbackedExclusive w ∨ ByMajorityOwner w)

/-! ## 사용·수익과 부당이득: 제263조 -/

/-- 상대방이 청구인의 지분만큼 차임 상당 이득을 돌려주어야 한다.
* [법리] 공유자가 공유물을 혼자 쓰면 과반수 지분권자라도 쓰지 못한 공유자에게 지분만큼 돌려준다(2000다13948, 2002다9738).
* [법리] 과반수 지분권자에게서 허락받은 제3자의 점유는 적법하므로 부당이득이 아니다(2002다9738).
* 청구인이 그 (무상) 사용에 동의했으면 법률상 원인이 있다. 동의가 없었다는 인정까지 요구한다. -/
def UnjustGain (w : World) : Prop :=
  w.claimantCoOwner = some true ∧ w.exclusive = some true ∧ w.claimantConsented = some false ∧
  (w.party = some .coOwner ∨
   (w.party = some .licensee ∧ BackedByMinority w ∧ w.decidedForParty = some false) ∨
   (w.party = some .stranger ∧ ¬ w.partyTitle))

/-- 동의가 있었는지는 묻지 않은 부당이득의 나머지 요건(약한 목표). -/
def GainElements (w : World) : Prop :=
  w.claimantCoOwner = some true ∧ w.exclusive = some true ∧
  (w.party = some .coOwner ∨
   (w.party = some .licensee ∧ BackedByMinority w ∧ w.decidedForParty = some false) ∨
   (w.party = some .stranger ∧ ¬ w.partyTitle))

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

/-- 행위가 요건을 갖추지 못했다: 처분·변경인데 동의하지 않은 공유자가 있거나, 관리인데 찬성 지분이 과반수에 못 미친다. -/
def ActIneffective (w : World) : Prop :=
  (Disposal w ∧ w.allConsent = some false) ∨ (Management w ∧ NotApprovedByMajority w)

/-- 자기 지분의 처분은 다른 공유자의 동의 없이 유효하다(제263조 앞부분). -/
def OwnShareFree (w : World) : Prop := w.act = some .ownShare

/-- 공유자가 혼자서 공유물 전부에 관하여 청구할 수 있다(제265조 단서 보존행위).
[법리] 제3자 앞으로 된 원인무효 등기는 공유자 한 사람이 전부의 말소를 구할 수 있다(92다52870).
등기명의자도 공유자면 그의 지분을 뺀 나머지에 대해서만 된다(`SoloExceptShare`). -/
def SoloWhole (w : World) : Prop :=
  w.claimantCoOwner = some true ∧ w.solo = some .cancelVoidReg ∧ w.regVoid ∧ w.party = some .stranger

/-- 등기명의자가 다른 공유자여서 그 사람의 지분을 뺀 나머지에 관하여 말소 등을 구할 수 있다(87다카961). -/
def SoloExceptShare (w : World) : Prop :=
  w.claimantCoOwner = some true ∧ w.solo = some .cancelVoidReg ∧ w.regVoid ∧ w.party = some .coOwner

/-- 보존행위가 아니어서 혼자 공유물 전부에 관하여 청구할 수 없고 자기 지분에 그친다.
[법리] 다른 공유자의 지분권을 대외적으로 주장하는 것은 보존행위가 아니다(94다35008).
금전채권은 지분 비율로 나뉘어 귀속한다(제263조, 2021다257255). -/
def SoloOwnShareOnly (w : World) : Prop :=
  w.solo = some .assertOthersShare ∨ w.solo = some .money

/-- 관리 특약이 그 사람을 묶는다.
[법리] 특약은 특정승계인에게도 승계되지만, 지분권의 본질적 부분을 침해하면 그 사실을 알고 취득했다는 등의
특별한 사정이 없는 한 승계되지 않는다(2009다54294). -/
def PactBinds (w : World) : Prop :=
  w.pact = some true ∧
  (w.pactSuccessor = some false ∨ (w.pactSuccessor = some true ∧ (¬ w.pactGutsShare ∨ w.successorKnew = some true)))

/-- 본질적 부분을 침해하는 특약이고 승계인이 알고 취득한 것이 아니어서 묶이지 않는다. -/
def PactNotBinding (w : World) : Prop :=
  w.pactSuccessor = some true ∧ w.pactGutsShare ∧ w.successorKnew = some false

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

/-- 지분이 다른 공유자에게 옮겨 갔다(제267조).
[법리] 포기는 법률행위여서 부동산이면 등기해야 물권변동이 생긴다(2015다52978).
상속인 없는 사망은 법률의 규정에 따른 귀속이다(제187조). -/
def ShareAccrued (w : World) : Prop :=
  (w.waived = some true ∧ w.waiverRegistered = some true) ∨ w.heirlessDeath = some true

/-- 포기했지만 등기하지 않아 아직 옮겨 가지 않았다. 상속인 없는 사망도 아니라는 인정은 따로 요구하지 않는다:
이 술어는 "포기로는" 옮겨 가지 않았다고만 말한다. -/
def WaiverPending (w : World) : Prop :=
  w.waived = some true ∧ w.waiverRegistered = some false

/-! ## 분할 청구와 불분할 약정: 제268조 -/

/-- 불분할 약정이 기준일에 효력이 있다. 기간은 약정한 날(갱신한 날)부터 5년을 넘지 못한다(제268조 제1항 단서·제2항).
5년을 넘게 약정했으면 5년으로 줄여 본다(조문에 효과가 없어 제2항의 문언에서 끌어낸 해석, 확신 낮음).
`YYYYMMDD`에 만 년 자리를 더해 같은 달·날을 얻는다. 기산일 다음 해 같은 날부터는 기간이 끝난 것으로 본다
(초일 불산입이면 같은 날까지가 기간이다: 제157조, 제160조). -/
def NoPartitionActive (w : World) : Prop :=
  ∃ a y d, w.noPartOn = some a ∧ w.noPartYears = some y ∧ w.asOf = some d ∧
    a ≤ d ∧ d ≤ a + min y 5 * 10000

/-- 불분할 약정이 없거나 기간이 끝났다고 인정되었다. -/
def NoPartitionOver (w : World) : Prop :=
  w.noPartAgreed = some false ∨
  ∃ a y d, w.noPartOn = some a ∧ w.noPartYears = some y ∧ w.asOf = some d ∧ a + min y 5 * 10000 < d

/-- 분할을 막는 사유가 있다.
* 효력이 있는 불분할 약정(제268조 제1항 단서).
* [법리] 구분소유적 공유: 지분권에 터 잡은 것이 아니어서 분할이 아니라 명의신탁 해지를 구해야 한다(88다카10517).
* [법리] 이미 분할 협의가 성립했으면 분할의 소를 낼 수 없다(94다30348, 제269조 제1항).
* [법리] 공유자 전원이 당사자가 되어야 하는 고유필수적 공동소송이다(2003다44615).
* [법리] 금전채권자의 대위 분할청구는 특별한 사정이 없으면 보전의 필요성이 없다(2018다879 전원합의체).
  2020. 5. 21. 전에는 공동저당 사안에서 허용한 판결(2013다56297)이 있어, 대위 사유는 `asOf`를 묻지 않고 새 해석만 옮겼다. -/
def PartitionBarred (w : World) : Prop :=
  NoPartitionActive w ∨ w.specificOwned = some true ∨ w.agreementReached = some true ∨
  w.allParties = some false ∨ (w.byMoneyCreditor = some true ∧ ¬ w.subrogationNeed)

/-- 분할의 소를 낼 수 있다: 공유자이고, 협의가 성립하지 않았고(제269조 제1항), 불분할 약정이 없거나 끝났다. -/
def PartitionSuit (w : World) : Prop :=
  w.claimantCoOwner = some true ∧ w.agreementReached = some false ∧ NoPartitionOver w ∧ ¬ PartitionBarred w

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
* 가격배상인데 상당성이나 공평의 요건이 없다(2004다30583).
* [법리] 분할을 구하는 공유자가 원하지 않는데 그 지분을 공유로 남겼다(2014다233428).
* [법리] 현물분할의 결과가 지분 비율의 가치와 맞지 않는데 돈으로 조정하지도 않았다(92다30603). -/
def MethodUnlawful (w : World) : Prop :=
  (w.method = some .auction ∧ ¬ AuctionAllowed w) ∨
  (w.method = some .compensation ∧ ¬ CompensationAllowed w) ∨
  ((w.method = some .inKind ∨ w.method = some .compensation) ∧
    w.leavesClaimantCoOwned = some true ∧ w.consentsToRemain = some false) ∨
  (w.method = some .inKind ∧ w.valueMatchesShare = some false ∧ w.moneyAdjusted = some false)

/-- 명한 분할 방법이 적법하다. -/
def MethodLawful (w : World) : Prop :=
  (w.method = some .auction ∧ AuctionAllowed w) ∨
  (w.method = some .compensation ∧ CompensationAllowed w ∧
    (w.leavesClaimantCoOwned = some false ∨ w.consentsToRemain = some true)) ∨
  (w.method = some .inKind ∧ (w.leavesClaimantCoOwned = some false ∨ w.consentsToRemain = some true) ∧
    (w.valueMatchesShare = some true ∨ w.moneyAdjusted = some true))

/-! ## 분할의 효과: 제270조, 제186조, 제187조 -/

/-- 분할로 각자 단독소유권을 얻었다.
[법리] 확정된 분할판결은 등기 없이(제187조), 협의나 분할 소송에서 한 조정은 등기해야(제186조) 효력이 생긴다
(2011두1917 전원합의체). -/
def SoleOwnership (w : World) : Prop :=
  w.partitionBy = some .judgment ∨
  ((w.partitionBy = some .agreement ∨ w.partitionBy = some .mediation) ∧ w.partitionRegistered = some true)

/-- 협의나 조정만 있고 등기가 없어 아직 단독소유가 아니다. -/
def StillCoOwned (w : World) : Prop :=
  (w.partitionBy = some .agreement ∨ w.partitionBy = some .mediation) ∧ w.partitionRegistered = some false

/-- [법리] 현물분할이 되어도 분할 전 한 공유자의 지분에 있던 저당권은 특약이 없으면 분할된 각 부분에 지분 비율대로
남는다(88다카24868). 특약은 옮기지 않았으므로 원칙만 말한다. -/
def MortgageRemains (w : World) : Prop :=
  w.shareMortgage = some true ∧ SoleOwnership w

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

/-- 상대방의 점유가 과반수 지분에 터 잡으면 어느 시기에도 인도를 구하지 못한다. -/
theorem not_deliveryAt_of_backed (d : Date) (w : World)
    (hp : w.party = some .coOwner ∨ w.party = some .licensee) (h : BackedByMajority w) : ¬ DeliveryAt d w := by
  have hb := backed_excl w h
  have hs : w.party ≠ some .stranger := by rcases hp with hp | hp <;> simp [hp]
  unfold DeliveryAt; split
  · rintro ⟨-, o | o | o⟩
    · exact hs o.1
    · exact hb o.2.2.1
    · exact hb o.2.2
  · rintro ⟨-, o | o⟩
    · exact hs o.1
    · exact hb o.2.2

/-- 상대방의 점유가 과반수 지분에 터 잡으면 방해배제도 구하지 못한다. -/
theorem not_exclusion_of_backed (w : World)
    (hp : w.party = some .coOwner ∨ w.party = some .licensee) (h : BackedByMajority w) : ¬ Exclusion w := by
  have hb := backed_excl w h
  have hs : w.party ≠ some .stranger := by rcases hp with hp | hp <;> simp [hp]
  rintro ⟨-, o | o | o⟩
  · exact hs o.1
  · exact hb o.2.2.1
  · exact hb o.2.2

/-- 새 해석: 소수지분권자는 공유자 쪽 점유자에게 인도를 구하지 못한다. -/
theorem not_deliveryNew_of_minority (w : World) (hp : w.party = some .coOwner ∨ w.party = some .licensee)
    (hm : ClaimantMinority w) : ¬ DeliveryNew w := by
  rintro ⟨-, h | h⟩
  · rcases hp with hp | hp <;> simp [hp] at h
  · exact claimant_excl w hm h.2.1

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
  act := none
  approving := none
  allConsent := none
  solo := none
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
  specificOwned := none
  agreementReached := none
  allParties := none
  byMoneyCreditor := none
  method := none
  leavesClaimantCoOwned := none
  consentsToRemain := none
  valueMatchesShare := none
  moneyAdjusted := none
  partitionBy := none
  partitionRegistered := none
  shareMortgage := none
  partyTitle := False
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
    ⟨_, rfl, by simp [Holding.Minority, Share.Minority]⟩
  simpa [DeliveryAt] using this
example : Exclusion .halfHalf := by
  simp [Exclusion, UnbackedExclusive, BackedByMinority,
    World.halfHalf, World.base, Holding.Minority, Share.Minority]

/-- 51/100 지분권자는 49/100 지분권자에게 선고일과 관계없이 인도를 구한다. -/
example (d : Date) : DeliveryAt d { World.base with
    claimantCoOwner := some true, claimantShare := some (.frac 51 100)
    party := some .coOwner, backingShare := some (.frac 49 100) } := by
  unfold DeliveryAt; split <;>
  simp [DeliveryOld, DeliveryNew, ByMajorityOwner, ClaimantMajority, BackedByMinority, World.base,
    Holding.Majority, Holding.Minority, Share.Majority, Share.Minority]

/-- 아무 사실도 없는 세계에서는 결론이 어느 쪽으로도 나오지 않는다. -/
example : ¬ ActEffective .base ∧ ¬ ActIneffective .base := by
  simp [ActEffective, ActIneffective, Disposal, Management, World.base]
example : ¬ PartitionSuit .base ∧ ¬ PartitionBarred .base := by
  simp [PartitionSuit, PartitionBarred, NoPartitionActive, World.base]
example : ¬ MethodLawful .base ∧ ¬ MethodUnlawful .base := by
  simp [MethodLawful, MethodUnlawful, World.base]

/-- 10년을 약정해도 5년까지만 막는다. 2015. 3. 2. 약정이면 2020. 3. 2.까지 막고 2020. 3. 3.부터 풀린다. -/
example : NoPartitionActive { World.base with
    noPartOn := some 20150302, noPartYears := some 10, asOf := some 20200302 } :=
  ⟨_, _, _, rfl, rfl, rfl, by decide, by decide⟩
example : NoPartitionOver { World.base with
    noPartOn := some 20150302, noPartYears := some 10, asOf := some 20200303 } :=
  Or.inr ⟨_, _, _, rfl, rfl, rfl, by decide⟩

/-- 지체가 11개월이면 매수청구가 안 되고 12개월이면 된다. -/
example : ¬ BuyOut { World.base with
    claimantCoOwner := some true, delayMonths := some 11, priceTendered := some true } := by
  simp [BuyOut, World.base]
example : BuyOut { World.base with
    claimantCoOwner := some true, delayMonths := some 12, priceTendered := some true } :=
  ⟨rfl, ⟨_, rfl, by decide⟩, rfl⟩

end VJK.Civil.CoOwnership

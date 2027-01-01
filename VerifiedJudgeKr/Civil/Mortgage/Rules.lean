import VerifiedJudgeKr.Basic

/-!
# 근저당 확정과 피담보채권의 범위: 민법 제357조·제360조·제361조·제364조·제368조·제370조(제342조 준용)

조문 원문은 싣지 않는다. 참조는 `data/statutes/민법/법률/`의 `index.tsv`와 `docs/mort360/rules.json`에 있다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 날짜, 금액, 소유자의 지위, 경매를 누가 신청했는지처럼 인정사실 문장이 직접 말하는 것.
   모르는 값은 `none`이고, 판결이 말하지 않은 값은 theorem에서 임의의 값이다. 그래서 침묵에서 부정 결론이 나오지 않는다.
2. **평가적 원시 술어**(`World`의 `Prop` 필드, `rules.json`의 `evaluative`): 판례 파일에서는 `Assessments`에만 쓴다.
   규칙이 답을 정하지 않는 자리도 이 술어로 열어 두어 어느 쪽 결론도 저절로 나오지 않게 한다.
3. **규칙**(`def`): 조문을 옮긴 명제. 판례 법리에서 온 것은 `[법리]`로 표시하고 출처를 `rules.json`의 `doctrines`에 적는다.

다루지 않는 것: 유치권·법정지상권(lien320), 배당요구·배당이의 절차(divi154), 약관 해석으로 정하는 포괄근저당의 범위
(`covered`로 받는다), 사해행위 취소, 임금·조세 우선변제권의 유추 적용. 사람 검토 전이다.
-/

namespace VJK.Civil.Mortgage

/-! ## 원자 사실의 어휘 -/

/-- 담보권의 종류. -/
inductive Kind
  /-- 보통저당권(특정 채권). -/
  | ordinary
  /-- 근저당권(제357조). -/
  | keun
  /-- 양도담보·가등기담보. -/
  | titleSecurity
  deriving Repr, DecidableEq

/-- 저당권자와 맞서는 사람의 지위. -/
inductive Party
  /-- 채무자이면서 설정자(목적물 소유자). -/
  | debtorSettlor
  /-- 물상보증인. -/
  | surety
  /-- 같은 채무의 연대보증인을 겸하는 설정자. -/
  | guarantorSettlor
  /-- 목적물의 소유권·지상권·전세권을 취득한 제3자. 피담보채무를 인수했는지는 `debtAssumed`에 적는다.
  인수하지 않았다는 사실이 없으면 최고액의 제한도 1년분의 제한도 주장하지 못한다. -/
  | acquirer
  /-- 후순위 저당권자·근저당권자. -/
  | junior
  /-- 그 밖의 채권자(가압류·압류·배당요구 채권자 등). -/
  | creditor
  deriving Repr, DecidableEq

/-- 피담보채권을 확정시키는지 문제되는 사건. -/
inductive FixCause
  /-- 근저당권자 자신의 경매신청(날짜는 신청일). -/
  | ownAuction
  /-- 다른 사람이 신청한 경매에서 이 목적물이 팔려 매각(경락)대금이 다 납부됨(날짜는 완납일). -/
  | otherAuctionPaid
  /-- 체납처분 공매에서 매각대금이 다 납부됨(날짜는 완납일). -/
  | publicSalePaid
  /-- 약정한 존속기간의 만료나 결산기의 도래. -/
  | termEnd
  /-- 근저당권설정계약의 해지(날짜는 의사표시가 도달한 날). -/
  | termination
  /-- 회사정리·회생절차 개시결정. -/
  | reorganization
  /-- 파산선고. -/
  | bankruptcy
  /-- 계속적 거래가 끝나 새 원본이 생기지 않게 됨. -/
  | dealingsEnd
  /-- 다른 사람의 경매신청 또는 그에 따른 개시결정만 있음(대금 완납 전). -/
  | otherAuctionFiled
  /-- 공동근저당의 다른 목적물이 다른 사람이 신청한 경매로 팔림. -/
  | coPropertySale
  deriving Repr, DecidableEq

/-- 변제·공탁한 범위. -/
inductive Paid
  /-- 금액이 적힌 경우. -/
  | amount (p : Won)
  /-- 피담보채무 전액(실행비용이 있으면 그것까지). -/
  | whole
  /-- 채권최고액(실행비용이 있으면 그것까지)만. 채무 전액은 그보다 많다. -/
  | maxOnly
  deriving Repr, DecidableEq

/-- 공동근저당권자가 다른 목적물 쪽에서 돈을 받은 절차. -/
inductive Receipt
  /-- 경매·공매에서 다른 목적물의 매각대금을 배당받음. -/
  | auctionDividend
  /-- 다른 목적물의 수용보상금 배당절차에서 배당받음. -/
  | compensationDividend
  /-- 회생절차에서 회생담보권으로 인정받아 다른 목적물의 환가대금에서 받음. -/
  | reorganizationPlan
  /-- 경매 없이 다른 목적물을 임의로 팔아 그 대금으로 변제받음(임의환가). -/
  | voluntarySale
  /-- 그 밖의 임의변제. -/
  | voluntary
  deriving Repr, DecidableEq

/-- 저당권을 소멸시키려고 돈을 낸 사람. -/
inductive Payer
  /-- 말소를 구하는 사람 자신. -/
  | claimant
  /-- 채무자. -/
  | debtor
  /-- 다른 물상보증인: 그가 내놓은 다른 공동담보물의 경매대가로 변제됨. 채무자 소유물의 대가와 섞여 변제되었어도 이것으로 적는다(93다25417). -/
  | otherSurety
  deriving Repr, DecidableEq

/-- 공동저당 목적물 소유자의 지위. -/
inductive Owner
  | debtor
  | surety
  /-- 설정 뒤에 소유권을 얻은 제3취득자. -/
  | acquirer
  deriving Repr, DecidableEq

/-- 배당 방식(제368조). -/
inductive Dist
  /-- 동시배당(제1항). -/
  | simultaneous
  /-- 이시배당(제2항). -/
  | sequential
  deriving Repr, DecidableEq

/-- 물상대위의 대상이 되는지 문제되는 금전·청구권. -/
inductive Fund
  /-- 공용징수(수용)의 보상금. -/
  | expropriation
  /-- 목적물의 멸실·훼손으로 받는 보험금. -/
  | insurance
  /-- 목적물의 멸실·훼손에 대한 손해배상금. -/
  | damages
  /-- 전세권저당에서 전세권이 기간 만료로 끝난 뒤의 전세금반환채권. -/
  | jeonseRefund
  /-- 협의취득(사법상 매매)의 대금·보상금. -/
  | agreedPurchase
  /-- 매매대금. -/
  | salePrice
  /-- 그 밖. -/
  | other
  deriving Repr, DecidableEq

/-- 물상대위권을 행사한 방법. -/
inductive Exercise
  /-- 저당권자 자신이 담보권의 존재를 증명하여 압류(추심·전부명령)를 신청함. -/
  | attachment
  /-- 저당권자 자신이 배당요구를 함. -/
  | dividendDemand
  /-- 행사하지 않음(제3자의 압류만 있는 경우를 포함). -/
  | notExercised
  deriving Repr, DecidableEq

/-- 대위물의 금전을 이미 받은 사람. -/
inductive Recipient
  /-- 저당목적물의 소유자(채무자 겸 설정자, 물상보증인). -/
  | owner
  /-- 배당이나 추심으로 받은 다른 채권자. -/
  | otherCreditor
  deriving Repr, DecidableEq

/-- 한 쟁점의 사실관계. -/
structure World where
  kind : Option Kind
  /-- 저당권자와 맞서는 사람. -/
  party : Option Party

  -- 확정
  /-- 사건별 발생일. -/
  event : FixCause → Option Date
  /-- 날짜 없이 그 사건이 있었다는 사실만 적힌 경우. -/
  happened : FixCause → Option Bool
  /-- 근저당권자가 신청한 경매의 개시결정이 있었는지. -/
  commenced : Option Bool
  /-- 존속기간이나 결산기를 정했는지. -/
  termSet : Option Bool
  /-- 확정방법에 관한 다른 약정이 있는지. -/
  settleAgreed : Option Bool
  /-- 담보된 채무가 모두 소멸했는지. -/
  debtsCleared : Option Bool
  /-- 채무자가 거래를 계속할 의사가 없는지. -/
  dealingsEnded : Option Bool
  /-- 약정에 따라 결산기를 정하는 통지(해지 통지)가 도달한 날과, 그날부터 결산기까지의 약정 일수. -/
  settleNoticeOn : Option Date
  settleDays : Option Nat
  /-- (평가) 그 통지가 약정상 허용되는 시기에 한 결산기 지정·해지다. -/
  settleNoticeValid : Prop
  /-- (평가) 계속적 거래가 끝났다. -/
  dealingsOver : Prop
  /-- 원본채권의 발생일. 이자·지연손해금은 그 **원본**의 발생일로 적는다. -/
  principalOn : Option Date
  /-- 날짜 대신 "그 사건 뒤에/전에 (원본이) 발생했다"고 적힌 경우. -/
  arisenAfter : FixCause → Option Bool
  /-- (평가) 설정계약이 정한 피담보채무의 범위에 드는 채권이다. -/
  covered : Prop

  -- 채무의 범위·채무자 변경
  changeAgreed : Option Bool
  changeBeforeFix : Option Bool

  -- 금액
  maxAmount : Option Won
  /-- 채무 원리금 합계. -/
  debt : Option Won
  /-- 경매 실행비용. -/
  costs : Option Won
  auctionFiled : Option Bool
  paid : Option Paid
  paidBy : Option Payer
  /-- (평가) 말소를 구하는 후순위 저당권자나 그 밖의 채권자가 스스로 전액을 갚은 것이 저당권 소멸의 사유가 된다. -/
  otherPayerDischarges : Prop
  /-- 제3취득자가 피담보채무를 인수했는지. -/
  debtAssumed : Option Bool
  /-- 채무액이 채권최고액을 넘는지(금액이 없을 때). -/
  overMax : Option Bool
  /-- 최고액 초과분을 두고 배당받을 다른 채권자나 제3취득자가 있는지. -/
  rivals : Option Bool

  -- 지연배상 1년분
  /-- 원본의 이행기일. -/
  dueOn : Option Date
  /-- (평가) 양도담보 등에도 제360조 단서가 준용된다. -/
  yearCapBorrowed : Prop

  -- 제361조
  claimAssigned : Option Bool
  mortgageAssigned : Option Bool
  /-- 저당권 이전의 부기등기를 마쳤는지. -/
  transferRegistered : Option Bool
  /-- 채권 하나가 아니라 근저당권설정계약의 지위를 통째로 넘겼는지. -/
  contractAssigned : Option Bool
  /-- 채권양도가 피담보채권의 확정 뒤였는지, 또는 양도일. -/
  assignedAfterFix : Option Bool
  assignedOn : Option Date
  /-- 채무자가 채권양도의 대항요건이 없다고 다투었는지. -/
  debtorObjects : Option Bool

  -- 제368조
  jointLien : Option Bool
  dist : Option Dist
  /-- 먼저 팔린 목적물(동시배당이면 첫째 목적물)의 소유자. 후순위권을 설정할 때의 지위로 적는다. -/
  ownerA : Option Owner
  /-- 다른 목적물의 소유자. -/
  ownerB : Option Owner
  /-- 둘 다 물상보증인 소유일 때 같은 사람인지. -/
  sameSurety : Option Bool
  /-- 각 목적물의 경매대가(매각대금에서 경매비용, 선순위 채권, 동순위 채권에 안분될 금액을 뺀 것). -/
  netA : Option Won
  netB : Option Won
  /-- 공동저당 채권액. 공동근저당이면 최고액 범위 안의 금액이다. -/
  jointClaim : Option Won
  /-- 먼저 팔린 목적물의 후순위자(저당권자·전세권자)의 채권액. -/
  juniorClaim : Option Won
  /-- 선순위 공동저당권자가 다른 목적물의 저당권을 포기했는지. 말소 사실만으로는 적지 않는다. -/
  released : Option Bool
  /-- 포기가 피담보채권을 변제(배당)받기 전이었는지, 또는 두 날짜. -/
  releasedUnpaid : Option Bool
  releasedOn : Option Date
  seniorPaidOn : Option Date
  /-- (평가) 고의나 과실로 담보를 잃게 해 물상보증인이 상환받을 수 없게 했다(제485조). -/
  lossByFault : Prop
  /-- 공동근저당권자가 다른 목적물 쪽에서 먼저 받아 이 근저당권의 피담보채권에 충당된 금액과 그 절차. -/
  received : Option Won
  receipt : Option Receipt
  /-- (평가) 먼저 팔린 물상보증인이 자기 책임분담액을 넘어 부담했다. -/
  overShare : Prop
  /-- (평가) 먼저 팔린 물상보증인에게 채무자에 대한 구상권이 없다(실질적 채무자 등). -/
  noRecourse : Prop
  /-- 후순위자의 대위를 등기했는지, `B`의 저당권이 말소된 날, 제3자가 `B`의 권리를 얻은 날. -/
  subrogationNoted : Option Bool
  erasedOn : Option Date
  thirdAcquiredOn : Option Date
  /-- (평가) 규칙이 정하지 않은 소유자 조합에서 제368조가 적용된다. -/
  otherOwnersApply : Prop
  /-- (평가) 판례가 정하지 않은 조합(채무자 소유끼리나 채무자·물상보증인이 아닌 경우)에서 임의변제도 최고액을 줄인다. -/
  otherSaleReduces : Prop

  -- 제370조·제342조
  fund : Option Fund
  exercise : Option Exercise
  /-- 저당권의 목적인 전세권의 존속기간이 끝났는지. -/
  jeonseExpired : Option Bool
  /-- 압류·추심·전부명령이 난 날. 효력은 송달 때 생기므로 이 날보다 먼저 행사한 것이 될 수는 없다. -/
  orderedOn : Option Date
  /-- 행사한 날: 배당요구한 날, 압류명령이면 제3채무자에게 송달된 날. -/
  exercisedOn : Option Date
  /-- 금전이 지급되거나 물건이 인도된 날. -/
  paidOutOn : Option Date
  /-- 공탁도 배당절차도 없이 저당권자가 직접 추심하는 경우인지. -/
  noDistribution : Option Bool
  /-- 배당요구의 종기(제3채무자의 공탁사유신고 등). -/
  demandDeadline : Option Date
  /-- 날짜 대신 "지급 전에 행사했다/못 했다"고 적힌 경우. -/
  beforePayout : Option Bool
  /-- 날짜 대신 "배당요구 종기까지 행사했다/못 했다"고 적힌 경우. -/
  byDeadline : Option Bool
  recipient : Option Recipient
  /-- (평가) 목록에 없는 금전도 멸실·훼손·공용징수로 인한 가치 변형물이다. -/
  otherFundCovered : Prop

  -- 2027-01 규칙 추가의 필드(기본값은 모름)
  /-- 경매신청서에 적은 부대채권보다 늘어난 금액을 채권계산서로 더해 청구금액을 넓히려 했는지. -/
  accessoryIncreased : Option Bool := none
  /-- 그 채권계산서를 경매절차의 배당요구 종기가 지난 뒤에 냈는지. -/
  statementAfterDeadline : Option Bool := none
  /-- 물상대위로 압류명령을 신청하면서 부대채권을 신청일 무렵까지의 확정금액으로 적었는지. -/
  accessoryFixedAtFiling : Option Bool := none
  /-- 제3채무자의 공탁 등으로 배당절차가 열렸는지. -/
  dividendOpened : Option Bool := none
  /-- (평가) 부대채권은 신청일까지의 액수만 배당받겠다는 의사를 명확하게 표시했다고 볼 특별한 사정이 있다. -/
  accessoryWaived : Prop := False
  /-- 체납처분으로 대위물의 청구권을 압류한 세무서장이 그 금전을 받아 국세 등에 배분하는지. -/
  taxDistribution : Option Bool := none
  /-- 자동차에 대한 저당권인지, 그 자동차등록이 직권으로 말소되었는지(적법한지는 `deregistrationLawful`), 그 뒤 양수한 제3자의 명의로 다시 등록되었는지. -/
  vehicleLien : Option Bool := none
  vehicleDeregistered : Option Bool := none
  vehicleReregistered : Option Bool := none
  /-- 가압류등기를 마친 날과 그 청구금액, 공동저당권 설정등기를 마친 날. -/
  attachedOn : Option Date := none
  attachedClaim : Option Won := none
  mortgagedOn : Option Date := none
  /-- 다른 목적물 `B`의 소유자(물상보증인이나 그에게서 `B`를 양수한 제3취득자)가 선순위 채무를 대위변제하여 `A`의 저당권을 이전받았는지. -/
  ownerBPaid : Option Bool := none
  /-- `A`의 후순위권을 설정한 날과, 그 뒤 `A`나 `B`가 다른 사람에게 처음 이전된 날. -/
  juniorSetOn : Option Date := none
  transferredOn : Option Date := none

  -- 2027-01 강도 점검의 필드(기본값은 모름)
  /-- 문제된 채무 자체를 담보하려고 이 저당권을 설정했다고 인정되었는지(설정의 경위라는 사실). 약관을 해석해야 범위에 드는지
  알 수 있는 채무는 `covered`로 받는다. -/
  securedFor : Option Bool := none
  /-- 담보되는지 다툰 것이 확정 뒤에 생긴 이자·지연손해금인지. 이때 `principalOn`·`arisenAfter`는 그 원본의 발생 시기다. -/
  accessoryAfterFix : Option Bool := none
  /-- (평가) 회사정리·회생절차가 개시되었어도 피담보채무가 확정되지 않는 특별한 사정이 있다(2018다286994 s10의 예외). -/
  reorgKeepsOpen : Prop := False
  /-- 피담보채권의 양도에 저당권이 따르지 않는 특별한 사정(저당권의 양도를 배제하는 특약 등)이 증명되었는지. -/
  detachProved : Option Bool := none
  /-- 채권의 양수인이 저당권을 이전받지 못할 장애(근저당권등기의 위법한 말소 등)가 있었는지. -/
  transferObstacle : Option Bool := none
  /-- (평가) 자동차등록의 직권말소가 자동차관리법이 정한 사유와 절차에 따른 적법한 것이다. -/
  deregistrationLawful : Prop := False
  /-- 다른 목적물 쪽에서 두 가지 절차로 나누어 받았을 때 둘째로 받아 충당된 금액과 그 절차. -/
  received2 : Option Won := none
  receipt2 : Option Receipt := none

/-! ## 피담보채권의 확정(제357조 제1항) -/

/-- 날짜 → 일련번호(1970-01-01이 719468). 그레고리력. -/
def dayNum (d : Date) : Nat :=
  let m := d / 100 % 100
  let y := if m ≤ 2 then d / 10000 - 1 else d / 10000
  let mp := if m ≤ 2 then m + 9 else m - 3
  365 * y + y / 4 - y / 100 + y / 400 + (153 * mp + 2) / 5 + d % 100 - 1

/-- 그 사건이 있었다. -/
def Occurred (w : World) (c : FixCause) : Prop :=
  (∃ d, w.event c = some d) ∨ w.happened c = some true

/-- [법리] 설정계약을 해지해 바로 확정시킬 수 있는 경우: 존속기간·결산기와 확정방법을 정하지 않았거나, 정했어도 담보된 채무가 모두 소멸하고
거래를 계속할 의사가 없다. 제3취득자도 원용할 수 있다. -/
def MayTerminate (w : World) : Prop :=
  (w.termSet = some false ∧ w.settleAgreed = some false) ∨ (w.debtsCleared = some true ∧ w.dealingsEnded = some true)

/-- 그 사건이 피담보채권을 확정시킨다.
근저당권자가 스스로 경매를 신청해 개시결정이 나면 신청 때 확정되고, 뒤에 신청을 취하해도 그대로다([법리 fix_own], 2001다73022).
다른 사람이 신청한 경매에서는 매각대금 완납 때 확정되고 신청만으로는 확정되지 않는다([법리 fix_paid], 99다26085).
공동담보물 하나가 다른 사람의 신청으로 팔린 것만으로는 나머지 목적물의 피담보채권이 확정되지 않는다([법리 fix_per_property], 2015다50637).
기본거래가 끝나면 확정된다([법리 fix_dealings_end], 95다2494). 회사정리·회생절차가 개시되면 특별한 사정이 없는 한 확정된다
([법리 fix_reorg], 99다66649, 2018다286994). -/
def Fixes (w : World) : FixCause → Prop
  | .ownAuction => Occurred w .ownAuction ∧ w.commenced = some true
  | .termination => Occurred w .termination ∧ MayTerminate w
  | .dealingsEnd => w.dealingsOver
  | .otherAuctionFiled => False
  | .coPropertySale => False
  | .reorganization => Occurred w .reorganization ∧ ¬ w.reorgKeepsOpen
  | c => Occurred w c

/-- [법리] 약정에 따른 결산기 지정(해지) 통지로 `d`에 결산기가 되어 확정된다. 초일은 넣지 않는다. -/
def SettledOn (w : World) (d : Date) : Prop :=
  w.settleNoticeValid ∧ ∃ n k, w.settleNoticeOn = some n ∧ w.settleDays = some k ∧ dayNum d = dayNum n + k

/-- 피담보채권이 확정되었다. -/
def Fixed (w : World) : Prop := (∃ c, Fixes w c) ∨ ∃ d, SettledOn w d

/-- 날짜 `d`에 확정되었다(더 먼저 확정된 일이 있는지는 말하지 않는다). -/
def FixedOn (w : World) (d : Date) : Prop := (∃ c, Fixes w c ∧ w.event c = some d) ∨ SettledOn w d

/-- 원본이 그 사건 뒤에 생겼다. 같은 날이면 판단하지 않는다. -/
def AroseAfter (w : World) (c : FixCause) : Prop :=
  w.arisenAfter c = some true ∨ ∃ d p, w.event c = some d ∧ w.principalOn = some p ∧ d < p

/-- 원본이 그 사건 전에 생겼다. 같은 날이면 판단하지 않는다. -/
def AroseBefore (w : World) (c : FixCause) : Prop :=
  w.arisenAfter c = some false ∨ ∃ d p, w.event c = some d ∧ w.principalOn = some p ∧ p < d

/-- 확정 뒤에 생긴 원본(과 그 이자)이라서 담보되지 않는다([법리 fix_effect], 87다카545). -/
def ExcludedByFixing (w : World) : Prop :=
  (∃ c, Fixes w c ∧ AroseAfter w c) ∨ ∃ d p, SettledOn w d ∧ w.principalOn = some p ∧ d < p

/-- 설정계약이 정한 피담보채무의 범위에 든다: 바로 그 채무를 담보하려고 설정했거나(제357조 제1항), 약관을 해석해 범위에 든다고 평가된다. -/
def InScope (w : World) : Prop := w.securedFor = some true ∨ w.covered

/-- 확정 사건 `c`를 기준으로 담보된다: 계약이 정한 범위에 들고 원본이 확정 전에 생겼다.
다른 확정 사건이 더 먼저 있었는지는 말하지 않는다. -/
def SecuredAt (w : World) (c : FixCause) : Prop :=
  InScope w ∧ Fixes w c ∧ AroseBefore w c

/-- [법리 accessory] 확정 뒤에 생긴 이자·지연손해금도, 그 원본이 확정 전에 생겨 담보되면, 최고액 안에서 담보된다(2005다38300 s10,
2023다202532 s8, 제357조 제2항). 확정 뒤의 판결 등으로 소송촉진법의 이율이 적용되어 늘어난 지연손해금도 같다
([법리 accessory_rate], 2023다202532 s8). -/
def AccessorySecuredAt (w : World) (c : FixCause) : Prop :=
  w.accessoryAfterFix = some true ∧ SecuredAt w c

/-- 담보된다: 어느 확정 사건 전에 생겼고, 더 이른 확정으로 빠지지도 않는다. -/
def Secured (w : World) : Prop := (∃ c, SecuredAt w c) ∧ ¬ ExcludedByFixing w

/-- [법리] 확정 전에는 채무의 범위나 채무자를 당사자의 합의로 바꿀 수 있고, 후순위권리자 등 이해관계인의 승낙은 필요 없다. -/
def ScopeChanged (w : World) : Prop :=
  w.changeAgreed = some true ∧ w.changeBeforeFix = some true

/-! ## 최고액과 소멸청구(제357조, 제364조) -/

/-- 최고액의 제한을 주장할 수 있는 사람인가. 물상보증인은 최고액만 갚으면 된다([법리 pay_max], 74다998, 2004다18477).
채무자 겸 설정자는 채무 전액을 갚아야 하고([법리 pay_all], 80다2712), 연대보증인 겸 설정자도 그렇다([법리 pay_all_guarantor],
72다485. 다만 95다36596은 연대보증인 겸 물상보증인의 물상보증 책임을 최고액의 한도로 보아 어긋난다),
후순위 저당권자는 제364조의 제3취득자가 아니다. 제3취득자가 피담보채무를 인수했으면 채무자의 지위로 바뀌므로([법리], 2002다7176),
인수하지 않았다는 사실까지 있어야 한다. 인수했는지 모르면 서지 않는다. -/
def LimitedToMax (w : World) : Prop :=
  w.party = some .surety ∨ (w.party = some .acquirer ∧ w.debtAssumed = some false)

/-- 더해야 하는 실행비용. 경매신청이 없었으면 0원이다. -/
def CostIs (w : World) (c : Won) : Prop :=
  (w.costs = some c ∧ 0 ≤ c) ∨ (w.auctionFiled = some false ∧ c = 0)

/-- 채무 전액을 갚았다. -/
def PaidWhole (w : World) : Prop :=
  w.paid = some .whole ∨
    ∃ p d c, w.paid = some (.amount p) ∧ w.debt = some d ∧ CostIs w c ∧ d + c ≤ p

/-- 채권최고액만큼 갚았다. -/
def PaidMax (w : World) : Prop :=
  w.paid = some .maxOnly ∨
    ∃ p m c, w.paid = some (.amount p) ∧ w.maxAmount = some m ∧ CostIs w c ∧ m + c ≤ p

/-- 스스로 갚고 말소를 구할 수 있는 사람인가. 후순위 저당권자는 확정된 채무를 다 갚아도 제364조로 소멸을 청구하지 못하고([법리],
2005다17341), 제469조의 변제로서 어떤 효력이 있는지는 그 판결이 정하지 않았다. 그래서 후순위 저당권자와 그 밖의 채권자는
`otherPayerDischarges`로 열어 둔다. 누가 구하는지 모르면 서지 않는다. -/
def PayerMayClaim (w : World) : Prop :=
  ∃ p, w.party = some p ∧ (p = .junior ∨ p = .creditor → w.otherPayerDischarges)

/-- 변제로 저당권의 소멸(말소)을 구할 수 있다. 근저당권이면 피담보채권이 확정되어야 한다.
다른 물상보증인의 부담으로 갚았으면 저당권은 변제자대위로 그에게 옮겨 가 말소되지 않는다([법리 subrogee_paid], 93다25417). 그에게 구상권이 없으면 그렇지 않다.
최고액만 갚아도 되는 것은 물상보증인·제3취득자가 스스로 갚은 때다. 채무자의 일부 변제는 나머지 채무를 최고액까지 그대로 남긴다. -/
def Discharged (w : World) : Prop :=
  (w.kind = some .ordinary ∨ Fixed w) ∧
    (∃ q, w.paidBy = some q ∧ (q = .otherSurety → w.noRecourse) ∧ (q = .claimant → PayerMayClaim w)) ∧
    (PaidWhole w ∨ (w.kind = some .keun ∧ w.paidBy = some .claimant ∧ LimitedToMax w ∧ PaidMax w))

/-- 제364조로 소멸을 청구할 수 있는 지위: 압류 뒤에 소유권 등을 얻은 사람도 들고(74마440), 후순위 저당권자는 들지 않는다
([법리 acquirer_junior], 2005다17341, 2012다48855). -/
def AcquirerStanding (w : World) : Prop := w.party = some .acquirer ∧ w.debtAssumed = some false

/-- 채무액이 최고액을 넘는다. -/
def OverMax (w : World) : Prop :=
  w.overMax = some true ∨ ∃ d m, w.debt = some d ∧ w.maxAmount = some m ∧ m < d

/-- 채무가 최고액을 넘고, 채무 전액을 갚기 전에는 얼마를 갚아도 말소를 구하지 못한다. 채무자 겸 설정자가 그렇다
([법리 pay_all], 80다2712, 2000다59081). -/
def WholeRequired (w : World) : Prop :=
  OverMax w ∧ ∀ p, ¬ PaidWhole { w with paid := p } → ¬ Discharged { w with paid := p }

/-- 근저당권자의 우선변제가 최고액에서 막힌다: 채무자 겸 설정자가 아닌 사람과의 관계. -/
def CappedAtMax (w : World) : Prop :=
  w.kind = some .keun ∧ OverMax w ∧ ∃ p, w.party = some p ∧ p ≠ .debtorSettlor ∧ p ≠ .guarantorSettlor

/-- [법리 excess] 채무자 겸 설정자와의 관계에서는, 배당받을 다른 채권자나 제3취득자가 없으면 최고액을 넘는 채권도
매각대금에서 변제받는다. -/
def ExcessToMortgagee (w : World) : Prop :=
  w.kind = some .keun ∧ OverMax w ∧ w.party = some .debtorSettlor ∧ w.rivals = some false

/-! ## 지연배상 1년분(제360조 단서) -/

/-- [법리 year_third] 단서는 제3자를 위한 제한이다(90다8855). 채무자와 설정자는 주장할 수 없다. 피담보채무를 인수한 제3취득자는 채무자의 지위에 서므로
제3취득자는 인수하지 않았다는 사실이 있어야 제3자다. -/
def ThirdParty (w : World) : Prop :=
  w.party = some .junior ∨ w.party = some .creditor ∨ (w.party = some .acquirer ∧ w.debtAssumed = some false)

/-- 1년분 제한이 걸린다(제360조 단서). [법리 year_keun] 근저당권은 최고액이 한도이므로 단서가 적용되지 않고 지연이자는 최고액 안에서
전액 담보된다(2008다72318, 2021다240851). 피담보채권이 회생담보권이어도 같다([법리 year_keun_reorg], 2021다240851 s37). -/
def YearCap (w : World) : Prop :=
  (w.kind = some .ordinary ∨ (w.kind = some .titleSecurity ∧ w.yearCapBorrowed)) ∧ ThirdParty w

/-- 그 달의 날수. -/
def monthDays (y m : Nat) : Nat :=
  if m = 2 then (if (y % 4 = 0 ∧ y % 100 ≠ 0) ∨ y % 400 = 0 then 29 else 28)
  else if m = 4 ∨ m = 6 ∨ m = 9 ∨ m = 11 then 30 else 31

/-- 다음 날. -/
def nextDay (d : Date) : Date :=
  if d % 100 < monthDays (d / 10000) (d / 100 % 100) then d + 1
  else if d / 100 % 100 = 12 then (d / 10000 + 1) * 10000 + 101
  else (d / 100 + 1) * 100 + 1

/-- `day`의 지연배상은 담보되지 않는다: 이행기 다음 날부터 세어 1년이 지났다(다음 해 기산일 해당일부터).
이행기 직후의 1년으로 읽었다. 앞의 1년분을 이미 변제받은 경우는 다루지 않는다. -/
def DelayUnsecured (w : World) (day : Date) : Prop :=
  YearCap w ∧ ∃ due, w.dueOn = some due ∧ nextDay due + 10000 ≤ day

/-! ## 처분의 제한(제361조) -/

/-- 저당권이 채권과 함께 넘어갔다. 물권적 합의와 이전등기가 필요하고, 설정자(채무자·물상보증인)의 동의는 요건이 아니다([법리]).
근저당권은 확정 전에 채권 일부만 넘겨서는 따라가지 않으므로([법리]), 확정된 뒤에 양도했거나 계약상 지위를 넘겼어야 한다. -/
def MortgageTransferred (w : World) : Prop :=
  w.claimAssigned = some true ∧ w.mortgageAssigned = some true ∧ w.transferRegistered = some true ∧
    (w.kind = some .ordinary ∨ (Fixed w ∧ w.assignedAfterFix = some true) ∨
      (∃ d a, FixedOn w d ∧ w.assignedOn = some a ∧ d < a) ∨ w.contractAssigned = some true)

/-- 채권과 분리한 저당권만의 양도는 효력이 없다. -/
def SplitTransfer (w : World) : Prop :=
  w.mortgageAssigned = some true ∧ w.claimAssigned = some false

/-- [법리 assignor] 피담보채권을 넘긴 근저당권 명의인은 이전등기 전이라도 그 채권의 배당을 받을 지위를 잃는다(2001다77888 s13).
양수인이 근저당권을 이전받지 못할 장애가 있었으면 양도인이 배당받을 수 있으므로(2017다233795) 그런 장애가 없었어야 한다. -/
def AssignorLostShare (w : World) : Prop :=
  w.claimAssigned = some true ∧ w.transferRegistered = some false ∧ w.transferObstacle = some false

/-- 저당권도 채권과 함께 넘겼다. [법리 accessoriness] 피담보채권의 처분에는 특별한 사정이 없는 한 담보권의 처분도 포함되므로
(2003다61542), 따로 약정한 사실이 없어도 그런 특별한 사정이 증명되지 않았으면 함께 넘긴 것으로 본다. -/
def AssignedTogether (w : World) : Prop :=
  w.claimAssigned = some true ∧ (w.mortgageAssigned = some true ∨ w.detachProved = some false)

/-- [법리 assign_lag] 채권과 함께 넘겼으면 이전등기가 늦어 채권만 먼저 넘어갔어도 근저당권은 소멸하지 않는다(2001다77888, 2017다233795). -/
def MortgageSurvives (w : World) : Prop := AssignedTogether w

/-- [법리 notice_burden] 채무자가 대항요건의 흠을 다투면 저당권을 실행하는 양수인이 대항요건을 증명해야 한다
(경매개시결정에 대한 이의는 2019마71, 매각허가결정에 대한 즉시항고는 2024마6339 s19). -/
def AssigneeMustProveNotice (w : World) : Prop :=
  w.claimAssigned = some true ∧ w.debtorObjects = some true

/-! ## 공동저당(제368조) -/

/-- 제368조가 후순위자 사이의 이해를 조절하는 소유자 조합인가. 둘 다 채무자 소유이거나 둘 다 같은 물상보증인 소유이면 적용되고
([법리 same_surety], 2021다247258 s10), 채무자 소유와 물상보증인 소유가 섞이면 적용되지 않는다([법리 mixed_owner], 2008다41475;
이시배당은 [법리 mixed_seq], 95마500). 나머지는 정하지 않는다. 소유자는 후순위권을 설정할 때의 지위로 적으므로 뒤에 양도되어도
같고, 후순위자가 전세권자여도 같다([법리 owner_at_setting], 2021다247258 s11·s17). 함께 먼저 팔린 공동저당물 가운데 채무자 소유도
있었는지는 묻지 않는다([법리 with_debtor], 2012다99341 s17). -/
def SameSide (w : World) : Prop :=
  (w.ownerA = some .debtor ∧ w.ownerB = some .debtor) ∨
  (w.ownerA = some .surety ∧ w.ownerB = some .surety ∧ w.sameSurety = some true) ∨
  (w.otherOwnersApply ∧
    ¬ (w.ownerA = some .debtor ∧ w.ownerB = some .surety) ∧
    ¬ (w.ownerA = some .surety ∧ w.ownerB = some .debtor))

/-- 동시배당에서 경매대가에 비례하여 나눈다(제1항). -/
def ProRata (w : World) : Prop :=
  w.jointLien = some true ∧ w.dist = some .simultaneous ∧ SameSide w

/-- [법리 mixed_owner] 채무자 소유 `A`의 대가에서 먼저 배당하고 모자란 부분만 물상보증인 소유 `B`에서 배당한다(2008다41475).
물상보증인이 연대보증인을 겸해도 같다([법리 mixed_guarantor], 2014다231965 s14). -/
def DebtorFirst (w : World) : Prop :=
  w.jointLien = some true ∧ w.dist = some .simultaneous ∧
    w.ownerA = some .debtor ∧ w.ownerB = some .surety

/-- 비례 분담액(원 미만 버림). 채권이 두 대가의 합보다 크면 각 대가 전부다. -/
def proRataShare (claim a b : Won) : Won := min claim (a + b) * a / (a + b)

/-- 동시배당에서 `A`와 `B`가 분담하는 금액. -/
def Shares (w : World) (sa sb : Won) : Prop :=
  ∃ c a b, w.jointClaim = some c ∧ w.netA = some a ∧ w.netB = some b ∧
    ((ProRata w ∧ sa = proRataShare c a b ∧ sb = proRataShare c b a) ∨
     (DebtorFirst w ∧ sa = min c a ∧ sb = min (c - min c a) b))

/-- 먼저 팔린 `A`의 후순위저당권자가 `B`의 선순위 저당권을 대위한다(제2항 후문). -/
def JuniorSubrogates (w : World) : Prop :=
  w.jointLien = some true ∧ w.dist = some .sequential ∧ SameSide w

/-- 후순위자가 대위할 수 있는 금액: `A`의 남은 대가에서도 배당받지 못한 그의 채권액, `A`가 자기 분담액을 넘어 부담한 금액, `B`의 분담액 가운데 가장 작은 것. -/
def SubrogationAmount (w : World) (s : Won) : Prop :=
  JuniorSubrogates w ∧ ∃ c a b j, w.jointClaim = some c ∧ w.netA = some a ∧ w.netB = some b ∧
    w.juniorClaim = some j ∧
    s = min (max 0 (j - max 0 (a - c))) (min (proRataShare c b a) (max 0 (min c a - proRataShare c a b)))

/-- [법리 via_surety] 물상보증인 소유 `A`가 먼저 팔리면 물상보증인이 변제자대위로 `B`의 저당권을 얻고, `A`의 후순위저당권자는
물상대위처럼 그 저당권에서 우선변제를 받는다. `B`가 다른 물상보증인 소유이면 책임분담액을 넘은 때에 한한다.
물상보증인에게 구상권이 없으면 대위할 것도 없다. -/
def ViaSurety (w : World) : Prop :=
  w.jointLien = some true ∧ w.dist = some .sequential ∧ w.ownerA = some .surety ∧ ¬ w.noRecourse ∧
    (w.ownerB = some .debtor ∨
      (w.ownerB = some .surety ∧ w.sameSurety = some false ∧ w.overShare))

/-- [법리] 먼저 팔린 물상보증인에게 구상권이 없으면 그의 후순위저당권자도 채무자 소유 `B`의 저당권에 물상대위하지 못한다. -/
def ViaSuretyBarred (w : World) : Prop :=
  w.jointLien = some true ∧ w.ownerA = some .surety ∧ w.ownerB = some .debtor ∧ w.noRecourse

/-- `A`의 후순위저당권자가 어느 길로든 `B`의 선순위 저당권에서 변제받을 수 있다. 채무자 소유 `A`의 후순위자는 물상보증인 소유 `B`에
대위하지 못한다([법리 mixed_seq], 95마500, 95다36596). `B`가 나중에 공동담보로 추가되었어도 같다([법리 mixed_seq_added], 2013다207996 s8). -/
def JuniorReachesOther (w : World) : Prop := JuniorSubrogates w ∨ ViaSurety w

/-- 변제받기 전에 포기했다. -/
def ReleasedUnpaid (w : World) : Prop :=
  w.released = some true ∧ (w.releasedUnpaid = some true ∨
    ∃ r s, w.releasedOn = some r ∧ w.seniorPaidOn = some s ∧ r < s)

/-- [법리] 선순위자가 변제받기 전에 `B`의 저당권을 포기하면, 후순위자가 대위할 수 있었던 한도에서 `A`의 배당에서 후순위자에게
우선하지 못한다. `A`가 물상보증인 소유이면 물상보증인이 제485조로 면책을 주장할 수 있는 한도에서 그렇다. -/
def PriorityLostByRelease (w : World) : Prop :=
  ReleasedUnpaid w ∧
    (JuniorSubrogates w ∨ (ViaSurety w ∧ w.ownerB = some .debtor ∧ w.lossByFault))

/-- [법리 cut_off] 대위가 등기되지 않은 채 `B`의 저당권이 말소된 뒤 `B`에 권리를 얻은 제3자에게는 대위를 주장하지 못한다. -/
def SubrogationCutOff (w : World) : Prop :=
  JuniorReachesOther w ∧ w.subrogationNoted = some false ∧
    ∃ e a, w.erasedOn = some e ∧ w.thirdAcquiredOn = some a ∧ e < a

/-- 우선변제권을 행사해 받은 것으로 보는 절차: 스스로 또는 다른 사람이 신청한 경매·공매와 수용([법리 max_deduct], 2005다14502,
2013다16992), 회생담보권으로 인정받아 회생계획에 따라 받은 것([법리 max_deduct_reorg], 2013다16992). -/
def ByPriority : Receipt → Prop
  | .voluntarySale => False
  | .voluntary => False
  | _ => True

/-- 다른 목적물에서 `r`로 받은 돈이 나머지 목적물의 최고액을 줄인다: 우선변제권을 행사해 받은 경우이거나([법리 max_deduct]),
채무자 소유 `A`를 임의로 팔아 갚은 돈을 물상보증인 소유 `B`에 대해 따지는 경우다([법리 voluntary_surety], 2017다292756).
채무자 소유 `A`를 임의로 팔아 갚은 돈은 채무자 소유 `B`의 최고액을 줄이지 않는다([법리 voluntary_free], 2010다3681). -/
def ReducedBy (w : World) (r : Receipt) : Prop :=
  ByPriority r ∨ (r = .voluntarySale ∧ w.ownerA = some .debtor ∧ w.ownerB = some .surety) ∨
    (w.otherSaleReduces ∧ ¬ (w.ownerA = some .debtor ∧ w.ownerB = some .debtor))

/-- 다른 목적물에서 받은 돈이 나머지 목적물의 최고액을 줄인다. -/
def ReducesMax (w : World) : Prop :=
  w.kind = some .keun ∧ w.jointLien = some true ∧ ∃ r, w.receipt = some r ∧ ReducedBy w r

/-- 나머지 목적물에서 우선변제받을 수 있는 최고액의 잔액. -/
def RemainingMax (w : World) (m : Won) : Prop :=
  ReducesMax w ∧ ∃ x r, w.maxAmount = some x ∧ w.received = some r ∧ m = max 0 (x - r)

/-- 두 절차로 나누어 받았을 때의 잔액: 둘 다 최고액을 줄이는 것이면 둘을 모두 뺀다(2017다292756 s31·s32). -/
def RemainingMaxTwo (w : World) (m : Won) : Prop :=
  ReducesMax w ∧ (∃ r, w.receipt2 = some r ∧ ReducedBy w r) ∧
    ∃ x a b, w.maxAmount = some x ∧ w.received = some a ∧ w.received2 = some b ∧ m = max 0 (x - a - b)

/-- [법리 max_exhausted] 다른 목적물에서 최고액을 모두 우선변제받았으면 물상보증인이 내놓은 나머지 목적물 `B`의 공동근저당권은
소멸한다(2011다68012 s24. 95다36596은 근저당권자가 스스로 경매를 신청해 나머지 목적물도 확정된 때다). 뒤에 `B`를 양수한 제3취득자도 이를 주장할 수 있다. 채무자 소유의 `B`는 정하지 않는다. -/
def JointLienGone (w : World) : Prop := RemainingMax w 0 ∧ w.ownerB = some .surety

/-! ## 물상대위(제370조, 제342조) -/

/-- 물상대위의 대상이다(제342조, 제370조). 협의취득은 사법상의 매매여서 그 대금은 아니다([법리 fund_purchase], 80다2109). 매매대금도 같다. -/
def FundCovered (w : World) : Prop :=
  ∃ f, w.fund = some f ∧ match f with
    | .expropriation | .insurance | .damages | .jeonseRefund => True
    | .agreedPurchase | .salePrice => False
    | .other => w.otherFundCovered

/-- 지급·인도 전에 행사했다(제342조 후문). 같은 날이면 판단하지 않는다. -/
def BeforePayout (w : World) : Prop :=
  w.beforePayout = some true ∨ ∃ e p, w.exercisedOn = some e ∧ w.paidOutOn = some p ∧ e < p

/-- [법리] 늦어도 배당요구의 종기까지 행사했다. 종기는 공탁사유신고처럼 하루 가운데의 시점일 수 있어, 같은 날이면
날짜로 판단하지 않고 `byDeadline`으로 적게 한다. -/
def ByDeadline (w : World) : Prop :=
  w.byDeadline = some true ∨ ∃ e d, w.exercisedOn = some e ∧ w.demandDeadline = some d ∧ e < d

/-- 저당권자가 스스로 행사했다. -/
def Exercised (w : World) : Prop :=
  w.exercise = some .attachment ∨ w.exercise = some .dividendDemand

/-- 물상대위로 우선변제를 받는다. -/
def SubrogationPriority (w : World) : Prop :=
  FundCovered w ∧ Exercised w ∧ BeforePayout w ∧ (w.noDistribution = some true ∨ ByDeadline w)

/-- 제때 행사하지 못해 우선변제권을 잃었다([법리 subro_deadline], 2002다13539; 지급·인도 전이라는 것은 제342조 후문): 행사하지 않은 채 다른 사람이 돈을 받아 갔거나, 지급이나 배당요구의 종기보다
늦게 행사했다. 명령이 난 날이 이미 종기보다 늦으면 송달도 늦다. -/
def SubrogationLost (w : World) : Prop :=
  (w.exercise = some .notExercised ∧ ∃ r, w.recipient = some r) ∨
    w.byDeadline = some false ∨ w.beforePayout = some false ∨
    (∃ e d, w.exercisedOn = some e ∧ w.demandDeadline = some d ∧ d < e) ∨
    (w.exercise = some .attachment ∧ ∃ e d, w.orderedOn = some e ∧ w.demandDeadline = some d ∧ d < e) ∨
    (∃ e p, w.exercisedOn = some e ∧ w.paidOutOn = some p ∧ p < e)

/-- [법리] 저당권자가 행사하기 전에 대위물을 목적물 소유자가 받아 갔으면 저당권자는 그에게 부당이득을 구할 수 있다
(최고액을 한도로 하는 피담보채권액 안에서). -/
def Restitution (w : World) : Prop :=
  FundCovered w ∧ w.recipient = some .owner ∧
    (w.exercise = some .notExercised ∨ w.beforePayout = some false)

/-- [법리 no_restitution] 제때 행사하지 않은 저당권자는 먼저 받은 다른 채권자에게 부당이득을 구하지 못한다. -/
def NoRestitution (w : World) : Prop :=
  SubrogationLost w ∧ w.recipient = some .otherCreditor

/-- [법리 jeonse] 존속기간이 끝난 전세권 자체에는 저당권을 실행할 수 없고, 전세금반환채권에 물상대위해야 한다. -/
def JeonseLienEnded (w : World) : Prop := w.jeonseExpired = some true

/-! ## 2027-01 규칙 추가 -/

/-- [법리 extension_limit] 담보권 실행 경매의 신청채권자가 부대채권을 적었다가 채권계산서로 증액해 청구금액을 넓히는 것은 배당요구의 종기까지만
된다(99다11526의 시한은 구 민사소송법의 경락기일, 민사집행법에서는 배당요구의 종기: 2017다225619 1항, 2023다202532 s9).
신청서에 개괄적으로 적은 부대채권의 금액을 나중에 특정하는 것은 증액이 아니므로 `accessoryIncreased`로 적지 않는다. -/
def ExtensionBarred (w : World) : Prop :=
  w.accessoryIncreased = some true ∧ w.statementAfterDeadline = some true

/-- [법리 accessory_dividend] 물상대위로 압류명령을 신청하며 부대채권을 신청일 무렵까지의 확정금액으로 적었어도, 그 액수만 배당받겠다는 의사를
명확히 표시했다는 특별한 사정이 없으면, 배당절차에서 배당기일까지의 부대채권을 포함해 우선배당을 받는다(2017다256668 s10).
부대채권의 범위만 말한다. 제때 행사했는지는 `SubrogationPriority`가 따로 정한다. -/
def AccessoryThroughDividend (w : World) : Prop :=
  FundCovered w ∧ w.exercise = some .attachment ∧ w.accessoryFixedAtFiling = some true ∧
    w.dividendOpened = some true ∧ ¬ w.accessoryWaived

/-- [법리 tax_distribution] 물상대위권의 행사에 나아가지 않은 저당권자의 채권은 체납처분의 배분에서 구 국세징수법 제81조 제1항 제3호의
"압류재산에 관계되는 저당권에 의하여 담보된 채권"이 아니다(2010다46756 s16). -/
def TaxDistributionExcluded (w : World) : Prop :=
  w.taxDistribution = some true ∧ FundCovered w ∧
    (w.exercise = some .notExercised ∨ w.beforePayout = some false)

/-- [법리 vehicle_lost] 등록이 적법하게 직권으로 말소된 자동차가 다시 등록되어 제3자의 소유가 되면 설정자의 재산에서 벗어나므로, 저당권자는
차체에 대한 물상대위의 권리를 더 행사할 수 없고 저당권을 잃는다(2022다279788 s27). -/
def VehicleLienLost (w : World) : Prop :=
  w.vehicleLien = some true ∧ w.vehicleDeregistered = some true ∧ w.deregistrationLawful ∧ w.vehicleReregistered = some true

/-- 공동저당권 설정등기 전에 가압류등기를 마친 채권이 있다. 그 채권은 공동저당권과 동순위로 배당받는다([법리 same_rank_base], 2020다258893 s19). -/
def SameRank (w : World) : Prop :=
  ∃ a m, w.attachedOn = some a ∧ w.mortgagedOn = some m ∧ a < m

/-- [법리 same_rank_base] 동순위채권이 있는 목적물의 경매대가: 경매비용과 선순위채권을 뺀 잔여금액 `rest`를 공동저당 채권액과 동순위채권액에
비례해 나눈 금액 가운데 공동저당 채권의 몫 `b`(원 미만 버림, 2020다258893 s19·s21). 이 값이 `netA`·`netB`에 들어간다. -/
def DividendBase (w : World) (rest b : Won) : Prop :=
  SameRank w ∧ ∃ c s, w.jointClaim = some c ∧ w.attachedClaim = some s ∧ b = rest * c / (c + s)

/-- [법리 subrogee_yields] 같은 물상보증인이 소유하던 `A`·`B`에 공동저당을 설정하고 `A`에 후순위권을 설정한 다음 `A`나 `B`가 양도되었으면,
`B`의 소유자(물상보증인, 그에게서 양수한 제3취득자)의 변제자대위는 후순위자의 지위에 영향을 주지 않는 범위에서만 성립한다.
그래서 `A`에서 후순위자가 대위할 수 있었던 `s`원의 범위에서는 후순위자보다 우선하지 못한다(2021다247258 s11·s13). -/
def SubrogeeYields (w : World) (s : Won) : Prop :=
  w.ownerBPaid = some true ∧ w.ownerA = some .surety ∧ w.ownerB = some .surety ∧ w.sameSurety = some true ∧
    (∃ j t, w.juniorSetOn = some j ∧ w.transferredOn = some t ∧ j < t) ∧ SubrogationAmount w s

/-! ## 모델의 바탕 -/

/-- 아무것도 알려지지 않은 상태. 판례 모델은 여기서 필요한 필드만 바꾼다. -/
def World.base : World where
  kind := none
  party := none
  event := fun _ => none
  happened := fun _ => none
  commenced := none
  termSet := none
  settleAgreed := none
  debtsCleared := none
  dealingsEnded := none
  settleNoticeOn := none
  settleDays := none
  settleNoticeValid := False
  dealingsOver := False
  principalOn := none
  arisenAfter := fun _ => none
  covered := False
  changeAgreed := none
  changeBeforeFix := none
  maxAmount := none
  debt := none
  costs := none
  auctionFiled := none
  paid := none
  paidBy := none
  otherPayerDischarges := False
  debtAssumed := none
  overMax := none
  rivals := none
  dueOn := none
  yearCapBorrowed := False
  claimAssigned := none
  mortgageAssigned := none
  transferRegistered := none
  contractAssigned := none
  assignedAfterFix := none
  assignedOn := none
  debtorObjects := none
  jointLien := none
  dist := none
  ownerA := none
  ownerB := none
  sameSurety := none
  netA := none
  netB := none
  jointClaim := none
  released := none
  juniorClaim := none
  releasedUnpaid := none
  releasedOn := none
  seniorPaidOn := none
  lossByFault := False
  received := none
  receipt := none
  overShare := False
  noRecourse := False
  subrogationNoted := none
  erasedOn := none
  thirdAcquiredOn := none
  otherOwnersApply := False
  otherSaleReduces := False
  fund := none
  exercise := none
  jeonseExpired := none
  orderedOn := none
  exercisedOn := none
  paidOutOn := none
  demandDeadline := none
  noDistribution := none
  beforePayout := none
  byDeadline := none
  recipient := none
  otherFundCovered := False

/-! ## 일반 정리 -/

/-- 전액을 갚아야 하는 사람이 채무액보다 적게 갚았으면 말소를 구하지 못한다. -/
theorem not_discharged_of_short {w : World} {p d : Won} (hl : ¬ LimitedToMax w)
    (hp : w.paid = some (.amount p)) (hd : w.debt = some d) (hlt : p < d) : ¬ Discharged w := by
  rintro ⟨_, _, h | ⟨_, _, hl', _⟩⟩
  · rcases h with h | ⟨p', d', c, hp', hd', hc, hle⟩
    · rw [hp] at h; cases h
    · rw [hp] at hp'; rw [hd] at hd'
      cases hp'; cases hd'
      have h0 : 0 ≤ c := by
        rcases hc with ⟨_, h⟩ | ⟨_, h⟩
        · exact h
        · exact h ▸ Int.le_refl 0
      unfold Won at *
      omega
  · exact hl hl'

/-- 최고액의 제한을 주장할 수 없는 사람이고 채무가 최고액을 넘으면 전액을 갚아야 한다. -/
theorem wholeRequired_of {w : World} (ho : OverMax w) (hl : ¬ LimitedToMax w) : WholeRequired w :=
  ⟨ho, fun _ hp ⟨_, _, h⟩ => h.elim hp fun h => hl h.2.2.1⟩

/-- 전액을 갚아야 하는 사람이 최고액만 갚았으면 말소를 구하지 못한다. -/
theorem not_discharged_of_maxOnly {w : World} (hl : ¬ LimitedToMax w) (hs : w.paid = some .maxOnly) : ¬ Discharged w := by
  rintro ⟨_, _, h | ⟨_, _, hl', _⟩⟩
  · rcases h with h | ⟨p', d', c, hp', _⟩
    · rw [hs] at h; cases h
    · rw [hs] at hp'; cases hp'
  · exact hl hl'

/-- 구상권이 있는 다른 물상보증인의 부담으로 갚았으면 말소를 구하지 못한다. -/
theorem not_discharged_of_otherSurety {w : World} (h : w.paidBy = some .otherSurety) :
    ¬ w.noRecourse → ¬ Discharged w := by
  rintro hn ⟨_, ⟨q, hq, hne, _⟩, _⟩
  rw [h] at hq; cases hq; exact hn (hne rfl)

/-- 채무자 소유가 먼저 팔리고 나머지가 물상보증인 소유이면 후순위자는 대위하지 못한다. -/
theorem not_reaches_of_debtor_surety {w : World}
    (ha : w.ownerA = some .debtor) (hb : w.ownerB = some .surety) : ¬ JuniorReachesOther w := by
  rintro (⟨_, _, h⟩ | ⟨_, _, h, _⟩)
  · simp [SameSide, ha, hb] at h
  · simp [ha] at h

/-- 채무자 소유와 물상보증인 소유가 섞이면 비례 분담(제368조 제1항)이 적용되지 않는다. -/
theorem not_proRata_of_mixed {w : World}
    (h : (w.ownerA = some .debtor ∧ w.ownerB = some .surety) ∨
         (w.ownerA = some .surety ∧ w.ownerB = some .debtor)) : ¬ ProRata w := by
  rintro ⟨_, _, hs⟩
  rcases h with ⟨ha, hb⟩ | ⟨ha, hb⟩ <;> simp [SameSide, ha, hb] at hs

/-! ## 경계와 반례 -/

section Checks

private def loan (fix p : Date) : World :=
  { World.base with
    kind := some .keun, covered := True, principalOn := some p,
    event := fun c => if c = .otherAuctionPaid then some fix else none }

/-- 완납 전날 생긴 대출은 담보된다. -/
example : SecuredAt (loan 20200302 20200301) .otherAuctionPaid := by
  refine ⟨Or.inr trivial, Or.inl ⟨20200302, by simp [loan]⟩, Or.inr ⟨20200302, 20200301, ?_, rfl, by decide⟩⟩
  simp [loan]

/-- 완납 다음 날 생긴 대출은 담보되지 않는다. -/
example : ExcludedByFixing (loan 20200302 20200303) := by
  refine Or.inl ⟨.otherAuctionPaid, Or.inl ⟨20200302, by simp [loan]⟩, Or.inr ⟨20200302, 20200303, ?_, rfl, by decide⟩⟩
  simp [loan]

/-- 완납 당일 생긴 대출은 어느 쪽으로도 정하지 않는다(그 사건 기준). -/
example : ¬ AroseAfter (loan 20200302 20200302) .otherAuctionPaid ∧
    ¬ AroseBefore (loan 20200302 20200302) .otherAuctionPaid := by
  constructor <;> rintro (h | ⟨d, p, h1, h2, h3⟩)
  · simp [loan, World.base] at h
  · simp [loan, World.base] at h1 h2; subst h1; subst h2; exact Nat.lt_irrefl _ h3
  · simp [loan, World.base] at h
  · simp [loan, World.base] at h1 h2; subst h1; subst h2; exact Nat.lt_irrefl _ h3

/-- 다른 사람이 경매를 신청한 것만으로는 확정되지 않는다. -/
example : ¬ Fixed { World.base with event := fun c => if c = .otherAuctionFiled then some 20200101 else none } := by
  rintro (⟨c, h⟩ | ⟨_, h, _⟩)
  · cases c <;> simp [Fixes, Occurred, World.base] at h
  · exact h

/-- 개시결정 사실이 없으면 자신의 경매신청만으로 확정을 끌어내지 못한다. -/
example : ¬ Fixed { World.base with event := fun c => if c = .ownAuction then some 20200101 else none } := by
  rintro (⟨c, h⟩ | ⟨_, h, _⟩)
  · cases c <;> simp [Fixes, Occurred, World.base] at h
  · exact h

private def delay (k : Kind) (p : Party) : World :=
  { World.base with kind := some k, party := some p, dueOn := some 20200229 }

/-- 1년의 경계: 윤일 이행기의 다음 해 2월 28일은 담보되고 3월 1일은 담보되지 않는다. -/
example : ¬ DelayUnsecured (delay .ordinary .junior) 20210228 := by
  rintro ⟨_, d, h, hlt⟩; simp [delay] at h; subst h; exact absurd hlt (by decide)
example : DelayUnsecured (delay .ordinary .junior) 20210301 :=
  ⟨⟨Or.inl rfl, Or.inl rfl⟩, 20200229, rfl, by decide⟩
/-- 평년 2월 28일이 이행기이면 다음 해 윤일까지 담보된다. 연말도 맞다. -/
example : nextDay 20190228 + 10000 = 20200301 ∧ nextDay 20191231 + 10000 = 20210101 ∧
    nextDay 20200228 = 20200229 := by decide

/-- 채무자 겸 설정자와 근저당권에는 1년분 제한이 걸리지 않는다. -/
example : ¬ YearCap (delay .ordinary .debtorSettlor) := by
  rintro ⟨_, h⟩; simp [ThirdParty, delay] at h
example : ¬ YearCap (delay .keun .junior) := by
  rintro ⟨h | ⟨h, _⟩, _⟩ <;> simp [delay] at h

/-- 제3취득자는 피담보채무를 인수하지 않았다는 사실이 있어야 1년분 제한을 주장한다. 인수했거나 인수했는지 모르면 서지 않는다
(고치기 전에는 셋 다 섰다). -/
example : YearCap { delay .ordinary .acquirer with debtAssumed := some false } :=
  ⟨Or.inl rfl, Or.inr (Or.inr ⟨rfl, rfl⟩)⟩
example : ¬ YearCap { delay .ordinary .acquirer with debtAssumed := some true } := by
  rintro ⟨_, h⟩; simp [ThirdParty, delay] at h
example : ¬ YearCap (delay .ordinary .acquirer) := by
  rintro ⟨_, h⟩; simp [ThirdParty, delay, World.base] at h

/-- 최고액만 갚은 물상보증인은 말소를 구할 수 있고, 같은 금액을 갚은 채무자 겸 설정자는 구할 수 없다. -/
private def pay (p : Party) : World :=
  { World.base with
    kind := some .keun, party := some p, happened := fun c => if c = .termEnd then some true else none,
    maxAmount := some 100, debt := some 130, auctionFiled := some false, paid := some (.amount 100), paidBy := some .claimant }
example : Discharged (pay .surety) :=
  ⟨Or.inr (Or.inl ⟨.termEnd, Or.inr (by simp [pay])⟩), ⟨.claimant, rfl, by simp, fun _ => ⟨.surety, rfl, by simp⟩⟩,
    Or.inr ⟨rfl, rfl, Or.inl rfl,
    Or.inr ⟨100, 100, 0, rfl, rfl, Or.inr ⟨rfl, rfl⟩, by decide⟩⟩⟩
example : ¬ Discharged (pay .debtorSettlor) :=
  not_discharged_of_short (p := 100) (d := 130) (by simp [LimitedToMax, pay]) rfl rfl (by decide)

/-- 채무 130, 최고액 100인데 100만 갚은 제3취득자: 피담보채무를 인수하지 않았으면 말소를 구할 수 있고, 인수했거나 인수했는지 모르면
구한다고 하지 않는다. 고치기 전에는 인수한 때에도 `Discharged`가 서면서 `AcquirerStanding`은 서지 않았다. -/
example : Discharged { pay .acquirer with debtAssumed := some false } :=
  ⟨Or.inr (Or.inl ⟨.termEnd, Or.inr (by simp [pay])⟩), ⟨.claimant, rfl, by simp, fun _ => ⟨.acquirer, rfl, by simp⟩⟩,
    Or.inr ⟨rfl, rfl, Or.inr ⟨rfl, rfl⟩, Or.inr ⟨100, 100, 0, rfl, rfl, Or.inr ⟨rfl, rfl⟩, by decide⟩⟩⟩
example : ¬ Discharged { pay .acquirer with debtAssumed := some true } ∧
    ¬ AcquirerStanding { pay .acquirer with debtAssumed := some true } :=
  ⟨not_discharged_of_short (p := 100) (d := 130) (by simp [LimitedToMax, pay]) rfl rfl (by decide),
    by simp [AcquirerStanding]⟩
example : ¬ Discharged (pay .acquirer) :=
  not_discharged_of_short (p := 100) (d := 130) (by simp [LimitedToMax, pay, World.base]) rfl rfl (by decide)

/-- 전액을 스스로 갚은 후순위 저당권자나 그 밖의 채권자가 말소를 구할 수 있는지는 정하지 않는다. 고치기 전에는 `Discharged`가 섰다. -/
private def payWhole (p : Party) : World := { pay p with paid := some .whole }
example : ¬ Discharged (payWhole .junior) ∧ ¬ Discharged (payWhole .creditor) := by
  constructor <;> rintro ⟨_, ⟨q, hq, _, h⟩, _⟩ <;>
    (simp [payWhole, pay] at hq; subst hq; obtain ⟨p, hp, ho⟩ := h rfl; simp [payWhole, pay] at hp; subst hp
     simp [payWhole, pay, World.base] at ho)
/-- 막은 것이 아니라 열어 둔 것이다: 그 변제가 소멸의 사유가 된다는 평가가 있으면 선다. -/
example : Discharged { payWhole .junior with otherPayerDischarges := True } :=
  ⟨Or.inr (Or.inl ⟨.termEnd, Or.inr (by simp [payWhole, pay])⟩),
    ⟨.claimant, rfl, by simp, fun _ => ⟨.junior, rfl, fun _ => trivial⟩⟩, Or.inl (Or.inl rfl)⟩
/-- 채무자 겸 설정자가 전액을 스스로 갚았으면 말소를 구할 수 있다. 말소를 구하는 사람이 누구인지 모르면 서지 않는다. -/
example : Discharged (payWhole .debtorSettlor) :=
  ⟨Or.inr (Or.inl ⟨.termEnd, Or.inr (by simp [payWhole, pay])⟩),
    ⟨.claimant, rfl, by simp, fun _ => ⟨.debtorSettlor, rfl, by simp⟩⟩, Or.inl (Or.inl rfl)⟩
example : ¬ Discharged { payWhole .junior with party := none } := by
  rintro ⟨_, ⟨q, hq, _, h⟩, _⟩
  simp [payWhole, pay] at hq; subst hq; obtain ⟨p, hp, _⟩ := h rfl; simp at hp

/-- 비례 분담의 계산: 대가 300·100, 채권 200이면 150·50이다. 채권이 대가의 합을 넘으면 대가 전부다. -/
example : proRataShare 200 300 100 = 150 ∧ proRataShare 200 100 300 = 50 := by decide
example : proRataShare 500 300 100 = 300 ∧ proRataShare 500 100 300 = 100 := by decide

private def fire (e : Date) : World :=
  { World.base with
    fund := some .insurance, exercise := some .attachment, exercisedOn := some e,
    paidOutOn := some 20200601, demandDeadline := some 20200510 }

/-- 결산기 지정: 1999. 1. 31.에 30일을 더하면 3. 2.이고 3. 1.이 아니다. -/
example : dayNum 19990131 + 30 = dayNum 19990302 ∧ dayNum 19990131 + 30 ≠ dayNum 19990301 := by decide

/-- 종기 전날은 제때이고 다음 날은 늦다. 당일은 날짜만으로 정하지 않는다. -/
example : SubrogationPriority (fire 20200509) :=
  ⟨⟨.insurance, rfl, trivial⟩, Or.inl rfl, Or.inr ⟨20200509, 20200601, rfl, rfl, by decide⟩,
    Or.inr (Or.inr ⟨20200509, 20200510, rfl, rfl, by decide⟩)⟩
example : SubrogationLost (fire 20200511) :=
  Or.inr (Or.inr (Or.inr (Or.inl ⟨20200511, 20200510, rfl, rfl, by decide⟩)))
example : ¬ ByDeadline (fire 20200510) ∧ ¬ SubrogationLost (fire 20200510) := by
  constructor
  · rintro (h | ⟨e, d, h1, h2, h3⟩)
    · simp [fire, World.base] at h
    · simp [fire] at h1 h2; subst h1; subst h2; exact absurd h3 (by decide)
  · rintro (⟨h, _⟩ | h | h | ⟨e, d, h1, h2, h3⟩ | ⟨_, _, _, h, _⟩ | ⟨e, d, h1, h2, h3⟩)
    · simp [fire] at h
    · simp [fire, World.base] at h
    · simp [fire, World.base] at h
    · simp [fire] at h1 h2; subst h1; subst h2; exact absurd h3 (by decide)
    · simp [fire, World.base] at h
    · simp [fire] at h1 h2; subst h1; subst h2; exact absurd h3 (by decide)

/-- 구상권이 없으면 대위와 대위 배제가 함께 서지 않는다. -/
example (w : World) (h : ViaSuretyBarred w) : ¬ ViaSurety w := fun hv => hv.2.2.2.1 h.2.2.2

/-- 임의환가로 받은 돈: 나머지가 물상보증인 소유이면 최고액이 줄고 채무자 소유이면 줄지 않는다. -/
private def sold (b : Owner) : World :=
  { World.base with
    kind := some .keun, jointLien := some true, ownerA := some .debtor, ownerB := some b,
    maxAmount := some 100, received := some 30, receipt := some .voluntarySale }
example : RemainingMax (sold .surety) 70 :=
  ⟨⟨rfl, rfl, _, rfl, Or.inr (Or.inl ⟨rfl, rfl, rfl⟩)⟩, 100, 30, rfl, rfl, by decide⟩
example : ¬ ReducesMax (sold .debtor) := by
  rintro ⟨_, _, r, h, hp⟩; simp [sold] at h; subst h; rcases hp with hp | ⟨_, _, hp⟩ | ⟨hp, _⟩
  · exact hp
  · simp [sold] at hp
  · exact hp

/-- 채무자가 최고액만큼 일부 변제한 것으로는 물상보증인이 말소를 구하지 못한다. -/
example : ¬ Discharged { pay .surety with paidBy := some .debtor } := by
  rintro ⟨_, _, (h | ⟨p, d, c, h1, h2, h3, h4⟩) | ⟨_, h, _⟩⟩
  · simp [pay] at h
  · simp [pay] at h1 h2; subst h1; subst h2
    have h0 : (0 : Int) ≤ c := by
      rcases h3 with ⟨_, h⟩ | ⟨_, h⟩
      · exact h
      · exact h ▸ Int.le_refl 0
    unfold Won at *
    omega
  · simp at h

/-- 대위액: 대가 300·300, 선순위 200, 후순위 150이면 후순위자는 `A`에서 100을 받고 50만 대위한다. -/
example : min (max 0 (150 - max 0 (300 - 200)))
    (min (proRataShare 200 300 300) (max 0 (min 200 300 - proRataShare 200 300 300))) = 50 := by decide

/-- 종기 전에 배당요구를 했으면 뒤늦은 압류명령이 있어도 우선변제권을 잃지 않는다. -/
example : ¬ SubrogationLost { fire 20200501 with exercise := some .dividendDemand, orderedOn := some 20200520 } := by
  rintro (⟨h, _⟩ | h | h | ⟨e, d, h1, h2, h3⟩ | ⟨h, _⟩ | ⟨e, d, h1, h2, h3⟩)
  · simp at h
  · simp [fire, World.base] at h
  · simp [fire, World.base] at h
  · simp [fire] at h1 h2; subst h1; subst h2; exact absurd h3 (by decide)
  · simp at h
  · simp [fire] at h1 h2; subst h1; subst h2; exact absurd h3 (by decide)

/-- 확정 전에 한 채권양도는 나중에 확정되어도 근저당권을 옮기지 않는다. -/
example : ¬ MortgageTransferred
    { World.base with
      kind := some .keun, claimAssigned := some true, mortgageAssigned := some true, transferRegistered := some true,
      event := fun c => if c = .otherAuctionPaid then some 20300101 else none, assignedOn := some 20200101 } := by
  rintro ⟨_, _, _, h | ⟨_, h⟩ | ⟨d, a, h1, h2, h3⟩ | h⟩
  · simp at h
  · simp [World.base] at h
  · simp at h2; subst h2
    rcases h1 with ⟨c, _, hc⟩ | ⟨h, _⟩
    · cases c <;> simp at hc
      subst hc; exact absurd h3 (by decide)
    · exact h
  · simp [World.base] at h

/-- 아무것도 모르면 어느 결론도 나오지 않는다(두 값 모두 가능한 세계가 있다). -/
example : ¬ SubrogationLost World.base ∧ ¬ SubrogationPriority World.base := by
  constructor
  · rintro (⟨h, _⟩ | h | h | ⟨_, _, h, _⟩ | ⟨h, _⟩ | ⟨_, _, h, _⟩) <;> simp [World.base] at h
  · rintro ⟨⟨_, h, _⟩, _⟩; simp [World.base] at h

/-- 2027-01 규칙의 반례: 종기 전에 낸 계산서로는 확장이 막히지 않는다. -/
example : ¬ ExtensionBarred { World.base with accessoryIncreased := some true, statementAfterDeadline := some false } := by
  rintro ⟨_, h⟩; simp at h
/-- 신청일까지만 배당받겠다는 의사가 명확하면 배당기일까지의 부대채권은 나오지 않는다. -/
example : ¬ AccessoryThroughDividend
    { fire 20200501 with accessoryFixedAtFiling := some true, dividendOpened := some true, accessoryWaived := True } := by
  rintro ⟨_, _, _, _, h⟩; exact h trivial
/-- 제때 물상대위를 행사했으면 체납처분의 배분에서 빠지지 않는다. -/
example : ¬ TaxDistributionExcluded { fire 20200501 with taxDistribution := some true, beforePayout := some true } := by
  rintro ⟨_, _, h | h⟩ <;> simp [fire] at h
/-- 물상보증인은 최고액만 갚아도 되므로 전액을 요구하지 못한다. 채무자 겸 설정자는 전액이다. -/
example : ¬ WholeRequired (pay .surety) := by
  rintro ⟨_, h⟩
  refine h (some (.amount 100)) ?_ ⟨Or.inr (Or.inl ⟨.termEnd, Or.inr (by simp [pay])⟩),
    ⟨.claimant, rfl, by simp, fun _ => ⟨.surety, rfl, by simp⟩⟩,
    Or.inr ⟨rfl, rfl, Or.inl rfl, Or.inr ⟨100, 100, 0, rfl, rfl, Or.inr ⟨rfl, rfl⟩, by decide⟩⟩⟩
  rintro (h | ⟨p, d, c, h1, h2, h3, h4⟩)
  · simp at h
  · simp [pay] at h1 h2; subst h1; subst h2
    have h0 : (0 : Int) ≤ c := by
      rcases h3 with ⟨_, h⟩ | ⟨_, h⟩
      · exact h
      · exact h ▸ Int.le_refl 0
    unfold Won at *
    omega
example : WholeRequired (pay .debtorSettlor) :=
  wholeRequired_of (Or.inr ⟨130, 100, rfl, rfl, by decide⟩) (by simp [LimitedToMax, pay])
/-- 회생절차가 개시되었어도 확정되지 않는 특별한 사정이 있으면 확정되지 않는다. -/
example : ¬ Fixes { World.base with happened := fun _ => some true, reorgKeepsOpen := True } .reorganization := fun h => h.2 trivial
/-- 양수인이 근저당권을 이전받지 못할 장애가 있었으면(2017다233795) 양도인이 배당받을 지위를 잃었다고 하지 않는다. -/
example : ¬ AssignorLostShare
    { World.base with claimAssigned := some true, transferRegistered := some false, transferObstacle := some true } := by
  rintro ⟨_, _, h⟩; simp at h
/-- 저당권의 양도를 배제하는 특약이 증명되었으면 함께 넘긴 것이 아니다. -/
example : ¬ MortgageSurvives { World.base with claimAssigned := some true, detachProved := some true } := by
  rintro ⟨_, h | h⟩ <;> simp [World.base] at h
/-- 채무자 소유의 나머지 목적물은 최고액이 다 빠졌어도 근저당권이 소멸한다고 하지 않는다. -/
example : ¬ JointLienGone { sold .debtor with received := some 100, receipt := some .auctionDividend } := by
  rintro ⟨_, h⟩; simp [sold] at h
/-- 말소만 되고 제3자 명의로 다시 등록되지 않았으면 저당권을 잃지 않는다. -/
example : ¬ VehicleLienLost { World.base with vehicleLien := some true, vehicleDeregistered := some true } := by
  rintro ⟨_, _, h⟩; simp [World.base] at h
/-- 가압류등기가 저당권 설정등기보다 뒤이면 동순위가 아니다. 잔여 880, 저당 280, 동순위 600이면 경매대가는 280이다. -/
private def attached (a : Date) : World :=
  { World.base with attachedOn := some a, mortgagedOn := some 20130429, attachedClaim := some 600, jointClaim := some 280 }
example : ¬ SameRank (attached 20130430) := by
  rintro ⟨a, m, h1, h2, h3⟩; simp [attached] at h1 h2; subst h1; subst h2; exact absurd h3 (by decide)
example : DividendBase (attached 20120622) 880 280 :=
  ⟨⟨_, _, rfl, rfl, by decide⟩, _, _, rfl, rfl, by decide⟩
/-- 후순위권을 설정하기 전에 이미 소유자가 갈렸으면 이 법리는 서지 않는다. -/
example (s : Won) : ¬ SubrogeeYields { World.base with juniorSetOn := some 20140101, transferredOn := some 20131129 } s := by
  rintro ⟨_, _, _, _, ⟨j, t, h1, h2, h3⟩, _⟩; simp at h1 h2; subst h1; subst h2; exact absurd h3 (by decide)

end Checks

end VJK.Civil.Mortgage

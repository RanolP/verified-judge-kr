import VerifiedJudgeKr.Basic

/-!
# 양도·취득의 시기 (명제 규칙)

소득세법 제98조, 시행령 제162조 제1항, 시행규칙 제78조 제3항 /
구 소득세법 제27조, 구 시행령 제53조, 구 시행령 제108조.

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/소득세법/…/index.tsv`와
`docs/pit98/rules.json`에, 버전표는 `docs/pit98/versions.md`에 있다. 각 정의 옆에 조문 번호와 개정 공포번호·적용례를 적는다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것. 계약일, 잔금 지급일, 등기접수일,
   분할 횟수, 처분이 시기로 본 날 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드와 `docs/pit98/rules.json`의 `evaluative` 목록):
   "대금을 청산한 날이 분명하지 아니하다", "대금을 청산하기 전에 등기했다", "완성 또는 확정되지 아니한 자산"처럼 원자 사실로 풀지 못한 판단.
   판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓸 수 있다.
3. **법령 규칙**(이 파일의 `def`·`inductive`): 조문을 옮긴 명제. 판례 법리에서 온 것은 `[법리]`로 표시하고
   출처 판결을 `docs/pit98/rules.json`의 `doctrines`에 적는다.

질문은 옛 구조와 같다: 과세관청이 자산의 양도시기·취득시기를 어느 날로 보고(또는 어느 기준일의 앞뒤라고 전제하고) 한
처분이 그 시기 판단에서 적법한가. `Timing w b d`는 "법령이 정한 시기가 사건 `b`의 날 `d`다"이고,
`Lawful w`/`Unlawful w`는 그것이 처분의 전제(`w.premise`)와 맞는지/어긋나는지다.

**본문과 각 호의 관계.** 조문은 "각 호의 경우를 제외하고는 대금을 청산한 날"이라고 한다. 그래서 본문(`Timing.payment`)은
각 호(와 미완성·미확정 자산)에 해당하지 않을 것(`¬ Excepted`)을 요건으로 둔다. 각 호에 해당하지 않는다는 문장이 판결문에 없으면 그것을
사실로 적지 않고 목표의 가정(`¬ PaymentExcepted w → …`)으로 드러낸다. 법원이 어느 호의 해당 여부를 판단했으면 그 부정을 목표에 더해 증명한다.
호 안의 단서(등기원인일부터 1월, 첫회 부불금 전의 등기, 사용승인 전의 사용)도 요건으로 둔다.
`Timing`은 그래도 함수가 아니다(구법의 "영수한 날 또는 영수할 날", 교환·현물출자 같은 판례 법리의 날은 서로 배제하지 않는다).
그래서 `Lawful w`와 `Unlawful w`는 서로의 부정이 아니다.

사람 검토 전이다.
-/

namespace VJK.PIT.TransferDate

/-! ## 원자 사실의 어휘 -/

/-- 이전(취득·양도)의 원인(사실). -/
inductive Kind
  /-- 매매 등 일반 유상 이전(협의취득 포함). -/
  | sale
  /-- 경매. -/
  | auction
  /-- 공익사업을 위한 수용. -/
  | expropriation
  /-- 교환. -/
  | exchange
  /-- 법인에 대한 현물출자. -/
  | corpContribution
  /-- 조합(동업)에 대한 현물출자. -/
  | partnershipContribution
  /-- 상속. -/
  | inheritance
  /-- 증여. -/
  | gift
  /-- 민법 제245조 제1항 점유취득시효. -/
  | adversePossession
  /-- 환지처분으로 취득한 토지. -/
  | replotting
  /-- 공익사업의 지장물 보상(사업시행자가 지장물 가격 상당의 보상금을 주고 철거할 수 있게 된 것). -/
  | obstacle
  /-- 이혼 재산분할로 이전받은 자산. -/
  | propertyDivision
  /-- 그 밖. -/
  | other
  deriving Repr, DecidableEq

/-- 시기의 기준이 되는 사건. `Timing`이 어느 조문으로 정해졌는지를 나타낸다. -/
inductive Basis
  /-- 대금을 청산한 날(본문). -/
  | payment
  /-- [법리] 대가적 급부가 사회통념상 거의 전부 이행된 날. -/
  | nearlyPaid
  /-- 등기·등록 접수일, 명의개서일. -/
  | registration
  /-- 등기원인일. -/
  | regCause
  /-- 매매계약서의 잔금지급약정일. -/
  | balanceDue
  /-- 계약금 외 대가의 일부(중도금, 첫회 부불금)를 영수한 날. -/
  | firstPart
  /-- 계약금 외 대가의 일부를 영수할 날(계약서에 정한 날). -/
  | firstPartDue
  /-- 계약을 체결한 날. -/
  | contract
  /-- 소유권이전등기 접수일·인도일·사용수익일 중 빠른 날. -/
  | handover
  /-- 사용승인서(준공검사필증·사용검사필증) 교부일. -/
  | approval
  /-- 사실상 사용일, 임시사용승인(가사용승인)일. -/
  | use
  /-- 상속이 개시된 날, 증여를 받은 날. -/
  | succession
  /-- 점유를 개시한 날. -/
  | possession
  /-- [법리] 취득시효가 완성된 날. -/
  | prescription
  /-- 수용: 대금청산일·수용의 개시일·소유권이전등기접수일 중 빠른 날. -/
  | expropriation
  /-- 소유권 관련 소송 판결 확정일. -/
  | suitFinal
  /-- 목적물이 완성 또는 확정된 날. -/
  | completion
  /-- 종전 취득일(환지 전 토지의 취득일, [법리] 재산분할 전 최초 취득일). -/
  | priorAcq
  /-- [법리] 설립등기일(법인 발기설립 현물출자). -/
  | incorporation
  /-- [법리] 조합에 현물출자를 이행한 때. -/
  | contribution
  /-- [법리] 교환으로 취득하는 자산의 실질적 처분권을 취득한 때. -/
  | disposalPower
  /-- [법리] 소득이 성숙·확정된 때. -/
  | matured
  /-- [법리] 주식회사의 잔여재산 분배결의가 있은 날. -/
  | distribution
  deriving Repr, DecidableEq

/-- 계약에서 정한 최종 할부금(부불금)의 지급기일이 정해진 방식(사실). -/
inductive Due
  /-- 날짜로 정했다. -/
  | on (d : Date)
  /-- 첫회 부불금 지급일부터의 할부기간(개월 수)으로 정했다. -/
  | monthsAfterFirst (m : Nat)
  /-- 계약 당시 날짜를 알 수 없는 일(사업승인 등)에 달려 있다. -/
  | contingent
  deriving Repr, DecidableEq

/-- 수용보상금을 공탁한 까닭(사실). -/
inductive DepositReason
  /-- 소유자가 수용재결에서 정한 보상금의 수령을 거절했다. -/
  | refused
  /-- 보상금 채권의 귀속에 다툼이 있어 처분금지가처분이 내려졌다. -/
  | disputed
  deriving Repr, DecidableEq

/-- 처분이 전제한 시기(사실). 처분서·판결문이 적은 것만 옮긴다. -/
inductive Premise
  /-- 처분은 `t`를 양도(취득)시기로 보았다. -/
  | on (t : Date)
  /-- 처분은 시기가 `k` 전임을 전제한다(`k`는 판결문의 요건에서 계산한 기준일일 수 있다. 계산은 `note`에 적는다). -/
  | before (k : Date)
  /-- 처분은 시기가 `k` 또는 그 뒤임을 전제한다. -/
  | onOrAfter (k : Date)
  /-- 처분은 시기가 `k` 또는 그 전임을 전제한다(상속재산으로 과세했으면 피상속인이 상속개시일까지 취득했다는 전제다). -/
  | notAfter (k : Date)
  /-- 처분은 시기가 `y`년에 속함을 전제한다(귀속연도). -/
  | inYear (y : Nat)
  deriving Repr, DecidableEq

/-- 날 `d`가 처분의 전제와 맞는다.
[법리 estate_timing] 상속세에서 재산이 상속재산에 드는지도 소득세법의 취득·양도시기 규정을 준용해 정한다(2005두13148 s9).
그래서 상속세 처분의 전제도 같은 모양(`notAfter` 상속개시일)으로 견준다. -/
def Premise.Fits : Premise → Date → Prop
  | .on t, d => d = t
  | .before k, d => d < k
  | .onOrAfter k, d => k ≤ d
  | .notAfter k, d => d ≤ k
  | .inYear y, d => d / 10000 = y

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다. -/
structure World where
  -- 조문 버전을 정하는 사실
  /-- 판결문이 "구 소득세법(… 법률 제n호로 개정되기 전의 것)"이라고 적은 n. 표기가 없으면 `none`. -/
  lawBefore : Option Nat
  /-- 판결문이 "구 소득세법 시행령(… 대통령령 제n호로 개정되기 전의 것)"이라고 적은 n. 표기가 없으면 `none`. -/
  decreeBefore : Option Nat
  /-- 다투는 것이 취득시기다(`false`면 양도시기). -/
  acquisition : Bool
  /-- 취득시기 쟁점에서, 그 자산을 양도한 날로 판결문이 적은 날. [법리] 양도시기의 규정으로 취득시기도 정한다(2001두11144). -/
  transferDate : Option Date
  -- 거래
  kind : Kind
  /-- 양도(취득)한 자산이 부동산(토지·건물)이다. 1994~1995년 양도분의 장기할부조건 기산일을 가른다(구 영 제108조). -/
  realEstate : Bool
  /-- 계약을 체결한 날. -/
  contract : Option Date
  /-- 계약금 외 대가의 일부(중도금, 첫회 부불금. 중도금 약정이 없으면 잔금)를 처음 영수한 날. -/
  firstPart : Option Date
  /-- 계약서에 정한, 계약금 외 대가의 일부를 영수할 날(구 법 제27조 제3항). -/
  firstPartDue : Option Date
  /-- 약정한 대금을 모두 실제로 지급한 날(잔금지급약정일이 아니다). 무엇을 청산으로 볼지 다툰 것은 여기 적지 않고
  아래의 낮은 사실(`pricePaid`, `deposit`, `compensationDone`, `priceAfter`)로 적어 `Settled`가 끌어낸다. -/
  paid : Option Date
  /-- 매매계약서에 적힌 잔금지급약정일. -/
  balanceDue : Option Date
  /-- 등기부의 등기원인일. -/
  regCause : Option Date
  /-- 양수인 앞 소유권이전등기(등록·명의개서 포함) 접수일.
  [법리 nominee_reg] 3자간 등기명의신탁의 명의수탁자 앞 등기는 제2호에 들지 않는다(2015두41630, `regToNonBuyer`). -/
  reg : Option Date
  /-- `reg`의 등기가 양도인과 계약한 실제 매수인이 아니라 그 매수인 쪽의 다른 사람 명의로 마쳐졌다(3자간 등기명의신탁의 모양). -/
  regToNonBuyer : Bool
  /-- 등기원인일부터 등기접수일까지 1월을 넘는지(날짜 없이 넘는지만 인정된 때). -/
  regGapOverMonth : Option Bool
  /-- 현실로 인도한 날. -/
  delivery : Option Date
  /-- 계약의 특약으로 매수인이 사용권을 갖기로 한 첫날. -/
  useRight : Option Date
  /-- 사용수익일. -/
  useStart : Option Date
  -- 장기할부(연불)조건
  /-- 계약금을 뺀 대금을 나누어 받기로 한 횟수. -/
  nInst : Option Nat
  /-- 계약에서 정한 최종 할부금(부불금)의 지급기일. 실제 지급이 늦어지거나 앞당겨진 날이 아니다. -/
  lastDue : Option Due
  -- 대금 청산을 다툰 사건의 낮은 사실
  /-- 매도인에게 지급하기로 한 매매대금(정한 금액)을 모두 지급한 날. -/
  pricePaid : Option Date
  /-- 매수인이 매도인의 양도소득세를 부담하기로 했고, 그 상당액을 지급했다는 것은 인정되지 않았다. -/
  buyerTaxLeft : Bool
  /-- 수용재결에서 정한 손실보상금을 공탁한 날과 그 까닭. -/
  deposit : Option (Date × DepositReason)
  /-- 지장물 보상금(유보금 포함)을 모두 수령한 날. -/
  compensationDone : Option Date
  /-- 같은 약정의 다른 소유자가 자기 몫의 지장물 보상금을 모두 수령한 날. -/
  coCompensationDone : Option Date
  /-- 매매목적물의 범위가 확정된 뒤의 그 범위에 대한 대금(원). -/
  priceAfter : Option Nat
  /-- 그 전에 이미 지급한 계약금·중도금의 합계(원). -/
  prepaid : Option Nat
  -- 자기가 건설한 건축물
  /-- 자기가 건설한 건축물이다. -/
  selfBuilt : Bool
  /-- 재개발·재건축조합의 조합원이 조합에서 취득하는 조합원공급분 주택이다. -/
  memberHousing : Bool
  /-- 사용승인서(준공검사필증·사용검사필증) 교부일. -/
  useApproval : Option Date
  /-- 사실상 사용한 날 또는 임시사용승인(가사용승인)을 받은 날. 둘 다 있으면 빠른 날. -/
  earlyUse : Option Date
  /-- 건축허가를 받지 않고 지었다. -/
  noPermit : Bool
  /-- 조합원이 신축주택이 완성된 뒤에 분양대금의 잔금을 치렀는지. -/
  balanceAfterDone : Option Bool
  -- 그 밖의 호
  /-- 상속이 개시된 날 또는 증여를 받은 날. -/
  succession : Option Date
  /-- 점유를 개시한 날(점유취득시효). -/
  possessionStart : Option Date
  /-- 취득시효가 완성된 날. -/
  prescriptionDone : Option Date
  /-- 수용의 개시일. -/
  expStart : Option Date
  /-- 소유권에 관한 소송으로 보상금이 공탁되었다. -/
  ownershipSuitDeposit : Bool
  /-- 그 소유권 관련 소송의 판결 확정일. -/
  suitFinal : Option Date
  /-- 목적물이 완성 또는 확정된 날(준공일, 지번·지적 확정일, 매매목적물의 범위를 정한 판결이 확정된 날 등 판결문이 적은 날). -/
  completion : Option Date
  /-- 매매 당시 목적물인 토지의 위치와 경계가 특정되어 있었다. -/
  siteFixed : Bool
  /-- 그 토지를 일정한 금액의 대금으로 정하여 팔았다. -/
  fixedPrice : Bool
  /-- 토지 자체를 판 것이고, 대금 청산 때 매수인이 사용승낙을 받아 그 지상에서 공사를 하고 있었다. -/
  landInUse : Bool
  /-- 종전 취득일: 환지 전 토지의 취득일, 재산분할 전 상대방의 최초 취득일. -/
  priorAcq : Option Date
  /-- 현물출자를 받은 법인의 설립등기일. -/
  incorporation : Option Date
  /-- 조합에 현물출자를 이행한 날. -/
  contributionDone : Option Date
  /-- 계약이 계약금 뒤 중도금(그와 비슷한 금품)의 지급 없이 바로 잔금을 지급하기로 되어 있다. -/
  noMiddlePay : Bool
  /-- 주식회사의 청산절차에서 잔여재산을 주주에게 분배하는 결의가 실제로 성립한 날(결의서에 소급해 적은 날이 아니다). -/
  distributionResolved : Option Date
  /-- 청산인 겸 1인 주주가 잔여재산을 자기에게 분배하는 결의서를 실제로 작성·공증한 날(소급해 적은 날이 아니다). -/
  distributionDoc : Option Date
  /-- 재건축조합 조합원의 수분양권(입주자로 선정된 지위)을 그 조합원에게서 양수한 날. 신축주택 자체의 대금청산일(`paid`)로 적지 않는다. -/
  unionRightBought : Option Date
  /-- 완공된 신축주택에 그 양수인 앞으로 소유권보존(이전)등기를 한 날. -/
  houseRegistered : Option Date
  /-- 매매목적물의 범위를 뒤에 확정해 다시 분할하고 그에 따라 대금을 정산하기로 하고 팔았다. -/
  scopeLater : Bool
  /-- 그 범위가 그 뒤 확정되었는지. 확정되지 않았다고 인정되면 `some false`. -/
  scopeFixed : Option Bool
  /-- 잔금이 지급되었는지. 지급되지 않았다고 인정되면 `some false`. -/
  balancePaid : Option Bool
  /-- 다투는 것이 법인세법의 비업무용 부동산 지급이자 손금불산입에서 유예기간의 기산일이 되는 취득시기다(소득세법의 취득시기가 아니다). -/
  corpInterest : Bool
  -- 시기와 견주는 다른 날
  /-- 양도시기 쟁점에서, 그 자산을 취득한 날로 판결문이 적은 날. -/
  acqDate : Option Date
  /-- 혼인한 날. -/
  marriage : Option Date
  /-- 다른 주택을 양도한 날(1세대 1주택 비과세를 따지는 주택). -/
  otherHouseSold : Option Date
  /-- 다른 주택의 소유를 잃은 날. -/
  otherHouseUntil : Option Date
  -- 처분의 전제
  /-- 처분이 전제한 시기. 판결문에 없으면 `none`. -/
  premise : Option Premise
  /-- 처분이 "취득하여 1년 안에 양도한 때"에 해당한다고 전제했다. -/
  premiseWithinYear : Bool
  -- 평가적 원시 술어
  /-- [평가] 대금을 청산한 날이 분명하지 아니하다(제1호). -/
  payUnclear : Prop
  /-- [평가] 대금을 청산하기 전에 소유권이전등기(등록·명의개서 포함)를 했다(제2호). 청산일이 인정사실로 있으면
  `RegBeforePay`가 날짜 비교로 끌어내고, 없을 때만 법원의 판단을 이 술어로 받는다. -/
  regBeforePay : Prop
  /-- [평가] 완성 또는 확정되지 아니한 자산을 양도·취득한 경우다(제8호, 구 제2항). -/
  unfinished : Prop
  /-- [평가] 판례가 "원칙적으로", "특별한 사정이 없는 한"이라고 남겨 둔 예외 사정이 있다. 목표의 가정으로만 쓴다. -/
  special : Prop
  /-- [평가][법리] 그 날 대가적 급부가 사회통념상 거의 전부 이행되었다(2013두2037, 2009두6537). -/
  nearlyPaid : Date → Prop
  /-- [평가][법리] 그 날 교환으로 취득하는 자산의 실질적인 처분권을 취득했다(2008두5650, 95누7475). -/
  disposalPower : Date → Prop
  /-- [평가][법리] 그 날 소득이 실현 가능성에서 상당히 높은 정도로 성숙·확정되었다(2010두22597). -/
  matured : Date → Prop

/-! ## 조문 버전

개정을 포함한다는 것(`Has…`)은 부칙 적용례가 정한 날(대부분 "시행 후 최초로 양도하는 분부터")로 가르고, 판결문의
"대통령령 제n호로 개정되기 전의 것" 표기는 그것과 어긋나지 않는지만 본다(`decreeAllows`). 그 표기는 인용 조문을 다음에
고친 개정을 적는 것이 보통이라, n이 크다는 것만으로는 그 앞의 모든 개정이 그 거래에 적용된다고 할 수 없기 때문이다
(2013두2037은 2006년 양도에 "제20720호로 개정되기 전의 것"을 적었다. 그 사이에 제19890호가 있다).
개정 전이라는 것(`Lacks…`)은 표기(n ≤ 개정 번호)나 날짜 어느 쪽으로도 정해진다. 선고일은 쓰지 않는다.

양도시기 쟁점에서는 후보일 `d` 자신이 양도일이다. 취득시기 쟁점에서는 `transferDate`(양도일)로 가른다
([법리] 2001두11144: 양도시기가 개정령 시행 뒤면 취득시기도 개정령으로 정한다). 취득일은 양도일보다 앞서므로
취득 후보일이 시행일 이후면 양도일도 시행일 이후다. -/

/-- 양도일이 `eff` 이후다. -/
def keyOnOrAfter (w : World) (eff d : Date) : Prop :=
  eff ≤ d ∨ (w.acquisition = true ∧
    (match w.transferDate with
     | some t => eff ≤ t
     | none => False))

/-- 양도일이 `eff` 전이다. -/
def keyBefore (w : World) (eff d : Date) : Prop :=
  (w.acquisition = false ∧ d < eff) ∨ (w.acquisition = true ∧
    (match w.transferDate with
     | some t => t < eff
     | none => False))

/-- 판결문의 시행령 표기가 개정 `amend`를 포함하는 판과 어긋나지 않는다(표기가 없거나, 제n호 전의 것인데 `amend < n`).
"제n호로 개정되기 전의 것"은 그 조문을 다음에 고친 개정을 적는 것이 보통이어서, `amend < n`만으로는 `amend`가
그 거래에 적용된다는 것이 나오지 않는다. 그래서 포함 쪽(`Has…`)은 언제나 부칙이 정한 날짜 요건을 함께 요구한다. -/
def decreeAllows (w : World) (amend : Nat) : Prop :=
  match w.decreeBefore with
  | some n => amend < n
  | none => True

/-- 판결문이 개정 `amend` 또는 그 앞의 개정 "전의 것"이라고 적었다. -/
def decreeLacks (w : World) (amend : Nat) : Prop :=
  match w.decreeBefore with
  | some n => n ≤ amend
  | none => False

/-- 시행령이 개정 `amend`(대통령령 공포번호, 양도분 기준 시행일 `eff`)를 포함한다. -/
def Has (w : World) (amend : Nat) (eff d : Date) : Prop :=
  decreeAllows w amend ∧ keyOnOrAfter w eff d

/-- 시행령이 개정 `amend` 전의 것이다(판결문 표기가 그렇거나, 양도일이 `eff` 전이다). -/
def Lacks (w : World) (amend : Nat) (eff d : Date) : Prop :=
  decreeLacks w amend ∨ keyBefore w eff d

/-- 대금청산일 원칙 체계: 법률 제3576호(1982. 12. 21.)·대통령령 제10977호(1982. 12. 31.) 이후.
법 부칙 제3조·영 부칙 제3조: 1983. 1. 1. 이후 최초 양도분부터. -/
def NewAct (w : World) (d : Date) : Prop :=
  (match w.lawBefore with
   | some n => 3576 < n
   | none => True) ∧ Has w 10977 19830101 d

/-- 구 소득세법 제27조(법률 제2705호, 제3098호) 체계: 1982. 12. 31. 이전 양도분. -/
def OldAct (w : World) (d : Date) : Prop :=
  (match w.lawBefore with
   | some n => n ≤ 3576
   | none => False) ∨ Lacks w 10977 19830101 d

/-- 대통령령 제12564호(1988. 12. 31.) 제53조 제1항 제1호·제2호. 부칙 제3조 제4항: 시행(1989. 1. 1.) 후 최초로
양도계약을 체결하는 분부터. 계약일로 가른다. 1996. 1. 1.부터는 전부개정된 영 제14467호 제162조가 계약일과 상관없이
시행 후 양도분에 적용되므로(부칙 제2조 제2항), 계약일이 없어도(수용 등) 후보일이 1996. 1. 1. 이후면 된다. -/
def Has1989 (w : World) (d : Date) : Prop :=
  decreeAllows w 12564 ∧
    ((match w.contract with
      | some c => 19890101 ≤ c
      | none => False) ∨ 19960101 ≤ d)

/-- 대통령령 제12564호 전의 제1호(등기원인일): 1995. 12. 31. 이전 양도분으로서 1988. 12. 31. 이전 계약분.
계약일이 없으면 후보일(등기원인일·등기접수일)이 1989년 전이어야 한다(등기가 1989년 전이면 계약도 그 전이다). -/
def Lacks1989 (w : World) (d : Date) : Prop :=
  decreeLacks w 12564 ∨ (keyBefore w 19960101 d ∧
    (match w.contract with
     | some c => c < 19890101
     | none => d < 19890101))

/-- 대통령령 제17456호(2001. 12. 31.) 제162조 제1항 제1호. 부칙 제9조: 취득시기는 시행(2002. 1. 1.) 후 최초
취득분부터, 양도시기는 최초 양도분부터. 그래서 후보일 자신으로 가른다. -/
def Has2002 (w : World) (d : Date) : Prop := decreeAllows w 17456 ∧ 20020101 ≤ d

def Lacks2002 (w : World) (d : Date) : Prop := decreeLacks w 17456 ∨ d < 20020101

/-- 대통령령 제16664호(1999. 12. 31.) 제162조 제1항 제3호. 부칙 제7조 제3항: 시행(2000. 1. 1.) 후 최초로
그 빠른 날이 도래하는 분부터. 단서: 시행 당시 종전 규정으로 시기가 이미 도래한 것은 종전 규정. 종전 규정의 시기는
첫회 부불금 지급일(그 전에 등기했으면 등기접수일)인데, 등기접수일이 2000년 전이면 빠른 날도 2000년 전이므로
첫회 부불금 지급일이 2000. 1. 1. 이후라는 것만 더 요구한다(그 날이 인정사실로 있어야 한다). -/
def Has2000 (w : World) (d : Date) : Prop :=
  decreeAllows w 16664 ∧ 20000101 ≤ d ∧
    (match w.firstPart with
     | some p => 20000101 ≤ p
     | none => False)

def Lacks2000 (w : World) (d : Date) : Prop := decreeLacks w 16664 ∨ d < 20000101

/-! ## 보조 정의 -/

/-- 한 달 뒤 같은 날(`YYYYMMDD`). "1월을 초과"의 비교용. 말일 처리는 정확하지 않다. -/
def monthAfter (d : Date) : Date := if d / 100 % 100 = 12 then d + 8900 else d + 100

/-- `d`가 목록의 날 가운데 가장 빠른 날이다. 목록의 날은 모두 인정사실로 알려져 있어야 증명할 수 있다
(`none`은 그 사건이 없었다는 뜻인데, 판결문에 없다는 것만으로는 `none`을 전제할 수 없다). -/
def Earliest (xs : List (Option Date)) (d : Date) : Prop :=
  some d ∈ xs ∧ ∀ x ∈ xs,
    (match x with
     | some e => d ≤ e
     | none => True)

/-- 대금을 청산한 날이 `d`다(구 영 제53조 제1항 본문, 영 제162조 제1항 본문의 "대금을 청산한 날"). -/
inductive Settled (w : World) : Date → Prop
  /-- 약정한 대금을 모두 실제로 지급한 날(90누2109 s9: 잔금지급약정일이 아니라 실지 잔금을 지급한 날).
  [법리 auction_paid] 경매는 경락대금 완납일이다(96누15770, 2009두2733).
  [법리 permit_retroactive] 토지거래허가를 받기 전에 대금을 청산했더라도 뒤에 허가를 받으면 그 날이 대금청산일이다(97누5145, 97누12754 s8). -/
  | paid (d : Date) : w.paid = some d → Settled w d
  /-- [법리 buyer_borne_tax] 매수인이 부담하기로 한 양도소득세액은 대금이 아니다. 그 세액이 남아 있어도 매도인에게 지급하기로 한
  매매대금을 모두 지급한 날이 청산일이다(99두165 s19). 1998. 12. 31. 개정(영 제15969호)부터는 영 제162조
  제1항 본문의 괄호가, 2011년부터는 법 제98조 후단이 같은 내용을 적는다. -/
  | buyerTax (d : Date) : w.pricePaid = some d → w.buyerTaxLeft = true → Settled w d
  /-- [법리 deposit_settles] 수용재결에서 정한 손실보상금을 소유자가 받기를 거절해 공탁했으면 그 공탁일이 청산일이다(2004두6914 s7·s8).
  그 자산의 보상금이 뒤에 증액된 사건은 말하지 않는다(2000두6282는 그런 사건에서 제2호를 적용했다). -/
  | deposit (d : Date) : w.kind = .expropriation → w.deposit = some (d, .refused) → Settled w d
  /-- [법리 obstacle_compensation] 지장물 보상금은 철거를 수인하는 대가이고 유보금도 그 대금에 들므로, 유보금까지 모두 받은 날이 청산일이다
  (2010두15452 s14·s22). -/
  | compensation (d : Date) : w.kind = .obstacle → w.compensationDone = some d → Settled w d
  /-- [법리 scope_cut_settled] 면적과 대금을 증감하기로 한 매매에서 목적물의 범위가 뒤에 이미 지급한 계약금·중도금에 상응하거나 그보다 적은
  부분으로 확정되어 잔금을 낼 필요가 없게 되었으면, 그 범위가 확정된 날이 청산일이다(2003두6924 s18). -/
  | scopeCut (d : Date) (n q : Nat) : w.scopeLater = true → w.completion = some d → w.priceAfter = some n →
      w.prepaid = some q → n ≤ q → Settled w d

/-- 대금을 `p`에 청산했는데 그 전에 양수인 앞 소유권이전등기를 했다. -/
def RegEarlier (w : World) (p : Date) : Prop := ∃ r, w.reg = some r ∧ w.regToNonBuyer = false ∧ r < p

/-- 대금을 청산하기 전에 소유권이전등기를 했고 그 접수일이 `r`이다(제2호).
[법리 nominee_reg] 3자간 등기명의신탁의 명의수탁자 앞 등기는 양수하는 자의 등기가 아니어서 들지 않는다(2015두41630 s9~s16). -/
def RegBeforePay (w : World) (r : Date) : Prop :=
  w.reg = some r ∧ w.regToNonBuyer = false ∧ (w.regBeforePay ∨ ∃ p, Settled w p ∧ r < p)

/-- 계약금을 뺀 대금을 `min`회 이상 나누어 받는다. -/
def InstCount (w : World) (min : Nat) : Prop :=
  match w.nInst with
  | some n => min ≤ n
  | none => False

/-- 기산일 `start`의 다음날부터 최종 지급기일까지의 기간이 `years`년 이상이다
(⇔ 지급기일이 기산일의 `years`년 뒤 같은 날이거나 그 뒤). 할부기간을 첫회 부불금 지급일부터의 개월 수로 정했으면 그 날이 기산일일 때만 센다.
[법리 due_fixed] 기간이 그만큼 된다는 것이 계약 당시 확정되어 있어야 한다. 지급기일이 사업승인처럼 날짜를 알 수 없는 일에 달려 있으면
요건을 갖추지 못하고, 실제 지급이 늦어져 결과적으로 그만큼 지났어도 같다(2013두2037 s9).
[법리 due_contract] 기일은 계약에서 정한 것이다. 뒤에 잔금의 지급시기를 앞당기기로 다시 약정했어도 달라지지 않는다(98두9639 s12). -/
def InstSpan (w : World) (start : Option Date) (years : Nat) : Prop :=
  match start, w.lastDue with
  | some s, some (.on l) => s + 10000 * years ≤ l
  | some s, some (.monthsAfterFirst m) => w.firstPart = some s ∧ 12 * years ≤ m
  | _, _ => False

/-- 연불조건의 기산점인 인도시기.
[법리 delivery_possible] 현실로 인도한 날은 물론 인도·사용수익에 관한 특약으로 정한 인도가 가능한 날을 포함한다(95누15070, 98두9639 s12). -/
def DeliveryOn (w : World) (s : Date) : Prop := w.delivery = some s ∨ w.useRight = some s

/-- 시행규칙 개정(양도분 기준 시행일 `eff`)을 포함한다. 시행규칙은 대통령령 공포번호로 직접 가를 수 없다.
`decBefore`는 `eff` 전에 마지막으로 공포된 대통령령이다. 판결문이 그 번호 또는 그 앞의 개정 "전의 것"이라고 적었으면
양도일이 `eff` 전이므로 어긋난다. -/
def RuleHas (w : World) (decBefore : Nat) (eff d : Date) : Prop :=
  decreeAllows w decBefore ∧ keyOnOrAfter w eff d

/-- 시행규칙 개정 전이다. -/
def RuleLacks (w : World) (decBefore : Nat) (eff d : Date) : Prop :=
  decreeLacks w decBefore ∨ keyBefore w eff d

/-- 장기할부조건(1993년까지는 연불조건)에 해당한다. `d`는 버전을 가르는 후보일이다.
* 1993. 12. 31. 이전 양도분(구 영 제108조 제2항): 3회 이상, 인도일의 다음날부터 최종 부불금 지급일까지 2년 이상(98두9639).
* 1994. 1. 1.~1995. 12. 31. 양도분(영 제14083호 제108조): 3회 이상, 인도기일(부동산은 첫회 부불금 지급일)의
  다음날부터 최종 부불금 지급기일까지 1년 이상(2001두11144가 옮긴 문언).
* 1996. 1. 1. 이후 양도분(영 제14467호 부칙 제2조 제2항, 규칙 제78조 제3항): 3회 이상, 인도 여부에 불구하고
  첫회 부불금 지급일의 다음날부터 최종 부불금 지급일까지 1년 이상(2005두13148이 옮긴 문언).
* 1999. 5. 7. 이후 양도분(규칙 제78호 부칙 제3조 제1항): 2회 이상. 그 직전 대통령령은 제16112호(1999. 2. 8.).
* 2000. 4. 3. 이후 양도분(규칙 제138호 부칙 제3조 제1항): 2회 이상, 등기접수일·인도일·사용수익일 중 빠른 날의
  다음날부터 최종 할부금 지급기일까지 1년 이상. 그 직전 대통령령은 제16762호(2000. 3. 28.).

"최종 부불금 지급일"(1993년까지, 1996. 1. 1.~2000. 4. 2.)도 계약에서 정한 지급기일(`lastDue`)로 본다
([법리 due_contract] 98두9639: 매매협정에서 정한 최종 부불금의 지급일, 뒤의 재약정으로 달라지지 않는다. 2005두13148: 할부금을
다 치르기 전에 계약 내용으로 장기할부조건을 인정했다). -/
def Installment (w : World) (d : Date) : Prop :=
  NewAct w d ∧
  ((Lacks w 14083 19940101 d ∧ InstCount w 3 ∧ ∃ s, DeliveryOn w s ∧ InstSpan w (some s) 2) ∨
   (Has w 14083 19940101 d ∧ Lacks w 14467 19960101 d ∧ InstCount w 3 ∧
     ((w.realEstate = true ∧ InstSpan w w.firstPart 1) ∨ (w.realEstate = false ∧ InstSpan w w.delivery 1))) ∨
   (Has w 14467 19960101 d ∧ RuleLacks w 16112 19990507 d ∧ InstCount w 3 ∧ InstSpan w w.firstPart 1) ∨
   (RuleHas w 16112 19990507 d ∧ RuleLacks w 16762 20000403 d ∧ InstCount w 2 ∧ InstSpan w w.firstPart 1) ∨
   (RuleHas w 16762 20000403 d ∧ InstCount w 2 ∧
     ∃ s, Earliest [w.reg, w.delivery, w.useStart] s ∧ InstSpan w (some s) 1))

/-- 자기가 건설한 건축물로 다룬다(제4호).
[법리] 재개발조합의 조합원이 조합에서 취득하는 조합원공급분 주택은 자기가 건설하는 건축물과 실질적으로 같다(2007두146).
다만 2009두6537은 재건축아파트의 취득을 제4호로 정한 것이 부적절하다고 했다. 두 판결을 하나로 합치지 않았다. -/
def BuiltLike (w : World) : Prop := w.selfBuilt = true ∨ w.memberHousing = true

/-- 제4호 본문(사용승인일)과 달리 볼 사정: 사용승인 전에 사실상 사용했거나 임시사용승인을 받았다(같은 호 단서),
또는 [법리 member_balance] 재건축조합원이 신축주택이 완성된 뒤에야 분양대금의 잔금을 치렀다(2009두6537 s16·s17). -/
def Clause4Else (w : World) : Prop :=
  w.balanceAfterDone = some true ∨ ∃ u a, w.earlyUse = some u ∧ w.useApproval = some a ∧ u < a

/-- 자기가 건설한 건축물이어서 제4호로 시기를 정한다.
[법리 member_balance] 재건축조합원이 신축주택이 완성된 뒤에 분양대금의 잔금을 치렀으면 제4호가 아니라 잔금을 치른 날에 소유권을 사실상
취득한다(2009두6537 s16·s17). -/
def BuiltClause (w : World) : Prop := BuiltLike w ∧ w.balanceAfterDone ≠ some true

/-- 완성 또는 확정되지 아니한 자산이다(구 영 제53조 제2항, 영 제162조 제2항, 2011년부터 제1항 제8호).
[법리 site_fixed] 이미 위치와 경계가 특정된 토지를 일정한 금액의 대금으로 팔았으면, 지번·지적이 뒤에 확정되어 면적증감을 정산하기로
했더라도 들지 않는다(99두2550 s8).
[법리 land_in_use] 토지 자체를 팔았고 대금 청산 때 매수인이 사용승낙을 받아 지상 공사를 하고 있었으면, 도로 등 도시기반시설공사가 남아 있어도
들지 않는다(2001두4511 s19). -/
def Unfinished (w : World) : Prop :=
  w.unfinished ∧ ¬ (w.siteFixed = true ∧ w.fixedPrice = true) ∧ ¬ w.landInUse = true

/-- 완성·확정되지 아니한 자산으로서 대금을 청산한 날 `p`까지 완성·확정되지 않았다(같은 항). -/
def Pending (w : World) (p : Date) : Prop := Unfinished w ∧ ∀ c, w.completion = some c → p < c

/-- 대금을 `p`에 청산한 양도·취득이 "다음 각 호의 경우"(영 제162조 제1항 각 호, 구 영 제53조 제1항 각 호)나 미완성·미확정 자산(같은 조 제2항)에
해당하여 대금청산일로 시기를 정하지 않는다: 청산 전 등기(제2호), 장기할부·연불조건(제3호), 자기가 건설한 건축물(제4호),
상속·증여·점유취득시효·환지로 취득한 자산(제5호·제6호·제3항), 2010. 2. 18. 이후 양도한 수용(제7호), 미완성·미확정 자산.
제1호(청산일이 분명하지 않은 경우)는 청산일 `p`가 인정사실로 있으므로 적지 않는다. -/
def Excepted (w : World) (p : Date) : Prop :=
  RegEarlier w p ∨ (∃ e, Installment w e) ∨ BuiltClause w ∨
  (w.acquisition = true ∧
    (w.kind = .inheritance ∨ w.kind = .gift ∨ w.kind = .adversePossession ∨ w.kind = .replotting)) ∨
  (w.kind = .expropriation ∧ Has w 22034 20100218 p) ∨ Pending w p

/-- 대금은 청산했지만 각 호나 미완성·미확정 자산에 해당한다. 판결문에 그런 사정을 주장하거나 판단한 문장이 없으면
목표의 가정(`¬ PaymentExcepted w → …`)으로 드러낸다. -/
def PaymentExcepted (w : World) : Prop := ∃ p, Settled w p ∧ Excepted w p

/-! ## 시기: 법 제98조, 시행령 제162조 제1항 (구 법 제27조, 구 시행령 제53조) -/

/-- 법령이 정한 양도시기(취득시기)가 사건 `b`의 날 `d`다. -/
inductive Timing (w : World) : Basis → Date → Prop
  /-- 본문(구 영 제53조 제1항 본문, 영 제162조 제1항 본문, 2011년부터 법 제98조 전단): 각 호의 경우를 제외하고는 대금을 청산한 날.
  [법리 by_law_transfer] 수용·경매 등 법률의 규정에 의한 소유권이전에도 똑같이 적용한다(97누13856, 2000두6282).
  법인의 특별부가세에도 준용된다(구 법인세법 시행령 제124조의2). -/
  | payment (d : Date) : NewAct w d → Settled w d → ¬ Excepted w d → Timing w .payment d
  /-- [법리] 대금이 모두 지급되지 않았어도 대가적 급부가 사회통념상 거의 전부 이행된 때에는 양도·취득이 있다
  (2013두2037, 2009두6537). -/
  | nearlyPaid (d : Date) : NewAct w d → w.nearlyPaid d → Timing w .nearlyPaid d
  /-- 구 법 제27조 제1항(법률 제2705호·제3098호, 1982. 12. 31. 이전 양도분): 계약금 외 대가의 일부를 영수한 날.
  [법리 no_middle_paid] 중도금 없이 바로 잔대금을 지급했으면 잔대금을 영수한 날이다(83누78 s10, 83누729 s12). -/
  | oldFirstPart (d : Date) : OldAct w d → w.firstPart = some d → Timing w .firstPart d
  /-- 구 법 제27조 제1항·제3항: 계약금 외 대가의 일부를 영수할 날(계약서에 정한 날).
  계약서에 명시가 없을 때의 "계약 체결일부터 30일이 되는 날"은 옮기지 않았다. -/
  | oldFirstPartDue (d : Date) : OldAct w d → w.firstPartDue = some d → Timing w .firstPartDue d
  /-- [법리 no_middle_pay] 구 법 제27조: 계약이 중도금 지급 없이 바로 잔금을 지급하기로 되어 있으면 잔금을 영수할 날이 '대가의 일부를 영수할 날'이다.
  제3항의 "계약 체결일부터 30일이 되는 날"은 중도금 약정 자체가 없는 경우에는 적용하지 않는다(83누78 s10, 85누115). -/
  | oldBalanceDue (d : Date) : OldAct w d → w.noMiddlePay = true → w.balanceDue = some d → Timing w .balanceDue d
  /-- 구 법 제27조 제1항 단서: 법인에 대한 현물출자는 계약을 체결한 날. -/
  | oldCorpContribution (d : Date) : OldAct w d → w.kind = .corpContribution → w.contract = some d →
      Timing w .contract d
  /-- 구 영 제53조 제1항 제1호(영 제10977호·제11156호, 1988. 12. 31.까지 계약분) 본문: 대금청산일이 분명하지 않거나
  청산 전에 소유권이전등기를 한 경우 등기원인일. 등기원인일부터 등기접수일까지 1월을 넘지 않아야 한다(단서). -/
  | regCause (c : Date) : NewAct w c → Lacks1989 w c → (w.payUnclear ∨ ∃ r, RegBeforePay w r) →
      w.regCause = some c → (w.regGapOverMonth = some false ∨ ∃ r, w.reg = some r ∧ ¬ monthAfter c < r) →
      Timing w .regCause c
  /-- 같은 호 단서: 등기원인일부터 등기접수일까지 1월을 넘으면 등기접수일. -/
  | regCauseLate (c r : Date) : NewAct w r → Lacks1989 w r → (w.payUnclear ∨ ∃ r', RegBeforePay w r') →
      w.regCause = some c → w.reg = some r → monthAfter c < r → Timing w .registration r
  /-- 구 영 제53조 제1항 제1호(영 제12564호)·영 제162조 제1항 제1호(영 제17456호 전) 본문: 대금청산일이 분명하지
  않으면 매매계약서의 잔금지급약정일. -/
  | balanceDue (b : Date) : Has1989 w b → Lacks2002 w b → w.payUnclear → w.balanceDue = some b →
      Timing w .balanceDue b
  /-- 같은 호 단서: 잔금지급약정일부터 등기접수일까지 1월을 넘으면 등기접수일.
  "약정일이 확인되지 아니하는 경우"(영 제12767호, 1989. 8. 1. 이후 양도분)는 옮기지 않았다. -/
  | balanceDueLate (b r : Date) : Has1989 w r → Lacks2002 w r → w.payUnclear → w.balanceDue = some b →
      w.reg = some r → monthAfter b < r → Timing w .registration r
  /-- 영 제162조 제1항 제1호(영 제17456호, 2002. 1. 1.~): 대금청산일이 분명하지 않으면 등기·등록접수일 또는 명의개서일. -/
  | unclearReg (r : Date) : Has2002 w r → w.payUnclear → w.reg = some r → Timing w .registration r
  /-- 구 영 제53조 제1항 제2호(영 제12564호)·영 제162조 제1항 제2호: 대금을 청산하기 전에 소유권이전등기를 하면
  등기접수일. -/
  | regBeforePay (r : Date) : Has1989 w r → RegBeforePay w r → Timing w .registration r
  /-- 구 영 제53조 제1항 제2호(영 제10977호)→제3호(영 제12564호)·영 제162조 제1항 제3호(영 제16664호 전) 본문:
  연불조건·장기할부조건이면 첫회 부불금의 지급일. 1994. 1. 1. 이후 양도분은 그 전에 소유권이전등기를 하지 않았어야 한다(단서, 영 제14083호).
  법인의 특별부가세에도 준용된다(구 법인세법 시행령 제124조의2). -/
  | instFirst (d : Date) : Lacks2000 w d → Installment w d → w.firstPart = some d →
      (Has w 14083 19940101 d → ∀ r, w.reg = some r → d ≤ r) → Timing w .firstPart d
  /-- 같은 호 단서(영 제14083호, 1994. 1. 1. 이후 양도분): 첫회 부불금 지급일 전에 소유권이전등기를 하면 등기접수일. -/
  | instRegFirst (p r : Date) : Lacks2000 w r → Has w 14083 19940101 r → Installment w r →
      w.firstPart = some p → w.reg = some r → r < p → Timing w .registration r
  /-- 영 제162조 제1항 제3호(영 제16664호): 장기할부조건이면 소유권이전등기 접수일·인도일·사용수익일 중 빠른 날. -/
  | instHandover (d : Date) : Has2000 w d → Installment w d → Earliest [w.reg, w.delivery, w.useStart] d →
      Timing w .handover d
  /-- 구 영 제53조 제1항(영 제10977호~)·영 제162조 제1항 제4호 본문: 자기가 건설한 건축물은 사용승인서
  (준공검사필증·사용검사필증) 교부일. 단서의 사정이 없어야 한다. 구법(1982년까지)의 "건설을 완료한 날"은 옮기지 않았다.
  [법리 member_housing] 조합원공급분 주택도 같다(2007두146). 다만 `Clause4Else`의 사정이 있으면 쓰지 않는다. -/
  | built (d : Date) : NewAct w d → BuiltLike w → ¬ Clause4Else w → w.useApproval = some d → Timing w .approval d
  /-- 같은 호 단서: 그 전에 사실상 사용하거나 임시사용승인(가사용승인)을 받았으면 그 날. -/
  | builtEarlyUse (u a : Date) : NewAct w u → BuiltLike w → w.useApproval = some a → w.earlyUse = some u →
      u < a → Timing w .use u
  /-- 같은 호 단서: 건축허가를 받지 않고 지은 건축물은 사실상의 사용일. -/
  | builtNoPermit (u : Date) : NewAct w u → BuiltLike w → w.noPermit = true → w.earlyUse = some u →
      Timing w .use u
  /-- 구 영 제53조 제1항·영 제162조 제1항 제5호: 상속·증여로 취득한 자산은 상속이 개시된 날·증여를 받은 날. -/
  | succession (d : Date) : w.acquisition = true → (w.kind = .inheritance ∨ w.kind = .gift) → w.succession = some d →
      Timing w .succession d
  /-- 영 제162조 제1항 제6호(영 제15969호 부칙 제10조 제1항: 1999. 1. 1. 이후 양도분): 민법 제245조 제1항으로
  취득한 부동산은 점유를 개시한 날. -/
  | possession (d : Date) : w.acquisition = true → Has w 15969 19990101 d → w.kind = .adversePossession →
      w.possessionStart = some d →
      Timing w .possession d
  /-- [법리 prescription] 제6호 신설 전: 취득시효가 완성된 때 사실상 소유권을 취득하므로 그때가 취득시기다(96누525). -/
  | prescription (d : Date) : w.acquisition = true → NewAct w d → Lacks w 15969 19990101 d →
      w.kind = .adversePossession →
      w.prescriptionDone = some d → Timing w .prescription d
  /-- 영 제162조 제1항 제7호 본문(영 제22034호 부칙 제3조: 2010. 2. 18. 이후 양도분): 수용은 대금청산일·수용의
  개시일·소유권이전등기접수일 중 빠른 날. 그 전의 수용은 본문과 제2호를 그대로 적용한다(2000두6282, 2004두6914). -/
  | expropriation (d : Date) : Has w 22034 20100218 d → w.kind = .expropriation →
      Earliest [w.paid, w.expStart, w.reg] d → Timing w .expropriation d
  /-- 같은 호 단서(영 제26067호 부칙 제2조 제2항: 2015. 2. 3. 이후 양도분): 소유권에 관한 소송으로 보상금이
  공탁되었으면 소유권 관련 소송 판결 확정일. -/
  | expropriationSuit (d : Date) : Has w 26067 20150203 d → w.kind = .expropriation →
      w.ownershipSuitDeposit = true → w.suitFinal = some d → Timing w .suitFinal d
  /-- 구 영 제53조 제2항(영 제10977호~)·영 제162조 제2항(2011년부터 제1항 제8호): 완성 또는 확정되지 아니한 자산으로서
  대금청산일까지 완성·확정되지 않았으면 완성·확정된 날. 구법(1982년까지)의 같은 규정은 옮기지 않았다. -/
  | completion (p c : Date) : NewAct w c → Unfinished w → Settled w p → w.completion = some c → p < c →
      Timing w .completion c
  /-- 구 영 제53조 제3항·영 제162조 제3항(2011년부터 제1항 제9호) 본문: 환지처분으로 취득한 토지의 취득시기는
  환지 전 토지의 취득일. 단서(증감 면적), 제9호의2는 옮기지 않았다. -/
  | replotting (d : Date) : w.acquisition = true → w.kind = .replotting → w.priorAcq = some d →
      Timing w .priorAcq d
  /-- [법리 incorporation] 주식회사 발기설립 때의 현물출자는 설립등기시에 반대급부가 전부 이행되므로 대금청산일에 상응하는
  설립등기일이 양도시기다(98두7558). -/
  | incorporation (d : Date) : NewAct w d → w.kind = .corpContribution → w.incorporation = some d →
      Timing w .incorporation d
  /-- [법리] 조합에 대한 현물출자의 양도시기는 조합에 현물출자를 이행한 때다(2000두5852). -/
  | partnership (d : Date) : w.kind = .partnershipContribution → w.contributionDone = some d →
      Timing w .contribution d
  /-- [법리 exchange] 교환으로 인한 자산의 양도·취득시기는 교환으로 취득하는 자산의 실질적인 처분권을 취득한 때다
  (95누7475, 2008두5650). -/
  | exchange (d : Date) : w.kind = .exchange → w.disposalPower d → Timing w .disposalPower d
  /-- [법리] 재산분할로 이전받은 부동산의 취득가액은 최초의 취득시를 기준으로 정한다(2002두6422). -/
  | division (d : Date) : w.acquisition = true → w.kind = .propertyDivision → w.priorAcq = some d →
      Timing w .priorAcq d
  /-- [법리 liquidation_distribution] 양도·취득시기는 특별한 규정이 없는 한 소유권이전등기를 청구할 수 있는 시점을 기준으로 하고, 주식회사의 청산절차에서
  잔여재산의 분배로 재산을 취득하는 경우 그때는 분배결의가 있는 날이다(94누14827 s8, 원심의 법리를 대법원이 s9에서 수긍).
  청산인 겸 1인 주주가 결의서에 날을 소급해 적었으면 그 날이 아니라 실제로 결의서를 작성·공증한 날이다(같은 문장). -/
  | distribution (d : Date) : w.acquisition = true → NewAct w d →
      (w.distributionResolved = some d ∨ w.distributionDoc = some d) → Timing w .distribution d
  /-- [법리 disputed_deposit] 소유권 다툼으로 보상금 채권에 처분금지가처분이 내려져 사업시행자가 수용보상금을 공탁했으면, 소유자가 권리자로
  인정받을 수 있게 되는 그 소송의 판결 확정일에 소득이 성숙·확정되어 그 날이 양도시기다(2010두22597 s13·s14).
  2015. 2. 3. 이후 양도분은 제7호 단서(`expropriationSuit`)가 같은 내용을 적는다. -/
  | disputedDeposit (d p : Date) : w.kind = .expropriation → w.deposit = some (p, .disputed) → w.suitFinal = some d →
      Timing w .suitFinal d
  /-- [법리] 법 제98조·영 제162조 제1항의 양도시기는 예외 없는 일반원칙이 아니고, 소득이 실현 가능성에서 상당히
  높은 정도로 성숙·확정된 때를 귀속시기로 본다(2010두22597). 판단을 그대로 전제로 받는 생성자다. -/
  | matured (d : Date) : w.matured d → Timing w .matured d

/-! ## 결론 -/

/-- 법령상 시기가 사건 `b`로 정해진다(날짜는 그 사건의 인정사실이 정한다).
처분의 전제가 판결문에 없어 법원이 시기만 판단한 쟁점의 목표다(`weak_goals`).
`At w .matured`와 `At w .nearlyPaid`는 평가적 원시 술어 하나를 그대로 되풀이하므로 목표로 쓰지 않는다. -/
def At (w : World) (b : Basis) : Prop := ∃ d, Timing w b d

/-- 처분이 전제한 시기가 법령상 시기와 맞다(시기 판단에 한해 처분이 적법하다). -/
def Lawful (w : World) : Prop := ∃ b d p, Timing w b d ∧ w.premise = some p ∧ p.Fits d

/-- 처분이 전제한 시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다). -/
def Unlawful (w : World) : Prop := ∃ b d p, Timing w b d ∧ w.premise = some p ∧ ¬ p.Fits d

/-- 본문으로 정한 시기. 각 호에 해당한다는 사정이 없다는 가정에서 나온다. -/
theorem Timing.pay {w : World} {d : Date} (h : ¬ PaymentExcepted w) (hn : NewAct w d) (hs : Settled w d) :
    Timing w .payment d := .payment d hn hs (fun he => h ⟨d, hs, he⟩)

/-- 첫회 부불금의 지급일 `d` 전에 소유권이전등기를 하지 않았다(제3호 단서의 사정이 없다. 영 제14083호~제16664호 전). -/
def NoRegBefore (w : World) (d : Date) : Prop := ∀ r, w.reg = some r → d ≤ r

/-- 취득한 날부터 1년을 넘겨 양도했다(`YYYYMMDD`에 10000을 더해 견준다). 다투는 쪽의 시기는 `Timing`으로, 반대쪽의 날은 판결문이 적은 날로 정한다.
[법리 uniform_date] 보유기간 같은 과세·면세요건을 가리는 양도일·취득일에도 달리 정한 규정이 없으면 이 조문의 시기를 그대로 쓴다
(84누144, 95누10150, 92누19613). -/
def HeldOverYear (w : World) : Prop :=
  ∃ b d, Timing w b d ∧
    ((w.acquisition = true ∧ ∃ t, w.transferDate = some t ∧ d + 10000 < t) ∨
     (w.acquisition = false ∧ ∃ a, w.acqDate = some a ∧ a + 10000 < d))

/-- 처분은 "취득하여 1년 안에 양도한 때"에 해당한다고 전제했으나 법령상 시기로는 1년을 넘겼다(시기 판단에서 처분이 위법하다). -/
def WithinYearWrong (w : World) : Prop := w.premiseWithinYear = true ∧ HeldOverYear w

/-- 혼인한 날부터 1년 이내에 양도한 것이 아니다(구 영 제155조 제5항의 기간이 지난 뒤의 양도다).
[법리 uniform_date] 그 양도일도 법 제98조·영 제162조로 정한다(2000두1263 s8, 95누10150). -/
def MarriedOverYear (w : World) : Prop :=
  ∃ m d, w.marriage = some m ∧ Timing w .payment d ∧ m + 10000 < d

/-- 다른 주택을 양도한 때에는 이 주택을 아직 취득하지 않았다. -/
def HouseAfterSale (w : World) : Prop :=
  ∃ d s, Timing w .payment d ∧ w.otherHouseSold = some s ∧ s < d

/-- 이 주택을 양도한 때에 다른 주택을 아직 소유하고 있었다(1세대 1주택이 아니다). -/
def OtherHouseStillHeld (w : World) : Prop :=
  ∃ b d h, Timing w b d ∧ w.otherHouseUntil = some h ∧ d < h

/-- 같은 약정의 다른 소유자에 관한 세계: 보상금을 모두 수령한 날만 다르다. -/
def coOwner (w : World) : World := { w with compensationDone := w.coCompensationDone }

/-- [법리 union_right_buyer] 재건축조합 조합원의 수분양권을 양수한 사람이 완공된 신축주택의 소유권을 취득해 양도하면 양도되는 자산은 신축주택이므로,
보유기간은 신축주택의 취득일(여기서는 제4호의 사용승인일)부터 센다. 그 전에 수분양권(부동산을 취득할 수 있는 권리)을 양수한 날부터
세지 않는다(2010두12033 s11·s14). s11의 "특별한 사정이 없는 한"이라는 유보 가운데 환지·원조합원 특칙을 끌어 쓰는 것은 s14가 일반론으로
배척했고, 그 밖의 특별한 사정이 없을 것은 요건(`¬ w.special`)으로 둔다. 기존건물의 소유자였던 원조합원(영 제162조 제3항, 제166조 제5항)에게는 쓰지 않는다. -/
def HouseHeldFrom (w : World) : Prop :=
  ¬ w.special ∧ ∃ r a o t, w.unionRightBought = some r ∧ Timing w .approval a ∧ w.houseRegistered = some o ∧ w.transferDate = some t ∧
    r < a ∧ a ≤ t ∧ o ≤ t

/-- 양도시기가 아직 도래하지 않았다(양도가 있었다고 볼 수 없다): 구 영 제53조 제2항·영 제162조 제2항은 확정되지 아니한 자산을 그 상태로
양도하면 목적물이 확정된 날을 양도일로 한다. [법리 scope_unfixed] 확정되지 아니한 자산에는 권리의 범위가 확정되지 않은 자산도 든다
(89누5454, 2003두6924 s9). [법리 scope_unfixed_reg] 잔금청산 전에 지분소유권이전등기를 했더라도 같다(91누7439 s12). 범위를 뒤에 확정하기로 하고 팔았는데 확정도 잔금 지급도 되지 않은 경우만 말한다.
조문의 판은 등기일로 가른다(영 제10977호부터). -/
def NotArrived (w : World) : Prop :=
  w.acquisition = false ∧ w.scopeLater = true ∧ w.scopeFixed = some false ∧ w.balancePaid = some false ∧
    ∃ r, w.reg = some r ∧ NewAct w r

/-- [법리 corp_nonbusiness_acq] 법인의 비업무용 부동산에 관한 유예기간의 기산일이 되는 취득시기: 소득세법의 취득시기 규정을 그대로 적용할 수 없고, 유상승계취득은
원칙적으로 대금을 청산한 날이다(94누3889, 98두1482). 원칙과 달리 볼 사정이 없을 것은 요건(`¬ w.special`)으로 둔다. `Timing`과 섞지 않는다. -/
def CorpAcquired (w : World) (d : Date) : Prop :=
  w.corpInterest = true ∧ w.acquisition = true ∧ w.kind = .sale ∧ w.paid = some d ∧ ¬ w.special

/-- 그 부동산은 `y`년 사업연도에는 아직 취득 전이어서 비업무용 부동산이 될 수 없다. 사업연도는 1년을 넘지 않으므로 `y`년 사업연도는
늦어도 `y + 1`년 안에 끝난다. -/
def NotYetHeld (w : World) (y : Nat) : Prop := ∃ d, CorpAcquired w d ∧ y + 1 < d / 10000

/-! ## 규칙에 관한 일반 정리 -/

theorem Timing.toAt {w : World} {b : Basis} {d : Date} (h : Timing w b d) : At w b := ⟨d, h⟩

theorem Timing.lawful {w : World} {b : Basis} {d : Date} {p : Premise} (h : Timing w b d)
    (hp : w.premise = some p) (hfit : p.Fits d) : Lawful w := ⟨b, d, p, h, hp, hfit⟩

theorem Timing.unlawful {w : World} {b : Basis} {d : Date} {p : Premise} (h : Timing w b d)
    (hp : w.premise = some p) (hfit : ¬ p.Fits d) : Unlawful w := ⟨b, d, p, h, hp, hfit⟩

/-- 판결문의 법률·시행령 표기가 대금청산일 원칙 체계와 어긋나지 않고 후보일이 1983. 1. 1. 이후면 그 체계다. -/
theorem newAct_of_date {w : World} {d : Date}
    (hl : (match w.lawBefore with
           | some n => 3576 < n
           | none => True))
    (hd : decreeAllows w 10977) (h : 19830101 ≤ d) : NewAct w d :=
  ⟨hl, hd, Or.inl h⟩

/-- 날이 하나뿐이면 그 날이 가장 빠른 날이다. -/
theorem earliest_single (d : Date) : Earliest [some d] d := by
  simp [Earliest]

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  lawBefore := none
  decreeBefore := none
  acquisition := false
  transferDate := none
  kind := .sale
  realEstate := false
  contract := none
  firstPart := none
  firstPartDue := none
  paid := none
  balanceDue := none
  regCause := none
  reg := none
  regToNonBuyer := false
  regGapOverMonth := none
  delivery := none
  useRight := none
  useStart := none
  nInst := none
  lastDue := none
  pricePaid := none
  buyerTaxLeft := false
  deposit := none
  compensationDone := none
  coCompensationDone := none
  priceAfter := none
  prepaid := none
  selfBuilt := false
  memberHousing := false
  useApproval := none
  earlyUse := none
  noPermit := false
  balanceAfterDone := none
  succession := none
  possessionStart := none
  prescriptionDone := none
  expStart := none
  ownershipSuitDeposit := false
  suitFinal := none
  completion := none
  siteFixed := false
  fixedPrice := false
  landInUse := false
  priorAcq := none
  incorporation := none
  contributionDone := none
  noMiddlePay := false
  distributionResolved := none
  distributionDoc := none
  unionRightBought := none
  houseRegistered := none
  scopeLater := false
  scopeFixed := none
  balancePaid := none
  corpInterest := false
  acqDate := none
  marriage := none
  otherHouseSold := none
  otherHouseUntil := none
  premise := none
  premiseWithinYear := false
  payUnclear := False
  regBeforePay := False
  unfinished := False
  special := False
  nearlyPaid := fun _ => False
  disposalPower := fun _ => False
  matured := fun _ => False

/-! ## 시험: 더한 규칙의 요건이 빠지면 결론이 서지 않는다 -/

section Tests

/-- 중도금 약정이 없다는 사실이 없으면 구법에서 잔금 약정일만으로 시기가 정해지지 않는다. -/
example : ¬ At { World.base with balanceDue := some 19791231 } .balanceDue := by
  rintro ⟨d, h⟩
  cases h with
  | oldBalanceDue _ _ h _ => simp [World.base] at h
  | balanceDue _ _ _ h _ => exact h

/-- 분배결의일을 모르면 잔여재산 분배의 취득시기가 정해지지 않는다. -/
example : ¬ At { World.base with acquisition := true, reg := some 19901228 } .distribution := by
  rintro ⟨d, h⟩
  cases h with
  | distribution _ _ _ h => simp [World.base] at h

/-- 범위가 확정되었으면 `NotArrived`가 서지 않는다. -/
example : ¬ NotArrived { World.base with scopeLater := true, scopeFixed := some true, balancePaid := some false, reg := some 19871106 } := by
  simp [NotArrived, World.base]

/-- 대금을 그 사업연도 안에 청산했으면 취득 전이라고 하지 않는다. -/
example : ¬ NotYetHeld { World.base with corpInterest := true, acquisition := true, paid := some 19920509 } 1992 := by
  rintro ⟨d, ⟨_, _, _, h, _⟩, hy⟩
  simp [World.base] at h
  subst h
  revert hy; decide

/-- 수분양권을 산 날이 없으면 `HouseHeldFrom`이 서지 않는다. -/
example : ¬ HouseHeldFrom { World.base with acquisition := true, memberHousing := true, useApproval := some 20060127 } := by
  simp [HouseHeldFrom, World.base]

/-- 계약에서 정한 기일이 사업승인에 달려 있으면 어느 판에서도 장기할부조건이 아니다. -/
example (d : Date) : ¬ Installment { World.base with lastDue := some .contingent, nInst := some 2, useStart := some 20000427 } d := by
  rintro ⟨_, h⟩
  have hs : ∀ s n, ¬ InstSpan { World.base with lastDue := some .contingent, nInst := some 2, useStart := some 20000427 } s n := by
    intro s n; cases s <;> simp [InstSpan, World.base]
  simp [hs] at h

/-- 장기할부조건이면 대금을 나중에 다 치렀어도 본문(대금청산일)은 쓰지 않는다. -/
example {w : World} {d e : Date} (h : Installment w e) : ¬ Timing w .payment d := by
  rintro (⟨_, _, _, hx⟩)
  exact hx (Or.inr (Or.inl ⟨e, h⟩))

/-- 청산 전에 양수인 앞 등기를 했으면 본문은 쓰지 않는다. -/
example : ¬ Timing { World.base with reg := some 20051229, paid := some 20060120 } .payment 20060120 := by
  rintro (⟨_, _, _, hx⟩)
  exact hx (Or.inl ⟨20051229, rfl, rfl, by decide⟩)

/-- `¬ PaymentExcepted`는 빈 가정이 아니다: 대금을 치른 평범한 매매에서 선다. -/
example : ¬ PaymentExcepted { World.base with paid := some 19970802 } := by
  rintro ⟨p, _, h⟩
  simp [Excepted, RegEarlier, Installment, InstCount, InstSpan, BuiltClause, BuiltLike, Pending, Unfinished, World.base] at h

end Tests

end VJK.PIT.TransferDate

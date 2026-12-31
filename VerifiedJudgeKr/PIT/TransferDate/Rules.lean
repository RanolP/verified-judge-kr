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

**본문과 각 호의 관계.** 조문은 "각 호의 경우를 제외하고는 대금을 청산한 날"이라고 한다. 각 호에 해당하지 않는다는 것은
판결문에 문장이 없는 한 전제할 수 없으므로, 본문(`Timing.payment`)에 "각 호가 아니다"를 넣지 않았다. 호 안의 단서도 같다.
그래서 `Timing`은 함수가 아니다(같은 사실에서 본문의 날과 어느 호의 날이 함께 나올 수 있다). 인정사실에 어느 호의 사실이
있으면 그 호의 생성자로 증명해야 하고, 그것은 검토자가 본다. 같은 이유로 `Lawful w`와 `Unlawful w`는 서로의 부정이 아니다
(같은 세계에서 둘 다 증명될 수 있다). 법원이 "어느 호에 해당하지 않는다"고 판단한 것은 전제로 쓰이지 않는다.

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

/-- 처분이 전제한 시기(사실). 처분서·판결문이 적은 것만 옮긴다. -/
inductive Premise
  /-- 처분은 `t`를 양도(취득)시기로 보았다. -/
  | on (t : Date)
  /-- 처분은 시기가 `k` 전임을 전제한다(`k`는 판결문의 요건에서 계산한 기준일일 수 있다. 계산은 `note`에 적는다). -/
  | before (k : Date)
  /-- 처분은 시기가 `k` 또는 그 뒤임을 전제한다. -/
  | onOrAfter (k : Date)
  /-- 처분은 시기가 `y`년에 속함을 전제한다(귀속연도). -/
  | inYear (y : Nat)
  deriving Repr, DecidableEq

/-- 날 `d`가 처분의 전제와 맞는다. -/
def Premise.Fits : Premise → Date → Prop
  | .on t, d => d = t
  | .before k, d => d < k
  | .onOrAfter k, d => k ≤ d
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
  /-- 약정한 대금(잔금, 보상금)을 모두 지급하여 청산한 날.
  [법리] 경매는 경락대금 완납일(2009두2733). 수용은 수용재결에서 정한 손실보상금의 공탁일(2004두6914. 다만 그 자산의
  보상금이 뒤에 증액된 사건에서 어느 날이 청산일인지는 이 법리로 정해지지 않는다. 2000두6282는 그런 사건에서
  제2호를 적용했다). 양수인이 부담하기로 한 양도소득세액은 대금이 아니다(99두165. 2011년부터 법 제98조 후단). -/
  paid : Option Date
  /-- 매매계약서에 적힌 잔금지급약정일. -/
  balanceDue : Option Date
  /-- 등기부의 등기원인일. -/
  regCause : Option Date
  /-- 양수인 앞 소유권이전등기(등록·명의개서 포함) 접수일.
  [법리] 3자간 등기명의신탁의 명의수탁자 앞 등기는 제2호에 들지 않는다(2015두41630, `regIsNominee`). -/
  reg : Option Date
  /-- `reg`의 등기가 3자간 등기명의신탁 약정에 따른 명의수탁자 앞 등기다(2015두41630). 제2호의 등기가 아니다. -/
  regIsNominee : Bool
  /-- 인도일. [법리] 계약의 특약으로 정한 인도가 가능한 날을 포함한다(98두9639). -/
  delivery : Option Date
  /-- 사용수익일. -/
  useStart : Option Date
  -- 장기할부(연불)조건
  /-- 계약금을 뺀 대금을 나누어 받기로 한 횟수. -/
  nInst : Option Nat
  /-- 계약에서 정한 최종 할부금(부불금)의 지급기일.
  [법리] 계약 당시 날짜로 확정된 기일이어야 한다. 실제 지급이 늦어지거나 앞당겨진 날이 아니다(2013두2037, 98두9639). -/
  lastDue : Option Date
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
  /-- 목적물이 완성 또는 확정된 날(준공일, 지번·지적 확정일 등 판결문이 적은 날). -/
  completion : Option Date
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
  -- 처분의 전제
  /-- 처분이 전제한 시기. 판결문에 없으면 `none`. -/
  premise : Option Premise
  -- 평가적 원시 술어
  /-- [평가] 대금을 청산한 날이 분명하지 아니하다(제1호). -/
  payUnclear : Prop
  /-- [평가] 대금을 청산하기 전에 소유권이전등기(등록·명의개서 포함)를 했다(제2호). 청산일이 인정사실로 있으면
  `RegBeforePay`가 날짜 비교로 끌어내고, 없을 때만 법원의 판단을 이 술어로 받는다. -/
  regBeforePay : Prop
  /-- [평가] 완성 또는 확정되지 아니한 자산을 양도·취득한 경우다(제8호, 구 제2항). -/
  unfinished : Prop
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

/-- 대금을 청산하기 전에 소유권이전등기를 했고 그 접수일이 `r`이다(제2호). -/
def RegBeforePay (w : World) (r : Date) : Prop :=
  w.reg = some r ∧ w.regIsNominee = false ∧ (w.regBeforePay ∨
    (match w.paid with
     | some p => r < p
     | none => False))

/-- 계약금을 뺀 대금을 `min`회 이상 나누어 받는다. -/
def InstCount (w : World) (min : Nat) : Prop :=
  match w.nInst with
  | some n => min ≤ n
  | none => False

/-- 기산일 `start`의 다음날부터 최종 지급기일까지의 기간이 `years`년 이상이다
(⇔ 지급기일이 기산일의 `years`년 뒤 같은 날이거나 그 뒤). -/
def InstSpan (w : World) (start : Option Date) (years : Nat) : Prop :=
  match start, w.lastDue with
  | some s, some l => s + 10000 * years ≤ l
  | _, _ => False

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
([법리] 98두9639: 매매협정에서 정한 최종 부불금의 지급일, 뒤의 재약정으로 달라지지 않는다. 2005두13148: 할부금을
다 치르기 전에 계약 내용으로 장기할부조건을 인정했다). -/
def Installment (w : World) (d : Date) : Prop :=
  NewAct w d ∧
  ((Lacks w 14083 19940101 d ∧ InstCount w 3 ∧ InstSpan w w.delivery 2) ∨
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

/-! ## 시기: 법 제98조, 시행령 제162조 제1항 (구 법 제27조, 구 시행령 제53조) -/

/-- 법령이 정한 양도시기(취득시기)가 사건 `b`의 날 `d`다. -/
inductive Timing (w : World) : Basis → Date → Prop
  /-- 본문(구 영 제53조 제1항 본문, 영 제162조 제1항 본문, 2011년부터 법 제98조 전단): 대금을 청산한 날.
  [법리] 수용·경매 등 법률의 규정에 의한 이전에도 적용한다(2000두6282, 2009두2733: 경락대금 완납일). -/
  | payment (d : Date) : NewAct w d → w.paid = some d → Timing w .payment d
  /-- [법리] 대금이 모두 지급되지 않았어도 대가적 급부가 사회통념상 거의 전부 이행된 때에는 양도·취득이 있다
  (2013두2037, 2009두6537). -/
  | nearlyPaid (d : Date) : NewAct w d → w.nearlyPaid d → Timing w .nearlyPaid d
  /-- 구 법 제27조 제1항(법률 제2705호·제3098호, 1982. 12. 31. 이전 양도분): 계약금 외 대가의 일부를 영수한 날. -/
  | oldFirstPart (d : Date) : OldAct w d → w.firstPart = some d → Timing w .firstPart d
  /-- 구 법 제27조 제1항·제3항: 계약금 외 대가의 일부를 영수할 날(계약서에 정한 날).
  계약서에 명시가 없을 때의 "계약 체결일부터 30일이 되는 날"은 옮기지 않았다. -/
  | oldFirstPartDue (d : Date) : OldAct w d → w.firstPartDue = some d → Timing w .firstPartDue d
  /-- [법리] 구 법 제27조: 계약이 중도금 지급 없이 바로 잔금을 지급하기로 되어 있으면 잔금을 영수할 날이 '대가의 일부를 영수할 날'이다.
  제3항의 "계약 체결일부터 30일이 되는 날"은 중도금 약정 자체가 없는 경우에는 적용하지 않는다(83누78 s10). -/
  | oldBalanceDue (d : Date) : OldAct w d → w.noMiddlePay = true → w.balanceDue = some d → Timing w .balanceDue d
  /-- 구 법 제27조 제1항 단서: 법인에 대한 현물출자는 계약을 체결한 날. -/
  | oldCorpContribution (d : Date) : OldAct w d → w.kind = .corpContribution → w.contract = some d →
      Timing w .contract d
  /-- 구 영 제53조 제1항 제1호(영 제10977호·제11156호, 1988. 12. 31.까지 계약분) 본문: 대금청산일이 분명하지 않거나
  청산 전에 소유권이전등기를 한 경우 등기원인일. -/
  | regCause (c : Date) : NewAct w c → Lacks1989 w c → (w.payUnclear ∨ ∃ r, RegBeforePay w r) →
      w.regCause = some c → Timing w .regCause c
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
  연불조건·장기할부조건이면 첫회 부불금의 지급일. -/
  | instFirst (d : Date) : Lacks2000 w d → Installment w d → w.firstPart = some d → Timing w .firstPart d
  /-- 같은 호 단서(영 제14083호, 1994. 1. 1. 이후 양도분): 첫회 부불금 지급일 전에 소유권이전등기를 하면 등기접수일. -/
  | instRegFirst (p r : Date) : Lacks2000 w r → Has w 14083 19940101 r → Installment w r →
      w.firstPart = some p → w.reg = some r → r < p → Timing w .registration r
  /-- 영 제162조 제1항 제3호(영 제16664호): 장기할부조건이면 소유권이전등기 접수일·인도일·사용수익일 중 빠른 날. -/
  | instHandover (d : Date) : Has2000 w d → Installment w d → Earliest [w.reg, w.delivery, w.useStart] d →
      Timing w .handover d
  /-- 구 영 제53조 제1항(영 제10977호~)·영 제162조 제1항 제4호 본문: 자기가 건설한 건축물은 사용승인서
  (준공검사필증·사용검사필증) 교부일. 구법(1982년까지)의 "건설을 완료한 날"은 옮기지 않았다. -/
  | built (d : Date) : NewAct w d → BuiltLike w → w.useApproval = some d → Timing w .approval d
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
  /-- [법리] 제6호 신설 전: 취득시효가 완성된 때 사실상 소유권을 취득하므로 그때가 취득시기다(96누525). -/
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
  | completion (p c : Date) : NewAct w c → w.unfinished → w.paid = some p → w.completion = some c → p < c →
      Timing w .completion c
  /-- 구 영 제53조 제3항·영 제162조 제3항(2011년부터 제1항 제9호) 본문: 환지처분으로 취득한 토지의 취득시기는
  환지 전 토지의 취득일. 단서(증감 면적), 제9호의2는 옮기지 않았다. -/
  | replotting (d : Date) : w.acquisition = true → w.kind = .replotting → w.priorAcq = some d →
      Timing w .priorAcq d
  /-- [법리] 주식회사 발기설립 때의 현물출자는 설립등기시에 반대급부가 전부 이행되므로 대금청산일에 상응하는
  설립등기일이 양도시기다(98두7558). -/
  | incorporation (d : Date) : NewAct w d → w.kind = .corpContribution → w.incorporation = some d →
      Timing w .incorporation d
  /-- [법리] 조합에 대한 현물출자의 양도시기는 조합에 현물출자를 이행한 때다(2000두5852). -/
  | partnership (d : Date) : w.kind = .partnershipContribution → w.contributionDone = some d →
      Timing w .contribution d
  /-- [법리] 교환으로 인한 자산의 양도·취득시기는 교환으로 취득하는 자산의 실질적인 처분권을 취득한 때다
  (95누7475, 2008두5650). -/
  | exchange (d : Date) : w.kind = .exchange → w.disposalPower d → Timing w .disposalPower d
  /-- [법리] 재산분할로 이전받은 부동산의 취득가액은 최초의 취득시를 기준으로 정한다(2002두6422). -/
  | division (d : Date) : w.acquisition = true → w.kind = .propertyDivision → w.priorAcq = some d →
      Timing w .priorAcq d
  /-- [법리] 양도·취득시기는 특별한 규정이 없는 한 소유권이전등기를 청구할 수 있는 시점을 기준으로 하고, 주식회사의 청산절차에서
  잔여재산의 분배로 재산을 취득하는 경우 그때는 분배결의가 있는 날이다(94누14827 s8, 원심의 법리를 대법원이 s9에서 수긍). -/
  | distribution (d : Date) : w.acquisition = true → NewAct w d → w.distributionResolved = some d →
      Timing w .distribution d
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

/-- [법리] 재건축조합 조합원의 수분양권을 양수한 사람이 완공된 신축주택의 소유권을 취득해 양도하면 양도되는 자산은 신축주택이므로,
보유기간은 신축주택의 취득일(여기서는 제4호의 사용승인일)부터 센다. 그 전에 수분양권(부동산을 취득할 수 있는 권리)을 양수한 날부터
세지 않는다(2010두12033 s11·s14). s11의 "특별한 사정이 없는 한"이라는 유보 가운데 환지·원조합원 특칙을 끌어 쓰는 것은 s14가 일반론으로
배척했고, 그 밖의 특별한 사정은 이 정의가 말하지 않는다. 기존건물의 소유자였던 원조합원(영 제162조 제3항, 제166조 제5항)에게는 쓰지 않는다. -/
def HouseHeldFrom (w : World) : Prop :=
  ∃ r a o t, w.unionRightBought = some r ∧ Timing w .approval a ∧ w.houseRegistered = some o ∧ w.transferDate = some t ∧
    r < a ∧ a ≤ t ∧ o ≤ t

/-- 양도시기가 아직 도래하지 않았다(양도가 있었다고 볼 수 없다): 구 영 제53조 제2항·영 제162조 제2항은 확정되지 아니한 자산을 그 상태로
양도하면 목적물이 확정된 날을 양도일로 한다. [법리] 확정되지 아니한 자산에는 권리의 범위가 확정되지 않은 자산도 들고, 잔금청산 전에
지분소유권이전등기를 했더라도 같다(91누7439 s12). 범위를 뒤에 확정하기로 하고 팔았는데 확정도 잔금 지급도 되지 않은 경우만 말한다.
조문의 판은 등기일로 가른다(영 제10977호부터). -/
def NotArrived (w : World) : Prop :=
  w.acquisition = false ∧ w.scopeLater = true ∧ w.scopeFixed = some false ∧ w.balancePaid = some false ∧
    ∃ r, w.reg = some r ∧ NewAct w r

/-- [법리] 법인의 비업무용 부동산에 관한 유예기간의 기산일이 되는 취득시기: 소득세법의 취득시기 규정을 그대로 적용할 수 없고, 유상승계취득은
원칙적으로 대금을 청산한 날이다(94누3889, 98두1482). `Timing`과 섞지 않는다. -/
def CorpAcquired (w : World) (d : Date) : Prop :=
  w.corpInterest = true ∧ w.acquisition = true ∧ w.kind = .sale ∧ w.paid = some d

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
  regIsNominee := false
  delivery := none
  useStart := none
  nInst := none
  lastDue := none
  selfBuilt := false
  memberHousing := false
  useApproval := none
  earlyUse := none
  noPermit := false
  succession := none
  possessionStart := none
  prescriptionDone := none
  expStart := none
  ownershipSuitDeposit := false
  suitFinal := none
  completion := none
  priorAcq := none
  incorporation := none
  contributionDone := none
  noMiddlePay := false
  distributionResolved := none
  unionRightBought := none
  houseRegistered := none
  scopeLater := false
  scopeFixed := none
  balancePaid := none
  corpInterest := false
  premise := none
  payUnclear := False
  regBeforePay := False
  unfinished := False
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
  rintro ⟨d, ⟨_, _, _, h⟩, hy⟩
  simp [World.base] at h
  subst h
  revert hy; decide

/-- 수분양권을 산 날이 없으면 `HouseHeldFrom`이 서지 않는다. -/
example : ¬ HouseHeldFrom { World.base with acquisition := true, memberHousing := true, useApproval := some 20060127 } := by
  simp [HouseHeldFrom, World.base]

end Tests

end VJK.PIT.TransferDate

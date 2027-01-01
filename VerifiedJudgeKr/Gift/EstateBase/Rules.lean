import VerifiedJudgeKr.Basic

/-!
# 상속세 과세가액: 상속세 및 증여세법 제13조·제14조·제15조, 시행령 제9조·제10조·제11조 (명제 규칙)

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/상속세및증여세법/`의 `index.tsv`와
`docs/inh13/rules.json`에 있다. 버전표와 부칙 적용례는 `docs/inh13/versions.md`(사실 자료)를 현행 법령 파일의
부칙과 대조해 썼다. 각 정의 옆에 조문 위치와 공포번호·적용례를 적는다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 날짜, 금액, 수증자·채무의 종류, 법원이 어떤 사실을 인정했는지.
   `Bool` 필드의 `true`는 "법원이 그 사실을 인정했다", `false`는 "인정하지 않았다(증명이 없다고 본 경우 포함)"이다.
   소송에서 확정된 사실관계를 적는 것이고, 법적 평가는 아니다.
2. **평가적 원시 술어**(`World`의 `Prop` 필드, `docs/inh13/rules.json`의 `evaluative`): 용도가 객관적으로 명백한지
   (그 금액 포함), 주채무자가 변제불능인지처럼 원자 사실로 풀지 못한 판단. 판례 파일의 `Assessments`에만 쓴다.
3. **법령 규칙**(이 파일의 `def`): 조문을 옮긴 명제. 판례 법리는 `[법리]`와 출처 사건번호를 적는다.

구 상속세법(1996. 12. 30. 법률 제5193호 전부개정 전) 제4조·제7조의2는 법령 저장소에 원문이 없다.
그 부분은 이 영역 판결문이 조문 내용으로 인용한 것만 옮기고 `[판결문 인용]`과 사건번호를 적었다(조문 대조 전).
인용이 없는 부분(법률 제4283호 개정 바로 앞 판이 아닌 1990년 전 사전증여 합산기간 등)은 계산하지 않고 판단 전제(`inStatutoryPeriod`)로 받는다.

세 갈래의 결론:
* 제13조 사전증여재산 가산: `GiftAdded w` / `¬ GiftAdded w` / `GiftExcluded w` / `ExcessIgnoredWrongly w`
* 제15조 처분재산·부담채무의 상속 추정: `Presumed w` / `¬ Presumed w` / `SmallShortfall w`
* 제14조 공과금·장례비용·채무 공제: `Deductible w` / `¬ Deductible w` (거주자 여부가 판결문에 없으면 `ResidentDeduction w`)

사람 검토 전이다.
-/

namespace VJK.Gift.EstateBase

/-! ## 원자 사실의 어휘 -/

/-- 증여·처분·채무부담의 시기에 관해 법원이 인정한 내용. -/
inductive Timing
  /-- 판결문에 시기가 없다. -/
  | unknown
  /-- 그 날에 했다(세법상 증여시기, 처분행위일, 채무부담일). -/
  | on (d : Date)
  /-- 날짜 없이 "상속개시일 전 `k`년 이내"라고만 인정했다. -/
  | within (k : Nat)
  /-- 날짜 없이 "상속개시일 `k`년 전보다 앞선다(`k`년 이내가 아니다)"라고만 인정했다. -/
  | before (k : Nat)
  deriving Repr, DecidableEq

/-- 수증자(증여채무의 채권자)의 지위. -/
inductive Donee
  /-- 상속개시 당시 상속인이다. -/
  | heir
  /-- 상속개시 당시 대습상속인이다(민법 제1001조·제1003조). 증여 당시에는 상속인이 될 지위가 아니었을 수 있다. -/
  | subHeir
  /-- 증여 당시 피상속인의 배우자였으나 상속개시 전에 이혼했다. -/
  | formerSpouse
  /-- 그 밖에 상속인이 아닌 자(법인, 상속인 아닌 친족 등). -/
  | nonHeir
  deriving Repr, DecidableEq

/-- 제15조 제1항이 가르는 행위의 종류. -/
inductive Source
  /-- 재산을 처분하여 대금을 받았다(제1호). -/
  | disposal
  /-- 예금 등 재산에서 금전을 인출했다(제1호). -/
  | withdrawal
  /-- 채무를 부담했다(제2호). -/
  | borrowing
  deriving Repr, DecidableEq

/-- 다툰 처분대금·인출금·차용금이 어디에 쓰였는지에 관해 법원이 인정한 사실. -/
inductive Spent
  /-- 판결문에 따로 인정한 사실이 없다. -/
  | unknown
  /-- 그 돈 전부가 피상속인이 실제로 지고 있던 채무(차용금·대출금)의 변제에 쓰였다.
  남의 채무를 대신 갚은 것은 아니다(95누15285는 그런 경우 출연의 원인관계가 밝혀져야 한다고 했다). -/
  | debtRepaid
  /-- 제3자에게 입금·교부된 사실만 인정되고, 그 제3자에 대한 채무가 있었는지는 확인되지 않는다. -/
  | debtUnconfirmed
  deriving Repr, DecidableEq

/-- 제14조의 공제 항목(무엇을 공제해 달라는 것인지). -/
inductive Item
  /-- 공과금(제1항 제1호). -/
  | publicCharge
  /-- 장례비용(제1항 제2호). -/
  | funeral
  /-- 피상속인이 주채무자라고 주장되는 채무(제1항 제3호). 금융기관 대출이 아닌 것. -/
  | debt
  /-- 금융기관 대출채무. `inDecedentName`은 대출계약상 대출명의자(채무자 명의)가 피상속인인지다. -/
  | bankLoan (inDecedentName : Bool)
  /-- 피상속인이 제3자를 위해 진 연대보증채무·물상보증 책임. -/
  | guaranty
  /-- 피상속인이 연대보증인으로서 변제한(변제할) 금액 가운데 다른 연대보증인의 부담 부분. -/
  | coGuarantyShare
  /-- 증여채무(증여계약에 따른 이행의무). -/
  | giftDebt
  /-- 피상속인 업체 근로자에 대한 퇴직금 채무(법정 퇴직금인지는 말하지 않는다). `oneYear`는 상속개시 당시 근속기간이 1년 이상인지다. -/
  | severance (oneYear : Bool)
  deriving Repr, DecidableEq

/-- 채무를 담보·보전하는 수단(제14조 제2항 제2호). -/
inductive Security
  | lien
  | pledge
  | mortgage
  | jeonse
  | lease
  | transferSecurity
  | movableSecurity
  /-- 가압류·압류로 보전되었을 뿐이다. -/
  | attachment
  | unsecured
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다. -/
structure World where
  -- 조문 버전을 정하는 사실
  -- 판결문이 쟁점 조문에 "구 상속세(및 증여세)법(… 법률 제n호로 (전문)개정되기 전의 것)"이라고 적은 n. 표기가 없으면 none.
  lawBefore : Option Nat
  -- 상속개시일(피상속인 사망일).
  death : Option Date
  -- 피상속인이 거주자인가(some true 거주자, some false 비거주자). 판결문에 없으면 none.
  resident : Option Bool
  -- 제13조: 사전증여재산
  -- 법원이 피상속인의 증여 사실을 인정했다.
  giftMade : Bool
  -- 수증자의 지위(증여채무 쟁점에서는 증여채무의 채권자).
  donee : Option Donee
  -- 세법상 증여시기(증여채무 쟁점에서는 증여계약일).
  -- [법리] 금전 무상대부 이익은 대부받은 날과 그 뒤 1년마다 도래하는 날의 다음 날이 각각 증여시기다(2011두10959).
  giftTiming : Timing
  -- 증여한 재산이 국내에 있는 재산인가(제13조 제2항). 판결문에 없으면 none.
  giftDomestic : Option Bool
  -- 증여 당시의 증여재산가액.
  giftValue : Option Won
  -- 제14조의 공과금·장례비용·채무 합계가 상속재산가액을 넘는다(차감잔액이 음수다).
  debtsExceedEstate : Bool
  -- 처분(또는 그대로 유지한 원심)이 그 초과액을 없는 것으로 보고 과세가액을 계산했다.
  excessTreatedAsNil : Bool
  -- 제15조: 처분재산·인출금·부담채무
  source : Source
  -- 처분행위일(매매는 매매계약일)·채무부담일.
  actTiming : Timing
  -- 상속개시일 전 1년 이내에 재산종류별로 처분하여 받은(구법: 처분한) 금액, 인출한 금액, 부담한 채무의 합계.
  amt1y : Option Won
  -- 상속개시일 전 2년 이내의 같은 금액.
  amt2y : Option Won
  -- (인출) 같은 1년 동안 그 계좌에 예입된 금액. 인출금과 관계없이 따로 조성된 것으로 확인된 금액은 뺀 것.
  redeposit1y : Option Won
  -- (인출) 같은 2년 동안의 예입 금액(위와 같음).
  redeposit2y : Option Won
  -- 제14조: 공과금·장례비용·채무
  item : Item
  -- 법원이 인정했다: (공과금) 상속개시일 현재 피상속인에게 납부의무가 있었다, (장례비용) 그 비용을 지출했다,
  -- (채무·보증·증여채무) 상속개시 당시 피상속인이 그 채무를 부담하고 있었다.
  owed : Bool
  -- (보증) 상속개시 뒤 채권자가 상속인을 상대로 낸 이행소송의 승소판결이 확정되었다.
  creditorJudgmentFinal : Bool
  -- (보증) 당초 상속세 부과처분에서 그 보증채무를 공제했는가. 판결문에 없으면 none.
  deductedAtFirst : Option Bool := none
  -- (금융기관 대출) 갚지 않고 남은 대출금이 있다(잔액이 얼마인지는 따지지 않는다).
  loanUnpaid : Bool := false
  -- (비거주자) 해당 상속재산을 목적으로 그 채무를 담보·보전하는 수단. 판결문에 없으면 none.
  security : Option Security
  -- (비거주자) 국내 사업장에 갖춰 둔 장부로 확인되는 사업상 공과금·채무다.
  inBusinessBooks : Bool
  -- (비거주자 공과금) 해당 상속재산에 관한 공과금이다.
  relatesToEstate : Bool
  -- 장례에 직접 든 금액(봉안시설·자연장지 사용료 제외).
  funeralDirect : Option Won
  -- 봉안시설(납골시설)·자연장지 사용에 든 금액.
  funeralShrine : Option Won
  -- 평가적 원시 술어
  -- [판단] 날짜가 판결문에 없거나 조문 원문이 없는 구법 사건에서, 그 증여·처분·채무부담이 법정 기간 안이라는 법원의 판단.
  inStatutoryPeriod : Prop
  -- [평가] 처분대금·인출금·차용금의 용도가 객관적으로 명백하지 않다(제15조 제1항, 시행령 제11조 제2항 각 호).
  usageUnclear : Prop
  -- 다툰 금액이 어디에 쓰였는지에 관해 법원이 인정한 사실.
  spent : Spent := .unknown
  -- [평가] 처분대금·인출금·차용금 가운데 용도가 객관적으로 명백하지 않은(용도가 입증되지 않은) 금액이 `u`다
  -- (시행령 제11조 제4항의 "입증되지 아니한 금액"). 용도가 명백한지의 판단이 들어 있어 값 필드로 두지 않는다.
  unexplained : Won → Prop
  -- [평가] 증여재산이 제46조의 비과세되는 증여재산이다(제13조 제3항).
  nonTaxableGift : Prop
  -- [평가] 증여재산이 제48조 제1항(공익법인 등 출연재산), 제52조(공익신탁재산), 제52조의2 제1항(장애인이 증여받은 재산)에
  -- 따라 증여세 과세가액에 넣지 않는 재산이다(제13조 제3항, 법률 제5582호부터).
  untaxedContribution : Prop
  -- [평가] 증여재산이 제47조 제1항의 합산배제증여재산이다(제13조 제3항, 법률 제7010호부터).
  aggregationExcludedGift : Prop
  -- [평가][법리] 대출계약이 통정허위표시로 무효이거나 채무 귀속에 관한 별도 약정이 있는 등 특별한 사정이 있다(2008두13569).
  sideDeal : Prop
  -- [평가][법리] 상속개시 당시 주채무자가 변제불능의 무자력 상태다(사실상 채권을 회수할 수 없는 상황이
  -- 객관적으로 인정되어 구상권을 행사해도 변제받을 가능성이 없다. 2003두9886, 97누5367).
  principalInsolvent : Prop
  -- [평가][법리] 다른 연대보증인이 변제불능의 무자력 상태여서 구상해도 변제받을 가능성이 없다(97누5367).
  coGuarantorInsolvent : Prop
  -- [평가] 그 비용이 공제되는 장례비용의 범위에 든다. 구법: [법리] 사회통념·풍속에 비추어 합리적인 범위의
  -- 비석·상석 설치비용, 묘지구입·조경비용 포함(97누669, 97누3651). 1997년 이후: 장례에 직접 소요된 금액(시행령 제9조 제2항).
  funeralInScope : Prop
  -- [평가][법리] 상속개시 뒤 주채무자가 변제불능이 되어 상속인이 구상권을 행사해도 변제받을 가능성이 없다(2008두10133).
  laterNoRecourse : Prop

/-! ## 조문 버전

판결문이 쟁점 조문에 "법률 제n호로 개정되기 전의 것"이라고 적었으면 그 표기로 고른다(n 직전의 판을 가리킨다).
표기가 없으면 상속개시일과 부칙 적용례("시행 후 최초로 상속이 개시되는 분부터")로 고른다.
둘 다 없으면 어느 판인지 정하지 않는다(아래 술어가 모두 거짓). 선고일은 쓰지 않는다(cit52와 같은 결정). -/

/-- 적용되는 판이 표기로는 공포번호 `nLo` 개정을 포함하고 `nHi` 개정 전(`nHi` 포함)의 것, 표기가 없으면 `[dLo, dHi)` 사이 상속개시분이다. -/
def verIn (w : World) (dLo dHi : Date) (nLo nHi : Nat) : Prop :=
  match w.lawBefore with
  | some n => nLo < n ∧ n ≤ nHi
  | none =>
    match w.death with
    | some d => dLo ≤ d ∧ d < dHi
    | none => False

/-- `act`가 상속개시일 `death` 전 `years`년 이내다. 날짜는 `YYYYMMDD`이므로 1년은 10000이다.
기간 끝 하루(초일 산입 여부)는 가르지 않는다. -/
def Within (death act : Date) (years : Nat) : Prop :=
  act ≤ death ∧ death ≤ act + years * 10000

/-- 법원이 인정한 시기 `t`가 상속개시일 전 `y`년 이내다.
날짜가 있으면 계산하고, "k년 이내"라는 인정은 `k ≤ y`일 때, "k년 전보다 앞선다"는 인정은 `y ≤ k`이면 부정된다.
그 밖에는 법원의 판단(`inStatutoryPeriod`)을 전제로 받아야 한다. -/
def ActWithin (w : World) (t : Timing) (y : Nat) : Prop :=
  match t with
  | .on d => ∃ dd, w.death = some dd ∧ Within dd d y
  | .within k => k ≤ y
  | .before k => k < y ∧ w.inStatutoryPeriod
  | .unknown => w.inStatutoryPeriod

/-! ## 제13조: 사전증여재산의 가산 (구 상속세법 제4조 제1항) -/

/-- 상속개시 당시 상속인인가.
[법리 heir_at_death] 여기의 상속인은 상속이 개시될 당시에 상속인의 지위에 있던 자다(93누8092. 2016두54275도 같다).
[법리 sub_heir] 상속인에는 대습상속인도 들어간다(상속세 및 증여세법 제3조 제1항이 민법 제1001조를 든다. 2016두54275).
증여 당시 배우자였더라도 상속개시 전에 이혼했으면 상속개시 당시 배우자가 아니어서 상속인이 아니다(민법 제1003조).
2012두720은 이런 수증자에게 한 증여에 제13조 제1항 제2호(상속인이 아닌 자)를 적용했다("상속개시 당시에는 이혼으로
상속인이 아니어서"). -/
def Donee.isHeir : Donee → Bool
  | .heir | .subHeir => true
  | .formerSpouse | .nonHeir => false

/-- 종전 합산기간: 상속인 5년, 상속인 아닌 자 3년.
법률 제5193호 제13조 제1항 제1호·제2호(1997. 1. 1.~1998. 12. 31. 상속개시분).
[판결문 인용] 법률 제4283호(1990. 12. 31.) 개정 뒤 구 상속세법 제4조 제1항도 같다고 보았다(조문 대조 전). -/
def oldYears (heir : Bool) : Nat := if heir then 5 else 3

/-- 합산기간: 상속인 10년, 상속인 아닌 자 5년. 법률 제5582호 제13조 제1항 제1호·제2호
(부칙 ②: 1999. 1. 1. 이후 상속개시분). -/
def newYears (heir : Bool) : Nat := if heir then 10 else 5

/-- 구 상속세법 제4조 제1항, 법률 제4283호 개정 바로 앞 판의 합산기간: 상속인 3년, 상속인 아닌 자 1년.
[법리 old_gift_years] 조문 원문이 없어 92누1230, 93누8092가 옮긴 조문 내용에 따른다. -/
def years31 (heir : Bool) : Nat := if heir then 3 else 1

/-- 구 상속세법 제4조 제1항, 법률 제4283호 개정 전. 판이 여럿이라(77누304는 "1년"을 말한다) 판결문이 "법률 제4283호로
개정되기 전의 것"이라고 적어 바로 앞 판임이 분명할 때만 `years31`로 계산하고, 그 밖에는 법원의 판단을 받는다. -/
def GiftOld0 (w : World) : Prop := verIn w 0 19910101 0 4283

/-- 합산기간 5년·3년이 적용되는 판(법률 제4283호 이후 ~ 법률 제5582호 전). -/
def Gift53 (w : World) : Prop := verIn w 19910101 19990101 4283 5582

/-- 합산기간 10년·5년이 적용되는 판(법률 제5582호 이후). -/
def Gift105 (w : World) : Prop := verIn w 19990101 99999999 5582 999999999

/-- 증여시기 `t`가 합산기간 안이다. `short`는 종전 기간, `long`은 개정 기간이다.
법률 제5582호 부칙 ④: 1998. 12. 31. 이전 증여분에는 종전 합산기간을 적용한다(종전 기간이 지난 것은 합산하지 않는다).
그래서 증여일이 1999. 1. 1. 전이면 `short`, 이후면 `long`을 쓴다.
날짜 없이 "k년 이내"라고만 인정된 증여는 `k ≤ short`이거나, 상속개시일이 1999. 1. 1.에서 k년 넘게 지나
그 증여가 1999. 1. 1. 이후임이 분명할 때만 계산한다. -/
def InYears (w : World) (t : Timing) (short long : Nat) : Prop :=
  match t with
  | .on g => ∃ dd, w.death = some dd ∧ Within dd g (if 19990101 ≤ g then long else short)
  | .within k => k ≤ short ∨ (k ≤ long ∧ ∃ dd, w.death = some dd ∧ 19990101 + k * 10000 ≤ dd)
  | .before k => k < long ∧ w.inStatutoryPeriod
  | .unknown => w.inStatutoryPeriod

/-- 제13조 제1항 제1호·제2호: 증여가 수증자의 지위에 따른 합산기간 안에 있다.
제14조 제1항 제3호 괄호(증여채무)도 같은 기간을 쓴다. -/
def GiftInPeriod (w : World) : Prop :=
  ∃ dn, w.donee = some dn ∧
    ((GiftOld0 w ∧
        ((w.lawBefore = some 4283 ∧ InYears w w.giftTiming (years31 dn.isHeir) (years31 dn.isHeir)) ∨
          (w.lawBefore ≠ some 4283 ∧ w.inStatutoryPeriod))) ∨
     (Gift53 w ∧ InYears w w.giftTiming (oldYears dn.isHeir) (oldYears dn.isHeir)) ∨
     (Gift105 w ∧ InYears w w.giftTiming (oldYears dn.isHeir) (newYears dn.isHeir)))

/-- 제13조 제1항 본문 요건: 피상속인이 증여한 재산이고 합산기간 안이다(그 증여재산가액을 과세가액에 가산한다).
제2항·제3항의 제외 사유(`GiftExcluded`)는 여기에 넣지 않는다. 제외 사유가 없다는 것은 판결문에 문장이 없는 한
전제할 수 없기 때문이다. -/
def GiftAdded (w : World) : Prop :=
  w.giftMade = true ∧ GiftInPeriod w

/-- 제13조 제1항의 가산 요건만 말하는 약한 결론. 법원이 그 가산과 함께 다른 것(예: 증여한 토지를 수증 법인의 주식 가액에
다시 넣어 평가한 것이 중복과세가 아니라는 것, 2004두14373)까지 판단한 쟁점에 쓴다. -/
def GiftAddedPart (w : World) : Prop := GiftAdded w

/-- 상속세 및 증여세법(법률 제5193호 전부개정, 1997. 1. 1. 이후 상속개시분)이 적용된다. -/
def Since5193 (w : World) : Prop := verIn w 19970101 99999999 5193 999999999

/-- 제13조 제3항에 제47조 제1항의 합산배제증여재산이 들어간 판(법률 제7010호, 부칙 제2조: 2004. 1. 1. 이후 상속개시분).
제14조 제2항 제2호에 전세권·임차권·양도담보권이 들어간 것도 같은 판이다. -/
def Since7010 (w : World) : Prop := verIn w 20040101 99999999 7010 999999999

/-- 가산에서 빼는 사유.
* 제13조 제2항: 비거주자의 사망으로 상속이 개시되면 국내에 있는 재산을 증여한 경우에만 가산한다.
* 제13조 제3항: 제46조(비과세 증여재산)의 재산(법률 제5193호부터). 법률 제5582호(1999. 1. 1. 이후 상속개시분)부터
  제48조 제1항·제52조·제52조의2 제1항의 재산, 법률 제7010호(2004. 1. 1. 이후 상속개시분)부터 제47조 제1항의
  합산배제증여재산도 뺀다. 어느 재산이 그 조문에 드는지는 다른 조문의 판단이어서 조문별 평가적 원시 술어로 받는다.
  구 상속세법(법률 제5193호 전)의 제외 규정은 원문이 없어 옮기지 않았다. -/
def GiftExcluded (w : World) : Prop :=
  (w.resident = some false ∧ w.giftDomestic = some false) ∨
  (Since5193 w ∧ w.nonTaxableGift) ∨
  (Gift105 w ∧ w.untaxedContribution) ∨
  (Since7010 w ∧ w.aggregationExcludedGift)

/-- 가산할 금액은 증여 당시의 증여재산가액 전부다(제13조 제1항 각 호의 "증여한 재산가액", 제60조 제4항).
[법리 gift_full_value] 수증자가 증여 당시 배우자증여공제를 받았더라도 공제액을 빼지 않는다(2012두720). -/
def AddedValue (w : World) (n : Won) : Prop :=
  GiftAdded w ∧ w.giftValue = some n

/-- 제13조 제1항 후문(법률 제11609호, 부칙 제2조: 2013. 1. 1. 이후 상속개시분): 제14조의 금액이 상속재산가액을
넘으면 그 초과액은 없는 것으로 본다. -/
def FloorOn (w : World) : Prop := verIn w 20130101 99999999 11609 999999999

/-- 후문이 적용되지 않는 판(1997. 1. 1.~2012. 12. 31. 상속개시분). -/
def FloorOff (w : World) : Prop := verIn w 19970101 20130101 5193 11609

/-- 후문이 없는 판에서 초과액을 없는 것으로 보고 계산했다.
법률 제11609호 전 제13조 제1항은 상속재산가액에서 제14조의 금액을 뺀 뒤 증여재산가액을 더하라고만 한다.
[법리] 음수인 차감잔액을 기초로 증여재산가액을 가산한다(2006두9207). -/
def ExcessIgnoredWrongly (w : World) : Prop :=
  FloorOff w ∧ w.debtsExceedEstate = true ∧ w.excessTreatedAsNil = true

/-! ## 제15조 제1항: 처분재산·인출금·부담채무의 상속 추정 (구 상속세법 제7조의2 제1항) -/

/-- 구 상속세법 제7조의2 제1항, 법률 제4283호 개정 전: 1년 이내, 5천만 원 이상.
[법리 old_law_1y50m] [판결문 인용] 88누3185, 89누3311, 92누4413(조문 대조 전). -/
def Old0 (w : World) : Prop := verIn w 0 19910101 0 4283

/-- 구 상속세법 제7조의2 제1항, 법률 제4283호 이후: 2년 이내, 1억 원 이상.
[법리 old_law_2y100m] [판결문 인용] 94누9719, 97누5480(조문 대조 전). -/
def Old1 (w : World) : Prop := verIn w 19910101 19970101 4283 5193

/-- 법률 제5193호 제15조 제1항(1997. 1. 1.~1999. 12. 31. 상속개시분): 1년 이내 2억 원 이상. -/
def Act97 (w : World) : Prop := verIn w 19970101 20000101 5193 6048

/-- 법률 제6048호 제15조 제1항(부칙 제2조: 2000. 1. 1. 이후 상속개시분): 2년 이내 5억 원 이상을 더했다. -/
def Act2000 (w : World) : Prop := verIn w 20000101 99999999 6048 999999999

/-- 기준금액과 견줄 금액. 인출은 같은 기간 예입액을 뺀 금액이다(시행령 제11조 제1항 제2호. 그 계좌에서 인출한
금전이 아닌 예입분은 빼지 않는다). 처분·채무부담은 그 금액 그대로다(같은 항 제1호, 법 제15조 제1항 제2호).
[법리 redeposit] 구법에서도 인출금 합계에서 인출 후 입금액 합계를 뺀 금액이 처분가액이다(97누5480). -/
def Net (w : World) (amt redeposit : Option Won) (n : Won) : Prop :=
  match w.source with
  | .withdrawal => ∃ a r, amt = some a ∧ redeposit = some r ∧ n = a - r
  | _ => amt = some n

def Net1 (w : World) (n : Won) : Prop := Net w w.amt1y w.redeposit1y n
def Net2 (w : World) (n : Won) : Prop := Net w w.amt2y w.redeposit2y n

/-- 기간·금액 기준을 채운다.
* 구법: 그 기간 안에 처분·채무부담을 했어야 한다.
  [법리 disposal_date] 처분행위를 한 때가 기준이고 매매는 매매계약일이다. 계약일이 기간 밖이면 중도금·잔금을 기간 안에 받았어도
  산입하지 않는다(88누3185, 94누9719, 96누7441).
* 1997년 이후: 기간 안에 실제 수입·인출한 금액, 부담한 채무 합계로 본다(시행령 제11조 제1항). -/
def ThresholdMet (w : World) : Prop :=
  (Old0 w ∧ ActWithin w w.actTiming 1 ∧ ∃ n, Net1 w n ∧ 50000000 ≤ n) ∨
  (Old1 w ∧ ActWithin w w.actTiming 2 ∧ ∃ n, Net2 w n ∧ 100000000 ≤ n) ∨
  ((Act97 w ∨ Act2000 w) ∧ ∃ n, Net1 w n ∧ 200000000 ≤ n) ∨
  (Act2000 w ∧ ∃ n, Net2 w n ∧ 500000000 ≤ n)

/-- 상속개시일 전 2년 이내의 인출금 합계를 그대로 산입하는 것은 잘못이다: 처분가액은 인출 후 입금액을 뺀 금액이고 그것이
합계보다 적다. 구 상속세법 제7조의2 제1항(1991~1996년 상속개시분). [법리] 2000두1232, 2004두3625, 97누5480.
입금액이 인출금과 관계없이 따로 조성된 것으로 확인되면 빼지 않는다는 예외는 `redeposit2y`의 뜻에 들어 있다. -/
def GrossWithdrawalOvercounts (w : World) : Prop :=
  Old1 w ∧ w.source = .withdrawal ∧ ActWithin w w.actTiming 2 ∧
    ∃ a n, w.amt2y = some a ∧ Net2 w n ∧ n < a

/-- 용도가 객관적으로 명백하지 않다.
* [법리 usage_debt_repaid] 그 돈이 피상속인이 실제로 지고 있던 채무의 변제에 쓰인 사실이 인정되면 용도는 객관적으로 명백하다
  (94누8402, 97누20335, 89누3311).
* [법리 usage_debt_unconfirmed] 제3자에게 입금·교부된 사실이 밝혀졌더라도 그 제3자에 대한 채무의 존재가 확인되지 않으면 진정한
  채무의 변제에 충당된 것으로 볼 수 없어 용도가 객관적으로 명백하지 않다(97누3651, 92누10197, 89누1490).
* 그 밖에는 법원의 판단을 받는다. -/
def UsageUnclear (w : World) : Prop :=
  match w.spent with
  | .debtRepaid => False
  | .debtUnconfirmed => True
  | .unknown => w.usageUnclear

/-- 제15조 제1항 본문(구 상속세법 제7조의2 제1항): 기준을 채우고 용도가 객관적으로 명백하지 않으면 상속받은 것으로 추정해 과세가액에 산입한다.
시행령 제11조 제4항의 미달 사유(`SmallShortfall`)는 여기에 넣지 않는다.
[법리 unexplained_only] 기준금액 이상이어도 용도가 명백한 부분은 산입하지 않는다(89누3311, 89누1490). -/
def Presumed (w : World) : Prop :=
  ThresholdMet w ∧ UsageUnclear w

/-- 시행령 제11조 제4항의 기준금액: 처분·인출·채무부담 금액의 20%와 2억 원 중 적은 금액.
대통령령 제15193호는 10억 원 초과분에 5%를 썼으나(제15509호에서 삭제) 20%가 2억 원을 넘는 구간뿐이어서 값이 같다. -/
def cutOf (n : Won) : Won := min (n * 20 / 100) 200000000

/-- 1997년 이후 판에서 기준에 걸린 기간의 금액. -/
def ThresholdBase (w : World) (n : Won) : Prop :=
  ((Act97 w ∨ Act2000 w) ∧ Net1 w n ∧ 200000000 ≤ n) ∨ (Act2000 w ∧ Net2 w n ∧ 500000000 ≤ n)

/-- 시행령 제11조 제4항 전단: 입증되지 않은 금액이 기준금액에 못 미치면 용도가 명백하지 않은 것으로 추정하지 않는다. -/
def SmallShortfall (w : World) : Prop :=
  ∃ n u, ThresholdBase w n ∧ w.unexplained u ∧ u < cutOf n

/-- 시행령 제11조 제4항 후단(대통령령 제17828호, 부칙: 2003. 1. 1. 이후 최초 상속개시분)이 적용된다.
시행령 표기는 따로 받지 않고, 같은 날 시행된 법률 제6780호 표기로 갈음한다. -/
def Dec17828 (w : World) : Prop := verIn w 20030101 99999999 6780 999999999

def Dec17828Off (w : World) : Prop := verIn w 19970101 20030101 5193 6780

/-- 추정상속재산으로 산입할 금액.
* 구법: [법리] 기준금액 이상이면 용도를 입증하지 못한 부분 전부를 산입하고(92누4413), 용도가 명백한 부분은
  산입하지 않는다(89누3311).
* 1997~2002년 상속개시분: 입증되지 않은 금액(기준금액 이상일 때).
* 2003년 이후 상속개시분: 입증되지 않은 금액에서 기준금액을 뺀 금액. -/
def PresumedAmount (w : World) (x : Won) : Prop :=
  Presumed w ∧ ∃ u, w.unexplained u ∧
    (((Old0 w ∨ Old1 w) ∧ x = u) ∨
     (∃ n, ThresholdBase w n ∧ cutOf n ≤ u ∧
       ((Dec17828Off w ∧ x = u) ∨ (Dec17828 w ∧ x = u - cutOf n))))

/-! ## 제14조: 공과금·장례비용·채무의 공제 (구 상속세법 제4조 제1항) -/

/-- 제14조 제1항 각 호(거주자의 사망으로 상속이 개시된 경우)의 항목별 본문 요건.
제4항·시행령 제10조: 채무는 상속개시 당시 피상속인의 채무로서 증명된 것이어야 한다(`owed`).
* 공과금: 상속개시일 현재 피상속인이 납부할 의무가 있는 것(시행령 제9조 제1항).
* 장례비용: 지출했고 공제되는 범위에 든다.
* 채무: [법리 certain_debt] 상속개시 당시 피상속인이 종국적으로 부담하여 이행하여야 할 것이 확실한 채무다(2003두9886, 97누5367).
* 금융기관 대출: 갚지 않고 남은 대출금이 있고, [법리 named_borrower] 통정허위표시 등 특별한 사정이 없으면 계약상 대출명의자가 채무자다(2008두13569).
  명의자가 피상속인이 아니면 특별한 사정과 채무 부담 사실이 함께 인정되어야 한다.
* 보증채무: [법리 guaranty] 주채무자가 변제불능이어서 구상해도 변제받을 가능성이 없다고 인정될 때만 공제한다
  (2003두9886, 2005두5604, 97누5367, 85누760).
* 다른 연대보증인의 부담 부분: [법리 co_guarantor] 그 연대보증인도 변제불능이어서 구상해 변제받을 가능성이 없으면 그 부분도
  공제한다(97누5367).
* 증여채무: 채무다. 다만 제1항 제3호 괄호가 합산기간 안에 상속인(10년)·상속인 아닌 자(5년)에게 진 증여채무를
  채무에서 뺀다("이하 이 조에서 같다"). 기간과 경과조치는 제13조와 같다(법률 제5582호 부칙 ④).
* 퇴직금: [법리 severance_under_year] 상속개시 당시 근속기간이 1년 미만이면 그때 현존하거나 확정될 수 있는 채무가 아니다(83누145).
  법정 퇴직금은 근로연수가 1년 미만이면 지급 의무가 없다(구 근로기준법 제28조 단서). 단체협약·취업규칙이 따로 정한 퇴직금은 다루지 않는다.
구 상속세법(법률 제5193호 전부개정 전)에서는 제4조 제1항 제3호가 채무를 공제 항목으로 들고, 제10조 제2항이 "정부가 확실하다고
인정하는" 채무로 한정했다(91누1455, 89누3311). -/
def ResidentDeduction (w : World) : Prop :=
  match w.item with
  | .publicCharge => w.owed = true
  | .funeral => w.owed = true ∧ w.funeralInScope
  | .debt => w.owed = true
  | .bankLoan named => (named = true ∧ ¬ w.sideDeal ∧ w.loanUnpaid = true) ∨ (named = false ∧ w.sideDeal ∧ w.owed = true)
  | .guaranty => w.owed = true ∧ w.principalInsolvent
  | .coGuarantyShare => w.owed = true ∧ w.principalInsolvent ∧ w.coGuarantorInsolvent
  | .giftDebt => w.owed = true ∧ ¬ GiftInPeriod w
  | .severance oneYear => oneYear = true ∧ w.owed = true

/-- 「동산·채권 등의 담보에 관한 법률」에 따른 담보권이 들어간 판(법률 제10366호 타법개정, 2010. 6. 10. 공포,
2012. 6. 11. 시행. 적용례가 없어 시행일 이후 상속개시분으로 보았다).
공포와 시행 사이에 다른 개정(법률 제11130호, 2011. 12. 31. 공포, 2012. 1. 1. 시행까지)이 끼어 있어, "제n호로 개정되기
전의 것" 표기로는 n이 11130보다 클 때만(시행 뒤 첫 개정인 법률 제11609호 이후의 표기) 이 판이라고 본다. -/
def Since10366 (w : World) : Prop := verIn w 20120611 99999999 11130 999999999

/-- 제14조 제2항 제2호가 정한 담보권이다.
[법리] 가압류로 보전되었을 뿐인 채무는 판결로 존재와 범위가 확정되었어도 여기에 들지 않는다(2008두4275). -/
def SecurityOk (w : World) : Security → Prop
  | .lien | .pledge | .mortgage => True
  | .jeonse | .lease | .transferSecurity => Since7010 w
  | .movableSecurity => Since10366 w
  | .attachment | .unsecured => False

/-- 제14조 제2항(비거주자의 사망으로 상속이 개시된 경우): 해당 상속재산에 관한 공과금(제1호), 해당 상속재산을
목적으로 하는 담보권으로 담보된 채무(제2호), 국내 사업장 장부로 확인되는 사업상 공과금·채무(제3호)만 뺀다.
장례비용은 없다. 1997. 1. 1. 이후 상속개시분의 조문이다(구 상속세법의 비거주자 규정은 확인하지 못했다). -/
def NonResidentDeduction (w : World) : Prop :=
  ResidentDeduction w ∧
    (match w.item with
     | .publicCharge => w.relatesToEstate = true ∨ w.inBusinessBooks = true
     | .funeral => False
     | _ => (∃ s, w.security = some s ∧ SecurityOk w s) ∨ w.inBusinessBooks = true)

/-- 제14조: 상속재산가액에서 뺄 항목이다(본문 요건). -/
def Deductible (w : World) : Prop :=
  (w.resident = some true ∧ ResidentDeduction w) ∨ (w.resident = some false ∧ NonResidentDeduction w)

/-- [법리 later_correction] 상속개시 당시에는 주채무자에게 자력이 있어 당초 부과처분에서 공제되지 않은 연대보증채무라도, 그 뒤 채권자의 이행청구
승소판결이 확정되고 상속인이 구상권을 행사해도 변제받을 가능성이 없다고 인정되면, 그 확정은 후발적 경정청구
사유(구 국세기본법 제45조의2 제2항 제1호)다. 경정을 거부한 처분은 위법하다(2008두10133). -/
def LaterCorrection (w : World) : Prop :=
  w.item = .guaranty ∧ w.owed = true ∧ w.deductedAtFirst = some false ∧ w.creditorJudgmentFinal = true ∧ w.laterNoRecourse

/-- 장례비용으로 뺄 금액(시행령 제9조 제2항, 1997. 1. 1. 이후 상속개시분): 직접 든 금액은 500만 원 미만이면
500만 원, 1천만 원을 넘으면 1천만 원. 대통령령 제17459호(2002. 1. 1. 이후 상속개시분)부터 봉안시설 등 사용료를
500만 원까지 따로 더한다. -/
def FuneralAllowance (w : World) (a : Won) : Prop :=
  ∃ dd d, w.death = some dd ∧ 19970101 ≤ dd ∧ w.funeralDirect = some d ∧
    ((dd < 20020101 ∧ a = max 5000000 (min d 10000000)) ∨
     (20020101 ≤ dd ∧ ∃ s, w.funeralShrine = some s ∧ a = max 5000000 (min d 10000000) + min s 5000000))

/-! ## 규칙에 관한 일반 정리 -/

/-- 증여 사실이 인정되지 않으면 가산하지 않는다. -/
theorem not_giftAdded_of_not_made (w : World) (h : w.giftMade = false) : ¬ GiftAdded w :=
  fun g => by have h1 := g.1; rw [h] at h1; cases h1

/-- 합산기간 밖이면 가산하지 않는다. -/
theorem not_giftAdded_of_not_inPeriod (w : World) (h : ¬ GiftInPeriod w) : ¬ GiftAdded w :=
  fun g => h g.2

/-- 용도가 객관적으로 명백하면 추정하지 않는다. -/
theorem not_presumed_of_clear (w : World) (h : ¬ UsageUnclear w) : ¬ Presumed w :=
  fun p => h p.2

/-- 기간·금액 기준을 채우지 못하면 추정하지 않는다. -/
theorem not_presumed_of_not_threshold (w : World) (h : ¬ ThresholdMet w) : ¬ Presumed w :=
  fun p => h p.1

/-- 제14조 제1항의 항목 요건을 채우지 못하면 거주자든 비거주자든 빼지 않는다. -/
theorem not_deductible_of_not_resident_rule (w : World) (h : ¬ ResidentDeduction w) : ¬ Deductible w :=
  fun d => d.elim (fun r => h r.2) (fun n => h n.2.1)

/-- 합산기간 안에 진 증여채무는 거주자든 비거주자든 빼지 않는다(제14조 제1항 제3호 괄호). -/
theorem not_deductible_of_giftDebt_inPeriod (w : World) (hi : w.item = .giftDebt) (h : GiftInPeriod w) :
    ¬ Deductible w :=
  not_deductible_of_not_resident_rule w (by simp only [ResidentDeduction, hi]; exact fun r => r.2 h)

/-- 거주자이고 항목 요건을 채우면 뺀다. -/
theorem deductible_of_resident (w : World) (hr : w.resident = some true) (h : ResidentDeduction w) :
    Deductible w :=
  Or.inl ⟨hr, h⟩

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  lawBefore := none
  death := none
  resident := none
  giftMade := false
  donee := none
  giftTiming := .unknown
  giftDomestic := none
  giftValue := none
  debtsExceedEstate := false
  excessTreatedAsNil := false
  source := .disposal
  actTiming := .unknown
  amt1y := none
  amt2y := none
  redeposit1y := none
  redeposit2y := none
  item := .debt
  owed := false
  creditorJudgmentFinal := false
  security := none
  inBusinessBooks := false
  relatesToEstate := false
  funeralDirect := none
  funeralShrine := none
  inStatutoryPeriod := False
  usageUnclear := False
  unexplained := fun _ => False
  nonTaxableGift := False
  untaxedContribution := False
  aggregationExcludedGift := False
  sideDeal := False
  principalInsolvent := False
  coGuarantorInsolvent := False
  funeralInScope := False
  laterNoRecourse := False

end VJK.Gift.EstateBase

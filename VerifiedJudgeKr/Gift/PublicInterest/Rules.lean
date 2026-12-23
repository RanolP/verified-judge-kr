import VerifiedJudgeKr.Basic

/-!
# 상속세 및 증여세법 제16조·제48조 (구 상속세법 제8조의2): 공익법인등 출연재산의 과세가액 불산입과 사후관리 (명제 규칙)

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/상속세및증여세법/…/index.tsv`와
`docs/gift48/rules.json`에 있다. 각 정의 옆에 조문 번호와 개정 공포번호·부칙 적용례를 적는다.
버전 표는 `docs/gift48/versions.md`, 옛 구조에서 바뀐 점은 `docs/gift48/rules_notes.md`.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 날짜, 금액, 지분율, 누가 무엇을 했는지.
2. **평가적 원시 술어**(`World`의 `Prop` 필드와 `docs/gift48/rules.json`의 `evaluative` 목록): 원자 사실로 풀지 못한 판단.
   판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓸 수 있다.
3. **법령 규칙**(이 파일의 `def`): 조문을 옮긴 명제. 판례 법리에서 온 요건은 `[법리]`로 표시하고 출처 판결을
   `docs/gift48/rules.json`의 `doctrines`에 적는다.

결론 술어는 넷이다.

* `Taxable w` : 과세관청이 든 근거(`w.ground`)의 본문 요건이 충족된다(산입·추징·가산세).
* `Excepted w` : 단서·예외(부득이한 사유, 주식 초과보유 허용, 정상 대가)에 해당한다.
* `Exempt w` : 과세가액 불산입의 본문 요건이 충족된다(상속세 제16조 제1항, 증여세 제48조 제1항 본문).
* 법원이 과세를 인정한 쟁점은 `Taxable w`(단서까지 판단했으면 `Taxable w ∧ ¬ Excepted w`)를,
  과세를 부정한 쟁점은 `¬ Taxable w`, `Excepted w`, `Exempt w` 가운데 하나를 증명한다.

1997. 1. 1. 전의 구 상속세법과 그 시행령은 저장소에 원문이 없다. 구법 규칙은 이 영역 판결문이 옮겨 적은 문언만
옮겼고(정의마다 출처 판결을 적었다), 판결문에 문언이 없는 근거는 `oldRuleMet`(평가적 원시 술어)로 남겼다.
사람 검토 전이다.
-/

namespace VJK.Gift.PublicInterest

/-! ## 원자 사실의 어휘 -/

/-- 과세관청이 든 과세 근거(처분의 내용). -/
inductive Ground
  -- 상속세: 출연재산을 상속세 과세가액에 산입했다(제16조 제1항, 구 상속세법 제8조의2 제1항·제6항)
  | inheritance
  -- 증여세: 출연받은 자가 공익법인등이 아니라고 보아 과세했다(제48조 제1항 본문)
  | gift
  -- 주식 보유비율 초과(제16조 제2항, 제48조 제1항 단서·제2항 제2호)
  | stock
  -- 출연받은 재산의 용도 외 사용 또는 기간 내 미사용(제48조 제2항 제1호)
  | notUsed
  -- 운용소득 사용실적이 기준금액에 미달(구 제48조 제2항 제3호 후단, 제4호의2, 현행 제5호)
  | income
  -- 운용소득을 직접 공익목적사업 외에 사용(제48조 제2항 제3호)
  | incomeMisuse
  -- 출연받은 재산의 매각대금 사용 미달(제48조 제2항 제4호·제5호)
  | sale
  -- 출연자 등에게 사용·수익하게 함(제48조 제3항)
  | selfDealing
  -- 출연자·특수관계인의 이사·임직원 취임(제48조 제8항)
  | director
  deriving Repr, DecidableEq

/-- 출연받은 자가 하는 사업의 종류(시행령 제12조 각 호, 구 상속세법 시행령 제3조의2 제2항 각 호). -/
inductive Business
  -- 종교 사업(제12조 제1호)
  | religious
  -- 초·중등교육법·고등교육법(구 교육법)에 의한 학교를 설립·경영하는 사업(제12조 제2호, 구 영 제3조의2 제2항 제4호)
  | school
  -- 사회복지사업법에 의한 사회복지법인이 운영하는 사업(제12조 제3호)
  | socialWelfare
  -- 의료법에 의한 의료법인이 운영하는 사업(제12조 제4호, 구 영 제3조의2 제2항 제11호)
  | medical
  -- 그 밖의 사업
  | other
  deriving Repr, DecidableEq

/-- 재산을 얻은 원인. -/
inductive Origin
  -- 출연(증여)으로 직접 받았다
  | contributed
  -- 매매로 취득했다
  | purchased
  -- 신축 등으로 원시취득했다
  | built
  -- 그 밖
  | other
  deriving Repr, DecidableEq

/-- 주식을 얻은 방식. -/
inductive StockMode
  -- 출연받았다(제16조 제2항, 제48조 제1항 단서)
  | contributed
  -- 출연받은 재산 등으로 취득했다(제48조 제2항 제2호)
  | acquired
  deriving Repr, DecidableEq

/-- 출연받은 재산 등을 사용·수익한 자(제48조 제3항 각 호). -/
inductive User
  -- 출연자(제1호)
  | donor
  -- 출연자의 친족(제1호)
  | donorRelative
  -- 출연자가 출연한 다른 공익법인등(제2호)
  | donorOtherEntity
  -- 그 밖의 자(제3호의 특수관계는 `userSpecialTie`가 정한다)
  | other
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다. -/
structure World where
  -- ── 조문 버전을 정하는 사실 ──
  -- 판결문이 "구 상속세 및 증여세법(구 상속세법)(… 법률 제n호로 개정되기 전의 것)"이라고 적은 n. 표기가 없으면 none.
  lawBefore : Option Nat
  -- 판결문이 "구 … 시행령(… 대통령령 제n호로 개정되기 전의 것)"이라고 적은 n.
  decreeBefore : Option Nat
  -- 과세요인이 생긴 날. 상속세는 상속개시일, 주식은 출연·취득일, 매각대금은 매각일, 그 밖의 사후관리는 위반 사유가 생긴 날.
  eventDate : Date
  -- 운용소득·매각대금·이사 구성이 문제된 과세기간(사업연도)의 개시일.
  fyStart : Date
  ground : Ground
  -- ── 출연받은 자 ──
  business : Option Business
  -- ── 상속세 과세가액 불산입(제16조 제1항) ──
  -- 피상속인이 생전에 그 재산의 출연(증여 약정, 유언 포함)을 했다.
  decedentPledged : Option Bool
  -- 출연이 현실적으로 이행되었다(소유권 이전, 금전 지급).
  performed : Option Bool
  -- 출연이 현실적으로 이행된 날.
  performDate : Option Date
  -- 피상속인이나 상속인이 외국에 주소를 두었다(제67조 제4항).
  abroad : Option Bool
  -- 출연을 늦춘 법령상·행정상 사유가 끝난 날.
  delayEnd : Option Date
  -- 출연한 상속인이 출연받은 법인의 이사가 되었다(구 상속세법 시행령 제3조의2 제13항 제2호).
  heirDirector : Option Bool
  -- 출연재산이나 거기서 생긴 이익을 상속인(그 특수관계인)이 차지했다(제16조 제4항 제1호, 구 제3항).
  revertedToHeir : Option Bool
  -- ── 주식(제16조 제2항, 제48조 제1항 단서·제2항 제2호). 지분율은 의결권 있는 발행주식총수 대비 만분율(bp) ──
  stockMode : StockMode
  -- 이번에 출연받거나 취득한 주식의 지분율.
  acqBp : Option Nat
  -- 출연·취득 당시 그 공익법인등이 이미 보유한 같은 내국법인 주식의 지분율.
  heldBp : Nat
  -- 출연자와 그 특수관계인이 다른 공익법인등에 출연한 같은 내국법인 주식의 지분율.
  donorOtherBp : Nat
  -- 출연자와 그 특수관계인에게서 재산을 출연받은 다른 공익법인등이 보유한 같은 내국법인 주식의 지분율.
  otherEntityBp : Nat
  -- 출연받은 주식의 의결권을 행사하지 않도록 정관에 정했고 자선·장학·사회복지를 목적으로 한다(제16조 제2항 제2호 가목).
  noVoteCharity : Option Bool
  -- 주무관청(주무부장관)이 목적사업 수행에 필요하다고 인정했다(제16조 제3항 제1호).
  ministerApproved : Option Bool
  -- 공익법인의 설립·운영에 관한 법률 등 법령에 따라 출연했다(제16조 제3항 제3호).
  byStatute : Option Bool
  -- ── 출연받은 재산의 사용(제48조 제2항 제1호) ──
  -- 재산을 출연받은 날.
  receivedDate : Date
  -- 그 재산을 직접 공익목적사업 등에 사용한 날.
  useDate : Option Date
  -- 이 날까지 그 재산을 직접 공익목적사업 등에 사용하지 않았다.
  unusedAsOf : Option Date
  -- 주무부장관(권한을 위임받은 자)이 사용에 장기간이 걸리는 사정을 인정했다(시행령 제38조 제3항).
  ministerRecognized : Option Bool
  -- 보고서 제출과 함께 납세지 관할세무서장에게 그 사실을 보고했다(제48조 제2항 제1호 단서).
  reported : Option Bool
  -- 부득이한 사유가 없어진 날.
  causeEnd : Option Date
  -- ── 운용소득(제48조 제2항 제3호·제5호, 시행령 제38조 제5항). 금액은 원 ──
  -- 출연재산 운용소득금액: 출연재산으로 하는 수익사업의 소득금액과 출연재산을 수익의 원천에 사용해 생긴 소득금액의 합계.
  incomeBase : Option Nat
  -- 그 소득에 대한 법인세·소득세·농어촌특별세·주민세와 이월결손금.
  incomeTax : Nat
  -- 그 운용소득 가운데 직접 공익목적사업에 사용한 실적.
  incomeUsed : Option Nat
  -- ── 매각대금(제48조 제2항 제4호·제5호, 시행령 제38조 제4항·제7항) ──
  -- 매각한 재산을 공익법인등이 얻은 원인.
  soldOrigin : Option Origin
  -- 매각한 재산을 출연받은 재산(그 운용소득, 매각대금)을 재원으로 취득했다.
  soldFundedByContributed : Option Bool
  -- 매각대금(공과금 등 제외).
  proceeds : Option Nat
  -- 매각 사업연도 종료일부터 1년, 2년, 3년 안에 직접 공익목적사업에 사용한 실적(누계).
  used1 : Option Nat
  used2 : Option Nat
  used3 : Option Nat
  -- ── 자기내부거래(제48조 제3항), 이사 구성(제48조 제8항) ──
  user : Option User
  -- 출연자와 그 특수관계인인 이사의 수.
  relatedDirectors : Option Nat
  -- 현재 이사 수.
  directors : Option Nat
  -- 출연자나 그 특수관계인이 그 공익법인등의 임직원이 되었다.
  relatedEmployee : Option Bool
  -- ── 평가적 원시 술어 ──
  -- [평가] 종교의 보급 기타 교화에 현저히 기여하는 사업이다(시행령 제12조 제1호의 요건).
  religionContributes : Prop
  -- [평가] 그 밖에 시행령 제12조(구 상속세법 시행령 제3조의2 제2항, 시행규칙 제3조의2) 각 호의 사업에 해당한다.
  otherListed : Prop
  -- [평가] 법령상 또는 행정상의 사유로 출연(소유권 이전, 설립허가)이 지연되었다(제16조 제1항 괄호, 시행령 제13조 제1항).
  delayLegal : Prop
  -- [평가] 출연한 상속인이 이사 정수 기준을 넘어 이사가 되거나 이사의 선임 등 사업운영의 중요사항을 결정할 권한을 가진다.
  heirControls : Prop
  -- [평가] 구 상속세법 제20조 제1항의 신고기한 안에 출연했다(구법 신고기한 조문이 저장소에 없어 날짜로 풀지 못한다).
  oldWithinDeadline : Prop
  -- [평가] 성실공익법인등이다(2021년 이후: 제48조 제11항 각 호의 요건을 충족한다).
  faithful : Prop
  -- [평가] 상호출자제한기업집단(대규모기업집단)과 특수관계에 있는 공익법인등이다.
  conglomerateTied : Prop
  -- [평가] 출연자나 그 특수관계인이 그 내국법인의 주주이거나 임원 현원의 5분의 1을 넘는다(주주 요건, 시행령 제13조).
  shareholderReq : Prop
  -- [평가] 출연자와 그 특수관계인이 보유한 주식의 합계가 가장 많다(최대주주 요건). [법리] 출연된 뒤의 시점으로 본다(2011두21447).
  largestHolderReq : Prop
  -- [평가] 제49조 제1항 각 호 외의 부분 단서에 해당하는 공익법인등이다.
  art49Proviso : Prop
  -- [평가] 출연받은 재산을 직접 공익목적사업 등(출연목적) 외에 사용했다.
  usedOutside : Prop
  -- [평가] 법령상 또는 행정상의 부득이한 사유 등으로 기간 안에 전부 사용하는 것이 곤란했다(시행령 제38조 제3항).
  unavoidable : Prop
  -- [평가][법리] 출연받을 때 그 법령상 장애사유를 알았거나 조금만 주의했으면 쉽게 알 수 있었고, 같은 사유로 사용하지 못했다(2011두25807).
  obstacleKnown : Prop
  -- [평가][법리] 그 장애가 해소될 가능성이 충분했고 실제 해소했는데 예측하지 못한 다른 사유로 사용하지 못한 특별한 사정이 있다(2011두25807).
  knownExcused : Prop
  -- [평가][법리] 출연받은 재산을 직접 공익목적사업 등에 사용할 수 없는 것으로 확정되었다(2011두12580).
  useImpossible : Prop
  -- [평가][법리] 사용 불능 확정에 공익법인등에 책임을 돌릴 수 없는 특별한 사정이 있다(2011두12580).
  notAttributable : Prop
  -- [평가] 운용소득을 직접 공익목적사업 외에 사용했다(제48조 제2항 제3호).
  incomeUsedOutside : Prop
  -- [평가] 사용·수익한 자가 제48조 제3항 제3호의 특수관계에 있는 자다.
  userSpecialTie : Prop
  -- [평가] 정상적인 대가를 지급하는 등 시행령 제39조가 정한 경우다(제48조 제3항 단서).
  fairDeal : Prop
  -- [평가] 구 상속세법 적용분으로서 이 파일이 옮기지 못한 과세요건(조문 원문 없음)이 충족된다.
  oldRuleMet : Prop

/-! ## 날짜 계산

기간은 응당일로 센다(그 달에 그 날이 없으면 말일). -/

def isLeap (y : Nat) : Bool := (y % 4 == 0 && y % 100 != 0) || y % 400 == 0

def monthLen (y m : Nat) : Nat :=
  if m == 2 then (if isLeap y then 29 else 28)
  else if m == 4 || m == 6 || m == 9 || m == 11 then 30 else 31

/-- `d`부터 `n`개월 뒤의 응당일. -/
def addMonths (d : Date) (n : Nat) : Date :=
  let t := (d / 10000) * 12 + (d / 100 % 100 - 1) + n
  let y := t / 12
  let m := t % 12 + 1
  y * 10000 + m * 100 + min (d % 100) (monthLen y m)

def addYears (d : Date) (n : Nat) : Date := addMonths d (12 * n)

/-- `d`가 속하는 달의 말일부터 `n`개월 뒤(그 달의 말일). -/
def monthEndPlus (d : Date) (n : Nat) : Date :=
  let x := addMonths (d / 100 * 100 + 1) n
  x / 100 * 100 + monthLen (x / 10000) (x / 100 % 100)

example : addMonths 19970315 6 = 19970915 := by decide
example : addMonths 20080831 6 = 20090228 := by decide
example : addYears 20000229 3 = 20030228 := by decide
example : monthEndPlus 20090422 6 = 20091031 := by decide
example : monthEndPlus 20190815 6 = 20200229 := by decide

/-! ## 조문 버전

판결문에 "제n호로 개정되기 전의 것" 표기가 있으면 그 공포번호로, 없으면 날짜와 부칙 적용례로 버전을 고른다.
선고일은 쓰지 않는다. -/

/-- 판결문 표기상 법률이 개정 `amend`(법률 공포번호)를 포함한다(표기가 없으면 날짜 조건만 본다). -/
def lawHas (w : World) (amend : Nat) : Prop :=
  match w.lawBefore with
  | some n => amend < n
  | none => True

/-- 판결문 표기상 법률이 개정 `amend` 전의 것이다. -/
def lawLacks (w : World) (amend : Nat) : Prop :=
  match w.lawBefore with
  | some n => n ≤ amend
  | none => False

/-- 판결문 표기상 시행령이 개정 `amend`(대통령령 공포번호)를 포함한다. -/
def decreeHas (w : World) (amend : Nat) : Prop :=
  match w.decreeBefore with
  | some n => amend < n
  | none => True

/-- 판결문 표기상 시행령이 개정 `amend` 전의 것이다. -/
def decreeLacks (w : World) (amend : Nat) : Prop :=
  match w.decreeBefore with
  | some n => n ≤ amend
  | none => False

/-- 구 상속세법(법률 제5193호 전부개정 전)이 적용되는가. 법률 제5193호 부칙 제2조(1997. 1. 1. 이후 상속개시·증여분),
제4조 제1항(종전 규정에 따라 출연받은 재산도 1997. 1. 1. 이후 과세요인이 생기면 새 법). -/
def isOld (w : World) : Bool :=
  match w.lawBefore with
  | some n => decide (n ≤ 5193)
  | none => decide (w.eventDate < 19970101)

/-- 구 상속세법 제8조의2 체계. -/
def OldAct (w : World) : Prop := isOld w = true

/-- 상속세 및 증여세법 제16조·제48조 체계. -/
def NewAct (w : World) : Prop := isOld w = false

/-! ## 공익법인등: 법 제16조 제1항, 시행령 제12조 (구 상속세법 제8조의2 제1항 제1호, 구 시행령 제3조의2 제2항) -/

/-- 출연받은 자가 공익법인등(구법: 공익사업)이다.
* 학교(제12조 제2호, 구 영 제3조의2 제2항 제4호: 91누9046이 인용), 의료법인(제12조 제4호, 구 영 제2항 제11호: 91누4355, 96누3494가 인용).
* 사회복지법인(제12조 제3호). 구법의 해당 호는 확인하지 못해 구법에서는 `otherListed`로 받는다.
* 종교 사업은 "현저히 기여"라는 평가 요건이 있다(제12조 제1호).
  [법리] 외국에서 그 사업을 하는 비거주자·외국 비영리법인·법인격 없는 단체도 포함한다(2025두30806,
  대통령령 제36131호 개정 전). 그래서 소재지는 이 정의에 나오지 않는다.
* [법리] 구 시행령 제3조의2 제2항과 시행규칙 제3조의2의 열거는 한정적이다(96누7700). 열거되지 않은 사업은 `otherListed`가
  성립하지 않는 한 공익사업이 아니다. -/
def PublicEntity (w : World) : Prop :=
  match w.business with
  | some .school | some .medical => True
  | some .socialWelfare => NewAct w ∨ w.otherListed
  | some .religious => w.religionContributes
  | some .other => w.otherListed
  | none => False

/-! ## 상속세 과세가액 불산입: 법 제16조 제1항, 제67조, 시행령 제13조 (구 상속세법 제8조의2 제1항·제6항) -/

/-- 신고기한을 "상속개시일이 속하는 달의 말일부터" 세는가(법률 제9269호 부칙 제2조: 2009. 1. 1. 이후 상속개시분).
그 전에는 상속개시일부터 센다(법률 제5193호 제67조 제1항). -/
def monthEndRule (w : World) : Bool :=
  (match w.lawBefore with
   | some n => decide (9269 < n)
   | none => true) && decide (20090101 ≤ w.eventDate)

/-- 상속세 과세표준 신고기한(제67조 제1항: 6개월, 제4항: 외국 주소 9개월). `w.eventDate`가 상속개시일이다. -/
def filingDeadline (w : World) (months : Nat) : Date :=
  if monthEndRule w then monthEndPlus w.eventDate months else addMonths w.eventDate months

/-- 부득이한 사유가 끝난 뒤의 출연기한(제16조 제1항 괄호: 사유가 끝난 날부터 6월, 법률 제9269호부터 그 달 말일부터 6월). -/
def delayDeadline (w : World) (e : Date) : Date :=
  if monthEndRule w then monthEndPlus e 6 else addMonths e 6

/-- `d`가 그 출연에 허용되는 기한이다(제16조 제1항, 제67조 제1항·제4항, 시행령 제13조 제1항).
[법리] 부득이한 사유는 자신의 책임으로 돌릴 수 없는 법령상·행정상 장애사유로 출연이 지연되는 사유이고, 상속재산의 존재를
몰랐다는 사정은 해당하지 않는다(2012두22706). 이 판단은 `delayLegal`로 받는다. -/
def Deadline (w : World) (d : Date) : Prop :=
  d = filingDeadline w 6 ∨ (w.abroad = some true ∧ d = filingDeadline w 9) ∨
    (w.delayLegal ∧ ∃ e, w.delayEnd = some e ∧ d = delayDeadline w e)

/-- 기한 안에 출연했다.
[법리] '출연'은 출연 계약에 그치지 않고 현실적인 출연의 이행까지 이루어진 것이다(90누1062, 2000두4156).
그래서 약정일이 아니라 이행일(`performDate`)로 본다. -/
def InhTimely (w : World) : Prop :=
  ∃ p d, w.performDate = some p ∧ Deadline w d ∧ p ≤ d

/-- 출연이 현실적으로 이행되었다. [법리] 90누1062, 2000두4156. -/
def Performed (w : World) : Prop :=
  w.performed = some true ∨ ∃ p, w.performDate = some p

/-- 출연한 상속인의 이사 취임·지배 요건을 지켰다.
* 구법: 구 상속세법 시행령 제3조의2 제13항 제2호(96누10461이 인용). [법리] 교육기관을 운영하는 사업에 출연하면 이 요건을
  묻지 않는다(96누2644).
* 신법: 시행령 제13조 제2항 제2호. 이사 수 기준(5분의 1 등)은 버전을 확인하지 못해 `heirControls`로 받는다. -/
def HeirDirectorOk (w : World) : Prop :=
  (OldAct w ∧ (w.business = some .school ∨ (w.heirDirector = some false ∧ ¬ w.heirControls))) ∨
  (NewAct w ∧ ¬ w.heirControls)

/-- 법 제16조 제1항의 불산입 요건(신법). 피상속인이 출연한 재산이 아니면 시행령 제13조 제2항 제2호도 갖춰야 한다. -/
def InhExempt (w : World) : Prop :=
  PublicEntity w ∧ InhTimely w ∧ (w.decedentPledged = some true ∨ HeirDirectorOk w)

/-- 구법의 신고기한 안에 출연했다(구 상속세법 시행령 제3조의2 제13항 제1호: 2000두4156, 96누10461이 인용).
구법 신고기한 조문(제20조 제1항)은 원문이 없다. 2000두4156의 원심 설시("상속개시를 안 날부터 6월")에 따르면 상속개시일부터
6월 안의 이행은 기한 안이다. 그 밖에는 `oldWithinDeadline`로 받는다. -/
def OldTimely (w : World) : Prop :=
  (∃ p, w.performDate = some p ∧ p ≤ addMonths w.eventDate 6) ∨ w.oldWithinDeadline

/-- 구 상속세법 제8조의2 제1항 제1호·제6항의 불산입 요건(2000두4156, 96누10461이 인용한 문언).
* 피상속인의 출연(제1항)에는 기한 문언이 없다.
  [법리] 피상속인이 생전에 한 출연 약정을 상속인이 이행하면 제1항의 출연이다(2000두4156).
* 상속인의 출연(제6항)은 신고기한 안에 하고 이사 요건을 지켜야 한다(구 영 제3조의2 제13항 제1호·제2호). -/
def OldInhExempt (w : World) : Prop :=
  PublicEntity w ∧ Performed w ∧
    (w.decedentPledged = some true ∨ (OldTimely w ∧ HeirDirectorOk w))

/-! ## 주식 보유비율: 법 제16조 제2항·제3항, 제48조 제1항 단서·제2항 제2호, 시행령 제13조·제37조 -/

/-- 출연자와 그 내국법인이 특수관계에 있다(시행령 제13조 제7항 제1호, 구 제4항 제1호·제12항).
[법리] 주주 요건과 최대주주 요건을 모두 갖춰야 하고, 최대주주 요건은 출연된 뒤의 시점으로 판단한다(2011두21447 전원합의체). -/
def IssuerRelated (w : World) : Prop := w.shareholderReq ∧ w.largestHolderReq

/-- 합산한 지분율이 `s`(bp)다.
* 출연: 출연받은 주식 + 당시 보유분 + 출연자·특수관계인이 다른 공익법인등에 출연한 분 + 출연자 등에게서 재산을 출연받은 다른
  공익법인등의 보유분(제48조 제1항 각 호, 제16조 제2항 제1호, 구 시행령 제37조 제7항).
  [법리] 성실공익법인등과 일반공익법인등이 받은 주식을 가중치 없이 단순 합산하고, 출연자가 다른 공익법인등에 출연한 주식도
  합산한다(2019두56418).
* 취득: 다른 공익법인등의 출연분·보유분은 '해당 내국법인과 특수관계에 있는 출연자'의 것만 합산한다(제48조 제2항 제2호 나목·다목).
  [법리] 구 시행령 제37조 제7항 제3호도 같다(2016두58659). -/
def Aggregate (w : World) (s : Nat) : Prop :=
  ∃ a, w.acqBp = some a ∧
    match w.stockMode with
    | .contributed => s = a + w.heldBp + w.donorOtherBp + w.otherEntityBp
    | .acquired => (IssuerRelated w ∧ s = a + w.heldBp + w.donorOtherBp + w.otherEntityBp) ∨
        (¬ IssuerRelated w ∧ s = a + w.heldBp)

/-- 한도가 `l`%다(제16조 제2항 제2호). 버전은 출연·취득일(`eventDate`)과 판결문의 법률 표기로 가른다.
* 5%: 법률 제5193호.
* 성실공익법인등 10%: 법률 제8828호(2008. 1. 1.).
* 상호출자제한기업집단과 특수관계가 없는 성실공익법인등만 10%: 법률 제14388호(2017. 7. 1. 이후 출연분).
* 그 가운데 의결권을 행사하지 않고 자선·장학·사회복지를 목적으로 하면 20%: 법률 제15224호(2018. 1. 1.).
* 원칙 10%, 위 요건을 갖추면 20%, 기업집단과 특수관계이거나 제48조 제11항 요건을 못 갖추면 5%: 법률 제17654호(2021. 1. 1.). -/
def Limit (w : World) (l : Nat) : Prop :=
  ((lawLacks w 8828 ∨ w.eventDate < 20080101) ∧ l = 5) ∨
  ((lawHas w 8828 ∧ 20080101 ≤ w.eventDate ∧ (lawLacks w 14388 ∨ w.eventDate < 20170701)) ∧
    ((w.faithful ∧ l = 10) ∨ (¬ w.faithful ∧ l = 5))) ∨
  ((lawHas w 14388 ∧ 20170701 ≤ w.eventDate ∧ (lawLacks w 15224 ∨ w.eventDate < 20180101)) ∧
    ((w.faithful ∧ ¬ w.conglomerateTied ∧ l = 10) ∨ ((¬ w.faithful ∨ w.conglomerateTied) ∧ l = 5))) ∨
  ((lawHas w 15224 ∧ 20180101 ≤ w.eventDate) ∧
    ((w.faithful ∧ ¬ w.conglomerateTied ∧ w.noVoteCharity = some true ∧ l = 20) ∨
     (w.faithful ∧ ¬ w.conglomerateTied ∧ w.noVoteCharity = some false ∧ l = 10) ∨
     ((¬ w.faithful ∨ w.conglomerateTied) ∧ l = 5)))

/-- 합산한 주식이 한도를 넘는다(제16조 제2항, 제48조 제1항 단서, 제2항 제2호 본문). -/
def Exceeds (w : World) : Prop :=
  ∃ s l, Aggregate w s ∧ Limit w l ∧ l * 100 < s

/-- 한도를 넘어도 산입하지 않는 경우(제16조 제2항 단서, 현행 제3항 제1호·제3호).
* 제1호(법률 제6301호, 2001. 1. 1.): 제49조 제1항 단서에 해당하고 상호출자제한기업집단과 특수관계가 없는 공익법인등에,
  출연자와 특수관계가 없는 내국법인의 주식을 출연하고, 주무관청이 필요하다고 인정한 경우.
* 제3호(법률 제14388호, 2017. 1. 1.): 법령에 따른 출연.
제2호(초과분 3년 내 매각)는 옮기지 않았다. -/
def StockExcepted (w : World) : Prop :=
  (lawHas w 6301 ∧ 20010101 ≤ w.eventDate ∧ w.art49Proviso ∧ ¬ w.conglomerateTied ∧ ¬ IssuerRelated w ∧
    w.ministerApproved = some true) ∨
  (lawHas w 14388 ∧ 20170101 ≤ w.eventDate ∧ w.byStatute = some true)

/-! ## 출연받은 재산의 사용: 법 제48조 제2항 제1호, 시행령 제38조 제3항 (구 상속세법 제8조의2 제4항, 구 시행령 제3조의2 제7항 제1호) -/

/-- 출연받은 날부터 `years`년 안에 직접 공익목적사업 등에 사용하지 않았다.
신법은 3년(제48조 제2항 제1호), 구법은 2년(구 영 제3조의2 제7항 제1호: 91누4355, 91누9046, 96누3494가 인용). -/
def NotUsedInTime (w : World) (years : Nat) : Prop :=
  (∃ u, w.useDate = some u ∧ addYears w.receivedDate years < u) ∨
  (∃ d, w.unusedAsOf = some d ∧ addYears w.receivedDate years ≤ d)

/-- 부득이한 사유가 있다(제48조 제2항 제1호 단서, 시행령 제38조 제3항).
[법리] 출연받을 때 알았거나 쉽게 알 수 있었던 법령상 장애사유로 사용하지 못했으면, 그 장애를 해소했는데 예측하지 못한 다른
사유로 사용하지 못했다는 등의 특별한 사정이 없는 한 부득이한 사유가 아니다(2011두25807). -/
def UnavoidableCause (w : World) : Prop :=
  w.unavoidable ∧ ¬ (w.obstacleKnown ∧ ¬ w.knownExcused)

/-- 사유가 없어진 날부터 1년 안에 사용해야 하는가(법률 제10411호 부칙 제2조: 2011. 1. 1. 이후 출연받은 재산). -/
def oneYearRule (w : World) : Bool :=
  (match w.lawBefore with
   | some n => decide (10411 < n)
   | none => true) && decide (20110101 ≤ w.receivedDate)

/-- 부득이한 사유가 없어진 뒤 사용해야 하는 기간(년). 법률 제10411호 적용분은 조문이 1년으로 정했다.
[법리] 그 전에는 사유가 소멸한 날부터 3년이다(2011두12580). -/
def graceYears (w : World) : Nat := if oneYearRule w then 1 else 3

/-- 부득이한 사유가 있었더라도 과세할 수 있게 되었다.
* 사유가 없어진 날부터 `graceYears`년 안에 사용하지 않았다.
* [법리] 그 기간이 지나기 전이라도 사용할 수 없는 것으로 확정되면 특별한 사정이 없는 한 과세한다(2011두12580, 법률 제10411호 전). -/
def Forfeited (w : World) : Prop :=
  (oneYearRule w = false ∧ w.useImpossible ∧ ¬ w.notAttributable) ∨
  (∃ e, w.causeEnd = some e ∧
    ((∃ u, w.useDate = some u ∧ addYears e (graceYears w) < u) ∨
     (∃ d, w.unusedAsOf = some d ∧ addYears e (graceYears w) ≤ d)))

/-- 제48조 제2항 제1호 단서의 추징 제외(신법): 부득이한 사유 ∧ 주무부장관 인정(시행령 제38조 제3항) ∧ 세무서장 보고.
[법리] 제외 여부는 부득이한 사유가 있는지로 정해지고 주무부장관의 인정 여부로 정해지지 않는다(2011두25807).
그래서 부득이한 사유가 없으면 인정이 있어도 제외되지 않는다. 인정이 없어도 제외되는지는 그 판결이 판단하지 않았으므로
조문대로 인정을 요건으로 둔다. 시행령 제38조 제3항 제2호(인허가 소송, 대통령령 제31446호)는 옮기지 않았다. -/
def NotUsedExcepted (w : World) : Prop :=
  UnavoidableCause w ∧ w.ministerRecognized = some true ∧ w.reported = some true ∧ ¬ Forfeited w

/-! ## 운용소득: 법 제48조 제2항 제3호·제5호, 시행령 제38조 제5항 (구 시행령 제38조 제4항, 구 상속세법 시행령 제3조의2 제7항 제2호) -/

/-- 운용소득 사용기준 비율(%). 대통령령 제16660호 부칙 제3조 제2항(2000. 1. 1. 이후 개시 사업연도분부터 70, 그 전 50),
대통령령 제31446호 부칙 제4조 제2항(2022. 1. 1. 이후 개시분부터 80). 구 상속세법 시행령도 50이다(2007두26711이 인용). -/
def incomeRate (w : World) : Nat :=
  if w.fyStart < 20000101 then 50 else if w.fyStart < 20220101 then 70 else 80

/-- 운용소득 사용실적이 기준금액에 미달한다.
[법리] 기준금액의 '수익사업에서 발생한 소득금액'은 출연재산으로 영위하는 수익사업의 소득금액만이고 출연재산과 무관한
수익사업의 소득금액은 포함하지 않는다(2007두26711). 대통령령 제23591호부터는 조문이 그렇게 정한다.
그래서 `incomeBase`는 출연재산 운용소득금액만이다. 5년 평균(제6항)과 전기 미달액 가산은 옮기지 않았다. -/
def IncomeShort (w : World) : Prop :=
  ∃ i u, w.incomeBase = some i ∧ w.incomeUsed = some u ∧ u * 100 < incomeRate w * (i - w.incomeTax)

/-! ## 매각대금: 법 제48조 제2항 제4호·제5호, 시행령 제38조 제4항·제7항 -/

/-- 매각한 재산이 '출연받은 재산'이다.
[법리] '출연받은 재산의 매각대금'은 출연받은 당해 재산의 매각대금만을 뜻하고, 출연받은 재산으로 취득한 재산, 그 매각대금이나
운용소득으로 취득한 재산의 매각대금은 포함하지 않는다(2021두54293).
법률 제21219호(2026. 1. 1. 이후 부과사유 발생분, 부칙 제4조)부터는 조문이 그런 재산을 포함한다. -/
def ContributedAsset (w : World) : Prop :=
  w.soldOrigin = some .contributed ∨
  (lawHas w 21219 ∧ 20260101 ≤ w.eventDate ∧ w.soldFundedByContributed = some true)

/-- 매각대금 사용실적이 기준에 미달한다. 대통령령 제16660호 부칙 제3조 제2항: 2000. 1. 1. 이후 개시 사업연도분부터
1년 30%, 2년 60%, 3년 90%(그 전에는 3년 80%). 매각대금으로 취득한 재산의 차액 계산은 옮기지 않았다. -/
def SaleShort (w : World) : Prop :=
  ∃ p, w.proceeds = some p ∧
    ((w.fyStart < 20000101 ∧ ∃ u, w.used3 = some u ∧ u * 100 < p * 80) ∨
     (20000101 ≤ w.fyStart ∧
       ((∃ u, w.used3 = some u ∧ u * 100 < p * 90) ∨ (∃ u, w.used1 = some u ∧ u * 100 < p * 30) ∨
        (∃ u, w.used2 = some u ∧ u * 100 < p * 60))))

/-! ## 자기내부거래(법 제48조 제3항), 이사 구성(법 제48조 제8항) -/

/-- 제48조 제3항 각 호의 자에게 사용·수익하게 했다. -/
def SelfDealing (w : World) : Prop :=
  match w.user with
  | some .donor | some .donorRelative | some .donorOtherEntity => True
  | some .other => w.userSpecialTie
  | none => False

/-- 출연자·특수관계인이 이사 수(5명 미만이면 5명)의 5분의 1을 넘어 이사가 되거나 임직원이 되었다(제48조 제8항).
법률 제6048호 부칙 제3조: 2000. 1. 1. 이후 개시 사업연도분부터. 단서(2개월 안 보충)와 임직원 제외 범위는 옮기지 않았다. -/
def DirectorOver (w : World) : Prop :=
  lawHas w 6048 ∧ 20000101 ≤ w.fyStart ∧
    ((∃ r n, w.relatedDirectors = some r ∧ w.directors = some n ∧ max n 5 < r * 5) ∨
     w.relatedEmployee = some true)

/-! ## 결론 술어 -/

/-- 신법(상속세 및 증여세법)에서 과세 근거의 본문 요건이 충족된다. -/
def TaxableNew (w : World) : Prop :=
  match w.ground with
  | .inheritance => ¬ InhExempt w ∨ w.revertedToHeir = some true
  | .gift => ¬ PublicEntity w
  | .stock => Exceeds w
  | .notUsed => w.usedOutside ∨ NotUsedInTime w 3
  | .income => IncomeShort w
  | .incomeMisuse => w.incomeUsedOutside
  | .sale => ContributedAsset w ∧ SaleShort w
  | .selfDealing => SelfDealing w
  | .director => DirectorOver w

/-- 구 상속세법에서 과세 근거의 본문 요건이 충족된다. 판결문이 문언을 옮겨 적은 근거만 규칙으로 두었다. -/
def TaxableOld (w : World) : Prop :=
  match w.ground with
  | .inheritance => ¬ OldInhExempt w ∨ w.revertedToHeir = some true
  | .gift => ¬ PublicEntity w
  | .notUsed => w.usedOutside ∨ NotUsedInTime w 2
  | .income => IncomeShort w
  | .incomeMisuse => w.incomeUsedOutside
  | .stock | .sale | .selfDealing | .director => w.oldRuleMet

/-- 과세관청이 든 근거의 본문 요건이 충족된다(그 근거에 관하여 산입·추징·가산세가 가능하다).
단서(`Excepted`)는 여기에 넣지 않는다. 단서가 없다는 것은 판결문에 문장이 없는 한 전제할 수 없기 때문이다. -/
def Taxable (w : World) : Prop :=
  (OldAct w ∧ TaxableOld w) ∨ (NewAct w ∧ TaxableNew w)

/-- 단서·예외에 해당한다.
* 미사용: 신법은 `NotUsedExcepted`. 구법은 사용에 장기간이 걸리는 사실을 주무부장관이 인정한 경우
  (구 영 제3조의2 제7항 제1호 단서). [법리] 주무부장관이 인정하면 당연히 제외되고 세무서장 보고로 비로소 제외되는 것이
  아니다(96누3494).
* 주식: `StockExcepted`.
* 자기내부거래: 제48조 제3항 단서. -/
def Excepted (w : World) : Prop :=
  (OldAct w ∧ w.ground = .notUsed ∧ w.ministerRecognized = some true) ∨
  (NewAct w ∧
    match w.ground with
    | .notUsed => NotUsedExcepted w
    | .stock => StockExcepted w
    | .selfDealing => w.fairDeal
    | _ => False)

/-- 과세가액 불산입의 본문 요건이 충족된다(상속세: 제16조 제1항, 구법 제8조의2 제1항·제6항. 증여세: 제48조 제1항 본문).
사후 산입 사유(상속인 귀속, 사후관리 위반)가 없다는 것까지 말하지는 않는다. -/
def Exempt (w : World) : Prop :=
  match w.ground with
  | .inheritance => (OldAct w ∧ OldInhExempt w) ∨ (NewAct w ∧ InhExempt w)
  | .gift => PublicEntity w
  | _ => False

/-! ## 규칙에 관한 일반 정리 -/

theorem old_or_new (w : World) : OldAct w ∨ NewAct w := by
  unfold OldAct NewAct
  cases isOld w <;> simp

theorem not_old_of_new (w : World) (h : NewAct w) : ¬ OldAct w := by
  unfold OldAct NewAct at *
  simp [h]

theorem not_new_of_old (w : World) (h : OldAct w) : ¬ NewAct w := by
  unfold OldAct NewAct at *
  simp [h]

/-- 신법 적용분에서 본문 요건이 충족되면 과세한다. -/
theorem taxable_new (w : World) (hv : NewAct w) (h : TaxableNew w) : Taxable w := Or.inr ⟨hv, h⟩

/-- 구법 적용분에서 본문 요건이 충족되면 과세한다. -/
theorem taxable_old (w : World) (hv : OldAct w) (h : TaxableOld w) : Taxable w := Or.inl ⟨hv, h⟩

/-- 신법 적용분에서 본문 요건이 빠지면 과세하지 않는다. -/
theorem not_taxable_new (w : World) (hv : NewAct w) (h : ¬ TaxableNew w) : ¬ Taxable w := by
  intro t
  cases t with
  | inl o => exact not_old_of_new w hv o.1
  | inr n => exact h n.2

/-- 구법 적용분에서 본문 요건이 빠지면 과세하지 않는다. -/
theorem not_taxable_old (w : World) (hv : OldAct w) (h : ¬ TaxableOld w) : ¬ Taxable w := by
  intro t
  cases t with
  | inl o => exact h o.2
  | inr n => exact not_new_of_old w hv n.1

/-- 증여세 근거에서는 구법·신법 모두 공익법인등이 아니어야 과세한다. -/
theorem taxable_gift (w : World) (hg : w.ground = .gift) (h : ¬ PublicEntity w) : Taxable w := by
  cases old_or_new w with
  | inl o => exact Or.inl ⟨o, by simp [TaxableOld, hg, h]⟩
  | inr n => exact Or.inr ⟨n, by simp [TaxableNew, hg, h]⟩

/-- 증여세 근거에서 출연받은 자가 공익법인등이면 과세하지 않는다. -/
theorem not_taxable_gift (w : World) (hg : w.ground = .gift) (h : PublicEntity w) : ¬ Taxable w := by
  intro t
  cases t with
  | inl o => exact (by simpa [TaxableOld, hg] using o.2 : ¬ PublicEntity w) h
  | inr n => exact (by simpa [TaxableNew, hg] using n.2 : ¬ PublicEntity w) h

/-- 이행일이 6개월·9개월 신고기한을 모두 넘겼고 법령상·행정상 지연 사유가 없으면 기한 안의 출연이 아니다. -/
theorem not_timely_of_late (w : World) (p : Date) (hp : w.performDate = some p)
    (h6 : filingDeadline w 6 < p) (h9 : filingDeadline w 9 < p) (hd : ¬ w.delayLegal) : ¬ InhTimely w := by
  intro ⟨p', d, hp', hdl, hle⟩
  rw [hp] at hp'
  cases hp'
  cases hdl with
  | inl h => rw [h] at hle; exact absurd hle (Nat.not_le.mpr h6)
  | inr h =>
    cases h with
    | inl h => rw [h.2] at hle; exact absurd hle (Nat.not_le.mpr h9)
    | inr h => exact hd h.1

/-- 신법 상속세 근거에서 기한 안의 출연이 아니면 산입한다. -/
theorem taxable_inheritance_late (w : World) (hv : NewAct w) (hg : w.ground = .inheritance)
    (h : ¬ InhTimely w) : Taxable w :=
  taxable_new w hv (by simp only [TaxableNew, hg]; exact Or.inl (fun e => h e.2.1))

/-- 현실적인 이행이 없으면 구법의 불산입 요건을 갖추지 못한다(90누1062). -/
theorem not_old_exempt_of_not_performed (w : World) (h : w.performed = some false)
    (hp : w.performDate = none) : ¬ OldInhExempt w := by
  intro e
  cases e.2.1 with
  | inl a => simp [h] at a
  | inr a => simp [hp] at a

/-- 운용소득 전부를 직접 공익목적사업에 사용했으면 기준금액에 미달하지 않는다. -/
theorem not_short_of_all_used (w : World) (h : w.incomeUsed = w.incomeBase) : ¬ IncomeShort w := by
  intro ⟨i, u, hi, hu, hlt⟩
  rw [h, hi] at hu
  cases hu
  have h1 : incomeRate w ≤ 100 := by
    unfold incomeRate
    split
    · decide
    · split <;> decide
  have h2 : incomeRate w * (i - w.incomeTax) ≤ 100 * i :=
    Nat.mul_le_mul h1 (Nat.sub_le _ _)
  omega

/-- 매각한 재산이 출연받은 재산이 아니면 신법의 매각대금 과세 요건을 갖추지 못한다. -/
theorem not_taxable_sale (w : World) (hv : NewAct w) (hg : w.ground = .sale)
    (h : ¬ ContributedAsset w) : ¬ Taxable w :=
  not_taxable_new w hv (by simp only [TaxableNew, hg]; exact fun t => h t.1)

/-- 부득이한 사유가 없으면 주무부장관의 인정이 있어도 추징 제외가 아니다(2011두25807). -/
theorem not_excepted_of_no_cause (w : World) (h : ¬ UnavoidableCause w) : ¬ NotUsedExcepted w :=
  fun e => h e.1

/-- 사용할 수 없는 것으로 확정되거나 사유 소멸 뒤 기간이 지났으면 추징 제외가 아니다(2011두12580). -/
theorem not_excepted_of_forfeited (w : World) (h : Forfeited w) : ¬ NotUsedExcepted w :=
  fun e => e.2.2.2 h

/-- 한도를 넘지 않음을 보이는 틀: 합산 지분율이 `b` 이하이고 한도가 `b` 이상이면 초과가 아니다. -/
theorem not_exceeds_of_bound (w : World) (b : Nat) (hs : ∀ s, Aggregate w s → s ≤ b)
    (hl : ∀ l, Limit w l → b ≤ l * 100) : ¬ Exceeds w := by
  intro ⟨s, l, ha, hlim, hlt⟩
  have := hs s ha
  have := hl l hlim
  omega

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  lawBefore := none
  decreeBefore := none
  eventDate := 20050101
  fyStart := 20050101
  ground := .notUsed
  business := none
  decedentPledged := none
  performed := none
  performDate := none
  abroad := none
  delayEnd := none
  heirDirector := none
  revertedToHeir := none
  stockMode := .contributed
  acqBp := none
  heldBp := 0
  donorOtherBp := 0
  otherEntityBp := 0
  noVoteCharity := none
  ministerApproved := none
  byStatute := none
  receivedDate := 20050101
  useDate := none
  unusedAsOf := none
  ministerRecognized := none
  reported := none
  causeEnd := none
  incomeBase := none
  incomeTax := 0
  incomeUsed := none
  soldOrigin := none
  soldFundedByContributed := none
  proceeds := none
  used1 := none
  used2 := none
  used3 := none
  user := none
  relatedDirectors := none
  directors := none
  relatedEmployee := none
  religionContributes := False
  otherListed := False
  delayLegal := False
  heirControls := False
  oldWithinDeadline := False
  faithful := False
  conglomerateTied := False
  shareholderReq := False
  largestHolderReq := False
  art49Proviso := False
  usedOutside := False
  unavoidable := False
  obstacleKnown := False
  knownExcused := False
  useImpossible := False
  notAttributable := False
  incomeUsedOutside := False
  userSpecialTie := False
  fairDeal := False
  oldRuleMet := False

end VJK.Gift.PublicInterest

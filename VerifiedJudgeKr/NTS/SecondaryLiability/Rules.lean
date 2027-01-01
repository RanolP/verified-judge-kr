import VerifiedJudgeKr.Basic

/-!
# 국세기본법 제39조(출자자의 제2차 납세의무), 제41조(사업양수인의 제2차 납세의무): 명제 규칙

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/국세기본법/법률/제39조/index.tsv`와
`docs/nts39/rules.json`, 버전표는 `docs/nts39/versions.md`에 있다. 각 정의 옆에 조문 위치와 공포번호·부칙 적용례를 적는다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것. 날짜, 지분율, 출자자의 지위, 신고일·고지일 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드와 `docs/nts39/rules.json`의 `evaluative` 목록):
   "권리를 실질적으로 행사한다", "경영을 사실상 지배한다", "포괄적으로 승계했다"처럼 원자 사실로 풀지 못한 판단.
   판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓸 수 있다.
3. **법령 규칙**(이 파일의 `def`·`inductive`): 조문을 옮긴 명제. 판례 법리에서 온 요건은 `[법리]`로 표시하고
   출처 판결을 `docs/nts39/rules.json`의 `doctrines`에 적는다.

판례 파일(`NTS/SecondaryLiability/Cases/`)은 `Findings w`(인정사실)와 `Assessments w`(판단 전제)에서
`Liable39 w`·`Liable41 w`(또는 그 부정)를 증명한다. 법원이 출자자·양수인 요건만 판단한 쟁점은
`Obligor39 w`·`Scope41 w`(요건 일부, 따로 센다)를 증명한다. 사람 검토 전이다.

책임의 한도(제39조 단서의 지분비율 한도, 제41조의 양수한 재산의 가액)는 `Liable39`·`Liable41`에 넣지 않고,
한도가 있는지·고지세액이 한도 안인지만 따로 정의했다(`CapLaw`, `ShareCapped`, `WithinAssets41`).
-/

namespace VJK.NTS.SecondaryLiability

/-! ## 원자 사실의 어휘 -/

/-- 제2차 납세의무자로 지정된 자가 그 법인에서 가진(가졌다고 과세관청이 본) 출자자 지위의 종류. -/
inductive Role
  /-- 주식회사의 주주. -/
  | shareholder
  /-- 합자회사의 유한책임사원. -/
  | limitedPartner
  /-- 유한회사의 사원. -/
  | limitedCoMember
  /-- 유한책임회사의 사원. -/
  | llcMember
  /-- 합명회사의 사원, 합자회사의 무한책임사원. -/
  | unlimitedPartner
  /-- 영농조합법인·영어조합법인의 조합원(출자자). -/
  | coopMember
  /-- 그 밖(위 어느 것도 아니다). -/
  | other
  deriving Repr, DecidableEq

/-- 기준이 되는 주주·유한책임사원 1인(지정된 자)에서 본 다른 주주·유한책임사원의 관계(사실).
어느 관계가 "대통령령이 정하는 특수관계"인지는 `RelOk`가 정한다.
[법리 limited_partner_basis] 관계는 주주 또는 유한책임사원을 기준으로 정한다. 무한책임사원과의 관계는 세지 않는다(86누146, `Status.unlimited`). -/
inductive Rel
  /-- 지정된 자 본인. -/
  | self
  /-- 배우자(사실상 혼인관계 포함). -/
  | spouse
  /-- 부계혈족, `deg`촌. -/
  | paternalBlood (deg : Nat)
  /-- 모계혈족, `deg`촌. -/
  | maternalBlood (deg : Nat)
  /-- 처의 부계혈족, `deg`촌(처의 형제자매는 2촌). -/
  | wifePaternalBlood (deg : Nat)
  /-- 처의 부계혈족의 배우자, 그 혈족이 처의 `deg`촌(처의 자매의 남편인 동서는 2촌). -/
  | wifePaternalBloodSpouse (deg : Nat)
  /-- 혈족(부계·모계를 판결문이 가르지 않음), `deg`촌. -/
  | blood (deg : Nat)
  /-- 인척, `deg`촌. -/
  | affinity (deg : Nat)
  /-- 기준 주주 본인의 사용인 그 밖에 본인과 고용관계에 있는 자. 그 법인의 임직원이라는 것만으로는 여기에 들지 않는다. -/
  | employee
  /-- 기준 주주 본인의 금전 그 밖의 재산으로 생계를 유지하는 자. -/
  | dependent
  /-- 처의 자매의 남편의 형제(원고는 甲의 형부, 그 주주는 甲의 시숙). 법원이 확정한 관계가 이것뿐일 때만 쓴다. -/
  | wifeSisterHusbandBrother
  /-- 지정된 자가 아닌 다른 주주(기준 주주)를 기준으로 본 관계. `pivot`은 지정된 자에서 본 기준 주주의 관계(그 관계를 적은 보유가
  `World.holders`에 있어야 한다), `rel`은 기준 주주에서 본 이 보유자의 관계다. 쓰임은 `PivotOk`를 본다. -/
  | ofPivot (pivot rel : Rel)
  /-- 위 어느 것도 아니거나 판결문이 관계의 종류를 적지 않았다. 법원이 그래도 특수관계에 있다고 판단했는지는
  `World.specialRel`(평가)로 받는다. -/
  | other
  deriving Repr, DecidableEq

/-- 자료에 주주로 오른 경위(사실). 판결문이 말하지 않은 것은 `none`. 이 값들에서 명의만의 주주인지는 `NameOnly`가 정한다. -/
structure Entry where
  /-- 명의자가 그 주식을 인수·양수하거나 그 대금을 내어 가진 일이 있다(출자했다). -/
  acquired : Option Bool := none
  /-- 그 주식의 주금을 낸 사람이나 그 주식을 실제로 가진 사람이 명의자 아닌 다른 사람이다. -/
  otherFunded : Option Bool := none
  /-- 다른 사람이 명의자의 이름을 주주로 올렸다. -/
  byOther : Option Bool := none
  /-- 명의자가 자기 이름이 주주로 오른 것을 알았다. -/
  known : Option Bool := none
  /-- 명의자가 자기 이름을 쓰는 것을 승낙했다. -/
  consented : Option Bool := none
  deriving Repr, DecidableEq

/-- 주식·출자지분 보유의 모습. -/
inductive Status
  /-- 법원이 그 주식(출자지분)을 소유한다고 인정했다. -/
  | owned
  /-- 주주명부·주식이동상황명세서·법인등기부등본 등 자료에 주주로 올라 있다고만 인정했다.
  명의만의 주주인지는 `World.nominal`(평가)로 받는다. -/
  | registered
  /-- 자료에 주주로 올라 있고 그 경위까지 인정됐다. 명의만의 주주인지를 `NameOnly`가 경위에서 끌어낸다. -/
  | entered (e : Entry)
  /-- 가지고 있던 그 주식을 `d`일에 모두 양도했다. 성립일 현재의 보유인지는 `d`와 성립일을 견주어 정한다(`Traced`). -/
  | sold (d : Date)
  /-- 합자회사의 무한책임사원으로서 한 출자다(주주·유한책임사원의 보유가 아니다). 합계에도 넣지 않고 관계의 기준으로도 삼지 않는다. -/
  | unlimited
  deriving Repr, DecidableEq

/-- 주된 납세의무 성립일 현재의 주식·출자지분 보유 하나. -/
structure Holder where
  rel : Rel
  /-- 지분율(만분율). 51%는 5100. -/
  bp : Nat
  status : Status := .owned
  deriving Repr, DecidableEq

/-- 법인 주식의 상장 여부(사실). -/
inductive Listing
  | unlisted
  /-- 한국증권거래소(유가증권시장) 상장. -/
  | kospi
  /-- 코스닥시장 상장. -/
  | kosdaq
  deriving Repr, DecidableEq

/-- 지정된 자와, 가목·나목에 해당한다고 과세관청이 본 다른 과점주주 사이의 관계(제39조 제1항 제2호 다목). -/
inductive Kin
  | notKin
  /-- 배우자(사실상 혼인관계 포함). -/
  | spouse
  /-- 생계를 같이하는 직계존비속. -/
  | linealSameHousehold
  /-- 생계를 함께하는 자(직계존비속이 아님). -/
  | sameHousehold
  deriving Repr, DecidableEq

/-- 문제된 세액의 종류(사실). 언제 확정되는지는 `FixedBy`가 정한다. -/
inductive TaxKind
  /-- 신고납세 세목(부가가치세 등)에서 양도인이 신고(예정신고 포함)한 세액. -/
  | selfReturned
  /-- 정부가 부과(납세고지)한 본세(부과과세 세목, 무신고·경정 고지분). -/
  | officialAssessed
  /-- 가산세. -/
  | penaltyTax
  /-- 가산금·중가산금. -/
  | surcharge
  /-- 양도인이 원천징수할 소득세. -/
  | withheld
  deriving Repr, DecidableEq

/-- 양수한 것(사실): "…만을 양수했다"고 인정된 목록에 쓴다. -/
inductive Asset
  /-- 건설업·공사업·운송사업 면허, 영업 허가권. -/
  | license
  /-- 공구·비품. -/
  | tools
  /-- 차량. -/
  | vehicle
  /-- 사업시설(공장 부지, 건물, 기계설비). -/
  | facility
  /-- 진행 중인 공사 계약의 권리의무. -/
  | openContracts
  /-- 기술자 등 종업원. -/
  | staff
  /-- 상호·영업권. -/
  | goodwill
  /-- 그 사업에 관한 채권. -/
  | claims
  /-- 그 사업에 관한 채무. -/
  | debts
  /-- 그 사업에 관한 채무 가운데 정해진 일부뿐이다(나머지는 양도인이 그대로 진다). -/
  | someDebts
  /-- 끝난 공사에 대한 하자보증책임. -/
  | warranty
  deriving Repr, DecidableEq

/-- 지정된 자나 그 과점주주 집단이 그 법인에서 실제로 한 일(사실). -/
inductive Act
  /-- 그 법인의 임원으로 등기되어 있다. -/
  | officer
  /-- 급여·생활비 등을 그 법인에서 받았다. -/
  | paid
  /-- 주주총회·이사회 의사록에 이름을 올리고 날인했다. -/
  | meeting
  /-- 영업·공사 수주·업무 결재 등 경영을 맡아 했다. -/
  | runs
  /-- 자기 지분으로 대표이사 등을 선임했다. -/
  | votes
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계: 지정된 자 1인(또는 같은 처지의 여럿), 주된 납세의무자 1인, 문제된 국세.
값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다. -/
structure World where
  -- 조문 버전을 정하는 사실
  -- 판결문이 "구 국세기본법(… 법률 제n호로 개정되기 전의 것)"이라고 적은 n. 표기가 없으면 none.
  lawBefore : Option Nat
  -- 판결문이 "구 국세기본법 시행령(… 대통령령 제n호로 개정되기 전의 것)"이라고 적은 n. 표기가 없으면 none.
  decreeBefore : Option Nat
  -- 주된 납세의무자(법인)의 그 국세 납세의무 성립일.
  accrualDate : Date
  -- 지정된 자에게 제2차 납세의무의 납부고지(납부통지)를 한 날.
  noticeDate : Date
  -- 주된 납세의무의 납부기한(납세고지서가 정한 납기일).
  primaryDue : Date
  -- 제39조의 사실(모두 주된 납세의무 성립일 현재)
  role : Role
  -- 지정된 자와 그 특수관계인들의 것으로 판결에 드러난 주식·출자지분 보유. 본인은 rel := .self.
  -- 과점주주라는 것은 과세관청이 증명하므로 드러나지 않은 보유는 세지 않는다(`Majority`의 법리 holding_burden).
  holders : List Holder
  -- 주된 국세가 과세기간(사업연도)마다 매기는 소득세·법인세의 그 기간분일 때, 그 과세기간이 끝난 날. 성립일은 `AccrualOk`가 정한다.
  periodEnd : Option Date := none
  -- 주된 국세가 법인세법에 따라 처분된 상여의 원천징수 소득세(그 가산세)일 때, 법인이 소득금액 변동통지서를 받은 날.
  incomeNotice : Option Date := none
  -- 주된 납세의무자가 사업연도·과세기간 중에 합병으로 소멸했고 주된 국세가 그때 끝난 기간분의 법인세·부가가치세일 때, 합병등기를 한 날.
  mergedOn : Option Date := none
  -- 지정된 자가 합명회사의 사원·합자회사의 무한책임사원 자리에서 물러난 날(퇴사한 날, 사원들의 동의를 얻어 지분 전부를 양도한 날).
  partnerLeft : Option Date := none
  -- 지정된 자나 그 집단이 그 법인에서 한 일.
  acts : List Act := []
  -- 지정된 자(주주)에 대한 회생절차(옛 회사정리절차)의 개시결정일과 종료일(폐지·종결).
  rehabStart : Option Date := none
  rehabEnd : Option Date := none
  listing : Listing
  kinOfPrincipal : Kin
  -- 회장·부회장·사장·부사장·이사 또는 감사의 직위에 있다(구 시행령 제20조의2, 1994~1998). 그 라목은 위헌결정으로 효력을 잃어 규칙에는 쓰이지 않는다.
  officerPost : Bool
  -- 체납 국세가, 그 법인이 다른 법인의 제2차 납세의무자(과점주주)로서 부담하는 것이다.
  taxIsSecondary : Bool
  -- 제41조의 사실
  -- 사업의 양도·양수일.
  transferDate : Date
  taxKind : TaxKind
  -- 양도인이 그 세액을 신고(예정신고 포함)한 날.
  returnDate : Option Date
  -- 양도인에게 그 세액(가산세 포함)을 부과(납세고지)한 날. 가산금이면 그 바탕이 된 본세를 납세고지한 날.
  assessDate : Option Date
  -- 그 납세고지가 정한 납부기한.
  dueDate : Option Date
  -- 사업의 양수로 취득한 재산의 가액(원). 제41조의 한도.
  assetValue : Option Nat := none
  -- 양수인에게 제2차 납세의무로 고지한 세액(원).
  noticedTax : Option Nat := none
  -- 양수한 것이 이것뿐이라고 법원이 인정했을 때의 그 목록.
  takenOnly : Option (List Asset) := none
  -- 평가적 원시 술어
  -- [평가] 그 보유는 주주명의를 도용당했거나 차명으로 등재된 것이어서 명의자는 형식상 주주일 뿐이다.
  nominal : Holder → Prop
  -- [평가] 그 보유자가 기준 주주와 "대통령령이 정하는 특수관계"에 있다(법원이 호를 특정하지 않고 판단했거나,
  -- RelOk가 옮기지 않은 호에 해당한다고 판단한 경우).
  specialRel : Holder → Prop
  -- [평가][법리 90누4235] 무한책임사원으로 등기되어 있으나 형식상의 등재일 뿐이다(주된 납세의무 성립일 현재 실질적으로
  -- 법인의 운영에 관여할 수 있는 위치에 있지 않다). 조문에는 없는 요건이다.
  formalPartner : Prop
  -- [평가] 주된 납세의무자의 재산으로 그 국세 등에 충당하여도 부족하다(제39조·제41조 본문).
  insufficient : Prop
  -- [평가] 과점주주 집단의 주식(출자지분)에 관한 권리를 실질적으로 행사한다(행사할 수 있는 지위에 있다).
  exercises : Prop
  -- [평가] 법인의 경영을 사실상 지배한다(1993~2011년 제39조 제1항 제2호 나목).
  controlsMgmt : Prop
  -- [평가] 법인의 경영에 대하여 지배적인 영향력을 행사한다(법률 제17650호 뒤 제39조 제2호).
  dominant : Prop
  -- [평가] kinOfPrincipal의 상대방이 가목 또는 나목에 해당한다(다목).
  principalCovered : Prop
  -- [평가][법리] 1차 과점주주의 과점주주에게까지 제2차 납세의무를 넓힐 특별한 사정이 있다(2018두36110).
  specialExtension : Prop
  -- [평가] 사업장별로 그 사업에 관한 모든 권리(미수금 제외)와 모든 의무(미지급금 제외)를 포괄적으로 승계했다(시행령 제22조).
  comprehensive : Prop
  -- [평가] 문제된 국세가 양도된 그 사업에 관한 국세다(제41조 제1항).
  taxOfBusiness : Prop
  -- [평가] 양수인이 양도인과 특수관계인이다(시행령 제22조 제1호, 대통령령 제29534호).
  relatedToTransferor : Prop
  -- [평가] 양도인의 조세회피를 목적으로 사업을 양수했다(시행령 제22조 제2호, 대통령령 제29534호).
  avoidancePurpose : Prop
  -- [평가][법리 95누13203] 과반수 주식 소유집단의 일원이라는 것만으로 과점주주라고 할 수 없는 특단의 사정이 있다(회사정리절차 중 등).
  extraordinary : Prop := False
  -- [평가][법리 2025두33121] 회생절차가 진행되는 동안에도 채무자가 과점주주 지위에 있다고 볼 특별한 사정이 있다.
  rehabSpecial : Prop := False

/-! ## 조문 버전

판결문에 "법률 제n호로 개정되기 전의 것" 표기가 있으면 그 공포번호로, 없으면 날짜와 부칙 적용례로 버전을 고른다.
선고일은 쓰지 않는다. 표기 n은 "n 직전에 시행되던 법"을 가리킨다. -/

/-- 법률 제4672호(1993. 12. 31. 공포·시행) 전의 제39조 제2호·제41조.
부칙 제5조: 개정 규정은 시행 후 최초로 출자자·사업양수인에게 제2차 납세의무의 납부고지를 하는 분부터 적용한다. -/
def Pre1993 (w : World) : Prop :=
  match w.lawBefore with
  | some n => n ≤ 4672
  | none => w.noticeDate < 19931231

/-- 법률 제4672호 뒤의 제39조·제41조(제41조는 그 뒤 요건이 바뀌지 않았다). -/
def Post1993 (w : World) : Prop :=
  match w.lawBefore with
  | some n => 4672 < n
  | none => 19931231 ≤ w.noticeDate

/-- 법률 제4672호 ~ 제5579호 전(제39조 제1항 제2호 가~라목).
표기가 없으면 납부고지일이 1993. 12. 31. ~ 1998. 12. 31.인 때로 한정한다(1999년 뒤 고지분은 `Y1999`인지 따로 본다). -/
def Y1994 (w : World) : Prop :=
  match w.lawBefore with
  | some n => 4672 < n ∧ n ≤ 5579
  | none => 19931231 ≤ w.noticeDate ∧ w.noticeDate < 19990101

/-- 법률 제5579호(1999. 1. 1. 시행) ~ 제11124호 전(가~다목).
제5579호 부칙에는 제39조 적용례가 없다. [법리] 경과규정이 없으면 제2차 납세의무가 성립한 당시의 법을 적용하고,
그 성립 시기는 적어도 주된 납세의무의 납부기한이 지난 뒤다(2003두13083, 2004두3656).
그래서 표기가 없으면 납부기한이 1998. 12. 31. 이후인 때로 한정한다. -/
def Y1999 (w : World) : Prop :=
  match w.lawBefore with
  | some n => 5579 < n ∧ n ≤ 11124
  | none => 19981231 ≤ w.primaryDue ∧ w.accrualDate < 20120101

/-- 법률 제11124호 ~ 제17650호 전(제39조 제2호: 50% 초과 + 권리의 실질적 행사).
부칙 제3조: 2012. 1. 1. 이후 최초로 납세의무가 성립하는 국세부터 적용한다. -/
def Y2012 (w : World) : Prop :=
  match w.lawBefore with
  | some n => 11124 < n ∧ n ≤ 17650
  | none => 20120101 ≤ w.accrualDate ∧ w.accrualDate < 20210101

/-- 법률 제17650호(2021. 1. 1. 시행) 뒤. 부칙 제2조: 시행 이후 법인의 납세의무가 성립하는 분부터 적용한다. -/
def Y2021 (w : World) : Prop :=
  match w.lawBefore with
  | some n => 17650 < n
  | none => 20210101 ≤ w.accrualDate

/-- 법률 제20611호(2025. 1. 1. 시행) 뒤의 제39조 제3호(과점조합원).
부칙 제5조: 시행 이후 법인의 납세의무가 성립하는 경우부터 적용한다. -/
def Y2025 (w : World) : Prop :=
  match w.lawBefore with
  | some n => 20611 < n
  | none => 20250101 ≤ w.accrualDate

/-- 과점주주 기준이 "100분의 51 이상"이다(법률 제8139호 전).
제8139호 부칙 제4조: 시행(2007. 1. 1.) 후 최초로 납세의무가 성립하는 분부터 "100분의 50 초과". -/
def Thr51 (w : World) : Prop :=
  match w.lawBefore with
  | some n => n ≤ 8139
  | none => w.accrualDate < 20070101

/-- 과점주주 기준이 "100분의 50 초과"다(법률 제8139호 뒤). -/
def Thr50 (w : World) : Prop :=
  match w.lawBefore with
  | some n => 8139 < n
  | none => 20070101 ≤ w.accrualDate

/-- 지분율 합계 `s`(만분율)가 그 버전의 과점주주 기준을 채운다(제39조 제2호, 1993~2011년은 제2항). -/
def ThresholdMet (w : World) (s : Nat) : Prop :=
  (Thr51 w ∧ 5100 ≤ s) ∨ (Thr50 w ∧ 5000 < s)

/-- 특수관계인의 범위를 구 시행령 제20조 각 호가 정한다(대통령령 제23592호, 2012. 2. 2. 전). -/
def OldRel (w : World) : Prop := Pre1993 w ∨ Y1994 w ∨ Y1999 w

/-- 특수관계인의 범위를 시행령 제20조(제2항)·제18조의2·제1조의2가 정한다(법률 제11124호, 대통령령 제23592호 뒤). -/
def NewRel (w : World) : Prop := Y2012 w ∨ Y2021 w

/-! ## 과점주주: 제39조 제2호 (1993~2011년은 제2항), 시행령 제20조 -/

/-- 2012. 2. 2. ~ 2023. 2. 28.의 시행령 제1조의2 제1항(6촌 이내의 혈족, 4촌 이내의 인척)이 적용된다.
대통령령 제33276호 부칙 제1조 단서: 제1조의2 제1항의 개정규정(4촌 이내의 혈족, 3촌 이내의 인척)은 2023. 3. 1. 시행.
적용례가 없어 표기가 없으면 주된 납세의무 성립일(과점주주 판정 기준일)로 가른다.
그 전 문언은 대통령령 제23592호·제30400호·제32424호의 제1조의2 제1항 원문("6촌 이내의 혈족", "4촌 이내의 인척")으로 확인했다. -/
def Kin2012 (w : World) : Prop :=
  match w.decreeBefore with
  | some n => 23592 < n ∧ n ≤ 33276
  | none => w.accrualDate < 20230301

/-- 기준 주주에서 본 관계가 "대통령령이 정하는 친족 그 밖의 특수관계"다(호가 정해지는 경우).
* 구 시행령 제20조 각 호(대통령령 제7459호 원문): 6촌 이내의 부계혈족(제1호), 3촌 이내의 모계혈족(제3호),
  처의 2촌 이내의 부계혈족 및 그 배우자(제4호), 배우자(사실혼 포함, 제5호), 사용인 그 밖에 고용관계에 있는 자(제9호),
  생계를 유지하는 자(제10호). 처의 자매의 남편의 형제는 어느 호에도 없다.
  (법인·비영리법인 호, 본인 혈족의 배우자·자녀, 생계를 함께하는 자, 출가녀 특칙은 옮기지 않았다.)
* 시행령 제18조의2·제1조의2 제1항·제2항: 4촌 이내의 혈족, 3촌 이내의 인척(2023. 2. 28.까지는 6촌·4촌, `Kin2012`),
  배우자, 임원과 그 밖의 사용인, 생계를 유지하는 자. (경영지배관계, 제1조의2 제2항 제3호는 옮기지 않았다.)
* 여기서 거짓이라고 해서 특수관계가 없다는 뜻은 아니다. 옮기지 않은 호는 `World.specialRel`(평가)로 받는다. -/
def RelOk (w : World) : Rel → Prop
  | .self | .spouse | .employee | .dependent => True
  | .paternalBlood d => (OldRel w ∧ d ≤ 6) ∨ (NewRel w ∧ (d ≤ 4 ∨ (Kin2012 w ∧ d ≤ 6)))
  | .maternalBlood d => (OldRel w ∧ d ≤ 3) ∨ (NewRel w ∧ (d ≤ 4 ∨ (Kin2012 w ∧ d ≤ 6)))
  | .wifePaternalBlood d => (OldRel w ∧ d ≤ 2) ∨ (NewRel w ∧ (d ≤ 3 ∨ (Kin2012 w ∧ d ≤ 4)))
  | .blood d => (OldRel w ∧ d ≤ 3) ∨ (NewRel w ∧ (d ≤ 4 ∨ (Kin2012 w ∧ d ≤ 6)))
  | .affinity d => NewRel w ∧ (d ≤ 3 ∨ (Kin2012 w ∧ d ≤ 4))
  | .wifePaternalBloodSpouse d => (OldRel w ∧ d ≤ 2) ∨ (NewRel w ∧ (d ≤ 3 ∨ (Kin2012 w ∧ d ≤ 4)))
  | .wifeSisterHusbandBrother | .ofPivot _ _ | .other => False

/-- 법원이 특수관계에 있다고 평가했다. 관계가 처의 자매의 남편의 형제뿐이면 구 시행령 제20조의 어느 호에도 없어 이 평가로 메울 수 없다. -/
def Assessed (w : World) (h : Holder) : Prop := h.rel ≠ .wifeSisterHusbandBrother ∧ w.specialRel h

/-- [법리 whole_group] 어느 특정 주주(기준 주주)와 특수관계에 있는 모든 주주의 주식을 합하여 기준을 채우면, 그들 서로 사이에
특수관계가 없어도 그 주주 전원이 과점주주다(79누447). 기준 주주는 주주·유한책임사원이어야 하고 무한책임사원은 안 된다
([법리 limited_partner_basis], 86누146). 지정된 자가 기준 주주와 특수관계에 있고 이 보유자도 그러하면 함께 센다. -/
def PivotOk (w : World) (h : Holder) : Prop :=
  ∃ p r, h.rel = .ofPivot p r ∧ RelOk w r ∧
    ∃ x, x ∈ w.holders ∧ x.rel = p ∧ x.status = .owned ∧ (RelOk w p ∨ Assessed w x)

/-- 등재 경위로 보아 명의만의 주주다.
[법리 register_proof] 주주명의를 도용당했거나 실질소유주의 명의가 아닌 차명으로 등재된 사정이 있으면 그 명의만으로 주주라고
볼 수 없다(95누14770, 94누13077). 도용은 다른 사람이 명의자 모르게, 또는 명의자의 승낙 없이 올린 것(87누512가 그런 등재를 명의 도용이라고 했다), 차명은 돈을 냈거나 실제로 가진 사람이 따로 있고
명의자는 그 주식을 인수·양수한 일이 없는 것으로 옮겼다. 둘 다 법원이 인정한 사실이 있어야 한다. -/
def NameOnly (e : Entry) : Prop :=
  (e.byOther = some true ∧ (e.known = some false ∨ e.consented = some false)) ∨ (e.otherFunded = some true ∧ e.acquired = some false)

/-- 경위나 양도일까지 인정된 보유가 성립일 현재 그 사람의 것이다. 과점주주는 "그 국세의 납세의무의 성립일 현재"를 기준으로 정하므로
(제39조) 성립일 전에 모두 양도한 주식은 세지 않는다. -/
def Traced (w : World) (h : Holder) : Prop :=
  (∃ e, h.status = .entered e ∧ ¬ NameOnly e ∧ ¬ w.nominal h) ∨ (∃ d, h.status = .sold d ∧ w.accrualDate ≤ d)

/-- 그 보유를 과점주주 집단의 소유주식(출자액) 합계에 넣는다: 실제로 소유하고, 기준 주주와 특수관계에 있다.
[법리 register_proof] 주식의 소유는 주주명부·주식이동상황명세서·법인등기부등본 등 자료로 증명하면 된다. 다만 주주명의를 도용당했거나
차명으로 등재된 사정이 있으면 그 명의만으로 주주라고 볼 수 없다(95누14770, 2003두1615, 2008두983).
[법리 limited_partner_basis] 무한책임사원의 출자(`Status.unlimited`)는 세지 않고, 무한책임사원을 기준 주주로 삼지도 않는다(86누146, `PivotOk`).
자료에 올라 있다고만 인정된 보유(`registered`)는 명의만의 것이 아니라는 판단(`¬ w.nominal h`)이 있어야 센다. -/
def Counts (w : World) (h : Holder) : Prop :=
  (h.status = .owned ∨ (h.status = .registered ∧ ¬ w.nominal h) ∨ Traced w h) ∧
    (RelOk w h.rel ∨ Assessed w h ∨ PivotOk w h)

/-- 지분율(만분율) 합계. -/
def bpSum : List Holder → Nat
  | [] => 0
  | h :: t => h.bp + bpSum t

/-- 지정된 자가 과점주주 집단의 일원이다: 본인을 포함한 주주(유한책임사원) 1인과 그 특수관계인들의
소유주식(출자액) 합계가 기준을 채운다(제39조 제2호, 1993~2011년 제2항).
[법리 holding_burden] 과점주주의 요건사실은 과세관청이 증명한다(85누396, 86누167). 그래서 판결에 드러난 보유(`w.holders`)만 센다.
[법리 group_member] 과점주주인지는 과반수 주식 소유집단의 일원인지로 판단한다(95누13203, 95누14770). -/
def Majority (w : World) : Prop :=
  ∃ hs : List Holder, hs.Sublist w.holders ∧ (∃ h, h ∈ hs ∧ h.rel = .self) ∧
    (∀ h, h ∈ hs → Counts w h) ∧ ThresholdMet w (bpSum hs)

/-- 제39조 제2호가 말하는 "주주 또는 유한책임사원"이다.
법률 제17650호 뒤에는 합자회사의 유한책임사원, 유한책임회사의 사원, 유한회사의 사원을 열거한다(제2호 가~다목).
[법리] 주주·유한책임사원은 상법상 개념과 같게 해석한다. 영어조합법인의 출자자는 여기에 들지 않는다(2019두60226). -/
def EligibleRole (w : World) : Prop :=
  w.role = .shareholder ∨ w.role = .limitedPartner ∨
    (Y2021 w ∧ (w.role = .limitedCoMember ∨ w.role = .llcMember))

/-- 과점주주(집단의 일원)다. -/
def Oligo (w : World) : Prop := EligibleRole w ∧ Majority w

/-- 과점주주 가운데 주식을 가장 많이 소유했다(1993~1998년 제39조 제1항 제2호 가목의 형식적 기준).
`holders`가 집단 전부를 담고 있을 때만 증명된다. -/
def Largest (w : World) : Prop :=
  ∃ s, s ∈ w.holders ∧ s.rel = .self ∧ ∀ h, h ∈ w.holders → h.bp ≤ s.bp

/-- 지정된 자를 포함한 집단이 실제로 소유한다고 인정된 주식만으로 기준을 채운다. -/
def OwnMajority (w : World) : Prop :=
  ∃ hs : List Holder, hs.Sublist w.holders ∧ (∃ h, h ∈ hs ∧ h.rel = .self) ∧
    (∀ h, h ∈ hs → h.status = .owned ∧ RelOk w h.rel) ∧ ThresholdMet w (bpSum hs)

/-- 그 집단이 51% 이상(50% 초과) 주식에 관한 권리를 실질적으로 행사하는 지위에 있다.
[법리 exercise_status] 과반수 주식을 실제로 소유한 주주는 특별한 사정이 없는 한 그 주식에 관한 권리를 실질적으로 행사할 수 있는 지위에 있고
그것으로 족하다(2001두5354). 특별한 사정이 없다는 것은 전제할 수 없으므로, 그 집단이 임원으로 등기되어 있으면서 실제로 의결에
참여하거나 경영을 맡았다는 사실(`acts`)에서 그런 지위에 있었다고 본 판단(2008두983, 2005두8498)의 범위로 좁혔다.
임원 등기나 급여만으로는 부족하게 두었다.
[법리 joint_exercise] 주주 1인이 혼자 그 비율의 권리를 행사할 필요는 없다(2006두19105, 2005두8498). -/
def ExerciseShown (w : World) : Prop :=
  OwnMajority w ∧ Act.officer ∈ w.acts ∧ (Act.meeting ∈ w.acts ∨ Act.runs ∈ w.acts ∨ Act.votes ∈ w.acts)

/-- 제39조 각 호의 출자자에 해당한다(주된 납세의무 성립일 현재). -/
inductive Obligor39 (w : World) : Prop
  /-- 제1호: 무한책임사원(법률 제17650호 뒤: 합명회사의 사원, 합자회사의 무한책임사원).
  "그 국세의 납세의무의 성립일 현재" 사원이어야 하므로(제39조) 성립일 전에 물러난 사람(`partnerLeft`)은 들지 않는다.
  [법리 formal_partner] 등기부에 형식상 올라 있다는 사유만으로는 부족하고, 성립일 현재 실질적으로 무한책임사원으로서 법인의 운영에
  관여할 수 있는 위치에 있어야 한다(90누4235). 그래서 물러난 뒤 등기가 남아 있어도 같다. 조문 문언은 "무한책임사원"뿐이다.
  90누4235가 참조한 89누1414·88누9909는 제1호가 아니라 제2호 과점주주(주주명부상 주주) 사건의 같은 취지 법리다.
  `role`에는 등기된 지위를 적고, 형식상 등재라는 평가는 `formalPartner`로 받는다. -/
  | unlimited : w.role = .unlimitedPartner → ¬ w.formalPartner → (∀ d, w.partnerLeft = some d → w.accrualDate ≤ d) →
      Obligor39 w
  /-- 법률 제4672호 전 제2호: 과점주주.
  [법리] 과점주주인지는 과반수 주식 소유집단의 일원인지로 판단하고, 구체적으로 경영에 관여했는지는 묻지 않는다.
  형식상 주주명부에 올라 있을 뿐인 자는 과점주주가 아니다(85누63, 86누105, 94누7997, 95누14770, 97누5930).
  회사정리절차 중이라는 등 특단의 사정이 있으면 그렇지 않다(95누13203, `extraordinary`). -/
  | pre1993 : Pre1993 w → Oligo w → ¬ w.extraordinary → Obligor39 w
  /-- 1993~1998년 제1항 제2호 가목: 과점주주 중 주식을 가장 많이 소유한 자.
  [법리] 형식적 기준과 함께 과반수 주식 소유집단이 가진 51% 이상 주식에 관한 권리를 실질적으로 행사하는지로 판단한다
  (99두9346, 2001두5354). -/
  | largest1994 : Y1994 w → Oligo w → Largest w → w.exercises → Obligor39 w
  /-- 같은 가목: 권리의 실질적 행사를 소유와 실제로 한 일에서 끌어낸 때(`ExerciseShown`).
  [법리 largest_exercise] 99두9346, 2001두5354. -/
  | largestShown1994 : Y1994 w → Oligo w → Largest w → ExerciseShown w → Obligor39 w
  /-- 1993~1998년 나목: 법인의 경영을 사실상 지배하는 자.
  다목(가목·나목의 자와 생계를 함께하는 자)과 라목(임원)은 헌법재판소 1998. 5. 28. 97헌가13 결정으로 효력을 잃었으므로(98두12062 s11)
  옮기지 않는다.
  [법리 control_individual] 과점주주 개개인을 기준으로 경영에 관여하여 사실상 지배했는지로 판단한다(97누5930, 99두9346). -/
  | control1994 : Y1994 w → Oligo w → w.controlsMgmt → Obligor39 w
  /-- 1999~2011년 가목: 51% 이상(2007년부터 50% 초과) 주식에 관한 권리를 실질적으로 행사하는 자.
  [법리] 그런 과점주주에 해당하는 자들은 모두 책임을 지고, 주주 1인이 혼자 51% 이상을 행사할 것을 요구하지 않는다.
  현실로 주주권을 행사한 실적은 필요 없고 행사할 수 있는 지위에 있으면 된다(2001두5354, 2008두983). -/
  | exercise1999 : Y1999 w → Oligo w → w.exercises → Obligor39 w
  /-- 같은 가목: 권리의 실질적 행사를 소유와 실제로 한 일에서 끌어낸 때(`ExerciseShown`). -/
  | exerciseShown1999 : Y1999 w → Oligo w → ExerciseShown w → Obligor39 w
  /-- 1999~2011년 나목: 명칭에 불구하고 법인의 경영을 사실상 지배하는 자. -/
  | control1999 : Y1999 w → Oligo w → w.controlsMgmt → Obligor39 w
  /-- 1999~2011년 다목: 가목·나목에 해당하는 자의 배우자(사실혼 포함), 그와 생계를 같이하는 직계존비속. -/
  | family1999 : Y1999 w → Oligo w →
      (w.kinOfPrincipal = .spouse ∨ w.kinOfPrincipal = .linealSameHousehold) →
      w.principalCovered → Obligor39 w
  /-- 법률 제11124호 ~ 제17650호 전 제2호: 50% 초과 + 그에 관한 권리를 실질적으로 행사하는 자들. -/
  | exercise2012 : Y2012 w → Oligo w → w.exercises → Obligor39 w
  /-- 법률 제17650호 뒤 제2호: 50% 초과 + 법인의 경영에 대하여 지배적인 영향력을 행사하는 자들. -/
  | dominant2021 : Y2021 w → Oligo w → w.dominant → Obligor39 w
  /-- 법률 제20611호 뒤 제3호 본문: 영농조합법인·영어조합법인의 과점조합원(출자액 합계 50% 초과).
  손익분배비율을 따로 정한 경우(제3호 단서)는 옮기지 않았다. -/
  | coop2025 : Y2025 w → w.role = .coopMember → Majority w → Obligor39 w

/-- 유가증권시장 상장법인을 제39조에서 뺀다.
법률 제2679호 ~ 제12848호 전(표현만 바뀜: 제7930호, 제9263호, 제11845호·대통령령 제24697호)과
법률 제17650호 뒤(대통령령 제31452호, 2021. 2. 17. 시행)에 그렇다.
제12848호 부칙 제6조·제17650호 부칙 제2조: 시행 이후 법인의 납세의무가 성립하는 분부터 적용한다.
2021. 1. 1. ~ 2. 16.은 시행령이 증권시장을 정하지 않아 여기서 뺐다. -/
def KospiOut (w : World) : Prop :=
  match w.lawBefore with
  | some n => n ≤ 12848 ∨ (17650 < n ∧ 20210217 ≤ w.accrualDate)
  | none => w.accrualDate < 20150101 ∨ 20210217 ≤ w.accrualDate

/-- 코스닥시장 상장법인을 제39조에서 뺀다(법률 제17650호, 대통령령 제31452호 제20조 제1항). -/
def KosdaqOut (w : World) : Prop :=
  20210217 ≤ w.accrualDate ∧
    (match w.lawBefore with
     | some n => 17650 < n
     | none => True)

/-- 제39조 본문 괄호: 상장법인이라 출자자의 제2차 납세의무가 없다. -/
def ListedExcluded (w : World) : Prop :=
  (w.listing = .kospi ∧ KospiOut w) ∨ (w.listing = .kosdaq ∧ KosdaqOut w)

/-- [법리] 법인이 다른 법인의 과점주주(1차 과점주주)로서 지는 제2차 납세의무에 대하여, 그 법인의 과점주주
(2차 과점주주)는 특별한 사정이 없는 한 다시 제2차 납세의무를 지지 않는다(2018두36110). -/
def SecondTier (w : World) : Prop :=
  w.taxIsSecondary = true ∧ ¬ w.specialExtension

/-- 성립일이 국세기본법 제21조가 정한 날이다(판결문이 과세기간이나 통지일을 적었을 때).
* 과세기간마다 매기는 소득세·법인세는 과세기간이 끝나는 때 성립한다(제21조 제1항 제1호). 수시부과분(제2항 제4호)이 아닌 기간분이다.
* 원천징수하는 소득세는 소득금액을 지급하는 때 성립하고(제21조 제2항 제1호), 법인세법에 따라 처분된 상여는 법인이 소득금액
  변동통지서를 받은 날 지급한 것으로 본다(구 소득세법 제150조 제4항, 같은 법 시행령 제198조). 그 가산세도 그때 성립한다(제21조 제1항 제11호).
* [법리 merger_period_end] 법인이 기간 중에 합병으로 소멸하면 합병등기를 한 날에 그 사업연도(구 법인세법 제6조 제2항)와
  부가가치세 과세기간이 끝나므로 법인세·부가가치세는 그날 성립한다(89누3748, 89누7979). -/
def AccrualOk (w : World) : Prop :=
  (∀ d, w.periodEnd = some d → w.accrualDate = d) ∧ (∀ d, w.incomeNotice = some d → w.accrualDate = d) ∧
    (∀ d, w.mergedOn = some d → w.accrualDate = d)

/-- 성립일에 지정된 자(주주)에 대한 회생절차(옛 회사정리절차)가 진행 중이다.
[법리 rehab_shareholder] 회생절차개시결정을 받아 절차가 진행되는 동안, 주식에 관한 권리는 관리인에게 전속하므로 채무자는 특별한 사정이
없는 한 과점주주 지위에 있지 않다. 뒤에 절차가 폐지돼도 소급하지 않는다(2025두33121, 88누10961; 채무자회생법 제56조). -/
def UnderRehab (w : World) : Prop :=
  ∃ s, w.rehabStart = some s ∧ s ≤ w.accrualDate ∧ ∀ e, w.rehabEnd = some e → w.accrualDate < e

/-- 제39조의 제2차 납세의무를 진다: 상장법인 제외(본문 괄호)에 걸리지 않고, 법인의 재산으로 충당하여도 부족하며,
각 호의 출자자에 해당한다. [법리] 2차 과점주주에게는 넓히지 않는다(`SecondTier`, 2018두36110).
성립일은 제21조대로 잡고(`AccrualOk`), 회생절차가 진행 중인 채무자는 특별한 사정이 있어야 한다(`UnderRehab`).
법인 재산의 부족, 비상장, 체납 국세가 그 법인 자신의 국세라는 점을 말하는 구절이 없으면 이 술어는 증명되지 않고,
출자자 요건(`Obligor39 w`, 요건 일부)만 증명된다. -/
def Liable39 (w : World) : Prop :=
  ¬ ListedExcluded w ∧ ¬ SecondTier w ∧ w.insufficient ∧ Obligor39 w ∧ AccrualOk w ∧
    (UnderRehab w → w.rehabSpecial)

/-! ## 출자자 책임의 한도: 제39조 제1항 단서 -/

/-- 과점주주의 책임을 소유주식(출자액) 비율로 한정하는 단서가 있는 법이 적용된다. 단서는 법률 제5579호(1999. 1. 1. 시행)가 신설했다.
제5579호 부칙에는 적용례가 없다. [법리] 그런 때에는 제2차 납세의무가 성립한 당시의 법을 적용하고 그 성립 시기는 적어도 주된 납세의무의
납부기한이 지난 뒤다(2003두13083, 2004두3656). 그래서 납부기한이 1998. 12. 31. 이후면 판결문이 어느 법을 인용했는지와 관계없이 그렇다
(원심이 옛 법을 잘못 적용한 사건에서 인용 표기에 기대면 다툰 점을 전제로 받게 된다). 납부기한이 그 전이면 여기서는 말하지 않는다. -/
def CapLaw (w : World) : Prop :=
  19981231 ≤ w.primaryDue ∨ ∃ n, w.lawBefore = some n ∧ 5579 < n

/-- 그 과점주주의 책임은 소유주식 비율에 따른 금액을 한도로 한다: 제2호의 과점주주에게만 단서가 적용된다(무한책임사원은 한도가 없다). -/
def ShareCapped (w : World) : Prop := CapLaw w ∧ Oligo w

/-! ## 사업양수인: 제41조, 시행령 제22조 -/

/-- 고지세액이 사업양수인 책임의 한도(양수한 재산의 가액) 안이다. 한도는 법률 제4672호부터 제41조 제1항이 정한다.
[법리] 그 전의 제41조에는 한도의 문언이 없으나 같은 한도가 있다고 해석한다(95누15704 s7). 사업양수인에 해당하는지는 따로다. -/
def WithinAssets41 (w : World) : Prop := ∃ v t, w.assetValue = some v ∧ w.noticedTax = some t ∧ t ≤ v

/-- 시행령 제22조 각 호(양도인과 특수관계인이거나 조세회피 목적)를 요구한다(대통령령 제29534호, 2019. 2. 12. 시행).
부칙 제3조: 시행 전에 양도·양수된 사업이라도 시행 당시 납부통지를 받지 않았으면 적용한다. -/
def Decree2019 (w : World) : Prop :=
  match w.decreeBefore with
  | some n => 29534 < n
  | none => 20190212 ≤ w.noticeDate

/-- 시행령 제22조에 각 호가 없다(대통령령 제29534호 전). -/
def Decree2019Off (w : World) : Prop :=
  match w.decreeBefore with
  | some n => n ≤ 29534
  | none => w.noticeDate < 20190212

/-- 제41조 제1항의 "대통령령으로 정하는 사업의 양수인"이다(시행령 제22조).
[법리 comprehensive] 포괄적 승계란 사업시설뿐 아니라 영업권, 그 사업에 관한 채권·채무 등 일체의 인적·물적 권리와 의무를 양수하여
양도인과 동일시되는 정도로 법률상 지위를 그대로 승계하는 것이다(82누311, 84누674, 87누36, 2000두4095).
포괄 승계라는 쪽은 평가라서 `comprehensive`를 원자 사실로 풀지 않는다. 아니라는 쪽은 `PartOnly`를 본다. -/
def Transferee (w : World) : Prop :=
  w.comprehensive ∧
    (Decree2019Off w ∨ (Decree2019 w ∧ (w.relatedToTransferor ∨ w.avoidancePurpose)))

/-- 양수한 것이 일부뿐이라고 인정되어 포괄적 승계가 아니다: 인정된 목록에 영업권도 그 사업에 관한 채권·채무도 없다.
[법리 comprehensive] 사업에 관한 모든 권리와 의무의 포괄적 승계란 모든 사업시설뿐 아니라 영업권과 그 사업에 관한 채권·채무 등
일체의 권리와 의무를 양수하는 것이다(82누311, 87누36). 시행령 제22조는 미수금·미지급금만 뺀다. 면허나 시설 등 일부만을 대상으로 한 양수는
들지 않는다(82누292). 채무 가운데 정해진 일부만 떠안은 것(`someDebts`)은 "그 사업에 관한 채무"를 승계한 것이 아니다.
빠진 것이 영업권·채권·채무 가운데 일부뿐인 경우는 여기서 말하지 않는다. -/
def PartOnly (w : World) : Prop :=
  ∃ l, w.takenOnly = some l ∧ Asset.goodwill ∉ l ∧ Asset.claims ∉ l ∧ Asset.debts ∉ l

/-- 그 세액의 납세의무가 양도일 이전에 확정됐다(제41조 제1항, 국세기본법 제22조).
* 신고납세 세목의 신고세액은 신고한 때 확정된다(제22조). [법리 fixed_by_return] 부가가치세 예정신고도 그 신고다(2010두3428).
* 정부가 부과한 세액은 그 부과(납세고지) 때 확정된다(제22조, 시행령 제10조의2). 법인세는 1979년까지 정부가 결정하는 세목이었다.
* [법리 penalty_by_assessment] 납부불성실가산세는 과세관청의 부과처분으로 확정된다(95누15704, 2010두3428).
* [법리 surcharge_automatic] 가산금·중가산금은 납세고지가 정한 납부기한이 지나면 당연히 생기고 확정된다(2010두3428).
  납부기한은 그 본세의 납세고지가 정하므로 고지보다 앞설 수 없다(판결문이 고지일을 적었을 때 견준다).
* 원천징수하는 소득세는 납세의무가 성립하는 때 특별한 절차 없이 확정된다(제22조 제2항 제3호). -/
def FixedBy (w : World) : Prop :=
  match w.taxKind with
  | .selfReturned => ∃ d, w.returnDate = some d ∧ d ≤ w.transferDate
  | .officialAssessed => ∃ d, w.assessDate = some d ∧ d ≤ w.transferDate
  | .penaltyTax => ∃ d, w.assessDate = some d ∧ d ≤ w.transferDate
  | .surcharge => ∃ d, w.dueDate = some d ∧ d < w.transferDate ∧ ∀ a, w.assessDate = some a → a ≤ d
  | .withheld => w.accrualDate ≤ w.transferDate

/-- 그 국세가 사업양수인의 제2차 납세의무가 미치는 시기의 것이다.
* 법률 제4672호 전 제41조("양도인에게 부과되거나 양도인이 납부할 당해 사업에 관한 국세"):
  [법리 already_imposed] 사업의 양도·양수 당시 이미 양도인에게 부과된 국세여야 한다(80누150, 91누8999, 92누10210).
* 법률 제4672호 뒤 제41조 제1항: 양도일 이전에 양도인의 납세의무가 확정된 국세. -/
def Timing41 (w : World) : Prop :=
  (Pre1993 w ∧ ∃ d, w.assessDate = some d ∧ d ≤ w.transferDate) ∨ (Post1993 w ∧ FixedBy w)

/-- 사업양수인 요건과 대상 국세 요건을 갖췄다(양도인 재산의 부족은 빼고). -/
def Scope41 (w : World) : Prop :=
  Transferee w ∧ w.taxOfBusiness ∧ Timing41 w

/-- 제41조 제1항의 요건을 갖췄다. 한도(양수한 재산의 가액)는 액수 문제라 넣지 않는다.
일부만 양수했다고 인정되면(`PartOnly`) 포괄적 승계가 아니어서 책임이 없다. -/
def Liable41 (w : World) : Prop := w.insufficient ∧ Scope41 w ∧ ¬ PartOnly w

/-- 법인이 사업양수인(제41조)으로서 지는 국세에 대하여 그 법인의 출자자로서 다시 제39조의 책임을 진다.
세계의 제41조 사실은 그 법인의 것, 제39조 사실은 지정된 자의 것이다. 제39조의 책임은 "그 법인에게 부과되거나 그 법인이 납부할 국세"에
관한 것이므로 법인이 제41조의 책임을 지지 않으면 그 출자자의 책임도 없다. 법인이 사업양수인으로서 지는 국세도 여기에 든다(92누10210 s11). -/
def LiableVia41 (w : World) : Prop := Liable41 w ∧ Liable39 w

/-! ## 규칙에 관한 일반 정리 -/

/-- 무한책임사원이었으나 성립일 전에 물러났으면 제39조의 출자자가 아니다(과점주주의 지위는 `role`이 무한책임사원이라 없다). -/
theorem not_obligor_of_partner_left (w : World) (hr : w.role = .unlimitedPartner) (d : Date)
    (hl : w.partnerLeft = some d) (hd : d < w.accrualDate) : ¬ Obligor39 w := by
  have ho : ¬ Oligo w := by
    rintro ⟨h, _⟩
    simp [EligibleRole, hr] at h
  intro h
  cases h with
  | unlimited _ _ h => exact absurd (h d hl) (Nat.not_le.mpr hd)
  | pre1993 _ h _ => exact ho h
  | largest1994 _ h _ _ => exact ho h
  | largestShown1994 _ h _ _ => exact ho h
  | control1994 _ h _ => exact ho h
  | exercise1999 _ h _ => exact ho h
  | exerciseShown1999 _ h _ => exact ho h
  | control1999 _ h _ => exact ho h
  | family1999 _ h _ _ => exact ho h
  | exercise2012 _ h _ => exact ho h
  | dominant2021 _ h _ => exact ho h
  | coop2025 _ h _ => rw [hr] at h; cases h

theorem bpSum_le_of_sublist {l₁ l₂ : List Holder} (h : l₁.Sublist l₂) : bpSum l₁ ≤ bpSum l₂ := by
  induction h with
  | slnil => exact Nat.le_refl _
  | cons a _ ih => exact Nat.le_trans ih (Nat.le_add_left _ _)
  | cons₂ a _ ih => exact Nat.add_le_add_left ih _

theorem thresholdMet_mono (w : World) {s t : Nat} (hst : s ≤ t) (h : ThresholdMet w s) : ThresholdMet w t := by
  cases h with
  | inl h => exact Or.inl ⟨h.1, Nat.le_trans h.2 hst⟩
  | inr h => exact Or.inr ⟨h.1, Nat.lt_of_lt_of_le h.2 hst⟩

/-- 본인 한 사람의 보유만으로 기준을 채우면 과점주주 집단의 일원이다. -/
theorem majority_of_self (w : World) (h : Holder) (hm : h ∈ w.holders) (hs : h.rel = .self)
    (hn : h.status = .owned) (ht : ThresholdMet w h.bp) : Majority w := by
  refine ⟨[h], List.singleton_sublist.mpr hm, ⟨h, List.mem_singleton.mpr rfl, hs⟩, ?_, ?_⟩
  · intro x hx
    have hx' : x = h := List.mem_singleton.mp hx
    subst hx'
    exact ⟨Or.inl hn, Or.inl (by rw [hs]; trivial)⟩
  · simpa [bpSum] using ht

/-- 본인이 주주(사원)로 올라 있지 않거나, 자료에 올라 있을 뿐인 형식상 주주이면 과점주주 집단의 일원이 아니다. -/
theorem not_majority_of_no_self (w : World)
    (h : ∀ x, x ∈ w.holders → x.rel = .self → x.status = .registered ∧ w.nominal x) : ¬ Majority w := by
  intro ⟨hs, hsub, ⟨x, hx, hself⟩, hall, _⟩
  have hr := h x (hsub.subset hx) hself
  rcases (hall x hx).1 with ho | hn | ⟨_, ht, _⟩ | ⟨_, ht, _⟩
  · rw [hr.1] at ho; cases ho
  · exact hn.2 hr.2
  · rw [hr.1] at ht; cases ht
  · rw [hr.1] at ht; cases ht

/-- 본인의 보유가 하나도 세어지지 않으면 과점주주 집단의 일원이 아니다. -/
theorem not_majority_of_self_not_counted (w : World)
    (h : ∀ x, x ∈ w.holders → x.rel = .self → ¬ Counts w x) : ¬ Majority w := by
  intro ⟨_, hsub, ⟨x, hx, hself⟩, hall, _⟩
  exact h x (hsub.subset hx) hself (hall x hx)

/-- 등재 경위가 명의 도용이나 차명이면 그 보유는 세지 않는다. -/
theorem not_counts_of_name_only (w : World) (h : Holder) (e : Entry) (hs : h.status = .entered e)
    (hn : NameOnly e) : ¬ Counts w h := by
  rintro ⟨ho | ⟨hr, _⟩ | ⟨e', he, hne, _⟩ | ⟨d, hd, _⟩, _⟩
  · rw [hs] at ho; cases ho
  · rw [hs] at hr; cases hr
  · rw [hs] at he; cases he; exact hne hn
  · rw [hs] at hd; cases hd

/-- 성립일 전에 모두 양도한 보유는 세지 않는다. -/
theorem not_counts_of_sold (w : World) (h : Holder) (d : Date) (hs : h.status = .sold d)
    (hd : d < w.accrualDate) : ¬ Counts w h := by
  rintro ⟨ho | ⟨hr, _⟩ | ⟨e, he, _, _⟩ | ⟨d', hd', hle⟩, _⟩
  · rw [hs] at ho; cases ho
  · rw [hs] at hr; cases hr
  · rw [hs] at he; cases he
  · rw [hs] at hd'; cases hd'; exact absurd hle (Nat.not_le.mpr hd)

/-- 세어지는 보유가 모두 `p`를 채우고, `p`를 채우는 보유의 합계가 기준에 못 미치면 과점주주 집단의 일원이 아니다. -/
theorem not_majority_of_filter (w : World) (p : Holder → Bool) (hp : ∀ h, h ∈ w.holders → Counts w h → p h = true)
    (ht : ¬ ThresholdMet w (bpSum (w.holders.filter p))) : ¬ Majority w := by
  intro ⟨hs, hsub, _, hall, hthr⟩
  have hf : hs.filter p = hs := List.filter_eq_self.mpr (fun a ha => hp a (hsub.subset ha) (hall a ha))
  have hsub' : hs.Sublist (w.holders.filter p) := hf ▸ hsub.filter p
  exact ht (thresholdMet_mono w (bpSum_le_of_sublist hsub') hthr)

/-- 원소 둘이 서로 다르면 그 둘은 어느 한 순서로 부분목록이다. -/
theorem pair_sublist {l : List Holder} {a b : Holder} (ha : a ∈ l) (hb : b ∈ l) (hne : a ≠ b) :
    [a, b].Sublist l ∨ [b, a].Sublist l := by
  obtain ⟨s, t, rfl⟩ := List.append_of_mem ha
  rcases List.mem_append.mp hb with h | h
  · exact Or.inr ((List.singleton_sublist.mpr h).append (List.singleton_sublist.mpr (List.mem_cons_self a t)))
  · rcases List.mem_cons.mp h with h | h
    · exact absurd h.symm hne
    · exact Or.inl (((List.singleton_sublist.mpr h).cons₂ a).trans (List.sublist_append_right s _))

/-- 실제로 소유한 주식만으로 기준을 채우면 과점주주 집단의 일원이다. -/
theorem majority_of_own (w : World) (h : OwnMajority w) : Majority w := by
  obtain ⟨hs, h1, h2, h3, h4⟩ := h
  exact ⟨hs, h1, h2, fun x hx => ⟨Or.inl (h3 x hx).1, Or.inl (h3 x hx).2⟩, h4⟩

/-- 본인과 특수관계인의 보유를 모두 더해도 기준에 못 미치면 과점주주 집단의 일원이 아니다.
`holders`에 든 보유를 관계와 상관없이 모두 더한 값으로 위에서 막는다. -/
theorem not_majority_of_total (w : World) (h : ¬ ThresholdMet w (bpSum w.holders)) : ¬ Majority w := by
  intro ⟨hs, hsub, _, _, ht⟩
  exact h (thresholdMet_mono w (bpSum_le_of_sublist hsub) ht)

/-- 무한책임사원도 아니고 과점주주 집단의 일원도 아니면 제39조의 출자자가 아니다(버전과 무관). -/
theorem not_obligor_of_not_majority (w : World) (hr : w.role ≠ .unlimitedPartner) (hm : ¬ Majority w) :
    ¬ Obligor39 w := by
  intro h
  cases h with
  | unlimited h _ => exact hr h
  | pre1993 _ h _ => exact hm h.2
  | largest1994 _ h _ _ => exact hm h.2
  | largestShown1994 _ h _ _ => exact hm h.2
  | control1994 _ h _ => exact hm h.2
  | exercise1999 _ h _ => exact hm h.2
  | exerciseShown1999 _ h _ => exact hm h.2
  | control1999 _ h _ => exact hm h.2
  | family1999 _ h _ _ => exact hm h.2
  | exercise2012 _ h _ => exact hm h.2
  | dominant2021 _ h _ => exact hm h.2
  | coop2025 _ _ h => exact hm h

/-- 무한책임사원도, 제2호의 주주·유한책임사원도, 제3호의 조합원도 아니면 제39조의 출자자가 아니다. -/
theorem not_obligor_of_role (w : World) (hr : w.role ≠ .unlimitedPartner) (he : ¬ EligibleRole w)
    (hc : ¬ (Y2025 w ∧ w.role = .coopMember)) : ¬ Obligor39 w := by
  intro h
  cases h with
  | unlimited h _ => exact hr h
  | pre1993 _ h _ => exact he h.1
  | largest1994 _ h _ _ => exact he h.1
  | largestShown1994 _ h _ _ => exact he h.1
  | control1994 _ h _ => exact he h.1
  | exercise1999 _ h _ => exact he h.1
  | exerciseShown1999 _ h _ => exact he h.1
  | control1999 _ h _ => exact he h.1
  | family1999 _ h _ _ => exact he h.1
  | exercise2012 _ h _ => exact he h.1
  | dominant2021 _ h _ => exact he h.1
  | coop2025 hy hrole _ => exact hc ⟨hy, hrole⟩

/-- [법리 90누4235] 형식상 등기되어 있을 뿐인 무한책임사원은 제39조의 출자자가 아니다. -/
theorem not_obligor_of_formal_partner (w : World) (hr : w.role = .unlimitedPartner) (hf : w.formalPartner) :
    ¬ Obligor39 w := by
  have he : ¬ EligibleRole w := by simp [EligibleRole, hr]
  intro h
  cases h with
  | unlimited _ h => exact h hf
  | pre1993 _ h _ => exact he h.1
  | largest1994 _ h _ _ => exact he h.1
  | largestShown1994 _ h _ _ => exact he h.1
  | control1994 _ h _ => exact he h.1
  | exercise1999 _ h _ => exact he h.1
  | exerciseShown1999 _ h _ => exact he h.1
  | control1999 _ h _ => exact he h.1
  | family1999 _ h _ _ => exact he h.1
  | exercise2012 _ h _ => exact he h.1
  | dominant2021 _ h _ => exact he h.1
  | coop2025 _ hrole _ => simp [hr] at hrole

/-- 판결문 표기로 법률 제11124호 ~ 제17650호 전 체계임이 정해질 때, 권리를 실질적으로 행사하지 않으면
제39조의 출자자가 아니다. -/
theorem not_obligor_2012_of_not_exercises (w : World) (n : Nat) (hl : w.lawBefore = some n)
    (h1 : 11124 < n) (h2 : n ≤ 17650) (hr : w.role ≠ .unlimitedPartner) (hx : ¬ w.exercises) :
    ¬ Obligor39 w := by
  intro h
  cases h with
  | unlimited h _ => exact hr h
  | pre1993 hv _ _ => simp [Pre1993, hl] at hv; omega
  | largest1994 _ _ _ h => exact hx h
  | largestShown1994 hv _ _ _ => simp [Y1994, hl] at hv; omega
  | control1994 hv _ _ => simp [Y1994, hl] at hv; omega
  | exercise1999 _ _ h => exact hx h
  | exerciseShown1999 hv _ _ => simp [Y1999, hl] at hv; omega
  | control1999 hv _ _ => simp [Y1999, hl] at hv; omega
  | family1999 hv _ _ _ => simp [Y1999, hl] at hv; omega
  | exercise2012 _ _ h => exact hx h
  | dominant2021 hv _ _ => simp [Y2021, hl] at hv; omega
  | coop2025 hv _ _ => simp [Y2025, hl] at hv; omega

/-- 출자자에 해당하지 않으면 제39조의 제2차 납세의무가 없다. -/
theorem not_liable39_of_not_obligor (w : World) (h : ¬ Obligor39 w) : ¬ Liable39 w :=
  fun l => h l.2.2.2.1

/-- 법인의 재산이 부족하지 않으면 제39조의 제2차 납세의무가 없다. -/
theorem not_liable39_of_sufficient (w : World) (h : ¬ w.insufficient) : ¬ Liable39 w :=
  fun l => h l.2.2.1

/-- 상장법인 제외에 걸리면 제39조의 제2차 납세의무가 없다. -/
theorem not_liable39_of_listed (w : World) (h : ListedExcluded w) : ¬ Liable39 w :=
  fun l => l.1 h

/-- 2차 과점주주에게는 제39조의 제2차 납세의무가 없다(2018두36110). -/
theorem not_liable39_of_second_tier (w : World) (h : SecondTier w) : ¬ Liable39 w :=
  fun l => l.2.1 h

/-- 성립일에 채무자인 주주의 회생절차가 진행 중이고 특별한 사정이 없으면 제39조의 제2차 납세의무가 없다(2025두33121, 88누10961). -/
theorem not_liable39_of_rehab (w : World) (h : UnderRehab w) (hs : ¬ w.rehabSpecial) : ¬ Liable39 w :=
  fun l => hs (l.2.2.2.2.2 h)

/-- 일부만 양수했으면 사업양수인의 제2차 납세의무가 없다. -/
theorem not_liable41_of_part_only (w : World) (h : PartOnly w) : ¬ Liable41 w :=
  fun l => l.2.2 h

/-- 포괄적으로 승계하지 않았으면 사업양수인의 제2차 납세의무가 없다. -/
theorem not_liable41_of_not_comprehensive (w : World) (h : ¬ w.comprehensive) : ¬ Liable41 w :=
  fun l => h l.2.1.1.1

/-- 그 사업에 관한 국세가 아니면 사업양수인의 제2차 납세의무가 없다. -/
theorem not_liable41_of_not_business (w : World) (h : ¬ w.taxOfBusiness) : ¬ Liable41 w :=
  fun l => h l.2.1.2.1

/-- 시기 요건을 못 채우면 사업양수인의 제2차 납세의무가 없다. -/
theorem not_liable41_of_not_timing (w : World) (h : ¬ Timing41 w) : ¬ Liable41 w :=
  fun l => h l.2.1.2.2

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  lawBefore := none
  decreeBefore := none
  accrualDate := 20000101
  noticeDate := 20000101
  primaryDue := 20000101
  role := .other
  holders := []
  listing := .unlisted
  kinOfPrincipal := .notKin
  officerPost := false
  taxIsSecondary := false
  transferDate := 20000101
  taxKind := .officialAssessed
  returnDate := none
  assessDate := none
  dueDate := none
  nominal := fun _ => False
  specialRel := fun _ => False
  formalPartner := False
  insufficient := False
  exercises := False
  controlsMgmt := False
  dominant := False
  principalCovered := False
  specialExtension := False
  comprehensive := False
  taxOfBusiness := False
  relatedToTransferor := False
  avoidancePurpose := False

/-! ## 한도 규칙의 반례(2027-01) -/

/- 납부기한이 1998. 12. 30.이면 개정법의 한도가 나오지 않고, 12. 31.이면 납부기한이 지난 때가 시행일(1999. 1. 1.)이다. -/
example : ¬ CapLaw { World.base with primaryDue := 19981230 } := by simp [CapLaw, World.base]
example : CapLaw { World.base with primaryDue := 19981231 } := by simp [CapLaw, World.base]
/- 과점주주 집단이 기준에 못 미치면 `ShareCapped`가 아니다(한도 있는 책임을 진다고 말하지 않는다). -/
example : ¬ ShareCapped { World.base with
    primaryDue := 19990715, role := .shareholder, holders := [{ rel := .self, bp := 3500 }] } := by
  rintro ⟨_, _, h⟩
  exact not_majority_of_total _ (by simp [ThresholdMet, bpSum, World.base]) h
/- 납부기한이 1999년이면 옛 법의 표기가 있어도 개정법이고, 납부기한이 그 전이면 옛 법의 표기에서 한도가 나오지 않는다. -/
example : CapLaw { World.base with lawBefore := some 5579, primaryDue := 19990331 } := by simp [CapLaw]
example : ¬ CapLaw { World.base with lawBefore := some 5579, primaryDue := 19980630 } := by simp [CapLaw]
/- 고지세액이 양수한 재산의 가액을 넘으면 한도 안이 아니다. -/
example : ¬ WithinAssets41 { World.base with assetValue := some 100, noticedTax := some 101 } := by simp [WithinAssets41]


/-! ## 2027-01 강도 점검에서 더한 규칙의 반례 -/

/- 다른 사람이 주금을 냈어도 명의자가 인수·양수한 일이 있거나 그 점이 인정되지 않으면 명의만의 주주라고 하지 않는다. -/
example : ¬ NameOnly { otherFunded := some true } := by simp [NameOnly]
example : ¬ NameOnly { otherFunded := some true, acquired := some true } := by simp [NameOnly]
/- 다른 사람이 올렸더라도 명의자가 알았는지, 승낙했는지가 인정되지 않으면 도용이라고 하지 않는다. 승낙이 없었으면 도용이다. -/
example : ¬ NameOnly { byOther := some true } := by simp [NameOnly]
example : NameOnly { byOther := some true, consented := some false } := by simp [NameOnly]
/- 성립일에 아직 사원이면 물러난 날이 있어도 제1호에 든다. -/
example : Obligor39 { World.base with role := .unlimitedPartner, accrualDate := 19831202, partnerLeft := some 19840101 } :=
  .unlimited rfl id (by simp)
/- 무한책임사원의 출자는 세지 않는다. -/
example (w : World) : ¬ Counts w { rel := .self, bp := 6000, status := .unlimited } := by
  simp [Counts, Traced]
/- 면허와 채무 일부만 떠안았으면 `PartOnly`다. -/
example : PartOnly { World.base with takenOnly := some [.license, .someDebts, .warranty] } := by simp [PartOnly]
/- 성립일 뒤에 양도한 주식은 성립일 현재의 보유로 센다. -/
example : Counts { World.base with accrualDate := 20000101 } { rel := .self, bp := 6000, status := .sold 20000201 } :=
  ⟨Or.inr (Or.inr (Or.inr ⟨_, rfl, by simp⟩)), Or.inl trivial⟩
/- 영업권이나 채무까지 인정된 양수는 `PartOnly`가 아니다. 목록이 인정되지 않았을 때도 그렇다. -/
example : ¬ PartOnly { World.base with takenOnly := some [.facility, .goodwill, .debts] } := by simp [PartOnly]
example : ¬ PartOnly World.base := by simp [PartOnly, World.base]
/- 임원 등기와 급여만으로는 권리를 실질적으로 행사한다고 하지 않는다. -/
example : ¬ ExerciseShown { World.base with acts := [.officer, .paid] } := by simp [ExerciseShown]
/- 회생절차가 성립일 전에 끝났으면 `UnderRehab`이 아니다. -/
example : ¬ UnderRehab { World.base with accrualDate := 20210101, rehabStart := some 20190318, rehabEnd := some 20200311 } := by
  simp [UnderRehab]
/- 기준 주주가 지정된 자의 특수관계인이 아니면 그를 거친 보유는 세지 않는다. -/
example : ¬ PivotOk { World.base with noticeDate := 19770217, holders := [{ rel := .other, bp := 2000 }] }
    { rel := .ofPivot .other (.wifePaternalBlood 2), bp := 1800 } := by
  rintro ⟨p, r, h, _, x, hx, hp, _, ho⟩
  cases h
  rcases ho with ho | ho
  · exact ho
  · exact ho.2

end VJK.NTS.SecondaryLiability

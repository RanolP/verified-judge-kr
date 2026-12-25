import VerifiedJudgeKr.Basic

/-!
# 상속·증여재산의 평가: 시가와 보충적 평가방법 (명제 규칙)

상속세 및 증여세법 제60조, 시행령 제49조(구 상속세법 제9조, 구 상속세법 시행령 제5조).

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/상속세및증여세법/`의 `index.tsv`와
`docs/inh60/rules.json`에 있다. 개정 이력과 부칙 적용례는 `docs/inh60/versions.md`에 정리되어 있다.
각 정의 옆에 조문 번호와 개정 공포번호·적용 시작일을 적는다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 평가기준일, 재산의 종류, 과세관청이 쓴 평가방법, 가액 자료(매매·감정·수용·경매·공매)의
   날짜·금액·감정기관 수·평가심의위원회 심의 여부 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드와 `docs/inh60/rules.json`의 `evaluative` 목록): 가액이 객관적 교환가치를
   적정하게 반영하는지(`sound`), 가격변동이 없는지(`stable`), 다른 재산이 유사한지(`similar`), 보충적 평가방법을
   법령대로 적용했는지(`suppApplied`), 감정이 납부목적에 적합하지 않은지(`unfit`)·원형대로 하지 않은 것인지(`notAsIs`),
   물납재산의 취득자가 상속인 등이나 그 특수관계인인지(`insiderBuyer`).
   판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓸 수 있다.
3. **법령 규칙**(이 파일의 `def`·`inductive`): 조문을 옮긴 명제. 판례 법리에서 온 요건은 `[법리]`로 표시하고
   출처 판결을 `docs/inh60/rules.json`의 `doctrines`에 적는다.

결론은 "과세관청의 평가방법이 적법하다"(`Lawful w`)이다. 판례 파일(`Gift/Valuation/Cases/`)은 `Findings w`와
`Assessments w`에서 `Lawful w`, `¬ Lawful w`, `Excluded w` 또는 요건 하나(`HardToAssess w`, `¬ HardToAssess w`)를 증명한다.
사람 검토 전이다.
-/

namespace VJK.Gift.Valuation

/-! ## 원자 사실의 어휘 -/

/-- 판결문이 적용한 법률. -/
inductive Act
  /-- 구 상속세법(1996. 12. 30. 법률 제5193호로 전문개정되기 전의 법률). -/
  | old
  /-- 상속세 및 증여세법(법률 제5193호 이후). -/
  | ietga
  deriving Repr, DecidableEq

/-- 평가의 원인. 평가기준일은 상속개시일 또는 증여일이다(법 제60조 제1항). -/
inductive Cause
  | inheritance
  | gift
  deriving Repr, DecidableEq

/-- 재산의 종류. -/
inductive Asset
  | land
  | building
  /-- 공동주택가격이 있는 공동주택(시행규칙 제15조 제3항 제1호). -/
  | apartment
  /-- 상장주식, 협회등록법인·코스닥시장상장법인 주식(법 제63조 제1항 제1호 가목, 구 나목). -/
  | listedShare
  /-- 그 밖의 주식·출자지분(비상장주식). -/
  | unlistedShare
  | other
  deriving Repr, DecidableEq

/-- 주식·출자지분이다(법 제63조 제1항 제1호의 재산). -/
def Asset.isShare (a : Asset) : Prop := a = .listedShare ∨ a = .unlistedShare

/-- 가액 자료의 종류(시행령 제49조 제1항 각 호의 "매매등"). -/
inductive Kind
  /-- 제1호: 매매. -/
  | sale
  /-- 제2호: 감정. -/
  | appraisal
  /-- 제3호: 수용(보상가액). -/
  | expropriation
  /-- 제3호: 경매. -/
  | auction
  /-- 제3호: 공매. -/
  | publicSale
  deriving Repr, DecidableEq

/-- 유사한 공동주택인지 가리는 사실(시행규칙 제15조 제3항 제1호 각 목). -/
structure AptMatch where
  -- 가목: 평가대상 주택과 같은 공동주택단지 안에 있다.
  sameComplex : Bool
  -- 나목: 주거전용면적 차이(평가대상 주택 면적에 대한 천분율).
  areaDiffPermille : Nat
  -- 다목: 공동주택가격 차이(평가대상 주택 가격에 대한 천분율).
  priceDiffPermille : Nat
  deriving Repr, DecidableEq

/-- 가액 자료 하나. 판결문이 적은 매매·감정·수용·경매·공매 사실이다.
판결문이 적지 않은 값이 있으면 구조체를 통째로 적지 말고 `∃ e, e ∈ w.used ∧ e.kind = .sale ∧ …`처럼
아는 필드만 말한다(기본값이 있는 필드도 판결문에 구절이 있을 때만 말한다). -/
structure Evidence where
  kind : Kind
  -- 가액(원). 감정이 둘 이상이면 그 평균액.
  amount : Int
  -- 시행령 제49조 제2항 각 호의 날: 매매계약일, 감정가액평가서 작성일, 보상가액·경매가액·공매가액이 결정된 날.
  date : Option Date
  -- 해당 재산 자체에 대한 가액이다(`false`면 다른 재산의 가액).
  own : Bool
  -- 감정의 가격산정기준일(가격시점). 감정이 아니거나 판결문에 없으면 `none`.
  asOf : Option Date := none
  -- 감정한 감정기관의 수.
  appraisers : Nat := 0
  -- 평가심의위원회가 자문·심의를 거쳐 그 가액을 시가에 포함하기로 결정했다(제1항 단서).
  -- 위원회가 그렇게 결정했다는 사실이고, 그 결정이 옳은지는 아니다.
  committee : Bool := false
  -- 상속세·증여세 납부(신고) 목적으로 받은 감정이다. 판결문에 없으면 `none`.
  forFiling : Option Bool := none
  -- 공동주택 비교 사실.
  apt : Option AptMatch := none
  -- 거래·취득한 비상장주식의 액면가액 합계(원). 판결문에 없으면 `none`. (제1호 단서 나목, 제3호 단서 나목)
  lotPar : Option Int := none
  -- 그 법인의 발행주식총액 또는 출자총액(액면가액 합계, 원). 판결문에 없으면 `none`.
  issuedPar : Option Int := none
  -- 평가심의위원회가 심의를 거쳐 그 거래가액에 거래의 관행상 정당한 사유가 있다고 인정했다(제1호 단서 나목 괄호).
  -- 위원회가 그렇게 인정했다는 사실이다.
  lotCleared : Bool := false
  -- 감정을 의뢰한 날. 판결문에 없으면 `none`.
  commissioned : Option Date := none
  -- 감정 대상 부동산의 소득세법 제99조 제1항 제1호 기준시가(원). 판결문에 없으면 `none`.
  stdPrice : Option Int := none
  -- 물납한 재산이다(제3호 단서 가목).
  inKind : Bool := false
  -- 경매·공매 절차 개시 뒤 수의계약으로 취득했다(제3호 단서 다목).
  privateContract : Bool := false
  deriving Repr, DecidableEq

/-- 과세관청이 쓴 평가방법. -/
inductive Method
  /-- 매매등의 가액을 시가로 보아 평가했다(법 제60조 제1항·제2항). -/
  | market
  /-- 보충적 평가방법으로 평가했다(법 제60조 제3항, 제61조~제65조. 구 시행령 제5조 제2항 이하). -/
  | supplementary
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다. -/
structure World where
  -- 조문 버전을 정하는 사실
  -- 판결문이 적용 법률로 적은 것(참조조문·이유의 "구 상속세법", "상속세 및 증여세법"). 표기가 없으면 none.
  act : Option Act
  -- 상속인지 증여인지.
  cause : Cause
  -- 평가기준일(상속개시일 또는 증여일).
  baseDate : Date
  -- 재산가액을 평가(신고·결정)한 날. 판결문에 없으면 none. (대통령령 제25195호 부칙 제12조의 적용 키)
  assessedOn : Option Date
  -- 상속세·증여세 과세표준 신고일. 신고하지 않았으면 none. (시행령 제49조 제4항 괄호)
  filedOn : Option Date
  -- 재산과 평가방법
  asset : Asset
  method : Method
  -- 과세관청이 시가로 본 가액 자료(method = .market일 때).
  used : List Evidence
  -- 판결문이 시가 후보로 든 가액 자료(납세자가 시가라고 주장한 것 포함).
  -- 인정사실에는 e ∈ w.evidence 꼴(그런 자료가 있다)로만 쓴다. "달리 시가로 볼 자료가 없다"는 법원의 판단이므로
  -- 닫힌 목록 등식(w.evidence = […])을 인정사실로 두지 않고, 판단 전제로
  -- `∀ e, e ∈ w.evidence → ¬ (이미 든 자료) → ¬ MarketValue w e` 꼴로 받는다.
  evidence : List Evidence
  -- 평가적 원시 술어
  -- [평가][법리] 그 가액이 일반적이고 정상적인 거래로 형성되었거나 객관적이고 합리적인 방법으로 평가되어
  -- 객관적 교환가치를 적정하게 반영한다(법 제60조 제2항 전단, 시행령 제49조 제1항 제1호 단서 가목).
  sound : Evidence → Prop
  -- [평가] 평가기준일과 그 가액의 날 사이에 가격변동(의 특별한 사정)이 없다(시행령 제49조 제1항 단서, 2000두2976).
  stable : Evidence → Prop
  -- [평가] 다른 재산이 해당 재산과 면적·위치·용도·종목(·기준시가)이 동일하거나 유사하다(시행령 제49조 제4항, 구 제5항).
  similar : Evidence → Prop
  -- [평가] 감정기관 하나의 감정으로 족한 경우다(법 제60조 제5항 괄호). 의뢰일·기준시가를 알 수 없을 때만 쓴다.
  singleAppraiserOk : Evidence → Prop
  -- [평가] 보충적 평가방법을 법령이 정한 대로 적용했다(법 제61조~제65조와 그 시행령의 산식·기준).
  suppApplied : Prop
  -- 비상장주식의 순손익액에 조세특례제한법(2005. 12. 31. 법률 제7839호 개정 전) 제4조·제9조의
  -- 준비금 환입액을 가산해 보충적 평가를 했다.
  reserveAddedBack : Bool
  -- 그 주식 자체에는 질권·양도담보가 없는데, 순자산가액을 산정하면서 구 상속세법 제9조 제4항·
  -- 시행령 제5조의2(담보재산의 평가)를 적용했다.
  netAssetPledgeRule : Bool
  -- [평가] 일정한 조건이 충족될 것을 전제로 평가하는 등 상속세·증여세의 납부목적에 적합하지 않은 감정가액이다
  -- (시행령 제49조 제1항 제2호 단서 가목).
  unfit : Evidence → Prop
  -- [평가] 평가기준일 현재 그 재산의 원형대로 감정하지 않은 감정가액이다(제2호 단서 나목).
  notAsIs : Evidence → Prop
  -- [평가] 그 재산을 경매·공매로 취득한 자가 상속인(2016. 2. 5. 전에는 증여자·수증자 포함) 또는 그 특수관계인이다
  -- (제3호 단서 가목).
  insiderBuyer : Evidence → Prop
  -- 양도 상대방이 법인이다(개인·법인 간 양도).
  toCorporation : Bool
  -- 주권상장법인 주식을 한국거래소에서 양도한 1주당 대가.
  unitPrice : Option Nat
  -- 그 거래일의 1주당 한국거래소 최종시세가액.
  closingPrice : Option Nat
  -- [평가][법리] 그 거래가 건전한 사회통념이나 상관행에 비추어 경제적 합리성이 있다(부당행위계산 부인의 예외).
  reasonableTrade : Prop

/-! ## 조문 버전

법률·시행령 부칙의 일반 적용례는 "시행 후 최초로 상속이 개시되거나 증여하는 분부터"이므로 평가기준일로 가른다.
법률 제5193호 부칙 제13조: 1997. 1. 1. 전에 상속이 개시되거나 증여한 분은 종전 규정(구 상속세법)에 따른다.
판결문에 적용 법률 표기가 있으면 그것으로, 없으면 평가기준일로 고른다. 선고일은 쓰지 않는다. -/

/-- 구 상속세법 제9조, 구 시행령 제5조 체계. -/
def OldLaw (w : World) : Prop :=
  match w.act with
  | some a => a = .old
  | none => w.baseDate < 19970101

/-- 상속세 및 증여세법 제60조, 시행령 제49조 체계. -/
def NewLaw (w : World) : Prop :=
  match w.act with
  | some a => a = .ietga
  | none => 19970101 ≤ w.baseDate

/-- 감정가액의 평가기간 해당 여부를 가격산정기준일과 평가서 작성일 둘 다로 보는 체계가 아직 적용되지 않는다
(대통령령 제25195호 부칙 제12조: 2014. 2. 21. 이후 재산가액을 평가하는 분부터 새 규정).
평가기간 밖 매매등을 "평가기준일 전 2년 이내"로 묶는 개정도 같은 적용례를 따른다. -/
def Rule2014Off (w : World) : Prop :=
  match w.assessedOn with
  | some a => a < 20140221
  | none => False

/-! ## 기간 계산 -/

/-- `d`의 `m`개월 뒤 같은 날(없는 날짜가 나올 수 있으나 대소 비교에는 지장이 없다). -/
def monthsAfter (d : Date) (m : Nat) : Date :=
  ((d / 10000 * 12 + (d / 100 % 100 - 1) + m) / 12) * 10000 +
    ((d / 10000 * 12 + (d / 100 % 100 - 1) + m) % 12 + 1) * 100 + d % 100

/-- `d`의 `m`개월 앞 같은 날. -/
def monthsBefore (d : Date) (m : Nat) : Date :=
  ((d / 10000 * 12 + (d / 100 % 100 - 1) - m) / 12) * 10000 +
    ((d / 10000 * 12 + (d / 100 % 100 - 1) - m) % 12 + 1) * 100 + d % 100

/-- 평가기간의 앞쪽 개월 수(시행령 제49조 제1항). 상속 6개월. 증여 3개월,
대통령령 제29533호(2019. 2. 12. 시행) 이후 증여분은 6개월. -/
def monthsBack (c : Cause) (d : Date) : Nat :=
  match c with
  | .inheritance => 6
  | .gift => if 20190212 ≤ d then 6 else 3

/-- 평가기간의 뒤쪽 개월 수. 상속 6개월, 증여 3개월.
1997~1999년(대통령령 제16660호 전)에는 "신고기간 중"이었고 신고기간이 상속개시일부터 6월, 증여일부터 3월이었다. -/
def monthsFwd (c : Cause) : Nat :=
  match c with
  | .inheritance => 6
  | .gift => 3

/-- 원인 `c`, 평가기준일 `d`일 때 날 `t`가 평가기간 안에 있다. 양 끝의 응당일을 포함한다. -/
def inPeriodOf (c : Cause) (d t : Date) : Bool :=
  decide (monthsBefore d (monthsBack c d) ≤ t ∧ t ≤ monthsAfter d (monthsFwd c))

/-- 날 `t`가 평가기간 안에 있다(시행령 제49조 제1항 본문).
증명 요령: `inPeriod_of`·`not_inPeriod_of`에 원인·평가기준일 사실을 주고 `rfl`로 닫는다
(`simp`로 날짜 산술을 풀면 커널이 깊은 재귀로 실패한다). -/
def InPeriod (w : World) (t : Date) : Prop :=
  inPeriodOf w.cause w.baseDate t = true

/-- 법정결정기한이 속하는 달의 끝(시행령 제78조 제1항: 상속세 신고기한부터 9개월, 증여세 신고기한부터 6개월.
법 제67조·제68조: 신고기한은 상속개시일이 속하는 달의 말일부터 6개월, 증여받은 날이 속하는 달의 말일부터 3개월).
그 달의 어느 날짜보다도 작지 않은 수를 돌려준다. -/
def deadlineOf (c : Cause) (d : Date) : Date :=
  monthsAfter d (match c with
    | .inheritance => 15
    | .gift => 9) / 100 * 100 + 31

/-- 원인 `c`, 평가기준일 `d`일 때 날 `t`가 평가기준일 전 2년 이내(평가기준일 포함)이거나, (2019. 2. 12. 이후 상속·증여분이면)
평가기준일 뒤 법정결정기한까지다. -/
def outWindowOf (c : Cause) (d t : Date) : Bool :=
  decide ((monthsBefore d 24 ≤ t ∧ t ≤ d) ∨ (20190212 ≤ d ∧ d < t ∧ t ≤ deadlineOf c d))

/-- 날 `t`가 시행령 제49조 제1항 단서가 허용하는 평가기간 밖의 기간에 있다.
* 2005. 1. 1.~(대통령령 제18177호 부칙 제1조 단서): 기간 제한 없음.
* 대통령령 제25195호(2014. 2. 21. 이후 평가하는 분): 평가기준일 전 2년 이내.
* 대통령령 제29533호(2019. 2. 12.): 평가기간이 지난 뒤부터 법정결정기한까지도 포함.
평가기간 안의 날은 빼지 않았다. 감정의 가격산정기준일과 평가서 작성일 가운데 하나만 평가기간 안에 있으면
단서가 적용되기 때문이다(2024두54348). 평가기준일 당일도 포함한다. -/
def OutWindow (w : World) (t : Date) : Prop :=
  Rule2014Off w ∨ outWindowOf w.cause w.baseDate t = true

/-- 가액 자료의 날이 `P`를 만족한다(시행령 제49조 제2항 각 호).
매매는 매매계약일, 수용·경매·공매는 가액이 결정된 날, 감정은 감정가액평가서 작성일이고,
대통령령 제25195호 뒤에는 감정의 가격산정기준일도 함께 본다(제2항 제2호).
판단일 규정은 대통령령 제17828호(2003. 1. 1.)로 신설되었다. 그 전 평가기준일에도 같은 날로 읽었다. -/
def DatesIn (w : World) (e : Evidence) (P : Date → Prop) : Prop :=
  (∃ t, e.date = some t ∧ P t) ∧
    (e.kind = .appraisal → Rule2014Off w ∨ ∃ p, e.asOf = some p ∧ P p)

/-! ## 시가: 법 제60조 제1항·제2항, 시행령 제49조 -/

/-- 소득세법 제99조 제1항 제1호의 부동산. -/
def Asset.isRealEstate (a : Asset) : Prop := a = .land ∨ a = .building ∨ a = .apartment

/-- 감정기관이 둘 이상이어야 함이 분명하다. 평가서 작성일이 2018. 4. 1. 전이면 의뢰일도 그 전이다. -/
def TwoAppraisersRequired (w : World) (e : Evidence) : Prop :=
  (∃ d, e.date = some d ∧ d < 20180401) ∨ (∃ c, e.commissioned = some c ∧ c < 20180401) ∨
  ¬ w.asset.isRealEstate ∨ (∃ p, e.stdPrice = some p ∧ 1000000000 < p)

/-- 감정기관 하나로 족함이 분명하다. -/
def OneAppraiserEnough (w : World) (e : Evidence) : Prop :=
  (∃ c, e.commissioned = some c ∧ 20180401 ≤ c) ∧ w.asset.isRealEstate ∧
  ∃ p, e.stdPrice = some p ∧ p ≤ 1000000000

/-- 시행령 제49조 제1항 각 호 본문이 종류별로 요구하는 것.
* 제1호 매매, 제3호 수용·공매: 1997. 1. 1.부터.
* 제3호 경매: 대통령령 제15971호(1999. 1. 1.)부터.
* 제2호 감정: 둘 이상의 감정기관이 평가한 감정가액(의 평균액). 주식은 제외(제15971호, 1999. 1. 1.~).
  1999. 12. 31.까지는 상속세·증여세 납부 외의 목적으로 평가한 감정만(제16660호로 삭제).
  기준시가 10억원 이하 부동산은 감정기관 하나로 족하다(법 제60조 제5항 괄호, 법률 제15224호 부칙 §6: 2018. 4. 1. 이후
  감정 의뢰분, 영 제49조 제6항). -/
def KindOk (w : World) (e : Evidence) : Prop :=
  match e.kind with
  | .sale | .expropriation | .publicSale => True
  | .auction => 19990101 ≤ w.baseDate
  | .appraisal => (2 ≤ e.appraisers ∨ (e.appraisers = 1 ∧
        (OneAppraiserEnough w e ∨ (¬ TwoAppraisersRequired w e ∧ w.singleAppraiserOk e)))) ∧ (w.baseDate < 19990101 ∨ ¬ w.asset.isShare) ∧
      (20000101 ≤ w.baseDate ∨ e.forFiling = some false)

/-- 평가기준일 현재의 가액이다: 감정의 가격산정기준일이 평가기준일이거나, 가격변동이 없다(`stable`, 판단 전제).
[법리] 평가기준일과 다른 날의 매매가액을 시가로 보려면 그 사이에 가격변동이 없어야 한다(97누10765, 2000두2976).
[법리] 소급감정이어도 시가로 볼 수 있다(2004두2356, 2004두1834, 2010두8751). -/
def Stable (w : World) (e : Evidence) : Prop :=
  (e.kind = .appraisal ∧ e.asOf = some w.baseDate) ∨ w.stable e

/-- 다른 재산이 유사 재산이다(시행령 제49조 제4항, 구 제5항).
시행규칙 제15조 제3항(2017. 3. 10. 신설, 그 뒤 상속·증여분): 공동주택가격이 있는 공동주택은 같은 단지,
주거전용면적 차이 5% 이내, 공동주택가격 차이 5% 이내. 그 밖의 재산은 판단 전제(`similar`).
해당 주택이 둘 이상이면 공동주택가격 차이가 가장 작은 주택이라는 단서(2019. 3. 20.)는 옮기지 않았다. -/
def Similar (w : World) (e : Evidence) : Prop :=
  (20170310 ≤ w.baseDate ∧ w.asset = .apartment ∧
    ∃ a, e.apt = some a ∧ a.sameComplex = true ∧ a.areaDiffPermille ≤ 50 ∧ a.priceDiffPermille ≤ 50) ∨
  ((w.baseDate < 20170310 ∨ w.asset ≠ .apartment) ∧ w.similar e)

/-- 유사 재산 가액의 기간(시행령 제49조 제4항 괄호, 대통령령 제22579호: 2011. 1. 1.~).
신고한 경우에는 신고일까지의 가액만 쓴다. -/
def FiledOk (w : World) (t : Date) : Prop :=
  w.baseDate < 20110101 ∨
    (match w.filedOn with
     | some f => t ≤ f
     | none => True)

/-- `e`의 가액이 평가기준일 현재의 시가다(본문 요건). 단서의 제외 사유는 `ExcludedValue`에 따로 둔다.

모든 생성자는 `w.sound e`를 요구한다.
[법리] 시가는 일반적이고 정상적인 거래로 형성된 객관적 교환가격이고, 거래 실례가 있어도 그 가액이
객관적 교환가치를 적정하게 반영하지 않으면 시가가 아니다(2003두5723, 2007두23200, 97누10765). -/
inductive MarketValue (w : World) : Evidence → Prop
  /-- 법 제60조 제2항 전단(구 상속세법 시행령 제5조 제1항): 통상 성립된다고 인정되는 가액.
  [법리] 시행령 제49조 제1항 각 호는 시가로 볼 수 있는 대표적인 경우의 예시다. 객관적이고 합리적인 방법으로
  평가한 가액(공신력 있는 감정기관의 감정가액)도 시가다(2000두5098, 2007두23200, 2013두13723, 93누2025). -/
  | general (e : Evidence) : e.own = true → w.sound e → Stable w e → MarketValue w e
  /-- 시행령 제49조 제1항 본문: 평가기간 안의 매매등으로 확인되는 가액. -/
  | decree (e : Evidence) : NewLaw w → e.own = true → KindOk w e → DatesIn w e (InPeriod w) →
      w.sound e → MarketValue w e
  /-- 시행령 제49조 제1항 단서(2005. 1. 1.~): 평가기간 밖의 매매등도 가격변동의 특별한 사정이 없다고 보아
  평가심의위원회의 자문(2016. 2. 5.부터 심의)을 거치면 포함시킬 수 있다.
  [법리] 가격변동의 특별한 사정이 없다는 요건은 평가기준일부터 가격산정기준일·감정가액평가서 작성일까지의
  기간에 대해 충족되어야 한다(2024두61780, 2024두31963). -/
  | outOfPeriod (e : Evidence) : NewLaw w → 20050101 ≤ w.baseDate → e.own = true → KindOk w e →
      DatesIn w e (OutWindow w) → w.stable e → e.committee = true → w.sound e → MarketValue w e
  /-- 시행령 제49조 제4항(구 제5항, 대통령령 제18177호: 2004. 1. 1.~): 유사 재산의 평가기간 안 매매등 가액.
  구 제5항에 기간 문언이 없던 2004~2010년에도 제1항의 평가기간으로 읽었다. -/
  | similar (e : Evidence) : NewLaw w → 20040101 ≤ w.baseDate → e.own = false → Similar w e →
      KindOk w e → DatesIn w e (fun t => InPeriod w t ∧ FiledOk w t) → w.sound e → MarketValue w e
  /-- 시행령 제49조 제4항과 제1항 단서(2005. 1. 1.~): 유사 재산의 평가기간 밖 매매등 가액도 제1항 단서의 요건을
  갖추면 "같은 항 각 호의 어느 하나에 해당하는 가액"이다. 2011. 1. 1.부터는 과세표준을 신고한 경우 신고일까지의
  평가기간 안 가액만 쓰므로(제4항 괄호), 신고하지 않은 경우에만 열린다. -/
  | similarOut (e : Evidence) : NewLaw w → 20050101 ≤ w.baseDate → e.own = false → Similar w e →
      KindOk w e → DatesIn w e (OutWindow w) → (w.baseDate < 20110101 ∨ w.filedOn = none) →
      w.stable e → e.committee = true → w.sound e → MarketValue w e

/-- 거래·취득한 비상장주식의 액면가액 합계가 발행주식총액(액면가액 합계)의 100분의 1과 3억원 가운데 적은 금액에
못 미친다(시행령 제49조 제1항 제1호 단서 나목, 제3호 단서 나목). 두 금액 모두에 못 미쳐야 한다. -/
def SmallLot (e : Evidence) : Prop :=
  ∃ p t, e.lotPar = some p ∧ e.issuedPar = some t ∧ p * 100 < t ∧ p < 300000000

/-- 시행령 제49조 제1항 각 호 단서, 제2항 단서가 시가에서 빼는 가액이다.
* 제1호 단서 나목(대통령령 제23591호: 2012. 2. 2.~): 소액 비상장주식의 매매. 평가심의위원회 심의로 정당한 사유를
  인정받은 것은 빼지 않는다.
* 제2호 단서 가목·나목(제16660호: 2000. 1. 1.~): 납부목적에 적합하지 않은 감정가액(`unfit`, 판단 전제),
  원형대로 감정하지 않은 감정가액(`notAsIs`, 판단 전제). 가목의 "일정한 조건이 충족될 것을 전제로 평가하는 등"은
  제17039호(2001. 1. 1.)가 덧붙인 예시다.
* 제3호 단서 가목(제18177호: 2004. 1. 1.~ 공매, 제19333호: 2006. 2. 9.~ 경매 포함): 물납재산을 상속인 등이나
  그 특수관계인이 취득한 가액(`insiderBuyer`, 판단 전제).
* 제3호 단서 나·다목(제19333호: 2006. 2. 9.~): 소액 비상장주식의 경매·공매, 수의계약 취득.
  부칙의 적용 키는 취득일인데 평가기준일로 근사했다.
* 제2항 단서(제22579호: 2011. 1. 1.~): 해당 재산의 매매등 가액이 있으면 유사 재산의 가액을 쓰지 않는다.
제1호 단서 가목(특수관계인과의 거래 등으로 객관적으로 부당한 가액)은 `w.sound`의 부정으로 다룬다.
제3호 단서 라목(제30391호: 2020. 2. 11.~, 최대주주등의 비상장주식)은 옮기지 않았다. -/
def ExcludedValue (w : World) (e : Evidence) : Prop :=
  NewLaw w ∧
  ((e.kind = .sale ∧ w.asset = .unlistedShare ∧ SmallLot e ∧ e.lotCleared = false ∧ 20120202 ≤ w.baseDate) ∨
   (e.kind = .appraisal ∧ w.unfit e ∧ 20000101 ≤ w.baseDate) ∨
   (e.kind = .appraisal ∧ w.notAsIs e ∧ 20000101 ≤ w.baseDate) ∨
   (e.kind = .publicSale ∧ e.inKind = true ∧ w.insiderBuyer e ∧ 20040101 ≤ w.baseDate) ∨
   (e.kind = .auction ∧ e.inKind = true ∧ w.insiderBuyer e ∧ 20060209 ≤ w.baseDate) ∨
   ((e.kind = .auction ∨ e.kind = .publicSale) ∧
     ((w.asset = .unlistedShare ∧ SmallLot e) ∨ e.privateContract = true) ∧ 20060209 ≤ w.baseDate) ∨
   (e.own = false ∧ 20110101 ≤ w.baseDate ∧ ∃ o, o ∈ w.evidence ∧ o.own = true ∧ MarketValue w o))

/-! ## 보충적 평가: 법 제60조 제1항 후단·제3항 -/

/-- 시가를 산정하기 어려운 경우다(법 제60조 제3항, 구 시행령 제5조 제1항): 시가 후보 가운데 시가인 것이 없다. -/
def HardToAssess (w : World) : Prop :=
  ∀ e, e ∈ w.evidence → ¬ MarketValue w e

/-- 법 제60조 제1항 후단: 상장주식(협회등록·코스닥상장 주식 포함)은 법 제63조 제1항 제1호 가목(구 나목)의
평가액을 시가로 본다. 법 제63조 제2항에 해당하는 주식을 빼는 괄호는 옮기지 않았다. -/
def DeemedMarket (w : World) : Prop :=
  NewLaw w ∧ w.asset = .listedShare

/-! ## 결론 -/

/-- 과세관청의 평가방법이 적법하다(본문 요건).
* 시가로 평가했으면 과세관청이 쓴 가액이 모두 시가여야 한다(법 제60조 제1항·제2항).
  법 제63조 제1항 제1호 가목의 평가액을 시가로 보는 재산(상장주식)이면 매매등의 가액으로 평가할 수 없다(제1항 후단).
* 보충적 평가방법으로 평가했으면 시가를 산정하기 어려운 경우이거나(제3항) 그 평가액을 시가로 보는 재산이어야 하고
  (제1항 후단), 보충적 평가방법을 법령대로 적용했어야 한다.
  [법리] 보충적 평가방법은 시가를 산정하기 어려운 경우에 한하여 쓸 수 있다(2003두5723, 2000두406).

단서(`Excluded`)는 여기에 넣지 않는다. 단서가 없다는 것은 판결문에 문장이 없는 한 전제할 수 없기 때문이다.
법원이 평가를 적법하다고 한 쟁점은 `Lawful w`를, 본문 요건이 빠져 위법하다고 한 쟁점은 `¬ Lawful w`를,
단서로 위법하다고 한 쟁점은 `Excluded w`를 증명한다. -/
def Lawful (w : World) : Prop :=
  match w.method with
  | .market => ¬ DeemedMarket w ∧ w.used ≠ [] ∧ ∀ e, e ∈ w.used → MarketValue w e
  | .supplementary => (HardToAssess w ∨ DeemedMarket w) ∧ w.suppApplied

/-- 과세관청이 시가로 본 가액이 단서의 제외 사유에 해당한다. -/
def Excluded (w : World) : Prop :=
  w.method = .market ∧ ∃ e, e ∈ w.used ∧ ExcludedValue w e

/-- 보충적 평가를 법리에 어긋나게 했다. `Excluded`처럼 위법 사유이므로 `Lawful`에는 넣지 않는다.
* [법리] 조특법 제4조·제9조의 준비금 환입액은 가공의 익금이어서 순손익액에 가산할 수 없다(2011두22280).
* [법리] 구 상속세법 제9조 제4항·시행령 제5조의2는 주식 자체가 담보로 제공된 경우에만 적용하고,
  순자산가액을 산정할 때에는 적용하지 않는다(94누4783, 95누5301). -/
def Misapplied (w : World) : Prop :=
  w.method = .supplementary ∧
    ((w.asset = .unlistedShare ∧ w.reserveAddedBack = true) ∨ (OldLaw w ∧ w.netAssetPledgeRule = true))

/-- 개인이 법인에 상장주식을 법인세법상 시가(거래일 최종시세가액)로 양도해 소득세법의 부당행위계산 부인을
적용하지 않는 경우(소득세법 시행령 제167조 제6항 본문, 법인세법 시행령 제89조 제1항).
* 최종시세가액을 시가로 보는 문언(대통령령 제19891호, 2007. 2. 28.)은 시행 후 최초로 거래하는 분부터 적용한다
  (같은 영 부칙 제18조 제1항). 그래서 거래일(`baseDate`)이 그날 이후여야 한다.
* 제167조 제6항(대통령령 제18173호)은 2004. 1. 1. 시행 후 신고기한이 도래하는 분부터 적용한다(부칙 제18조).
  위 날짜 조건을 만족하면 충족된다.
단서(부정한 방법)는 적용 배제를 좁힐 뿐이어서 옮기지 않았다. -/
def CorpPriceExempt (w : World) : Prop :=
  w.toCorporation = true ∧ 20070228 ≤ w.baseDate ∧ ∃ p, w.unitPrice = some p ∧ w.closingPrice = some p

/-! ## 규칙에 관한 일반 정리 -/

/-- `P`가 `Q`를 함의하면 `DatesIn`도 그렇다. -/
theorem DatesIn.mono {w : World} {e : Evidence} {P Q : Date → Prop} (h : ∀ t, P t → Q t)
    (d : DatesIn w e P) : DatesIn w e Q := by
  obtain ⟨⟨t, ht, hp⟩, ha⟩ := d
  refine ⟨⟨t, ht, h t hp⟩, fun hk => ?_⟩
  cases ha hk with
  | inl h14 => exact Or.inl h14
  | inr hx =>
    obtain ⟨p, hp1, hp2⟩ := hx
    exact Or.inr ⟨p, hp1, h p hp2⟩

/-- 원인과 평가기준일을 알면 평가기간 해당 여부는 계산으로 정해진다(`h`는 `rfl`). -/
theorem inPeriod_of {w : World} {t : Date} {c : Cause} {d : Date} (hc : w.cause = c) (hd : w.baseDate = d)
    (h : inPeriodOf c d t = true) : InPeriod w t := by
  unfold InPeriod
  rw [hc, hd]
  exact h

/-- 원인과 평가기준일을 알면 평가기간 밖이라는 것도 계산으로 정해진다(`h`는 `rfl`). -/
theorem not_inPeriod_of {w : World} {t : Date} {c : Cause} {d : Date} (hc : w.cause = c) (hd : w.baseDate = d)
    (h : inPeriodOf c d t = false) : ¬ InPeriod w t := by
  unfold InPeriod
  rw [hc, hd, h]
  exact Bool.false_ne_true

/-- 가액 자료의 날이 평가기간 밖이면 `DatesIn w e (InPeriod w)`가 아니다. -/
theorem not_datesIn_of {w : World} {e : Evidence} {t : Date} (hd : e.date = some t) (hn : ¬ InPeriod w t) :
    ¬ DatesIn w e (InPeriod w) := by
  intro h
  obtain ⟨⟨t', ht, hp⟩, _⟩ := h
  rw [hd] at ht
  cases ht
  exact hn hp

/-- 구법 체계와 신법 체계는 함께 성립하지 않는다. -/
theorem not_old_and_new (w : World) (ho : OldLaw w) (hn : NewLaw w) : False := by
  unfold OldLaw at ho
  unfold NewLaw at hn
  cases h : w.act with
  | none => simp only [h] at ho hn; exact absurd ho (Nat.not_lt.mpr hn)
  | some a => simp only [h] at ho hn; rw [ho] at hn; cases hn

/-- 객관적 교환가치를 반영하지 않는 가액은 시가가 아니다. -/
theorem not_market_of_not_sound {w : World} {e : Evidence} (h : ¬ w.sound e) : ¬ MarketValue w e := by
  intro m
  cases m with
  | general _ hs _ => exact h hs
  | decree _ _ _ _ hs => exact h hs
  | outOfPeriod _ _ _ _ _ _ _ hs => exact h hs
  | similar _ _ _ _ _ _ hs => exact h hs
  | similarOut _ _ _ _ _ _ _ _ _ hs => exact h hs

/-- 해당 재산의 가액이 평가기간 밖이고 평가기준일 현재의 가액이라고 볼 수 없으면 시가가 아니다. -/
theorem not_market_of_unstable {w : World} {e : Evidence} (ho : e.own = true) (hs : ¬ Stable w e)
    (hp : ¬ DatesIn w e (InPeriod w)) : ¬ MarketValue w e := by
  intro m
  cases m with
  | general _ _ h => exact hs h
  | decree _ _ _ h _ => exact hp h
  | outOfPeriod _ _ _ _ _ h _ _ => exact hs (Or.inr h)
  | similar _ _ h _ _ _ _ => rw [ho] at h; cases h
  | similarOut _ _ h _ _ _ _ _ _ _ => rw [ho] at h; cases h

/-- 구법 체계에서는 평가기준일 현재의 가액이라고 볼 수 없는 가액은 시가가 아니다. -/
theorem not_market_old_of_unstable {w : World} {e : Evidence} (ho : OldLaw w) (hs : ¬ Stable w e) :
    ¬ MarketValue w e := by
  intro m
  cases m with
  | general _ _ h => exact hs h
  | decree hn _ _ _ _ => exact not_old_and_new w ho hn
  | outOfPeriod hn _ _ _ _ _ _ _ => exact not_old_and_new w ho hn
  | similar hn _ _ _ _ _ _ => exact not_old_and_new w ho hn
  | similarOut hn _ _ _ _ _ _ _ _ _ => exact not_old_and_new w ho hn

/-- 시가 후보가 모두 객관적 교환가치를 반영하지 않으면 시가를 산정하기 어려운 경우다. -/
theorem hard_of_all_unsound {w : World} (h : ∀ e, e ∈ w.evidence → ¬ w.sound e) : HardToAssess w :=
  fun e he => not_market_of_not_sound (h e he)

/-- 시가 후보가 하나라도 시가이면 시가를 산정하기 어려운 경우가 아니다. -/
theorem not_hard_of_market {w : World} {e : Evidence} (he : e ∈ w.evidence) (hm : MarketValue w e) :
    ¬ HardToAssess w :=
  fun h => h e he hm

/-- 시가가 있고 그 평가액을 시가로 보는 재산도 아니면 보충적 평가는 적법하지 않다. -/
theorem not_lawful_supp_of_market {w : World} (hm : w.method = .supplementary) (hh : ¬ HardToAssess w)
    (hd : ¬ DeemedMarket w) : ¬ Lawful w := by
  intro h
  simp only [Lawful, hm] at h
  cases h.1 with
  | inl a => exact hh a
  | inr a => exact hd a

/-- 보충적 평가방법을 법령대로 적용하지 않았으면 보충적 평가는 적법하지 않다. -/
theorem not_lawful_supp_of_misapplied {w : World} (hm : w.method = .supplementary) (hs : ¬ w.suppApplied) :
    ¬ Lawful w := by
  intro h
  simp only [Lawful, hm] at h
  exact hs h.2

/-- 과세관청이 시가로 본 가액 가운데 시가가 아닌 것이 있으면 그 평가는 적법하지 않다. -/
theorem not_lawful_market_of_not_market {w : World} {e : Evidence} (hm : w.method = .market)
    (he : e ∈ w.used) (hn : ¬ MarketValue w e) : ¬ Lawful w := by
  intro h
  simp only [Lawful, hm] at h
  exact hn (h.2.2 e he)

/-- 그 평가액을 시가로 보는 재산(상장주식)을 매매등의 가액으로 평가했으면 그 평가는 적법하지 않다. -/
theorem not_lawful_market_of_deemed {w : World} (hm : w.method = .market) (hd : DeemedMarket w) :
    ¬ Lawful w := by
  intro h
  simp only [Lawful, hm] at h
  exact h.1 hd

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  act := none
  cause := .inheritance
  baseDate := 20000101
  assessedOn := none
  filedOn := none
  asset := .other
  method := .supplementary
  used := []
  evidence := []
  sound := fun _ => False
  stable := fun _ => False
  similar := fun _ => False
  singleAppraiserOk := fun _ => False
  suppApplied := False
  reserveAddedBack := false
  netAssetPledgeRule := false
  unfit := fun _ => False
  notAsIs := fun _ => False
  insiderBuyer := fun _ => False
  toCorporation := false
  unitPrice := none
  closingPrice := none
  reasonableTrade := False

end VJK.Gift.Valuation

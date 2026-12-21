import VerifiedJudgeKr.Basic

/-!
# 취득세 과세표준 (지방세법 제10조~제10조의6·시행령 제18조, 구 지방세법 제111조·구 시행령 제82조의2·제82조의3)

조문 원문은 `data/statutes/지방세법/법률/제10조`~`제10조의6`, `제111조`, `제4조`,
`data/statutes/지방세법/시행령/제18조`, `제82조의2`, `제82조의3`, `제80조의2`, `제2조`. 버전표는 `docs/acq10/versions.md`.

규칙이 답하는 질문은 둘이다(`Facts.kind`).

* `method`: 처분(또는 다투어지는 신고)이 과세표준으로 삼은 가액의 **종류**(사실상의 취득가격, 신고가액, 시가표준액, 시가인정액,
  과점주주 장부가액, 연부금액)가 취득일 당시 조문이 정한 것과 같은가.
* `scope`: 사실상의 취득가격에 어떤 **비용**을 넣은(뺀) 것이 조문과 맞는가.

기준일 `date`는 취득일(취득시기)이다. 버전 경계:
1964. 1. 1.(제5항 신설), 1966. 8. 3., 1973. 4. 1., 1989. 1. 1.(제6항 신설), 1992. 1. 1., 1996. 1. 1.(제6항 삭제),
2006. 1. 1.(부동산거래신고·검증), 2020. 1. 1.(통보·조사로 확인된 금액), 2023. 1. 1.(제10조의2~제10조의6 체계).

결론은 `lawful`, `unlawful`, `undetermined`. 납세의무 성립(사실상 취득, 과점주주 해당 여부)은 `VJK.LocalTax.Acquisition`이 다룬다.
-/

namespace VJK.LocalTax.AcqBase

inductive Kind | method | scope
  deriving Repr, DecidableEq

/-- 취득 유형. `exchange`는 1973. 4. 1.~1991. 12. 31. 사이 제5항 괄호가 교환을 따로 뺐기 때문에 둔다(그 밖에는 유상취득). -/
inductive AcqType | onerous | exchange | gratuitous | inheritance | original | deemedShareholder | deemedChange
  deriving Repr, DecidableEq

/-- 처분이 과세표준으로 삼은 가액의 종류. `nonActual`은 '사실상의 취득가격이 아닌 가액'이라는 점만 드러난 경우. -/
inductive Basis | actual | reported | standard | appraisal | corpBookTotal | installmentAmount | nonActual
  deriving Repr, DecidableEq

/-- 사실상의 취득가격을 뒷받침하는 자료·취득 경위. -/
inductive Proof
  | state | importGoods | auction | judgment | settlement | corpBooks | certifiedContract
  | transactionReport | taxNoticeOrInvestigation | otherEvidence | noProof
  deriving Repr, DecidableEq

inductive PriceYear | current | prior
  deriving Repr, DecidableEq

/-- 시행령이 이름을 들어 넣거나 뺀 비용 항목. -/
inductive Item
  | constructionInterest | lateFeeInstallmentInterest | brokerage | mandatoryCharge | debtAssumed | bondLoss
  | attachedFixture | landscape | advertisingSales | utilityShare | relocationCompensation | vat | discount | other
  deriving Repr, DecidableEq

/-- 판결이 인정한 그 비용과 과세물건의 관계. -/
inductive Relation | object | attached | necessary | otherObject | sale | unclear
  deriving Repr, DecidableEq

structure Facts where
  /-- 취득일(YYYYMMDD). 판결이 '구 법(… 개정되기 전의 것)'을 밝혔으면 그 개정 시행일 전날, 취득일도 없으면 선고일. -/
  date : Nat
  kind : Kind
  acqType : Option AcqType := none
  /-- 취득자가 법인인가. -/
  corp : Option Bool := none
  /-- 연부취득인가. -/
  installment : Option Bool := none
  -- method
  basis : Option Basis := none
  proof : Option Proof := none
  /-- 부동산거래신고서를 냈는가(2006. 1. 1.~2022. 12. 31. 제5항 제5호). -/
  reportFiled : Option Bool := none
  /-- 거래신고가액이 부동산거래가격 검증체계로 검증되었는가. -/
  reportVerified : Option Bool := none
  /-- 시가감정·정산 없이 가액 차이만 합의한 단순교환인가. -/
  simpleExchange : Option Bool := none
  /-- 소득세법 제101조 제1항·법인세법 제52조 제1항의 거래(부당행위계산)로 인한 취득인가. -/
  unfair : Option Bool := none
  /-- 사실상취득가격을 확인할 수 없거나 시가인정액을 산정하기 어려운가(2023. 1. 1.~). -/
  unverifiable : Option Bool := none
  reported : Option Nat := none
  standard : Option Nat := none
  actual : Option Nat := none
  /-- 취득일 현재 그 해 개별공시지가(개별·공동주택가격)가 결정·공시되어 있었는가. -/
  noticedAtAcq : Option Bool := none
  /-- 처분이 쓴 공시가격의 연도. -/
  priceYear : Option PriceYear := none
  -- scope
  item : Option Item := none
  relation : Option Relation := none
  /-- 그 비용의 지급원인이 취득시기 이전에 발생·확정되었는가. -/
  beforeAcq : Option Bool := none
  /-- 처분(신고)이 그 비용을 과세표준에 넣었는가. -/
  included : Option Bool := none
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def toVerdict : Option Bool → Verdict
  | some true => .lawful
  | some false => .unlawful
  | none => .undetermined

def isTrue (x : Option Bool) : Bool := x == some true
def notFalse (x : Option Bool) : Bool := x != some false

/-! ## method: 2022. 12. 31.까지 (구 제111조 제2항·제5항·제6항, 2011~2022년 제10조 제2항·제5항·제7항) -/

/-- 제5항 괄호가 빼는 취득. 문언: 1973. 4. 1.부터 증여·기부 그 밖의 무상취득, 1973. 4. 1.~1991. 12. 31. 교환,
2006. 1. 1.부터 부당행위계산 거래. `calibrated`: 무상취득은 사실상의 취득가액이 없으므로 시기와 무관하게 뺀다
(98두19193 합병, 2002두240 증여). -/
def excluded (calibrated : Bool) (f : Facts) : Bool :=
  let gratuitous := f.acqType == some .gratuitous || f.acqType == some .inheritance
  (gratuitous && (calibrated || f.date ≥ 19730401))
  || (f.acqType == some .exchange && f.date ≥ 19730401 && f.date < 19920101)
  || (isTrue f.unfair && f.date ≥ 20060101)

/-- 자료별로 사실상의 취득가격을 쓸 수 있는가(제5항 각 호, 제6항).
* 국가 등으로부터 취득·수입·공매: 1964. 1. 1.~
* 판결문: 1966. 8. 3.~, 법인장부: 1973. 4. 1.~ (1966. 8. 3.~1973. 3. 31.은 '법인의 취득' 자체가 사유)
  `calibrated`: 판결문·법인장부로 입증되는 가격이 '사실상의 취득가격'이어야 하고, 시가감정·정산 없는 단순교환은
  사실상의 취득가격을 확인할 수 없다(2013두11680).
* 화해·포기·인낙 등에 의한 판결문은 제외(구 시행령 제82조의2 제1항 제1호, 2001두5521).
* 공정증서·검인계약서 등: 1966. 8. 3.~1995. 12. 31.(1989년부터는 제6항)
* 부동산거래신고+검증: 2006. 1. 1.~. 문언은 '검증이 이루어진 취득'이면 사실상의 취득가격에 의한다고만 한다.
  `calibrated`: 검증된 신고가액 자체만 해당하고, 과세관청이 실지조사·통보로 밝힌 다른 가격은 아니다(2008두17783).
  2020. 1. 1.부터는 통보·조사로 확인된 금액이 더 크면 그 금액(제10조 제7항 신설).
* 그 밖의 계약서·조사 자료: 해당 없음(제5항은 제한적·한정적 요건, 2005두11128). -/
def proofOk (calibrated : Bool) (f : Facts) (p : Proof) : Bool :=
  let reportOk := f.date ≥ 20060101 && isTrue f.reportFiled && notFalse f.reportVerified
  match p with
  | .state | .importGoods | .auction => f.date ≥ 19640101
  | .judgment => f.date ≥ 19660803 && !(calibrated && isTrue f.simpleExchange)
  | .corpBooks =>
      (f.date ≥ 19730401 || (f.date ≥ 19660803 && isTrue f.corp)) && !(calibrated && isTrue f.simpleExchange)
  | .certifiedContract => f.date ≥ 19660803 && f.date < 19960101
  | .transactionReport => reportOk
  | .taxNoticeOrInvestigation => reportOk && (!calibrated || f.date ≥ 20200101)
  | .otherEvidence => !calibrated && reportOk
  | .settlement | .noProof => false

/-- 사실상의 취득가격을 과세표준으로 해야 하는 취득인가. 자료가 판결문에 없으면 `none`. -/
def gate (calibrated : Bool) (f : Facts) : Option Bool :=
  if excluded calibrated f then some false
  else if f.date ≥ 19660803 && f.date < 19730401 && isTrue f.corp then some true
  else match f.proof with
    | none => none
    | some p => some (proofOk calibrated f p)

def lt? (a b : Option Nat) : Bool :=
  match a, b with
  | some x, some y => decide (x < y)
  | _, _ => false

/-- 제2항: 신고가액, 다만 신고가 없거나 시가표준액에 미달하면 시가표준액. 제5항에 해당하면 사실상의 취득가격.
제6항(1989~1995): 증서로 입증되는 취득가격이 시가표준액에 미달하면 시가표준액. 시가(감정가액)는 기준이 아니다(2001두5316). -/
def oldBasisOk (calibrated : Bool) (f : Facts) (b : Basis) : Option Bool :=
  let g := gate calibrated f
  match b with
  | .actual =>
      if f.proof == some .certifiedContract && f.date ≥ 19890101 && lt? f.actual f.standard then some false else g
  | .reported => some (g != some true && !lt? f.reported f.standard)
  | .standard => some (g != some true && !lt? f.standard f.reported)
  | .nonActual => some (g != some true)
  | .appraisal | .corpBookTotal | .installmentAmount => some false

/-! ## method: 2023. 1. 1.부터 (제10조의2~제10조의6, 법률 제18655호 부칙 제1조 제1호) -/

def newBasisOk (f : Facts) (b : Basis) : Option Bool :=
  match f.acqType with
  | none => none
  -- 제10조의2 제2항 제1호: 상속은 시가표준액
  | some .inheritance => some (b == .standard)
  -- 제10조의2 제1항·제2항: 시가인정액. 시가표준액 1억원 이하(시행령 제14조의2)면 둘 중 납세자가 정하는 가액,
  -- 시가인정액을 산정하기 어려우면 시가표준액.
  | some .gratuitous =>
      match b with
      | .appraisal => some true
      | .standard =>
          if isTrue f.unverifiable then some true
          else match f.standard with
            | some s => some (decide (s ≤ 100000000))
            | none => none
      | _ => some false
  -- 제10조의3: 사실상취득가격. 특수관계인 간 부당행위계산이면 시가인정액으로 결정할 수 있다.
  | some .onerous | some .exchange =>
      some (b == .actual || (isTrue f.unfair && (b == .appraisal || (isTrue f.unverifiable && b == .standard))))
  -- 제10조의4: 사실상취득가격. 법인이 아닌 자가 건축하여 확인할 수 없으면 시가표준액.
  | some .original =>
      if f.corp == some false && isTrue f.unverifiable then some (b == .standard) else some (b == .actual)
  -- 제10조의6 제1항·제2항: 변경으로 증가한 가액에 해당하는 사실상취득가격, 확인할 수 없으면 시가표준액 기준.
  | some .deemedChange => if isTrue f.unverifiable then some (b == .standard) else some (b == .actual)
  | some .deemedShareholder => some (b == .corpBookTotal)

/-- 시가표준액의 연도(구 시행령 제80조의2 제1항, 현행 시행령 제2조): 취득일 현재 공시된 가격.
그 해 가격이 아직 결정·공시되지 않았으면 직전 연도 가격(2001두5316: 납부기한 안에 공시되어도 같다). -/
def yearOk (f : Facts) : Bool :=
  match f.priceYear, f.noticedAtAcq with
  | some .current, some false => false
  | some .prior, some true => false
  | _, _ => true

/-- 연부취득은 연부금액(제10조 단서, 구 제111조 제1항 단서), 과점주주 간주취득은 법인 장부상 총가액에 지분을 곱한 금액
(제10조의6 제4항, 구 제111조 제4항; 취득의제 당시 장부가액 2007두11399). -/
def methodOk (calibrated : Bool) (f : Facts) : Option Bool :=
  match f.basis with
  | none => none
  | some b =>
      let r :=
        if isTrue f.installment then some (b == .installmentAmount)
        else if f.acqType == some .deemedShareholder then some (b == .corpBookTotal)
        else if f.date ≥ 20230101 then newBasisOk f b
        else oldBasisOk calibrated f b
      and2 r (some (yearOk f))

/-! ## scope: 사실상의 취득가격에 들어가는 비용 (구 시행령 제82조의3 제1항, 2010년 제82조의2, 2011년~ 제18조) -/

/-- 시행령이 이름을 들어 정한 항목. 해당 시기 문언이 없으면 `none`(관계로 판단). -/
def itemRule (f : Facts) (i : Item) : Option Bool :=
  let nonCorp := f.corp == some false
  match i with
  -- 부가가치세 제외: 1994. 1. 1.~ 법인 아닌 자, 1995. 8. 21.~ 전부
  | .vat => if f.date ≥ 19950821 || (f.date ≥ 19940101 && nonCorp) then some false else none
  -- 할인액 제외: 1985. 8. 26.~
  | .discount => if f.date ≥ 19850826 then some false else none
  -- 연체료·할부이자: 법인 아닌 자는 1994. 1. 1.~ 제외, 그 밖에는 1995. 8. 21.~ 포함
  | .lateFeeInstallmentInterest =>
      if f.date ≥ 19940101 && nonCorp then some false else if f.date ≥ 19950821 then some true else none
  -- 건설자금이자: 1992. 1. 1.~ 포함, 2023. 1. 1.~ 법인 아닌 자는 제외
  | .constructionInterest =>
      if f.date ≥ 20230101 && nonCorp then some false else if f.date ≥ 19920101 then some true else none
  -- 소개수수료·중개보수: 1992. 1. 1.~ 포함, 2019. 1. 1.~ 법인 아닌 자는 제외
  | .brokerage =>
      if f.date ≥ 20190101 && nonCorp then some false else if f.date ≥ 19920101 then some true else none
  -- 2010. 1. 1.~ 포함: 의무적 부담금, 취득자 조건 부담액·채무인수액
  | .mandatoryCharge | .debtAssumed => if f.date ≥ 20100101 then some true else none
  -- 2011. 5. 30.~ 포함: 국민주택채권 매각차손
  | .bondLoss => if f.date ≥ 20110530 then some true else none
  -- 2020. 1. 1.~ 포함: 붙박이 설비·시설 설치비, 정원·부속시설물 조성·설치비
  | .attachedFixture | .landscape => if f.date ≥ 20200101 then some true else none
  -- 2010. 1. 1.~ 제외: 판매비용, 이용자 분담금, 별개 권리에 관한 보상 성격 비용
  | .advertisingSales | .utilityShare | .relocationCompensation => if f.date ≥ 20100101 then some false else none
  | .other => none

/-- 문언("해당 물건을 취득하기 위하여 거래 상대방 또는 제3자에게 지급하였거나 지급하여야 할 일체의 비용", 직접·간접비용).
* 물건 자체의 대가·공사비, 부합·부수 시설물 설치비(2012두1600), 취득에 필요불가결한 준비·수반행위와 취득절차 비용
  (2009두5343, 2013두5517)은 포함.
* 분양·판매를 위한 비용은 취득을 위한 비용이 아니므로 제외(2009두12150, 2009두22034).
* 취득 대상이 아닌 별개의 물건·권리에 관한 비용: `literal`은 취득 과정에서 지급한 '일체의 비용'으로 보아 포함.
  `calibrated`는 당해 물건 자체의 가격이라 볼 수 없으므로 제외
  (2000두7018 국가 귀속 호안·부두 공사비, 2000두6404 건축물 밖 조경·조형물, 2007두15643 임시역사, 법리 2009두12150).
* 용역의 내용이 심리되지 않았으면 판단 유보(2009두22034 컨설팅 용역비). -/
def relationRule (calibrated : Bool) : Relation → Option Bool
  | .object | .attached | .necessary => some true
  | .sale => some false
  | .otherObject => some (!calibrated)
  | .unclear => none

/-- 그 비용이 사실상의 취득가격에 들어가는가. 취득시기 이후에 지급원인이 생긴 비용은 들어가지 않는다. -/
def costIncluded (calibrated : Bool) (f : Facts) : Option Bool :=
  if f.beforeAcq == some false then some false
  else match f.item.bind (itemRule f) with
    | some r => some r
    | none => f.relation.bind (relationRule calibrated)

def scopeOk (calibrated : Bool) (f : Facts) : Option Bool :=
  match costIncluded calibrated f, f.included with
  | some c, some d => some (c == d)
  | _, _ => none

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  match f.kind with
  | .method => toVerdict (methodOk calibrated f)
  | .scope => toVerdict (scopeOk calibrated f)

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.LocalTax.AcqBase

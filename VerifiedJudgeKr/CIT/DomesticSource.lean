import VerifiedJudgeKr.Basic

/-!
# 외국법인·비거주자의 국내원천소득 (법인세법 제93조, 소득세법 제119조, 구 법인세법 제55조, 구 소득세법 제134조)

조문 원문은 `data/statutes/법인세법/법률/제93조/`·`제55조/`, `data/statutes/소득세법/법률/제119조/`·`제134조/`,
버전표는 `docs/cit93/versions.md`(같은 번호가 다른 조문이던 시기 포함).

규칙이 답하는 질문: 외국법인·비거주자가 얻은 소득을 과세관청이 든 소득 구분(호)의 국내원천소득으로 보아
그 납세의무자에게 과세(원천징수 포함)할 수 있는가. 세 부분의 논리곱이다.

1. `sourceOk`: 그 호의 요건(지급자·자산 소재·사용지·수치 요건 등). 기준일은 소득 지급일·양도일.
2. `treatyOk`: 조세조약이 그 과세를 막지 않는가.
3. `taxpayerOk`: 처분이 납세의무자로 삼은 자(단체 자체인지 그 구성원인지)와 세목(법인세·소득세)이 맞는가.

원천징수의무자가 누구인지, 세액·소득금액 계산은 다루지 않는다(`docs/pit127` 등).
결론은 `lawful`, `unlawful`, `undetermined`. 판결이 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
다만 `calibrated`는 아래에 적은 곳에서 `none`을 판단 유보로 둔다.
-/

namespace VJK.CIT.DomesticSource

/-- 과세관청이 든 소득 구분. 호 번호는 시기에 따라 다르다(`docs/cit93/versions.md` §3). -/
inductive Category
  | interest | dividend | realEstate | lease | business | service | employment
  | realEstateGain | royalty | securitiesGain | other
  deriving Repr, DecidableEq

/-- 사용료의 대상. `patent`: 특허권·실용신안권·상표권·디자인권처럼 행사에 등록이 필요한 권리,
`copyright`: 저작권 등 그 밖의 가목 자산·권리, `knowhow`: 나목 정보·노하우,
`equipment`: 산업상·상업상·과학상의 기계·설비·장치·용구(2003. 12. 31.까지 사용료 다목). -/
inductive RoyaltyKind | patent | copyright | knowhow | equipment
  deriving Repr, DecidableEq

/-- 기타소득의 목. `penalty`: 국내에서 지급하는 위약금·배상금, `benefit`: 국내에서 하는 사업·용역·국내 자산과
관련하여 제공받은 경제적 이익(포괄 목), `misc`: 그 밖의 목. -/
inductive OtherKind | penalty | benefit | misc
  deriving Repr, DecidableEq

inductive TaxKind | corporate | income
  deriving Repr, DecidableEq

/-- 처분이 납세의무자로 삼은 자: 외국 단체(펀드 등) 자체 / 그 단체의 구성원(출자자·투자자). -/
inductive Assessed | entity | members
  deriving Repr, DecidableEq

structure Facts where
  /-- 소득 지급일·양도일(YYYYMMDD). 없으면 판결이 적은 구법 개정 공포일 전날, 그것도 없으면 선고일. -/
  date : Nat
  category : Option Category := none
  /-- 처분의 세목. -/
  taxKind : Option TaxKind := none
  /-- 내국법인·거주자·국내사업장 등 국내로부터(국내에서) 지급되었는가. -/
  domesticPayer : Option Bool := none
  /-- 소득을 낳은 자산이 국내에 있는가(주식·유가증권은 내국법인 발행). -/
  domesticAsset : Option Bool := none
  /-- 인적용역·근로·사업이 국내에서 제공·수행되었는가. -/
  performedInKorea : Option Bool := none
  /-- 국외에서 제공한 인적용역이 조세조약에 따라 국내 발생으로 간주되는가(2017. 1. 1. 이후 제공분). -/
  treatyDeemsDomestic : Option Bool := none
  /-- 이자: 지급금이 금전 대차(자금 차입)의 대가인가. -/
  loanInterest : Option Bool := none
  royaltyKind : Option RoyaltyKind := none
  /-- 사용료: 권리·정보·자산이 국내에서 사용되었는가(특허권 등은 국내 제조·판매 등에 사실상 사용). -/
  usedInKorea : Option Bool := none
  /-- 사용료(`patent`): 그 권리가 국내에 등록되어 있는가. -/
  registeredInKorea : Option Bool := none
  /-- 사용료(`knowhow`): 제공된 것이 비공개 기술정보인가(범용 상용품·공개된 특허기술이면 false). -/
  secretKnowhow : Option Bool := none
  /-- 사용료(`equipment`): 장치 등을 임대하여 지급자가 사용하게 한 것인가(외국법인이 장치를 운용하며 용역을 제공한 것이면 false). -/
  equipmentLease : Option Bool := none
  /-- 사용료: 적용되는 조세조약이 사용지를 기준으로 사용료의 원천을 정하는가(한미 조세협약 등). -/
  treatyUseBased : Option Bool := none
  /-- 부동산등양도소득: 양도 대상이 주식·출자지분인가. -/
  shareTransfer : Option Bool := none
  /-- 부동산주식: 양도일이 속하는 사업연도 개시일 현재 발행법인 자산총액 중 부동산 등 가액 비율(%). -/
  realEstatePct : Option Nat := none
  /-- 부동산주식: 증권시장 상장 주식인가. -/
  listed : Option Bool := none
  /-- 유가증권양도소득: 합병에 따라 피합병법인 보유 주식이 합병법인으로 이전된 것인가. -/
  byMerger : Option Bool := none
  /-- 유가증권양도소득: 국내사업장 없는 외국법인이 증권시장을 통하여 양도하였는가. -/
  viaMarket : Option Bool := none
  /-- 유가증권양도소득: 양도자와 특수관계인이 양도 연도와 직전 5년 중 보유한 최고 지분율(%). -/
  ownershipPct : Option Nat := none
  otherKind : Option OtherKind := none
  /-- 기타소득(`penalty`): 재산권 계약의 위약·해약으로 받는 배상으로서 본래 계약 내용이 되는 지급 자체에 대한 손해를 넘는가. -/
  exceedsLoss : Option Bool := none
  /-- 기타소득(`benefit`): 소득을 얻은 외국법인·비거주자 자신이 국내에서 하는 사업·용역·보유 자산과 관련된 이익인가. -/
  recipientBusiness : Option Bool := none
  /-- 기타소득(`benefit`): 지급자 등 다른 자가 국내에서 하는 사업과 관련된 이익인가. -/
  payerBusiness : Option Bool := none
  /-- 소득의 명의상 수취인에게 그 거주지국과의 조세조약을 적용하면 이 과세(추가 징수분 포함)가 허용되지 않는가. -/
  treatyBars : Option Bool := none
  /-- 명의상 수취인이 그 소득을 지배·관리할 능력이 없고 조세회피 목적으로 세운 명목상 회사인가. -/
  conduit : Option Bool := none
  /-- 과세관청이 실질귀속자로 본 자를 기준으로 조세조약을 적용해도 이 과세가 허용되지 않는가. -/
  ownerTreatyBars : Option Bool := none
  assessed : Option Assessed := none
  /-- 그 외국 단체가 구성원에게 이익을 분배하는 영리단체인가. -/
  distributes : Option Bool := none
  /-- 그 외국 단체가 설립지 법령과 단체의 실질에 비추어 구성원과 독립된 권리·의무의 귀속주체(외국법인)인가. -/
  entitySeparate : Option Bool := none
  /-- 국외투자기구(2020. 1. 1. 이후): 조세조약상 설립지국에서 납세의무를 지고 조약 혜택 요건을 갖추었는가(법인세법 제93조의2①1). -/
  vehicleTreatyLiable : Option Bool := none
  /-- 국외투자기구: 조세조약에서 그 소득의 수익적 소유자로 취급되고 조약 혜택 요건을 갖추었는가(제93조의2①2). -/
  vehicleTreatyOwner : Option Bool := none
  /-- 국외투자기구: 기구가 자기 투자자를 입증하였는가(제93조의2①3의 반대). -/
  investorsProven : Option Bool := none
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def or2 : Option Bool → Option Bool → Option Bool
  | some true, _ => some true
  | _, some true => some true
  | some false, some false => some false
  | _, _ => none

def not1 : Option Bool → Option Bool
  | some b => some (!b)
  | none => none

def toVerdict : Option Bool → Verdict
  | some true => .lawful
  | some false => .unlawful
  | none => .undetermined

def given (x : Option Bool) : Option Bool := some (x.getD true)
def givenNot (x : Option Bool) : Option Bool := some (!(x.getD false))

/-- 수치 요건: 값이 있으면 `n` 이상인지 계산하고, 없으면 다툼 없는 것으로 본다. -/
def atLeast (n : Nat) : Option Nat → Option Bool
  | some p => some (decide (p ≥ n))
  | none => some true

/-! ## 1. 호별 요건 -/

/-- 사용료: 사용지·지급지 요건(문언).
- 1988. 12. 31.까지: "국내에서 사용되는" 자산·정보의 대가만(구 법인세법 제55조①9, 법률 제4020호 전).
- 1989. 1. 1.부터: 국내에서 사용하거나 대가를 국내에서 지급.
- 1997. 1. 1.부터(법률 제5192호 단서): 조세조약이 사용지를 기준으로 원천을 정하면 국외 사용분은 국내 지급이어도 제외.
- 2009. 1. 1. 이후 발생분(법률 제9267호 후문), 2020. 1. 1. 이후 지급분(법률 제16833호 제8호 다목·제10호 차목):
  국내 미등록 특허권 등도 국내 제조·판매 등에 사실상 사용되면 국내 사용. 문언 규칙에서는 `usedInKorea`가 그 사실상 사용이다. -/
def royaltyPlaceLiteral (f : Facts) : Option Bool :=
  if f.date < 19890101 then given f.usedInKorea
  else if f.date ≥ 19970101 && f.treatyUseBased == some true then given f.usedInKorea
  else match f.usedInKorea, f.domesticPayer with
    | some false, some false => some false
    | _, _ => some true

/-- 사용료: 사용지·지급지 요건(판례 반영). 국내에 등록되지 않은 특허권 등(`registeredInKorea = false`)에 대하여
- 사용지 기준 조세조약이 적용되면, 특허권은 등록국 안에서만 효력이 있으므로 국내 '사용'의 대가가 될 수 없다.
  2008. 12. 26. 신설된 후문(국내 제조·판매에 사용되면 국내 사용 간주)이 있어도 국제조세조정에 관한 법률 제28조에 따라
  조약이 우선한다(대법원 2007. 9. 7. 선고 2005두8641, 2014. 11. 27. 선고 2012두18356, 2014. 12. 11. 선고 2013두9670).
  2012두18356이 조약 우선의 근거로 든 국제조세조정에 관한 법률 제28조는 2018. 12. 31. 삭제되었으므로
  (법률 제16099호), 이 차이는 2018. 12. 31.까지의 지급분에만 둔다. 그 뒤는 보정용 판례가 없어 문언대로 둔다.
- 사용지 기준 조약이 없고 후문 전(2008. 12. 31.까지)이면 '국내 사용'은 없고(2005두8641) 국내 지급 여부만 남는다.
그 밖에는 문언과 같다. -/
def royaltyPlaceCalibrated (f : Facts) : Option Bool :=
  if f.royaltyKind == some .patent && f.registeredInKorea == some false then
    if f.treatyUseBased == some true && f.date < 20190101 then some false
    else if f.date < 19890101 then some false
    else if f.date < 20090101 then given f.domesticPayer
    else royaltyPlaceLiteral f
  else royaltyPlaceLiteral f

/-- 사용료: 대상 자산·정보 요건.
- `equipment`: 2003. 12. 31.까지 사용료 다목(법률 제7005호로 삭제, 2004. 1. 1. 이후 임대분은 선박등임대소득),
  2013. 1. 1. 이후 지급분은 조약이 사용료로 구분하면 다시 사용료(법률 제17652호 부칙 제12조). 그 사이는 사용료가 아니다.
  `calibrated`: 장치 등을 임대하여 사용하게 한 것이어야 하고, 외국법인이 장치를 운용하며 제공한 용역의 대가는
  사용료가 아니다(대법원 2008. 1. 18. 선고 2005두16475).
- `knowhow`: `calibrated`는 비공개 기술정보의 대가여야 한다. 범용 상용 소프트웨어 구입(대법원 2000. 1. 21. 선고 97누11065),
  등록되면서 공개된 특허기술(2005두8641)은 아니다. `literal`은 '지식·경험에 관한 정보'라는 문언대로 따지지 않는다. -/
def royaltyObject (calibrated : Bool) (f : Facts) : Option Bool :=
  match f.royaltyKind with
  | some .equipment =>
    and2 (some (decide (f.date < 20040101 ∨ f.date ≥ 20130101)))
      (if calibrated then given f.equipmentLease else some true)
  | some .knowhow => if calibrated then given f.secretKnowhow else some true
  | _ => some true

def royaltyOk (calibrated : Bool) (f : Facts) : Option Bool :=
  and2 (royaltyObject calibrated f)
    (if calibrated then royaltyPlaceCalibrated f else royaltyPlaceLiteral f)

/-- 부동산등양도소득. 주식·출자지분이면 '부동산주식'이어야 한다: 발행법인 자산총액 중 부동산 등 비율 50% 이상이고 비상장
(1999. 1. 1.~ 구 시행령 제132조⑩, 2009. 1. 1. 이후 양도분은 법 제93조 제7호 나목. 상장 부동산주식은 유가증권양도소득).
이 요건은 소득세법 시행령 제158조①1의 지분·양도비율 요건과 따로 정한 것으로 유효하다
(대법원 2012. 4. 26. 선고 2010두11948, 2012. 10. 11. 선고 2010두20164). 문언과 같아 두 규칙이 같다.
1998. 12. 31.까지의 기타자산 요건(소득세법 시행령)은 옮기지 않았다. -/
def realEstateGainOk (f : Facts) : Option Bool :=
  if f.shareTransfer == some true then
    if f.date ≥ 19990101 then
      and2 (given f.domesticAsset) (and2 (atLeast 50 f.realEstatePct) (givenNot f.listed))
    else given f.domesticAsset
  else given f.domesticAsset

/-- 유가증권양도소득: 내국법인 발행 주식 등의 양도.
- '양도': `literal`은 매매·교환 같은 유상 이전만 보고 합병에 따른 포괄승계는 양도가 아니라고 본다.
  `calibrated`는 외국법인 간 합병으로 피합병법인이 보유하던 내국법인 주식이 합병법인으로 이전되는 것도 양도로 본다
  (대법원 2013. 11. 28. 선고 2010두7208).
- 시행령 제132조⑧2 단서: 국내사업장 없는 외국법인이 증권시장을 통하여 양도하고, 양도 연도와 직전 5년 동안 계속
  지분 25% 미만이면 제외. 시장 양도인데 지분율을 모르면 판단 유보. -/
def securitiesGainOk (calibrated : Bool) (f : Facts) : Option Bool :=
  let transfer : Option Bool := if calibrated then some true else givenNot f.byMerger
  let market : Option Bool :=
    match f.viaMarket, f.ownershipPct with
    | some true, some p => some (decide (p ≥ 25))
    | some true, none => none
    | _, _ => some true
  and2 (given f.domesticAsset) (and2 transfer market)

/-- 기타소득.
- `penalty`: 국내에서 지급 ∧ 본래 계약 내용이 되는 지급 자체에 대한 손해를 넘는 배상(시행령 문언.
  대법원 2010. 4. 29. 선고 2007두19447은 기대이익에 대한 배상을 여기에 넣었다).
- `benefit`: `literal`은 누구의 것이든 국내에서 하는 사업과 관련된 이익이면 된다고 읽는다.
  `calibrated`는 소득을 얻은 외국법인 자신이 국내에서 하는 사업과 관련되어야 한다
  ('국내에서 행하는 사업'의 주체는 외국법인, 대법원 2005. 4. 29. 선고 2004두2059). -/
def otherOk (calibrated : Bool) (f : Facts) : Option Bool :=
  match f.otherKind with
  | some .penalty => and2 (given f.domesticPayer) (given f.exceedsLoss)
  | some .benefit =>
    if calibrated then given f.recipientBusiness
    else match f.recipientBusiness, f.payerBusiness with
      | some false, some false => some false
      | some false, none => some false
      | _, _ => some true
  | _ => given f.domesticPayer

def sourceOk (calibrated : Bool) (f : Facts) : Option Bool :=
  match f.category with
  | none => some true
  | some .interest => and2 (given f.loanInterest) (given f.domesticPayer)
  | some .dividend => given f.domesticPayer
  | some .realEstate => given f.domesticAsset
  | some .lease => given f.domesticPayer
  | some .business => given f.performedInKorea
  | some .service =>
    if f.date ≥ 20170101 && f.treatyDeemsDomestic == some true then some true
    else given f.performedInKorea
  | some .employment => given f.performedInKorea
  | some .realEstateGain => realEstateGainOk f
  | some .royalty => royaltyOk calibrated f
  | some .securitiesGain => securitiesGainOk calibrated f
  | some .other => otherOk calibrated f

/-! ## 2. 조세조약 -/

/-- 조세조약이 과세를 막지 않는가.
`literal`: 조약 문언을 소득의 명의상 수취인에게 그대로 적용한다.
`calibrated`: 실질과세 원칙(국세기본법 제14조①)은 조세조약의 해석·적용에도 적용되므로, 명의상 수취인이 명목상
회사이면 실질귀속자를 기준으로 조약을 적용한다(대법원 2012. 4. 26. 선고 2010두11948, 2012. 10. 25. 선고 2010두25466). -/
def treatyOk (calibrated : Bool) (f : Facts) : Option Bool :=
  if calibrated && f.conduit == some true then givenNot f.ownerTreatyBars
  else givenNot f.treatyBars

/-! ## 3. 납세의무자와 세목 -/

/-- 2020. 1. 1. 이후: 국외투자기구가 실질귀속자인가(법인세법 제93조의2①). 원칙은 투자자가 실질귀속자이고,
기구가 제1호(법인 아닌 단체는 제외)·제2호에 해당하거나 투자자를 입증하지 못하면 기구가 실질귀속자다. -/
def vehicleIsOwner (f : Facts) : Bool :=
  (f.vehicleTreatyLiable == some true && f.entitySeparate != some false)
    || f.vehicleTreatyOwner == some true || f.investorsProven == some false

/-- 외국 단체(펀드)를 통한 소득의 납세의무자.
2019. 12. 31.까지(판례 법리, 대법원 2012. 1. 27. 선고 2010두5950, 2013. 7. 11. 선고 2011두4411·2011두7311):
- 단체가 구성원과 독립된 권리·의무의 귀속주체이면 외국법인으로서 단체에 법인세를 과세한다.
- 외국법인이 아니면 구성원에게 그 지위에 따라 소득세나 법인세를 과세한다. 이익을 분배하는 영리단체 자체를
  1비거주자로 보아 소득세를 과세할 수는 없다(2010두5950).
- 구성원을 납세의무자로 삼은 처분은 단체가 외국법인인지 가려지지 않았으면 판단 유보(2011두4411, 2011두7311).
`literal`: 외국법인 여부를 판결의 판단대로 받되, 가려지지 않았으면 다툼 없는 것으로 보고, 법인 아닌 단체는
이익 분배 여부와 무관하게 1비거주자로 본다(구 소득세법 제1조③ 문언).
2020. 1. 1. 이후는 두 규칙 모두 법인세법 제93조의2. -/
def taxpayerOk (calibrated : Bool) (f : Facts) : Option Bool :=
  match f.assessed with
  | none => some true
  | some .entity =>
    if f.date ≥ 20200101 then some (vehicleIsOwner f)
    else match f.taxKind with
      | some .income =>
        if calibrated && f.distributes.getD true then some false else givenNot f.entitySeparate
      | _ => given f.entitySeparate
  | some .members =>
    if f.date ≥ 20200101 then some (!vehicleIsOwner f)
    else if calibrated then not1 f.entitySeparate else givenNot f.entitySeparate

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  toVerdict (and2 (sourceOk calibrated f) (and2 (treatyOk calibrated f) (taxpayerOk calibrated f)))

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.CIT.DomesticSource

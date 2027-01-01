import VerifiedJudgeKr.Basic

/-!
# 임대주택 분양전환: 옛 임대주택법 제15조·제16조·제19조·제21조, 공공주택 특별법 제49조의4·제50조의2·제50조의3 (명제 규칙)

조문 원문은 싣지 않는다. 참조는 `docs/rent21/rules.json`과 `docs/rent21/versions.md`에 있다.
**옛 임대주택법(2015. 12. 29. 전)의 조문 파일은 legalize-kr에 없다.** 옛 조문은 판결문이 옮겨 적은 문장으로만 확인했고,
확인하지 못한 부분은 `unseen…` 필드로 남겨 규칙이 그 부분을 "없다"고 단정하지 않게 했다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 날짜, 금액, 입주 경로, 주택 소유, 거주, 동의처럼 판결문의 인정사실이 직접 말하는 것.
   판결문에 없으면 `none`이다. `some false`는 법원이 "그렇지 않다"고 인정한 것이다.
2. **평가적 원시 술어**(`World`의 `Prop` 필드, `rules.json`의 `evaluative`): `Assessments`에만 쓸 수 있다.
3. **규칙**(이 파일의 `def`): 조문을 옮긴 명제. 판례 법리는 `[법리]`로 표시하고 출처를 `rules.json`의 `doctrines`에 적는다.

모든 부정 결론(`¬ …`)은 `some false`·`some true`로 인정된 사실에서만 나온다. `none`은 어느 쪽 결론도 주지 않는다
(이것은 판례 파일의 정리에 관한 말이다. 구체 모델에서는 `¬ DutyException` 같은 부정이 `none`에서도 참일 수 있다. 판례 파일의 정리는 모든 `w`에 대한 것이므로, 적지 않은 필드는 어떤 값이든 될 수 있다).
사람 검토 전이다.

## 다루지 않는 것

주택임대차 대항력(lease3), 상가임대차, 제한물권 설정 금지와 부기등기(옛 제18조), 임대료 상한(옛 제20조),
분양전환승인 처분의 절차, 경매, 하자담보, 증명책임, 신의칙, 형벌.
2027-01에 더한 것(택지비·건축비 항목의 기준, 임대사업자 등록과 소유권 취득, 승인의 심사 대상, 선착순 공급의 절차)은
"가격 산정의 항목별 기준"과 "승인·공급 절차와 약정" 절에 있다. 이 절들은 기준이 무엇인지만 말하고 금액을 셈하지 않는다.
-/

namespace VJK.Civil.RentalConversion

/-! ## 원자 사실의 어휘 -/

/-- 분양전환을 규율하는 법(판). -/
inductive Law
  /-- 임대주택법 제15조(1994. 4. 1. 시행 법률 제4629호): "무주택세대주"인 임차인. -/
  | act1994
  /-- 임대주택법 제15조 제1항 각 호(2005. 7. 13. 시행 법률 제7598호): "무주택자"인 임차인. -/
  | act2005
  /-- 임대주택법 제21조(2008. 6. 22. 시행 법률 제8966호). 승인제, 6개월 불응 뒤 제3자 매각. -/
  | act2008
  /-- 공공주택 특별법 제50조의3(2015. 12. 29. 시행 법률 제13498호)과 시행령 제55조. -/
  | pub2015
  /-- 공공주택 특별법 제50조의3(2021. 3. 23. 시행 법률 제17734호). -/
  | pub2021
  deriving Repr, DecidableEq

/-- 적용 법을 정하는 근거(사실). 한 쟁점에 하나만 적는다. -/
inductive Basis
  /-- 판결문이 다툼 없이 적용한 조문. **적용 법이 다투어진 쟁점에는 쓸 수 없다**(그러면 순환이다). -/
  | cited (L : Law)
  /-- 판단의 기준이 되는 날: 자격은 분양전환 시기가 도래한 날, 가격은 분양전환이 이루어진 날. 아래 두 사정이 있으면 이것을 쓰지 않는다. -/
  | dated (d : Date)
  /-- 법률 제8966호 시행(2008. 6. 22.) 당시 이미 분양전환계획서를 냈거나 허가를 신청한 임대사업자의 분양전환이다(부칙 제3조 본문).
  냈다는 사실만 말한다. 시행 뒤 6개월 안에 취소했는지(단서)는 `planWithdrawn`에 따로 둔다.
  2021. 3. 23.까지 완료되지 않았으면 `.pending2021`이 먼저다. -/
  | planFiled
  /-- 법률 제17734호 제50조의3 시행(2021. 3. 23.) 뒤에 판단하는데 그때까지 그 주택의 분양전환이 완료되지 않았다. -/
  | pending2021
  /-- 분양전환이 아닌 매각(다른 임대사업자에게 한 매각 등)의 계약일. 그런 매각에는 분양전환의 경과규정(부칙 제3조, 법률 제17734호 부칙
  제6조)이 걸리지 않으므로 `.dated`와 따로 둔다. -/
  | saleDated (d : Date)
  deriving Repr, DecidableEq

/-- 임차인이 그 임대주택에 들어온 경로(사실). -/
inductive Route
  /-- 입주자모집공고에 따른 공개모집(순위·추첨)으로 선정됐다. -/
  | recruited
  /-- 모집하고도 남은 주택에 선착순의 방법으로 선정됐다(주택공급에 관한 규칙 옛 제10조 제6항). -/
  | firstCome
  /-- 당첨이 취소된 부적격자의 주택에 새로 입주자로 선정됐다. -/
  | afterCancel
  /-- 종전 입주자가 퇴거해 명도된 주택을 개별 계약으로 임차했다. -/
  | vacated
  /-- 종전 임차인에게서 임차권을 양도받았다. -/
  | assigned
  deriving Repr, DecidableEq

/-- 입주한 뒤 다른 주택을 소유하게 된 원인(사실). -/
inductive Acquired
  | inheritance | judgment | marriage | other
  deriving Repr, DecidableEq

/-- 입주할 때의 모집공고나 임대차계약이 우선 분양전환 자격으로 정한 주택소유기준(사실). -/
inductive Standard
  /-- 임차인 본인만 무주택이면 된다. -/
  | tenantOnly
  /-- 세대원 전원이 무주택이어야 한다. -/
  | household
  deriving Repr, DecidableEq

/-- 임대사업자가 스스로 택지를 조성할 때 근거로 삼은 법(사실). -/
inductive LandAct
  /-- 택지개발촉진법(택지개발사업). -/
  | landPromotion
  /-- 구 주택건설촉진법 제33조의 주택건설사업계획승인. -/
  | housingConstruction
  /-- 구 도시저소득주민의 주거환경개선을 위한 임시조치법의 주거환경개선사업. -/
  | slumImprovement
  deriving Repr, DecidableEq

/-- 임대주택이 선 택지를 임대사업자가 얻은 경위(사실). -/
inductive Land
  /-- 한국토지공사 등 다른 공공기관이 법률에 따라 개발해 공급한 택지(공공택지)를 샀다. -/
  | supplied
  /-- 임대사업자가 스스로 조성했다. -/
  | selfDeveloped (a : LandAct)
  deriving Repr, DecidableEq

/-- 별표 1에서 택지비가 되는 금액의 종류. -/
inductive LandCost
  /-- 택지공급자에게 실제로 납부한 대금(선납해서 할인받았으면 할인금을 뺀 금액). 택지공급가격 기준에 어긋나지 않는 범위에서다. -/
  | paidPrice
  /-- 조성원가에 택지개발업무처리지침의 비율을 적용한 택지공급가격. -/
  | discountedSupply
  /-- 실제로 든 택지의 조성원가 그대로. -/
  | actualDevCost
  deriving Repr, DecidableEq

/-- 공공택지의 택지비에 더할지가 문제 된 돈(사실). -/
inductive LandItem
  /-- 택지대금을 선납한 경우 선납일부터 입주자모집공고 후 6개월이 되는 날까지의 기간이자. -/
  | prepaidInterest
  /-- 제세공과금·등기수수료 등 필요적 경비. -/
  | requiredExpense
  /-- 택지대금을 나누어 내기로 한 약정에 따라 택지공급자에게 준 이자. -/
  | installmentInterest
  deriving Repr, DecidableEq

/-- 실제 건축비에 드는지가 문제 된 비용 항목의 종류(사실). -/
inductive CostItem
  /-- 건축에 든 간접비용(건설자금이자, 건설간접비, 현장경비, 일반관리비 등). -/
  | indirect
  /-- 자기 자본을 투입한 데 대한 이자 상당액(자기자본비용). 남에게 준 이자가 아니다. -/
  | ownCapital
  /-- 임대사업자의 정상이윤. -/
  | normalProfit
  deriving Repr, DecidableEq

/-- 상한가격(산정가격 − 감가상각비)을 셈할 때 산정가격의 건축비로 쓴 금액(사실). -/
inductive CapBuild
  | standardAtConversion | standardAtRecruit | actualCost
  deriving Repr, DecidableEq

/-- 상한가격에서 빼는 감가상각비를 셈한 바탕(사실). -/
inductive DepBase
  | priceAtRecruit | priceAtConversion
  deriving Repr, DecidableEq

/-- 분양전환승인이 위법하다는 근거로 문제 된 사정(사실: 무엇이 문제 되었는지만 말하고 그 사정이 있었는지는 말하지 않는다). -/
inductive Objection
  /-- 임대의무기간 경과·부도 등 분양전환의 요건을 갖추지 못했다. -/
  | conversionRequirement
  /-- 신청서의 분양전환가격이 법령대로 산정되지 않았다. -/
  | priceComputation
  /-- 일부 세대의 임차인이 우선 분양전환 대상자가 아니다. -/
  | tenantNotEligible
  /-- 임차인대표회의·임차인과의 협의나 합의에 흠이 있다. -/
  | noTenantAgreement
  deriving Repr, DecidableEq

/-- 우선 분양전환권을 잃게 했다고 문제 된 사정(사실). -/
inductive LossGround
  /-- 승인 뒤 안내·통보를 받고도 정해진 기간 응하지 않았다. 소멸했는지는 `Lapsed`가 정한다. -/
  | declinedAfterApproval
  /-- 승인 신청 때 낸 분양포기세대 명부에 들고 그 주택이 일반 공급 세대로 분류됐다. -/
  | listedAsWaived
  deriving Repr, DecidableEq

/-- 한 쟁점(임차인 한 사람과 주택 하나, 또는 계약 하나)의 세계. -/
structure World where
  -- 적용 법
  /-- 적용 법을 정하는 근거. -/
  basis : Option Basis
  /-- 분양전환이 이루어진 날(가격 산정기준이 있던 때인지 볼 때만 쓴다). -/
  convDoneDate : Option Date
  /-- 2015. 12. 29. 당시 그 주택을 건설했거나 건설하던 자가 국토교통부장관이 지정한 공공주택사업자다
  (지방공사 등이라는 이유나 지금의 매수인을 보고 적지 않는다. 2024다214396). -/
  publicOperator : Option Bool
  -- 주택
  /-- 공공건설임대주택이다(국민주택기금 지원 또는 공공택지에 건설). -/
  publicBuilt : Option Bool
  /-- 임대 후 분양전환을 할 목적으로 건설한 공공건설임대주택이다. -/
  conversionPurpose : Option Bool
  /-- 전용면적이 85제곱미터를 초과한다. -/
  over85 : Option Bool
  /-- 임대의무기간(년). -/
  dutyYears : Option Nat
  /-- 임대개시일. -/
  rentStart : Option Date
  -- 임차인
  /-- 들어온 경로. -/
  route : Option Route
  /-- 임차인이 세대주다(분양전환 당시). -/
  householder : Option Bool
  /-- 입주일(양수인은 양도일) 무렵부터 분양전환 당시까지 임차인 본인이나 동거하던 세대원이 계속 거주했다. -/
  resided : Option Bool
  /-- 분양전환 당시 그 주택에 거주하는 임차인이다: 분양전환 당시까지 임차인 본인이 직접 거주했거나, 당초 임차인과 동거하던 세대원 일부가
  그 기간 동안 계속 거주했다(2016다252560 s30). 전대하고 나갔다가 분양전환 때만 돌아온 사람은 `some false`다.
  판결문이 분양전환 때 거주했다고만 하고 계속 거주했는지 말하지 않으면 적지 않는다. 85제곱미터 초과 경로(공공주택 특별법)도 이 필드를
  쓰는데, 이 해석이 그 조문에도 미치는지는 확인하지 못했다. 그 경로에서는 거주가 끊겼다는 이유만으로 `some false`를 적지 않는다. -/
  residesAtConv : Option Bool
  /-- 입주 당시(명도세대는 임대차계약 체결 당시, 양수인은 양도 당시) 임차인이나 세대원이 주택을 소유했다. -/
  ownedAtStart : Option Bool
  /-- 그 뒤 분양전환 전까지 사이에 임차인이나 세대원이 주택을 소유한 적이 있다. -/
  ownedBetween : Option Bool
  /-- 분양전환 당시 임차인이나 세대원이 주택을 소유했다. -/
  ownedAtConv : Option Bool
  /-- 입주한 뒤 다른 주택을 소유하게 된 원인. -/
  acquiredBy : Option Acquired
  /-- 입주할 때의 모집공고·임대차계약이 분양전환 자격으로 정한 주택소유기준. -/
  entryStandard : Option Standard
  /-- 분양전환 당시 임차인 본인이 주택을 소유했다(세대원은 보지 않는다). -/
  tenantOwnsAtConv : Option Bool
  /-- 분양전환 당시 임차인이 국가기관이나 법인이다. -/
  entityTenant : Option Bool
  /-- 임대사업자에게 부도·파산 등(기금 융자금 이자를 1년 6개월 넘게 내지 않은 것 포함)이 있었다. -/
  landlordDefault : Option Bool
  -- 임차권 양도
  /-- 임대사업자가 임차권 양도에 동의했다. -/
  assignConsent : Option Bool
  /-- 양도 당시 양수인의 세대원이 주택을 소유했다. 소유는 등기부 등의 기재로 본다. 다만 그 등기가 원인무효이거나 다른 특별한 사정이
  있으면 기재대로 보지 않는다(2020다266535 s19). 판결문에 그런 사정이 인정돼 있으면 `some true`로 적지 않는다. 법원이 등기부의
  기재만 인정하고 그 사정을 유보했으면 이 필드가 아니라 `assigneeRegistered`에 적는다. -/
  assigneeOwned : Option Bool
  -- 매각
  /-- 문제 된 매각(분양전환 포함) 계약일. -/
  saleDate : Option Date
  /-- 판결문이 임대의무기간이 지나기 전의 매각이라고 직접 인정했는지. -/
  soldWithinDuty : Option Bool
  /-- 그 매각으로 매수인 앞으로 소유권이전등기를 마친 날. -/
  titleDate : Option Date
  /-- 신고하고 다른 임대사업자(공공주택사업자)에게 매각했다. -/
  soldToOperator : Option Bool
  /-- 임대를 계속할 수 없는 사정 등으로 행정청의 허가를 받아 분양전환했다. -/
  permittedEarly : Option Bool
  /-- 임대의무기간의 2분의 1이 지나 임대사업자와 임차인이 합의해 분양전환했다. -/
  agreedEarly : Option Bool
  /-- 그 매각의 상대방이 임차인이 아닌 제3자다. -/
  soldToThird : Option Bool
  -- 승인·통보와 불응
  /-- 분양전환승인일(공공주택 특별법에서는 적지 않는다). -/
  approvalDate : Option Date
  /-- 임차인이 분양전환을 신청하라는 안내·통보를 적법하게 받은 날. -/
  noticeDate : Option Date
  /-- 그 뒤 매각 때까지 임차인이 분양전환에 응하지 않았다. -/
  tenantDeclined : Option Bool
  /-- 분양전환승인을 임차인(임차인대표회의)이 신청해 받았다. -/
  approvalByTenant : Option Bool
  /-- 승인 뒤 임대사업자가 그때 조문이 정한 기간(2011다84335가 인용한 제8항은 6개월, 뒤의 판은 4개월) 이상 응하지 않았다. -/
  landlordDeclined : Option Bool
  /-- 국가·지방자치단체·공사 등 분양전환승인을 받지 않아도 되는 임대사업자다. -/
  approvalExempt : Option Bool
  /-- 위 안내·통보가 임대의무기간이 지난 뒤에 있었다. -/
  noticeAfterDuty : Option Bool
  -- 가격
  /-- 매수인이 우선 분양전환을 받는 임차인으로서 매수했다. -/
  priorityBuyer : Option Bool
  /-- 실제 분양전환 계약 가격. -/
  contractPrice : Option Won
  /-- 임차인에게 통보한 우선 분양전환 가격(2021. 3. 23. 뒤의 제3자 매각 상한). -/
  noticedPrice : Option Won
  /-- 법원이 산정기준에 따라 계산해 인정한 정당한 분양전환가격. -/
  legalPrice : Option Won
  /-- 건설원가. -/
  constructionCost : Option Won
  /-- 감정평가금액. -/
  appraisal : Option Won
  /-- 산정가격(건축비·택지비를 기준으로 분양전환 당시에 산정한 가격). -/
  computedPrice : Option Won
  /-- 임대기간 중의 감가상각비. -/
  depreciation : Option Won
  /-- 산정에 쓴 건축비. -/
  costUsed : Option Won
  /-- 표준건축비. -/
  costStandard : Option Won
  /-- 실제로 투입한 건축비. -/
  costActual : Option Won
  -- 평가적 원시 술어
  /-- [평가] 임차권 양도의 사유가 법령이 정한 사유(근무·생업·질병치료 등으로 인한 주거 이전, 상속·혼인, 국외 이주 등)에 해당한다. -/
  assignCauseMet : Prop
  /-- [평가] 입주할 때 정한 주택소유기준이 위 둘로 적히지 않는 경우에, 분양전환 시점에 그 기준을 충족한다. -/
  entryStandardOther : Prop
  /-- [평가] 계약 가격이 산정기준에 따른 금액을 초과한다(판결문이 금액을 적지 않은 경우). -/
  exceedsJudged : Prop
  /-- [평가] 매각일이 임대의무기간 말일과 같은 날일 때 기간이 지났다(초일 산입 여부에 달린다). -/
  boundaryElapsed : Prop
  /-- [평가] 우선권자가 아닌 제3자에게 판 가격이 정해진 상한을 넘으면 그 범위에서 무효다. 제21조 제7항이 강행규정인지는
  2017다221150이 판단하지 않고 남겼고, 공공주택 특별법에서도 판례를 확인하지 못했다. -/
  thirdPriceMandatory : Prop
  /-- 2021. 3. 23. 뒤에도 공공주택사업자가 아닌 자의 주택에 옛 제21조 제8항의 매도청구권이 남는다(판례 미확인). -/
  unseenSellClaim2021 : Prop
  /-- 2008. 6. 22. 전 제15조·시행령 제13조 제2항 가운데 원문을 확인하지 못한 호(국가기관·법인 등)에 해당한다. -/
  unseenOldClause : Prop
  /-- 2005년 법 제15조 제2항(부도 등의 경우 주택 소유와 관계없이 우선 분양전환)에 해당한다. 그 규정은 2005. 7. 13. 법률 제7598호가
  신설했다(2011다84335 s21). 요건의 원문은 확인하지 못했다. 1994년 법에는 그런 규정이 없었다(같은 판결 s20). -/
  unseenOldDefault : Prop
  /-- [평가] 1994년 법(2002. 12. 26. 개정 뒤일 수 있는 매각)·2005년 법·공공주택 특별법에서 우선 분양전환권을 어긴 제3자 매각이
  무효다(판례 미확인). -/
  breachVoidOther : Prop
  -- 택지비·건축비의 항목별 기준(2027-01에 더함)
  /-- 택지를 얻은 경위. -/
  land : Option Land := none
  /-- 택지비를 조성사업이 끝나기 전에 추산한 조성원가(추정 조성원가)를 바탕으로 셈했다. -/
  estimateUsed : Option Bool := none
  /-- 산 택지의 매매대금이 조성사업이 끝나기 전에 정해졌다. -/
  pricedBeforeDone : Option Bool := none
  /-- 그 추정 조성원가로 택지비를 정한 주택가격을 최초 입주자모집 때 공고했다. -/
  estimateAnnounced : Option Bool := none
  /-- 택지대금을 선납했다. -/
  landPrepaid : Option Bool := none
  /-- 택지비에 더할지가 문제 된 돈. -/
  landItem : Option LandItem := none
  /-- 실제 건축비에 드는지가 문제 된 항목들. -/
  costItems : List CostItem := []
  /-- 상한가격의 산정가격에 쓴 건축비. -/
  capBuild : Option CapBuild := none
  /-- 상한가격에서 뺀 감가상각비의 바탕. -/
  capDepBase : Option DepBase := none
  /-- 지상층 면적의 합계(주거전용·주거공용·기타 공용면적 가운데 지상층). 단위는 1제곱미터의 1만분의 1. -/
  groundArea : Option Nat := none
  /-- 지하층 면적(지하주차장 포함). 단위는 같다. -/
  basementArea : Option Nat := none
  /-- 표준건축비 상한을 셈할 때 1제곱미터당 상한가격을 곱한 면적. 단위는 같다. -/
  capAreaUsed : Option Nat := none
  /-- 최초의 감정평가에 대한 이의가 받아들여져 재평가를 했다. -/
  reappraised : Option Bool := none
  /-- [평가] 재평가 금액을 쓰지 않을 특별한 사정이 있다(2017다211481). -/
  reappraisalUnfit : Prop := False
  -- 승인·공급 절차와 약정(2027-01에 더함)
  /-- 승인이 위법하다는 근거로 문제 된 사정. -/
  objection : Option Objection := none
  /-- 우선 분양전환권을 잃게 했다고 문제 된 사정. -/
  lossGround : Option LossGround := none
  /-- 매도인의 임대사업자 지위를 이어 임대사업을 하려고 임대주택을 샀다. -/
  boughtToRent : Option Bool := none
  /-- 매수인이 바로 그 임대주택에 관하여 임대사업자 등록을 마쳤다. 등록은 주택별로 본다(2017다48218). 등록증의 임대주택 목록에 그 주택이
  없으면 `some false`다. -/
  buyerRegistered : Option Bool := none
  /-- 구 주택공급규칙이 정한 공개모집(특별공급과 순위별 일반공급)으로 입주자를 모집했다. -/
  openRecruit : Option Bool := none
  /-- 그렇게 하고도 남은 세대를 공급받았다. -/
  leftoverUnit : Option Bool := none
  /-- 그 세대를 자격을 가리지 않고 신청하는 사람에게 공급했다. -/
  openToAll : Option Bool := none
  /-- 남은 세대를 공급할 때 다시 공개모집을 했다. -/
  leftoverCall : Option Bool := none
  /-- 임대차계약이 우선 분양전환의 자격을 조문과 다르게 정했다. -/
  agreedStandard : Option Bool := none
  /-- 임대사업자가 그 약정과 달리 조문의 자격 요건을 내세워 분양전환을 거절했다. -/
  invokesStatute : Option Bool := none
  -- 예외 사정(2027-01 강도 점검에서 드러냄)
  /-- 법률 제8966호 시행 뒤 6개월 안에 분양전환계획서의 제출이나 허가신청을 취소했다(부칙 제3조 단서). -/
  planWithdrawn : Option Bool := none
  /-- 양도 당시 등기부에 양수인이나 그 세대원이 주택을 소유한 것으로 적혀 있었다. 실제 소유인지는 말하지 않는다. -/
  assigneeRegistered : Option Bool := none
  /-- [평가] 그 등기가 원인무효이거나 등기부대로 보지 않을 다른 특별한 사정이 있다(2020다266535 s19). -/
  registryUnsound : Prop := False
  /-- [평가] 임대차계약 당시 주택을 소유한 명도세대 임차인이지만 법령이 허용하는 예외적인 경우라는 등의 특별한 사정이 있다
  (2025다220178 s25). -/
  vacatedExcused : Prop := False

/-! ## 날짜 -/

/-- `n`개월 뒤의 같은 날(대소 비교에만 쓴다. 없는 날은 그 달의 말일보다 크고 다음 달 1일보다 작아 비교에 지장이 없다). -/
def addMonths (d : Date) (n : Nat) : Date :=
  let k := d / 100 % 100 - 1 + n
  (d / 10000 + k / 12) * 10000 + (k % 12 + 1) * 100 + d % 100

/-- `n`년 뒤의 같은 날. -/
def addYears (d : Date) (n : Nat) : Date := d + n * 10000

/-! ## 적용 법

* 법률 제4629호 1994. 4. 1. 시행, 법률 제7598호 2005. 7. 13. 시행, 법률 제8966호 2008. 6. 22. 시행.
  새 법은 시행 뒤 분양전환 시기가 도래하는 임대차에 적용한다([법리] 2007다61496).
* 법률 제8966호 부칙 제3조: 시행 당시 종전 규정에 따라 분양전환계획서를 냈거나 허가를 신청한 임대사업자에게는
  제21조를 적용하지 않는다(시행 뒤 6개월 안에 취소한 경우는 제외).
* 2015. 12. 29.: 공공주택사업자의 주택은 공공주택 특별법, 그 밖의 공공건설임대주택은 종전 임대주택법
  (법률 제13499호 부칙 제6조).
* 법률 제17734호 부칙 제1조 단서·제6조·제8조: 제50조의3은 공포(2020. 12. 22.) 후 3개월이 경과한 날부터,
  분양전환이 완료되지 않은 주택에도 적용한다. 공공주택사업자가 아닌 자의 공공건설임대주택도 같다. -/

/-- 날짜로 정해지는 법. 2015. 12. 29.~2021. 3. 22.은 공공주택사업자의 주택인지에 따라 갈린다. -/
def lawAt (w : World) (d : Date) : Option Law :=
  if d < 19940401 then none
  else if d < 20050713 then some .act1994
  else if d < 20080622 then some .act2005
  else if d < 20151229 then some .act2008
  else if d < 20210323 then
    match w.publicOperator with
    | some true => some .pub2015
    | some false => some .act2008
    | none => none
  else some .pub2021

/-- 근거에서 정해지는 법.
* `.dated`: 2005년 법의 기준은 분양전환 시기가 도래한 날이다([법리 law_by_due_date] 2007다61496).
* `.planFiled`: 계획서를 냈으면 2008년 법 제21조를 적용하지 않고 종전 법을 적용한다(법률 제8966호 부칙 제3조 본문). 시행 뒤 6개월 안에
  취소했으면 그렇지 않다(같은 조 단서). 그때의 법은 날짜로 정하므로(`.dated`로 적는다) 여기서는 말하지 않는다.
* `.pending2021`: 분양전환이 완료되지 않은 주택에는 2021년 개정규정을 적용한다(법률 제17734호 부칙 제6조 제1항, 제8조).
* `.saleDated`: 공공주택사업자가 아닌 자의 공공건설임대주택에는 종전 법을 적용한다(법률 제13499호 부칙 제6조 제2항). 공공주택사업자인지는
  국토교통부장관의 지정으로 본다([법리 operator_designated] 2024다214396, 공공주택 특별법 제4조 제1항). -/
def basisLaw (w : World) : Option Law :=
  match w.basis with
  | some (.cited L) => some L
  | some (.dated d) => lawAt w d
  | some .planFiled => if w.planWithdrawn = some true then none else some .act2005
  | some .pending2021 => some .pub2021
  -- 분양전환이 아닌 매각은 민간임대주택에 관한 특별법(법률 제13499호) 부칙 제6조가 정한 대로다. 2021. 3. 23. 뒤는 확인하지 않아 말하지 않는다.
  | some (.saleDated d) => if d < 20210323 then lawAt w d else none
  | none => none

/-- 그 쟁점에 적용되는 법이 `L`이다. -/
def Governs (w : World) (L : Law) : Prop := basisLaw w = some L

/-- 적용되는 법은 하나다. -/
theorem governs_unique (w : World) {L M : Law} (h : Governs w L) (k : Governs w M) : L = M := by
  unfold Governs at h k; rw [h] at k; exact Option.some.inj k

/-! ## 임차권 양도: 옛 임대주택법 제19조(2008. 6. 22. 전 제13조)·시행령 제18조, 공공주택 특별법 제49조의4·시행령 제48조 -/

/-- 양수인이 등기부에 따라 주택 소유자로 다루어진다.
[법리 owner_by_registry] 주택을 소유했는지는 등기가 원인무효이거나 다른 특별한 사정이 없는 한 등기부의 기재로 본다(93다58271, 2020다266535). -/
def RegisteredOwner (w : World) : Prop := w.assigneeRegistered = some true ∧ ¬ w.registryUnsound

/-- 임차권 양도가 허용되고 효력이 있다: 법령이 정한 사유, 임대사업자의 동의, 양수인이 무주택 세대구성원(옛 제19조 단서, 시행령 제18조 제1항).
[법리 assign_mandatory] 이 규정은 강행법규여서 양수인의 세대원이 양도 당시 주택을 소유했으면 양도는 효력이 없다(2020다266535, 2023다264530).
소유는 법원이 바로 인정했거나(`assigneeOwned`) 등기부로 정해진다(`RegisteredOwner`). -/
def AssignmentOk (w : World) : Prop :=
  w.assignCauseMet ∧ w.assignConsent = some true ∧ w.assigneeOwned = some false ∧ ¬ RegisteredOwner w

/-- [법리 bad_assign_no_priority] 양도 규정은 강행법규여서 요건을 갖추지 못한 양수인은 임대사업자가 동의했거나 실제로 거주했어도
우선 분양전환 자격을 얻지 못한다(2020다266535). 양수인이 아니면 이 관문은 문제 되지 않는다. -/
def TenancyOk (w : World) : Prop := w.route = some .assigned → AssignmentOk w

/-! ## 우선 분양전환 자격 -/

/-- [법리 owner_household] "무주택자"는 세대원 전원이 주택을 소유하지 않은 것이다(2014다75462). 입주부터 분양전환까지 그랬다
(옛 제21조 제1항 제1호 "입주일 이후부터 분양전환 당시까지").
[법리 vacated_from_contract] 명도세대 임차인은 임대차계약을 체결한 날부터 그래야 한다. 다만 법령이 허용하는 예외적인 경우라는 등의
특별한 사정이 있으면 계약 당시의 소유가 흠이 되지 않는다(2025다220178 s24·s25). -/
def HomelessThroughout (w : World) : Prop :=
  (w.ownedAtStart = some false ∨ (w.route = some .vacated ∧ w.vacatedExcused)) ∧
  w.ownedBetween = some false ∧ w.ownedAtConv = some false

/-- 1994년 법은 "무주택세대주"를 요구한다. [법리 first_come_householder] 선착순 입주자도 같다(2007다61496). 그 뒤의 법에는 세대주 요건이 없다. -/
def HouseholderReq (w : World) (L : Law) : Prop := L = .act1994 → w.householder = some true

/-- 옛 제21조 제1항 제1호: 입주일(양도일) 이후부터 분양전환 당시까지 거주한 무주택자인 임차인. 적법한 양수인(제3호)도 같은 꼴이다. -/
def Continuous (w : World) : Prop := w.resided = some true ∧ HomelessThroughout w

/-- 옛 제21조 제1항 제2호: 입주한 뒤 상속·판결·혼인으로 다른 주택을 소유하게 됐으나 분양전환 전에 처분해 무주택자가 됐고 계속 거주한 임차인.
[법리 residence_from_entry] 거주는 입주일부터 계속한 것이어야 한다(2017다250127). -/
def Disposed (w : World) : Prop :=
  w.resided = some true ∧ w.ownedAtStart = some false ∧ w.ownedAtConv = some false ∧
  (w.acquiredBy = some .inheritance ∨ w.acquiredBy = some .judgment ∨ w.acquiredBy = some .marriage)

/-- 분양전환 시점에 입주 시 자격요건 가운데 주택소유기준을 충족한다(2021. 3. 23. 뒤의 라목).
[법리 entry_standard] 그 기준은 입주할 당시 모집공고나 임대차계약이 우선 분양전환 자격으로 정한 기준이다(2023다300146). -/
def EntryStandardMet (w : World) : Prop :=
  (w.entryStandard = some .tenantOnly ∧ w.tenantOwnsAtConv = some false) ∨
  (w.entryStandard = some .household ∧ w.ownedAtConv = some false) ∨ w.entryStandardOther

/-- 옛 제21조 제1항 제4호: 선착순의 방법으로 입주자로 선정된 임차인.
* 2008. 6. 22. 전: 분양전환(매각) 당시 무주택. 거주는 조문에 적혀 있지 않다.
* 2008. 6. 22.부터: 분양전환 당시까지 거주하고 분양전환 당시 무주택.
* 2021. 3. 23.부터: 계속 거주하고 분양전환 시점에 입주 시 자격요건 가운데 주택소유기준을 충족.
[법리 residence_from_entry] 2008. 6. 22.부터의 문언은 "분양전환 당시까지 거주한"뿐이다. 이를 입주일부터 계속 거주한 것으로 읽는 것은 2017다250127의 해석이다.
[법리 first_come_scope] 부적격 당첨이 취소된 주택에 새로 선정된 사람은 선착순 입주자가 아니다(2021다271909). -/
def FirstComeOk (w : World) (L : Law) : Prop :=
  w.route = some .firstCome ∧
  match L with
  | .act1994 | .act2005 => w.ownedAtConv = some false
  | .act2008 | .pub2015 => w.resided = some true ∧ w.ownedAtConv = some false
  | .pub2021 => w.resided = some true ∧ EntryStandardMet w

/-- 무주택 임차인으로서의 자격(제1호~제4호). -/
def HomelessTrack (w : World) : Prop :=
  ∃ L, Governs w L ∧ TenancyOk w ∧ HouseholderReq w L ∧ (Continuous w ∨ Disposed w ∨ FirstComeOk w L)

/-- 임대사업자의 부도 등: 분양전환 당시 거주하는 임차인이면 주택을 소유했어도 된다(옛 임대주택법 제21조 제2항).
2005. 7. 13. 신설된 규정이라 1994년 법에는 이 경로가 없다(2011다84335).
[법리] 거주하는 임차인은 분양전환 당시까지 본인이나 동거하던 세대원이 계속 거주한 임차인이다(2016다252560). 그래서 계속 거주하지
않았다고 인정된 임차인(`resided = some false`)은 여기에 들지 않는다.
[법리] 공공주택사업자가 아닌 자의 주택에는 2021. 3. 23. 뒤에도 이 제도가 남아 있다(2025두31007). -/
def DefaultTrack (w : World) : Prop :=
  w.landlordDefault = some true ∧ w.residesAtConv = some true ∧ w.resided ≠ some false ∧ TenancyOk w ∧
  (Governs w .act2008 ∨ (Governs w .pub2021 ∧ w.publicOperator = some false) ∨
   (Governs w .act2005 ∧ w.unseenOldDefault))

/-- 85제곱미터 초과 주택에 거주하는 임차인(공공주택 특별법에만 있다), 국가기관·법인인 임차인(공공주택 특별법 시행령 제55조 제1항 제5호·제6호,
2021. 3. 23.부터 법 제50조의3 제1항 제1호 마목·제2호, 2008년 법 제21조 제1항 제5호). -/
def OtherTrack (w : World) : Prop :=
  ((Governs w .pub2015 ∨ Governs w .pub2021) ∧ TenancyOk w ∧
    ((w.over85 = some true ∧ w.residesAtConv = some true) ∨ w.entityTenant = some true)) ∨
  (Governs w .act2008 ∧ TenancyOk w ∧ w.entityTenant = some true) ∨
  ((Governs w .act1994 ∨ Governs w .act2005) ∧ w.unseenOldClause)

/-- 공공건설임대주택의 우선 분양전환 대상자다(인적 자격만 본다. 분양전환을 할 의무가 언제 생기는지는 말하지 않는다).
공공주택 특별법 제50조의3은 임대 후 분양전환을 할 목적으로 건설한 주택에만 적용된다. 부도 등의 경로는 옛 제21조 제2항에서
오므로 그 요건을 묻지 않는다. -/
def Eligible (w : World) : Prop :=
  w.publicBuilt = some true ∧
  (DefaultTrack w ∨
    (((Governs w .pub2015 ∨ Governs w .pub2021) → w.conversionPurpose = some true) ∧ (HomelessTrack w ∨ OtherTrack w)))

/-! ## 임대의무기간 안의 매각: 옛 임대주택법 제12조·제16조, 공공주택 특별법 제50조의2 -/

/-- 임대의무기간이 지나기 전의 매각이다. 매각일이 기간 말일과 같은 날이면 `boundaryElapsed`에 달린다. -/
def WithinDuty (w : World) : Prop :=
  match w.soldWithinDuty with
  | some b => b = true
  | none => ∃ s r n, w.saleDate = some s ∧ w.rentStart = some r ∧ w.dutyYears = some n ∧
      (s < addYears r n ∨ (s = addYears r n ∧ ¬ w.boundaryElapsed))

/-- 기간 안에도 매각할 수 있는 경우: 신고하고 다른 임대사업자에게 매각, 허가를 받은 분양전환, 2분의 1이 지난 뒤 합의한 분양전환,
부도 등이 있어 거주 임차인에게 하는 분양전환(옛 제21조 제2항, 2025다210805). -/
def DutyException (w : World) : Prop :=
  w.soldToOperator = some true ∨ w.permittedEarly = some true ∨ w.agreedEarly = some true ∨
  (w.landlordDefault = some true ∧ w.priorityBuyer = some true)

/-- [법리] 임대의무기간 안의 매각은 사법상 효력이 없다(2005다11046). 공공건설임대주택만 본다
(공공매입임대주택에는 2023. 10. 24.부터 승인 매각이라는 다른 예외가 있다). -/
def DutySaleVoid (w : World) : Prop := w.publicBuilt = some true ∧ WithinDuty w ∧ ¬ DutyException w

/-! ## 제3자 매각과 우선 분양전환권 -/

/-- 우선 분양전환권이 불응으로 소멸하는 기간(월). 2021. 3. 23.부터 임대의무기간 10년이면 12개월. -/
def declineMonths (w : World) (L : Law) : Nat :=
  if L = .pub2021 ∧ w.dutyYears = some 10 then 12 else 6

/-- 분양전환승인이 통보보다 앞서 있다. 승인을 받지 않아도 되는 임대사업자는 승인일이 없으므로
임대의무기간이 지난 뒤의 통보여야 한다. -/
def ApprovedBefore (w : World) (n : Date) : Prop :=
  match w.approvalDate with
  | some a => a ≤ n
  | none => w.approvalExempt = some true ∧ w.noticeAfterDuty = some true

/-- 통보가 그 법의 요건을 갖췄다: 2008년 법은 승인 뒤, 공공주택 특별법은 임대의무기간이 지난 뒤.
2021. 3. 23. 뒤 공공주택사업자가 아닌 자의 주택은 승인 뒤여야 한다(법률 제17734호 부칙 제6조 제1항). -/
def NoticeOk (w : World) (L : Law) (n : Date) : Prop :=
  match L with
  | .act2008 => ApprovedBefore w n
  | .pub2015 => w.noticeAfterDuty = some true
  | .pub2021 => (w.publicOperator = some true ∧ w.noticeAfterDuty = some true) ∨
      (w.publicOperator = some false ∧ ∃ a, w.approvalDate = some a ∧ a ≤ n)
  | _ => False

/-- 임차인이 기간 안에 응하지 않아 우선 분양전환권이 소멸했다(옛 임대주택법 제21조 제7항, 공공주택 특별법 제50조의3).
[법리 lapse_from_notice] 기간은 승인일 이후로서 임차인이 적법하게 안내·통보받은 날부터 센다(2014다4880, 2016다252560).
2021. 3. 23. 전에 이미 승인을 받은 주택은 부칙 제6조 제2항에 따라 승인일부터 세는데 그 경우는 옮기지 않았다.
2008. 6. 22. 전 법의 규정은 확인하지 못해 이 술어가 말하지 않는다. -/
def Lapsed (w : World) : Prop :=
  ∃ L n s, Governs w L ∧ w.noticeDate = some n ∧ w.saleDate = some s ∧ w.tenantDeclined = some true ∧
    addMonths n (declineMonths w L) < s ∧ NoticeOk w L n

/-- 우선 매각 규정(제15조) 위반을 형사처벌하는 규정(제22조 제5호)이 신설된 2002. 12. 26. 개정의 시행 전에 한 매각임이 드러난다.
그 개정의 시행일은 원문으로 확인하지 못했다. 시행일은 공포일보다 앞설 수 없으므로 공포일 2002. 12. 26. 전만 "시행 전"으로 본다.
공포일부터 시행일까지의 매각은 시행 전인데도 여기에 들지 않는다(그만큼 좁다). 매수인 앞 등기를 마친 날이 그 전이면 매각도 그 전이다. -/
def SoldBeforePenalty (w : World) : Prop :=
  (∃ s, w.saleDate = some s ∧ s < 20021226) ∨ ∃ t, w.titleDate = some t ∧ t < 20021226

/-- [법리 breach_void] 우선 분양전환권이 있는 임차인이 있는데도 제3자에게 분양전환한 계약은 무효다(2016다252560, 옛 임대주택법 제21조).
다른 임대사업자에게 판 것은 분양전환이 아니어서 여기에 들지 않는다(2017다48218).
[법리 breach_valid_1994] 1994년 법에서는 형사처벌 규정이 신설되기 전이면 그 사정만으로 무효가 되지 않는다(97다3606. 2016다252560은 그 판결을 형사처벌 규정이
신설되기 전의 사안에 관한 것으로 좁혔다). 1994년 법의 그 뒤 매각(시기를 모르는 매각 포함)과 2005년 법, 공공주택 특별법에서의 효력은
판례를 확인하지 못해 `breachVoidOther`에 맡긴다. -/
def BreachVoid (w : World) : Prop :=
  Eligible w ∧ w.soldToThird = some true ∧ w.soldToOperator = some false ∧ ¬ Lapsed w ∧
  (Governs w .act2008 ∨
    (((Governs w .act1994 ∧ ¬ SoldBeforePenalty w) ∨ Governs w .act2005 ∨ Governs w .pub2015 ∨ Governs w .pub2021) ∧ w.breachVoidOther))

/-- 임차인의 매도청구권(옛 임대주택법 제21조 제8항): 임차인이 제5항에 따라 직접 신청해 승인을 받은 뒤 임대사업자가 정한 기간 이상 응하지 않았다. -/
def SellClaim (w : World) : Prop :=
  (Governs w .act2008 ∨ (Governs w .pub2021 ∧ w.publicOperator = some false ∧ w.unseenSellClaim2021)) ∧
  Eligible w ∧ w.approvalByTenant = some true ∧ w.landlordDeclined = some true

/-! ## 분양전환가격: 옛 임대주택법 시행규칙 제3조의3(2008. 6. 22.부터 제9조·제14조) 별표 1, 공공주택 특별법 시행규칙 제40조 별표 7 -/

/-- 산정기준이 있던 때의 분양전환이다. 산정기준은 1999. 1. 28. 시행규칙에 들어왔다. -/
def PriceRuleInForce (w : World) : Prop :=
  (∃ L, Governs w L ∧ L ≠ .act1994) ∨ ∃ d, w.convDoneDate = some d ∧ 19990128 ≤ d

/-- 가격 산정기준이 매매계약을 규율한다: 전용면적 85제곱미터 이하 공공건설임대주택을 우선 분양전환받는 임차인에게 판다.
[법리 price_priority_only] 우선 분양전환권이 없는 매수인은 이 기준을 들어 초과분을 돌려받지 못한다(2010다92919, 2017다221150). -/
def CapApplies (w : World) : Prop :=
  w.publicBuilt = some true ∧ w.over85 = some false ∧ w.priorityBuyer = some true ∧ PriceRuleInForce w

/-- 우선권자가 응하지 않은 뒤 제3자에게 팔 때에도 분양전환가격을 지켜야 하는 경우다(옛 제21조 제7항,
2015. 12. 29.부터 공공주택 특별법 시행규칙 제42조 제4항). 85제곱미터 이하만 산정기준이 있다. -/
def ThirdPriceRule (w : World) : Prop :=
  w.publicBuilt = some true ∧ w.over85 = some false ∧ w.soldToThird = some true ∧ w.soldToOperator = some false ∧
  Lapsed w ∧ Eligible w ∧ (Governs w .act2008 ∨ Governs w .pub2015)

/-- 매매계약의 가격이 산정기준의 규율을 받는다(2021. 3. 23. 뒤의 제3자 매각은 `NoticedCapExceeded`가 따로 본다). -/
def PriceRegulated (w : World) : Prop := CapApplies w ∨ ThirdPriceRule w

/-- 2021. 3. 23.부터 제3자에게 팔 때의 상한은 임차인에게 통보한 가격이다(제50조의3 제4항, 면적 제한 없음).
감정평가 뒤 1년이 지나 가격을 다시 산정한 경우(제6항)는 다시 산정한 가격을 `noticedPrice`로 적는다.
통보한 가격 자체가 산정기준을 넘는 경우는 잡지 못한다. `¬ ExcessVoid`를 "적법한 가격"으로 읽지 않는다. -/
def NoticedCapExceeded (w : World) : Prop :=
  Governs w .pub2021 ∧ w.publicBuilt = some true ∧ w.soldToThird = some true ∧ w.soldToOperator = some false ∧
  ∃ c p, w.noticedPrice = some c ∧ w.contractPrice = some p ∧ c < p

/-- 가격 `p`가 산정기준에 따른 금액을 초과한다. 법원이 정당한 가격을 계산해 인정했으면 그 금액과 비교한다. 아니면
* 5년: 건설원가와 감정평가금액의 산술평균을 넘거나, 산정가격에서 감가상각비를 뺀 금액을 넘는다.
* 10년: 감정평가금액을 넘는다.
그 밖의 유형(2022. 12. 29.부터의 6년형, 분납임대)은 옮기지 않았다. `¬ Over`를 "초과하지 않는다"로 읽지 않는다. -/
def Over (w : World) (p : Won) : Prop :=
  match w.legalPrice with
  | some c => c < p
  | none =>
    (w.dutyYears = some 5 ∧
      ((∃ c a, w.constructionCost = some c ∧ w.appraisal = some a ∧ c + a < 2 * p) ∨
       (∃ c x, w.computedPrice = some c ∧ w.depreciation = some x ∧ c - x < p))) ∨
    (w.dutyYears = some 10 ∧ ∃ a, w.appraisal = some a ∧ a < p)

/-- 계약 가격이 산정기준에 따른 금액을 초과한다. -/
def Exceeds (w : World) : Prop := (∃ p, w.contractPrice = some p ∧ Over w p) ∨ w.exceedsJudged

/-- [법리 price_mandatory] 산정기준은 강행법규여서 초과한 범위에서 분양계약이 무효다(2009다97079). 초과분은 부당이득이다.
[법리 price_after_approval] 민간 임대사업자가 분양전환승인을 거쳐 승인된 가격으로 계약했어도 같다(2018다261773, 2017다211481). 그래서 승인은
이 술어의 요건도 예외도 아니다.
제3자 매각 가격은 그 규정이 강행규정이어야 한다(`thirdPriceMandatory`). -/
def ExcessVoid (w : World) : Prop :=
  (CapApplies w ∧ Exceeds w) ∨
  (((ThirdPriceRule w ∧ Exceeds w) ∨ NoticedCapExceeded w) ∧ w.thirdPriceMandatory)

/-- [법리] 산정의 기초가 되는 건축비는 특별한 사정이 없으면 표준건축비의 범위 안에서 실제로 투입한 건축비다(2009다97079). -/
def CostOk (w : World) : Prop :=
  ∃ u s a, w.costUsed = some u ∧ w.costStandard = some s ∧ w.costActual = some a ∧ u ≤ s ∧ u ≤ a

/-! ## 가격 산정의 항목별 기준: 별표 1 제2호 (2027-01에 더함)

여기의 술어는 **별표에 따라 가격을 산정할 때** 어떤 금액을 쓰는지만 말한다. 별표가 그 계약을 규율하는지(85제곱미터 이하, 우선권자 등)는
`CapApplies`가 따로 정한다. 별표 원문은 자료에 없어 판결이 옮겨 적은 문장으로 확인했다. -/

/-- 그 법에 조성한 택지의 공급가격 기준이 있다: 택지개발촉진법 제18조와 그 위임을 받은 택지개발업무처리지침(2009다97079 s38).
구 임시조치법(2013다202601, 2014다225793)에는 없다. [법리 housing_act_no_price] 구 주택건설촉진법에도 없다(2013다211193 s17뿐이고 옛 법은 보지 못했다). -/
def LandAct.HasSupplyPrice : LandAct → Prop
  | .landPromotion => True
  | .housingConstruction | .slumImprovement => False

/-- 별표의 택지비가 `c`다.
* 공공택지를 샀으면 "공급가격", 곧 기준에 어긋나지 않는 범위에서 실제로 공급받은 가격이다([법리 land_actual_price] 2010다55309, 2015다210811).
  선납해서 할인받았으면 할인금을 뺀 실제 납부 대금이다([법리 land_prepay_discount] 2017다211481, 2016다26198).
* [법리 land_self_discount] 택지개발촉진법에 따라 스스로 개발했으면 조성원가를 지침의 비율로 할인한 택지공급가격이다(2009다97079 전원합의체, 2014다17206,
  2017다241635).
* [법리 land_self_no_price] 스스로 조성했는데 근거 법에 공급가격 기준이 없으면 실제로 든 조성원가다(2013다202601, 2013다211193, 2014다225793).
공공건설임대주택만 본다. -/
def LandCostIs (w : World) (c : LandCost) : Prop :=
  w.publicBuilt = some true ∧
  ((w.land = some .supplied ∧ c = .paidPrice) ∨
   ∃ a, w.land = some (.selfDeveloped a) ∧
     ((a.HasSupplyPrice ∧ c = .discountedSupply) ∨ (¬ a.HasSupplyPrice ∧ c = .actualDevCost)))

/-- 할인율을 최초 주택건설사업계획승인 무렵에 시행되던 지침에서 찾는다.
[법리 land_rate_first_approval] 택지개발촉진법에 따라 스스로 개발한 택지는 최초 주택건설사업계획승인 무렵에 공급이 있었다고 본다. 나중에 임대주택으로 사업계획
변경승인을 받았어도 같다(2012다109521, 2014다17206, 2014다207764, 2017다241635). -/
def RateAtFirstApproval (w : World) : Prop :=
  w.publicBuilt = some true ∧ w.land = some (.selfDeveloped .landPromotion)

/-- 추정 조성원가로 택지비를 셈했다는 것, 곧 나중에 확정된 조성원가와 차이가 난다는 것**만으로는** 기준에 어긋나지 않는다.
* 산 택지: 조성사업이 끝나기 전의 공급은 금지되지 않고 그때는 추산한 조성원가에 의할 수밖에 없다([법리 estimate_supplied] 2006다23886, 2010다55309, 2014다17206).
* 택지개발촉진법에 따라 스스로 개발한 택지: 최초 입주자모집 때 공고한 주택가격의 추정 조성원가면 된다([법리 estimate_self] 2014다17206, 2017다241635).
  다만 2014다207764(2016. 12. 1.)는 같은 유형에서 공고한 추정 택지비가 아니라 실제 조성원가를 기준으로 한 원심을 수긍했다.
추정 과정이 공급가격 기준을 어겼다는 등 특별한 사정이 있으면 따로 어긋날 수 있다. 할인율을 바로 적용했는지도 말하지 않는다. -/
def EstimateHarmless (w : World) : Prop :=
  w.publicBuilt = some true ∧ w.estimateUsed = some true ∧
  ((w.land = some .supplied ∧ w.pricedBeforeDone = some true) ∨
   (w.land = some (.selfDeveloped .landPromotion) ∧ w.estimateAnnounced = some true))

/-- 산 공공택지의 택지비에 더할 수 있는 돈이다(별표 1 제2호 라목 2)의 다)): 선납한 대금의 기간이자, 필요적 경비.
[법리 installment_interest] 택지대금을 나누어 내면서 택지공급자에게 준 약정이자는 "택지와 관련된 비용"이 아니다(2010다55309 s34). 그 밖에 택지와 관련된 것임을
증명할 수 있는 비용은 옮기지 않았다(`LandItem`에 없다). -/
def LandAddable (w : World) : Prop :=
  w.land = some .supplied ∧
  match w.landItem with
  | some .prepaidInterest => w.landPrepaid = some true
  | some .requiredExpense => True
  | some .installmentInterest | none => False

/-- 그 종류의 비용이 실제 건축비에 든다.
[법리 cost_all_outlay] 실제 건축비는 임대주택을 건축하려고 투입한 직접·간접의 비용 전부다(2014다227980, 2014다17206).
[법리 cost_no_own_capital] 자기자본비용은 실제로 투입한 비용이 아니다(2014다227980, 2014다17206, 2014다234285).
[법리 cost_no_profit] 정상이윤도 아니다(2014다17206 s36, 2014다227980). -/
def CostItem.Counted : CostItem → Prop
  | .indirect => True
  | .ownCapital | .normalProfit => False

/-- 문제 된 항목이 모두 실제 건축비에 든다. -/
def CostItemsIn (w : World) : Prop := w.costItems ≠ [] ∧ ∀ i ∈ w.costItems, i.Counted

/-- 문제 된 항목이 모두 실제 건축비에 들지 않는다. -/
def CostItemsOut (w : World) : Prop := w.costItems ≠ [] ∧ ∀ i ∈ w.costItems, ¬ i.Counted

/-- 상한가격을 셈한 바탕이 별표 1 제2호 다목에 맞는다.
[법리 cap_standard_cost] 산정가격의 "분양전환 당시의 건축비"는 분양전환 당시의 표준건축비다(2013다203901, 2013다203468, 2015다51425).
[법리 cap_depreciation] 빼는 감가상각비는 최초
입주자모집공고 당시의 주택가격을 바탕으로 셈한다(2013다212233, 2016다26198). -/
def CapBasisOk (w : World) : Prop :=
  w.capBuild = some .standardAtConversion ∧ w.capDepBase = some .priceAtRecruit

/-- 표준건축비 상한을 면적으로 나타낸 값의 1,500배: 지상층 면적 전부에, 지하층 면적은 지상층의 15분의 1까지 100%, 나머지는 80%로 더한다
(별표 1 제2호 라목 1)의 라)). 별표는 입주자모집공고에 포함해 승인받은 지하층 면적이라고 적는데, 승인받았는지는 여기서 보지 않는다. -/
def capArea1500 (g b : Nat) : Nat :=
  1500 * g + (if 15 * b ≤ g then 1500 * b else 100 * g + 80 * (15 * b - g))

/-- 표준건축비 상한을 셈한 면적이 기준과 같다.
[법리 cap_area] 고시의 1제곱미터당 상한가격은 지하층 면적을 뺀 면적에 적용하고 거기에 지하층 가산을 더한다(2013다211193 s28). -/
def CapAreaOk (w : World) : Prop :=
  ∃ g b u, w.groundArea = some g ∧ w.basementArea = some b ∧ w.capAreaUsed = some u ∧ 1500 * u = capArea1500 g b

/-- [법리 reappraisal_first] 이의가 받아들여져 재평가를 했으면 특별한 사정이 없는 한 재평가 금액이 감정평가금액이다(2017다211481 s78). -/
def UseReappraisal (w : World) : Prop := w.reappraised = some true ∧ ¬ w.reappraisalUnfit

/-- 공공주택 특별법 제50조의3 제3항·시행령 제56조 제1항~제6항의 감정평가 절차(시장 등의 감정평가법인 선정, 이의신청과 재평가)가 적용된다.
2021. 3. 23. 전의 판만 본다. 시행령 제56조 제7항은 85제곱미터를 초과하는 주택을 산정기준에서 뺀다.
[법리 large_no_appraisal] 그 주택에는 위 절차도 적용되지 않는다(2024다230251 s28). -/
def AppraisalProcedure (w : World) : Prop :=
  Governs w .pub2015 ∧ w.publicBuilt = some true ∧ w.over85 = some false

/-! ## 승인·공급 절차와 약정 (2027-01에 더함) -/

/-- 승인에서 심사하는 사정이다.
[법리 approval_scope] 옛 제21조의 분양전환승인은 분양전환 요건(임대의무기간 경과나 부도 등)을 갖췄는지와 신청서의 분양전환가격이 법령대로
산정됐는지를 심사하는 처분이다. 우선권 있는 임차인이 있는지, 임차인이 포기했는지는 심사하지 않는다(2012두20304, 2015두48129, 2025두31007).
[법리 approval_no_agreement] 임차인대표회의·임차인과의 협의나 합의는 승인 신청의 요건이 아니다(2012두20304 s32·s33뿐). -/
def Objection.Reviewed : Objection → Prop
  | .conversionRequirement | .priceComputation => True
  | .tenantNotEligible | .noTenantAgreement => False

/-- 문제 된 그 사정이 승인을 위법하게 할 수 있다(심사 대상에 관한 실체의 흠만 본다. 행정절차법의 흠은 말하지 않는다).
사정이 실제로 있었는지는 말하지 않으므로 이 술어가 서도 승인이 위법하다는 뜻은 아니다. -/
def ObjectionRelevant (w : World) : Prop := ∃ o, w.objection = some o ∧ o.Reviewed

/-- 그 사정으로 우선 분양전환권을 잃었다.
[법리 no_advance_waiver] 임차인은 승인 뒤 정해진 기간까지 응할지 고를 수 있고 승인 신청 전에 미리 포기할 수 없다. 분양포기 명부에 들고 일반 공급 세대로 분류돼
승인이 났어도 옛 제21조 제7항에 따라 소멸하기 전까지는 권리를 가진다(2012두20304 s16·s17). -/
def LostBy (w : World) : Prop :=
  match w.lossGround with
  | some .declinedAfterApproval => Lapsed w
  | some .listedAsWaived | none => False

/-- 임대사업을 하려고 임대주택을 산 사람이 소유권을 얻지 못했다.
[법리 operator_registration] 임대사업자 사이의 매매에서 매수인은 등기를 마쳤어도 그 주택에 관하여 임대사업자 등록을 하지 않았으면 소유권을
얻지 못하고, 등록하면 그때 얻는다. 임대의무기간 중의 매매(2017다48218 s35·s36, 2024다214396)가 그렇다.
[법리 operator_registration_after_duty] 그 기간이 지난 공공건설임대주택의 매매도 그렇다(2017다48218 s48·s49뿐). 기간이 지난 민간건설·매입임대주택은 상대방의 자격 없이 팔 수 있어(2017다48218 s43·s44) 여기에 들지 않는다.
원문을 확인한 2008년 법에만 쓴다. -/
def OperatorBuyerNoTitle (w : World) : Prop :=
  Governs w .act2008 ∧ (WithinDuty w ∨ w.publicBuilt = some true) ∧ w.boughtToRent = some true ∧ w.buyerRegistered = some false

/-- 구 주택공급규칙 제10조 제6항의 "선착순의 방법"으로 공급했다: 공개모집과 순위 절차로 입주자를 모집하고도 남은 세대를 자격을 가리지 않고
공급했다([법리 first_come_procedure] 2014다75462, 2020다239823, 2023다33). [법리 no_second_call] 남은 세대를 공급할 때 다시 공개모집을 하는 것은
요건이 아니다(2010다92919 s47). 반대로 처음의
공개모집을 건너뛰면 신청할 사람이 없을 것이 분명했어도 여기에 들지 않는다(2020다239823). -/
def FirstComeMethod (w : World) : Prop :=
  w.openRecruit = some true ∧ w.leftoverUnit = some true ∧ w.openToAll = some true

/-- 조문과 다르게 정한 우선 분양전환 자격은 효력이 없고, 임대사업자가 조문의 요건을 내세우는 것은 신의칙에 반하지 않는다.
[법리 agreement_ineffective] 2020다265129, 2020다265143. 두 판결이 다룬 2008년 법에만 쓴다(2021. 3. 23. 뒤의 라목은 모집공고·임대차계약이 정한 기준을 끌어온다). -/
def AgreementYields (w : World) : Prop :=
  Governs w .act2008 ∧ w.agreedStandard = some true ∧ w.invokesStatute = some true

/-! ## 일반 정리 -/

/-- 분양전환 당시 세대원이 주택을 소유했으면, 2021. 3. 23. 전 법에서는 무주택 임차인의 자격이 없다(2014다75462). -/
theorem not_track_of_owned (w : World) {L : Law} (hg : Governs w L) (hL : L ≠ .pub2021)
    (h : w.ownedAtConv = some true) : ¬ HomelessTrack w := by
  rintro ⟨M, hM, -, -, hc | hd | hf⟩
  · have := hc.2.2.2; simp [h] at this
  · have := hd.2.2.1; simp [h] at this
  · cases governs_unique w hM hg
    cases L <;> simp_all [FirstComeOk]

/-- 입주 당시 주택을 소유했고 선착순 입주자가 아니면 나중에 처분했어도 자격이 없다(2021다271909, 2025다220178).
명도세대이면 특별한 사정이 없어야 한다. -/
theorem not_track_of_startOwned (w : World) {r : Route} (hr : w.route = some r) (hn : r ≠ .firstCome)
    (hv : r = .vacated → ¬ w.vacatedExcused) (h : w.ownedAtStart = some true) : ¬ HomelessTrack w := by
  rintro ⟨M, -, -, -, hc | hd | hf⟩
  · rcases hc.2.1 with k | ⟨k, e⟩
    · simp [h] at k
    · rw [hr] at k; exact hv (Option.some.inj k) e
  · have := hd.2.1; simp [h] at this
  · have := hf.1; simp_all

/-- 양도 당시 주택을 소유한 양수인은 자격이 없다(2020다266535). -/
theorem not_track_of_badAssign (w : World) (hr : w.route = some .assigned) (h : w.assigneeOwned = some true) :
    ¬ HomelessTrack w := by
  rintro ⟨M, -, ht, -⟩
  have := (ht hr).2.2.1; simp [h] at this

theorem not_assignment_of_owned (w : World) (h : w.assigneeOwned = some true) : ¬ AssignmentOk w := by
  rintro ⟨-, -, k, -⟩; simp [h] at k

/-- 등기부에 주택 소유자로 적힌 양수인에 대한 양도는 특별한 사정이 없으면 효력이 없다(2020다266535). -/
theorem not_assignment_of_registered (w : World) (h : w.assigneeRegistered = some true) (hu : ¬ w.registryUnsound) :
    ¬ AssignmentOk w := fun k => k.2.2.2 ⟨h, hu⟩

/-- 양도가 효력이 없으면 2008년 법에서는 부도 등의 경로를 포함해 어느 경로로도 우선 분양전환 대상자가 아니다(2020다266535 s22). -/
theorem not_eligible_of_badAssign (w : World) (hg : Governs w .act2008) (hr : w.route = some .assigned)
    (h : ¬ AssignmentOk w) : ¬ Eligible w := by
  rintro ⟨-, hd | ⟨-, ⟨M, -, ht, -⟩ | ho⟩⟩
  · exact h (hd.2.2.2.1 hr)
  · exact h (ht hr)
  · rcases ho with ⟨-, ht, -⟩ | ⟨-, ht, -⟩ | ⟨k | k, -⟩
    · exact h (ht hr)
    · exact h (ht hr)
    all_goals exact absurd (governs_unique w hg k) (by decide)

/-- 2008년 법에서 국가기관이나 법인이 아닌 임차인에게는 옛 제21조 제1항 제5호의 경로가 없다. -/
theorem not_other_of_person (w : World) (hg : Governs w .act2008) (h : w.entityTenant = some false) : ¬ OtherTrack w := by
  rintro (⟨k | k, -⟩ | ⟨-, -, k⟩ | ⟨k | k, -⟩)
  · exact absurd (governs_unique w hg k) (by decide)
  · exact absurd (governs_unique w hg k) (by decide)
  · simp [h] at k
  all_goals exact absurd (governs_unique w hg k) (by decide)

/-- 승인일부터 6개월이 되기 전에 제3자에게 팔았으면 우선 분양전환권은 소멸하지 않았다(2016다252560). -/
theorem not_lapsed_of_early (w : World) {a s : Date} (hg : Governs w .act2008) (ha : w.approvalDate = some a)
    (hs : w.saleDate = some s) (h : ∀ n, a ≤ n → s ≤ addMonths n 6) : ¬ Lapsed w := by
  rintro ⟨L, n, t, hL, -, ht, -, hlt, hok⟩
  cases governs_unique w hL hg
  have hbn : a ≤ n := by simpa [NoticeOk, ApprovedBefore, ha] using hok
  rw [hs] at ht; cases ht
  have e : declineMonths w .act2008 = 6 := by simp [declineMonths]
  rw [e] at hlt
  exact Nat.not_lt.mpr (h n hbn) hlt

/-- 1994년 법에서 형사처벌 규정이 신설되기 전에 한 제3자 매각은 우선 매각 규정을 어겼다는 사정만으로 무효가 되지 않는다(97다3606). -/
theorem not_breachVoid_1994 (w : World) (hg : Governs w .act1994) (hs : SoldBeforePenalty w) : ¬ BreachVoid w := by
  rintro ⟨-, -, -, -, h | ⟨⟨-, h⟩ | h | h | h, -⟩⟩
  · exact absurd (governs_unique w hg h) (by decide)
  · exact h hs
  all_goals exact absurd (governs_unique w hg h) (by decide)

/-- 우선 분양전환권 없이 산 사람은, 우선권자의 불응 뒤 제3자 매각이 아니면 산정기준의 상한을 주장하지 못한다. -/
theorem not_regulated_of_nonpriority (w : World) (h : w.priorityBuyer = some false) (hl : ¬ ThirdPriceRule w) :
    ¬ PriceRegulated w := by
  rintro (hc | ht)
  · have := hc.2.2.1; simp [h] at this
  · exact hl ht

/-- 옛 제21조 제7항은 2008년 법에만 있어, 1994년·2005년 법에서는 제3자 매각 가격의 규율이 없다. -/
theorem not_thirdRule_of_before2008 (w : World) {L : Law} (hg : Governs w L) (hL : L = .act1994 ∨ L = .act2005) :
    ¬ ThirdPriceRule w := by
  rintro ⟨-, -, -, -, -, -, h | h⟩ <;> cases governs_unique w hg h <;> simp at hL

/-- 85제곱미터를 초과하면 가격 산정기준이 없다. -/
theorem not_regulated_of_large (w : World) (h : w.over85 = some true) : ¬ PriceRegulated w := by
  rintro (hc | hc)
  · have := hc.2.1; simp [h] at this
  · have := hc.2.1; simp [h] at this

/-- 모델을 적을 때 쓰는 기본값. -/
def World.base : World where
  basis := none
  convDoneDate := none
  publicOperator := none
  publicBuilt := none
  conversionPurpose := none
  over85 := none
  dutyYears := none
  rentStart := none
  route := none
  householder := none
  resided := none
  residesAtConv := none
  ownedAtStart := none
  ownedBetween := none
  ownedAtConv := none
  acquiredBy := none
  entryStandard := none
  tenantOwnsAtConv := none
  entityTenant := none
  landlordDefault := none
  assignConsent := none
  assigneeOwned := none
  saleDate := none
  soldWithinDuty := none
  titleDate := none
  soldToOperator := none
  permittedEarly := none
  agreedEarly := none
  soldToThird := none
  approvalDate := none
  noticeDate := none
  tenantDeclined := none
  approvalByTenant := none
  landlordDeclined := none
  approvalExempt := none
  noticeAfterDuty := none
  priorityBuyer := none
  contractPrice := none
  noticedPrice := none
  legalPrice := none
  constructionCost := none
  appraisal := none
  computedPrice := none
  depreciation := none
  costUsed := none
  costStandard := none
  costActual := none
  assignCauseMet := False
  entryStandardOther := False
  exceedsJudged := False
  boundaryElapsed := False
  thirdPriceMandatory := False
  unseenSellClaim2021 := False
  unseenOldClause := False
  unseenOldDefault := False
  breachVoidOther := False

/-! ## 시험: 날짜 경계와 반례 -/

section Tests

/-- 법 개정 시행일의 앞뒤 날. -/
example : lawAt World.base 20050712 = some .act1994 ∧ lawAt World.base 20050713 = some .act2005 := by decide
example : lawAt World.base 20080621 = some .act2005 ∧ lawAt World.base 20080622 = some .act2008 := by decide
example : lawAt World.base 20151228 = some .act2008 ∧ lawAt World.base 20151229 = none := by decide
example : lawAt { World.base with publicOperator := some false } 20210322 = some .act2008 ∧
    lawAt { World.base with publicOperator := some true } 20210322 = some .pub2015 ∧
    lawAt { World.base with publicOperator := some false } 20210323 = some .pub2021 := by decide
/-- 부칙 제3조 단서: 2006년에 낸 계획서를 2008. 9.에 취소하고 2009. 3. 1. 분양전환한 임대사업자에게는 새 법이 적용된다(날짜로 적는다).
냈다는 것만 적고 취소를 적으면 2005년 법이 서지 않는다. 취소하지 않은 계획서는 2005년 법이다. -/
example : Governs { World.base with basis := some (.dated 20090301) } .act2008 ∧
    ¬ Governs { World.base with basis := some (.dated 20090301) } .act2005 := by
  simp [Governs, basisLaw, lawAt]
example : Governs { World.base with basis := some .planFiled } .act2005 := by simp [Governs, basisLaw, World.base]
example : ¬ Governs { World.base with basis := some .planFiled, planWithdrawn := some true } .act2005 := by
  simp [Governs, basisLaw]
/-- 달 계산: 연말을 넘는 경우와 6개월의 말일. -/
example : addMonths 20111202 6 = 20120602 ∧ addMonths 20110831 6 = 20120231 ∧ addMonths 20111231 12 = 20121231 := by
  decide

/-- 세대원이 주택을 소유한 선착순 임차인: 2019년에는 자격이 없고, 같은 사람이 2021. 3. 23. 뒤에는 자격이 있다. -/
def spouseOwns : World :=
  { World.base with
    publicBuilt := some true, publicOperator := some false, route := some .firstCome, resided := some true,
    ownedAtConv := some true, entryStandard := some .tenantOnly, tenantOwnsAtConv := some false,
    basis := some (.dated 20190130) }

example : ¬ HomelessTrack spouseOwns :=
  not_track_of_owned (L := .act2008) _ (by simp [Governs, basisLaw, spouseOwns, World.base, lawAt]) (by decide) rfl

example : Eligible { spouseOwns with basis := some .pending2021, conversionPurpose := some true } :=
  ⟨rfl, Or.inr ⟨fun _ => rfl, Or.inl ⟨.pub2021, by simp [Governs, basisLaw], by simp [TenancyOk, spouseOwns], by simp [HouseholderReq],
    Or.inr (Or.inr ⟨rfl, rfl, Or.inl ⟨rfl, rfl⟩⟩)⟩⟩⟩

/-- 부도 등이 난 뒤의 분양전환. 전대하고 나갔다가 분양전환 때만 돌아온 임차인은 자격이 없다. 예전 규칙은 분양전환 때 거주했다는 것만
보아 자격이 있다고 했다(반례). 계속 거주한 유주택 임차인은 자격이 있다. -/
def defaultTenant (r : Bool) : World :=
  { World.base with
    basis := some (.cited .act2008), publicBuilt := some true, route := some .recruited, landlordDefault := some true,
    ownedAtConv := some true, resided := some r, residesAtConv := some true }
example : ¬ Eligible (defaultTenant false) := by
  rintro ⟨-, h | ⟨-, h | h⟩⟩
  · exact h.2.2.1 rfl
  · exact not_track_of_owned (defaultTenant false) (L := .act2008) (by simp [Governs, basisLaw, defaultTenant]) (by decide) rfl h
  · simp [OtherTrack, Governs, basisLaw, defaultTenant, World.base] at h
example : Eligible (defaultTenant true) :=
  ⟨rfl, Or.inl ⟨rfl, rfl, by simp [defaultTenant], by simp [TenancyOk, defaultTenant], Or.inl rfl⟩⟩

/-- 등기부에는 양수인이 주택을 소유한 것으로 적혀 있는 경우: 그 등기가 원인무효이면(`registryUnsound`) 양도가 허용될 수 있고,
그런 사정이 없으면 허용되지 않는다. -/
def voidRegistry (unsound : Prop) : World :=
  { World.base with
    route := some .assigned, assignCauseMet := True, assignConsent := some true, assigneeOwned := some false,
    assigneeRegistered := some true, registryUnsound := unsound }
example : AssignmentOk (voidRegistry True) := ⟨trivial, rfl, rfl, fun h => h.2 trivial⟩
example : ¬ AssignmentOk (voidRegistry False) := not_assignment_of_registered _ rfl id

/-- 계약 당시 주택을 소유한 명도세대 임차인: 예외 사정이 있으면 자격이 있을 수 있고 없으면 자격이 없다. 그 예외는 모집공고로 선정된
임차인에게는 미치지 않는다. -/
def vacatedOwner (r : Route) (excused : Prop) : World :=
  { World.base with
    basis := some (.cited .act2008), route := some r, resided := some true, ownedAtStart := some true,
    ownedBetween := some false, ownedAtConv := some false, vacatedExcused := excused }
example : HomelessTrack (vacatedOwner .vacated True) :=
  ⟨.act2008, rfl, by simp [TenancyOk, vacatedOwner], by simp [HouseholderReq], Or.inl ⟨rfl, Or.inr ⟨rfl, trivial⟩, rfl, rfl⟩⟩
example : ¬ HomelessTrack (vacatedOwner .vacated False) :=
  not_track_of_startOwned _ (r := .vacated) rfl (by decide) (fun _ => id) rfl
example : ¬ HomelessTrack (vacatedOwner .recruited True) :=
  not_track_of_startOwned _ (r := .recruited) rfl (by decide) (fun h => nomatch h) rfl

/-- 유주택 임차인의 부도 경로는 2005. 7. 13. 신설됐다. 같은 임차인이 1994년 법에서는 자격이 없다. 예전 규칙은 1994년 법에서도 자격이
있다고 할 수 있었다(반례). 2005년 법에서는 `unseenOldDefault`에 달린다. -/
def oldDefault (L : Law) : World :=
  { defaultTenant true with basis := some (.cited L), unseenOldDefault := True }
example : ¬ Eligible (oldDefault .act1994) := by
  rintro ⟨-, h | ⟨-, h | h⟩⟩
  · simp [DefaultTrack, Governs, basisLaw, oldDefault] at h
  · exact not_track_of_owned (oldDefault .act1994) (L := .act1994) (by simp [Governs, basisLaw, oldDefault]) (by decide) rfl h
  · simp [OtherTrack, Governs, basisLaw, oldDefault, defaultTenant, World.base] at h
example : DefaultTrack (oldDefault .act2005) :=
  ⟨rfl, rfl, by simp [oldDefault, defaultTenant], by simp [TenancyOk, oldDefault, defaultTenant], Or.inr (Or.inr ⟨rfl, trivial⟩)⟩

/-- 아무 사실도 없으면 임대의무기간 안의 매각도, 가격 초과도, 자격도 서지 않는다. -/
example : ¬ DutySaleVoid World.base := by simp [DutySaleVoid, WithinDuty, World.base]
example : ¬ ExcessVoid World.base := by simp [ExcessVoid, CapApplies, World.base]

/-- 다른 임대사업자에게 판 것은 우선권 침해로 무효가 되지 않는다. -/
example (w : World) (h : w.soldToOperator = some true) : ¬ BreachVoid w := by
  rintro ⟨-, -, k, -⟩; simp [h] at k

/-- 1994년 법의 제3자 매각. 형사처벌 규정이 신설된 뒤인 2004년의 매각은 무효일 여지가 남는다. 예전 규칙은 1994년 법이면 언제나
무효가 아니라고 했다(반례). 2002. 12. 25.까지의 매각은 무효가 아니다. -/
def breach1994 (s : Date) : World :=
  { World.base with
    basis := some (.cited .act1994), publicBuilt := some true, route := some .recruited, householder := some true,
    resided := some true, ownedAtStart := some false, ownedBetween := some false, ownedAtConv := some false,
    saleDate := some s, soldToThird := some true, soldToOperator := some false, breachVoidOther := True }
example : BreachVoid (breach1994 20040601) := by
  refine ⟨⟨rfl, Or.inr ⟨?_, Or.inl ⟨.act1994, rfl, ?_, fun _ => rfl, Or.inl ⟨rfl, Or.inl rfl, rfl, rfl⟩⟩⟩⟩, rfl, rfl, ?_,
    Or.inr ⟨Or.inl ⟨rfl, ?_⟩, trivial⟩⟩
  · simp [Governs, basisLaw, breach1994]
  · simp [TenancyOk, breach1994]
  · simp [Lapsed, breach1994, World.base]
  · simp [SoldBeforePenalty, breach1994, World.base]
example : ¬ BreachVoid (breach1994 20021225) :=
  not_breachVoid_1994 _ rfl (Or.inl ⟨20021225, rfl, by decide⟩)

/-- 6개월이 되는 날에 판 것은 아직 소멸 뒤가 아니고, 그다음 날부터 소멸 뒤다. -/
def lapse (s : Date) : World :=
  { World.base with
    basis := some (.cited .act2008), approvalDate := some 20111202, noticeDate := some 20111202,
    tenantDeclined := some true, saleDate := some s }
example : Lapsed (lapse 20120603) :=
  ⟨.act2008, 20111202, 20120603, rfl, rfl, rfl, rfl, by decide, by simp [NoticeOk, ApprovedBefore, lapse]⟩
example : ¬ Lapsed (lapse 20120602) := by
  rintro ⟨L, n, s, hL, hn, hs, -, hlt, -⟩
  cases hL; cases hn; cases hs
  exact absurd hlt (by decide)

/-- 부도 등이 있어 우선권자인 임차인에게 분양전환했으면 임대의무기간 안이어도 무효가 아니다. -/
example (w : World) (h : w.landlordDefault = some true) (k : w.priorityBuyer = some true) : ¬ DutySaleVoid w :=
  fun d => d.2.2 (Or.inr (Or.inr (Or.inr ⟨h, k⟩)))

/-- 임대의무기간 5년: 말일 전날은 기간 안, 말일 다음 날은 기간 밖, 말일은 평가에 달린다. -/
def duty5 (s : Date) : World :=
  { World.base with rentStart := some 20100110, dutyYears := some 5, saleDate := some s }

example : WithinDuty (duty5 20150109) := ⟨20150109, 20100110, 5, rfl, rfl, rfl, Or.inl (by decide)⟩
example : ¬ WithinDuty (duty5 20150111) := by
  rintro ⟨s, r, n, hs, hr, hn, h⟩
  cases hs; cases hr; cases hn
  rcases h with h | ⟨h, -⟩ <;> exact absurd h (by decide)

/-- 5년형: 산술평균을 1원 넘으면 초과, 같으면 초과가 아니다. -/
def price5 : World :=
  { World.base with dutyYears := some 5, constructionCost := some 100, appraisal := some 120 }
example : Over price5 111 := Or.inl ⟨rfl, Or.inl ⟨100, 120, rfl, rfl, by decide⟩⟩
example : ¬ Over price5 110 := by simp [Over, price5, World.base]

/-! ### 2027-01에 더한 규칙의 반례 시험 -/

/-- 택지비의 종류는 하나로 정해진다(같은 택지에 두 기준이 함께 서지 않는다). -/
theorem landCost_unique (w : World) {c d : LandCost} (h : LandCostIs w c) (k : LandCostIs w d) : c = d := by
  obtain ⟨-, ⟨h1, h2⟩ | ⟨a, h1, h2⟩⟩ := h <;> obtain ⟨-, ⟨k1, k2⟩ | ⟨b, k1, k2⟩⟩ := k <;> simp_all
  subst h1
  rcases h2 with ⟨p, q⟩ | ⟨p, q⟩ <;> rcases k2 with ⟨p', q'⟩ | ⟨p', q'⟩ <;> first | exact absurd p p' | exact absurd p' p | simp_all

/-- 택지를 얻은 경위를 모르면 택지비의 기준이 서지 않는다. 구 주택건설촉진법으로 조성한 택지에는 할인한 공급가격이 서지 않는다. -/
example (c : LandCost) : ¬ LandCostIs { World.base with publicBuilt := some true } c := by simp [LandCostIs, World.base]
example : ¬ LandCostIs { World.base with publicBuilt := some true, land := some (.selfDeveloped .housingConstruction) }
    .discountedSupply := by simp [LandCostIs, LandAct.HasSupplyPrice]
/-- 근거 법에 공급가격 기준이 없는 자체 조성 택지에서는 추정 조성원가가 괜찮다는 규칙이 서지 않는다(실제 조성원가가 기준이다). -/
example : ¬ EstimateHarmless
    { World.base with
      publicBuilt := some true, estimateUsed := some true, estimateAnnounced := some true, pricedBeforeDone := some true,
      land := some (.selfDeveloped .slumImprovement) } := by simp [EstimateHarmless]
/-- 조성사업이 끝난 뒤에 대금을 정한 택지에는 추산한 조성원가가 괜찮다는 규칙이 서지 않는다. -/
example : ¬ EstimateHarmless
    { World.base with
      publicBuilt := some true, estimateUsed := some true, pricedBeforeDone := some false, land := some .supplied } := by
  simp [EstimateHarmless]
/-- 선납했으면 기간이자를 더할 수 있고, 선납하지 않았으면 더할 수 없다. -/
example : LandAddable { World.base with land := some .supplied, landItem := some .prepaidInterest, landPrepaid := some true } :=
  ⟨rfl, rfl⟩
example : ¬ LandAddable { World.base with land := some .supplied, landItem := some .prepaidInterest, landPrepaid := some false } := by
  simp [LandAddable]
/-- 드는 항목과 들지 않는 항목이 섞이면 어느 쪽 결론도 서지 않는다. 항목이 없어도 같다. -/
example : ¬ CostItemsIn { World.base with costItems := [.indirect, .normalProfit] } ∧
    ¬ CostItemsOut { World.base with costItems := [.indirect, .normalProfit] } := by
  simp [CostItemsIn, CostItemsOut, CostItem.Counted]
example : ¬ CostItemsIn World.base ∧ ¬ CostItemsOut World.base := by simp [CostItemsIn, CostItemsOut, World.base]
/-- 지하층이 지상층의 15분의 1 이하면 전체 면적과 같고, 넘으면 전체 면적보다 작다. -/
example : capArea1500 1500 100 = 1500 * 1600 ∧ capArea1500 1500 101 = 1500 * 1600 + 1200 := by decide
example : ¬ CapAreaOk { World.base with groundArea := some 1500, basementArea := some 200, capAreaUsed := some 1700 } := by
  rintro ⟨g, b, u, hg, hb, hu, h⟩
  cases hg; cases hb; cases hu; exact absurd h (by decide)
/-- 상한가격에 실제 건축비를 쓰면 기준에 맞지 않는다. -/
example : ¬ CapBasisOk { World.base with capBuild := some .actualCost, capDepBase := some .priceAtRecruit } := by
  simp [CapBasisOk]
/-- 가격 산정의 흠은 승인을 위법하게 할 수 있다. 문제 된 사정이 없으면 아무것도 서지 않는다. -/
example : ObjectionRelevant { World.base with objection := some .priceComputation } := ⟨_, rfl, trivial⟩
example : ¬ ObjectionRelevant World.base := by simp [ObjectionRelevant, World.base]
/-- 승인 뒤 6개월 넘게 응하지 않았으면 권리를 잃는다. 명부에 든 것만으로는 잃지 않는다. -/
example : LostBy { lapse 20120603 with lossGround := some .declinedAfterApproval } :=
  ⟨.act2008, 20111202, 20120603, rfl, rfl, rfl, rfl, by decide, by simp [NoticeOk, ApprovedBefore, lapse]⟩
example : ¬ LostBy { lapse 20120603 with lossGround := some .listedAsWaived } := by simp [LostBy]
/-- 등록을 마친 매수인이나 등록 여부를 모르는 매수인에게는 소유권이 없다는 결론이 서지 않는다. -/
example (r : Option Bool) (h : r ≠ some false) :
    ¬ OperatorBuyerNoTitle { World.base with basis := some (.cited .act2008), boughtToRent := some true, buyerRegistered := r } := by
  rintro ⟨-, -, -, k⟩; exact h k
/-- 임대의무기간이 지난 민간 임대주택에서는 등록이 없어도 소유권이 없다는 결론이 서지 않는다. -/
example : ¬ OperatorBuyerNoTitle
    { World.base with
      basis := some (.cited .act2008), publicBuilt := some false, soldWithinDuty := some false,
      boughtToRent := some true, buyerRegistered := some false } := by
  rintro ⟨-, h, -⟩
  simp [WithinDuty] at h
/-- 처음의 공개모집을 건너뛴 공급은 선착순의 방법이 아니다(2020다239823). -/
example : ¬ FirstComeMethod { World.base with openRecruit := some false, leftoverUnit := some true, openToAll := some true } := by
  simp [FirstComeMethod]
/-- 2021. 3. 23. 뒤의 법에서는 약정한 기준이 효력이 없다는 규칙이 서지 않는다. -/
example : ¬ AgreementYields { World.base with basis := some .pending2021, agreedStandard := some true, invokesStatute := some true } := by
  simp [AgreementYields, Governs, basisLaw]
/-- 85제곱미터 이하면 감정평가 절차가 적용된다. -/
example : AppraisalProcedure { World.base with basis := some (.cited .pub2015), publicBuilt := some true, over85 := some false } :=
  ⟨rfl, rfl, rfl⟩
/-- 분양전환이 아닌 2017년의 매각: 공공주택사업자의 주택인지에 따라 적용 법이 갈리고, 모르면 정해지지 않는다. -/
example : basisLaw { World.base with basis := some (.saleDated 20170630), publicOperator := some false } = some .act2008 ∧
    basisLaw { World.base with basis := some (.saleDated 20170630), publicOperator := some true } = some .pub2015 ∧
    basisLaw { World.base with basis := some (.saleDated 20170630) } = none ∧
    basisLaw { World.base with basis := some (.saleDated 20210323), publicOperator := some false } = none := by decide

end Tests

end VJK.Civil.RentalConversion

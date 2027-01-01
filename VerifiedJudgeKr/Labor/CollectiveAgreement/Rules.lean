import VerifiedJudgeKr.Basic

/-!
# 단체협약·쟁의 절차: 노동조합 및 노동관계조정법 제29조의2~제29조의4, 제31조~제33조, 제35조, 제41조, 제45조, 제46조

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/노동조합및노동관계조정법/`의 `index.tsv`와
`docs/cba32/rules.json`에 있다. 버전을 확인한 방법과 확인하지 못한 버전은 `docs/cba32/versions.md`에 적는다.

세 가지를 구분한다.

1. **원자 사실**(`World`의 `Option` 필드): 판결문의 인정사실 문장이 직접 말하는 것. 판결문이 말하지 않으면 `none`이다.
2. **평가적 원시 술어**(`[평가]`로 표시한 필드, `rules.json`의 `evaluative`): 원자 사실로 풀지 못한 판단.
   `some true`·`some false`는 법원이 그렇게 평가했다는 것이고, 평가하지 않았으면 `none`이다.
   판례 파일에서는 `Assessments`에만 쓴다. 그 평가가 바로 다툰 점이면 전제로 받지 않고 미증명으로 둔다(순환).
3. **규칙**(`def`): 조문을 옮긴 명제. 판례 법리에서 온 것은 `[법리]`로 표시하고 출처 판결을 `rules.json`의 `doctrines`에 적는다.

**말하지 않은 사실에서 부정 결론이 나오지 않게**, 긍정 결론과 부정 결론을 따로 정의한다(`FormMet`/`FormDefect`,
`InForce`/`Lapsed` 등). 어느 쪽도 `some …` 사실이나 명시된 평가가 있어야 서고, `none`에서는 둘 다 서지 않는다.
같은 일에 관한 필드들이 서로 어긋나게 적히면(예: 반수라고 인정했다면서 수는 반에 못 미침) 양쪽이 함께 설 수 있으므로, 대장은 그렇게 적지 않는다.
따라서 판례 파일의 목표는 `¬ FormMet w` 같은 부정이 아니라 `FormDefect w`다.

## 다루지 않는 것

부당노동행위 구제기간(노동조합법 제82조), 통상임금, 쟁의행위의 목적·수단의 정당성, 필수유지업무, 지역적 구속력(제36조),
단체협약 문언의 해석. 구 노동쟁의조정법의 냉각기간은 조문을 보지 못해 일수를 옮기지 않고 법원이 인정한 준수 여부만 받는다.
-/

namespace VJK.Labor.CollectiveAgreement

/-! ## 원자 사실의 어휘 -/

/-- 한쪽 당사자가 협약서에 한 표시. -/
inductive Sign
  /-- 서명과 날인을 모두 했다. -/
  | signSeal
  /-- 기명날인(이름을 인쇄·기재하고 도장을 찍음). -/
  | nameSeal
  /-- 서명하고 무인(손도장)을 찍었다. -/
  | signThumb
  /-- 기명(이름을 인쇄·기재)된 옆에 서명만 하고 날인하지 않았다. -/
  | nameSign
  /-- 서명만 했다(기명이 있었는지 판결문이 말하지 않는 경우를 포함한다). -/
  | signOnly
  /-- 날인만 했다. -/
  | sealOnly
  /-- 협약 당사자 명의의 서명도 날인도 없다고 법원이 인정했다. -/
  | missing
  deriving Repr, DecidableEq

/-- 협약서에 서명·날인한 사람의 지위. -/
inductive Signer
  /-- 그 당사자의 대표자(노동조합의 대표자, 사용자 본인이나 그 대표자). -/
  | representative
  /-- 대표자로부터 협약 체결 권한을 위임받은 사람. -/
  | delegated
  /-- 대표자가 아니고 위임받지도 않았다고 법원이 인정한 사람. -/
  | unauthorized
  /-- 회사정리절차가 진행 중인 회사의 대표이사(관리인이 아닌 사람). -/
  | ceoInReorg
  /-- 사용자인 학교법인이 설치한 학교의 장. 학교법인의 대표자로서 했다거나 그 위임을 받았다는 표시 없이 학교의 장 명의로만 한 것이다. -/
  | schoolHead
  /-- 그 사용자(지방자치단체)와는 별개인 다른 지방자치단체의 장. -/
  | otherGovernment
  deriving Repr, DecidableEq

/-- 유효기간이 지난 뒤에 관한 단체협약의 별도 약정. -/
inductive Ext
  /-- 그런 약정이 없다고 법원이 인정했다. -/
  | noClause
  /-- 새 협약이 체결될 때까지 종전 협약의 효력이 이어진다는 약정(불확정기한부 자동연장). -/
  | openEnded
  /-- 갱신 교섭이 진행 중인 동안 종전 협약의 효력이 이어진다는 약정. 교섭이 끝나면 효력도 끝난다. -/
  | whileTalks
  /-- 정해진 날까지 효력이 이어진다는 약정. -/
  | fixedUntil (d : Date)
  deriving Repr, DecidableEq

/-- 문제 된 단체협약 조항의 종류. -/
inductive Clause
  | wage | hours | severance
  /-- 해고사유·해고절차 등 근로관계 종료에 관한 조항. -/
  | dismissal
  /-- 재계약·계약 갱신의 요건과 절차에 관한 조항. -/
  | contractRenewal
  /-- 그 밖의 개별적인 노동조건. -/
  | otherIndividual
  /-- 징계(상벌)의 사유·절차에 관한 조항. 하급심이 갈려(92가합3355, 90가합25783) 개별적인 노동조건인지는 정하지 않는다. -/
  | discipline
  /-- 노동조합 전임자에 관한 조항. -/
  | unionOfficer
  /-- 노동조합 사무실 등 편의제공에 관한 조항. -/
  | unionFacility
  deriving Repr, DecidableEq

/-- 단체협약이 실효된 뒤 그 조항에 관하여 생긴 일. 한 판결에서 하나만 고른다. -/
inductive After
  /-- 그 점에 관하여 새 단체협약·취업규칙이 없고 개별 근로자의 동의도 없었다고 법원이 인정했다. -/
  | unchanged
  /-- 새 단체협약·취업규칙이나 개별 근로자의 동의로 바뀌었다. -/
  | replaced
  /-- 노사가 그 조항에 따른 합의의 효력을 일정한 조건·기한까지만 두기로 했고 그 조건·기한이 이미 찼다. -/
  | expiredByTerms
  deriving Repr, DecidableEq

/-- 쟁의행위가 예정된(실시된) 단위, 또는 찬반투표에 부친 조합원의 범위. -/
inductive Unit'
  /-- 그 노동조합 전체. -/
  | whole
  /-- 지역별·산업별·업종별 노동조합의 한 지부·분회·지회. -/
  | branch
  /-- 교섭창구 단일화 절차에 참여한 모든 노동조합. 교섭대표노동조합이 결정된 뒤 그 노동조합이 하는 쟁의행위는 `whole`이 아니라 이것으로 적는다. -/
  | joint
  deriving Repr, DecidableEq

/-- 단체협약의 조합원 범위 조항이 쓰는 근로자의 무리. -/
inductive Group
  /-- 과장이거나 그 위의 직책. -/
  | manager
  /-- 일반직 사원. -/
  | generalStaff
  /-- `n`급이거나 그보다 위의 직급(수가 작을수록 위다). -/
  | gradeUp (n : Nat)
  deriving Repr, DecidableEq

/-- 첫째 무리의 사람은 모두 둘째 무리에 든다. 4급 사원은 "5급 이상"에 든다. -/
@[simp] def Group.within : Group → Group → Bool
  | .manager, .manager => true
  | .generalStaff, .generalStaff => true
  | .gradeUp m, .gradeUp n => decide (m ≤ n)
  | _, _ => false

/-- 노사의 합의가 이루어진 자리. -/
inductive Forum
  /-- 노사협의회의 협의를 거쳤다. -/
  | council
  /-- 노동조합과 사용자가 단체협약을 체결하면서 함께 체결했다. -/
  | withAgreement
  deriving Repr, DecidableEq

/-- 직장폐쇄 중 근로자가 들어가거나 머문 곳. -/
inductive Place
  /-- 생산시설·업무시설 등 사업장. -/
  | workplace
  /-- 노동조합 사무실. -/
  | unionOffice
  deriving Repr, DecidableEq

/-- 교섭대표노동조합과 다른 노동조합 사이에 차이를 둔 일. -/
inductive Treatment
  /-- 교섭대표노동조합이 잠정합의안에 대한 자기 찬반투표에 다른 노동조합 조합원을 참여시키지 않았거나 그 찬반의사를 셈하지 않았다. -/
  | ratificationVote
  /-- 노동조합 사무실. -/
  | office
  /-- 근로시간 면제·전임. -/
  | timeOff
  /-- 돈이나 물품의 지급. -/
  | money
  /-- 교섭 과정의 정보제공·의견수렴. -/
  | information
  | other
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 필드는 원자 사실이고(판결이 말하지 않으면 `none`), `[평가]`는 평가적 원시 술어다. -/
structure World where
  -- 단체협약의 방식
  /-- 단체협약(그 합의)을 체결한 날. 갱신된 협약이면 갱신된 날. -/
  concludedOn : Option Date
  /-- 서면으로 작성했는지. -/
  written : Option Bool
  /-- 노동조합 쪽의 서명·날인. -/
  unionSign : Option Sign
  /-- 사용자 쪽의 서명·날인. -/
  employerSign : Option Sign
  /-- 노동조합 쪽에 서명·날인한 사람의 지위. -/
  unionSigner : Option Signer
  /-- 사용자 쪽에 서명·날인하거나 약정한 사람의 지위. 회사정리절차 진행 중에 대표이사가 했으면 `representative`가 아니라 `ceoInReorg`다. -/
  employerSigner : Option Signer
  /-- 그 사용자를 구성원으로 하는 사용자단체가 구성되어 있었는지. -/
  assocFormed : Option Bool
  /-- 합의가 이루어진 자리. -/
  forum : Option Forum
  /-- [평가][법리] 당사자 쌍방이 그 합의를 단체협약으로 할 의사로 문서를 작성했다. -/
  asCba : Option Bool
  /-- 그 내용을 사용자가 다른 문서로 확인했는지. 그런 자료가 없다고 법원이 말했으면 `some false`. -/
  otherDoc : Option Bool
  /-- 사용자가 그 규정을 제정·시행했는지(뒤에 노사 합의를 거쳐 고쳤는지는 묻지 않는다). -/
  madeByEmployer : Option Bool
  /-- 그 규정이 조합원이 아닌 직원의 근로관계도 직접 규율하는지. -/
  coversNonMembers : Option Bool
  /-- 관리인의 추인이나 정리법원의 허가가 인정되는지. 그런 자료가 없다고 법원이 말했으면 `some false`. -/
  receiverApproval : Option Bool
  /-- 문제 된 규약이나 단체협약 조항이, 노동조합의 대표자가 사용자와 협약 내용을 합의(교섭)한 뒤 다시 조합원총회의 결의나 조합원 찬반투표를
  거쳐야만 협약을 체결할 수 있게 한다. -/
  ratifyAfterDeal : Option Bool
  -- 유효기간
  /-- 임금에 관한 협약인지(1997. 3. 13. 전에만 상한이 달랐다). -/
  wageAgreement : Option Bool
  /-- 유효기간이 시작한 날. 갱신이면 갱신된 유효기간이 시작한 날. -/
  termStart : Option Date
  /-- 노사가 정한 유효기간의 마지막 날. 법정 상한을 넘더라도 정한 대로 적는다. -/
  agreedEnd : Option Date
  /-- 유효기간을 정하지 않았다고 법원이 인정했다. -/
  termUnset : Option Bool
  /-- 문제 된 날(`atDate`)에 본래의 유효기간이 이미 지났는지. 법원이 날짜 계산 없이 직접 인정한 경우에만 쓴다. -/
  termExpired : Option Bool
  /-- 효력이 있는지를 묻는 날. -/
  atDate : Option Date
  /-- 유효기간이 지난 뒤에 관한 별도 약정. -/
  ext : Option Ext
  /-- 유효기간 만료를 전후하여 새 협약을 위한 단체교섭을 계속했는지. -/
  bargaining : Option Bool
  /-- 문제 된 날에 갱신 교섭이 진행 중이었다고 법원이 사실로 인정했는지. -/
  talksOngoing : Option Bool
  /-- 문제 된 날까지 새 단체협약이 체결되었는지. -/
  newAgreement : Option Bool
  /-- 당사자 일방의 해지 통고가 상대방에게 간 날. -/
  noticeOn : Option Date
  /-- 문제 된 날까지 해지 통고가 없었으면 `some false`. -/
  noticeGiven : Option Bool
  /-- 문제 된 조항이, 유효기간이 지난 뒤 자동연장된 단체협약을 당사자 일방이 해지할 수 없게 한다. -/
  terminationBarred : Option Bool
  -- 실효 뒤
  /-- 단체협약이 실효되었다는 것이 다툼 없이 전제된 사실이다. 실효 여부가 쟁점이면 쓰지 않는다. -/
  lapseUndisputed : Option Bool
  /-- 문제 된 조항의 종류. -/
  clause : Option Clause
  /-- 실효된 뒤 그 조항에 관하여 생긴 일. -/
  after : Option After
  /-- 전임자에게 급여를 지급하기로 한(조합활동을 유급으로 하기로 한) 조항인지. -/
  officerPay : Option Bool
  /-- 사용자가 단체협약에 따라 노동조합에 사무실을 무상으로 제공해 왔는지. -/
  officeGiven : Option Bool
  /-- 그 사무실의 반환시기에 관한 약정이 있는지. -/
  officeReturnTerm : Option Bool
  /-- [평가] 사무실의 사용수익이 끝났거나, 사용수익에 족한 기간이 지난 뒤 사용자의 해지에 따라 반환되었는지. -/
  officeEnded : Option Bool
  -- 일반적 구속력
  /-- 그 사업(장)에 상시 사용되는 동종의 근로자 수. -/
  sameKindTotal : Option Nat
  /-- 그 가운데 그 단체협약의 적용을 받는(본래의 적용대상인) 근로자 수. -/
  covered : Option Nat
  /-- 적용받는 근로자가 반수 이상인지. 수가 없고 법원이 다툼 없는 사실로 직접 인정한 경우에만 쓴다. -/
  halfFound : Option Bool
  /-- 단체협약이 조합원이 될 수 없다고 정한 근로자의 무리. -/
  excluded : Option Group
  /-- 문제 된 근로자들이 드는 무리(사람마다 다르면 모두 적는다). -/
  workers : Option (List Group)
  /-- 문제 된 근로자가 그 협약을 체결한 노동조합의 조합원인지. -/
  joined : Option Bool
  /-- 그 근로자가 단체협약의 조합원 범위 조항에 드는지. `some false`는 그 조항이 제외한 사람이라는 사실이다. 규약상 자격과 다르면 단체협약을 따른다. -/
  eligible : Option Bool
  -- 찬반투표와 조정
  /-- 쟁의행위를 시작한 날. -/
  strikeOn : Option Date
  /-- 쟁의행위가 예정된 단위. -/
  strikeUnit : Option Unit'
  /-- 쟁의행위 전에 조합원의 직접·비밀·무기명 찬반투표를 했는지. -/
  voteHeld : Option Bool
  /-- 투표에 부친 조합원의 범위. -/
  voteUnit : Option Unit'
  /-- 투표에 부친 단위의 조합원 수(투표자 수가 아니다). 2021. 7. 6.부터는 종사근로자인 조합원의 수(제41조 제1항 후문, 법률 제17864호). -/
  members : Option Nat
  /-- 찬성한 조합원 수. -/
  yes : Option Nat
  /-- 쟁의행위 단위의 조합원 과반수가 찬성했는지. 수가 없고 법원이 직접 인정한 경우에 쓴다. -/
  majorityFound : Option Bool
  /-- 노동위원회에 조정을 신청한 날. -/
  mediationOn : Option Date
  /-- 공익사업인지(조정기간 15일). -/
  publicService : Option Bool
  /-- 조정기간을 합의로 연장했는지(제54조 제2항). -/
  mediationExtended : Option Bool
  /-- 쟁의행위를 시작할 때 조정절차가 끝나 있었는지(조정 종료·조정기간 경과). `some false`는 신청하지 않았거나 끝나기 전에 시작한 것. -/
  mediationClosed : Option Bool
  /-- 1997. 3. 13. 전: 쟁의발생신고를 하고 냉각기간을 지켰는지. -/
  coolingMet : Option Bool
  /-- 쟁의행위의 일시·장소·참가인원·방법을 미리 서면으로 신고했는지(시행령 제17조). -/
  strikeReported : Option Bool
  /-- 쟁의행위를 한 단위(지부 등)가 노동조합 설립신고를 마쳤는지. -/
  unionRegistered : Option Bool
  /-- 이미 하고 있던 쟁의행위가 계속되는 중에, 그 쟁의와 관련하여 새로운 요구(쟁의사항)가 더해졌는지. 이때 `strikeOn`·`mediationOn`·
  `mediationClosed`·`coolingMet`은 종전의 쟁의행위에 관한 것이다. -/
  addedIssue : Option Bool
  /-- 종전의 근로조건에 관한 주장의 불일치가 타결되지 않은 상태였는지. -/
  priorUnsettled : Option Bool
  /-- [평가] 종전의 쟁의행위가 정당하게 개시되어 계속되고 있었다. -/
  priorLawful : Option Bool
  /-- 노동쟁의가 중재에 회부된 날. -/
  arbitrationOn : Option Date
  /-- [평가][법리] 투표절차를 따를 수 없는 객관적인 사정이 있다. -/
  unavoidable : Option Bool
  /-- [평가][법리] 조정절차(냉각기간)를 거치지 않아 사회·경제적 안정이나 사업운영에 예기치 않은 혼란·손해를 끼치는 등
  부당한 결과를 초래할 우려가 있다. -/
  undueHarm : Option Bool
  -- 직장폐쇄
  /-- 노동조합이 쟁의행위를 개시한 날. -/
  actionStart : Option Date
  /-- 직장폐쇄를 한 날. -/
  lockoutOn : Option Date
  /-- 직장폐쇄가 쟁의행위 개시 뒤에 있었는지(날짜가 없거나 같은 날일 때 법원이 인정한 순서). -/
  lockoutAfterStrike : Option Bool
  /-- 근로자들이 쟁의행위를 중단했다. -/
  strikeStopped : Option Bool
  /-- 근로자들(노동조합)이 업무에 복귀하겠다는 의사를 표시했다. -/
  returnDeclared : Option Bool
  /-- 그 뒤에도 사용자가 직장폐쇄를 계속했다. -/
  lockoutKept : Option Bool
  /-- 청구한 임금이 직장폐쇄 기간(복귀 의사 뒤를 문제 삼으면 그 뒤의 기간)의 것이다. -/
  lockoutWage : Option Bool
  /-- 사용자가 퇴거를 요구했다. -/
  evictionAsked : Option Bool
  /-- 근로자가 응하지 않고 계속 머물렀다. -/
  stayed : Option Bool
  /-- 들어가거나 머문 곳. -/
  place : Option Place
  /-- 점거가 적법한 쟁의행위로 시작되었거나 평소 출입이 허용된 곳에 들어간 것인지. -/
  entryLawful : Option Bool
  /-- [평가][법리] 문제 된 기간의 직장폐쇄가 교섭태도·경과, 쟁의행위의 태양, 받는 타격의 정도 등에 비추어
  쟁의행위에 대한 방어수단으로 상당한지. 개시는 정당했어도 복귀 의사 뒤에 공격적 직장폐쇄로 변질되었으면 그 뒤의 기간은 `some false`다. -/
  defensive : Option Bool
  /-- [평가][법리] 복귀 의사가 진정하다. -/
  genuineReturn : Option Bool
  /-- [평가][법리] 노조사무실 출입을 제한할 합리적인 이유가 있는지: 정상적인 노동조합 활동 장소로 쓸 의사·필요가 없음이 객관적으로 인정되거나,
  생산시설과 나눌 수 없어 점거가 합리적으로 예상되고 사용자가 합리적인 대체장소를 제공했다(2009도12180). -/
  occupationRisk : Option Bool
  -- 교섭창구 단일화
  /-- 그 사업(장)의 노동조합 수(조직형태를 가리지 않는다). -/
  unions : Option Nat
  /-- 사용자가 확정한 교섭요구 노동조합 공고(수정공고가 있으면 수정공고)의 기간이 끝난 날. -/
  noticeEndOn : Option Date
  /-- 그 공고에 노동조합이 이의를 신청했는지(수정공고가 있으면 수정공고 뒤의 시정 요청을 했는지). -/
  objected : Option Bool
  /-- 시정 요청에 대한 노동위원회의 결정이 당사자에게 송달된 날. -/
  decisionServedOn : Option Date
  /-- 사용자가 단일화 절차를 거치지 않기로(개별교섭에) 동의한 날. -/
  consentOn : Option Date
  /-- 노동조합이 사용자와 단체교섭을 하고 있던 기간의 시작. -/
  talksFrom : Option Date
  /-- 그 단체교섭이 끝나지 않고 이어진 마지막으로 확인된 날. -/
  talksThrough : Option Date
  /-- 노동조합이 사용자에게 단체교섭을 요구한 날. -/
  demandOn : Option Date
  /-- 교섭을 요구한 노동조합이 하나의 사업(장)에 한정되지 않는 초기업적인 산업별·직종별·지역별 단위노동조합인지. -/
  industrialUnion : Option Bool
  /-- 그 사업(장)의 다른 노동조합이 체결한 단체협약이 일반적 구속력(제35조)을 갖는지. -/
  otherExtended : Option Bool
  /-- 단일화 절차에서 교섭대표노동조합으로 정해지는 절차를 거쳤는지. -/
  repChosen : Option Bool
  -- 공정대표의무
  /-- 그 노동조합이 단일화 절차에 참여했는지. -/
  participated : Option Bool
  /-- 차이를 둔 일의 종류. -/
  treatment : Option Treatment
  /-- 그 일에서 교섭대표노동조합과 다르게 대했는지. -/
  differed : Option Bool
  /-- 차별 행위가 있은 날(단체협약의 내용이 문제이면 협약 체결일). -/
  discrimOn : Option Date
  /-- 노동위원회에 시정을 요청한 날. -/
  remedyOn : Option Date
  /-- 기간의 말일이 토요일이나 공휴일이었는지(민법 제161조). -/
  deadlineOff : Option Bool
  /-- [평가] 다르게 대한 데에 합리적인 이유가 있는지(증명책임은 사용자·교섭대표노동조합에 있다). -/
  justified : Option Bool

/-! ## 날짜 계산 -/

/-- `YYYYMMDD` 날짜의 일련번호(그레고리력). 일수 차이를 구하는 데만 쓴다. -/
def dayNum (d : Date) : Nat :=
  let y := d / 10000
  let m := d / 100 % 100
  let a := (14 - m) / 12
  let y' := y + 4800 - a
  let m' := m + 12 * a - 3
  d % 100 + (153 * m' + 2) / 5 + 365 * y' + y' / 4 - y' / 100 + y' / 400

/-- `n`개월 뒤의 응당일. 그 달에 그 날이 없으면 달력에 없는 수가 된다(예: 20210231). `t < addMonths d n`(아직 그 날 전)을 말할 때만 쓴다. -/
def addMonths (d : Date) (n : Nat) : Date :=
  let t := (d / 10000) * 12 + (d / 100 % 100 - 1) + n
  (t / 12) * 10000 + (t % 12 + 1) * 100 + d % 100

/-- 그 달의 마지막 날의 일(日). -/
def lastDay (y m : Nat) : Nat :=
  if m = 2 then (if y % 4 = 0 ∧ (y % 100 ≠ 0 ∨ y % 400 = 0) then 29 else 28)
  else if m = 4 ∨ m = 6 ∨ m = 9 ∨ m = 11 then 30 else 31

/-- `d` 다음 날부터 세어 `n`개월이 끝나는 날(민법 제157조·제160조). `d`가 그 달의 말일이면 기간이 1일부터 시작하므로
`n`개월째 달의 말일이고, 아니면 응당일(없으면 말일)이다. -/
def endAfterMonths (d : Date) (n : Nat) : Date :=
  let t := (d / 10000) * 12 + (d / 100 % 100 - 1) + n
  let l := lastDay (t / 12) (t % 12 + 1)
  let day := if d % 100 = lastDay (d / 10000) (d / 100 % 100) then l else min (d % 100) l
  (t / 12) * 10000 + (t % 12 + 1) * 100 + day

/-! ## 제31조 제1항: 단체협약의 방식 (1997. 3. 13. 전 구 노동조합법에도 같은 방식 요건이 있었다) -/

/-- [법리] 날인 대신 체결당사자와 최종 의사를 확인할 수 있어 서명날인을 갈음하는 표시다: 서명무인(94마605), 기명 옆의 서명(2003다27429). -/
@[simp] def Sign.sealEquiv : Sign → Bool
  | .signThumb => true
  | .nameSign => true
  | _ => false

/-- 그 서명·날인이 방식을 갖췄다.
* 서명날인: 1997. 3. 13. 법률 제5310호의 문언.
* 기명날인·서명무인: [법리 seal_equiv] 진정성과 명확성이 담보되면 서명날인을 갈음한다(2001다79457, 94마605).
* 기명 옆에 서명만: [법리 name_sign] 서명날인을 요구한 것은 체결당사자를 명확히 하고 최종 의사를 확인해 진정성을 확보하려는 것이므로,
  기명 옆에 서명만 했더라도 무효가 아니다(2003다27429 s23).
* 기명이 있었는지 모르는 서명만 또는 날인만: 2007. 7. 1. 시행 법률 제8158호부터의 문언("서명 또는 날인"). 그 전의 것은 어느 쪽으로도 정하지 않는다. -/
def SignOk (w : World) (s : Sign) : Prop :=
  s = .signSeal ∨ s = .nameSeal ∨ s.sealEquiv = true ∨
  ((s = .signOnly ∨ s = .sealOnly) ∧ ∃ c, w.concludedOn = some c ∧ 20070701 ≤ c)

/-- 서명·날인한 사람이 협약 체결 권한이 있다(제29조 제1항·제3항). -/
def SignerOk (s : Signer) : Prop := s = .representative ∨ s = .delegated

/-- 단체협약의 방식과 체결권한 요건을 갖췄다. 협약의 내용이 유효하다는 뜻은 아니다.
합의가 노사협의회에서 이루어졌다는 사정은 요건이 아니다(2016다205908). -/
def FormMet (w : World) : Prop :=
  w.written = some true ∧
  (∃ s, w.unionSign = some s ∧ SignOk w s) ∧ (∃ s, w.employerSign = some s ∧ SignOk w s) ∧
  (∃ s, w.unionSigner = some s ∧ SignerOk s) ∧ (∃ s, w.employerSigner = some s ∧ SignerOk s)

/-- 사용자 쪽의 서명·날인이 사용자가 아닌 사람의 것이다.
* 학교의 장: 학교법인은 이사장이 대표한다(사립학교법 제19조 제1항). [법리 school_head_signature] 학교의 장이 그 명의로만 한 기명날인은 학교법인의 것이 아니다(95다24821 s27).
  학교법인의 위임을 받아 그 이름으로 했으면 `schoolHead`로 적지 않는다.
* 다른 지방자치단체의 장: 지방자치단체마다 따로 사용자이므로, 그 사용자를 구성원으로 하는 사용자단체로서 체결한 것이 아니면 그 사용자의 것이 아니다. -/
def OtherPartySigned (w : World) : Prop :=
  w.employerSigner = some .schoolHead ∨ (w.employerSigner = some .otherGovernment ∧ w.assocFormed = some false)

/-- 단체협약의 방식이나 체결권한에 흠이 있다(서면이 아님, 한쪽의 서명·날인이 없음, 권한 없는 사람이 서명·날인함). 그러면 단체협약으로 유효하게
성립하지 않는다. 제31조 제1항(1997. 3. 13. 전에는 구 노동조합법 제34조 제1항): 서면으로 작성하여 당사자 쌍방이 서명날인해야 한다.
[법리 party_signs] 체결할 능력이 있는 사용자나 사용자단체가 상대방 당사자로서 체결하고 당사자 쌍방이 서명날인해야 한다
(94다49847 s8, 95다24821 s23, 99다72422 s9). -/
def FormDefect (w : World) : Prop :=
  w.written = some false ∨ w.unionSign = some .missing ∨ w.employerSign = some .missing ∨
  w.unionSigner = some .unauthorized ∨ w.employerSigner = some .unauthorized ∨ OtherPartySigned w

/-- 문서에 적힌 조항이 단체협약의 내용이 되지 않는다: 그 문서가 방식을 갖추지 못했고, 사용자가 다른 문서로 그 조항을 확인한 것도 아니다. -/
def NotIncluded (w : World) : Prop := FormDefect w ∧ w.otherDoc = some false

/-- [법리 cba_def] 단체협약은 노동조합과 사용자가 근로조건 기타 노사관계에서 발생하는 사항에 관한 합의를 문서로 작성하여 당사자 쌍방이 서명날인함으로써
성립한다(2003다27429 s20, 2016다205908 s10). 방식은 제31조 제1항을 따른다.
[법리 council_agreement] 합의가 노사협의회를 거쳐 이루어졌으면 당사자 쌍방이 이를 단체협약으로 할 의사로 문서를 작성했어야 한다
(2003다27429 s21, 2016다205908 s11). `clause`의 값은 모두 근로조건 기타 노사관계에서 발생하는 사항이다. -/
def IsCba (w : World) : Prop :=
  (∃ c, w.clause = some c) ∧ FormMet w ∧ (w.forum = some .withAgreement ∨ (w.forum = some .council ∧ w.asCba = some true))

/-- [법리 work_rule] 취업규칙은 사용자가 근로자의 복무규율과 임금 등 당해 사업의 근로자 전체에 적용될 근로조건에 관한 준칙을 규정한 것이다(93다30181). -/
def WorkRule (w : World) : Prop :=
  w.madeByEmployer = some true ∧ w.coversNonMembers = some true ∧ ∃ c, w.clause = some c

/-- [법리 receiver_only] 회사정리개시결정이 있으면 회사정리법 제53조 제1항에 따라 회사사업의 경영과 재산의 관리·처분 권한이 관리인에게 전속하므로,
단체협약의 사용자 쪽 체결권자는 대표이사가 아니라 관리인이다. 그래서 정리절차 진행 중 대표이사가 한 약정은 관리인의 추인이나
정리법원의 허가가 없는 한 단체협약이 아니다(99다72422 s12). -/
def ReceiverDefect (w : World) : Prop :=
  w.employerSigner = some .ceoInReorg ∧ w.receiverApproval = some false

theorem receiver_exclusive (w : World) : ¬ (FormMet w ∧ ReceiverDefect w) := by
  rintro ⟨⟨_, _, _, _, ⟨b, hb, bo⟩⟩, h, _⟩
  rw [hb] at h; cases h; simp [SignerOk] at bo

/-- [법리 ratify_void] 대표자가 사용자와 합의한 뒤 다시 조합원총회의 결의나 찬반투표를 거쳐야만 협약을 체결할 수 있게 한 규약·조항은 대표자의 체결권한을
전면적·포괄적으로 제한해 체결권한을 정한 법 제29조 제1항(구 노동조합법 제33조 제1항)에 어긋난다(91누12257 전원합의체, 91누10787, 2001다36504).
합의 전에 조합원의 의사를 듣는 절차처럼 전면적·포괄적이지 않은 제한은 여기에 들지 않는다. -/
def RatifyClauseVoid (w : World) : Prop := w.ratifyAfterDeal = some true

theorem form_exclusive (w : World) : ¬ (FormMet w ∧ FormDefect w) := by
  rintro ⟨⟨hw, ⟨s, hs, so⟩, ⟨t, ht, to⟩, ⟨a, ha, ao⟩, ⟨b, hb, bo⟩⟩, h⟩
  rcases h with h | h | h | h | h | h | ⟨h, _⟩
  · simp [hw] at h
  · rw [hs] at h; cases h; simp [SignOk] at so
  · rw [ht] at h; cases h; simp [SignOk] at to
  · rw [ha] at h; cases h; simp [SignerOk] at ao
  · rw [hb] at h; cases h; simp [SignerOk] at bo
  · rw [hb] at h; cases h; simp [SignerOk] at bo
  · rw [hb] at h; cases h; simp [SignerOk] at bo

/-! ## 제32조: 유효기간의 상한과 만료 뒤의 효력 -/

/-- 유효기간의 상한(개월). 체결일로 버전을 정한다.
* 2021. 7. 6. 시행 법률 제17864호: 3년. 부칙 제2조에 따라 그 전에 체결한 협약은 종전 규정에 따른다.
* 1997. 3. 13. 법률 제5310호: 2년.
* 1987. 11. 28.부터 그 전까지(구 노동조합법 제35조): 임금 1년, 그 밖에는 2년. 조문은 보지 못했고 92다27102가 인용한 내용이다.
* 그 전에 체결한 협약은 버전을 확인하지 못해 정하지 않는다. -/
def capMonths (w : World) (c : Date) : Option Nat :=
  if 20210706 ≤ c then some 36
  else if 19970313 ≤ c then some 24
  else if 19871128 ≤ c then
    match w.wageAgreement with
    | some true => some 12
    | some false => some 24
    | none => none
  else none

/-- 1997. 3. 13. 전에 체결한 임금협약의 1년 상한은 그 끝이 1997. 3. 13. 전일 때만 쓴다. 그날 유효하던 협약은 법률 제5310호 부칙 제7조로
새 법에 따른 것으로 보는데, 상한이 2년으로 바뀌는지는 조문만으로 정해지지 않는다. -/
def CapApplies (w : World) (c x : Date) : Prop :=
  19970313 ≤ c ∨ w.wageAgreement = some false ∨ x < 19970313

/-- `t`가 법정 상한 안이다(시작일부터, 시작일에 상한 개월을 더한 응당일 전까지). -/
def InCap (w : World) (t : Date) : Prop :=
  ∃ s c m, w.termStart = some s ∧ w.concludedOn = some c ∧ capMonths w c = some m ∧ CapApplies w c (endAfterMonths s m) ∧
    s ≤ t ∧ t < addMonths s m

/-- `t`에 법정 상한과 그 뒤 `k`개월이 지났다. 첫날을 세지 않는 경우까지 넉넉히 잡아, 상한의 끝 하루는 `InCap`도 `CapOver`도 아니다. -/
def CapOver (w : World) (k : Nat) (t : Date) : Prop :=
  ∃ s c m, w.termStart = some s ∧ w.concludedOn = some c ∧ capMonths w c = some m ∧ CapApplies w c (endAfterMonths s m) ∧
    endAfterMonths (endAfterMonths s m) k < t

/-- 문제 된 날에 본래의 유효기간이 지났다. 정한 기간이 상한을 넘으면 상한에서 끝난다(제2항). -/
def TermOver (w : World) (t : Date) : Prop :=
  (∃ e, w.agreedEnd = some e ∧ e < t) ∨ CapOver w 0 t ∨ w.termExpired = some true

/-- 문제 된 날이 본래의 유효기간 안이다. -/
def InTerm (w : World) : Prop :=
  ∃ t, w.atDate = some t ∧
    (w.termExpired = some false ∨
     (InCap w t ∧ ((∃ e, w.agreedEnd = some e ∧ t ≤ e) ∨ w.termUnset = some true)))

/-- 해지 통고 뒤 효력이 없어지기까지의 기간(개월). 1998. 5. 1. 시행 법률 제5511호부터 6월(제3항 단서).
그 전의 통고(부칙 제2조로 종전 규정에 따른다)는 조문을 보지 못해 정하지 않는다. -/
def noticeMonths (n : Date) : Option Nat := if 19980501 ≤ n then some 6 else none

/-- 해지 통고로 `t`에 이미 실효되었다. [법리 ext_not_2y] 6월 뒤 응당일부터 효력이 없다(2012다71138: 2010. 2. 1. 통고 → 2010. 8. 1. 실효).
28일 이후의 통고는 응당일이 달에 따라 갈릴 수 있어 6월이 다 끝난 다음 날부터로 본다. -/
def NoticeDone (w : World) (t : Date) : Prop :=
  ∃ n m, w.noticeOn = some n ∧ noticeMonths n = some m ∧
    ((n % 100 < 28 ∧ addMonths n m ≤ t) ∨ endAfterMonths n m < t)

/-- 해지로 실효되지 않았다: 해지 통고가 없었거나, 통고한 때부터 6월이 지나지 않았다. -/
def NoticePending (w : World) (t : Date) : Prop :=
  w.noticeGiven = some false ∨ ∃ n m, w.noticeOn = some n ∧ noticeMonths n = some m ∧ t < addMonths n m

/-- 효력만료일부터 3월이 지났다(제3항 본문). -/
def ThreeMonthsOver (w : World) (t : Date) : Prop :=
  (∃ e, w.agreedEnd = some e ∧ endAfterMonths e 3 < t) ∨ CapOver w 3 t

/-- 효력만료일부터 3월 안이다. 정한 만료일이 상한 안일 때만 그날부터 센다. -/
def ThreeMonthsLeft (w : World) (t : Date) : Prop :=
  ∃ e, w.agreedEnd = some e ∧ InCap w e ∧ t ≤ endAfterMonths e 3

/-- 문제 된 날에 단체협약이 효력이 있다. 그날까지 새 협약으로 바뀌지 않았어야 한다.
* 본래의 유효기간 안이다.
* 제3항 본문: 별도 약정이 없고 교섭을 계속했으나 새 협약이 없으면 만료일부터 3월까지.
* 제32조 제3항 단서: 새 협약이 체결될 때까지 이어진다는 약정이 있으면 해지로 실효될 때까지.
  [법리 ext_not_3m] 이때 3월(91누8364, 92다27102)이나 [법리 ext_not_2y] 상한(2012다71138)으로 제한되지 않는다.
* 갱신 교섭이 진행 중인 동안 이어진다는 약정: 교섭이 진행 중일 때까지. 1997. 3. 13. 전의 구 노동조합법 제35조 제3항에는 해지 통고의 단서가
  없었으므로(92다27102가 인용한 조문) 그때는 해지 통고를 묻지 않는다.
* 정해진 날까지의 연장 약정: [법리] 3월로 제한되지 않는다(91누8364). 상한을 넘는 연장은 판결을 보지 못해 정하지 않는다. -/
def InForce (w : World) : Prop :=
  w.newAgreement = some false ∧
  (InTerm w ∨ ∃ t, w.atDate = some t ∧ TermOver w t ∧
    ((w.ext = some .noClause ∧ w.bargaining = some true ∧ ThreeMonthsLeft w t) ∨
     (w.ext = some .openEnded ∧ NoticePending w t) ∨
     (w.ext = some .whileTalks ∧ w.talksOngoing = some true ∧ (t < 19970313 ∨ NoticePending w t)) ∨
     (∃ u, w.ext = some (.fixedUntil u) ∧ t ≤ u ∧ InCap w t)))

/-- 문제 된 날에 단체협약이 실효되어 있다. 별도 약정의 유무를 판결문이 말하지 않으면 서지 않는다.
* [법리 term_ends] 단체협약은 유효기간의 만료로 종료됨이 원칙이고, 일정한 기간 자동적으로 연장되도록 약정했으면 그 기간까지다(91누8364 s11).
* 제32조 제3항 단서: 새 협약이 체결될 때까지 이어진다는 약정이 있으면, 당사자 일방이 6월 전에 통고해 해지할 수 있다. -/
def Lapsed (w : World) : Prop :=
  ∃ t, w.atDate = some t ∧ TermOver w t ∧
    ((w.ext = some .noClause ∧ (w.bargaining = some false ∨ ThreeMonthsOver w t)) ∨
     (w.ext = some .openEnded ∧ (NoticeDone w t ∨ w.newAgreement = some true)) ∨
     (w.ext = some .whileTalks ∧ (NoticeDone w t ∨ w.newAgreement = some true ∨ w.talksOngoing = some false)) ∨
     (∃ u, w.ext = some (.fixedUntil u) ∧ u < t))

/-- [법리] 해지권을 배제하는 노사 합의는 제32조 제3항 단서(강행규정)에 어긋나 효력이 없다(2013두3160).
그래서 `Lapsed`·`InForce`에는 해지권을 제한한 약정이 조건으로 들어 있지 않다. -/
theorem lapsed_of_notice (w : World) (t n : Date) (ht : w.atDate = some t) (ho : TermOver w t)
    (he : w.ext = some .openEnded ∨ w.ext = some .whileTalks) (hn : w.noticeOn = some n) (hd : 19980501 ≤ n) (h6 : endAfterMonths n 6 < t) :
    Lapsed w :=
  have h : NoticeDone w t := ⟨n, 6, hn, by simp [noticeMonths, hd], Or.inr h6⟩
  ⟨t, ht, ho, Or.inr (he.elim (fun e => Or.inl ⟨e, Or.inl h⟩) (fun e => Or.inr (Or.inl ⟨e, Or.inl h⟩)))⟩

/-- [법리 termination_mandatory] 제32조 제1항·제2항과 제3항 단서는 강행규정이어서, 당사자가 합의하더라도 단체협약의 해지권을 행사하지 못하게 하는 조항은
허용되지 않는다(2013두3160 s16). 해지권을 정한 제3항 단서는 1998. 5. 1.부터 6월 전 통고를 요구한다. -/
def TerminationClauseVoid (w : World) : Prop := w.terminationBarred = some true

/-- 문제 된 날을 `t`로 본 세계. -/
def World.at' (w : World) (t : Date) : World := { w with atDate := some t }

/-- 본래의 유효기간이 끝난 다음 날부터 해지 통고로 실효되는 날 전까지 줄곧 효력이 있다(제32조 제3항 단서). -/
def InForceTillNotice (w : World) : Prop :=
  ∃ e n m, w.agreedEnd = some e ∧ w.noticeOn = some n ∧ noticeMonths n = some m ∧ e < addMonths n m ∧
    ∀ t, e < t → t < addMonths n m → InForce (w.at' t)

/-- 문제 된 날과 그 뒤로 줄곧 실효되어 있다. -/
def LapsedSince (w : World) : Prop := ∃ d, w.atDate = some d ∧ ∀ t, d ≤ t → Lapsed (w.at' t)

/-- 2010. 1. 1. 법률 제9930호 부칙 제3조 단서: 전임자 급여 지급 금지(제24조 제2항)에 어긋나는 내용도 시행 당시 유효한 단체협약이면
그 유효기간까지 효력이 있다. 제24조 제2항은 2010. 7. 1.부터 적용된다(부칙 제8조).
[법리 officer_pay_transition] 그 전에 본래의 유효기간이 끝났더라도 협약의 자동갱신·자동연장 조항으로 이어져 2010. 7. 1. 당시 유효하면,
이어진 기간까지 효력이 있다(2012다72063 s12, 2013다29813). 여기서는 해지 통고가 있어 그 6월 뒤에 끝나는 경우를 말한다.
끝나는 하루(응당일)를 말하지 않는 약한 목표다. -/
def OfficerPayKept (w : World) : Prop :=
  w.clause = some .unionOfficer ∧ w.officerPay = some true ∧ (∃ c, w.concludedOn = some c ∧ c < 20100101) ∧
    InForce (w.at' 20100701) ∧
    ∃ n m, w.noticeOn = some n ∧ noticeMonths n = some m ∧ 20100701 < addMonths n m ∧
      ∀ t, 20100701 ≤ t → t < addMonths n m → InForce (w.at' t)

/-! ## 제33조와 실효 뒤의 근로조건 -/

/-- 개별적인 노동조건에 관한 조항이다. -/
def Individual (c : Clause) : Prop :=
  c = .wage ∨ c = .hours ∨ c = .severance ∨ c = .dismissal ∨ c = .contractRenewal ∨ c = .otherIndividual

/-- 단체협약이 실효된 뒤다. -/
def AfterLapse (w : World) : Prop := Lapsed w ∨ w.lapseUndisputed = some true

/-- [법리] 단체협약이 실효되어도 개별적인 노동조건에 관한 부분은 근로계약의 내용으로 남아, 이를 바꾸는 새 단체협약·취업규칙이나
개별 동의가 없는 한 사용자와 근로자를 규율한다. -/
def Persists (w : World) : Prop :=
  AfterLapse w ∧ (∃ c, w.clause = some c ∧ Individual c) ∧ w.after = some .unchanged

/-- 그 조항이 더는 규율하지 않는다: 새 규범·동의로 바뀌었거나, [법리] 노사가 정한 조건·기한이 찼거나(2018두41532),
[법리] 협약이 실효되었고 그 조항이 노동조합 전임자에 관한 것이다(96누17738).
노동조합 사무실의 사용관계는 협약이 실효되어도 당연히 끝나지 않는다는 판결(2024구합52434가 따른 법리)이 있어 여기에 넣지 않는다. -/
def NotPersists (w : World) : Prop :=
  (AfterLapse w ∧ w.clause = some .unionOfficer) ∨ w.after = some .replaced ∨ w.after = some .expiredByTerms

/-- [법리 office_loan] 단체협약에 따라 무상 제공한 노동조합 사무실의 사용관계는 사용대차나 그와 비슷한 무명계약이어서, 반환시기의 약정이 없으면
단체협약이 해지되어 소멸했다는 사유만으로 끝나지 않는다(2000다3347. 2024구합52434 s29가 인용).
다른 종료 사유(사용수익의 종료, 충분한 기간이 지난 뒤의 해지, 반환을 허용할 특별한 사정)가 없다는 것까지 말하지는 않는 약한 목표다. -/
def OfficeSurvivesLapse (w : World) : Prop :=
  AfterLapse w ∧ w.clause = some .unionFacility ∧ w.officeGiven = some true ∧ w.officeReturnTerm = some false

/-- [법리 office_loan] 단체협약이 실효된 뒤에도 사무실 사용관계가 끝나지 않았다: 협약의 실효만으로는 끝나지 않고(2000다3347), 사용수익이 끝났거나
사용수익에 족한 기간이 지나 해지되어 반환된 것도 아니다(민법 제613조 제2항). -/
def OfficeContinues (w : World) : Prop := OfficeSurvivesLapse w ∧ w.officeEnded = some false

theorem persist_exclusive (w : World) : ¬ (Persists w ∧ NotPersists w) := by
  rintro ⟨⟨_, ⟨c, hc, hi⟩, ha⟩, h⟩
  rcases h with ⟨_, h⟩ | h | h
  · rw [hc] at h; cases h; simp [Individual] at hi
  · simp [ha] at h
  · simp [ha] at h

/-! ## 제35조: 일반적 구속력 (1997. 3. 13. 전에는 구 노동조합법 제37조) -/

/-- 상시 사용되는 동종의 근로자 반수 이상이 그 단체협약의 적용을 받는다. 정확히 반이면 충족한다. -/
def HalfMet (w : World) : Prop :=
  w.halfFound = some true ∨ ∃ n c, w.sameKindTotal = some n ∧ w.covered = some c ∧ n ≤ 2 * c

/-- 반수에 이르지 못한다.
[법리 covered_scope] 단체협약이 적용범위를 특별히 한정하지 않았으면 '하나의 단체협약의 적용을 받는 근로자'는 협약당사자인 노동조합의
조합원 전체다(2003다52456 s8, 2020다278064 s16). -/
def HalfFail (w : World) : Prop :=
  w.halfFound = some false ∨ ∃ n c, w.sameKindTotal = some n ∧ w.covered = some c ∧ 2 * c < n

/-- 단체협약의 조합원 범위 조항이 조합원이 될 수 없다고 정한 사람이다: 문제 된 근로자가 모두 그 조항이 든 무리에 들거나,
그렇다고 법원이 바로 인정했다. -/
def Ineligible (w : World) : Prop :=
  w.eligible = some false ∨
  ∃ g ps, w.excluded = some g ∧ w.workers = some ps ∧ ps ≠ [] ∧ ∀ p ∈ ps, p.within g = true

/-- [법리] 그 근로자가 동종의 근로자다: 단체협약의 적용이 예상되는 사람이다. 직종의 구분 없이 적용되는 협약이면 모든 직종이 들지만
(92누13189), 단체협약상 조합원 자격이 없는 사람은 들지 않는다(2001두10264). -/
def SameKind (w : World) : Prop := w.eligible = some true

/-- 단체협약이 그 비조합원에게도 적용된다. -/
def Extended (w : World) : Prop := HalfMet w ∧ SameKind w

/-- 단체협약이 그 근로자에게 확장 적용되지 않는다: 반수 미달이거나(제35조), [법리 same_kind] 단체협약상 조합원 자격이 없어 적용이 예상되지 않는 사람이라
동종의 근로자가 아니다(2001두10264 s13, 96다13415). -/
def NotExtended (w : World) : Prop := HalfFail w ∨ Ineligible w

/-- 단체협약이 그 근로자에게 아예 적용되지 않는다(조합원으로서도, 제35조의 확장으로도).
* [법리 scope_exclusion] 단체협약이 조합원이 될 수 없는 자를 정한 것은 그 근로자들에 대하여 협약의 적용을 배제하는 취지이고, 규약과 어긋나도 무효가 아니다.
  그래서 노동조합에 가입했더라도 적용받지 못한다(2001두10264 s10, 2001다5142 s10·s12). [법리 same_kind] 동종의 근로자도 아니다(2001두10264 s13).
* 조합원이 아닌 사람은 확장 적용이 없으면 적용받지 않는다(제35조). -/
def NotBound (w : World) : Prop := Ineligible w ∨ (w.joined = some false ∧ HalfFail w)

theorem notExtended_of_notBound (w : World) (h : NotBound w) : NotExtended w :=
  h.elim Or.inr (fun h => Or.inl h.2)

/-! ## 제41조 제1항: 찬반투표 -/

/-- 투표에 부친 조합원의 범위가 쟁의행위의 단위와 맞는다.
[법리 vote_branch] 지역별·산업별·업종별 노동조합의 지부·지회만의 쟁의행위는 그 지부·지회 조합원의 과반수 찬성이면 된다. -/
def VoteUnitOk (w : World) : Prop := ∃ u, w.strikeUnit = some u ∧ w.voteUnit = some u

/-- 조합원(투표자가 아니라 조합원 전체) 과반수가 찬성했다. 정확히 반이면 과반수가 아니다. -/
def MajorityYes (w : World) : Prop :=
  w.majorityFound = some true ∨ ∃ n y, w.members = some n ∧ w.yes = some y ∧ n < 2 * y

/-- 쟁의행위 단위의 조합원 과반수가 찬성하지 않았다. 수로 셀 때는 투표 단위가 쟁의행위 단위와 맞아야 한다. -/
def MajorityNo (w : World) : Prop :=
  w.majorityFound = some false ∨
  (VoteUnitOk w ∧ ∃ n y, w.members = some n ∧ w.yes = some y ∧ 2 * y ≤ n)

/-- 찬반투표 절차를 거쳤다. -/
def VoteOk (w : World) : Prop := w.voteHeld = some true ∧ VoteUnitOk w ∧ MajorityYes w

/-- 찬반투표 절차를 거치지 않았다(투표를 안 했거나 과반수 찬성이 없거나, 노동조합 전체의 쟁의행위를 일부 지부의 투표로 정했거나,
교섭대표노동조합의 쟁의행위를 참여한 노동조합 전체 조합원의 투표로 정하지 않았다).
마지막 것은 2011. 7. 1. 시행이나 2009. 12. 31. 노동조합이 둘 이상이던 곳은 2012. 7. 1.부터라(법률 제9930호 부칙 제1조·제6조) 어디서나 적용되는
2012. 7. 1.부터만 쓴다. -/
def VoteDefect (w : World) : Prop :=
  w.voteHeld = some false ∨ MajorityNo w ∨ (w.strikeUnit = some .whole ∧ w.voteUnit = some .branch) ∨
  (w.strikeUnit = some .joint ∧ (w.voteUnit = some .whole ∨ w.voteUnit = some .branch) ∧
    ∃ s, w.strikeOn = some s ∧ 20120701 ≤ s)

/-! ## 제45조 제2항, 제54조, 제63조: 조정의 전치 -/

/-- 조정기간(일). 신청이 있은 날부터 일반사업 10일, 공익사업 15일(제54조 제1항). -/
def mediationDays (pub : Bool) : Nat := if pub then 15 else 10

/-- 쟁의행위 전에 조정절차를 거쳤다.
* 1997. 3. 13.부터: 조정이 끝났거나, 조정기간 안에 끝나지 않고 기간이 지났다(제2항 단서).
  합의로 연장하지 않았어야 한다(제54조 제2항). 시행 전에 신청한 조정의 기간은 종전 규정에 따르므로(부칙 제8조 제2항) 날짜로 세지 않는다.
  [법리 mediation_no_decision] 노동위원회가 조정결정을 하지 않고 끝난 경우도 거친 것이다(2000도2871, 2004도746).
* 그 전(구 노동쟁의조정법): [법리 old_strike_steps] 신고와 냉각기간(91누636, 91다14406). -/
def MediationDone (w : World) : Prop :=
  ∃ s, w.strikeOn = some s ∧
    ((19970313 ≤ s ∧ (w.mediationClosed = some true ∨
        (w.mediationExtended = some false ∧
          ∃ a p, w.mediationOn = some a ∧ 19970313 ≤ a ∧ w.publicService = some p ∧ dayNum a + mediationDays p < dayNum s))) ∨
     (s < 19970313 ∧ w.coolingMet = some true))

/-- 쟁의행위 전에 조정절차(1997. 3. 13. 전에는 냉각기간)를 거치지 않았다. -/
def MediationMissing (w : World) : Prop :=
  ∃ s, w.strikeOn = some s ∧
    ((19970313 ≤ s ∧ w.mediationClosed = some false) ∨ (s < 19970313 ∧ w.coolingMet = some false))

/-- 쟁의행위가 찬반투표와 조정(냉각기간)의 절차에서 정당성을 잃지 않는다. 목적·수단의 정당성과 제63조 위반은 말하지 않는다.
[법리] 조정절차를 거치지 않은 것만으로는 정당성을 잃지 않고, 부당한 결과를 초래할 우려가 있는지를 본다.
투표를 조정절차가 끝나기 전에 했다는 사정도 흠이 아니다(2019두40345). -/
def ProcedureOk (w : World) : Prop :=
  VoteOk w ∧ (MediationDone w ∨ (MediationMissing w ∧ w.undueHarm = some false))

/-- [법리 report_not_essential] 시행령 제17조의 서면신고는 세부적·형식적 절차여서 쟁의행위의 적법성에 본질적인 요소가 아니다. 조정과 찬반투표를 거쳤으면
신고하지 않은 것만으로 정당성을 잃지 않는다(2007도5204 s18). -/
def UnreportedOk (w : World) : Prop := w.strikeReported = some false ∧ ProcedureOk w

/-- [법리 added_issue] 조정절차(1997. 3. 13. 전에는 신고와 냉각기간)를 거쳐 정당한 쟁의행위를 계속하는 도중에, 종전의 주장 불일치가 해소되지 않은 상태에서
그 쟁의와 관련하여 새로운 쟁의사항이 더해졌으면 그 사항에 대하여 따로 신고하고 조정(냉각기간)을 거칠 의무가 없다(92도859 s13).
찬반투표를 따로 해야 하는지는 말하지 않는 약한 목표다(2009도8917은 밀접하게 관련된 사항이면 투표도 따로 필요 없다고 한다). -/
def AddedNoNewMediation (w : World) : Prop :=
  MediationDone w ∧ w.priorLawful = some true ∧ w.priorUnsettled = some true ∧ w.addedIssue = some true

/-- 제7조 제1항: 이 법에 따라 설립된 노동조합이 아니면 노동위원회에 노동쟁의의 조정을 신청할 수 없다.
[법리 registered_union_only] 제10조의 설립신고를 마친 노동조합만을 뜻한다(2005도8005 s9~s11). 그래서 조정신청을 할 수 없었다는 것만 말한다. -/
def CannotApplyMediation (w : World) : Prop := w.unionRegistered = some false

/-- 쟁의행위가 절차의 흠으로 정당성을 잃는다.
[법리] 찬반투표를 거치지 않은 쟁의행위는 그 절차를 따를 수 없는 객관적인 사정이 없는 한 정당성을 잃는다(99도4837). -/
def ProcedureBad (w : World) : Prop :=
  (VoteDefect w ∧ w.unavoidable = some false) ∨ (MediationMissing w ∧ w.undueHarm = some true)

/-- 중재에 회부된 날부터 15일간의 쟁의행위 금지(제63조)에 어긋난다. 첫날을 세지 않으면 하루 뒤까지이나, 확실한 날까지만 정한다. -/
def ArbitrationBan (w : World) : Prop :=
  ∃ r s, w.arbitrationOn = some r ∧ w.strikeOn = some s ∧ r ≤ s ∧ dayNum s < dayNum r + 15

/-! ## 제46조: 직장폐쇄 -/

/-- 노동조합이 쟁의행위를 개시한 이후의 직장폐쇄다(제1항). 같은 날이면 순서를 법원이 인정해야 한다. -/
def StrikeFirst (w : World) : Prop :=
  w.lockoutAfterStrike = some true ∨ ∃ s l, w.actionStart = some s ∧ w.lockoutOn = some l ∧ s < l

/-- 쟁의행위 개시 전의 (선제적) 직장폐쇄다. -/
def Preemptive (w : World) : Prop :=
  w.lockoutAfterStrike = some false ∨ ∃ s l, w.actionStart = some s ∧ w.lockoutOn = some l ∧ l < s

/-- 문제 된 기간의 직장폐쇄가 정당하다. -/
def LockoutLawful (w : World) : Prop := StrikeFirst w ∧ w.defensive = some true

/-- 문제 된 기간의 직장폐쇄가 정당하지 않다: 쟁의행위 전에 했거나, 방어수단으로 상당하지 않다고 법원이 평가했다. -/
def LockoutUnlawful (w : World) : Prop := Preemptive w ∨ w.defensive = some false

/-- [법리] 개시는 정당했으나, 근로자가 쟁의행위를 중단하고 진정으로 복귀 의사를 표시한 뒤에도 계속되어 방어 목적을 벗어났다. -/
def Turned (w : World) : Prop :=
  w.strikeStopped = some true ∧ w.returnDeclared = some true ∧ w.lockoutKept = some true ∧
  w.genuineReturn = some true ∧ w.defensive = some false

theorem unlawful_of_turned (w : World) (h : Turned w) : LockoutUnlawful w := Or.inr h.2.2.2.2

/-- [법리] 정당한 직장폐쇄이면 그 기간의 임금 지급의무를 면한다. -/
def WageExempt (w : World) : Prop := w.lockoutWage = some true ∧ LockoutLawful w

/-- [법리] 정당하지 않은 직장폐쇄이면 원칙적으로 그 기간의 임금 지급의무를 면하지 못한다. -/
def WageDue (w : World) : Prop := w.lockoutWage = some true ∧ LockoutUnlawful w

/-- [법리] 정당한 직장폐쇄 뒤 퇴거 요구를 받고도 사업장에 머물면 퇴거불응이 된다. -/
def MustLeave (w : World) : Prop :=
  LockoutLawful w ∧ w.evictionAsked = some true ∧ w.stayed = some true ∧ w.place = some .workplace

/-- [법리] 직장폐쇄가 정당하지 않으면, 적법하게 점거하던(평소 출입이 허용된) 근로자가 퇴거에 응하지 않거나 들어가도 죄가 되지 않는다. -/
def MayStay (w : World) : Prop := LockoutUnlawful w ∧ w.entryLawful = some true

/-- [법리] 직장폐쇄가 정당해도, 생산시설 점거 우려 등 제한할 합리적 이유가 없으면 노조사무실 출입은 허용해야 한다. -/
def OfficeOpen (w : World) : Prop := LockoutLawful w ∧ w.place = some .unionOffice ∧ w.occupationRisk = some false

/-! ## 제29조의2: 교섭창구 단일화 (2011. 7. 1. 시행, 법률 제9930호) -/

/-- 교섭대표 자율결정기간(개별교섭 동의 기한)의 기산일(시행령 제14조의5·제14조의6 제1항의 "확정 또는 결정된 날").
[법리 base_day_notice] 이의가 없으면 공고기간이 끝난 날(2014다11550), [법리 base_day_decision] 노동위원회의 결정이 있으면 그 결정이 당사자에게
송달된 날(2013다84643). -/
def BaseDay (w : World) (b : Date) : Prop :=
  w.decisionServedOn = some b ∨ (w.objected = some false ∧ w.noticeEndOn = some b)

/-- 사용자의 개별교섭 동의가 기한(기산일부터 14일이 되는 날) 안에 있어 단일화 절차 없이 교섭한다(제1항 단서).
2009. 12. 31. 노동조합이 둘 이상이던 곳은 2012. 7. 1.부터 적용되나(부칙 제6조) 가를 사실이 없어 여기서 보지 않는다. -/
def IndividualTalks (w : World) : Prop :=
  (∃ n, w.unions = some n ∧ 2 ≤ n) ∧ ∃ b c, BaseDay w b ∧ w.consentOn = some c ∧ dayNum c ≤ dayNum b + 14 ∧ 20110701 ≤ c

/-- 개별교섭 동의가 기한을 넘겼다. 말일이 토요일·공휴일이면 늦춰지므로 그렇지 않다는 사실이 있어야 한다. -/
def ConsentLate (w : World) : Prop :=
  ∃ b c, BaseDay w b ∧ w.consentOn = some c ∧ dayNum b + 14 < dayNum c ∧ w.deadlineOff = some false ∧ 20110701 ≤ c

/-- [법리 transition_talks] 부칙 제4조: 단일화 규정의 시행일(2010. 1. 1.이 아니라 2011. 7. 1.) 당시 단체교섭 중이던 노동조합은
교섭당사자의 지위를 유지해 단일화 절차 없이 교섭을 계속할 수 있다(2012마858, 2013마359).
2009. 12. 31. 이미 노동조합이 둘 이상이던 사업(장)은 부칙 제6조로 2012. 7. 1.부터 적용한다. 그곳에서 2012. 7. 1.을 기준으로 삼는지는
판결을 보지 못해 옮기지 않았다. -/
def TalksKept (w : World) : Prop :=
  ∃ a b, w.talksFrom = some a ∧ w.talksThrough = some b ∧ a ≤ 20110701 ∧ 20110701 ≤ b

/-- 교섭창구 단일화 규정(제29조의2)의 시행일인 2011. 7. 1. 전에는(법률 제9930호 부칙 제1조 단서) 노동조합이 단일화 절차 없이 각자
사용자에게 단체교섭을 요구할 권리가 있다(제29조 제1항).
다만 2011. 6. 30.까지는 기존 노동조합과 조직대상을 같이하는 새 노동조합의 설립이 금지되었다(법률 제5310호 부칙 제5조 제1항, 법률 제9930호 부칙 제7조 제1항).
[법리 industrial_not_plural] 하나의 사업(장)의 근로자만을 조직대상으로 한정하지 않은 산업별 노동조합은 기존의 기업별 노동조합과 조직대상이 중복되더라도
그 금지에 걸리지 않는다(2006두15400, 2010마1193 s8). 그 지부가 기업별 노동조합에 준하는지는 이 판결들이 기존 노동조합 쪽에 관하여 말한 것이라
요건으로 두지 않는다.
[법리 before_single_channel] 단일화의 방법을 강구하라는 구 부칙 제5조 제3항은 노동부장관에게 의무를 지운 것일 뿐이라, 시행 전에 교섭을 연기하거나
거부할 근거가 되지 않는다(2010마1193 s14·s15). 그래서 그 조항을 예외로 두지 않는다.
구 부칙(법률 제5310호)이 시행된 1997. 3. 13.부터만 말한다. 그 전의 복수노조 금지는 요건이 달라 정하지 않는다. -/
def SeparateBargaining (w : World) : Prop :=
  (∃ d, w.demandOn = some d ∧ 19970313 ≤ d ∧ d < 20110701) ∧ w.industrialUnion = some true

/-- [법리 extension_no_limit] 단일화 절차에 매이지 않는 노동조합은, 그 사업(장)의 다른 노동조합이 체결한 단체협약이 일반적 구속력(제35조)을 가진다고 하더라도
고유한 단체교섭권이 제한되지 않는다(2010마1193 s19, 2016다274607 s11). 일반적 구속력이 있든 없든 교섭을 요구할 수 있다는 꼴로 말한다. -/
def BargainingDespiteExtension (w : World) : Prop := ∀ b, SeparateBargaining { w with otherExtended := b }

/-- 교섭대표노동조합의 지위를 얻었다. 지위의 존속기간(시행령 제14조의10)은 보지 않는다. 노동조합이 둘 이상이고 결정 절차를 거쳤다. -/
def RepStatus (w : World) : Prop := (∃ n, w.unions = some n ∧ 2 ≤ n) ∧ w.repChosen = some true

/-- [법리 sole_union] 노동조합이 하나뿐이면 단일화 절차를 형식적으로 거쳤어도 교섭대표노동조합의 지위를 얻지 못한다(2016두36956). -/
def NoRepStatus (w : World) : Prop := w.unions = some 1 ∨ w.repChosen = some false

/-! ## 제29조의4: 공정대표의무

제29조의3 제2항(교섭단위 분리)의 "분리할 필요"는 근로조건의 차이·고용형태·교섭 관행을 종합한 평가이고 그것이 곧 결론이라
규칙으로 옮기지 않았다. 그 쟁점은 미증명으로 둔다. -/

/-- 단일화 절차에 참여한 다른 노동조합(조합원)을 합리적 이유 없이 차별했다. 합리적 이유가 없다는 것은 법원이 그렇게 평가한 경우에만 받는다.
[법리 ratification_vote] 잠정합의안에 대한 교섭대표노동조합의 찬반투표에 참여시키지 않은 것은 그것만으로는 위반이 아니다(2017다263192, 2019다262582). -/
def FairBreach (w : World) : Prop :=
  w.participated = some true ∧
  w.differed = some true ∧ w.justified = some false ∧ ∃ k, w.treatment = some k ∧ k ≠ .ratificationVote

/-- 문제 된 그 일이 공정대표의무 위반이 아니다: 다르게 대하지 않았거나 합리적 이유가 있다. -/
def FairKept (w : World) : Prop :=
  w.differed = some false ∨ (w.differed = some true ∧ w.justified = some true)

/-- 잠정합의안에 대한 교섭대표노동조합의 찬반투표에서 다르게 대했으나 그 일로는 공정대표의무 위반이 되지 않는다.
정보제공·의견수렴을 빠뜨렸는지는 따로 보아야 하므로 약한 목표다. -/
def RatificationOnly (w : World) : Prop :=
  w.treatment = some .ratificationVote ∧ w.differed = some true ∧ ¬ FairBreach w

theorem fair_exclusive (w : World) : ¬ (FairBreach w ∧ FairKept w) := by
  rintro ⟨⟨_, hd, hj, _⟩, h | ⟨_, h⟩⟩
  · simp [hd] at h
  · simp [hj] at h

/-- 시정 요청이 차별 행위가 있은 날부터 3개월 이내다(제29조의4 제2항). -/
def RemedyTimely (w : World) : Prop :=
  ∃ a r, w.discrimOn = some a ∧ w.remedyOn = some r ∧ a ≤ r ∧ r ≤ endAfterMonths a 3

/-- 시정 요청이 3개월을 넘겼다. 말일이 토요일·공휴일이 아니었어야 한다. -/
def RemedyLate (w : World) : Prop :=
  ∃ a r, w.discrimOn = some a ∧ w.remedyOn = some r ∧ endAfterMonths a 3 < r ∧ w.deadlineOff = some false

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  concludedOn := none
  written := none
  unionSign := none
  employerSign := none
  unionSigner := none
  employerSigner := none
  receiverApproval := none
  ratifyAfterDeal := none
  terminationBarred := none
  officerPay := none
  officeGiven := none
  officeReturnTerm := none
  strikeReported := none
  unionRegistered := none
  addedIssue := none
  priorUnsettled := none
  priorLawful := none
  demandOn := none
  industrialUnion := none
  assocFormed := none
  forum := none
  asCba := none
  otherDoc := none
  madeByEmployer := none
  coversNonMembers := none
  officeEnded := none
  excluded := none
  workers := none
  joined := none
  otherExtended := none
  wageAgreement := none
  termStart := none
  agreedEnd := none
  termUnset := none
  termExpired := none
  atDate := none
  ext := none
  bargaining := none
  talksOngoing := none
  newAgreement := none
  noticeOn := none
  noticeGiven := none
  lapseUndisputed := none
  clause := none
  after := none
  sameKindTotal := none
  covered := none
  halfFound := none
  eligible := none
  strikeOn := none
  strikeUnit := none
  voteHeld := none
  voteUnit := none
  members := none
  yes := none
  majorityFound := none
  mediationOn := none
  publicService := none
  mediationExtended := none
  mediationClosed := none
  coolingMet := none
  arbitrationOn := none
  unavoidable := none
  undueHarm := none
  actionStart := none
  lockoutOn := none
  lockoutAfterStrike := none
  strikeStopped := none
  returnDeclared := none
  lockoutKept := none
  lockoutWage := none
  evictionAsked := none
  stayed := none
  place := none
  entryLawful := none
  defensive := none
  genuineReturn := none
  occupationRisk := none
  unions := none
  noticeEndOn := none
  objected := none
  decisionServedOn := none
  consentOn := none
  talksFrom := none
  talksThrough := none
  repChosen := none
  participated := none
  treatment := none
  differed := none
  discrimOn := none
  remedyOn := none
  deadlineOff := none
  justified := none

/-! ## 시험: 날짜 경계와 반례 -/

section Tests

/-- 서명만 있는 협약: 2007. 6. 30.에는 서지 않고 2007. 7. 1.부터 방식을 갖춘다. -/
example : SignOk { World.base with concludedOn := some 20070701 } .signOnly := by simp [SignOk]
example : ¬ SignOk { World.base with concludedOn := some 20070630 } .signOnly := by simp [SignOk]

/-- 상한: 2021. 7. 5.까지 체결하면 2년, 7. 6.부터 3년. -/
example : capMonths World.base 20210705 = some 24 := by decide
example : capMonths World.base 20210706 = some 36 := by decide
/-- 1997. 3. 12. 체결한 임금협약은 1년, 임금인지 모르면 정하지 않는다. -/
example : capMonths { World.base with wageAgreement := some true } 19970312 = some 12 := by decide
example : capMonths World.base 19970312 = none := by decide

/-- 월말: 9. 30.에 만료하면 3월은 12. 31.까지, 2. 28.이면 5. 31.까지, 11. 30.이면 2. 28.까지다. -/
example : endAfterMonths 20200930 3 = 20201231 := by decide
example : endAfterMonths 20210228 3 = 20210531 := by decide
example : endAfterMonths 20201130 3 = 20210228 := by decide
example : endAfterMonths 20240115 3 = 20240415 := by decide

/-- 해지 통고 2010. 2. 1.: 2010. 7. 31.에는 효력이 있고 8. 1.에는 실효되어 있다(2012다71138의 날짜와 같다). -/
def noticeWorld (t : Date) : World :=
  { World.base with termExpired := some true, ext := some .openEnded, newAgreement := some false,
                    noticeOn := some 20100201, atDate := some t }
example : InForce (noticeWorld 20100731) :=
  ⟨rfl, Or.inr ⟨_, rfl, Or.inr (Or.inr rfl), Or.inr (Or.inl ⟨rfl, Or.inr ⟨_, 6, rfl, by decide, by decide⟩⟩)⟩⟩
example : Lapsed (noticeWorld 20100801) :=
  ⟨_, rfl, Or.inr (Or.inr rfl), Or.inr (Or.inl ⟨rfl, Or.inl ⟨_, 6, rfl, by decide, Or.inl (by decide)⟩⟩)⟩

/-- 반수: 100명 중 50명이면 충족, 49명이면 미달. -/
example : HalfMet { World.base with sameKindTotal := some 100, covered := some 50 } := Or.inr ⟨100, 50, rfl, rfl, by decide⟩
example : HalfFail { World.base with sameKindTotal := some 100, covered := some 49 } := Or.inr ⟨100, 49, rfl, rfl, by decide⟩
/-- 찬반투표의 과반수: 102명 중 53명 찬성은 과반수, 51명은 아니다. -/
example : MajorityYes { World.base with members := some 102, yes := some 53 } := Or.inr ⟨102, 53, rfl, rfl, by decide⟩
example : MajorityNo { World.base with members := some 102, yes := some 51, strikeUnit := some .whole, voteUnit := some .whole } :=
  Or.inr ⟨⟨_, rfl, rfl⟩, 102, 51, rfl, rfl, by decide⟩

/-- 조정기간: 일반사업에서 3. 1. 신청이면 3. 11.까지이고 3. 12.부터 조정을 거친 것이 된다. -/
example : dayNum 20200301 + mediationDays false < dayNum 20200312 := by decide
example : ¬ dayNum 20200301 + mediationDays false < dayNum 20200311 := by decide

/-- 개별교섭 동의 기한: 2012. 2. 7. 송달이면 2. 21.까지. -/
example : dayNum 20120221 ≤ dayNum 20120207 + 14 := by decide
example : ¬ dayNum 20120222 ≤ dayNum 20120207 + 14 := by decide

/-- 반례: 아무것도 말하지 않은 판결에서는 부정 결론이 하나도 나오지 않는다. -/
example : ¬ FormDefect World.base := by simp [FormDefect, OtherPartySigned, World.base]
/-- 다른 지방자치단체의 장이 서명했어도 사용자단체가 있었는지 모르면 흠이라고 하지 않는다. -/
example : ¬ FormDefect { World.base with employerSigner := some .otherGovernment } := by simp [FormDefect, OtherPartySigned, World.base]
/-- 노사협의회를 거친 합의는 단체협약으로 할 의사가 인정되어야 한다. -/
example : ¬ IsCba { World.base with forum := some .council, asCba := none } := by simp [IsCba]
example : ¬ Lapsed World.base := by simp [Lapsed, World.base]
example : ¬ NotPersists World.base := by simp [NotPersists, World.base]
example : ¬ NotExtended World.base := by simp [NotExtended, Ineligible, HalfFail, World.base]
example : ¬ NotBound World.base := by simp [NotBound, Ineligible, HalfFail, World.base]
/-- 조합원 범위: "5급 이상"을 뺀 협약에서 3급·4급은 들지 않고 6급은 걸리지 않는다. -/
example : Ineligible { World.base with excluded := some (.gradeUp 5), workers := some [.gradeUp 4, .gradeUp 3] } :=
  Or.inr ⟨_, _, rfl, rfl, by simp, by simp⟩
example : ¬ Ineligible { World.base with excluded := some (.gradeUp 5), workers := some [.gradeUp 6] } := by
  simp [Ineligible, World.base]
example : ¬ ProcedureBad World.base := by
  simp [ProcedureBad, VoteDefect, MajorityNo, VoteUnitOk, MediationMissing, World.base]
example : ¬ ArbitrationBan World.base := by simp [ArbitrationBan, World.base]
example : ¬ NoRepStatus World.base := by simp [NoRepStatus, World.base]
example : ¬ ConsentLate World.base := by simp [ConsentLate, World.base]
example : ¬ FairBreach World.base := by simp [FairBreach, World.base]
example : ¬ LockoutUnlawful World.base := by simp [LockoutUnlawful, Preemptive, World.base]
example : ¬ MayStay { World.base with entryLawful := some true } := by simp [MayStay, LockoutUnlawful, Preemptive, World.base]
/-- 조정을 거치지 않았다는 말만 있고 부당한 결과의 우려를 살피지 않았으면 어느 쪽 결론도 나오지 않는다. -/
example : ¬ ProcedureOk { World.base with strikeOn := some 20200301, mediationClosed := some false, voteHeld := some true } := by
  simp [ProcedureOk, VoteOk, VoteUnitOk, World.base]
/-- 조정기간을 연장했으면 10일이 지났어도 조정을 거친 것이 아니다. -/
example : ¬ MediationDone { World.base with strikeOn := some 20200320, mediationOn := some 20200301, publicService := some false, mediationExtended := some true, mediationClosed := some false } := by
  simp [MediationDone, World.base]
/-- 교섭이 진행 중인 동안만 이어지는 약정에서 교섭이 끝났으면 효력이 있다고 하지 않는다. -/
example : ¬ InForce { World.base with termExpired := some true, ext := some .whileTalks, newAgreement := some false, noticeGiven := some false, talksOngoing := some false, atDate := some 19900929 } := by
  simp [InForce, InTerm, World.base]
/-- 시작 전의 날은 유효기간 안이 아니다. -/
example : ¬ InTerm { World.base with concludedOn := some 20200101, termStart := some 20200101, agreedEnd := some 20211231, atDate := some 20191231 } := by
  simp [InTerm, InCap, World.base]
example : ¬ RemedyLate World.base := by simp [RemedyLate, World.base]

/-- 더한 규칙: 아무것도 말하지 않은 판결에서는 서지 않는다. -/
example : ¬ ReceiverDefect World.base := by simp [ReceiverDefect, World.base]
example : ¬ RatifyClauseVoid World.base := by simp [RatifyClauseVoid, World.base]
example : ¬ TerminationClauseVoid World.base := by simp [TerminationClauseVoid, World.base]
example : ¬ CannotApplyMediation World.base := by simp [CannotApplyMediation, World.base]
/-- 정리절차가 진행 중이 아니면 대표이사가 했다는 것만으로 흠이 되지 않고, 추인이 있었으면 흠이 아니다. -/
example : ¬ ReceiverDefect { World.base with employerSigner := some .representative, receiverApproval := some false } := by simp [ReceiverDefect]
example : ¬ ReceiverDefect { World.base with employerSigner := some .ceoInReorg, receiverApproval := some true } := by
  simp [ReceiverDefect]
/-- 반환시기의 약정이 있으면 이 법리로 사무실 사용관계가 남는다고 하지 않는다. -/
example : ¬ OfficeSurvivesLapse { World.base with lapseUndisputed := some true, clause := some .unionFacility, officeGiven := some true, officeReturnTerm := some true } := by
  simp [OfficeSurvivesLapse]
/-- 신고하지 않았는데 찬반투표도 없었으면 이 법리가 서지 않는다. -/
example : ¬ UnreportedOk { World.base with strikeReported := some false, voteHeld := some false } := by
  simp [UnreportedOk, ProcedureOk, VoteOk]
/-- 종전의 요구가 이미 타결되었으면 새 요구에 대한 조정을 생략할 수 없다. -/
example : ¬ AddedNoNewMediation { World.base with priorLawful := some true, priorUnsettled := some false, addedIssue := some true } := by
  simp [AddedNoNewMediation]
/-- 단일화 규정의 시행일부터는 각자 교섭을 요구할 수 있다고 하지 않는다. -/
example : ¬ SeparateBargaining { World.base with demandOn := some 20110701, industrialUnion := some true } := by
  simp [SeparateBargaining]
/-- 해지 통고 6월이 2010. 7. 1. 전에 지났으면 전임자 급여 조항의 효력이 이어지지 않는다. -/
example : ¬ OfficerPayKept { World.base with clause := some .unionOfficer, officerPay := some true, concludedOn := some 20081121, noticeOn := some 20091201 } := by
  rintro ⟨_, _, _, _, n, m, hn, hm, h, _⟩
  simp at hn
  subst hn
  simp [noticeMonths] at hm
  subst hm
  revert h; decide

end Tests

end VJK.Labor.CollectiveAgreement

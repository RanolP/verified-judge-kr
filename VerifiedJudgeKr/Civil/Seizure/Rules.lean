import VerifiedJudgeKr.Basic

/-!
# 압류금지채권·전부명령: 민사집행법 제227조~제231조·제235조·제246조, 구 민사소송법 대응 조문 (명제 규칙)

조문 원문은 싣지 않는다. 버전과 시행일은 `docs/seiz246/versions.md`, 법리의 출처는 `docs/seiz246/rules.json`에 있다.
구 민사소송법(2002. 7. 1. 전)의 대응 조문은 제557조(집행의 대상)·제561조(압류)·제563조(추심·전부명령)·
제564조(전부명령의 효과)·제568조의2(압류의 경합)·제579조(압류금지채권)·제579조의2(압류금지 범위의 변경)이다.
구 조문의 문언은 legalize-kr의 `kr/민사소송법/법률.md`(제547호·제1499호·제4201호·제5454호·제5592호)에서 확인했다.
제563조 제5항(경합한 전부명령의 무효)과 제568조의2(압류의 경합)는 제4201호(1990. 9. 1. 시행)로 생겼다. 그 전의 경합은
조문이 아니라 판례(78다1292 등)에 기댄다.

## 다루는 범위

* 한 채권자의 한 압류·전부명령(또는 압류명령)과 한 피압류채권을 본다.
* 채권양도의 대항요건, 제3채무자의 상계, 배당요구·배당이의의 절차, 추심명령 뒤의 당사자적격은 다루지 않는다.

## 모르는 사실

`Option` 필드의 `none`은 "판결문에 없음"이다. 규칙은 모르는 사실에서 어느 쪽 결론도 내지 않는다.
그래서 부정 결론(`NoOverlap`, `NotExempt`, `ImproperGround`)을 `¬ 긍정`이 아니라 따로 세운 명제로 둔다.
-/

namespace VJK.Civil.Seizure

/-! ## 원자 사실의 어휘 -/

/-- 다투어진 명령의 종류(사실). 확정과 경합의 규칙(제229조 제5항·제7항·제8항)은 전부명령에만 적용된다. -/
inductive OrderKind
  | transfer
  | collect
  | attachOnly
  deriving Repr, DecidableEq

/-- 압류된 채권의 종류(사실). -/
inductive Kind
  /-- 법령에 규정된 부양료·유족부조료(제246조 제1항 제1호). -/
  | alimony
  /-- 구호사업이나 제3자의 도움으로 계속 받는 수입(제2호). -/
  | aid
  /-- 병사의 급료(제3호). -/
  | soldier
  /-- 급료·연금·봉급·상여금·퇴직연금 등 급여채권(제4호). -/
  | wage
  /-- 퇴직금 등 급여채권(제5호, 2005. 7. 28. 전에는 제4호). -/
  | severance
  /-- 주택임대차보호법 제8조와 그 시행령에 따라 우선변제를 받을 수 있는 금액(제6호). -/
  | smallDeposit
  /-- 보험금·해약환급금·만기환급금(제7호). 보장성보험인지는 `maturity`·`premiums`로 본다. -/
  | insurance
  /-- 생계비계좌에 예치된 예금(제8호, 2026. 2. 1.부터). -/
  | livingAccount
  /-- 그 밖의 예금. 급여 등이 입금된 예금도 여기에 든다. -/
  | deposit
  /-- 사립학교법 제28조 제3항: 별도 계좌로 관리되는 수업료 기타 납부금 수입에 대한 예금. -/
  | schoolFeeAccount
  /-- 자동차손해배상 보장법: 피해자의 보험금 직접청구권·가불금·피해보상금 청구권. -/
  | autoDirectClaim
  /-- 건설업 법령: 도급금액 중 근로자에게 줄 노임에 상당하는 부분. -/
  | builderWages
  /-- 공무원연금법 등 다른 법률이 압류를 금지한 연금·급여를 받을 권리. -/
  | publicPension
  /-- 근로자퇴직급여 보장법 제7조: 퇴직연금제도의 급여를 받을 권리. -/
  | retirementPension
  /-- 국가·지방자치단체 등에 대한 보조금·지원금 청구권. -/
  | subsidy
  /-- 산업재해보상보험법(2008. 7. 1. 이후 시행된 판)의 보험급여(휴업급여 등)를 받을 권리. -/
  | workersComp
  /-- 주택 임대차보증금 반환채권. 소액보증금인지에 따라 갈리므로 이것만으로는 압류금지 여부가 정해지지 않는다. -/
  | leaseDeposit
  /-- 위 어디에도 들지 않는 채권(공사대금, 매매대금 등). 압류금지 여부가 다투어진 채권을 여기에 넣으면 순환이다. -/
  | ordinary
  deriving Repr, DecidableEq

/-- 전부명령이 제3채무자에게 송달될 때 피압류채권의 상태(사실). -/
inductive ClaimState
  /-- 채권이 있었다. -/
  | present
  /-- 기초 계약은 이미 있었으나 채권의 존부·액수가 확정되지 않았다(종료 전 임대차보증금, 완공 전 공사대금 등). -/
  | conditional
  /-- 기초 계약조차 아직 없는 장래 채권이다. -/
  | prospective
  /-- 채권이 없었다(발생하지 않았거나 이미 소멸·이전했다). -/
  | absent
  deriving Repr, DecidableEq

/-- 다른 채권자가 한 집행의 종류(사실). 담보권자가 담보권 실행으로 한 압류는 어휘에 없다. `attachment`로 적지 않는다. -/
inductive RivalKind
  | attachment
  | provisional
  /-- 국세징수법 등에 따른 체납처분 압류. -/
  | tax
  /-- 배당요구. -/
  | demand
  deriving Repr, DecidableEq

/-- 다른 집행이 제3채무자에게 송달된 때를 전부명령의 송달과 견준 것(판결문이 순서를 직접 말한 경우). -/
inductive Timing
  | before
  | same
  | after
  deriving Repr, DecidableEq

/-- 다른 집행이 효력을 잃은 때(취하 통지·취소 통지가 제3채무자에게 송달된 때). -/
inductive Lapse
  /-- 전부명령 송달 전. -/
  | before
  /-- 전부명령 송달 뒤. -/
  | after
  /-- 그 날짜. -/
  | on (d : Date)
  /-- 앞선 전부명령이 확정되어 그 부분의 채권이 이미 그 채권자에게 옮겨 갔다. -/
  | transferred
  /-- 추심채권자가 추심의 소에서 청구액을 줄였을 뿐이고, 법원에 추심권의 포기를 서면으로 신고해 그 등본이 송달된 일이
  없다(사실). 이것으로 효력을 잃는지는 `Rival.lapsed`가 정한다. -/
  | waiverUnfiled
  deriving Repr, DecidableEq

/-- 판결이 압류 경합과 관련해 든 다른 채권자의 집행 하나. -/
structure Rival where
  kind : RivalKind
  /-- 피압류채권의 전부를 압류했는지. 판결문이 액수를 한정하지 않고 "그 채권을 압류"라고 하면 `some true`,
  일부만 압류했으면 `some false`, 알 수 없으면 `none`.
  [법리 unlimited_whole] 피압류채권의 액수에 제한을 두지 않은 압류의 효력은 채권 전액에 미친다(91다12233). -/
  whole : Option Bool := none
  /-- 압류액. 판결문에 없으면 `none`. -/
  amount : Option Won := none
  /-- 전부명령 송달과의 선후. 판결문이 날짜만 말하면 `none`으로 두고 `date`에 적는다. -/
  timing : Option Timing := none
  /-- 제3채무자에게 송달된 날. 배당요구는 배당요구를 한 날이다. -/
  date : Option Date := none
  /-- 효력을 잃은 때. 판결문에 실효를 말하는 구절이 없으면 `none`(효력이 이어진다). -/
  lapse : Option Lapse := none
  deriving Repr, DecidableEq

/-- 명령의 잘못을 고친 경정결정의 종류(사실). -/
inductive Rectified
  /-- 추심명령을 전부명령으로 고쳤다. -/
  | collectToTransfer
  /-- 제3채무자의 표시를 사망자에서 상속인으로 고쳤다. -/
  | deadToHeir
  deriving Repr, DecidableEq

/-- 판결이 판단한 "전부명령이 무효다"라는 사유. -/
inductive Objection
  /-- 다른 압류·가압류·배당요구와 경합한다. -/
  | overlap
  /-- 피압류채권이 압류금지채권이다. -/
  | exemption
  /-- 집행채권이 전부명령 전에 소멸했거나 처음부터 없었다. -/
  | execClaimGone
  /-- 피압류채권에 양도금지 특약이 있다. -/
  | noAssignClause
  /-- 집행채권자가 곧 제3채무자다. -/
  | selfDebtor
  deriving Repr, DecidableEq

/-- 압류·전부명령에 대한 즉시항고의 사유. -/
inductive Ground
  /-- 집행채권의 소멸·부존재·이전 같은 실체상의 사유. -/
  | execClaimGone
  /-- 채무자가 피압류채권이 존재하지 않는다고 항고했다. 제3채무자의 항고는 다루지 않는다. -/
  | claimAbsentByDebtor
  /-- 면책결정이 확정되었다. -/
  | dischargeFinal
  /-- 집행증서가 무권대리인의 촉탁으로 작성되었다. -/
  | deedUnauthorized
  /-- 집행권원이 된 (가집행선고부) 재판이 취소되어 집행력을 잃었다. -/
  | titleCancelled
  /-- 집행을 허가하지 않는 취지의 집행력 있는 재판의 정본을 제출했다(제49조 제1호). -/
  | execBarred
  /-- 신청 전에 이미 그 집행권원에 기한 강제집행이 정지되어 있었다. -/
  | stayedBefore
  /-- 전부명령 뒤에 제49조 제2호·제4호의 서류를 제출했고 그 집행정지가 아직 결말나지 않았다. -/
  | stayDocument
  /-- 전부명령 확정 전에 채무자에 대한 개인회생절차가 개시되었고 그 절차가 폐지되지 않았다. -/
  | rehabOpened
  deriving Repr, DecidableEq

/-- 가목(채권자의 해지) 말고 보험계약을 해지한 사람(사실). -/
inductive SurrenderBy
  /-- 채무자(보험계약자) 본인. -/
  | debtor
  /-- 채무자의 파산관재인. -/
  | trustee
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. -/
structure World where
  -- 명령과 송달
  /-- 다투어진 명령의 종류. -/
  order : Option OrderKind
  /-- 판결이 1990. 9. 1. 전의 구 민사소송법(종전 규정)을 이 사건에 적용한다고 말했다. -/
  oldLaw : Option Bool
  /-- 압류·전부명령 신청이 접수된 날. -/
  filed : Option Date
  /-- 명령이 발령된 날. -/
  ordered : Option Date
  /-- 명령이 제3채무자에게 송달된 날. -/
  servedOn : Option Date
  /-- 명령이 제3채무자에게 송달되었는지(날짜가 없을 때). -/
  thirdServed : Option Bool
  /-- 명령이 채무자에게 송달되었는지. -/
  debtorServed : Option Bool
  /-- 명령이 확정되었는지. `some false`는 확정되지 않았다고 인정된 것이다(즉시항고가 계속 중인 경우 포함).
  즉시항고가 없던 구법의 명령에는 쓰지 않는다. -/
  final : Option Bool
  /-- 민사집행법(2002. 7. 1. 시행)이 적용된 사건이다. -/
  execAct : Option Bool
  /-- 전부명령의 효력에 영향을 주는 경정결정. 판결문에 없으면 `none`. -/
  rectified : Option Rectified
  /-- 경정결정이 제3채무자에게 송달된 날. -/
  rectServedOn : Option Date
  /-- 사망자를 제3채무자로 적어 보낸 명령 정본을 그 상속인이 실제로 받은 날. -/
  heirReceivedOn : Option Date := none
  -- 피압류채권
  /-- 압류된 채권의 종류. -/
  kind : Option Kind
  /-- 전부명령 송달 당시 채권의 상태. -/
  claim : Option ClaimState
  /-- 장래 채권의 발생 기초인 법률관계가 이미 있어 채권을 특정할 수 있다. -/
  hasBasis : Option Bool
  /-- 장래 채권에 권면액이 있다. -/
  hasFaceValue : Option Bool
  /-- [평가] 장래 채권이 가까운 장래에 발생할 것이 상당한 정도로 기대된다. -/
  expected : Prop
  /-- 전부명령 송달 당시의 (계약상) 채권액 가운데 압류할 수 있는 부분. 나중에 확정된 액수가 아니다
  ([법리 overlap_at_service] 95다4681, 98다15439). 동시에 송달된 채권양도액은 빼지 않는다([법리 co_service] 2001다68839). -/
  claimAmount : Option Won
  /-- 이 채권자의 압류액. -/
  seized : Option Won
  /-- 이 채권자가 채권 전부를 압류했다. -/
  seizedWhole : Option Bool
  /-- 전부명령이 효력을 낸 뒤 채권의 전부 또는 일부가 존재하지 않는 것으로 확정되었다. -/
  laterAbsent : Option Bool
  -- 경합
  /-- 판결이 든 다른 채권자의 집행 목록. -/
  rivals : List Rival
  /-- 이 채권자가 저당권의 물상대위 등 담보권 실행의 방법으로 전부명령을 받았다. 우선변제권자라도 집행권원에 기한
  강제집행으로 받았으면 `some true`가 아니다(90다카24816). 판결문에 표기가 없으면 `none`. -/
  priority : Option Bool
  -- 압류금지
  /-- 다른 법률의 압류금지 조항이 당시 시행되고 있었다. -/
  banInForce : Option Bool
  /-- 보조금의 근거 법령이 정한 용도 밖의 사용을 금지한다. -/
  useRestricted : Option Bool
  /-- 국가나 지방자치단체가 특정한 사업의 육성이나 재정상의 원조 같은 공공목적으로 지급하는 돈이다. -/
  publicAid : Option Bool := none
  /-- 근거 법령이 용도 밖의 사용이나 부정한 수급에 형사처벌·환수 같은 제재를 둔다. -/
  misuseSanction : Option Bool := none
  /-- 채무자의 예금 등 개인별 잔액의 합계. 생계비계좌의 예금은 뺀다. -/
  balance : Option Won
  /-- 제195조 제3호로 압류하지 못한 금전과 생계비계좌 예금의 합계(시행령 제7조 단서의 공제). -/
  otherExempt : Option Won
  /-- 채무자가 자연인이다. -/
  naturalPerson : Option Bool
  /-- 압류된 채권(예금 포함)이 사립학교 기본재산이다. 판결문에 기본재산이라는 표기가 없으면 `none`. -/
  basicProperty : Option Bool
  /-- 판결이 적용한 제246조(또는 시행령) 개정규정의 시행일. 신청일이 판결문에 없을 때 쓴다.
  개정규정은 시행 뒤에 접수된 신청부터 적용되므로 신청일은 이 날 이후다. -/
  version246 : Option Date
  /-- 보험가입 때 예정된 만기환급금. -/
  maturity : Option Won
  /-- 납입보험료 총액. -/
  premiums : Option Won
  /-- 채권자가 해지권을 대위행사하거나 추심·전부명령을 받아 해지해 생기는 해약환급금이다. -/
  creditorSurrender : Option Bool
  -- 그 밖의 실체 사유
  /-- 집행채무자로 적힌 상속인이 적법하게 상속을 포기했다. -/
  renounced : Option Bool
  /-- 상속포기 신고가 수리된 날. -/
  renouncedOn : Option Date := none
  /-- 집행권원 자체가 무효다(집행증서가 무권대리인의 촉탁으로 작성된 경우 등). -/
  titleVoid : Option Bool
  /-- 집행채권이 개인회생채권자목록에 적힌 개인회생채권이다. -/
  rehabListed : Option Bool
  /-- 변제계획이 인가되었는지. -/
  planApproved : Option Bool
  /-- 변제계획이나 인가결정이 이 전부명령에 대해 다르게 정했다. 판결문에 표기가 없으면 `none`. -/
  planOtherwise : Option Bool
  /-- 피압류채권이 개인회생재단에 속한다. -/
  inEstate : Option Bool
  /-- 면책결정이 확정된 뒤에 이 명령이 신청되어 발령되었다. -/
  afterDischarge : Option Bool
  /-- 판결이 판단한 무효 사유 목록. -/
  objections : List Objection
  /-- 즉시항고의 사유. -/
  ground : Option Ground
  -- 2027-01에 더한 필드. 기본값은 모두 "모름"이다.
  /-- 해지된 보험이 보장성보험이라는 데 다툼이 없다. -/
  protective : Option Bool := none
  /-- 채권자가 아닌 사람이 보험계약을 해지했다. -/
  surrenderBy : Option SurrenderBy := none
  /-- 해약환급금의 액수. -/
  refund : Option Won := none
  /-- 채무자가 파산선고를 받은 날. -/
  estateOn : Option Date := none
  /-- 압류금지채권의 돈이 이미 지급되어 예금계좌에 입금되었다. `some false`는 앞으로 지급될 것이다. -/
  paidOut : Option Bool := none
  /-- 예금이 학교법인 기본재산에 편입되었다고 볼 자료가 있는지. `some false`는 아무 자료가 없다고 인정된 것이다. -/
  basicShown : Option Bool := none
  /-- 법원이 채무자와 채권자의 생활 상황 등을 고려해 압류명령을 취소했다. -/
  modifiedForHardship : Option Bool := none
  /-- 압류명령의 취소(압류금지 범위의 변경)를 구하는 채무자의 신청이 있었는지. -/
  modRequested : Option Bool := none
  /-- 피압류채권의 채권자가 여럿인데 그 가운데 한 사람만 집행채무자로 했다. -/
  oneOfCreditors : Option Bool := none
  /-- [평가] 여러 채권자의 그 채권이 불가분채권이다. -/
  indivisible : Prop := False
  /-- 다른 채권자가 해약환급금 채권에 대한 추심명령을 받았다. -/
  surrenderCollected : Option Bool := none
  /-- 그 추심채권자가 제3채무자에게 추심금의 지급을 구하는 서면(소장, 송금요청서 등)을 보내 도달했다. 그 서면에 해지의 의사가
  담겨 있는지는 `InsuranceClaimGone`의 법리가 정한다. -/
  collectDemandSent : Option Bool := none
  /-- 보험금 채권의 압류·전부 말고 다른 사정으로 채무자의 해지권 행사가 금지·제한되어 있다. 적히지 않았으면 `none`. -/
  terminationBarred : Option Bool := none
  /-- 도급인(제3채무자)이 공사대금 중 임금 상당액을 수급인의 근로자에게 직접 지급하기로 수급인과 약정한 날. -/
  directPayAgreed : Option Date := none
  /-- 그 약정에 따라 근로자에게 임금 상당액을 지급했다. -/
  directPaid : Option Bool := none
  /-- 추심의 소의 원고(채권자)가, 예금 잔액과 제195조 제3호로 압류하지 못한 금전의 합계가 기준액을 넘는다는 것(압류금지채권이
  아니라는 것)을 증명하지 못했다. -/
  excessUnproven : Option Bool := none
  /-- 압류가 경합한 뒤 제3채무자가 제248조 제1항에 따라 집행공탁을 했다. -/
  execDeposited : Option Bool := none
  /-- 피압류채권이 계속적 수입채권이다. -/
  periodicIncome : Option Bool := none
  /-- 압류·가압류 금액의 합이 이 압류 때까지 발생한 채권 총액을 넘는다. -/
  sumExceeds : Option Bool := none
  /-- 압류의 효력이 미치는 채권의 발생 시기를 특별히 제한해 명시했다. -/
  periodLimited : Option Bool := none
  /-- 저당권자가 물상대위권을 행사해 이 압류 및 추심(전부)명령을 받았다. -/
  subrogation : Option Bool := none
  /-- 그 신청서에 이자·지연손해금 등 부대채권을 신청일 무렵까지의 확정금액으로 적었다. -/
  accessoryFixed : Option Bool := none
  /-- 제3채무자의 공탁 등으로 배당절차가 개시되었다. -/
  distributionOpened : Option Bool := none
  /-- [평가] 저당권자가 신청일까지의 부대채권만 배당받겠다는 의사를 명확히 표시했다는 등의 특별한 사정이 있다. -/
  accessoryWaived : Prop := False
  /-- 문제 된 행위(기소된 행위)가 이 채권의 수령 방법을 바꾸는 등 이 채권을 대상으로 한 것이다. -/
  actOnClaim : Option Bool := none
  /-- 집행채권이 약속어음금 채권이다. -/
  noteClaim : Option Bool := none
  /-- 그 약속어음이 원인채무의 담보로(또는 지급을 위하여) 채권자에게 발행·교부된 것이다. -/
  noteForDebt : Option Bool := none

/-! ## 시기

* 확정되어야 효력이 생기는 제도와 즉시항고는 1990. 1. 13. 법률 제4201호(1990. 9. 1. 시행)로 들어왔다.
  부칙 제3조 제2항은 시행 전에 신청된 집행사건을 종전 규정에 따르게 한다. 기준은 신청일이다.
* 명령이 나온 날이나 송달된 날이 시행 전이면 신청도 시행 전이다. 거꾸로는 서지 않는다. -/

/-- 날짜가 알려져 있고 `c`보다 앞선다. -/
def Before (o : Option Date) (c : Date) : Prop := ∃ d, o = some d ∧ d < c

/-- 신청이 `c` 전에 접수되었다. -/
def FiledBefore (w : World) (c : Date) : Prop :=
  Before w.filed c ∨ Before w.ordered c ∨ Before w.servedOn c

/-- 어느 버전의 규정을 적용할지 정하는 날이다: 신청일 또는 판결이 적용한 개정규정의 시행일. -/
def AsOf (w : World) (d : Date) : Prop := w.filed = some d ∨ (w.filed = none ∧ w.version246 = some d)

/-- 신청이 `c` 이후에 접수되었다. 명령일만으로는 서지 않는다. -/
def FiledFrom (w : World) (c : Date) : Prop := ∃ d, AsOf w d ∧ c ≤ d

/-- 확정이 필요 없던 구 민사소송법이 적용된다. -/
def OldProcedure (w : World) : Prop := FiledBefore w 19900901 ∨ w.oldLaw = some true

/-- 확정되어야 효력이 생기는 법이 적용된다. -/
def NewProcedure (w : World) : Prop := FiledFrom w 19900901 ∨ w.execAct = some true

/-! ## 압류와 전부명령의 성립: 제227조 제2항·제3항, 제229조 제3항·제4항·제7항 -/

/-- 효력이 문제되는 송달일.
[법리 rectified_retro] 경정결정이 확정되면 원칙으로 당초 명령이 제3채무자에게 송달된 때로 거슬러 올라가 효력이
생긴다(99다42346, 2016다38658). 제3채무자가 볼 때 당초 결정의 동일성을 실질적으로 바꾼 경우는 예외다.
[법리 dead_third_party] 이미 사망한 제3채무자의 표시를 상속인으로 고치는 것은 명백한 표시 잘못의 시정이어서 허용되고
그 예외에 들지 않는다(95다15667, 2025마7365).
[법리 heir_receipt] 사망자에게 한 송달은 무효이나 상속인이 정본을 실제로 받으면 그때 상속인에게 송달된 것이 된다(95다15667).
[법리] 추심명령을 전부명령으로 고친 것처럼 내용을 실질적으로 바꾼 경정은 거슬러 올라가지 않고 경정결정이
송달된 때 효력이 생긴다(2000다72589). -/
def serviceDate (w : World) : Option Date :=
  match w.rectified with
  | some .collectToTransfer => w.rectServedOn
  | some .deadToHeir => w.heirReceivedOn
  | none => w.servedOn

/-- 제3채무자에게 송달되었다. -/
def ServedThird (w : World) : Prop :=
  (∃ d, serviceDate w = some d) ∨ (w.rectified ≠ some .collectToTransfer ∧ w.thirdServed = some true)

/-- 전부명령이 더 다툴 수 없게 되어 효력이 생길 수 있다. 구법에서는 채무자와 제3채무자에 대한 송달로 족하다. -/
def Settled (w : World) : Prop :=
  w.final = some true ∨ (OldProcedure w ∧ ServedThird w ∧ w.debtorServed = some true)

/-- 피압류채권이 전부될 수 있는 상태다.
[법리 conditional_claim] 존부나 액수가 불확실해도 기초 계약이 있으면 된다(84마13, 99다70716). 그 밖의 장래 채권은 기초인 법률관계가 있어
특정할 수 있고 권면액이 있으며 가까운 장래에 발생할 것이 상당한 정도로 기대되어야 한다(2002다7527). -/
def ClaimFit (w : World) : Prop :=
  w.claim = some .present ∨ w.claim = some .conditional ∨
  (w.claim = some .prospective ∧ w.hasBasis = some true ∧ w.hasFaceValue = some true ∧ w.expected)

/-- 전부명령의 본문 요건을 갖췄다: 제3채무자 송달, 확정, 피압류채권의 존재.
막는 사유(경합·압류금지 등)가 없다는 것까지 말하지는 않는다. -/
def Perfected (w : World) : Prop := w.order = some .transfer ∧ ServedThird w ∧ Settled w ∧ ClaimFit w

/-! ## 압류의 경합: 제229조 제5항, 제235조 (구 민사소송법 제563조 제5항, 제568조의2) -/

/-- 날짜 `a`가 `b`보다 앞인지. 같은 날이면 선후를 모른다. -/
def precedes (a b : Date) : Option Bool :=
  if a < b then some true else if b < a then some false else none

/-- 전부명령 송달 때까지 그 집행이 효력을 냈는지. 동시에 송달된 것도 든다([법리 co_service] 2001다68839).
송달된 뒤의 집행은 전부명령의 효력에 영향을 주지 못한다(제229조 제5항, 구 민사소송법 제563조 제5항.
[법리 later_seizure] 그 조항이 없던 때도 같고 체납처분 압류도 같다: 95다4681, 96다5179). -/
def Rival.arrived (w : World) (r : Rival) : Option Bool :=
  match r.timing with
  | some .before => some true
  | some .same => some true
  | some .after => some false
  | none =>
    match r.date, serviceDate w with
    | some a, some b => precedes a b
    | _, _ => none

/-- 전부명령 송달 전에 효력을 잃었는지.
[법리] 신청을 취하해도 취하 통지가 제3채무자에게 송달되어야 효력이 없어진다(2000다19373).
[법리 prior_transfer] 앞선 전부명령이 확정되면 그 부분은 이미 옮겨 갔으므로 뒤의 전부명령과 경합하지 않는다(2004다29354).
추심권의 포기는 법원에 서면으로 신고하고 그 등본이 제3채무자와 채무자에게 송달되어야 한다(구 민사소송법 제573조 제2항,
민사집행법 제240조 제2항). 추심의 소에서 청구액을 줄인 것은 소의 일부취하일 뿐 포기가 아니어서(83다카450) 압류는 이어진다. -/
def Rival.lapsed (w : World) (r : Rival) : Option Bool :=
  match r.lapse with
  | none => some false
  | some .before => some true
  | some .transferred => some true
  | some .after => some false
  | some .waiverUnfiled => some false
  | some (.on d) =>
    match serviceDate w with
    | some b => precedes d b
    | none => none

/-- 전부명령이 송달될 때 그 집행이 살아 있었는지. -/
def Rival.live (w : World) (r : Rival) : Option Bool :=
  match r.arrived w, r.lapsed w with
  | some false, _ => some false
  | _, some true => some false
  | some true, some false => some true
  | _, _ => none

/-- 살아 있는 것으로 확인된 다른 압류액의 합. 액수를 모르는 것은 0으로 두어 아래쪽으로 어림한다. -/
def liveSum (w : World) : List Rival → Won
  | [] => 0
  | r :: rs => (if r.live w = some true then r.amount.getD 0 else 0) + liveSum w rs

/-- 채권의 일부만 특정해 한 체납처분 압류다. -/
def Rival.PartTax (r : Rival) : Prop := r.kind = .tax ∧ r.whole ≠ some true

instance (r : Rival) : Decidable r.PartTax := inferInstanceAs (Decidable (_ ∧ _))

/-- 압류가 경합되어 전부명령 전체가 효력이 없다.
* [법리 overlap_void] 압류나 가압류가 경합한 뒤에 그 가운데 한 사람이 받은 전부명령은 무효다. 1990. 9. 1.부터는
  제229조 제5항(구 민사소송법 제563조 제5항)이 직접 정하고, 그 전에는 판례다(78다1292, 87다카546).
* 송달 때까지 살아 있는 다른 집행이 있고,
* 그것이 채권 전부에 대한 것이거나 배당요구이거나, 이 채권자가 채권 전부를 압류했거나(제235조 제2항),
  압류액의 합이 송달 당시의 채권액을 넘는다(제235조 제1항, 구 민사소송법 제568조의2 제1항).
* [법리 overlap_sum] 합이 채권액을 넘지 않으면 경합이 아니다(제235조 제1항, 2001다68839). 장래의 불확정채권도 송달 당시의 계약상
  채권액으로 견준다(95다4681, 98다15439).
* [법리] 체납처분 압류도 제229조 제5항의 다른 채권자의 압류다(2013다203833). 다만 채권의 일부에 대한 체납처분
  압류는 전부로 확장되지 않으므로(91다12233) 전체를 무효로 만들지 않는다(`PartOverlap`).
* 담보권 실행의 방법으로 받은 전부명령에는 적용하지 않는다. 판결문에 그런 표기가 없어야 이 명제가 선다. -/
def OverlapVoid (w : World) : Prop :=
  w.order = some .transfer ∧ w.priority ≠ some true ∧
  ((∃ r, r ∈ w.rivals ∧ r.live w = some true ∧
      (r.whole = some true ∨ r.kind = .demand ∨ (w.seizedWhole = some true ∧ r.kind ≠ .tax))) ∨
   ((∃ r, r ∈ w.rivals ∧ r.live w = some true) ∧ (∀ r, r ∈ w.rivals → ¬ r.PartTax) ∧
     ∃ c s, w.claimAmount = some c ∧ w.seized = some s ∧ c < s + liveSum w w.rivals))

/-- 전부명령이 앞선 체납처분 압류액 `n`만큼만 효력이 없고 나머지에서는 효력이 있다.
[법리 tax_partial] 채권의 일부를 특정한 체납처분 압류는 전부로 확장되지 않는다(91다12233). [법리 tax_seizure] 체납처분
압류도 다른 채권자의 압류다(2013다203833). 이 채권자가 채권 전액을 압류했고 다른 집행이 모두 채권의 일부에 대한 체납처분 압류이며
액수를 모두 알 때만 선다. 이 채권자가 일부만 압류한 경우는 판결이 말하지 않아 옮기지 않았다. -/
def PartOverlapBy (w : World) (n : Won) : Prop :=
  w.order = some .transfer ∧ w.priority ≠ some true ∧ w.rivals ≠ [] ∧ w.seizedWhole = some true ∧
  (∀ r, r ∈ w.rivals → r.live w = some true ∧ r.kind = .tax ∧ r.whole = some false ∧ ∃ a, r.amount = some a) ∧
  n = liveSum w w.rivals ∧ 0 < n ∧
  ∃ c, w.claimAmount = some c ∧ n < c

/-- 전부명령이 일부에서만 효력이 없다. -/
def PartOverlap (w : World) : Prop := ∃ n, PartOverlapBy w n

/-- 판결이 든 다른 집행으로는 전부명령이 무효가 되지 않는다. 필요한 사실이 모두 알려져야 선다.
판결이 든 집행이 없으면 서지 않는다.
* [법리 priority] 담보권 실행의 방법으로 받은 전부명령이고 다른 집행이 모두 일반채권자의 압류·가압류이거나
  (2008다65396, 2008다34668),
* 다른 집행이 모두 송달 뒤에 왔거나 송달 전에 효력을 잃었거나,
* [법리 overlap_sum] 압류액을 모두 알고 그 합이 송달 당시의 채권액을 넘지 않는다(제235조 제1항). 앞선 전부명령으로 일부가 옮겨 갔으면 남은 채권액과
  견주어야 하므로 이 갈래를 쓰지 않는다. -/
def NoOverlap (w : World) : Prop :=
  w.rivals ≠ [] ∧
  ((w.priority = some true ∧ ∀ r, r ∈ w.rivals → r.kind = .attachment ∨ r.kind = .provisional) ∨
  (∀ r, r ∈ w.rivals → r.live w = some false) ∨
  ((∀ r, r ∈ w.rivals → r.live w = some false ∨
      (r.live w = some true ∧ r.whole = some false ∧ r.kind ≠ .demand ∧ ∃ a, r.amount = some a)) ∧
    w.seizedWhole ≠ some true ∧ (∀ r, r ∈ w.rivals → r.lapse ≠ some .transferred) ∧
    ∃ c s, w.claimAmount = some c ∧ w.seized = some s ∧ s + liveSum w w.rivals ≤ c))

/-! ## 압류금지채권: 제246조 (구 민사소송법 제579조) -/

/-- 압류가 금지되는 범위. -/
inductive Scope
  | whole
  /-- 2분의 1. -/
  | half
  /-- 그 금액까지. -/
  | upTo (n : Won)
  | nothing
  deriving Repr, DecidableEq

/-- 제246조 제1항 제4호 단서의 최저금액과 생계비 예금(현행 제9호)의 금액이 바뀌는 날과 금액.
시행 이후 접수된 압류명령 신청부터 적용한다
(예금은 법률 제10539호 부칙 ②, 시행령 제29603호·제36056호 부칙 제2조. 급여의 하한은 시행령 제23004호 부칙 제2조부터). -/
def livingFloor (filed : Date) : Option Won :=
  if filed < 20110706 then none
  else if filed < 20190401 then some 1500000
  else if filed < 20260201 then some 1850000
  else some 2500000

/-- 급여채권(월액 `m`) 가운데 압류하지 못하는 금액. 단서의 하한·상한은 2005. 7. 28.부터다.
2005. 7. 28.~2011. 7. 5. 신청의 하한액은 옛 시행령 원문을 확인하지 못해 `none`으로 둔다. 상한 300만 원은
현행 시행령 제4조의 것이다. -/
def wageExempt (filed : Date) (m : Won) : Option Won :=
  if filed < 20050728 then some (m / 2)
  else match livingFloor filed with
    | none => none
    | some f =>
      if m / 2 < f then some (if m < f then m else f)
      else if m / 2 ≤ 3000000 then some (m / 2)
      else some (3000000 + (m / 2 - 3000000) / 2)

/-- 압류가 금지되는 범위에 관한 규칙. 사실이 모자라면 어떤 범위도 서지 않는다. -/
inductive ExemptScope (w : World) : Scope → Prop
  | alimony : w.kind = some .alimony → ExemptScope w .whole
  | aid : w.kind = some .aid → ExemptScope w .whole
  | soldier : w.kind = some .soldier → ExemptScope w .whole
  /-- 하한·상한이 없던 때의 급여는 2분의 1이다. 부칙에 압류명령의 적용례가 없어
  제3채무자에 대한 송달까지 시행 전에 끝난 경우만 옮겼다. -/
  | wageOld : w.kind = some .wage → Before w.servedOn 20050728 → ExemptScope w .half
  /-- 퇴직금은 시기와 관계없이 2분의 1이다. -/
  | severance : w.kind = some .severance → ExemptScope w .half
  /-- 제6호는 2010. 7. 23. 법률 제10376호 공포일부터다. -/
  | smallDeposit : w.kind = some .smallDeposit → FiledFrom w 20100723 → ExemptScope w .whole
  /-- 제246조의2의 생계비계좌는 2026. 2. 1. 이후 신청부터다(법률 제20733호 부칙 제2조). -/
  | livingAccount : w.kind = some .livingAccount → FiledFrom w 20260201 → ExemptScope w .whole
  /-- 생계비 예금: 자연인의 잔액이 기준액에서 공제액을 뺀 금액 이하면 전부를 압류하지 못한다
  (법률 제10539호 부칙 ②, 2011. 7. 6.; 시행령 제7조와 그 단서). -/
  | depositSmall {d : Date} {f b o : Won} : w.kind = some .deposit → w.naturalPerson = some true → AsOf w d →
      livingFloor d = some f → w.balance = some b → w.otherExempt = some o → b ≤ f - o → ExemptScope w .whole
  /-- 잔액이 그 금액을 넘으면 그 금액까지 압류하지 못한다. -/
  | depositLarge {d : Date} {f b o : Won} : w.kind = some .deposit → w.naturalPerson = some true → AsOf w d →
      livingFloor d = some f → w.balance = some b → w.otherExempt = some o → 0 < f - o → f - o < b →
      ExemptScope w (.upTo (f - o))
  /-- [법리] 압류금지채권의 돈이 예금계좌에 들어가면 그 예금은 압류금지채권이 아니다(96마1302, 99마4857).
  생계비 예금 조항이 생기기 전의 신청이면 금지되는 부분이 없다. 사립학교 기본재산인 예금은 따로 제한되므로
  뺀다(2002마2209). -/
  | depositOld : w.kind = some .deposit → w.basicProperty ≠ some true → FiledBefore w 20110706 → ExemptScope w .nothing
  /-- 시행령 제6조 제1항 제3호 가목: 채권자가 해지해 생기는 보장성보험의 해약환급금(2011. 7. 6. 이후 신청).
  [법리] 만기환급금이 납입보험료 총액을 넘지 않으면 보장성보험이다(2015다50286). 넘어도 보장성보험일 수 있는
  예외와 제6조 제1항의 나머지 호는 옮기지 않았다. -/
  | insurance {m p : Won} : w.kind = some .insurance → w.creditorSurrender = some true →
      w.maturity = some m → w.premiums = some p → m ≤ p → FiledFrom w 20110706 → ExemptScope w .whole
  /-- 다른 법률이 압류를 금지한 채권(건설업법 제55조·건설산업기본법 제88조의 노임 상당 공사대금 등). -/
  | special {k : Kind} : w.kind = some k →
      k ∈ [Kind.schoolFeeAccount, .autoDirectClaim, .builderWages, .publicPension, .retirementPension] →
      w.banInForce = some true → ExemptScope w .whole
  /-- [법리 subsidy_nature] 특정한 사업의 육성이나 재정상의 원조를 위해 지급되고, 용도 밖의 사용이 금지되며, 위반에 제재가 있는
  보조금은 국가·지방자치단체와 보조사업자 사이에서만 수수·결제되어야 하므로 성질상 양도할 수 없어 압류하지 못한다
  (96마1302, 2006다33586, 2008마1440). 판례는 근거 법령의 취지까지 함께 보므로, 세 사정이 모두 있는 경우만 옮겼다. -/
  | subsidy : w.kind = some .subsidy → w.publicAid = some true → w.useRestricted = some true →
      w.misuseSanction = some true → ExemptScope w .whole
  | ordinary : w.kind = some .ordinary → w.basicProperty ≠ some true → ExemptScope w .nothing
  /-- 산업재해보상보험법 제88조 제2항(2008. 7. 1. 시행): 보험급여를 받을 권리는 압류할 수 없다. -/
  | workersComp : w.kind = some .workersComp → ExemptScope w .whole
  /-- 근로자퇴직급여 보장법 제7조는 퇴직연금제도의 급여를 받을 권리의 양도를 금지한다(2022. 4. 14.부터는 압류 금지도 적는다).
  [법리 assign_banned] 양도가 금지된 채권은 강제집행의 대상이 될 수 없다(96마1302, 2006다33586, 2013다71180 s6).
  [법리 pension_whole] 퇴직급여법의 퇴직연금채권은 2분의 1만 금지하는 제246조 제1항 제4호와 달리 전액의 압류가 금지된다
  (2013다71180 s10, 2022다285097). -/
  | retirementAssignBan : w.kind = some .retirementPension → ExemptScope w .whole
  /-- 시행령 제6조 제1항 제3호 나목: 보장성보험의 해약환급금 가운데 가목(채권자의 대위 해지, 추심·전부채권자의 해지) 외의
  사유로 생긴 것은 150만 원까지 압류하지 못한다(대통령령 제23004호, 2011. 7. 6.~2026. 1. 31.). 여기서는 환급금이 150만 원을
  넘는 경우만 옮겼다. [법리 trustee_surrender] 파산관재인의 해지는 가목이 아니라 나목이다(2023다240466 s16·s17). 파산에서는 파산선고일로
  시기를 본다. 보험계약이 둘 이상이면 합산한다는 제2항은 옮기지 않았다. -/
  | surrenderOther {d : Date} {c : SurrenderBy} {r : Won} : w.kind = some .insurance → w.protective = some true →
      w.surrenderBy = some c → (AsOf w d ∨ w.estateOn = some d) →
      20110706 ≤ d → d < 20260201 → w.refund = some r → 1500000 < r → ExemptScope w (.upTo 1500000)
  /-- [법리 school_account] 사립학교법 제29조와 시행령·재무회계규칙의 교비회계 규정은 학교법인의 내부관계를 규율하는 단속규정이어서,
  수업료 등 교비회계 수입을 예치한 예금이라도 압류할 수 있다(96마1302, 86다카2389, 91마229). 기본재산에 편입되었다고 볼
  자료가 없을 때만 쓴다. 수업료 등 납부금 수입 예금의 압류를 금지한 사립학교법 제28조 제3항이 생긴 1999. 1. 21. 전에
  신청된 경우다. -/
  | schoolDeposit : w.kind = some .deposit → w.basicShown = some false → FiledBefore w 19990121 →
      ExemptScope w .nothing

/-- 채권 전부가 압류금지채권이다. -/
def Exempt (w : World) : Prop := ExemptScope w .whole
/-- 2분의 1이 압류금지채권이다. -/
def HalfExempt (w : World) : Prop := ExemptScope w .half
/-- 일정 금액까지만 압류가 금지된다. -/
def PartExempt (w : World) : Prop := ∃ n, ExemptScope w (.upTo n)
/-- 압류가 금지되는 부분이 없다. -/
def NotExempt (w : World) : Prop := ExemptScope w .nothing

/-! ## 전부명령의 효력 -/

/-- 전부명령이 실체상 효력이 없다.
* 압류의 경합(제229조 제5항), 확정되지 않음(제229조 제7항), 피압류채권의 부존재(제231조 단서, 구 민사소송법 제564조
  단서. [법리 absent_at_service] 송달 때 없으면 무효이고 그 뒤에 채권이 채무자에게 돌아와도 되살아나지 않는다: 80누484, 2005다1407).
* [법리 exempt_void] 압류금지채권에 대한 압류·전부명령은 실체상 효력이 없다(86다카1588, 2008다11702).
* [법리 renounced_heir] 적법하게 상속을 포기한 사람을 집행채무자로 한 전부명령은 실체상 효력이 없다(2002다41602). 포기 신고가
  명령보다 먼저 수리된 경우만 말한다. 수리 전에 상속인을 채무자로 한 집행의 효력은 포기로 없어지지 않는다(2021다224446).
* [법리] 무권대리인의 촉탁으로 작성된 집행증서처럼 집행권원이 무효면 전부명령이 확정되어도 같다(2016다22837). -/
def Ineffective (w : World) : Prop :=
  OverlapVoid w ∨ Exempt w ∨ w.claim = some .absent ∨
  (w.order = some .transfer ∧ NewProcedure w ∧ w.final = some false) ∨
  (w.renounced = some true ∧ ∃ a b, w.renouncedOn = some a ∧ w.ordered = some b ∧ a < b) ∨
  w.titleVoid = some true

/-- 무효 사유가 서지 않는다. 사유마다 따로 세운다.
[법리 exec_claim_irrelevant] 집행채권의 소멸(95다45460, 2004다6542), 양도금지 특약(2001다71699), 집행채권자와 제3채무자가 같다는 것(93마1822)은
전부명령의 효력을 막지 않는다. 집행권원 자체의 무효는 여기에 들지 않는다. 반사회적 법률행위의 수단으로 쓰인
경우 등 "특별한 사정"의 예외(2004다70024)는 옮기지 않았다. -/
def Rebutted (w : World) : Objection → Prop
  | .overlap => NoOverlap w
  | .exemption => NotExempt w
  | .execClaimGone => True
  | .noAssignClause => True
  | .selfDebtor => True

/-- 전부명령이 본문 요건을 갖췄고 판결이 판단한 무효 사유가 모두 서지 않는다.
판결이 판단하지 않은 다른 무효 사유까지 없다고 말하지는 않는다. -/
def Stands (w : World) : Prop :=
  Perfected w ∧ w.objections ≠ [] ∧ ∀ o, o ∈ w.objections → Rebutted w o

/-- 채무 변제의 효과가 `d`에 생긴다(제231조 본문, 구 민사소송법 제564조 본문: 확정되면 제3채무자에게 송달된 때로 거슬러 올라간다).
본문 요건과 시점만 말한다. 다른 무효 사유가 없다고 말하지는 않는다. -/
def DischargedOn (w : World) (d : Date) : Prop := Perfected w ∧ serviceDate w = some d

/-- 변제의 효과가 확정된 때나 채권액이 정해진 때가 아니라 송달된 때 생긴다. -/
def FromService (w : World) : Prop := ∃ d, DischargedOn w d

/-- 약속어음금 채권을 집행채권으로 한 전부명령의 변제 효과가 `d`에 생기고, 같은 날 같은 액수만큼 원인채무도 소멸한다.
변제의 효과는 제231조 본문이다. [법리 note_cause] 원인채무의 지급을 위하여(또는 담보로) 교부된 어음의 어음금 채무가 지급으로
소멸하면 원인채무도 함께 소멸한다(2018다224781, 2006다88234 s11). -/
def CauseDebtPaidOn (w : World) (d : Date) : Prop :=
  DischargedOn w d ∧ w.noteClaim = some true ∧ w.noteForDebt = some true

/-- 구법의 전부명령이 제3채무자에게 송달되어 효력이 생긴 뒤에 같은 채권에 한 압류는 모두 효력이 없다.
송달로 효력이 생기는 것은 구 민사소송법(제547호) 제563조 제4항이 준용한 제561조 제3항이다. 채무자에 대한 송달까지 마쳤는지는
보지 않는다(제564조의 변제 효과까지 말하지는 않는다).
* [법리 later_seizure] 송달된 뒤의 압류는 체납처분 압류라도 전부명령의 효력에 영향이 없다(95다4681, 96다5179).
* [법리 transferred_void] 이미 다른 사람에게 옮겨 간 채권에 대한 압류는 효력이 없다(84마13, 2010다57213). -/
def LaterSeizuresVoid (w : World) : Prop :=
  w.order = some .transfer ∧ OldProcedure w ∧ ServedThird w ∧ ClaimFit w ∧ w.rivals ≠ [] ∧
  ∀ r, r ∈ w.rivals → r.arrived w = some false

/-- 존재하지 않는 부분에서는 집행채권이 소멸하지 않는다(제231조 단서, 구 민사소송법 제564조 단서).
[법리 later_absent] 장래의 불확정채권이 나중에 전부 또는 일부 없는 것으로 확정되어도 같다(99다15177, 99다68652). -/
def Undischarged (w : World) : Prop := w.claim = some .absent ∨ w.laterAbsent = some true

/-! ## 불복: 제227조 제4항, 제229조 제6항·제8항 -/

/-- 특별한 사정이 없으면 적법한 항고사유가 아니다. [법리 substantive_ground] 실체상의 사유(95마601, 94마1681),
[법리 absent_ground] 채무자가 말하는 피압류채권의 부존재(92마213, 2003마1667), [법리 discharge_ground] 면책결정이 확정된 뒤 신청되어 발령된 명령에 대한 면책의 확정(2013마1438),
집행증서의 무권대리 촉탁(98마1535). -/
def ImproperGround (w : World) : Prop :=
  w.ground = some .execClaimGone ∨ w.ground = some .claimAbsentByDebtor ∨
  (w.ground = some .dischargeFinal ∧ w.afterDischarge = some true) ∨ w.ground = some .deedUnauthorized

/-- 확정되지 않은 명령을 취소해야 하는 항고사유다.
* [법리 title_cancelled] 집행권원인 재판이 취소되었다(2006마75, 2003마1806. 취소한 판결의 정본은 제49조 제1호의 서류다).
  사본만 냈으면 정본을 내게 한 뒤 취소한다(2003마1806). 그 절차는 옮기지 않았다.
* 집행을 허가하지 않는 재판의 정본이 제출되었다(제49조 제1호, 제50조. 구 민사소송법 제510조 제1호, 제511조 제1항).
* [법리 stayed_before] 신청 전에 이미 강제집행이 정지되어 있었다(2008마892). -/
def ProperGround (w : World) : Prop :=
  w.final = some false ∧
  (w.ground = some .titleCancelled ∨ w.ground = some .execBarred ∨ w.ground = some .stayedBefore)

/-- 항고법원은 다른 이유로 취소하는 경우가 아니면 항고에 관한 재판을 정지해야 한다(제229조 제8항). 전부명령에만 있다.
[법리 rehab_suspend] 확정 전에 개인회생절차가 개시되고 집행채권이 채권자목록에 적힌 개인회생채권이며 피압류채권이
개인회생재단에 속하면 변제계획이 인가될 때까지 같다(2007마1679, 2025마5347). -/
def MustSuspend (w : World) : Prop :=
  w.order = some .transfer ∧ w.final = some false ∧
  (w.ground = some .stayDocument ∨
   (w.ground = some .rehabOpened ∧ w.rehabListed = some true ∧ w.inEstate = some true ∧
    w.planApproved = some false))

/-- [법리 rehab_suspend] 위의 경우에 변제계획이 인가되면, 변제계획이나 인가결정이 다르게 정하지 않는 한 전부명령을 취소하고 신청을
기각해야 한다(2007마1679, 2025마5347).
[법리 rehab_refiled] 앞의 개인회생절차가 폐지된 뒤 항고재판 중에 새로 신청한 절차가 개시된 경우도 같다(2025마5347 s12). -/
def MustCancel (w : World) : Prop :=
  w.order = some .transfer ∧ w.final = some false ∧ w.ground = some .rehabOpened ∧
  w.rehabListed = some true ∧ w.inEstate = some true ∧ w.planApproved = some true ∧ w.planOtherwise ≠ some true

/-- 개인회생절차가 개시되었으면 변제계획이 인가되기 전에는 항고에 관한 재판을 정지하고, 인가된 뒤에는 전부명령을 취소하고
신청을 기각해야 한다. [법리 rehab_suspend] `MustSuspend`와 `MustCancel`을 인가의 앞뒤로 이은 것이다(2007마1679, 2025마5347). -/
def SuspendThenCancel (w : World) : Prop :=
  MustSuspend { w with planApproved := some false } ∧ MustCancel w

/-- [법리] 구법에서는 전부명령이 채무자와 제3채무자에게 송달되면 집행이 끝나 더 불복할 수 없다(84그4, 86그139). -/
def AppealClosed (w : World) : Prop :=
  w.order = some .transfer ∧ OldProcedure w ∧ ServedThird w ∧ w.debtorServed = some true

/-! ## 2027-01에 더한 결론: 범위의 변경, 효력이 미치는 사람과 채권, 제3채무자의 항변, 배당 -/

/-- 아직 지급되지 않은 압류금지채권이어서 강제집행면탈죄의 객체가 아니다.
[법리 evasion_object] 그 죄의 객체는 채권자가 강제집행·보전처분의 대상으로 삼을 수 있는 재산이어야 한다(2006도8721, 2010도4129).
돈이 예금계좌에 들어간 뒤에는 말하지 않는다. -/
def NotEvasionObject (w : World) : Prop := Exempt w ∧ w.paidOut = some false

/-- 아직 지급되지 않은 압류금지채권을 대상으로 한 행위에는 강제집행면탈죄(형법 제327조)가 성립하지 않는다. 객체가 그 죄의
성립 요건이므로 객체가 아니면 다른 요건을 볼 것 없이 성립하지 않는다([법리 evasion_object] 2006도8721, 2010도4129).입금되기 전의
압류금지채권을 압류되지 않은 다른 예금계좌로 받은 행위도 그렇다는 것은 [법리 evasion_receiving] 2017도6229 s9다. -/
def NoEvasionCrime (w : World) : Prop := NotEvasionObject w ∧ w.actOnClaim = some true

/-- 채무자의 신청이 없는데 생활 상황 등을 이유로 압류명령을 취소했다. 압류금지 범위의 변경은 신청이 있어야 한다
(구 민사소송법 제579조의2 제1항, 민사집행법 제246조 제3항). -/
def ModifyBarred (w : World) : Prop := w.modifiedForHardship = some true ∧ w.modRequested = some false

/-- 불가분채권자 한 사람을 집행채무자로 한 전부명령은 다른 불가분채권자에게 효력이 없다
(민법 제410조 제1항: 1인에 관한 사항은 다른 채권자에게 효력이 없다. 2021다264253 s37~s39). -/
def NoEffectOnCoCreditor (w : World) : Prop :=
  w.order = some .transfer ∧ w.oneOfCreditors = some true ∧ w.indivisible

/-- 보험금 채권이 압류·전부된 뒤 해약환급금 채권의 추심채권자가 보험계약을 해지해, 그 계약에서 생길 보험금 채권이
소멸하고 압류·전부명령도 실효된다.
* [법리 contract_termination] 압류는 기본 계약관계의 해지까지 막지 못하고, 해지되면 그 계약에서 생기는 채권은 소멸한다
  (2003다29456, 2016다239840). 법률이나 약정에 따른 해지권을 행사한 경우만 말한다. 압류 뒤의 합의해지로는 원칙적으로
  대항하지 못한다(2023다275578 전원합의체).
* [법리 collector_terminates] 해약환급금 채권의 추심채권자는 해지권 행사가 금지·제한되는 등의 특별한 사정이 없는 한 자기 이름으로 해지할 수
  있다(2007다26165).
* [법리 demand_terminates] 그 채권자가 추심금의 지급을 구하며 보낸 서면에는 해지의 의사가 담겨 있어, 보험자에게 도달하면
  해지된다(소장은 2007다26165, 송금요청서는 2012다105161 s13).
해지 전에 이미 보험사고가 난 보험금은 말하지 않는다. -/
def InsuranceClaimGone (w : World) : Prop :=
  w.kind = some .insurance ∧ w.order = some .transfer ∧ w.surrenderCollected = some true ∧
  w.collectDemandSent = some true ∧ w.terminationBarred ≠ some true

/-- [법리 prior_defence] 제3채무자는 압류 전에 채무자에 대해 가진 항변사유로 전부채권자에게 대항할 수 있다. 도급인이 임금 상당의
공사대금을 근로자에게 직접 지급하기로 압류 송달 전에 약정했으면, 지급이 송달 뒤라도 그 임금 상당액으로 대항한다
(84다카545). -/
def WageDefenceAvails (w : World) : Prop :=
  w.order = some .transfer ∧ w.directPaid = some true ∧
  ∃ a s, w.directPayAgreed = some a ∧ w.servedOn = some s ∧ a < s

/-- [법리 excess_burden] 예금채권의 추심의 소에서 압류금지채권이 아니라는 것(잔액 등의 합계가 기준액을 넘는다는 것)은 채권자가 증명해야
하므로, 증명하지 못한 부분의 청구는 받아들여지지 않는다(2013다40476 s11). -/
def CollectionDismissed (w : World) : Prop :=
  w.order = some .collect ∧ w.kind = some .deposit ∧ w.excessUnproven = some true

/-- [법리 tax_seizer_shares] 압류 및 추심명령과 체납처분 압류가 경합한 뒤 제3채무자가 집행공탁을 하면, 체납처분 압류채권자는 배당요구를
따로 하지 않았어도 배당을 받을 지위에 있다(2013다203833 s13·s14. 민사집행의 압류채권자에 관해서는 2013다207774).
배당액과 순위는 말하지 않는다. -/
def TaxSeizerShares (w : World) : Prop :=
  w.order = some .collect ∧ w.execDeposited = some true ∧ ∃ r, r ∈ w.rivals ∧ r.kind = .tax ∧ r.lapse = none

/-- [법리 periodic_reach] 계속적 수입채권에 압류가 경합하면(제235조 제1항, 구 민사소송법 제568조의2 제1항), 효력이 미치는 발생 시기를 특별히 제한해 명시하지 않은 한
각 압류의 효력은 그 압류의 앞뒤에 발생한 채권 전부에 미친다(2001다10748 s8, 2010다78050).
압류 전에 이미 처분·변제된 부분은 말하지 않는다. -/
def SeizuresReachAll (w : World) : Prop :=
  w.periodicIncome = some true ∧ w.sumExceeds = some true ∧ w.periodLimited = some false

/-- [법리 accessory_priority] 물상대위권을 행사한 저당권자가 신청서에 부대채권을 신청일 무렵까지의 확정금액으로 적었어도, 신청일까지만
배당받겠다는 의사를 명확히 표시한 등의 특별한 사정이 없으면 배당기일까지의 부대채권을 우선변제권의 범위에서 우선배당받을
수 있다(2017다256668 s10). -/
def FullAccessoryPriority (w : World) : Prop :=
  w.subrogation = some true ∧ w.accessoryFixed = some true ∧ w.distributionOpened = some true ∧ ¬ w.accessoryWaived

/-! ## 일반 정리 -/

theorem liveSum_dead (w : World) : ∀ rs : List Rival,
    (∀ r, r ∈ rs → r.live w = some false) → liveSum w rs = 0
  | [], _ => rfl
  | r :: rs, h => by
    have h1 := h r (List.mem_cons_self r rs)
    have h2 := liveSum_dead w rs (fun x hx => h x (List.mem_cons_of_mem r hx))
    simp [liveSum, h1, h2]

/-- 경합으로 무효라는 결론과 경합이 아니라는 결론은 함께 서지 않는다. -/
theorem not_overlapVoid_of_noOverlap (w : World) (h : NoOverlap w) : ¬ OverlapVoid w := by
  intro ⟨_, hp, hv⟩
  rcases h with ⟨_, h | h | ⟨h, hs, _, c, s, hc, hss, hle⟩⟩
  · exact hp h.1
  · rcases hv with ⟨r, hr, hl, _⟩ | ⟨⟨r, hr, hl⟩, _⟩
    · rw [h r hr] at hl; cases hl
    · rw [h r hr] at hl; cases hl
  · rcases hv with ⟨r, hr, hl, hk⟩ | ⟨_, _, c', s', hc', hs', hlt⟩
    · rcases h r hr with h' | ⟨_, hw, hd, _⟩
      · rw [h'] at hl; cases hl
      · rcases hk with hk | hk | hk
        · rw [hw] at hk; cases hk
        · exact hd hk
        · exact hs hk.1
    · rw [hc] at hc'; rw [hss] at hs'; cases hc'; cases hs'
      exact Int.not_lt.mpr hle hlt

/-- 일부만 무효라는 결론과 전체가 무효라는 결론은 함께 서지 않는다. -/
theorem not_overlapVoid_of_part (w : World) (h : PartOverlap w) : ¬ OverlapVoid w := by
  intro ⟨_, _, hv⟩
  rcases h with ⟨_, _, _, _, _, h, _⟩
  rcases hv with ⟨r, hr, _, hk⟩ | ⟨⟨r, hr, _⟩, ht, _⟩
  · have ⟨_, hk', hw, _⟩ := h r hr
    rcases hk with hk | hk | hk
    · rw [hw] at hk; cases hk
    · rw [hk'] at hk; cases hk
    · exact hk.2 hk'
  · have ⟨_, hk', hw, _⟩ := h r hr
    exact ht r hr ⟨hk', by rw [hw]; decide⟩

/-- 정지해야 한다는 결론과 취소해야 한다는 결론은 함께 서지 않는다. -/
theorem not_suspend_of_cancel (w : World) (h : MustCancel w) : ¬ MustSuspend w := by
  intro ⟨_, _, hs⟩
  rcases hs with hs | hs
  · rw [h.2.2.1] at hs; cases hs
  · rw [h.2.2.2.2.2.1] at hs; exact absurd hs.2.2.2 (by decide)

/-- 전부 압류금지라는 결론과 금지되는 부분이 없다는 결론은 함께 서지 않는다.
`hc`는 신청일과 명령일·송달일의 순서가 어긋나지 않는다는 조건이다. -/
theorem not_exempt_of_notExempt (w : World)
    (hc : ∀ d c, AsOf w d → FiledBefore w c → d < c) (h : NotExempt w) : ¬ Exempt w := by
  intro e
  unfold Exempt at e
  unfold NotExempt at h
  cases h with
  | depositOld hk _ hb =>
    cases e with
    | depositSmall _ _ hd hf _ _ _ =>
      have := hc _ _ hd hb
      simp [livingFloor, this] at hf
    | special hk' hm _ => rw [hk] at hk'; cases hk'; simp at hm
    | _ => simp_all
  | schoolDeposit hk _ hb =>
    cases e with
    | depositSmall _ _ hd hf _ _ _ =>
      have := hc _ _ hd hb
      have h2 : ∀ x : Date, x < 19990121 → x < 20110706 := fun x hx => Nat.lt_trans hx (by decide)
      simp [livingFloor, h2 _ this] at hf
    | special hk' hm _ => rw [hk] at hk'; cases hk'; simp at hm
    | _ => simp_all
  | ordinary hk _ =>
    cases e with
    | special hk' hm _ => rw [hk] at hk'; cases hk'; simp at hm
    | _ => simp_all

/-! ## 기본 세계 -/

/-- 아무 사실도 모르는 세계. 판례의 모델은 여기서 필드를 바꿔 만든다. -/
def World.base : World where
  order := none
  oldLaw := none
  filed := none
  ordered := none
  servedOn := none
  thirdServed := none
  debtorServed := none
  final := none
  execAct := none
  rectified := none
  rectServedOn := none
  kind := none
  claim := none
  hasBasis := none
  hasFaceValue := none
  expected := False
  claimAmount := none
  seized := none
  seizedWhole := none
  laterAbsent := none
  rivals := []
  priority := none
  banInForce := none
  useRestricted := none
  balance := none
  otherExempt := none
  naturalPerson := none
  basicProperty := none
  version246 := none
  maturity := none
  premiums := none
  creditorSurrender := none
  renounced := none
  titleVoid := none
  rehabListed := none
  planApproved := none
  planOtherwise := none
  inEstate := none
  afterDischarge := none
  objections := []
  ground := none

/-! ## 경계와 반례 -/

/-- 아무것도 모르면 어떤 결론도 서지 않는다. -/
theorem base_silent : ¬ Perfected World.base ∧ ¬ Ineffective World.base ∧ ¬ NoOverlap World.base ∧
    ¬ PartOverlap World.base ∧ ¬ Exempt World.base ∧ ¬ NotExempt World.base ∧ ¬ ImproperGround World.base ∧
    ¬ ProperGround World.base ∧ ¬ MustSuspend World.base ∧ ¬ MustCancel World.base ∧ ¬ Undischarged World.base ∧
    ¬ Stands World.base := by
  have e : ¬ Exempt World.base := by intro h; cases h <;> simp_all [World.base]
  have n : ¬ NotExempt World.base := by intro h; cases h <;> simp_all [World.base]
  refine ⟨?_, ?_, ?_, ?_, e, n, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp [Perfected, World.base]
  · intro h
    rcases h with h | h | h
    · simp [OverlapVoid, World.base] at h
    · exact e h
    · simp [World.base] at h
  · simp [NoOverlap, World.base]
  · simp [PartOverlap, PartOverlapBy, World.base]
  · simp [ImproperGround, World.base]
  · simp [ProperGround, World.base]
  · simp [MustSuspend, World.base]
  · simp [MustCancel, World.base]
  · simp [Undischarged, World.base]
  · simp [Stands, World.base]

/-- 1990. 8. 31. 신청은 구법, 1990. 9. 1. 신청은 새 법이다. -/
example : OldProcedure { World.base with filed := some 19900831 } := Or.inl (Or.inl ⟨_, rfl, by decide⟩)
example : ¬ OldProcedure { World.base with filed := some 19900901 } := by
  simp [OldProcedure, FiledBefore, Before, World.base]
example : NewProcedure { World.base with filed := some 19900901 } := Or.inl ⟨_, Or.inl rfl, by decide⟩
/-- 1990. 9. 1.에 송달된 것만으로는 어느 법인지 정해지지 않는다. -/
example : ¬ OldProcedure { World.base with servedOn := some 19900901 } ∧
    ¬ NewProcedure { World.base with servedOn := some 19900901 } := by
  simp [OldProcedure, NewProcedure, FiledBefore, FiledFrom, AsOf, Before, World.base]

/-- 95다15667: 사망자를 상속인으로 고친 경정은 당초 송달일로, 2000다72589: 추심명령을 전부명령으로 고친 경정은
경정결정 송달일로 본다. -/
example : serviceDate { World.base with
    rectified := some .deadToHeir, heirReceivedOn := some 19930401, rectServedOn := some 19930512 } = some 19930401 := rfl
example : serviceDate { World.base with
    rectified := some .collectToTransfer, servedOn := some 19990526, rectServedOn := some 19990612 } =
    some 19990612 := rfl

/-- 확정되지 않은 추심명령은 확정 전이라는 이유로 무효가 되지 않고, 전부명령은 무효다. -/
example : ¬ Ineffective { World.base with order := some .collect, execAct := some true, final := some false } := by
  intro h
  rcases h with h | h | h
  · simp [OverlapVoid, World.base] at h
  · cases h <;> simp_all [World.base]
  · simp [World.base] at h
example : Ineffective { World.base with order := some .transfer, execAct := some true, final := some false } :=
  Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, Or.inr rfl, rfl⟩)))

/-- 체납처분의 일부 압류는 전체를 무효로 만들지 않고 그 액수만큼만 막는다. 같은 액수의 일반 압류는 전체를 무효로 만든다. -/
def partSeizure (k : RivalKind) : World :=
  { World.base with
    order := some .transfer, claimAmount := some 100, seizedWhole := some true
    rivals := [{ kind := k, whole := some false, amount := some 30, timing := some .before }] }
example : PartOverlapBy (partSeizure .tax) 30 := by
  refine ⟨rfl, by simp [partSeizure, World.base], by simp [partSeizure], rfl, ?_, by decide, by decide, 100, rfl, by decide⟩
  intro r hr
  simp [partSeizure] at hr
  subst hr
  exact ⟨by decide, rfl, rfl, 30, rfl⟩
example : OverlapVoid (partSeizure .attachment) :=
  ⟨rfl, by simp [partSeizure, World.base], Or.inl ⟨_, List.mem_singleton.mpr rfl, by decide, Or.inr (Or.inr ⟨rfl, by decide⟩)⟩⟩

/-- 이미 일부가 앞선 전부명령으로 옮겨 갔으면 남은 채권액을 모르는 채 합산으로 경합을 부정하지 않는다. -/
example : ¬ NoOverlap { World.base with
    claimAmount := some 100, seized := some 40
    rivals := [{ kind := .attachment, whole := some false, amount := some 60, lapse := some .transferred,
                 timing := some .before },
               { kind := .attachment, whole := some false, amount := some 30, timing := some .before }] } := by
  intro ⟨_, h⟩
  rcases h with h | h | h
  · simp [World.base] at h
  · exact absurd (h _ (List.mem_cons_of_mem _ (List.mem_cons_self _ _))) (by decide)
  · exact h.2.2.1 _ (List.mem_cons_self _ _) rfl

/-- 새 법에서는 송달만 되고 확정되지 않은 전부명령이 효력을 내지 못한다. -/
example : ¬ Perfected { World.base with
    order := some .transfer, filed := some 19950101, servedOn := some 19950110, debtorServed := some true, claim := some .present } := by
  simp [Perfected, Settled, OldProcedure, FiledBefore, Before, World.base]

/-- 채권액 100에 60과 40의 압류는 경합이 아니고, 60과 41의 압류는 경합이다. -/
def twoSeizures (a : Won) : World :=
  { World.base with
    order := some .transfer, servedOn := some 20050310, claimAmount := some 100, seized := some 60
    rivals := [{ kind := .attachment, whole := some false, amount := some a, date := some 20050309 }] }

example : NoOverlap (twoSeizures 40) := by
  refine ⟨by simp [twoSeizures], Or.inr (Or.inr ⟨?_, by simp [twoSeizures, World.base], by simp [twoSeizures], 100, 60, rfl, rfl, by decide⟩)⟩
  intro r hr
  simp [twoSeizures] at hr
  subst hr
  exact Or.inr ⟨by decide, rfl, by decide, 40, rfl⟩
example : OverlapVoid (twoSeizures 41) :=
  ⟨rfl, by simp [twoSeizures, World.base], Or.inr ⟨⟨_, List.mem_singleton.mpr rfl, by decide⟩,
    by intro r hr; simp [twoSeizures] at hr; subst hr; decide, 100, 60, rfl, rfl, by decide⟩⟩

/-- 송달 다음 날 온 압류는 액수와 관계없이 영향이 없다. 같은 날이면 선후를 모르므로 정해지지 않는다. -/
example : Rival.live (twoSeizures 0) { kind := .attachment, whole := some true, date := some 20050311 } = some false := by decide
example : Rival.live (twoSeizures 0) { kind := .attachment, whole := some true, date := some 20050310 } = none := by decide
example : Rival.live (twoSeizures 0) { kind := .attachment, whole := some true, timing := some .same } = some true := by decide
/-- 취하 통지가 송달 전날 닿으면 경합이 아니고 다음 날 닿으면 경합이다. -/
example : Rival.live (twoSeizures 0)
    { kind := .provisional, date := some 20050301, lapse := some (.on 20050309) } = some false := by decide
example : Rival.live (twoSeizures 0)
    { kind := .provisional, date := some 20050301, lapse := some (.on 20050311) } = some true := by decide

/-- 생계비계좌 예금 250만 원을 공제하면 남는 기준액이 없어 다른 예금이 보호되지 않는다. 법인의 예금도 보호되지 않는다. -/
example : ¬ Exempt { World.base with
    kind := some .deposit, naturalPerson := some true, filed := some 20260301, balance := some 2000000, otherExempt := some 2500000 } := by
  intro h
  cases h with
  | depositSmall _ _ hd hf hb ho hle =>
    simp [AsOf] at hd; subst hd
    simp [livingFloor] at hf hb ho; subst hf hb ho
    exact absurd hle (by decide)
  | _ => simp_all [World.base]
example : ¬ Exempt { World.base with
    kind := some .deposit, naturalPerson := some false, filed := some 20200101, balance := some 1000000, otherExempt := some 0 } := by
  intro h; cases h <;> simp_all [World.base]

/-- 생계비 예금 기준액의 경계. -/
example : livingFloor 20110705 = none ∧ livingFloor 20110706 = some 1500000 ∧
    livingFloor 20190331 = some 1500000 ∧ livingFloor 20190401 = some 1850000 ∧
    livingFloor 20260131 = some 1850000 ∧ livingFloor 20260201 = some 2500000 := by decide
/-- 급여의 하한·상한: 월 200만 원은 150만 원까지, 월 400만 원은 200만 원까지, 월 800만 원은 350만 원까지 금지된다. -/
example : wageExempt 20050727 2000000 = some 1000000 ∧ wageExempt 20050728 2000000 = none ∧
    wageExempt 20150101 2000000 = some 1500000 ∧ wageExempt 20150101 1000000 = some 1000000 ∧
    wageExempt 20150101 4000000 = some 2000000 ∧ wageExempt 20150101 8000000 = some 3500000 := by decide

/-! ### 2027-01에 더한 규칙의 반례 -/

/-- 청구액을 줄였을 뿐 포기 신고가 없으면 압류가 이어지고, 취하 통지가 먼저 닿았으면 이어지지 않는다. -/
example : Rival.live World.base { kind := .attachment, timing := some .before, lapse := some .waiverUnfiled } = some true := by decide
example : Rival.live World.base { kind := .attachment, timing := some .before, lapse := some .before } = some false := by decide

/-- 파산관재인이 해지한 환급금은 150만 원까지만 금지되고 전액이 금지되지는 않는다. -/
def trusteeSurrender (r : Won) (d : Date) : World :=
  { World.base with
    kind := some .insurance, protective := some true, surrenderBy := some .trustee, refund := some r, estateOn := some d }
example : PartExempt (trusteeSurrender 1500001 20210430) :=
  ⟨1500000, .surrenderOther (d := 20210430) (c := .trustee) rfl rfl rfl
    (Or.inr rfl) (by decide) (by decide) rfl (by decide)⟩
example : ¬ Exempt (trusteeSurrender 1500001 20210430) := by
  intro h; cases h <;> simp_all [trusteeSurrender, World.base]
/-- 시행령 제6조가 시행되기 전의 파산이면 서지 않는다. -/
example : ¬ PartExempt (trusteeSurrender 1500001 20110705) := by
  intro ⟨n, h⟩
  cases h with
  | depositLarge hk => simp [trusteeSurrender] at hk
  | surrenderOther _ _ _ hd hl =>
    rcases hd with hd | hd
    · simp [AsOf, trusteeSurrender, World.base] at hd
    · simp [trusteeSurrender] at hd; subst hd; exact absurd hl (by decide)

/-- 기본재산 편입에 관한 자료가 없다는 것이 적히지 않았거나 1999. 1. 21. 신청이면 학교 예금 규칙은 서지 않는다. -/
example : ¬ NotExempt { World.base with kind := some .deposit, basicProperty := some true, filed := some 19970131 } := by
  intro h; cases h <;> simp_all [World.base]
/-- 이미 지급된 급여, 신청이 있는 취소, 공동채권자가 없는 전부명령에는 새 결론이 서지 않는다. -/
example : ¬ NotEvasionObject { World.base with kind := some .workersComp, paidOut := some true } := by
  simp [NotEvasionObject]
example : ¬ ModifyBarred { World.base with modifiedForHardship := some true, modRequested := some true } := by
  simp [ModifyBarred]
example : ¬ NoEffectOnCoCreditor { World.base with order := some .transfer, oneOfCreditors := some true } := by
  simp [NoEffectOnCoCreditor, World.base]
/-- 직접지급 약정이 송달과 같은 날이거나 뒤면 대항하지 못한다(같은 날의 선후는 모른다). -/
example : ¬ WageDefenceAvails { World.base with
    order := some .transfer, directPaid := some true, directPayAgreed := some 19980411, servedOn := some 19980411 } := by
  simp [WageDefenceAvails]
/-- 해지권이 제한되어 있거나 추심금을 구하는 서면이 없으면 보험금 채권이 소멸하지 않는다. -/
example : ¬ InsuranceClaimGone { World.base with
    kind := some .insurance, order := some .transfer, surrenderCollected := some true, collectDemandSent := some true,
    terminationBarred := some true } := by simp [InsuranceClaimGone]
example : ¬ InsuranceClaimGone { World.base with
    kind := some .insurance, order := some .transfer, surrenderCollected := some true } := by
  simp [InsuranceClaimGone, World.base]
/-- 증명하지 못했다는 인정, 집행공탁, 발생 시기를 제한하지 않았다는 인정이 없으면 서지 않는다. -/
example : ¬ CollectionDismissed { World.base with order := some .collect, kind := some .deposit } := by
  simp [CollectionDismissed, World.base]
example : ¬ TaxSeizerShares { World.base with order := some .collect, rivals := [{ kind := .tax }] } := by
  simp [TaxSeizerShares, World.base]
example : ¬ SeizuresReachAll { World.base with periodicIncome := some true, sumExceeds := some true, periodLimited := some true } := by
  simp [SeizuresReachAll]
example : ¬ FullAccessoryPriority { World.base with
    subrogation := some true, accessoryFixed := some true, distributionOpened := some true, accessoryWaived := True } := by
  simp [FullAccessoryPriority]

/-! ### 2027-01 강도 점검에서 좁힌 규칙의 반례 -/

/-- 용도 제한만 있고 지급 목적이나 제재를 모르는 보조금은 압류금지라고 하지 않는다. -/
example : ¬ Exempt { World.base with kind := some .subsidy, useRestricted := some true } := by
  intro h; cases h <;> simp_all [World.base]
/-- 명령이 나온 뒤에 수리된 상속포기로는 전부명령이 무효가 되지 않는다. -/
example : ¬ Ineffective { World.base with
    order := some .transfer, renounced := some true, renouncedOn := some 20001101, ordered := some 20001028 } := by
  intro h
  rcases h with h | h | h | h | h | h
  · simp [OverlapVoid, World.base] at h
  · cases h <;> simp_all [World.base]
  · simp [World.base] at h
  · simp [World.base] at h
  · obtain ⟨_, a, b, ha, hb, hl⟩ := h
    simp at ha hb; subst ha hb; exact absurd hl (by decide)
  · simp [World.base] at h
/-- 전부명령보다 먼저 송달된 압류는 효력이 없다고 하지 않는다. -/
example : ¬ LaterSeizuresVoid { World.base with
    order := some .transfer, servedOn := some 19861013, claim := some .present
    rivals := [{ kind := .tax, date := some 19861012 }] } := by
  intro ⟨_, _, _, _, _, h⟩
  exact absurd (h _ (List.mem_singleton.mpr rfl)) (by decide)
/-- 어음이 원인채무와 이어져 있지 않으면 원인채무의 소멸을 말하지 않는다. -/
example (d : Date) : ¬ CauseDebtPaidOn { World.base with noteClaim := some true } d := by
  simp [CauseDebtPaidOn, World.base]

end VJK.Civil.Seizure

import VerifiedJudgeKr.Basic

/-!
# 회생채권 신고·실권: 채무자회생법 제118조·제148조·제152조·제153조·제170조~제174조·제179조·제251조와 옛 회사정리법 (명제 규칙)

조문 원문은 싣지 않는다. 참조와 확인하지 못한 옛 버전은 `docs/rehab152/rules.json`, `docs/rehab152/rules_notes.md`에 있다.

1. **원자 사실**: `World`의 값 필드. 판결문의 인정사실이 직접 말하는 날짜·신고 여부·이의 여부 등.
2. **평가적 원시 술어**: `World`의 `Prop` 필드(`rules.json`의 `evaluative`). `Assessments`에만 쓴다.
3. **법령 규칙**: 이 파일의 `def`. 판례 법리에서 온 것은 `[법리]`와 출처 판결을 적는다.

모르는 값은 `none`이다. 정리는 모든 `w`에 대해 증명하므로, 전제로 적지 않은 값에서는 긍정도 부정도 나오지 않는다.
"날짜가 판결문에 없다"(`= none`)를 전제로 적을 때는 짝이 되는 날짜 없는 인정(`filed` 등)이 `some`인 전제를 함께 둔다. 규칙이 답을 정하지 않은 경계는 `openPoint`로 둔다.

다루지 않음: 개인 면책(제566조·제625조), 부인권, 보증인에 대한 효력(제250조), 권리변경의 내용(제252조),
회생담보권의 범위(제141조), 상계(제144조). 사람 검토 전이다.
-/

namespace VJK.Civil.RehabFiling

/-! ## 원자 사실의 어휘 -/

/-- 절차에 적용되는 법. 2006. 4. 1. 전에 정리절차개시를 신청한 사건은 옛 회사정리법에 따른다
(채무자회생법 법률 제7428호 부칙 제1조·제3조). -/
inductive Act
  /-- 채무자 회생 및 파산에 관한 법률. -/
  | drba
  /-- 옛 회사정리법. -/
  | cra
  deriving Repr, DecidableEq

/-- 채권의 발생 원인이 된 사건의 종류(사실). 어느 사건이 "주요한 발생 원인"인지는 `Rehab118`이 정한다. -/
inductive Cause
  /-- 계약(대여·매매·도급·위임 등)에서 바로 생긴 대금·대여금·약정금 채권. 날짜는 계약 체결 또는 급부를 한 날. -/
  | contract
  /-- 불법행위 손해배상. 날짜는 불법행위가 있은 날. -/
  | tort
  /-- 하자보수에 갈음하는 손해배상. 날짜는 하자가 발생한 날. -/
  | defect
  /-- 채무자(수급인)가 공사를 완료·인도하여 이행을 마친 목적물의 하자로 인한 손해배상. 날짜는 완공·인도한 날.
  [법리] 하자가 개시 뒤에 나타나도 주요한 발생 원인은 개시 전에 갖추어졌다(2013다210824, 2011다109388). -/
  | finishedWork
  /-- 가집행선고에 따라 준 가지급물의 반환채권. 날짜는 가지급물을 지급한 날. [법리] 2012다114851. -/
  | provisional
  /-- 공동불법행위자 사이의 구상권. 날짜는 공동불법행위가 있은 날. -/
  | jointTort
  /-- 보증인의 구상권. 날짜는 보증계약을 체결한 날. -/
  | guaranty
  /-- 채무불이행으로 이미 생긴 지연손해금·손해배상. 날짜는 그 손해가 생긴 날. -/
  | default
  /-- 원천징수(특별징수)하는 조세. 날짜는 소득금액을 지급한 날(법이 지급한 것으로 보는 날 포함). -/
  | taxWithheld
  /-- 과세기간이 있는 조세. 날짜는 과세기간이 끝난 날. -/
  | taxPeriod
  /-- 과징금 등 행정상 제재금. 날짜는 위반행위가 있은 날(끝난 날). -/
  | violation
  /-- 여러 차례의 합의로 이어진 부당한 공동행위(담합)에 대한 과징금 가운데, 절차가 개시된 사업자가 개시 전에 한 합의 부분.
  개시 전에 그 합의를 했는지는 `agreedBefore`가 말한다. -/
  | cartelPart
  /-- 회생채권인 원금의 개시 후 이자·지연손해금·위약금(제118조 제2호·제3호). 원금이 회생채권이라는 판단(`mainCause`)을 받는다. -/
  | postDefault
  /-- 관리인의 해제·해지로 상대방이 얻은 손해배상청구권(제121조 제1항). -/
  | rescission
  /-- 그 밖. `mainCause` 판단을 받아야 한다. -/
  | other
  deriving Repr, DecidableEq

/-- 제179조 제1항 제9호(옛 회사정리법 제208조 제9호)가 드는 세목(사실). -/
inductive TaxItem
  /-- 원천징수하는 조세(인정상여가 아닌 것). -/
  | withholding
  /-- 대표자에게 귀속된 것으로 보는 상여(인정상여)에 대한 원천징수 조세. -/
  | bonus
  /-- 부가가치세. -/
  | vat
  /-- 개별소비세(옛 특별소비세)·주세. -/
  | excise
  /-- 교통세(교통·에너지·환경세). -/
  | transport
  /-- 본세의 예에 따라 부과징수하는 교육세·농어촌특별세. -/
  | surtax
  /-- 특별징수의무자가 징수하여 납부하는 지방세. -/
  | localWithheld
  /-- 위에 들지 않는 조세(법인세, 신고납부하는 종합소득세, 취득세 등). -/
  | unlisted
  deriving Repr, DecidableEq

/-- 채권을 확정하려고 고른 절차(사실). -/
inductive Route
  /-- 채권조사확정재판 신청(제170조). -/
  | determination
  /-- 개시 당시 계속 중이던 소송의 수계신청(제172조, 옛 회사정리법 제149조). -/
  | takeover
  /-- 채권조사확정재판에 대한 이의의 소(제171조). -/
  | objectionSuit
  /-- 이의자를 상대로 새로 낸 채권확정의 소(옛 회사정리법 제147조의 소에 해당). -/
  | confirmSuit
  /-- 채권의 이행을 구하는 새 소. -/
  | performSuit
  deriving Repr, DecidableEq

/-- 한 쟁점(채권 하나 또는 사정이 같은 채권 묶음)의 세계. -/
structure World where
  -- 절차
  /-- 판결문이 그 절차에 적용한 법. -/
  act : Act
  /-- 회생(정리)절차개시 신청일. -/
  petition : Option Date
  /-- 회생(정리)절차개시 결정일. -/
  commence : Option Date
  /-- 회생(정리)계획인가의 결정이 있었는지. `some false`는 인가 없이 절차가 폐지된 것이다. -/
  confirmed : Option Bool
  /-- 절차가 종결된 날. -/
  terminatedOn : Option Date
  /-- 신고기간의 말일. -/
  filingEnd : Option Date
  /-- 회생계획안 심리를 위한 관계인집회가 끝난 날(서면결의에 부치는 결정이 먼저 있었으면 그날). -/
  hearingEnd : Option Date
  -- 채권의 원인
  /-- 채권의 발생 원인이 된 사건. -/
  cause : Option Cause
  /-- 그 사건의 날. -/
  causeOn : Option Date
  /-- 날짜 없이, 그 사건이 개시 전(`true`)인지 개시 후(`false`)인지 법원이 인정했다. -/
  causeBefore : Option Bool
  /-- [평가] 그 밖의 원인(`.other`)이 채권의 주요한 발생 원인이고 채권이 재산상의 청구권이다. -/
  mainCause : Prop
  -- 공익채권의 재료
  /-- 채무자의 근로자의 임금·퇴직금·재해보상금 채권이다. -/
  wage : Bool
  /-- 미지급 임금·퇴직금을 분할지급하기로 하거나 차용금으로 바꾼 약정금 채권이다. -/
  wageConverted : Option Bool
  /-- 임금·퇴직금의 지연손해금일 때, 그것이 생기기 시작한 날. -/
  wageDelayFrom : Option Date
  /-- 관리인이 채무자의 업무·재산에 관하여 한 행위의 날. -/
  trusteeActOn : Option Date
  /-- 날짜 없이, 관리인이 개시 후에 한 행위라고 인정했다. -/
  trusteeActAfter : Option Bool
  /-- [평가] 채권이 관리인의 그 행위로 인하여 생겼다. -/
  fromTrusteeAct : Prop
  /-- [평가] 채권과 상대방의 의무가 서로 대가관계에 있는 쌍무계약상의 것이다(성립·이행·존속상 견련성). -/
  reciprocal : Prop
  /-- 개시 당시 양쪽 모두 이행을 완료하지 않았다. -/
  bothOpen : Option Bool
  /-- 관리인이 이행을 선택했다. 계속적 공급계약에서 신청 전에 한 공급의 대금(제122조 제1항)에는 쓰지 않는다. -/
  elected : Option Bool
  /-- 관리인이 심리를 위한 관계인집회가 끝날 때까지 해제·해지하지 않았다. -/
  noRescission : Option Bool
  /-- 상대방이 이행 여부의 확답을 최고했는데 관리인이 30일 안에 확답하지 않았다. -/
  noAnswer : Option Bool
  /-- 채권이 그 쌍무계약상 의무의 이행지체로 개시 뒤에 생긴 손해배상청구권이다. -/
  delayOfContract : Option Bool
  /-- 채무자의 재산에 관한 소송(회생채권과 관계없는 것)이 개시로 중단되어 관리인이 수계했다. -/
  suitTakenOver : Option Bool
  /-- 채권이 그 소송의 상대방이 승소하여 갖는 소송비용 상환청구권이다. -/
  opponentCosts : Option Bool
  /-- 관리인이 쌍방미이행을 이유로 계약을 해제·해지했다. -/
  trusteeRescinded : Option Bool
  /-- 채권이 채무자가 받은 반대급부의 반환 또는 가액 상환 청구권이다. -/
  counterReturn : Option Bool
  /-- 사무관리 또는 부당이득으로 인한 채권일 때, 그 청구권이 생긴 날. -/
  unjustOn : Option Date
  /-- 채무자가 물건(용역)을 공급받은 날. -/
  supplyOn : Option Date
  /-- 채무자가 계속적이고 정상적인 영업활동으로 공급받은 물건의 대금이다. -/
  ordinarySupply : Option Bool
  /-- 상대방이 계속적 공급의무를 부담하는 쌍무계약에 따른 공급이다. -/
  continuousDuty : Option Bool
  /-- 신청 후 개시 전에 법원의 허가를 받아 한 자금의 차입·자재의 구입 등으로 생겼다. -/
  permitted : Option Bool
  /-- [평가] 그 행위가 사업을 계속하는 데 불가결했다. -/
  indispensable : Prop
  /-- [평가] 개시 후의 업무·재산 관리 비용이거나 채무자를 위하여 지출하여야 하는 부득이한 비용이다. -/
  adminCost : Prop
  /-- [평가] 규칙으로 옮기지 않은 공익채권 사유(제179조 제1항 제1호·제3호·제4호·제11호·제13호·제14호 등)에 해당한다. -/
  otherCommon : Prop
  -- 조세 등
  /-- 국세징수법·지방세징수법으로 징수할 수 있는 조세 채권이다. -/
  tax : Bool
  /-- 세목. -/
  taxItem : Option TaxItem
  /-- 납부기한(법정납부기한. 적법하게 연장되었으면 연장된 기한). -/
  dueOn : Option Date
  /-- 날짜 없이, 개시 당시 그 납부기한이 지났는지. -/
  duePassed : Option Bool
  /-- 인정상여에 대한 조세가 실제로 원천징수되었는지. -/
  withheld : Option Bool
  /-- 벌금·과료·형사소송비용·추징금·과태료의 청구권인지. -/
  fine : Option Bool
  /-- 회생계획이 신고되지 않은 그 권리를 인정했는지(제251조 본문의 "인정된 권리"). -/
  keptByPlan : Option Bool
  -- 신고
  /-- 관리인이 낸 회생채권자 목록에 적혔는지(옛 회사정리법에는 없는 제도). -/
  listed : Option Bool
  /-- 날짜 없이, 심리를 위한 관계인집회가 끝나기 전에(적지 않았으면 인가 전에) 신고했는지. -/
  filed : Option Bool
  /-- 신고(추후 보완신고 포함)한 날. -/
  filedOn : Option Date
  /-- 날짜 없이, 신고기간 안에 신고했는지. -/
  filedInPeriod : Option Bool
  /-- [평가] 책임을 질 수 없는 사유로 신고기간 안에 신고하지 못했다. -/
  noFault : Prop
  /-- 그 사유가 끝난 날. -/
  obstacleEnd : Option Date
  /-- 채권이 생긴 날(신고기간이 지난 뒤에 생긴 채권일 때). -/
  aroseOn : Option Date
  /-- 날짜 없이, 해당 기산일(사유가 끝난 날, 채권이 생긴 날, 절차를 안 날)부터 1월 안에 신고했는지. -/
  filedInMonth : Option Bool
  /-- 회생채권자가 개별 통지를 받지 못하는 등으로 심리 관계인집회가 끝날 때까지 절차를 알지 못해 신고하지 못했다. -/
  unaware : Option Bool
  /-- 회생채권자가 절차를 안 날. -/
  awareOn : Option Date
  /-- [평가] 관리인이 그 채권의 존재 또는 주장되는 사실을 알았거나 쉽게 알 수 있었다. -/
  trusteeKnew : Prop
  /-- 구상금채권이 심리 관계인집회가 끝난 뒤(또는 서면결의 결정 뒤)에 비로소 생겼다. -/
  reimburseAfter : Option Bool
  /-- [평가] 신고기간 안에 장래의 구상권을 신고하는 등으로 절차에 참가할 것을 기대할 수 없었다. -/
  noExpect : Prop
  /-- 채권이 보증인·연대채무자 등이 채권자에게 변제하여 얻는 구상권인지. -/
  reimbursement : Option Bool
  /-- 채권자가 개시 당시 가지는 채권 전부에 관하여 신고(참가)했는지. -/
  creditorFiledFull : Option Bool
  /-- 신고기간 뒤의 신고를 일반조사기일에서 함께 조사하는 데 관리인·이해관계인이 이의하지 않았다. -/
  noObjectionToLate : Option Bool
  /-- 법원이 추완신고가 적법하다고 보아 특별조사기일을 열어 그 채권을 조사했다. -/
  speciallyExamined : Option Bool
  -- 채권 확정 절차
  /-- 조사기간(조사기일) 안에 관리인 등이 그 채권에 이의했는지. -/
  objected : Option Bool
  /-- 개시 당시 그 채권에 관한 소송이 계속 중이었는지. -/
  suitPending : Option Bool
  /-- 그 채권에 집행력 있는 집행권원 또는 종국판결이 있는지. -/
  titled : Option Bool
  /-- 고른 절차. -/
  route : Option Route
  /-- 그 신청·제소를 한 날. -/
  routeOn : Option Date
  /-- 조사기간의 말일 또는 특별조사기일(옛 회사정리법에서는 조사기일). -/
  examEnd : Option Date
  /-- 채권조사확정재판 결정서를 송달받은 날. -/
  decisionServedOn : Option Date
  /-- 날짜 없이, 절차별 1월의 기간(처음과 끝) 안에 신청·제소했는지. -/
  routeInWindow : Option Bool
  /-- 날짜 없이, 조사기간 말일(특별조사기일)이 되기 전에 미리 신청했는지. -/
  routeBeforeExam : Option Bool
  /-- 상대방이 미리 한 수계신청에 이의하지 않거나 그것이 적법함을 전제로 후속행위를 했다. -/
  opponentRelied : Option Bool
  /-- [평가] 수계를 인정해도 절차에 지장이 없고 실권시키는 것이 가혹하다. -/
  harsh : Prop
  /-- [평가] 규칙이 정하지 않은 경계(같은 날, 공휴일로 늦춰진 말일, 옛 법의 인정상여)를 유리하게 본다. -/
  openPoint : Prop
  -- 2027-01에 더한 값(판결문이 말하지 않으면 none, False)
  /-- 절차가 개시된 사업자가 과징금의 대상인 공동행위의 합의를 개시 전에 했다(합의한 때와 개시일을 견준 것). -/
  agreedBefore : Option Bool := none
  /-- 채권이, 채무자(도급인)와 맺은 공사도급계약에 따라 개시 전에 완성한 기성부분의 받지 못한 공사대금이다. -/
  progressPay : Option Bool := none
  /-- 중간공정을 마칠 때마다 그 부분의 기성고를 확정하고 대금을 지급하기로 약정했다. `some false`는 매월 기성고에 따라 지급하기로
  했을 뿐이라는 인정이다. -/
  stagePriced : Option Bool := none
  /-- 개시 뒤 관리인이 수급인과 그 공사의 공사기간을 바꾸는 변경계약을 맺었다. -/
  workAmended : Option Bool := none
  /-- 채무자(사용자)가 경영상의 이유로 근로자에게 대기발령을 했다. -/
  standby : Option Bool := none
  /-- 채권이 그 대기발령 기간의 휴업수당이다. -/
  closureClaim : Option Bool := none
  /-- [평가] 그 대기발령이 사용자의 귀책사유(근로기준법 제46조 제1항)로 인한 것이다. 불가항력이 아니다. -/
  employerFault : Prop := False

/-! ## 기간 계산 (제33조 → 민사소송법 제170조 → 민법 제157조·제159조·제160조) -/

/-- `YYYYMMDD` 날짜의 일련번호(그레고리력). -/
def dayNum (d : Date) : Nat :=
  let y := d / 10000
  let m := d / 100 % 100
  let a := (14 - m) / 12
  let y' := y + 4800 - a
  let m' := m + 12 * a - 3
  d % 100 + (153 * m' + 2) / 5 + 365 * y' + y' / 4 - y' / 100 + y' / 400

/-- 그 달의 마지막 날. -/
def lastDay (y m : Nat) : Nat :=
  if m = 2 then (if (y % 4 = 0 ∧ y % 100 ≠ 0) ∨ y % 400 = 0 then 29 else 28)
  else if m = 4 ∨ m = 6 ∨ m = 9 ∨ m = 11 then 30 else 31

/-- `d`부터 1월의 말일(초일 불산입, 역에 따른 계산). `d`가 달의 마지막 날이면 기산일이 다음 달 1일이므로
다음 달의 마지막 날에 끝난다. 해당일이 없으면 그 달의 말일에 끝난다. -/
def monthEnd (d : Date) : Date :=
  let y := d / 10000
  let m := d / 100 % 100
  let y' := if m = 12 then y + 1 else y
  let m' := if m = 12 then 1 else m + 1
  let l := lastDay y' m'
  let day := if d % 100 = lastDay y m then l else min (d % 100) l
  y' * 10000 + m' * 100 + day

/-- `f`가 `b`부터 1월 안이다. 말일이 공휴일이면 기간이 늦춰지므로(민법 제161조) 말일 뒤 열흘까지는
규칙만으로 도과라고 하지 않고 `openPoint`에 맡긴다. -/
def WithinMonth (w : World) (b f : Date) : Prop :=
  f ≤ monthEnd b ∨ (dayNum f ≤ dayNum (monthEnd b) + 10 ∧ w.openPoint)

/-- `a`가 `b`보다 앞선다. 같은 날이면 선후를 날짜로 알 수 없어 `openPoint`에 맡긴다. -/
def Before (w : World) (a b : Date) : Prop := a < b ∨ (a = b ∧ w.openPoint)

/-! ## 회생채권: 제118조 (옛 회사정리법 제102조) -/

/-- 원인이 된 사건이 개시 전에 있었다. 날짜가 둘 다 있으면 날짜로 정한다. -/
def CauseBefore (w : World) : Prop :=
  match w.causeOn, w.commence with
  | some c, some s => Before w c s
  | _, _ => w.causeBefore = some true

/-- [법리] 부당한 공동행위는 합의가 있기만 하면 성립한다. 그래서 개시 전후로 여러 차례 합의한 담합을 전체로 하나의 공동행위로 볼 수
있어도, 절차가 개시된 사업자가 개시 전에 한 합의에 대한 과징금은 떼어서 회생채권으로 본다(2016두59102 s8-s11, 개별 입찰담합에 관한
같은 취지 2016두65688). -/
def PreAgreement (w : World) : Prop := w.agreedBefore = some true

/-- 회생절차개시 전의 원인으로 생긴 재산상의 청구권이다(제118조 제1호, 옛 회사정리법 제102조).
[법리] 내용이 확정되지 않았거나 변제기가 개시 뒤여도 되고, 주요한 발생 원인이 개시 전에 갖추어져 있으면 된다
(2013다29448, 2014다82439, 2020다47369). 조세는 개시 전에 과세요건이 충족되었는지로 정한다(81누6, 93누14417).
종류별로 주요한 원인이 무엇인지는 `Cause`의 설명에 있다.
하자가 개시 뒤에 생긴 것만으로는 회생채권이 아니라고 하지 않는다(개시 전에 완공했을 수 있다. `mainCause`에 맡긴다). 제2호·제3호는 `postDefault`, 제121조 제1항은 `rescission`으로 본다. 제4호(참가비용)는 옮기지 않았다.
개시 뒤의 채무불이행 손해도 회생채권일 수 있으므로 날짜만으로 부정하지 않는다. -/
def Rehab118 (w : World) : Prop :=
  match w.cause with
  | some .other => CauseBefore w ∧ w.mainCause
  | some .defect | some .default => CauseBefore w ∨ w.mainCause
  | some .postDefault => w.mainCause
  | some .rescission => w.trusteeRescinded = some true
  | some .cartelPart => PreAgreement w
  | some _ => CauseBefore w
  | none => False

/-! ## 공익채권: 제179조 제1항 (옛 회사정리법 제208조) -/

/-- 제5호: 관리인이 개시 후에 한 행위로 생긴 청구권. -/
def TrusteeAct (w : World) : Prop :=
  w.fromTrusteeAct ∧
  match w.trusteeActOn, w.commence with
  | some t, some s => Before w s t
  | _, _ => w.trusteeActAfter = some true

/-- 제7호(제119조 제1항): 쌍방미이행 쌍무계약에서 관리인이 이행을 하는 때의 상대방 청구권.
[법리] 심리를 위한 관계인집회가 끝날 때까지 해제·해지하지 않으면 이행을 선택한 것으로 본다(2010마122).
제119조 제2항(옛 회사정리법 제103조 제2항): 최고를 받고 30일 안에 확답하지 않으면 해제·해지권을 포기한 것으로 본다. -/
def Bilateral (w : World) : Prop :=
  w.reciprocal ∧ w.bothOpen = some true ∧
  (w.elected = some true ∨ w.noRescission = some true ∨ w.noAnswer = some true)

/-- [법리] 공익채권인 쌍무계약상 청구권의 이행을 관리인이 지체하여 생긴 손해배상청구권도 공익채권이다(2002다53865). -/
def ContractDelay (w : World) : Prop :=
  w.delayOfContract = some true ∧ Bilateral w

/-- 제121조 제2항: 관리인의 해제·해지로 생긴 반대급부의 반환·가액 상환 청구권. -/
def Restitution (w : World) : Prop :=
  w.trusteeRescinded = some true ∧ w.counterReturn = some true

/-- 제6호: 개시 후에 사무관리·부당이득으로 생긴 청구권. -/
def UnjustAfter (w : World) : Prop :=
  match w.unjustOn, w.commence with
  | some u, some s => Before w s u
  | some _, none => w.causeBefore = some false
  | none, _ => False

/-- 제8호: 계속적 공급의무자가 신청 후 개시 전에 한 공급. -/
def SupplyGap (w : World) : Prop :=
  w.continuousDuty = some true ∧
  match w.supplyOn, w.petition, w.commence with
  | some x, some p, some s => Before w p x ∧ Before w x s
  | _, _, _ => False

/-- 제8호의2: 신청 전 20일 이내에 계속적이고 정상적인 영업활동으로 공급받은 물건의 대금.
2016. 8. 30.(법률 제14177호 부칙 제1조·제3조) 이후 신청한 사건부터 적용한다. 신청일은 산입하지 않는다
([법리] 2019다243420). -/
def Supply20 (w : World) : Prop :=
  w.act = .drba ∧ w.ordinarySupply = some true ∧
  match w.supplyOn, w.petition with
  | some x, some p => 20160830 ≤ p ∧ dayNum p ≤ dayNum x + 20 ∧ Before w x p
  | _, _ => False

/-- 개시 당시 납부기한이 도래하지(옛 회사정리법: 경과하지) 않았다. 납부기한이 개시일과 같으면 옛 법에서는
경과하지 않은 것이고, 새 법에서는 정하지 않는다. -/
def NotDue (w : World) : Prop :=
  match w.dueOn, w.commence with
  | some d, some s => s < d ∨ (s = d ∧ (w.act = .cra ∨ w.openPoint))
  | _, _ => w.duePassed = some false

/-- 제9호가 드는 세목이다. 인정상여에 대한 조세는 원천징수된 것에 한한다(가목 단서).
옛 회사정리법에 이 단서가 언제 들어왔는지 확인하지 못해 옛 법의 원천징수되지 않은 인정상여는 `openPoint`에 맡긴다.
1980년 무렵에는 원천징수하지 않았어도 공익채권이라고 본 예가 있다(80누232).
교통세(교통·에너지·환경세)는 옛 법(2005다32418)에도 새 법(법률 제8138호 부칙 제5조)에도 들어 있다. 이를 빼는 개정
(법률 제9346호 부칙)은 2028. 1. 1. 시행이다. 그 뒤 개시된 사건은 경과조치를 확인하지 못해 옮기지 않는다. -/
def ListedTax (w : World) : Prop :=
  match w.taxItem with
  | some .withholding | some .vat | some .excise | some .surtax | some .localWithheld => True
  | some .bonus => w.withheld = some true ∨ (w.act = .cra ∧ w.openPoint)
  | some .transport => w.act = .cra ∨ ∀ s, w.commence = some s → s < 20280101
  | some .unlisted => False
  | none => False

/-- 제9호: 개시 당시 납부기한이 도래하지 않은 원천징수 조세·부가가치세 등. -/
def TaxCommon (w : World) : Prop := ListedTax w ∧ NotDue w

/-- 제10호: 근로자의 임금·퇴직금·재해보상금. 발생 시기를 묻지 않는다.
[법리] 분할지급 약정금이나 차용금으로 바꾸었어도 임금·퇴직금의 성질을 가진다(2026마6750). -/
def WageCommon (w : World) : Prop := w.wage = true ∨ w.wageConverted = some true

/-- 제5호: 관리인이 개시 후에 임금·퇴직금 지급을 지체하여 생긴 손해배상청구권.
[법리] 2026마6750(2013다64908 전원합의체를 인용). 개시 당일부터 생긴 지연손해금을 포함한다. -/
def WageDelayCommon (w : World) : Prop :=
  match w.wageDelayFrom, w.commence with
  | some f, some s => s ≤ f
  | _, _ => False

/-- 제59조 제2항: 관리인이 수계한 소송의 상대방이 갖는 소송비용청구권.
[법리] 수계 전에 채무자가 수행한 때의 비용도 포함하므로 비용이 생긴 시기를 묻지 않는다(2016마5762). -/
def TakenOverCosts (w : World) : Prop := w.suitTakenOver = some true ∧ w.opponentCosts = some true

/-- [법리] 기성부분의 공사대금: 도급계약에서 수급인이 완성할 일은 불가분이어서, 개시 전에 완성한 부분의 대금이라고 떼어 회생채권으로 볼
수 없는 것이 원칙이다. 중간공정마다 기성고를 확정해 지급하기로 한 약정이 없고(매월 기성고에 따라 지급하기로 한 것은 이와 다르다)
개시 뒤 관리인이 그 공사를 계속하는 변경계약까지 맺었으면, 제7호(옛 회사정리법 제208조 제7호)의 공익채권이다
(2002다65691. 2004다3512 s14가 이를 인용한다). 변경계약이 이행의 선택이고, 공사기간을 바꾸는 계약이 있었으므로 공사는
개시 때 끝나 있지 않았다. 변경계약이 없는 경우는 `Bilateral`로 본다. -/
def ProgressCommon (w : World) : Prop :=
  w.progressPay = some true ∧ w.stagePriced = some false ∧ w.workAmended = some true

/-- [법리] 휴업수당은 근로를 제공하지 못하게 된 데 대한 대상으로 지급하는 임금의 일종이어서 제10호의 공익채권이다(2012다12870 s46).
사용자가 자신의 귀책사유에 해당하는 경영상의 필요로 대기발령을 하면 근로기준법 제46조 제1항의 휴업이다(같은 판결 s34-s35). -/
def ClosurePayCommon (w : World) : Prop :=
  w.standby = some true ∧ w.employerFault ∧ w.closureClaim = some true

/-- 공익채권이다(제179조 제1항, 제121조 제2항, 제59조 제2항의 소송비용청구권). 
`otherCommon`은 옮기지 않은 호를 담아, 공익채권이 아니라는 결론이 침묵에서 나오지 않게 한다. -/
def CommonClaim (w : World) : Prop :=
  WageCommon w ∨ WageDelayCommon w ∨ TaxCommon w ∨ Bilateral w ∨ Restitution w ∨ UnjustAfter w ∨
  TrusteeAct w ∨ SupplyGap w ∨ Supply20 w ∨ (w.permitted = some true ∧ w.indispensable) ∨ w.adminCost ∨
  ContractDelay w ∨ TakenOverCosts w ∨ w.otherCommon ∨ ProgressCommon w ∨ ClosurePayCommon w

/-- 회생채권이고 공익채권이 아니다. -/
def RehabClaim (w : World) : Prop := Rehab118 w ∧ ¬ CommonClaim w

/-! ## 신고와 추후 보완: 제148조·제152조·제153조·제156조 (옛 회사정리법 제125조·제127조·제157조) -/

/-- 심리를 위한 관계인집회가 끝나기 전에 신고했다. -/
def FiledBeforeHearing (w : World) : Prop :=
  match w.filedOn, w.hearingEnd with
  | some f, some h => Before w f h
  | _, _ => w.filed = some true

/-- 그때까지 신고하지 않았다. -/
def NotFiled (w : World) : Prop :=
  match w.filedOn, w.hearingEnd with
  | some f, some h => ¬ Before w f h
  | _, _ => w.filed = some false

/-- 신고기간 안에 신고했다. -/
def Timely (w : World) : Prop :=
  match w.filedOn, w.filingEnd with
  | some f, some e => f ≤ e
  | _, _ => w.filedInPeriod = some true

/-- 기산일 `b`부터 1월 안에 신고했다. -/
def FiledInMonth (w : World) (b : Option Date) : Prop :=
  match b, w.filedOn with
  | some b, some f => WithinMonth w b f
  | _, _ => w.filedInMonth = some true

/-- 제152조 제1항·제3항: 책임질 수 없는 사유가 끝난 뒤 1월 안, 심리 관계인집회가 끝나기 전. -/
def Late152 (w : World) : Prop :=
  w.noFault ∧ FiledInMonth w w.obstacleEnd ∧ FiledBeforeHearing w

/-- 제153조(옛 회사정리법 제127조 제2항): 신고기간이 지난 뒤 생긴 채권을 생긴 날부터 1월 안에 신고. -/
def Late153 (w : World) : Prop :=
  (match w.aroseOn, w.filingEnd with
   | some a, some e => e < a
   | some _, none => w.openPoint
   | none, _ => False) ∧
  FiledInMonth w w.aroseOn ∧ FiledBeforeHearing w

/-- [법리] 절차를 알지 못해 신고하지 못했고, 관리인이 채권을 알았거나 쉽게 알 수 있었는데도 목록에 적지 않았다
(2011그256). 이 경우 인가로 실권되지 않고, 제152조 제3항에도 불구하고 절차를 안 날부터 1월 안에 보완할 수 있다.
조세 채권도 같다(2023두63079). 목록 제도가 없는 옛 회사정리법에는 적용하지 않는다. -/
def DueProcess (w : World) : Prop :=
  w.act = .drba ∧ w.unaware = some true ∧ w.trusteeKnew ∧ w.listed = some false

/-- [법리] 구상금채권이 심리 관계인집회가 끝난 뒤 생겼고 신고를 기대할 수 없었다(공동불법행위자 2014다82439,
전부의무자 일반 2021다227476).
제152조 제3항에도 불구하고 그 사유가 끝난 뒤 1월 안에 보완할 수 있다. -/
def Contingent (w : World) : Prop :=
  w.reimburseAfter = some true ∧ w.noExpect

/-- 신고의 흠이 문제되지 않는다. [법리] 일반조사기일에서 함께 조사하는 데 이의가 없었거나(99마2081, 옛 회사정리법
제138조), 법원이 특별조사기일을 열어 조사했다(90다카19906, 2015다56789: 확정 절차에서 추완 요건을 다시 다툴 수 없다). -/
def LateSettled (w : World) : Prop :=
  (w.act = .cra ∧ w.noObjectionToLate = some true) ∨ w.speciallyExamined = some true

/-- 제126조 제3항 단서(옛 회사정리법 제110조): 채권자가 개시 당시의 채권 전부로 절차에 참가했으면 장래의 구상권자는
따로 참가하지 못한다. [법리] 신고기간 뒤 대위변제로 구상권이 생겨도 추완신고를 할 수 없다(2001다11659). -/
def Barred126 (w : World) : Prop := w.reimbursement = some true ∧ w.creditorFiledFull = some true

/-- 신고기간 뒤의 신고(추후 보완신고)가 받아들여져야 한다. -/
def SupplementOK (w : World) : Prop :=
  LateSettled w ∨ Late152 w ∨ (Late153 w ∧ ¬ Barred126 w) ∨
  (DueProcess w ∧ FiledInMonth w w.awareOn) ∨ (Contingent w ∧ FiledInMonth w w.obstacleEnd)

/-! ## 실권: 제251조 (옛 회사정리법 제241조) -/

/-- 목록에도 없고 효력 있는 신고도 없다. 조세(제156조, 옛 제157조)는 신고기간의 제한이 없고
[법리] 늦어도 심리를 위한 관계인집회가 끝나기 전까지 신고하면 된다(80누232, 2023두63079). -/
def Absent (w : World) : Prop :=
  (w.act = .cra ∨ w.listed = some false) ∧
  (NotFiled w ∨ (w.tax = false ∧ FiledBeforeHearing w ∧ ¬ Timely w ∧ ¬ SupplementOK w))

/-- 인가결정이 있고, 회생채권이며, 목록 기재도 신고도 없다. 실권의 본문 요건만 말한다(예외가 없다는 것까지는
말하지 않는다). -/
def ForfeitBase (w : World) : Prop := w.confirmed = some true ∧ Rehab118 w ∧ Absent w

/-- 회생계획인가의 결정으로 실권(면책)되었다. 제251조 본문·단서(제140조 제1항의 벌금 등은 제외)와 위 두 법리.
[법리] 과징금은 제140조 제1항의 청구권이 아니다(2013두5159).
인가결정의 효력만 말한다. 절차를 안 뒤에도 1월 안에 보완하지 않은 경우(`Neglected`) 나중에 어떻게 되는지는 정하지 않는다. -/
def Forfeited (w : World) : Prop :=
  ForfeitBase w ∧ ¬ CommonClaim w ∧ ¬ (w.fine = some true) ∧ ¬ DueProcess w ∧ ¬ Contingent w ∧
  ¬ LateSettled w ∧ ¬ (w.keptByPlan = some true)

/-- 절차를 안 뒤 1월의 보완 기간이 절차 종결 전에 다 지났는데 신고하지 않았다. [법리] 1월이 지나기 전에 절차가
종결되면 보완신고를 게을리했다고 할 수 없다(2023다249685). 종결일을 모르면 정하지 않는다. -/
def Neglected (w : World) : Prop :=
  w.filed = some false ∧
  match w.awareOn, w.terminatedOn with
  | some a, some t => monthEnd a < t
  | _, _ => w.openPoint

/-! ## 채권의 확정: 제170조~제174조 (옛 회사정리법 제147조·제149조) -/

/-- 조사기간의 말일(특별조사기일)이 지난 뒤 1월 안이다(제170조 제2항, 제172조 제2항).
[법리] 이의채권이 되기 전에 미리 한 신청은 기간 안의 신청이 아니다(2012다31789). -/
def InWindow (w : World) : Prop :=
  match w.examEnd, w.routeOn with
  | some e, some r => Before w e r ∧ WithinMonth w e r
  | _, _ => w.routeInWindow = some true

/-- [법리] 미리 한 수계신청의 흠이 치유된다(2025다215725): 소송 계속 중 이의채권이 되었고, 상대방이 이의하지 않거나
적법을 전제로 행동했으며, 절차에 지장이 없고 실권이 가혹하다. 늦은 신청은 치유되지 않는다. -/
def Cured (w : World) : Prop :=
  (match w.examEnd, w.routeOn with
   | some e, some r => r ≤ e
   | _, _ => w.routeBeforeExam = some true) ∧
  w.opponentRelied = some true ∧ w.harsh

/-- 이의채권의 확정을 구하는 절차가 맞다(제174조의 집행권원 여부는 따지지 않은 것).
* 이의가 없으면 신고한 대로 확정되므로(제166조·제168조) 어느 절차도 할 이익이 없다([법리] 2013다17971).
* 개시 당시 소송이 계속 중이면 수계, 아니면 조사확정재판을 신청해야 한다. [법리] 새로 이행의 소나 확정의 소를 내는 것은
  부적법하다(2011다10310). 옛 회사정리법에서는 조사기일부터 1월 안에 확정의 소를 낸다(제147조). -/
def RouteBase (w : World) : Prop :=
  w.objected = some true ∧
  match w.route with
  | some .determination => w.act = .drba ∧ w.suitPending = some false ∧ InWindow w
  | some .takeover => w.suitPending = some true ∧ (InWindow w ∨ Cured w)
  | some .objectionSuit => w.act = .drba ∧
      (match w.decisionServedOn, w.routeOn with
       | some d, some r => WithinMonth w d r
       | _, _ => w.routeInWindow = some true)
  | some .confirmSuit => w.act = .cra ∧ w.suitPending = some false ∧ InWindow w
  | some .performSuit => False
  | none => False

/-- 신고되었거나 목록에 적혔다(제170조 제1항, 옛 회사정리법 제147조의 전제. 98다20202: 신고는 소송요건). -/
def Participating (w : World) : Prop :=
  w.filed = some true ∨ w.filedInPeriod = some true ∨ w.listed = some true ∨ ∃ f, w.filedOn = some f

/-- 신고된 회생채권의 확정을 구하는 소·신청이 절차에 맞지 않아 부적법하거나 할 이익이 없다.
회생채권이 아닌 채권의 소나, 조사·이의의 대상이 아닌 조세(제156조·제157조)에는 쓰지 않는다. 그래서 `¬ RouteBase w`만
증명한 것은 약한 목표로 센다. -/
def RouteBad (w : World) : Prop :=
  Participating w ∧ Rehab118 w ∧ w.tax = false ∧ ¬ RouteBase w

/-- 절차가 맞고, 집행권원·종국판결이 있는 채권이 아니다(있으면 이의자가 제174조에 따라 다투어야 한다). -/
def RouteOK (w : World) : Prop := Participating w ∧ RouteBase w ∧ w.titled = some false

/-! ## 일반 정리 -/

theorem common_of_wage (w : World) (h : WageCommon w) : CommonClaim w := Or.inl h
theorem common_of_wageDelay (w : World) (h : WageDelayCommon w) : CommonClaim w := Or.inr (Or.inl h)
theorem common_of_tax (w : World) (h : TaxCommon w) : CommonClaim w := Or.inr (Or.inr (Or.inl h))
theorem common_of_bilateral (w : World) (h : Bilateral w) : CommonClaim w :=
  Or.inr (Or.inr (Or.inr (Or.inl h)))
theorem common_of_restitution (w : World) (h : Restitution w) : CommonClaim w :=
  Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))
theorem common_of_unjust (w : World) (h : UnjustAfter w) : CommonClaim w :=
  Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))
theorem common_of_trusteeAct (w : World) (h : TrusteeAct w) : CommonClaim w :=
  Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))
theorem common_of_supplyGap (w : World) (h : SupplyGap w) : CommonClaim w :=
  Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))
theorem common_of_supply20 (w : World) (h : Supply20 w) : CommonClaim w :=
  Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))
theorem common_of_permitted (w : World) (h : w.permitted = some true) (hi : w.indispensable) : CommonClaim w :=
  Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨h, hi⟩)))))))))
theorem common_of_adminCost (w : World) (h : w.adminCost) : CommonClaim w :=
  Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))))
theorem common_of_contractDelay (w : World) (h : ContractDelay w) : CommonClaim w := by
  simp [CommonClaim, h]
theorem common_of_takenOverCosts (w : World) (h : TakenOverCosts w) : CommonClaim w := by
  simp [CommonClaim, h]

/-- 인가 없이 절차가 폐지되면 실권되지 않는다(98다20202). -/
theorem not_forfeited_of_unconfirmed (w : World) (h : w.confirmed = some false) : ¬ Forfeited w := by
  intro f; have := f.1.1; simp [h] at this
/-- 회생채권이 아니면 실권되지 않는다. -/
theorem not_forfeited_of_not_rehab (w : World) (h : ¬ Rehab118 w) : ¬ Forfeited w := fun f => h f.1.2.1
/-- 공익채권은 실권되지 않는다. -/
theorem not_forfeited_of_common (w : World) (h : CommonClaim w) : ¬ Forfeited w := fun f => f.2.1 h
/-- 목록 기재나 효력 있는 신고가 있으면 실권되지 않는다. -/
theorem not_forfeited_of_present (w : World) (h : ¬ Absent w) : ¬ Forfeited w := fun f => h f.1.2.2
/-- 절차를 알지 못했고 관리인이 알고도 목록에 적지 않았으면 실권되지 않는다(2011그256). -/
theorem not_forfeited_of_dueProcess (w : World) (h : DueProcess w) : ¬ Forfeited w := fun f => f.2.2.2.1 h
/-- 신고를 기대할 수 없었던 공동불법행위자의 구상권은 실권되지 않는다(2014다82439). -/
theorem not_forfeited_of_contingent (w : World) (h : Contingent w) : ¬ Forfeited w := fun f => f.2.2.2.2.1 h
/-- 조세는 심리 관계인집회가 끝나기 전에 신고했으면 실권되지 않는다. -/
theorem not_absent_of_tax_filed (w : World) (ht : w.tax = true) (hf : ¬ NotFiled w) : ¬ Absent w := by
  rintro ⟨_, h | ⟨h, _⟩⟩
  · exact hf h
  · simp [ht] at h
/-- 이의가 없으면 확정을 구하는 절차를 할 수 없다. -/
theorem not_route_of_no_objection (w : World) (h : w.objected = some false) : ¬ RouteBase w := by
  intro r; have := r.1; simp [h] at this
/-- 새로 낸 이행의 소는 회생채권 확정의 절차가 아니다. -/
theorem not_route_of_performSuit (w : World) (h : w.route = some .performSuit) : ¬ RouteBase w := by
  intro r; have := r.2; simp [h] at this

/-- 모델을 적을 때 쓰는 기본값. -/
def World.base : World where
  act := .drba
  petition := none
  commence := none
  confirmed := none
  terminatedOn := none
  filingEnd := none
  hearingEnd := none
  cause := none
  causeOn := none
  causeBefore := none
  mainCause := False
  wage := false
  wageConverted := none
  wageDelayFrom := none
  trusteeActOn := none
  trusteeActAfter := none
  fromTrusteeAct := False
  reciprocal := False
  bothOpen := none
  elected := none
  noRescission := none
  noAnswer := none
  delayOfContract := none
  suitTakenOver := none
  opponentCosts := none
  trusteeRescinded := none
  counterReturn := none
  unjustOn := none
  supplyOn := none
  ordinarySupply := none
  continuousDuty := none
  permitted := none
  indispensable := False
  adminCost := False
  otherCommon := False
  tax := false
  taxItem := none
  dueOn := none
  duePassed := none
  withheld := none
  fine := none
  keptByPlan := none
  listed := none
  filed := none
  filedOn := none
  filedInPeriod := none
  noFault := False
  obstacleEnd := none
  aroseOn := none
  filedInMonth := none
  unaware := none
  awareOn := none
  trusteeKnew := False
  reimburseAfter := none
  noExpect := False
  reimbursement := none
  creditorFiledFull := none
  noObjectionToLate := none
  speciallyExamined := none
  objected := none
  suitPending := none
  titled := none
  route := none
  routeOn := none
  examEnd := none
  decisionServedOn := none
  routeInWindow := none
  routeBeforeExam := none
  opponentRelied := none
  harsh := False
  openPoint := False

/-! ## 기간 계산과 경계의 확인 -/

/-- 1월의 말일: 보통의 달, 해당일이 없는 달, 달의 마지막 날에서 시작, 윤년, 해를 넘김. -/
example : monthEnd 20201218 = 20210118 ∧ monthEnd 20210129 = 20210228 ∧ monthEnd 20210228 = 20210331 ∧
    monthEnd 20200130 = 20200229 ∧ monthEnd 20210131 = 20210228 ∧ monthEnd 20211231 = 20220131 := by decide

/-- 2019다243420: 2017. 6. 15. 신청이면 20일이 되는 날은 2017. 5. 26.이다. 5. 25. 공급은 들지 않는다. -/
example : dayNum 20170615 = dayNum 20170526 + 20 ∧ ¬ dayNum 20170615 ≤ dayNum 20170525 + 20 := by decide

/-- 제8호의2의 경계: 시행 전날 신청한 사건에는 적용하지 않는다. -/
example (w : World) (hs : w.supplyOn = some 20160825) (hp : w.petition = some 20160829) : ¬ Supply20 w := by
  simp [Supply20, hs, hp]

/-- 시행일에 신청한 사건에는 적용한다. -/
example (w : World) (ha : w.act = .drba) (ho : w.ordinarySupply = some true) (hs : w.supplyOn = some 20160825)
    (hp : w.petition = some 20160830) : Supply20 w := by
  simp only [Supply20, ha, ho, hs, hp, Before]; exact ⟨trivial, trivial, by decide, by decide, Or.inl (by decide)⟩

/-- 납부기한이 개시일과 같은 날: 옛 회사정리법에서는 공익채권이고, 하루 앞서면 아니다. -/
example (w : World) (ha : w.act = .cra) (ht : w.taxItem = some .vat) (hd : w.dueOn = some 19980218)
    (hc : w.commence = some 19980218) : TaxCommon w := by simp [TaxCommon, ListedTax, NotDue, ht, hd, hc, ha]
example (w : World) (hd : w.dueOn = some 19980217) (hc : w.commence = some 19980218) : ¬ TaxCommon w := by
  simp [TaxCommon, NotDue, hd, hc]

/-- 조사기간 말일 뒤 1월의 말일까지는 기간 안이고, 열흘이 더 지나면 공휴일을 따지지 않고도 도과다. -/
example (w : World) (he : w.examEnd = some 20091016) (hr : w.routeOn = some 20091116) : InWindow w := by
  simp only [InWindow, he, hr, Before, WithinMonth]; exact ⟨Or.inl (by decide), Or.inl (by decide)⟩
example (w : World) (he : w.examEnd = some 20091016) (hr : w.routeOn = some 20091127) : ¬ InWindow w := by
  simp only [InWindow, he, hr, Before, WithinMonth]
  rintro ⟨_, h | ⟨h, _⟩⟩ <;> revert h <;> decide

/-- 반례: 신고가 없었다는 것만으로는 실권이 나오지 않는다(인가결정이 있었는지 모른다). -/
example : ∃ w : World, w.filed = some false ∧ w.listed = some false ∧ ¬ Forfeited w :=
  ⟨{ World.base with filed := some false, listed := some false }, rfl, rfl, by
    simp [Forfeited, ForfeitBase, World.base]⟩

/-- 반례: 본문 요건만으로는 실권이 아니다. 절차를 몰랐고 관리인이 알았으면 살아남는다. -/
example : ∃ w : World, ForfeitBase w ∧ ¬ Forfeited w :=
  ⟨{ World.base with
      confirmed := some true, cause := some .contract, causeBefore := some true, listed := some false
      filed := some false, unaware := some true, trusteeKnew := True },
    by simp [ForfeitBase, Rehab118, CauseBefore, Absent, NotFiled, World.base],
    by simp [Forfeited, DueProcess, World.base]⟩

/-- 실권의 결론은 비어 있지 않다. -/
example : ∃ w : World, Forfeited w :=
  ⟨{ World.base with
      confirmed := some true, cause := some .contract, causeBefore := some true, listed := some false
      filed := some false },
    by simp [Forfeited, ForfeitBase, Rehab118, CauseBefore, Absent, NotFiled, CommonClaim, WageCommon,
      WageDelayCommon, TaxCommon, ListedTax, Bilateral, Restitution, UnjustAfter, TrusteeAct, SupplyGap, Supply20,
      TakenOverCosts, LateSettled, ContractDelay, DueProcess, Contingent, ProgressCommon, ClosurePayCommon, World.base]⟩

/-- 반례: 하자나 채무불이행 손해가 개시 뒤에 생겼다는 것만으로는 회생채권이 아니라는 결론이 나오지 않는다. -/
example : ∃ w : World, w.cause = some .defect ∧ w.causeOn = some 20090925 ∧ w.commence = some 20090506 ∧ Rehab118 w :=
  ⟨{ World.base with
      cause := some .defect, causeOn := some 20090925, commence := some 20090506, mainCause := True },
    rfl, rfl, rfl, by simp [Rehab118]⟩

/-- 반례: 공동불법행위가 아니어도 신고를 기대할 수 없었던 구상권은 실권되지 않는다(2021다227476의 일반 법리). -/
example (w : World) (h : w.reimburseAfter = some true) (hn : w.noExpect) : ¬ Forfeited w :=
  not_forfeited_of_contingent w ⟨h, hn⟩

/-- 특별조사기일에서 조사까지 마친 추완신고는 받아들여지고, 동시에 실권되지 않는다. -/
example (w : World) (h : w.speciallyExamined = some true) : SupplementOK w ∧ ¬ Forfeited w :=
  ⟨Or.inl (Or.inr h), fun f => f.2.2.2.2.2.1 (Or.inr h)⟩

/-- 채권자가 채권 전부로 참가했으면 신고기간 뒤 생긴 구상권의 신고(제153조)로는 받아들여지지 않는다. -/
example (w : World) (h : Barred126 w) : ¬ (Late153 w ∧ ¬ Barred126 w) := fun x => x.2 h

/-- 교통세는 새 법 사건에서도 제9호의 세목이다. -/
example (w : World) (ht : w.taxItem = some .transport) (hc : w.commence = some 20101001)
    (hd : w.dueOn = some 20101031) : TaxCommon w := by
  simp [TaxCommon, ListedTax, NotDue, ht, hc, hd]

/-- 조세나 신고하지 않은 채권에서는 `RouteBad`가 나오지 않는다. -/
example (w : World) (h : w.tax = true) : ¬ RouteBad w := by
  intro r; have := r.2.2.1; simp [h] at this

/-- 시행 경계: 관계인집회가 끝난 날과 같은 날의 신고는 `openPoint` 없이는 어느 쪽도 아니다. -/
example : (∃ w : World, w.filedOn = some 20110615 ∧ w.hearingEnd = some 20110615 ∧ FiledBeforeHearing w) ∧
    ∃ w : World, w.filedOn = some 20110615 ∧ w.hearingEnd = some 20110615 ∧ NotFiled w :=
  ⟨⟨{ World.base with filedOn := some 20110615, hearingEnd := some 20110615, openPoint := True }, rfl, rfl, by
      simp [FiledBeforeHearing, Before]⟩,
   ⟨{ World.base with filedOn := some 20110615, hearingEnd := some 20110615 }, rfl, rfl, by
      simp [NotFiled, Before, World.base]⟩⟩

/-- 반례: 변경계약이 있어도 중간공정마다 기성고를 확정해 지급하기로 했으면 `ProgressCommon`이 서지 않는다. -/
example (w : World) (h : w.stagePriced = some true) : ¬ ProgressCommon w := by
  rintro ⟨_, h', _⟩; simp [h] at h'

/-- 반례: 관리인이 변경계약을 맺지 않았으면 기성부분의 대금이라는 것만으로는 `ProgressCommon`이 서지 않는다. -/
example (w : World) (h : w.workAmended = some false) : ¬ ProgressCommon w := by
  rintro ⟨_, _, h'⟩; simp [h] at h'

/-- 반례: 대기발령이 사용자의 귀책사유로 인한 것이 아니면 휴업수당이 아니다. -/
example (w : World) (h : ¬ w.employerFault) : ¬ ClosurePayCommon w := fun x => h x.2.1

/-- 개시 뒤에 비로소 한 합의에 대한 과징금은 이 갈래로 회생채권이 되지 않는다. -/
example (w : World) (hc : w.cause = some .cartelPart) (h : w.agreedBefore = some false) : ¬ Rehab118 w := by
  simp [Rehab118, PreAgreement, hc, h]

end VJK.Civil.RehabFiling

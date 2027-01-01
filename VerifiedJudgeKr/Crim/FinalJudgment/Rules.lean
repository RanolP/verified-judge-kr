import VerifiedJudgeKr.Basic

/-!
# 면소·공소기각·일사부재리: 형사소송법 제326조~제329조 (명제 규칙)

조문 원문은 싣지 않는다. 조문 위치·시행일은 각 정의 옆과 `docs/jeop326/rules.json`, `docs/jeop326/versions.md`에 있다.

1. **원자 사실**(`World`의 값 필드): 먼저 있은 처분의 종류, 확정 여부, 선고·발령·확정일, 공소사실의 범행일 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드, `rules.json`의 `evaluative`): 기본적 사실관계의 동일성, 1개의 행위,
   포괄일죄 등. 법원이 여러 사정을 종합해 판단하므로 사실에서 끌어내는 규칙을 두지 않는다. 그 판결에서 **다툰 점**이면
   전제로 받지 않는다(순환). 다투지 않은 점을 법원이 말한 구절이 있을 때만 `Assessments`로 받는다.
3. **규칙**: 어떤 처분이 확정판결의 효력을 갖는지, 그 효력이 어느 때까지의 행위에 미치는지, 공소기각 사유가 있는지.

`none`은 "판결문에 없음"이다. 정리는 모든 `w`에 대한 것이므로 값을 모르면 어느 결론도 나오지 않는다. 다만 정의에서는
`none`도 하나의 값이라 `= none`을 전제로 받으면 결론이 생긴다. 그래서 `= none`은 `rules.json`의 `whole_text_fields`에만
허용하고, `prior`·`priorFinal`·`relation`·`act`·`ref`에는 허용하지 않는다.
사람 검토 전이다.

## 다루지 않는 것

공소시효(제326조 제3호)와 고소기간, 친고죄·반의사불벌죄의 고소취소(제327조의 두 호), 친족상도례, 상소기간,
상소의 이익, 재판권(제327조 제1호)의 세부, 공소권 남용(소추재량권의 일탈), 공소장일본주의, 공소사실의 특정.
-/

namespace VJK.Crim.FinalJudgment

/-! ## 원자 사실의 어휘 -/

/-- 이 공소 전에 있은 처분의 종류(사실). -/
inductive Prior
  /-- 유죄·무죄·면소의 판결(재심판결이 아닌 것). -/
  | judgment
  /-- 재심판결. -/
  | retrial
  /-- 약식명령. -/
  | summaryOrder
  /-- 확정된 뒤 정식재판청구권 회복결정이 확정된 약식명령. -/
  | reopenedOrder
  /-- 즉결심판. -/
  | quickTrial
  /-- 도로교통법의 통고처분(범칙금). -/
  | trafficNotice
  /-- 경범죄 처벌법의 통고처분(범칙금). -/
  | minorNotice
  /-- 조세범 처벌절차법의 통고처분. -/
  | taxNotice
  /-- 외국 법원의 판결. -/
  | foreign
  /-- 과태료 등 행정상 질서벌·제재. -/
  | adminFine
  /-- 교정시설의 징벌. -/
  | discipline
  /-- 소년법의 보호처분. -/
  | juvenileProtection
  /-- 가정폭력처벌법의 보호처분. -/
  | familyProtection
  /-- 가정폭력처벌법의 불처분결정. -/
  | familyNoDisposition
  /-- 검사의 불기소처분(혐의없음·기소유예 등). -/
  | noCharge
  /-- 공소기각의 재판. -/
  | dismissal
  deriving Repr, DecidableEq

/-- 사면의 종류(사실). 특별사면에는 특정한 자에 대한 감형·복권도 넣는다. -/
inductive Amnesty
  | general
  | special
  deriving Repr, DecidableEq

/-- 범죄 후 처벌 법령에 생긴 일(사실). -/
inductive LawChange
  /-- 형벌법규 자체 또는 그 위임을 받은 법령이 바뀌어 그 행위가 범죄를 구성하지 않게 되었다. -/
  | abolished
  /-- 법령이 처음부터 스스로 정한 유효기간이 지났다. -/
  | expired
  /-- 형벌법규도 그 위임 법령도 아닌 다른 법령이 바뀌었다. -/
  | otherLaw
  /-- 처벌 법령이 위헌결정으로 소급해 실효되었거나 법원이 처음부터 위헌·무효라고 선언했다. -/
  | void
  deriving Repr, DecidableEq

/-- 피고인인 법인의 상태(사실). -/
inductive Corp
  /-- 합병으로 소멸했다. -/
  | merged
  /-- 청산종결등기가 되었고 그 형사사건이 끝나지 않았다. -/
  | liquidationRegistered
  deriving Repr, DecidableEq

/-- 공소사실 범행의 때(사실). 근거를 하나만 적는다. -/
inductive ActTime
  /-- 범행의 시작일과 종료일(하루의 범행이면 같은 날). -/
  | dates (began ended : Date)
  /-- 법원이 효력의 기준시 전의 범행이다(`true`)/뒤의 범행이다(`false`)라고 직접 인정했다. 기준시는 판결이면 사실심 판결
  선고시, 재심판결이면 재심대상판결의 그것, 약식명령이면 발령시, 즉결심판이면 선고시, 통고처분이면 통고시, 이중기소이면
  먼저 기소된 사건의 사실심 판결 선고시다. 법원이 "확정 전"이라고만 했으면 `true`로 적지 못한다. "확정 후"는 `false`다. -/
  | stated (beforeCutoff : Bool)
  deriving Repr, DecidableEq

/-- 먼저 있은 재판에 관해 판결문이 적은 날(사실). 여럿이면 기준이 되는 날을 적는다. 무엇이 기준인지는 `cutoff`가 정한다. -/
inductive RefDate
  /-- 확정판결의 사실심 최종 재판일: 항소심이 열렸으면 항소심 판결 선고일, 항소이유서를 내지 않아 결정으로 항소가
  기각되었으면 그 항소기각 결정일(93도836), 항소가 없었으면 제1심 판결 선고일. -/
  | factRuling (d : Date)
  /-- 재심대상판결의 사실심 최종 판결 선고일. -/
  | originalRuling (d : Date)
  /-- 재심대상판결의 확정일(사실심 최종 선고일을 모를 때). -/
  | originalFinality (d : Date)
  /-- 약식명령의 발령일. -/
  | orderIssued (d : Date)
  /-- 약식명령의 고지(송달)일. -/
  | orderServed (d : Date)
  /-- 즉결심판의 선고일. -/
  | quickRuling (d : Date)
  /-- 소년 보호처분의 결정일. -/
  | protection (d : Date)
  /-- 확정일. -/
  | finality (d : Date)
  deriving Repr, DecidableEq

/-- 두 범죄사실의 관계(평가). 법원이 여러 사정을 종합해 판단한다. -/
inductive Relation
  /-- 기본적 사실관계가 동일하다(규범적 요소도 함께 본다). 통고처분에서는 공소사실이 통고 이유에 적힌 범칙행위 자체이거나
  그와 동일성이 인정되는 행위다. -/
  | sameFact
  /-- 1개의 행위로 한 상상적 경합이다. -/
  | oneAct
  /-- 상습범이 아닌 포괄일죄(영업범·연속범 등)다. -/
  | continuing
  /-- 상습범인 포괄일죄다. -/
  | habitual
  /-- 동일성이 없는 별개의 범죄다(실체적 경합). -/
  | separate
  deriving Repr, DecidableEq

/-! ## 효력이 미치는 시적 범위 -/

/-- 처분의 종류에 맞는 기준일이면 그날.
* 판결: [법리] 사실심리의 가능성이 있는 최후의 시점인 사실심 판결 선고시(82도2829: 항소심이 열렸으면 항소심 판결 선고시. 93도836: 항소이유서 미제출로 항소가 결정 기각되었으면 그 결정시).
* 재심판결: [법리 retrial_cutoff] 상습범으로 유죄의 확정판결을 받은 사람의 재심판결은 재심대상판결 뒤의 (같은 습벽의) 후행범죄에
  미치지 않는다(2018도20698, 2016도7281, 2016도756). 상습범이 아닌 포괄일죄는 이 판결들이 말하지 않아 `Covered`에서 정하지 않는다.
* 약식명령: [법리 cutoff_order] 고지일이 아니라 발령시(84도1129).
* 즉결심판: 선고시. 이를 말한 판결을 찾지 못했다. 판결·약식명령의 법리(심리할 수 있었던 최후의 때)를 옮긴 해석이다.
* 소년 보호처분: 결정일. 역시 같은 법리를 옮긴 해석이다. -/
def cutoff : Option Prior → Option RefDate → Option Date
  | some .judgment, some (.factRuling d) => some d
  | some .retrial, some (.originalRuling d) => some d
  | some .summaryOrder, some (.orderIssued d) => some d
  | some .quickTrial, some (.quickRuling d) => some d
  | some .juvenileProtection, some (.protection d) => some d
  | _, _ => none

/-- 이날 뒤의 범행이면 기준시 뒤의 범행이라고 할 수 있는 날: 기준일이거나, 기준시보다 앞설 수 없는 고지일·확정일.
재심판결의 확정일은 쓰지 않는다(그 뒤의 범행도 기준시 뒤이지만 다룬 판결이 없다). -/
def afterRef : Option Prior → Option RefDate → Option Date
  | some .judgment, some (.finality d) => some d
  | some .retrial, some (.originalFinality d) => some d
  | some .summaryOrder, some (.finality d) => some d
  | some .summaryOrder, some (.orderServed d) => some d
  | some .quickTrial, some (.finality d) => some d
  | p, r => cutoff p r

/-- 범행이 기준시 뒤라고 인정되었다(일부라도 앞서면 아니다). -/
def AfterCutoffOf (p : Option Prior) (a : Option ActTime) (r : Option RefDate) : Prop :=
  match a with
  | some (.stated b) => b = false
  | some (.dates b _) => ∃ d, afterRef p r = some d ∧ d < b
  | none => False

/-- 범행 기간의 끝이 기준시 뒤다(계속된 범행의 뒷부분이 재판 뒤까지 이어졌다). -/
def EndsAfterOf (p : Option Prior) (a : Option ActTime) (r : Option RefDate) : Prop :=
  match a with
  | some (.stated b) => b = false
  | some (.dates _ e) => ∃ d, afterRef p r = some d ∧ d < e
  | none => False

/-- 한 쟁점의 세계: 피고인 한 사람의 공소사실 하나와, 그 전에 있은 처분(또는 공소) 하나.
값 필드는 원자 사실, `relation`과 `Prop` 필드는 평가적 원시 술어다.

`coherent`는 사실이 아니라 말뜻이다. 이미 재판·통고된 바로 그 사실이거나 그와 1개의 행위인 범행은 그 재판·통고 뒤에
있을 수 없다. 모델을 만들 때 `coherent := by simp [AfterCutoffOf, afterRef, cutoff]`로 보인다. -/
structure World where
  -- 먼저 있은 처분
  /-- 먼저 있은 처분의 종류. -/
  prior : Option Prior
  /-- 그 재판·처분이 확정되었는지. -/
  priorFinal : Option Bool
  /-- 그 재판에 관해 판결문이 적은 날. -/
  ref : Option RefDate
  /-- 확정된 재판이 상습범의 구성요건으로 처벌한 것인지. -/
  convictedAsHabitual : Option Bool
  -- 이 공소사실
  /-- 두 범행 사이에 같은 습벽의 범행에 대한 다른 유죄판결이 선고되어 확정되었는지. -/
  splitByOther : Option Bool
  /-- 공소사실 범행의 때. -/
  act : Option ActTime
  /-- [평가] 두 범죄사실의 관계. 그 판결에서 다툰 점이면 전제로 받지 않는다. -/
  relation : Option Relation
  /-- 말뜻에 따른 제약(위 설명). -/
  coherent : relation = some .sameFact ∨ relation = some .oneAct → ¬ AfterCutoffOf prior act ref
  -- 통고처분(도로교통법, 경범죄 처벌법, 조세범 처벌절차법)
  /-- 통고처분을 받았다. -/
  noticeIssued : Option Bool
  /-- 통고받은 범칙금(통고 내용)을 냈다(이행했다). -/
  noticePaid : Option Bool
  /-- 검사가 (즉결심판 청구 절차를 거치지 않고) 공소를 제기한 사건인지. 납부기간이 지난 뒤의 즉결심판 청구와 정식재판
  청구로 공판에 온 사건이면 `some false`다. -/
  prosecutorIndicted : Option Bool
  /-- 경찰서장이 임의로 통고처분을 취소했는지. 규칙에 쓰지 않는다(취소해도 같다). -/
  noticeCancelled : Option Bool
  /-- 범칙자가 통고처분에 이의를 신청했는지(`NoticeBar`의 설명). -/
  noticeObjected : Option Bool
  /-- 통고 불이행에 따른 즉결심판 청구를 판사가 기각했는지. -/
  quickClaimRejected : Option Bool
  /-- 세무서장 등이 고발한 뒤에 한 통고처분인지. -/
  noticeAfterAccusation : Option Bool
  /-- 보호처분이 소년법 제38조 제1항 제1호나 가정폭력처벌법 제46조에 따라 취소되어 송치되었는지. -/
  protectionRevoked : Option Bool
  -- 사면, 법령 개폐
  /-- 사면의 종류. -/
  amnesty : Option Amnesty
  /-- 범죄 후 처벌 법령에 생긴 일. -/
  lawChange : Option LawChange
  /-- 종전 위반행위의 처벌을 유지하는 경과규정이 있는지. -/
  savingClause : Option Bool
  -- 공소제기의 절차
  /-- 검사가 공소장을 법원에 냈는지(뒤늦게라도 냈으면 `some true`). -/
  indictmentFiled : Option Bool
  /-- 공소장에 검사의 기명날인 또는 서명이 있는지. -/
  prosecutorSigned : Option Bool
  /-- 빠진 기명날인·서명을 검사가 뒤에 보완했는지. -/
  signatureCured : Option Bool
  /-- 범행을 유인한 사람이 수사기관이거나 수사기관의 지시·관여 아래 움직였는지. -/
  inducerIsAgent : Option Bool
  -- 이중기소
  /-- 이 공소제기 때 먼저 제기된 공소(정식재판이 청구된 즉결심판 사건 포함)가 계속 중이었는지. -/
  earlierPending : Option Bool
  /-- 두 공소가 같은 법원에 제기되었는지. 제12조·제13조가 말하는 여러 개의 법원에 나뉘어 있으면 `some false`다. -/
  sameCourt : Option Bool
  /-- 두 공소사실이 하나의 공소장에 적힌 것인지. -/
  sameIndictment : Option Bool
  /-- 나중 공소장이 먼저 기소된 사실까지 합쳐 전부를 포괄일죄로 심판해 달라는 것이거나, 먼저 기소한
  포괄일죄·상상적 경합에서 빠진 부분을 보태는 것인지(공소장변경의 취지). 다툰 점이면 사실로 적지 않는다. -/
  laterCoversAll : Option Bool
  -- 공소취소 뒤의 재기소
  /-- 공소취소에 의한 공소기각결정이 확정되었는지. -/
  withdrawalFinal : Option Bool
  /-- 공소취소 전에 가지고 있던 증거 밖의 증거를 공소취소 뒤에 얻었는지. -/
  newEvidenceFound : Option Bool
  /-- 그 증거를 공소취소 전에 충분히 수집·조사해 낼 수 있었는지. -/
  obtainableBefore : Option Bool
  -- 공소기각결정
  /-- 이 공소가 취소되었는지. -/
  withdrawnNow : Option Bool
  /-- 피고인이 사망했는지. -/
  defendantDied : Option Bool
  /-- 피고인인 법인의 상태. -/
  corp : Option Corp
  /-- 이 사건이 재심개시결정이 확정되어 다시 심판하는 사건(제438조)인지. 통상의 공판·상소이면 `some false`다.
  먼저 있은 재판이 재심판결이라는 `Prior.retrial`과 다르다. -/
  inRetrial : Option Bool
  -- 평가적 원시 술어
  /-- [평가] 공소사실의 죄가 그 사면령의 대상이다. -/
  amnestyCovers : Prop
  /-- [평가] 다른 법령의 변경이 그 형벌법규에 따른 범죄의 성립·처벌과 직접 관련된 형사법적 관점의 변화다. -/
  penalRelevance : Prop
  /-- [평가] 그 다른 법령의 변경으로 이 행위가 범죄를 구성하지 않게 되었다. -/
  noLongerCrime : Prop
  /-- [평가] 유인자가 사술·계략 등으로 본래 범의가 없던 사람에게 범의를 일으켰다. -/
  inducedIntent : Prop
  /-- [평가] 공소취소 전의 증거만으로는 무죄가 선고될 가능성이 있으나 새 증거를 더하면 충분히 유죄의 확신을 가질 정도다. -/
  convincing : Prop
  /-- [평가] 공소장에 적힌 사실이 진실하더라도 범죄가 되지 않음이 기재 자체로 명백하다. -/
  noCrimeOnFace : Prop
  -- 규칙이 값을 정하지 않는 부분
  /-- 범행일이 기준일과 같은 날이거나 범행 기간이 기준일에 걸친 경우 등의 앞뒤. 전제로 적을 수 없다. -/
  undeterminedTiming : Prop
  -- 2027-01에 더한 필드. 모르면 none(평가는 False)이다.
  /-- 검사가 공소장 없이 사건기록만 법원에 보낸 날. -/
  recordsOnlyOn : Option Date := none
  /-- 검사가 공소장을 법원에 낸 날. -/
  indictmentOn : Option Date := none
  /-- 공소장의 장 사이에 검사의 간인이 빠졌는지. -/
  sealMissing : Option Bool := none
  /-- 공소장 전부를 같은 검사가 작성했는지. -/
  sameAuthor : Option Bool := none
  /-- [평가] 공소장의 형식과 내용이 연속된 것으로 일체성이 인정된다. -/
  unified : Prop := False
  /-- 먼저 기소된 공소사실의 범행 기간(시작일, 종료일). 달까지만 적혔으면 그 달의 첫날. -/
  earlierActs : Option (Date × Date) := none
  /-- 나중에 기소된 공소사실의 범행 기간. -/
  laterActs : Option (Date × Date) := none
  /-- 두 공소사건이 병합되어 하나의 절차에서 심리되었는지. -/
  consolidated : Option Bool := none
  /-- 피고인이 사망한 날. -/
  diedOn : Option Date := none
  /-- 상소의 대상인 사실심 판결의 선고일. -/
  appealedRulingOn : Option Date := none
  /-- 그 판결이 유죄판결인지. -/
  appealedGuilty : Option Bool := none
  /-- 그 심급의 변호인이 상소했는지. -/
  appealByCounsel : Option Bool := none
  /-- 상소가 피고인의 사망에 따른 공소기각 결정을 구하는 취지인지. -/
  appealSeeksDismissal : Option Bool := none
  /-- 통고처분이 이 공소사실에 적힌 바로 그 범행을 이유로 한 것인지(사실). 다른 행위와의 동일성 평가(`relation`)가 아니다. -/
  noticeActCharged : Option Bool := none
  /-- 법리가 "특별한 사정이 없는 한"이라고 남겨 둔 특별한 사정을 법원이 인정했는지. -/
  specialCircumstance : Option Bool := none
  /-- 특별한 사정의 효과처럼 판결이 말하지 않아 규칙이 답을 정하지 않는 부분. 전제로 적을 수 없다. -/
  undeterminedOther : Prop := False

/-! ## 확정판결의 효력을 갖는 처분: 형사소송법 제326조 제1호 -/

/-- 먼저 있은 처분이 확정판결이거나, 법률이 확정판결과 같은 효력(다시 벌 받지 않는 효력)을 준 것이다.
* 판결·재심판결: 확정되어야 한다.
* 약식명령: 형사소송법 제457조. 즉결심판: 즉결심판에 관한 절차법 제16조(1989. 6. 16. 법률 제4131호.
  그 전의 조문은 확인하지 못했다. `docs/jeop326/versions.md`).
* 도로교통법의 범칙금 납부: 제164조 제3항(2006. 6. 1. 법률 제7545호 시행 전 제119조 제3항).
* 경범죄 처벌법의 범칙금 납부: 제8조 제3항(2013. 3. 22. 법률 제11401호 시행 전 제7조 제3항, 더 앞서는 제7조 제2항).
* 조세범 처벌절차법의 통고 이행: 제15조 제3항(2012. 7. 1. 시행본). [법리 tax_after_accusation] 고발한 뒤의 통고처분은
  권한이 없어진 뒤의 것이라 "특별한 사정이 없는 한" 효력이 없고, 이행해도 일사부재리의 효력이 없다(2014도10748).
  특별한 사정이 인정된 때의 효과는 정하지 않는다(`undeterminedOther`).
* 그 밖의 처분은 확정판결이 아니다: 외국판결(83도2366), 과태료(91도2536), 교정시설의 징벌(2000도3874),
  정식재판청구권 회복결정이 확정된 약식명령([법리 reopened_order] 확정력이 없어진다, 2007도798),
  소년·가정 보호처분(85도21. 공소기각 사유는 `ProtectionBar`), 가정폭력 불처분결정([법리 no_disposition] 2016도5423),
  불기소처분, 공소기각의 재판. -/
def HasFinalForce (w : World) : Prop :=
  match w.prior with
  | some .judgment | some .retrial | some .summaryOrder | some .quickTrial => w.priorFinal = some true
  | some .trafficNotice | some .minorNotice => w.noticePaid = some true
  | some .taxNotice => w.noticePaid = some true ∧
      (w.noticeAfterAccusation ≠ some true ∨ (w.specialCircumstance = some true ∧ w.undeterminedOther))
  | _ => False

/-- 범행이 기준시 뒤다. -/
def AfterCutoff (w : World) : Prop := AfterCutoffOf w.prior w.act w.ref

/-- 범행이 기준시 전이다. 범행일이 기준일과 같거나 기간이 기준일에 걸치면, 또 적힌 날이 확정일·고지일뿐이고 범행이 그 전이면
정하지 않는다(`undeterminedTiming`). -/
def BeforeCutoff (w : World) : Prop :=
  match w.act with
  | some (.stated b) => b = true
  | some (.dates b e) =>
    ¬ (∃ d, afterRef w.prior w.ref = some d ∧ d < b) ∧
      ((∃ d, cutoff w.prior w.ref = some d ∧ e < d) ∨ w.undeterminedTiming)
  | none => w.undeterminedTiming

/-! ## 효력이 미치는 물적 범위 -/

/-- [법리] 상습범인 포괄일죄에서는 확정된 재판이 상습범으로 기소되어 처단된 것이어야 나머지 범행에 효력이 미친다.
기본 구성요건의 범죄로 처단되는 데 그쳤으면 미치지 않는다(2001도3206 전원합의체, 2004. 9. 16.).
상습범이 아닌 포괄일죄(영업범 등)에는 이 제한을 두지 않았다. 이 전원합의체가 종전 판례를 바꿨다. 그 전의 판결에서
반대 결론이 난 것은 `rule_conflict`로 둔다. -/
def HabitualOk (w : World) : Prop := w.convictedAsHabitual = some true

/-- [법리] 두 범행 사이에 같은 습벽의 범행에 대한 유죄판결이 확정되어 있으면 포괄일죄가 그 앞뒤로 나뉜다
(99도2744, 2018도20698 전원합의체, 2016도756). 상습범이 아닌 포괄일죄도 같다(2008도1857). 중간의 판결이 상습범으로
처단한 것이어야 하는지는 확인하지 못했다. 나뉜 뒤의 재판의 효력은 앞의 범행에 미치지 않는다. -/
def Split (w : World) : Prop := w.splitByOther = some true

/-- 확정된 처분의 효력이 이 공소사실에 미친다.
* 통고처분: [법리 penalty_scope, penalty_after] 통고처분 때까지의 행위 가운데 통고 이유에 적힌 범칙행위 자체와 그와 동일성이 인정되는 행위에만
  미친다(2009도12249, 2022도10024). 같은 때와 곳의 행위라도 별개의 형사범죄행위에는 미치지 않는다(2006도4322).
  그래서 포괄일죄·상상적 경합으로는 넓히지 않았다(해석).
* 재판: 기본적 사실관계가 같거나, [법리] 상상적 경합인 죄이거나(2017도11687), 포괄일죄이면서 기준시 전의 범행이다
  (`Split`이 아니어야 하고, 상습범이면 `HabitualOk`도). 별개의 범죄에는 미치지 않는다.
  같은 사실이라도 범행이 기준시 뒤까지 이어졌으면 전부에 미친다고 하지 못한다(`undeterminedTiming`).
  재심판결이 상습범을 처벌한 것이 아니면 포괄일죄의 후행범죄에 미치는지 정하지 않는다(`undeterminedOther`). -/
def Covered (w : World) : Prop :=
  match w.prior with
  | some .trafficNotice | some .minorNotice | some .taxNotice => w.relation = some .sameFact
  | _ =>
    match w.relation with
    | some .sameFact | some .oneAct => ¬ EndsAfterOf w.prior w.act w.ref ∨ w.undeterminedTiming
    | some .continuing => ¬ Split w ∧ (BeforeCutoff w ∨
        (w.prior = some .retrial ∧ w.convictedAsHabitual ≠ some true ∧ w.undeterminedOther))
    | some .habitual => HabitualOk w ∧ ¬ Split w ∧ BeforeCutoff w
    | some .separate | none => False

/-! ## 면소: 형사소송법 제326조 -/

/-- 제1호: 확정판결(또는 같은 효력의 처분)이 있고 그 효력이 이 공소사실에 미친다. -/
def FinalBar (w : World) : Prop := HasFinalForce w ∧ Covered w

/-- 제2호: 사면. [법리 general_amnesty] 일반사면만 말한다(99도2983, 2011도1932 전원합의체). 사면법 제5조 제1항 제1호·제2호. -/
def AmnestyBar (w : World) : Prop := w.amnesty = some .general ∧ w.amnestyCovers

/-- 제4호: 범죄 후의 법령개폐로 형이 폐지되었다.
[법리] 형벌법규 자체나 그 위임 법령이 바뀌었으면 반성적 고려인지 따지지 않는다. 처벌을 유지하는 경과규정이 있거나
처음부터 정한 유효기간이 지난 것이면 아니다. 다른 법령의 변경은 그 때문에 범죄가 되지 않게 되었고
형사법적 관점의 변화여야 한다(2020도16420 전원합의체, 2022. 12. 22.; 그 전의 동기설 판례를 바꿨다).
[법리] 처벌 법령이 위헌·무효이면 면소가 아니라 무죄다(2010도5986 전원합의체). -/
def RepealBar (w : World) : Prop :=
  match w.lawChange with
  | some .abolished => w.savingClause ≠ some true
  | some .otherLaw => w.noLongerCrime ∧ w.penalRelevance ∧ w.savingClause ≠ some true
  | _ => False

/-! ## 공소기각의 판결: 형사소송법 제327조 (제329조 포함) -/

/-- 공소기각 판결의 사유 가운데 이 파일이 다루는 것. -/
inductive Ground327
  | illegalInvestigation
  | doubleCharge
  | reindictment
  | procedureVoid
  deriving Repr, DecidableEq

/-- 재판하는 날 `d`에 그 사유가 제327조의 몇째 호인가. 2026. 10. 2. 시행 법률 제21857호가 "중대한 위법수사"(제2호)와
"소추재량권의 현저한 일탈"(제3호)을 새로 두고 종전 제2호~제6호를 제8호·제4호~제7호로 옮겼다.
부칙에 제327조의 적용례·경과조치가 없어 재판할 때의 법에 따르는 것으로 적었다(해석). 사유의 성립 여부는 바꾸지 않는다. -/
def itemNo (g : Ground327) (d : Date) : Nat :=
  if d < 20261002 then
    match g with
    | .illegalInvestigation | .procedureVoid => 2
    | .doubleCharge => 3
    | .reindictment => 4
  else
    match g with
    | .illegalInvestigation => 2
    | .doubleCharge => 4
    | .reindictment => 5
    | .procedureVoid => 8

/-- [법리 notice_blocks] 통고처분을 받고 범칙금을 내지 않은 범칙행위에는 납부기간 전후를 불문하고 검사가 바로 공소를 제기할 수 없다.
경찰서장의 즉결심판 청구 절차를 거쳐야 하고, 경찰서장이 통고처분을 임의로 취소해도 같다(2017도13409, 2020도15194,
2021도15467). 범칙자가 즉결심판 청구 절차를 거쳐 공판에 온 사건과, 즉결심판 청구가 기각되어 송치된 사건(즉결심판에 관한 절차법 제5조)은
다르다. 2021도15467은 이 법리가 범칙자의 이의신청이 없었던 사안의 것이고, 이의를 신청했으면 경찰서장이 납부기간 전에도
즉결심판을 청구할 수 있다고 했다. 이의를 신청한 때 검사가 바로 기소할 수 있는지는 말하지 않아 정하지 않는다(`undeterminedOther`).
[법리 penalty_scope] 제한은 통고 이유에 적힌 그 범칙행위(`noticeActCharged`)와 그와 동일성이 인정되는 행위(`relation`)에만 미치고,
[법리 penalty_after] 통고 뒤의 행위에는 미치지 않는다(2022도10024, 2023도751). -/
def NoticeBar (w : World) : Prop :=
  (w.prior = some .trafficNotice ∨ w.prior = some .minorNotice) ∧
  w.noticeIssued = some true ∧ w.noticePaid ≠ some true ∧
  w.prosecutorIndicted = some true ∧ w.quickClaimRejected ≠ some true ∧
  (w.noticeObjected ≠ some true ∨ w.undeterminedOther) ∧
  (w.relation = some .sameFact ∨ (w.noticeActCharged = some true ∧ ¬ AfterCutoff w))

/-- 확정된 보호처분을 받은 사건을 다시 기소했다: 소년법 제53조, 가정폭력처벌법 제16조.
[법리 protection_dismissal] 확정판결이 아니므로 면소가 아니라 공소기각이고, 포괄일죄인 사건도 같다(소년: 85도21, 96도47. 가정폭력: 2016도5423). 보호처분이 취소되어 송치된
경우(두 조의 단서)는 뺀다. 상상적 경합인 사건은 말한 판결을 찾지 못했다(이 술어의 부정을 증명하지 않는다). 확정 요건은 가정폭력 쪽에만 조문에 있다. -/
def ProtectionBar (w : World) : Prop :=
  (w.prior = some .juvenileProtection ∨ (w.prior = some .familyProtection ∧ w.priorFinal = some true)) ∧
  w.protectionRevoked ≠ some true ∧
  (w.relation = some .sameFact ∨
    (w.prior = some .juvenileProtection ∧ (w.relation = some .habitual ∨ w.relation = some .continuing) ∧
      BeforeCutoff w))

/-- [법리 signature] 검사의 기명날인 또는 서명이 없는 공소장으로 한 공소제기는 "특별한 사정이 없는 한" 무효이고, 공소를 제기한 검사가
뒤에 보완하면 유효하게 될 수 있다(2019도17150, 2007도4961, 2010도17052). 보완 밖의 특별한 사정은 정하지 않는다(`undeterminedOther`). 형사소송법 제57조 제1항, 제254조 제1항. 제57조 제1항은 2008. 1. 1. 시행 법률 제8496호
(2007. 6. 1. 공포) 전에는 서명날인을 요구하고 기명날인으로 갈음하게 했다(`docs/jeop326/versions.md`). -/
def SignatureVoid (w : World) : Prop :=
  w.prosecutorSigned = some false ∧ w.signatureCured ≠ some true ∧
    (w.specialCircumstance ≠ some true ∨ w.undeterminedOther)

/-- 검사가 공소장을 끝내 내지 않아 공소제기가 성립하지 않았다. [법리] 공소장의 제출은 공소제기의 본질적 요소이고,
뒤에 내면 그때 공소제기가 성립한다(2003도2735). 공소제기가 무효인 경우(제327조)와 다르므로 `Dismiss327`에 넣지 않는다. -/
def Unfiled (w : World) : Prop := w.indictmentFiled = some false

/-- [법리] 위법한 함정수사에 따른 공소제기는 무효다(2005도1247). 수사기관과 관련 없는 사람이 유인했으면 아니다. -/
def Entrapment (w : World) : Prop :=
  w.inducerIsAgent = some true ∧ w.inducedIntent

/-- 공소가 제기된 사건에 같은 법원에 다시 공소가 제기되었다.
* [법리 separate_indictment] 별개의 공소장으로 다시 기소한 경우만 말한다(82도1199).
* [법리] 먼저 기소된 사실까지 합쳐 전부를 포괄일죄로 심판해 달라는 추가기소는 공소장변경과 같이 보아
  실체판단을 한다(96도1698, 93도2178, 상상적 경합은 2012도2087). 그런 취지가 아니라고 인정된 때에만 사유로 본다.
* 같은 사건이 여러 개의 법원에 계속되면 제12조·제13조에 따라 심판할 법원이 정해지고, 재판할 수 없게 된 법원은
  제328조 제1항 제3호의 공소기각결정을 한다. 그래서 같은 법원이라는 사실(`sameCourt = some true`)이 있어야 이 사유로 본다.
  모르면 결론이 나오지 않는다. 제328조 제1항 제3호는 `Dismiss328`에 넣지 않았다. -/
def DoubleCharge (w : World) : Prop :=
  w.earlierPending = some true ∧ w.sameCourt = some true ∧ w.sameIndictment ≠ some true ∧
  (w.relation = some .sameFact ∨
    (w.laterCoversAll = some false ∧
      (w.relation = some .oneAct ∨
        ((w.relation = some .continuing ∨ w.relation = some .habitual) ∧ BeforeCutoff w))))

/-- 공소취소로 공소기각결정이 확정된 범죄사실을 다른 중요한 증거의 발견 없이 다시 기소했다(제329조, 제327조).
[법리] 범죄사실을 변경해 재기소해도 같다(2008도9634). "다른 중요한 증거"는 공소취소 전에 가지고 있던 증거 밖의
증거로서 더하면 충분히 유죄의 확신을 가질 정도의 것이고(77도1308), 공소취소 전에 충분히 수집·조사해 낼 수 있었던 증거는
들지 않는다(2020도16827). -/
def ReindictBar (w : World) : Prop :=
  w.withdrawalFinal = some true ∧ w.relation = some .sameFact ∧
  match w.newEvidenceFound with
  | some b => b = false ∨ w.obtainableBefore = some true ∨ ¬ w.convincing
  | none => w.obtainableBefore = some true ∨ ¬ w.convincing

/-- 이 파일이 다루는 공소기각 판결의 사유가 있다. -/
def Dismiss327 (w : World) : Prop :=
  NoticeBar w ∨ ProtectionBar w ∨ SignatureVoid w ∨ Entrapment w ∨ DoubleCharge w ∨ ReindictBar w

/-! ## 공소기각의 결정: 형사소송법 제328조 제1항 -/

/-- 제2호 뒷부분: 피고인인 법인이 존속하지 않게 되었다. [법리] 합병으로 소멸하면 그렇지만(2005도4471은 존속법인이
형사책임을 잇지 않는다고 했다), 청산종결등기가 되었더라도 그 형사사건이 끝나지 않았으면 존속한다
(84도693, 2018도14261). -/
def CorpGone (w : World) : Prop := w.corp = some .merged

/-- 공소기각결정의 사유가 있다: 공소취소(제1호), 사망·법인 소멸(제2호), 범죄가 될 사실이 없는 공소장(제4호).
제3호(제12조·제13조)는 다루지 않는다.
* 제2호는 재심의 심판에 적용하지 않는다: 제438조 제2항. 사망자를 위한 재심청구(그 제1호)와 유죄의 선고를 받은 사람이
  재심판결 전에 사망한 때(제2호)다. 재심 사건이 아니라는 사실(`inRetrial = some false`)이 있어야 제2호를 쓴다. 모르면
  결론이 나오지 않는다.
* 제438조 제2항은 사망과 심신장애만 말한다. 재심 중 법인이 소멸한 경우는 다룬 판결을 찾지 못해 사유가 있다고 하지
  않았다(해석). 그래서 이 술어의 부정은 "사유가 없다"는 뜻으로 쓰지 않는다(허용 목표에도 없다). -/
def Dismiss328 (w : World) : Prop :=
  w.withdrawnNow = some true ∨
  (w.inRetrial = some false ∧ (w.defendantDied = some true ∨ CorpGone w)) ∨
  w.noCrimeOnFace

/-! ## 2027-01에 더한 규칙 -/

/-- [법리 late_filing] 2003도2735 s11~s14(앞부분은 2015도3682도 같다): 공소장의 제출은 공소제기의 본질적 요소다. 검사가 공소장 없이 기록만 보낸 것은 공소제기가
성립하지 않은 것이지 성립했으나 무효인 것(제327조 제2호)이 아니고, 뒤에 공소장을 내면 그때 공소제기가 성립한다.
그래서 기록만 보냈다는 이유로 공소를 기각할 수 없고 뒤의 공소장에 따라 실체를 판단한다.
뒤에 낸 공소장에 다른 흠이 없다는 것, 그래서 법원이 실체판단을 해야 한다는 것까지 말하지는 않는다(약한 목표). -/
def LateFiling (w : World) : Prop :=
  w.indictmentFiled = some true ∧ ∃ a b, w.recordsOnlyOn = some a ∧ w.indictmentOn = some b ∧ a < b

/-- [법리 missing_seal] 2019도16259 s7~s11: 공소장에는 간인하거나 이에 준하는 조치를 해야 하지만(형사소송법 제57조 제2항), 간인이 없더라도
형식과 내용이 연속된 것으로 일체성이 인정되고 같은 검사가 작성했다고 인정되면 효력이 없는 서류가 아니고, 공소제기는
제327조 제2호의 무효가 아니다. 기명날인·서명이 없는 경우(`SignatureVoid`)는 다르다. -/
def SealMissingOk (w : World) : Prop :=
  w.sealMissing = some true ∧ w.unified ∧ w.sameAuthor = some true ∧ ¬ SignatureVoid w

/-- 두 범행 기간이 겹치지 않는다. -/
def ActsDisjoint (w : World) : Prop :=
  ∃ p q, w.earlierActs = some p ∧ w.laterActs = some q ∧ (p.2 < q.1 ∨ q.2 < p.1)

/-- [법리 joint_parts] 2007도2595, 93도2178 s23: 별개의 범행으로 나누어 기소된 둘이 병합 심리되는 과정에서 (상습범이 아닌) 포괄일죄로 밝혀졌으면,
추가기소는 누락된 부분을 추가·보충하는 취지로 보아 전부에 실체판단을 한다. 석명절차를 거치지 않았어도 같다. 이중기소가 아니다.
상습범은 넣지 않았다(99도3929는 이미 상습범으로 기소한 뒤의 별도 기소를 이중기소로 본다. 단순일죄를 먼저 기소한 때는 2011도15356이 같은 법리를
상습범에도 썼다).
추가기소가 보충하는 취지가 아니라고 법원이 인정한 경우(`laterCoversAll = some false`)는 뺀다. 그래서 `DoubleCharge`와 함께 서지 않는다
(`not_double_of_joint`). -/
def JointlyTriedParts (w : World) : Prop :=
  w.relation = some .continuing ∧ ActsDisjoint w ∧ w.sameIndictment = some false ∧ w.consolidated = some true ∧
    w.laterCoversAll ≠ some false

theorem not_double_of_joint (w : World) (h : JointlyTriedParts w) : ¬ DoubleCharge w := by
  rintro ⟨_, _, _, h1 | ⟨h2, _⟩⟩
  · rw [h.1] at h1; cases h1
  · exact h.2.2.2.2 h2

/-- [법리 counsel_appeal] 2023도6106 s7: 원심의 변호인은 피고인의 상소권을 대리할 뿐이라 피고인이 사망하면 상소하지 못하는 것이 원칙이지만
(98도253, 2014도8268), 사실심 법원이 사망을 간과하고 유죄판결을 선고했으면 공소기각 결정을 구하는 취지로 상소할 수 있다. -/
def CounselAppealOk (w : World) : Prop :=
  w.appealByCounsel = some true ∧ w.appealSeeksDismissal = some true ∧ w.appealedGuilty = some true ∧
    ∃ d r, w.diedOn = some d ∧ w.appealedRulingOn = some r ∧ d < r

/-- 변호인의 그 상소가 적법하고 제328조 제1항의 공소기각 사유가 있다. -/
def DismissOnCounselAppeal (w : World) : Prop := CounselAppealOk w ∧ Dismiss328 w

/-! ## 규칙에 관한 일반 정리 -/

theorem not_finalBar_of_no_force (w : World) (h : ¬ HasFinalForce w) : ¬ FinalBar w := fun b => h b.1
theorem not_finalBar_of_not_covered (w : World) (h : ¬ Covered w) : ¬ FinalBar w := fun b => h b.2
/-- 기준시 뒤의 범행은 재판·통고된 그 사실도, 그와 1개의 행위도 아니다. -/
theorem not_same_of_after (w : World) (h : AfterCutoff w) :
    w.relation ≠ some .sameFact ∧ w.relation ≠ some .oneAct :=
  ⟨fun e => w.coherent (Or.inl e) h, fun e => w.coherent (Or.inr e) h⟩

/-- 앞이면서 뒤일 수는 없다. -/
theorem not_before_of_after (w : World) (h : AfterCutoff w) : ¬ BeforeCutoff w := by
  unfold AfterCutoff AfterCutoffOf at h
  unfold BeforeCutoff
  cases ha : w.act with
  | none => simp [ha] at h
  | some a =>
    cases a with
    | stated b => simp only [ha] at h ⊢; simp [h]
    | dates b e => simp only [ha] at h ⊢; exact fun x => x.1 h

/-- 기준시 뒤의 범행에는 확정판결의 효력이 미치지 않는다. 재심판결이면 상습범을 처벌한 것이어야 한다. -/
theorem not_finalBar_of_after (w : World) (h : AfterCutoff w)
    (hr : w.prior = some .retrial → w.convictedAsHabitual = some true) : ¬ FinalBar w := by
  intro ⟨_, hc⟩
  have hs := not_same_of_after w h
  have hb := not_before_of_after w h
  unfold Covered at hc
  split at hc
  · exact hs.1 hc
  · exact hs.1 hc
  · exact hs.1 hc
  · split at hc
    · exact hs.1 (by assumption)
    · exact hs.2 (by assumption)
    · rcases hc.2 with h1 | ⟨h1, h2, _⟩
      · exact hb h1
      · exact h2 (hr h1)
    · exact hb hc.2.2
    · exact hc
    · exact hc
/-- 별개의 범죄에는 확정된 처분의 효력이 미치지 않는다. -/
theorem not_finalBar_of_separate (w : World) (h : w.relation = some .separate) : ¬ FinalBar w := by
  intro ⟨_, hc⟩
  unfold Covered at hc
  split at hc <;> simp_all
/-- 확정된 재판을 받은 바로 그 사실이면 면소다. -/
theorem finalBar_of_same (w : World) (hf : HasFinalForce w) (h : w.relation = some .sameFact)
    (he : ¬ EndsAfterOf w.prior w.act w.ref) : FinalBar w := by
  refine ⟨hf, ?_⟩
  unfold Covered
  split <;> simp_all
/-- 통고처분 뒤의 행위에는 통고처분에 따른 공소제기의 제한이 미치지 않는다. -/
theorem not_noticeBar_of_after (w : World) (h : AfterCutoff w) : ¬ NoticeBar w :=
  fun b => b.2.2.2.2.2.2.elim (not_same_of_after w h).1 fun x => x.2 h
theorem dismiss_of_notice (w : World) (h : NoticeBar w) : Dismiss327 w := Or.inl h
theorem dismiss_of_protection (w : World) (h : ProtectionBar w) : Dismiss327 w := Or.inr (Or.inl h)
theorem dismiss_of_signature (w : World) (h : SignatureVoid w) : Dismiss327 w := Or.inr (Or.inr (Or.inl h))
theorem dismiss_of_entrapment (w : World) (h : Entrapment w) : Dismiss327 w :=
  Or.inr (Or.inr (Or.inr (Or.inl h)))
theorem dismiss_of_double (w : World) (h : DoubleCharge w) : Dismiss327 w :=
  Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))
theorem dismiss_of_reindict (w : World) (h : ReindictBar w) : Dismiss327 w :=
  Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h))))

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  prior := none
  priorFinal := none
  ref := none
  convictedAsHabitual := none
  splitByOther := none
  act := none
  relation := none
  coherent := by simp
  noticeIssued := none
  prosecutorIndicted := none
  protectionRevoked := none
  noticePaid := none
  noticeCancelled := none
  noticeObjected := none
  quickClaimRejected := none
  noticeAfterAccusation := none
  amnesty := none
  lawChange := none
  savingClause := none
  indictmentFiled := none
  prosecutorSigned := none
  signatureCured := none
  inducerIsAgent := none
  earlierPending := none
  sameCourt := none
  sameIndictment := none
  laterCoversAll := none
  withdrawalFinal := none
  newEvidenceFound := none
  obtainableBefore := none
  withdrawnNow := none
  defendantDied := none
  corp := none
  inRetrial := none
  amnestyCovers := False
  penalRelevance := False
  noLongerCrime := False
  inducedIntent := False
  convincing := False
  noCrimeOnFace := False
  undeterminedTiming := False

/-! ## 날짜 경계와 반례 -/

section Tests

/-- 확정된 약식명령이 있고 `d`일의 범행이 그와 (상습범 아닌) 포괄일죄다. -/
private def order (r : RefDate) (d : Date) (u : Prop) : World :=
  { World.base with
    prior := some .summaryOrder, priorFinal := some true, ref := some r, act := some (.dates d d),
    relation := some .continuing, undeterminedTiming := u, coherent := by simp }

/-- 1983. 8. 18. 발령: 전날의 범행에는 미친다. -/
example (u : Prop) : FinalBar (order (.orderIssued 19830818) 19830817 u) := by
  simp [order, FinalBar, HasFinalForce, Covered, Split, World.base, BeforeCutoff, afterRef, cutoff]
/-- 발령 다음 날(고지·확정 전)의 범행에는 미치지 않는다. -/
example (u : Prop) : ¬ FinalBar (order (.orderIssued 19830818) 19830819 u) :=
  not_finalBar_of_after _ (by simp [order, AfterCutoff, AfterCutoffOf, afterRef, cutoff]) (by simp [order])
/-- 발령 당일의 범행은 날짜만으로 정해지지 않는다(어느 쪽도 증명되지 않는다). -/
example : ¬ (∀ u, FinalBar (order (.orderIssued 19830818) 19830818 u)) ∧
    ¬ (∀ u, ¬ FinalBar (order (.orderIssued 19830818) 19830818 u)) := by
  simp [order, FinalBar, HasFinalForce, Covered, Split, World.base, BeforeCutoff, afterRef, cutoff]
  exact ⟨⟨False, id⟩, ⟨True, trivial⟩⟩
/-- 고지일만 알면 그 전의 범행이라고 해서 효력이 미친다고 하지 못한다. -/
example : ¬ (∀ u, FinalBar (order (.orderServed 19830909) 19830907 u)) := by
  simp [order, FinalBar, HasFinalForce, Covered, Split, World.base, BeforeCutoff, afterRef, cutoff]
  exact ⟨False, id⟩
/-- 확정되지 않은 약식명령에는 효력이 없다. -/
example : ¬ FinalBar { order (.orderIssued 19830818) 19830817 False with priorFinal := some false } := by
  simp [order, FinalBar, HasFinalForce]
/-- 상습범이면 비상습범으로 처벌된 재판의 효력은 미치지 않고, 상습범으로 처벌된 재판의 효력은 미친다. -/
example : ¬ FinalBar { order (.orderIssued 19830818) 19830817 False with
    relation := some .habitual, convictedAsHabitual := some false, coherent := by simp } := by
  simp [order, FinalBar, Covered, HabitualOk]
example : FinalBar { order (.orderIssued 19830818) 19830817 False with
    relation := some .habitual, convictedAsHabitual := some true, coherent := by simp } := by
  simp [order, FinalBar, HasFinalForce, Covered, HabitualOk, Split, World.base, BeforeCutoff, afterRef, cutoff]
/-- 상습범으로 처벌된 재판이라도 중간에 다른 확정판결이 있으면 앞의 범행에 미치지 않는다. -/
example : ¬ FinalBar { order (.orderIssued 19830818) 19830817 False with
    relation := some .habitual, convictedAsHabitual := some true, splitByOther := some true, coherent := by simp } := by
  simp [order, FinalBar, Covered, Split]
/-- 상습범의 재심대상판결 뒤의 범행에는 재심판결의 효력이 미치지 않는다. -/
example : ¬ FinalBar { order (.originalRuling 20150101) 20150601 False with
    prior := some .retrial, relation := some .habitual, convictedAsHabitual := some true, coherent := by simp } :=
  not_finalBar_of_after _ (by simp [order, AfterCutoff, AfterCutoffOf, afterRef, cutoff]) (by simp)
/-- 상습범이 아닌 포괄일죄의 재심판결이면 어느 쪽도 증명되지 않는다. -/
example : ¬ (∀ u, ¬ FinalBar { order (.originalRuling 20150101) 20150601 False with
    prior := some .retrial, undeterminedOther := u, coherent := by simp [order] }) := by
  simp [order, FinalBar, HasFinalForce, Covered, Split, World.base, BeforeCutoff, afterRef, cutoff]
  exact ⟨True, trivial⟩
/-- 과태료를 냈고 사실이 같아도 면소 사유가 아니다. -/
example : ¬ FinalBar { World.base with
    prior := some .adminFine, priorFinal := some true, relation := some .sameFact,
    coherent := by simp [AfterCutoffOf, World.base] } :=
  not_finalBar_of_no_force _ (by simp [HasFinalForce])
/-- 범칙금을 냈으면 면소이고 통고처분 사유의 공소기각은 아니다. 내지 않았으면 그 반대다. -/
private def notice (paid : Bool) : World :=
  { World.base with
    prior := some .minorNotice, noticeIssued := some true, prosecutorIndicted := some true,
    noticePaid := some paid,
    relation := some .sameFact, coherent := by simp [AfterCutoffOf, World.base] }
example : FinalBar (notice true) ∧ ¬ NoticeBar (notice true) := by
  simp [notice, FinalBar, NoticeBar, HasFinalForce, Covered, EndsAfterOf, World.base]
example : ¬ FinalBar (notice false) ∧ NoticeBar (notice false) := by
  simp [notice, FinalBar, NoticeBar, HasFinalForce, Covered, EndsAfterOf, World.base]
/-- 아무것도 모르는 세계에서는 면소도 공소기각도 "아님"도 모든 `w`의 정리가 되지 않는다. -/
example : ¬ (∀ w, ¬ FinalBar w) ∧ ¬ (∀ w, ¬ Dismiss327 w) ∧ ¬ (∀ w, ¬ Dismiss328 w) := by
  refine ⟨fun h => h (notice true) ?_, fun h => h (notice false) (Or.inl ?_),
    fun h => h { World.base with defendantDied := some true, inRetrial := some false }
      (Or.inr (Or.inl ⟨rfl, Or.inl rfl⟩))⟩ <;>
  simp [notice, FinalBar, NoticeBar, HasFinalForce, Covered, EndsAfterOf, World.base]
/-- 같은 사실이라도 판결 선고 뒤까지 이어진 범행 전부가 면소라는 결론은 나오지 않는다. -/
example : ¬ (∀ u, FinalBar { World.base with
    prior := some .judgment, priorFinal := some true, ref := some (.factRuling 20200101),
    act := some (.dates 20190601 20200601), relation := some .sameFact, undeterminedTiming := u,
    coherent := by simp [AfterCutoffOf, afterRef, cutoff] }) := by
  simp [FinalBar, HasFinalForce, Covered, EndsAfterOf, afterRef, cutoff]
  exact ⟨False, id⟩
/-- 상상적 경합의 추가기소가 어떤 취지인지 모르면 이중기소가 아니다. 취소되어 송치된 보호처분 사건의 기소는 막히지 않는다. -/
example : ¬ DoubleCharge { World.base with
    earlierPending := some true, sameCourt := some true, sameIndictment := some false, relation := some .oneAct,
    coherent := by simp [AfterCutoffOf, World.base] } := by
  simp [DoubleCharge, World.base]
example : ¬ ProtectionBar { World.base with
    prior := some .juvenileProtection, protectionRevoked := some true, relation := some .sameFact,
    coherent := by simp [AfterCutoffOf, World.base] } := by
  simp [ProtectionBar]
/-- 납부기간이 지나 즉결심판 청구를 거쳐 공판에 온 사건은 막히지 않는다. -/
example : ¬ NoticeBar { notice false with prosecutorIndicted := some false } := by
  simp [NoticeBar]
/-- 이의를 신청했으면 어느 쪽도 증명되지 않는다. -/
example : ¬ (∀ u, NoticeBar { notice false with noticeObjected := some true, undeterminedOther := u }) ∧
    ¬ (∀ u, ¬ NoticeBar { notice false with noticeObjected := some true, undeterminedOther := u }) := by
  simp [notice, NoticeBar, World.base]
  exact ⟨⟨False, id⟩, ⟨True, trivial⟩⟩
/-- 통고처분이 공소사실의 그 범행을 이유로 한 것이면 동일성 평가 없이도 막힌다. 통고 뒤의 행위이면 막히지 않는다. -/
example : NoticeBar { World.base with
    prior := some .minorNotice, noticeIssued := some true, prosecutorIndicted := some true,
    act := some (.dates 20200223 20200223), noticeActCharged := some true, coherent := by simp [World.base] } := by
  simp [NoticeBar, World.base, AfterCutoff, AfterCutoffOf, afterRef, cutoff]
/-- 서명이 없는 공소장이라도 다른 특별한 사정이 인정되면 어느 쪽도 증명되지 않는다. -/
example : ¬ (∀ u, SignatureVoid { World.base with
    prosecutorSigned := some false, specialCircumstance := some true, undeterminedOther := u }) := by
  simp [SignatureVoid, World.base]
  exact ⟨False, id⟩
/-- 고치기 전의 `DoubleCharge`. 법원이 같은지 묻지 않아 아래 반례에서 잘못된 결론이 섰다. -/
private def oldDoubleCharge (w : World) : Prop :=
  w.earlierPending = some true ∧ w.sameIndictment ≠ some true ∧
  (w.relation = some .sameFact ∨
    (w.laterCoversAll = some false ∧
      (w.relation = some .oneAct ∨
        ((w.relation = some .continuing ∨ w.relation = some .habitual) ∧ BeforeCutoff w))))
/-- 같은 사실로 별개의 공소장이 둘 있다. `c`는 두 공소가 같은 법원에 제기되었는지다. -/
private def twice (c : Option Bool) : World :=
  { World.base with
    earlierPending := some true, sameCourt := c, sameIndictment := some false, relation := some .sameFact,
    coherent := by simp [AfterCutoffOf, World.base] }
/-- 반례: 두 공소가 서로 다른 법원에 제기되었다. 고치기 전에는 제327조의 이중기소가 섰다. 이제 서지 않는다. -/
example : oldDoubleCharge (twice (some false)) ∧ ¬ DoubleCharge (twice (some false)) := by
  simp [oldDoubleCharge, DoubleCharge, twice]
/-- 같은 법원이면 그대로 선다. 같은 법원인지 모르면 서지 않는다. -/
example : DoubleCharge (twice (some true)) ∧ ¬ DoubleCharge (twice none) := by
  simp [DoubleCharge, twice]
/-- 고치기 전의 `Dismiss328`. 재심을 가르지 않아 아래 반례에서 잘못된 결론이 섰다. -/
private def oldDismiss328 (w : World) : Prop :=
  w.withdrawnNow = some true ∨ w.defendantDied = some true ∨ CorpGone w ∨ w.noCrimeOnFace
/-- 피고인이 사망한 사건. `r`은 재심의 심판인지다. -/
private def died (r : Option Bool) : World := { World.base with defendantDied := some true, inRetrial := r }
/-- 반례: 재심의 심판 중 피고인이 사망했다. 고치기 전에는 공소기각 사유가 섰다. 제438조 제2항에 따라 이제 서지 않는다. -/
example : oldDismiss328 (died (some true)) ∧ ¬ Dismiss328 (died (some true)) := by
  simp [oldDismiss328, Dismiss328, died, CorpGone, World.base]
/-- 통상의 사건에서는 그대로 선다. 재심인지 모르면 서지 않는다. -/
example : Dismiss328 (died (some false)) ∧ ¬ Dismiss328 (died none) := by
  simp [Dismiss328, died, CorpGone, World.base]
/-- 제327조의 호 번호는 2026. 10. 2.에 바뀐다. -/
example : itemNo .procedureVoid 20261001 = 2 ∧ itemNo .procedureVoid 20261002 = 8 ∧
    itemNo .doubleCharge 20261001 = 3 ∧ itemNo .doubleCharge 20261002 = 4 ∧
    itemNo .reindictment 20261001 = 4 ∧ itemNo .reindictment 20261002 = 5 := by decide

/-- 2027-01에 더한 규칙: 아무것도 모르는 세계에서는 어느 것도 서지 않는다. -/
example : ¬ LateFiling World.base ∧ ¬ SealMissingOk World.base ∧ ¬ JointlyTriedParts World.base ∧
    ¬ DismissOnCounselAppeal World.base := by
  simp [LateFiling, SealMissingOk, JointlyTriedParts, DismissOnCounselAppeal, CounselAppealOk, World.base]
/-- 기록만 보내고 공소장을 끝내 내지 않았으면 서지 않는다. -/
example : ¬ LateFiling { World.base with recordsOnlyOn := some 20021116, indictmentFiled := some false } := by
  simp [LateFiling]
/-- 간인뿐 아니라 기명날인·서명도 없으면 서지 않는다. -/
example : ¬ SealMissingOk { World.base with sealMissing := some true, unified := True, sameAuthor := some true,
                                            prosecutorSigned := some false } := by
  simp [SealMissingOk, SignatureVoid, World.base]
/-- 범행 기간이 겹치거나 병합 심리되지 않았으면 서지 않는다. -/
example : ¬ JointlyTriedParts { World.base with
    relation := some .continuing, coherent := by simp, sameIndictment := some false, consolidated := some true,
    earlierActs := some (19910609, 19911127), laterActs := some (19911101, 19921007) } := by
  simp [JointlyTriedParts, ActsDisjoint]
example : ¬ JointlyTriedParts { World.base with
    relation := some .continuing, coherent := by simp, sameIndictment := some false, consolidated := some false,
    earlierActs := some (19910609, 19911127), laterActs := some (19920101, 19921007) } := by
  simp [JointlyTriedParts]
/-- 유죄판결 선고 뒤에 사망했거나 무죄판결에 대한 상소이면 변호인의 예외적 상소가 아니다. -/
example : ¬ CounselAppealOk { World.base with appealByCounsel := some true, appealSeeksDismissal := some true,
                                              appealedGuilty := some true, diedOn := some 20230428, appealedRulingOn := some 20230427 } := by
  simp [CounselAppealOk]
example : ¬ CounselAppealOk { World.base with appealByCounsel := some true, appealSeeksDismissal := some true,
                                              appealedGuilty := some false, diedOn := some 20230426, appealedRulingOn := some 20230427 } := by
  simp [CounselAppealOk]

end Tests

end VJK.Crim.FinalJudgment

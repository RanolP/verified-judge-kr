import VerifiedJudgeKr.Basic

/-!
# 부정수표 단속법 제2조~제5조 (명제 규칙)

조문 원문은 싣지 않는다. 참조(공포번호·시행일·sha256)는 `data/statutes/부정수표단속법/`의 `index.tsv`와
`docs/badcheck2/rules.json`에 있다. 네 버전을 legalize-kr 이력에서 확인했다.

* 1961. 9. 1. 시행 법률 제645호: 제2조가 부정수표를 정의하고(제4호: 예금부족) 제4조가 발행인을 처벌한다.
  과실범, 허위신고죄, 소추조건이 없다.
* 1966. 3. 29. 시행 법률 제1747호(공포 후 30일이 경과한 날): 제2조 제1항~제3항, 제3조, 제4조(허위신고)의 틀.
* 1993. 12. 10. 시행 법률 제4587호: 제2조 제4항(회수·처벌불원) 신설. 경과규정 없음.
* 2010. 3. 24. 시행 법률 제10185호: 제3조 제1항 단서(상당한 주의와 감독) 신설. 경과규정 없음.

구분은 다른 영역과 같다. `World`의 값 필드는 원자 사실, `Prop` 필드와 `rules.json`의 `evaluative` 목록은
법원의 평가(`Assessments`에만 쓴다), 이 파일의 `def`는 규칙이다. 판례에서 온 부분은 `[법리]`로 적고
출처 판결은 `rules.json`의 `doctrines`에 둔다.

세계 하나는 피고인 한 사람과 수표 한 장(또는 같은 사정의 수표 묶음)이다.

## 다루지 않는 것
제2조 제1항의 과실범(제3항 가운데 `negligent`는 제2항의 과실범만 본다. 제1항의 과실범을 여기에 옮기지 않는다),
작성만 하고 교부하지 않은 경우, 사면·공소시효, 어음·수표의 민사 시효와 소구, 친고죄 일반, 형량·죄수·몰수, 금융기관의 고발의무(제7조), 위조수표 행사.
-/

namespace VJK.Crim.BadCheck

/-! ## 원자 사실의 어휘 -/

/-- 문제 된 죄의 조항(사실: 판결문이 적은 적용 법조). -/
inductive Charge
  /-- 1966. 3. 29. 전 법률의 예금부족 수표(구 제2조 제4호·제4조). -/
  | oldShort
  /-- 1966. 3. 29. 전 법률의 가설인 명의 수표, 약정 없는·거래정지처분 뒤의 수표, 등록과 다른 서명의 수표(구 제2조 제1호~제3호, 제4조). -/
  | oldIllegal
  /-- 제2조 제1항(가공인물 명의, 계약 없음·거래정지 뒤 발행, 등록과 다른 서명). -/
  | illegal
  /-- 제2조 제2항(발행 뒤 제시기일에 지급되지 아니하게 함). -/
  | dishonor
  /-- 제2조 제3항 가운데 제2항의 과실범. -/
  | negligent
  /-- 제4조(허위신고). -/
  | falseReport
  /-- 제5조(위조·변조). -/
  | forgery
  deriving Repr, DecidableEq

/-- 피고인이 그 수표에 대하여 가지는 지위(사실). -/
inductive Role
  /-- 스스로 발행했다(자기 명의, 가공인물의 명의, 또는 판결문이 누구 명의인지 따로 적지 않은 경우). -/
  | issuer
  /-- 다른 사람의 승낙을 얻어 그 명의로 자기가 발행했다(명의차용인). -/
  | borrower
  /-- 발행인이 법인·단체이고 피고인이 수표에 적힌 대표자 또는 작성자다(제3조 제1항). -/
  | corpSigner
  /-- 피고인이 발행인인 법인·단체다(제3조 제1항). -/
  | corp
  /-- 대리인으로서 발행했다(제3조 제2항). -/
  | agent
  /-- 대리인이 발행한 수표의 본인이다(제3조 제2항). -/
  | principal
  /-- 수표에 발행인이나 그 대표자로 적혀 있으나, 다른 사람이 권한 없이 그 명의를 모용해 발행했다.
  피고인이 몰랐는지는 `unawareOfIssue`에 따로 적는다. -/
  | impersonated
  /-- 위의 어느 것도 아니다(소지인, 배서인, 제3자 등). -/
  | outsider
  deriving Repr, DecidableEq

/-- 피고인 쪽이 수표에 한 행위(사실). -/
inductive Act
  /-- 수표용지에 기본요건을 작성해 상대방에게 교부했다(일부를 백지로 둔 발행을 포함한다). -/
  | delivered
  /-- 이미 발행된 수표의 발행일 등을 정정했다. -/
  | corrected
  /-- 이미 발행된 백지수표의 백지를 보충했다. -/
  | filled
  deriving Repr, DecidableEq

/-- 지급제시 당시 수표에 적힌 발행일(사실). -/
inductive FaceDate
  /-- 그 날짜가 발행일로 적혀 있었다. -/
  | on (d : Date)
  /-- 발행일이 적혀 있지 않았다. -/
  | blank
  /-- 어느 날인지 정할 수 없는 기재였다(예: "1106월 6일"). 2월 30일처럼 말일로 읽을 수 있는 기재는 여기에 넣지 않는다.
  발행일란 밖에 적은 날짜도 여기에 넣지 않고, 발행일란에 남은 날짜를 `on`으로 적는다. -/
  | notADate
  deriving Repr, DecidableEq

/-- 법원이 인정한 실제 지급거절 원인(사실). 은행이 적은 사유와 다르면 법원의 인정을 따른다. -/
inductive Refusal
  | shortFunds
  /-- 거래정지처분(무거래). -/
  | suspended
  /-- 수표계약의 해제·해지. -/
  | terminated
  /-- 그 밖의 사유(사고신고, 위조·변조 신고, 인감 상위, 형식 불비 등). -/
  | other
  deriving Repr, DecidableEq

/-- 제2조 제1항(구 제2조 제1호~제3호) 가운데 문제 된 호(사실: 공소사실이나 판결문이 지목한 것). -/
inductive IllegalKind
  | fictitiousName
  | noContract
  /-- 거래정지처분을 받은 뒤에 발행했다. -/
  | afterSuspension
  | signatureMismatch
  deriving Repr, DecidableEq

/-- 회수·처벌불원의 시기(사실). -/
inductive Timing
  | beforeIndictment
  /-- 공소제기 뒤 제1심판결 선고 전. -/
  | beforeFirstJudgment
  /-- 제1심판결 선고 뒤. -/
  | afterFirstJudgment
  /-- 제1심판결이 소송촉진 등에 관한 특례법에 따른 궐석판결이어서 재심이 개시된 경우, 그 재심의 제1심판결 선고 전. -/
  | beforeRetrialJudgment
  deriving Repr, DecidableEq

/-- 수표가 돌아온 경위(사실). -/
inductive Recovery
  /-- 발행인·작성자가 수표를 회수했다. -/
  | byDrawer
  /-- 공범이 수표를 회수했다. -/
  | byAccomplice
  /-- 수표가 회수되었다고 인정되었고, 누가 회수했는지는 적혀 있지 않다. -/
  | byUnnamed
  /-- 수표는 돌려받지 못한 채 수표금 상당액을 변제공탁했다. -/
  | depositOnly
  /-- 수표는 돌려받지 못한 채 제권판결로 수표가 무효가 되었다. -/
  | nullified
  /-- 발행인 쪽이 회수하지 못했다(위의 두 경우 말고). -/
  | notRecovered
  deriving Repr, DecidableEq

/-- **이 피고인에 대한** 처벌불원 의사를 표시한 사람(사실). 공범에 대한 의사표시는 적지 않는다(99도900).
법원이 그 사람을 소지인으로 인정한 구절이 있을 때만 `holder`로 적는다. 소지인인지는 의사를 표시한 때를 기준으로 본다. -/
inductive Wisher
  /-- 그때 수표를 실제로 소지한 사람(지급거절 뒤 환수받거나 양수해 소지한 사람을 포함한다). -/
  | holder
  /-- 환수받아 소지하다가 수표를 잃어버린 사람(분실 당시의 소지인). -/
  | lostHolder
  /-- 그때 수표를 소지하지 않은 전 소지인·배서인 등. -/
  | notHolder
  /-- 발행인·작성자 또는 그 공범. -/
  | drawerSide
  /-- 처벌불원 의사를 표시한 사람이 없다. -/
  | nobody
  deriving Repr, DecidableEq

/-- 금융기관에 신고한 **피고인**의 지위(사실). 피고인이 다른 사람을 이용해 신고하게 했으면 신고 명의가 아니라 피고인의 지위를 적는다. -/
inductive Reporter
  /-- 수표의 발행명의인(금융기관과 당좌예금계약을 맺은 사람). -/
  | drawer
  /-- 발행명의인인 법인을 대표하여 신고한 대표자. -/
  | drawerCorpRep
  /-- 명의를 빌려 발행한 사람(명의차용인). -/
  | borrower
  /-- 그 밖의 사람. -/
  | other
  deriving Repr, DecidableEq

/-- 수표에 한 위조·변조 행위의 모습(사실). -/
inductive ForgeAct
  /-- 발행 권한 없이 다른 사람 명의의 수표를 작성했다. -/
  | makeWithoutAuthority
  /-- 권한 없이 진정한 수표의 발행 관계 기재를 고쳤다. -/
  | alterWithoutAuthority
  /-- 백지수표를 보충권의 범위를 넘어 보충했다. -/
  | overfill
  /-- 만든 수표에 발행인의 날인이 없다. 수표법이 서명만으로도 발행할 수 있게 한 뒤(1995. 12. 6. 개정)에 서명이 있는 수표는 넣지 않는다. -/
  | unsealed
  /-- 발행 관계는 그대로 두고 배서만 위조했다. -/
  | endorsementOnly
  /-- 권한 있는 사람이 작성·변경했다. -/
  | authorized
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 판결문이 말하지 않은 값은 `none`이 아니라 "모르는 값"이다: 판례 정리는 모든 `w`에 대한 것이라
전제로 적지 않은 필드에서는 어떤 결론도 나오지 않는다. -/
structure World where
  charge : Charge
  role : Option Role
  act : Option Act
  /-- 그 수표가 피고인이 모르게 발행되었다. -/
  unawareOfIssue : Option Bool
  /-- 행위일: 제2조·제5조는 수표를 실제로 발행(작성·교부)·위조한 날, 제4조는 신고한 날. 수표에 적힌 발행일이 아니다. -/
  actDate : Option Date
  -- 제2조 제1항
  illegalKind : Option IllegalKind
  /-- 법원이 그 호의 사정이 발행 당시 있었다/없었다고 인정했는지. -/
  groundFound : Option Bool
  /-- 대리인이 발행한 수표에 대리관계가 표시되어 있다. -/
  agencyShown : Option Bool
  /-- 거래정지처분을 받은 날. -/
  suspendedOn : Option Date
  -- 제시와 지급거절
  faceDate : Option FaceDate
  presentDate : Option Date
  /-- 법원이 "지급제시기간 안에 제시되었다/아니었다"고 직접 인정했는지. -/
  withinPeriod : Option Bool
  /-- 법원이 휴일(수표법 제60조)이나 외국 발행(제29조 제2항) 때문에 10일과 달리 인정한 제시기간의 마지막 날. -/
  periodLastDay : Option Date
  refusal : Option Refusal
  /-- 회사정리법에 따른 보전처분 등 법률이 지급을 막는 처분이 있은 뒤에 제시되었다. -/
  restrainedAtPresent : Option Bool
  -- 백지보충
  /-- 금액란을 백지로 발행했고 나중에 다른 사람이 보충했다. -/
  amountBlank : Option Bool
  /-- 이 쟁점이 보는 것이 보충권을 넘는 초과 부분이다(쟁점의 범위). -/
  aboutExcess : Option Bool
  /-- 보충권으로 적을 수 있는 가장 큰 금액(원). -/
  authorityMax : Option Nat
  /-- 백지로 둔 발행일을 보충한 날. 발행일이 아닌 백지의 보충일은 적지 않는다. -/
  filledOn : Option Date
  /-- 발행인이 발행일을 백지로 수표를 주면서 "이날까지 원인채무를 갚지 않으면 발행일을 보충해 제시하라"고 정한 날. -/
  fillAgreedOn : Option Date
  /-- 발행인이 그 원인채무를 갚았다/갚지 않았다. -/
  debtPaid : Option Bool
  /-- 발행인이 그 뒤 소지인에게 보충권을 새로 주었다(제시를 더 미루기로 한 약정을 포함한다). -/
  newFillRight : Option Bool
  -- 제시되지 않으리라는 신뢰
  /-- 발행 당시 수표가 제시되지 않으리라고 피고인이 믿었다는 사정이 있는지. -/
  trustedNoPresent : Option Bool
  -- 소추조건
  /-- 판결 당시 제2조 제4항이 시행되고 있다(법원이 그 조항을 시행된 법으로 적용하거나 적었다). -/
  barInForceAtRuling : Option Bool
  recovery : Option Recovery
  recoveryTiming : Option Timing
  recoveredOn : Option Date
  wisher : Option Wisher
  wishTiming : Option Timing
  wishedOn : Option Date
  /-- 제1심판결 선고일. -/
  firstJudgmentOn : Option Date
  -- 허위신고
  reporter : Option Reporter
  /-- 신고를 받은 곳이 금융기관이다. -/
  reportedToBank : Option Bool
  /-- 신고한 내용이 사실과 다르다. -/
  reportFalse : Option Bool
  -- 위조·변조
  forgeAct : Option ForgeAct
  -- 죄수·시기
  /-- 피고인에 대한 다른 죄의 판결이 확정된 날. -/
  priorFinalOn : Option Date
  -- 아래는 2027-01에 더한 사실 필드다.
  /-- 공소가 제기된 날. -/
  prosecutedOn : Option Date
  /-- 1963년의 일반사면령(각령 제1678호)이 시행된 날. -/
  amnestyOn : Option Date
  /-- 발행인(법인의 대표자)이 아닌 다른 사람이 발행인 본인의 위임이나 동의 없이 발행일자를 정정했다. -/
  correctedByOther : Option Bool
  /-- 정정하기 전의 발행일자부터 센 지급제시기간 안에 제시되었다/아니었다. -/
  withinOriginal : Option Bool
  /-- 발행지가 적히지 않은 채 제시되었다. -/
  placeBlank : Option Bool
  /-- 국내에서 발행하고 지급하는 수표(국내수표)다. -/
  domestic : Option Bool
  -- 평가적 원시 술어
  /-- [평가] 발행인(제4조에서는 발행명의인)과 공모하여 그 죄에 공동가공했다(형법 제30조, 신분범이면 제33조). -/
  conspired : Prop
  /-- [평가] 발행할 때 제시기일에 지급되지 않으리라는 결과를 인식·예견했다(미필적 예견을 포함한다). -/
  foresaw : Prop
  /-- [평가] 제시되지 않으리라고 믿은 데 정당한 이유가 있다. -/
  trustJustified : Prop
  /-- [평가] 결과를 예견할 수 있었는데 부주의로 예견하지 못했다(제2조 제3항). -/
  careless : Prop
  /-- [평가] 제2조 제1항 각 호의 사정을 알면서 발행했다. -/
  knewIllegal : Prop
  /-- [평가] 이 쟁점이 보는 금액 부분이 보충권의 범위를 넘는다. -/
  overPart : Prop
  /-- [평가] 법인이 위반을 막기 위하여 상당한 주의와 감독을 게을리하지 않았다(제3조 제1항 단서). -/
  corpCare : Prop
  /-- 판결 당시 제3조 제1항 단서가 시행되고 있고 법원이 이를 행위에 적용했다(형법 제1조 제2항). -/
  provisoApplied : Option Bool
  /-- [평가] 수표금액의 지급 또는 거래정지처분을 면할 목적이 있다. -/
  evadePurpose : Prop
  /-- [평가] 신고 내용이 허위임을 알았다. -/
  knewFalse : Prop
  /-- [평가] 위조·변조의 고의(권한이 없음을 알았다). -/
  forgeIntent : Prop
  /-- 보충되어 수표에 적힌 전체 금액(원). -/
  amount : Option Nat

/-! ## 날짜 계산 -/

/-- `YYYYMMDD`의 일련번호(그레고리력). 날짜 사이의 일수를 구하는 데만 쓴다. -/
def dayNum (d : Date) : Nat :=
  let y := d / 10000
  let m := d / 100 % 100
  let a := (14 - m) / 12
  let y' := y + 4800 - a
  let m' := m + 12 * a - 3
  d % 100 + (153 * m' + 2) / 5 + 365 * y' + y' / 4 - y' / 100 + y' / 400

/-- `d`의 6개월 뒤 같은 날(역에 따른 계산, 민법 제160조). 그 달에 그날이 없으면 `YYYYMMDD` 수로는 그 달의 말일보다
크고 다음 달 1일보다 작아서, 날짜와 비교하면 말일과 같은 결과가 된다. -/
def sixMonthsAfter (d : Date) : Date :=
  if d / 100 % 100 ≤ 6 then d + 600 else d + 10000 - 600

/-! ## 적용되는 법 -/

/-- 행위일이 `d` 이후라고 볼 수 있다. 판결문 전체에 행위일이 없으면(`none`) 적용 법조의 표기를 따른다. -/
def ActSince (w : World) (d : Date) : Prop :=
  match w.actDate with
  | some a => d ≤ a
  | none => True

/-- 적용 법조가 행위 당시 있었다(형법 제1조 제1항). 제4조의 행위일은 금융기관에 신고한 날이다: [법리 false_report_complete] 그 죄는 허위신고를
한 때 성립한다(72도570, 2004도1168). 제2조 제1항~제3항과 제4조는 1966. 3. 29.부터,
제5조와 구 제2조 제4호는 1961. 9. 1.부터이고, 구 제2조 제4호는 1966. 3. 29. 전까지다. -/
def InForce (w : World) : Prop :=
  match w.charge with
  | .oldShort => ActSince w 19610901 ∧ (∀ a, w.actDate = some a → a < 19660329)
  | .oldIllegal => ActSince w 19610901 ∧ (∀ a, w.actDate = some a → a < 19660329)
  | .forgery => ActSince w 19610901
  | _ => ActSince w 19660329

/-! ## 주체와 발행 -/

/-- 수표를 발행하거나 작성한 자로서 책임을 진다: 발행한 사람(제2조), 법인의 대표자·작성자와 법인(제3조 제1항),
대리인과 본인(제3조 제2항), 또는 그와 공모한 공동정범(형법 제30조).
* 법인 자신의 책임은 1966. 3. 29.부터다. 1961년 법 제4조 제2항은 대표자·작성자만 처벌했다.
* [법리] 제3조 제2항의 대리인은 대리관계를 표시해 발행한 사람이다(80도1603).
* [법리 impersonated_not_drawer] 명의를 모용당한 사람은 발행·작성한 자가 아니다(83도2565, 82도2103). 공모(형법 제30조)에는 의사의 합치가 있어야 하므로
  피고인이 모르게 발행되었으면 공동정범도 아니다. -/
def Drawer (w : World) : Prop :=
  (match w.role with
   | some .issuer | some .borrower | some .corpSigner => True
   | some .corp => w.charge ≠ .oldShort ∧ w.charge ≠ .oldIllegal
   | some .agent | some .principal => w.agencyShown = some true
   | some .impersonated | some .outsider | none => False) ∨ (w.conspired ∧ w.unawareOfIssue ≠ some true)

/-- [법리 issue_is_delivery] 발행은 수표용지에 기본요건을 작성해 상대방에게 교부하는 것이다. 이미 발행된 수표의 정정(2000도2840)과
백지보충(2002도4464, 2003도6631)은 발행이 아니다. [법리 filling_not_drawing] 백지보충은 작성도 아니다(67도1429, 81도1495).
제2조 제1항 제2호와 제2항은 모두 "발행한 수표", "수표를 발행한 후에"라고 적어 발행이 있어야 한다.
작성만 하고 교부하지 않은 수표를 "작성한 자"로 볼지는 옮기지 않았다. -/
def Issued (w : World) : Prop := w.act = some .delivered

/-- 제3조 제1항 단서가 적용된다: 2010. 3. 24. 이후의 행위이거나, 그 전 행위에 법원이 단서를 적용했다. -/
def CareProviso (w : World) : Prop := (∃ a, w.actDate = some a ∧ 20100324 ≤ a) ∨ w.provisoApplied = some true

/-- 법인이 상당한 주의와 감독을 다해 벌금형을 면한다. 법인 자신의 책임에만 적용한다. -/
def CorpExcused (w : World) : Prop := w.role = some .corp ∧ CareProviso w ∧ w.corpCare

/-! ## 제시와 지급거절 -/

/-- 지급제시기간 안에 적법하게 제시되었다(수표법 제28조 제2항·제29조, 시행령 제2조 제3항).
* 적힌 발행일과 제시일을 알면 계산한다. 발행일의 다음 날부터 세어 10일째가 마지막 날이다(수표법 제29조, 제61조).
  적힌 발행일보다 먼저 제시한 것(선일자수표)도 제시한 날이 제시기일이다(제28조 제2항).
  마지막 날이 휴일이거나 외국에서 발행했으면 `periodLastDay`를 본다. 판결문이 휴일을 말하지 않은 것만으로 기간을 넘겼다고
  하지 않으려고, 날짜가 10일을 넘은 때의 부정 결론은 법원이 기간을 넘겼다고 인정한 구절(`withinPeriod = some false`)이 있어야 나온다.
* 날짜를 모르면 법원의 직접 인정(`withinPeriod`)을 따른다.
* [법리 date_needed] 문언으로 발행일을 정할 수 없으면 제시기간을 지켰는지 확정할 수 없어 적법한 제시가 아니다
  (83도340, 98도3013, 2003도3099, 82도1531). -/
def PresentedInTime (w : World) : Prop :=
  match w.faceDate with
  | some .blank => False
  | some .notADate => False
  | some (.on d) =>
    (match w.presentDate with
     | some p => dayNum p ≤ dayNum d + 10 ∨
         (w.withinPeriod ≠ some false ∧ (w.withinPeriod = some true ∨ ∃ l, w.periodLastDay = some l ∧ p ≤ l))
     | none => w.withinPeriod = some true)
  | none => w.withinPeriod = some true

/-- 제2조 제2항이 정한 사유(예금부족, 거래정지처분, 수표계약의 해제·해지)로 지급되지 않았다.
[법리 listed_causes_only] 이 사유는 제한적으로 열거된 것이다(90도1317, 2006도5147).
[법리 actual_cause] 실제로 거절된 사유로 정한다. 사고신고로 거절되었으면 그 신고가 없었더라도 예금이 모자라 거절되었으리라는 사정이나
신고가 허위였다는 사정은 보지 않는다(2006도5147). -/
def RefusedForListedCause (w : World) : Prop :=
  w.refusal = some .shortFunds ∨ w.refusal = some .suspended ∨ w.refusal = some .terminated

/-- [법리 legal_restraint] 보전처분이 있은 뒤에 제시되었으면 은행이 예금부족이라고 적었어도 거절은 법률이 가한 지급제한에 따른 것이어서
제2조 제2항의 죄가 되지 않는다(90도1317). -/
def LegalRestraint (w : World) : Prop := w.restrainedAtPresent = some true

/-- [법리 unauthorized_correction] 법인의 대표자가 수표를 발행한 뒤 대표자가 아닌 다른 사람이 대표자 본인의 위임이나 동의 없이 발행일자를 정정했으면,
정정 전의 발행일자부터 센 지급제시기간 안에 제시되지 않은 이상 발행한 대표자를 제2조 제2항의 죄로 처벌할 수 없다(2007도727). 수표의 문언을 권한 없이 고치기 전에 기명날인한 사람은 원래의 문언에
따라 책임을 진다는 수표법 제50조와 같은 생각이다.
2027-01에 더했다. 법인 대표자에 관한 문장이라 `corpSigner`에만 적용한다. -/
def LateBeforeCorrection (w : World) : Prop :=
  w.role = some .corpSigner ∧ w.correctedByOther = some true ∧ w.withinOriginal = some false

/-! ## 백지보충 -/

/-- [법리 blank_within_authority] 보충권의 범위를 넘는 금액 부분이다(94도2464, 98도180, 99도1201).
범위 안의 금액에는 책임을 지므로, 이 쟁점이 보는 금액 부분에 대해서만 말한다.
권한의 상한과 적힌 금액을 알면 비교하고, 모르면 법원의 평가(`overPart`)를 따른다. -/
def OverAuthority (w : World) : Prop :=
  w.amountBlank = some true ∧
    match w.authorityMax, w.amount with
    | some m, some n => m < n ∧ w.aboutExcess = some true
    | _, _ => w.overPart

/-- [법리 fill_right_start] 발행일의 백지보충권을 행사할 수 있게 된 날: 수표를 준 원인관계에 비추어 당사자 사이에 수표상의 권리를
행사할 수 있게 된 날이다(99다64018, 2007도2250). 갚지 않으면 보충해 제시하라고 정했으면 그 기한까지 갚지 않은 때다. -/
def FillableFrom (w : World) (f : Date) : Prop := w.fillAgreedOn = some f ∧ w.debtPaid = some false

/-- [법리 fill_right_6months] 백지보충권을 행사할 수 있는 때부터 6개월이 지난 뒤 보충했다(2001도206, 2007도2250).
발행인이 보충권을 새로 주었으면 그 기한으로는 정하지 않는다(2001도206 s10의 "새로이 그 보충권을 수여하였다는 등의 다른 사정"). -/
def FillExpired (w : World) : Prop :=
  w.newFillRight ≠ some true ∧ ∃ f g, FillableFrom w f ∧ w.filledOn = some g ∧ sixMonthsAfter f < g

/-! ## 고의 -/

/-- [법리] 제시되지 않으리라고 믿었고 그렇게 믿은 데 정당한 이유가 있다(2000도2190). -/
def TrustExcuse (w : World) : Prop := w.trustedNoPresent = some true ∧ w.trustJustified

/-- [법리] 발행할 때 지급되지 않으리라고 예견했고(미필적이라도 된다) 정당한 신뢰가 없다(94도1799, 2000도2190).
제시하지 않기로 한 특약이나 발행 경위만으로는 달라지지 않는다. -/
def Mens (w : World) : Prop := w.foresaw ∧ ¬ TrustExcuse w

/-! ## 죄의 성립 -/

/-- 제2조 제2항·제3항과 구 제2조 제4호에 공통된 객관적 요건. -/
def UnpaidCheck (w : World) : Prop :=
  Drawer w ∧ Issued w ∧ PresentedInTime w ∧ ¬ FillExpired w ∧ ¬ OverAuthority w

/-- 문제 된 호의 사정이 있다. 거래정지처분은 "거래정지처분을 받은 후에 발행한 수표"(구 제2조 제2호, 제2조 제1항 제2호)라는 문언대로
처분이 발행보다 먼저여야 한다(같은 날은 직접 인정이 필요하다). 발행한 날은 적힌 날짜가 아니라 실제로 발행한 날이다(64도669). -/
def IllegalGround (w : World) : Prop :=
  match w.illegalKind with
  | none => False
  | some .afterSuspension =>
    (match w.suspendedOn, w.actDate with
     | some s, some a => s < a ∨ (s = a ∧ w.groundFound = some true)
     | _, _ => w.groundFound = some true)
  | some _ => w.groundFound = some true

/-- 제4조의 주체다.
[법리 false_report_subject] 수표금액의 지급책임을 지거나 거래정지처분을 받는 발행명의인만 주체가 된다. 명의차용인이나 제3자는
고의 없는 발행인을 이용한 간접정범으로도 처벌되지 않는다(2002도5939).
발행명의인과의 공동정범(`conspired`)은 형법 제33조 본문에 따른 해석이다. -/
def ReportSubject (w : World) : Prop :=
  w.reporter = some .drawer ∨ w.reporter = some .drawerCorpRep ∨ w.conspired

/-- 발행 관계의 위조·변조다. 보충권을 넘은 보충을 제5조의 위조로 보는 것은 해석이다(94도2464, 99도1201은 유가증권위조죄라고만 했다).
[법리 unsealed_not_forged] 발행인의 날인이 없어 유효한 수표의 외관을 갖추지 못했으면 위조가 아니다(85도1501).
[법리 endorsement_not_check_forgery] 배서만의 위조는 넣지 않았다(2019도12022).
제5조는 형법 제214조와 달리 행사할 목적을 요건으로 적지 않는다. -/
def ForgedCheck (w : World) : Prop :=
  w.forgeAct = some .makeWithoutAuthority ∨ w.forgeAct = some .alterWithoutAuthority ∨ w.forgeAct = some .overfill

/-- 적용 법조의 죄가 성립한다. 제2조 제4항의 소추조건은 넣지 않았다(`Barred`).
제4조의 죄는 지급제시가 적법했는지를 요건으로 두지 않았다([법리 false_report_no_valid_presentment], 2004도1168). -/
def Offense (w : World) : Prop :=
  InForce w ∧
  match w.charge with
  | .oldShort => UnpaidCheck w ∧ w.refusal = some .shortFunds ∧ Mens w
  | .oldIllegal => Drawer w ∧ Issued w ∧ IllegalGround w ∧ w.knewIllegal
  | .illegal => Drawer w ∧ Issued w ∧ IllegalGround w ∧ w.knewIllegal ∧ ¬ CorpExcused w
  | .dishonor => UnpaidCheck w ∧ RefusedForListedCause w ∧ Mens w ∧ ¬ CorpExcused w ∧ ¬ LegalRestraint w ∧
      ¬ LateBeforeCorrection w
  | .negligent => UnpaidCheck w ∧ RefusedForListedCause w ∧ w.careless ∧ ¬ TrustExcuse w ∧ ¬ CorpExcused w ∧ ¬ LegalRestraint w
  | .falseReport => ReportSubject w ∧ w.reportedToBank = some true ∧ w.reportFalse = some true ∧
      w.knewFalse ∧ w.evadePurpose
  | .forgery => ForgedCheck w ∧ w.forgeIntent

/-! ## 소추조건: 제2조 제4항 -/

/-- 제2조 제4항이 적용된다. 제2조 제2항·제3항의 죄에만 적용한다. 1993. 12. 10. 이후의 행위이거나
[법리 bar_pending] 그 전의 행위라도 판결할 때 시행 중이면 적용한다(93도2642, 94도113). -/
def BarApplies (w : World) : Prop :=
  (w.charge = .dishonor ∨ w.charge = .negligent) ∧
  (w.barInForceAtRuling = some true ∨ ∃ a, w.actDate = some a ∧ 19931210 ≤ a)

/-- [법리 bar_before_first_judgment] 제1심판결 선고 전이다(94도475, 94도1832, 95도1367; 형사소송법 제232조 제1항·제3항의 취지).
공소제기 전이면 제2조 제4항의 문언만으로 된다. [법리 bar_retrial] 소송촉진법에 따른 궐석판결에 재심이 개시되면 재심의 제1심판결 선고 전까지다(2002도1228).
날짜로는 선고일보다 앞선 날만 인정한다(같은 날은 직접 인정이 필요하다). -/
def InTime (w : World) (t : Option Timing) (on : Option Date) : Prop :=
  match t with
  | some .afterFirstJudgment => False
  | some _ => True
  | none => ∃ d j, on = some d ∧ w.firstJudgmentOn = some j ∧ d < j

/-- 제2조 제4항의 회수다. [법리 recovered_unnamed] 회수되었다고 인정되면 누가 회수했는지를 밝히지 않았어도 회수로 본다
(93도3473, 94도113, 2005도4435). [법리 recovery_by_accomplice] 공범이 회수해도 된다(99도900, 2005도4435, 2009도9939).
수표를 돌려받지 않은 변제공탁(94도789)과 제권판결(95도1971)은 회수가 아니다. -/
def Recovered (w : World) : Prop := w.recovery = some .byDrawer ∨ w.recovery = some .byAccomplice ∨ w.recovery = some .byUnnamed

/-- [법리] 처벌불원 의사는 표시할 당시의 소지인이 해야 한다. 환수받은 뒤 분실했으면 분실 당시의 소지인이 할 수 있다
(95도1836, 98도3013, 2000도123). [법리 drawer_side_not_holder] 발행인·공범은 여기의 소지인이 아니다(99도900). -/
def HolderWish (w : World) : Prop := w.wisher = some .holder ∨ w.wisher = some .lostHolder

/-- 공소를 제기할 수 없다(공소기각 사유). -/
def Barred (w : World) : Prop :=
  BarApplies w ∧
    ((Recovered w ∧ InTime w w.recoveryTiming w.recoveredOn) ∨
     (HolderWish w ∧ InTime w w.wishTiming w.wishedOn))

/-! ## 죄가 성립하는 때 -/

/-- [법리] 제2조 제2항의 죄는 수표를 발행한 때 성립하고, 제시기일에 지급되지 않은 때가 아니다
(95도2114, 96도800, 2003도3394). 그래서 확정판결 전에 발행했으면 나중에 부도났어도 확정판결 전의 죄다. -/
def BeforePriorFinal (w : World) : Prop :=
  ∃ a j, w.actDate = some a ∧ w.priorFinalOn = some j ∧ a < j

/-! ## 면소 사유와 적용대상 (2027-01 추가) -/

/-- [법리 amnesty_by_issue_date] 1961년 법의 부정수표를 발행한 죄는 발행한 때 성립하고, 1963년의 일반사면령(각령 제1678호)은 그 시행 전에
발행한 죄를 사면했다(64도669, 65도324). 그 사면령의 원문은 확인하지 못했다. 사면령이 시행된 날의 발행과 다른 죄는 말하지 않는다. -/
def Amnestied (w : World) : Prop :=
  (w.charge = .oldShort ∨ w.charge = .oldIllegal) ∧
    ∃ a s : Nat, w.actDate = some a ∧ w.amnestyOn = some s ∧ a < s

/-- 제2조 제2항의 죄에 관해 공소가 제기되기 전에 공소시효기간이 지났다.
* [법리 complete_at_issue] 그 죄는 발행한 때 성립하므로(95도2114) [법리 limitation_from_issue] 시효도 발행한 날부터 진행한다(형사소송법 제252조 제1항. 78도2623, 85도2640, 2003도3394).
* 법정형이 5년 이하의 징역(1966. 3. 29.부터)이어서 시효기간은 5년이다(형사소송법 제249조 제1항 제4호. 법률 제8730호
  2007. 12. 21. 시행 전에 범한 죄, 같은 법 부칙 제3조). 시효의 초일은 산입하므로(제66조 제1항 단서) 5년 뒤 같은 날의 공소제기는 늦다.
* 시효의 정지(제253조)는 보지 않는다. 그래서 면소 사유 전체보다 약하다. -/
def LimitationPassed (w : World) : Prop :=
  w.charge = .dishonor ∧ ∃ a p : Nat, w.actDate = some a ∧ w.prosecutedOn = some p ∧
    19660329 ≤ a ∧ a < 20071221 ∧ a + 50000 ≤ p

/-- [법리 place_not_needed] 발행지가 적히지 않은 국내수표도, 발행지의 흠결을 이유로 거절되지 않고 수표요건을 갖춘 수표처럼 예금부족 등을 이유로
지급이 거절된 이상 그 흠결만으로 제2조 제2항의 적용대상에서 빠지지 않는다(83도1093, 83도340). 발행일의 기재 등 다른 요건은 보지 않는다. -/
def NoPlaceInScope (w : World) : Prop :=
  w.placeBlank = some true ∧ w.domestic = some true ∧ RefusedForListedCause w

/-! ## 규칙에 관한 일반 정리 -/

theorem not_offense_of_not_unpaid (w : World) (hc : w.charge = .dishonor) (h : ¬ UnpaidCheck w) : ¬ Offense w := by
  intro ⟨_, o⟩; simp only [hc] at o; exact h o.1

theorem not_offense_of_not_presented (w : World) (hc : w.charge = .dishonor) (h : ¬ PresentedInTime w) :
    ¬ Offense w :=
  not_offense_of_not_unpaid w hc fun u => h u.2.2.1

theorem not_offense_of_not_drawer (w : World) (hc : w.charge = .dishonor) (h : ¬ Drawer w) : ¬ Offense w :=
  not_offense_of_not_unpaid w hc fun u => h u.1

theorem not_offense_of_not_issued (w : World) (hc : w.charge = .dishonor ∨ w.charge = .illegal)
    (h : ¬ Issued w) : ¬ Offense w := by
  intro ⟨_, o⟩
  cases hc with
  | inl hc => simp only [hc] at o; exact h o.1.2.1
  | inr hc => simp only [hc] at o; exact h o.2.1

theorem not_offense_of_expired (w : World) (hc : w.charge = .dishonor) (h : FillExpired w) : ¬ Offense w :=
  not_offense_of_not_unpaid w hc fun u => u.2.2.2.1 h

theorem not_offense_of_over (w : World) (hc : w.charge = .dishonor) (h : OverAuthority w) : ¬ Offense w :=
  not_offense_of_not_unpaid w hc fun u => u.2.2.2.2 h

theorem not_offense_of_not_mens (w : World) (hc : w.charge = .dishonor) (h : ¬ Mens w) : ¬ Offense w := by
  intro ⟨_, o⟩; simp only [hc] at o; exact h o.2.2.1

theorem not_offense_of_other_cause (w : World) (hc : w.charge = .dishonor) (h : w.refusal = some .other) :
    ¬ Offense w := by
  intro ⟨_, o⟩; simp only [hc] at o
  have := o.2.1; simp [RefusedForListedCause, h] at this

theorem not_offense_of_restraint (w : World) (hc : w.charge = .dishonor) (h : w.restrainedAtPresent = some true) :
    ¬ Offense w := by
  intro ⟨_, o⟩; simp only [hc] at o; exact o.2.2.2.2.1 h

theorem not_offense_of_lateBeforeCorrection (w : World) (hc : w.charge = .dishonor) (h : LateBeforeCorrection w) :
    ¬ Offense w := by
  intro ⟨_, o⟩; simp only [hc] at o; exact o.2.2.2.2.2 h

theorem not_offense_of_not_subject (w : World) (hc : w.charge = .falseReport) (h : ¬ ReportSubject w) :
    ¬ Offense w := by
  intro ⟨_, o⟩; simp only [hc] at o; exact h o.1

theorem not_offense_of_not_forged (w : World) (hc : w.charge = .forgery) (h : ¬ ForgedCheck w) : ¬ Offense w := by
  intro ⟨_, o⟩; simp only [hc] at o; exact h o.1

/-- 다른 조항의 죄에는 제2조 제4항이 적용되지 않는다. -/
theorem not_barred_of_charge (w : World) (h : w.charge ≠ .dishonor) (h' : w.charge ≠ .negligent) : ¬ Barred w :=
  fun b => b.1.1.elim h h'

/-- 회수와 처벌불원이 모두 제1심판결 선고 뒤면 공소기각 사유가 아니다. -/
theorem not_barred_of_late (w : World) (h : w.recoveryTiming = some .afterFirstJudgment ∨ ¬ Recovered w)
    (h' : w.wishTiming = some .afterFirstJudgment ∨ ¬ HolderWish w) : ¬ Barred w := by
  intro ⟨_, b⟩
  cases b with
  | inl b => cases h with
    | inl h => simp [InTime, h] at b
    | inr h => exact h b.1
  | inr b => cases h' with
    | inl h => simp [InTime, h] at b
    | inr h => exact h b.1

/-- 모델을 적을 때 쓰는 기본값. -/
def World.base : World where
  charge := .dishonor
  role := none
  act := none
  unawareOfIssue := none
  actDate := none
  illegalKind := none
  groundFound := none
  suspendedOn := none
  agencyShown := none
  faceDate := none
  presentDate := none
  withinPeriod := none
  periodLastDay := none
  refusal := none
  restrainedAtPresent := none
  amountBlank := none
  authorityMax := none
  aboutExcess := none
  filledOn := none
  fillAgreedOn := none
  debtPaid := none
  newFillRight := none
  trustedNoPresent := none
  barInForceAtRuling := none
  recovery := none
  recoveryTiming := none
  recoveredOn := none
  wisher := none
  wishTiming := none
  wishedOn := none
  firstJudgmentOn := none
  reporter := none
  reportedToBank := none
  reportFalse := none
  forgeAct := none
  priorFinalOn := none
  prosecutedOn := none
  amnestyOn := none
  correctedByOther := none
  withinOriginal := none
  placeBlank := none
  domestic := none
  conspired := False
  foresaw := False
  trustJustified := False
  careless := False
  knewIllegal := False
  overPart := False
  corpCare := False
  provisoApplied := none
  evadePurpose := False
  knewFalse := False
  forgeIntent := False
  amount := none

/-! ## 경계와 반례의 확인 -/

section Tests

/-- 모든 요건을 갖춘 제2조 제2항 사안. 아래 시험은 여기서 한 필드씩 바꾼다. -/
def full : World :=
  { World.base with
    role := some .issuer, act := some .delivered, actDate := some 20000101
    faceDate := some (.on 20000301), presentDate := some 20000311, refusal := some .shortFunds, foresaw := True }

/-- 10일째(3. 11.) 제시는 기간 안이다. -/
example : Offense full := by
  simp [Offense, InForce, ActSince, UnpaidCheck, Drawer, Issued, PresentedInTime, FillExpired, OverAuthority,
    RefusedForListedCause, LegalRestraint, LateBeforeCorrection, Mens, TrustExcuse, CorpExcused, full, World.base, dayNum]

/-- 11일째(3. 12.) 제시는 기간 밖이다(휴일 등으로 늘어난 사정이 없는 구체적 세계). -/
example : ¬ Offense { full with presentDate := some 20000312 } :=
  not_offense_of_not_presented _ rfl (by simp [PresentedInTime, full, World.base, dayNum])

/-- 마지막 날이 휴일이어서 3. 13.까지 늘었으면 3. 12. 제시도 기간 안이다. -/
example : PresentedInTime { full with presentDate := some 20000312, periodLastDay := some 20000313 } := by
  simp [PresentedInTime, full, World.base]

/-- 11일째 제시라는 날짜만으로는 기간을 넘겼다고 하지 않는다(휴일일 수 있다). 법원의 인정이 있으면 넘긴 것이다. -/
example : ¬ (∀ w : World, w.faceDate = some (.on 20000301) → w.presentDate = some 20000312 → ¬ PresentedInTime w) := by
  intro h
  refine h { full with presentDate := some 20000312, periodLastDay := some 20000313 } rfl rfl ?_
  simp [PresentedInTime, full, World.base]
example (w : World) (h1 : w.faceDate = some (.on 20000301)) (h2 : w.presentDate = some 20000312)
    (h3 : w.withinPeriod = some false) : ¬ PresentedInTime w := by
  simp [PresentedInTime, h1, h2, h3, dayNum]

/-- 윤년(2000년 2월은 29일)과 해 넘김. -/
example : dayNum 20000220 + 10 = dayNum 20000301 := by decide
example : dayNum 19990220 + 10 = dayNum 19990302 := by decide
example : dayNum 19991225 + 10 = dayNum 20000104 := by decide

/-- 선일자수표를 적힌 발행일 전에 제시해도 적법한 제시다. -/
example : PresentedInTime { full with presentDate := some 20000201 } := by
  simp [PresentedInTime, full, dayNum]

/-- 발행일이 백지인 채 제시되면 죄가 성립하지 않는다. -/
example : ¬ Offense { full with faceDate := some .blank } :=
  not_offense_of_not_presented _ rfl (by simp [PresentedInTime])

/-- 1966. 3. 28. 발행에는 새 제2조 제2항이 적용되지 않고, 3. 29. 발행에는 적용된다. -/
example : ¬ InForce { full with actDate := some 19660328 } := by simp [InForce, ActSince, full, World.base]
example : InForce { full with actDate := some 19660329 } := by simp [InForce, ActSince, full, World.base]
example : InForce { full with charge := .oldShort, actDate := some 19660328 } := by simp [InForce, ActSince]
example : ¬ InForce { full with charge := .oldShort, actDate := some 19660329 } := by simp [InForce, ActSince]

/-- 제2조 제4항: 1993. 12. 9. 행위는 행위일만으로는 적용되지 않고, 12. 10. 행위에는 적용된다. -/
example : ¬ BarApplies { full with actDate := some 19931209 } := by simp [BarApplies, full, World.base]
example : BarApplies { full with actDate := some 19931210 } := by simp [BarApplies, full, World.base]

/-- 제1심판결 선고 전날의 회수는 효력이 있고, 다음 날의 회수는 효력이 없다. 같은 날은 날짜만으로 정하지 않는다. -/
example : Barred { full with recovery := some .byDrawer, recoveredOn := some 20000531, firstJudgmentOn := some 20000601 } := by
  simp [Barred, BarApplies, Recovered, InTime, full, World.base]
example : ¬ Barred { full with recovery := some .byDrawer, recoveredOn := some 20000602, firstJudgmentOn := some 20000601 } := by
  simp [Barred, BarApplies, Recovered, HolderWish, InTime, full, World.base]

/-- 허위신고·위조와 제2조 제1항의 죄는 회수해도 소추할 수 있다. -/
example : ¬ Barred { full with charge := .forgery, recovery := some .byDrawer, recoveryTiming := some .beforeIndictment } :=
  not_barred_of_charge _ (by simp) (by simp)

/-- 법인 면책 단서는 2010. 3. 24. 행위부터이고, 대표자에게는 적용되지 않는다. -/
example : ¬ CareProviso { full with actDate := some 20100323 } := by simp [CareProviso, full, World.base]
example : CorpExcused { full with role := some .corp, corpCare := True, actDate := some 20100324 } := by
  simp [CorpExcused, CareProviso]
example : ¬ CorpExcused { full with role := some .corpSigner, corpCare := True, actDate := some 20100324 } := by
  simp [CorpExcused]

/-- 백지보충권: 6개월이 되는 날의 보충은 유효하고 다음 날부터 늦다. 8. 31.의 6개월 뒤는 2월 말일이다. -/
example : ¬ FillExpired { full with fillAgreedOn := some 20000115, debtPaid := some false, filledOn := some 20000715 } := by
  simp [FillExpired, FillableFrom, sixMonthsAfter, full, World.base]
example : FillExpired { full with fillAgreedOn := some 20000115, debtPaid := some false, filledOn := some 20000716 } := by
  simp [FillExpired, FillableFrom, sixMonthsAfter, full, World.base]
example : ¬ FillExpired { full with fillAgreedOn := some 20000831, debtPaid := some false, filledOn := some 20010228 } := by
  simp [FillExpired, FillableFrom, sixMonthsAfter, full, World.base]
example : FillExpired { full with fillAgreedOn := some 20000831, debtPaid := some false, filledOn := some 20010301 } := by
  simp [FillExpired, FillableFrom, sixMonthsAfter, full, World.base]
/-- 갚았다는 사실만 있거나 보충권을 새로 주었으면 처음 기한으로는 시효가 지났다고 하지 않는다. -/
example : ¬ FillExpired { full with fillAgreedOn := some 20000115, debtPaid := some true, filledOn := some 20000716 } := by
  simp [FillExpired, FillableFrom]
example : ¬ FillExpired { full with fillAgreedOn := some 20000115, debtPaid := some false, filledOn := some 20000716, newFillRight := some true } := by
  simp [FillExpired]

/-- 말하지 않은 사실에서 부정 결론이 나오지 않는다: "발행했고 예금부족으로 거절됐다"만으로는 성립도 불성립도 정해지지 않는다. -/
example : ¬ (∀ w : World, w.charge = .dishonor → w.act = some .delivered → w.refusal = some .shortFunds → ¬ Offense w) := by
  intro h
  refine h full rfl rfl rfl ?_
  simp [Offense, InForce, ActSince, UnpaidCheck, Drawer, Issued, PresentedInTime, FillExpired, OverAuthority,
    RefusedForListedCause, LegalRestraint, LateBeforeCorrection, Mens, TrustExcuse, CorpExcused, full, World.base, dayNum]
example : ¬ (∀ w : World, w.charge = .dishonor → w.act = some .delivered → w.refusal = some .shortFunds → Offense w) := by
  intro h
  have := h { full with foresaw := False } rfl rfl rfl
  simp [Offense, Mens, full, World.base] at this

/-- 법인 자신은 1966. 3. 29. 전 법으로 처벌되지 않는다. -/
example : ¬ Drawer { full with charge := .oldShort, role := some .corp } := by simp [Drawer, full, World.base]

/-- 명의차용인이 고의 없는 대표이사를 이용해 허위신고를 하게 한 경우(2002도5939의 유형)는 죄가 되지 않는다. -/
example : ¬ Offense { full with charge := .falseReport, reporter := some .borrower, reportedToBank := some true, reportFalse := some true, knewFalse := True, evadePurpose := True } :=
  not_offense_of_not_subject _ rfl (by simp [ReportSubject, full, World.base])

/-- 권한 100, 기재 101: 전체를 보는 쟁점은 막히지 않고 초과 부분만 막힌다. 권한과 같은 금액이면 초과 부분이 없다. -/
example : ¬ OverAuthority { full with amountBlank := some true, authorityMax := some 100, amount := some 101 } := by
  simp [OverAuthority, full, World.base]
example : OverAuthority { full with amountBlank := some true, authorityMax := some 100, amount := some 101, aboutExcess := some true } := by
  simp [OverAuthority]
example : ¬ OverAuthority { full with amountBlank := some true, authorityMax := some 100, amount := some 100, aboutExcess := some true } := by
  simp [OverAuthority]

/-- 거래정지처분일과 발행일: 처분이 먼저여야 하고 같은 날은 날짜만으로 정하지 않는다. -/
example : IllegalGround { full with illegalKind := some .afterSuspension, suspendedOn := some 19991231 } := by simp [IllegalGround, full, World.base]
example : ¬ IllegalGround { full with illegalKind := some .afterSuspension, suspendedOn := some 20000101 } := by simp [IllegalGround, full, World.base]

/-- 회수에 관해 말이 없으면 공소기각 사유가 있는지 없는지 정해지지 않는다. -/
example : ¬ (∀ w : World, w.charge = .dishonor → w.recovery = some .depositOnly → ¬ Barred w) := by
  intro h
  refine h { full with recovery := some .depositOnly, wisher := some .holder, wishTiming := some .beforeIndictment } rfl rfl ?_
  simp [Barred, BarApplies, HolderWish, InTime, full, World.base]

/-- 2027-01에 더한 규칙의 시험. 정정 전 발행일자로도 기간 안에 제시되었거나, 대표자가 정정에 동의했으면 막지 않는다. -/
example : ¬ Offense { full with role := some .corpSigner, correctedByOther := some true, withinOriginal := some false } :=
  not_offense_of_lateBeforeCorrection _ rfl ⟨rfl, rfl, rfl⟩
example : ¬ LateBeforeCorrection { full with role := some .corpSigner, correctedByOther := some true, withinOriginal := some true } := by
  simp [LateBeforeCorrection]
example : ¬ LateBeforeCorrection { full with role := some .corpSigner, correctedByOther := some false, withinOriginal := some false } := by
  simp [LateBeforeCorrection]
/-- 사면령 시행일 전날의 발행은 사면되고 시행일의 발행은 말하지 않는다. 위조는 들지 않는다. -/
example : Amnestied { full with charge := .oldShort, actDate := some 19631213, amnestyOn := some 19631214 } := by simp [Amnestied]
example : ¬ Amnestied { full with charge := .oldShort, actDate := some 19631214, amnestyOn := some 19631214 } := by simp [Amnestied]
example : ¬ Amnestied { full with charge := .forgery, actDate := some 19631213, amnestyOn := some 19631214 } := by simp [Amnestied]
/-- 5년 뒤 같은 날의 공소제기는 늦고, 그 전날은 늦지 않다. 2007. 12. 21. 이후의 죄는 이 규칙이 말하지 않는다. -/
example : LimitationPassed { full with actDate := some 19701020, prosecutedOn := some 19751020 } := by simp [LimitationPassed, full, World.base]
example : ¬ LimitationPassed { full with actDate := some 19701020, prosecutedOn := some 19751019 } := by simp [LimitationPassed]
example : ¬ LimitationPassed { full with actDate := some 20071221, prosecutedOn := some 20200101 } := by simp [LimitationPassed]
/-- 국내수표가 아니거나 다른 사유로 거절되었으면 이 규칙으로는 적용대상이라고 하지 않는다. -/
example : ¬ NoPlaceInScope { full with placeBlank := some true, domestic := some false } := by simp [NoPlaceInScope]
example : ¬ NoPlaceInScope { full with placeBlank := some true, domestic := some true, refusal := some .other } := by
  simp [NoPlaceInScope, RefusedForListedCause]

end Tests

end VJK.Crim.BadCheck

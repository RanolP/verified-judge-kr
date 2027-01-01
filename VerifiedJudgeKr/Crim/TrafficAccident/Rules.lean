import VerifiedJudgeKr.Basic

/-!
# 교통사고처리 특례법 제3조 제2항·제4조: 반의사불벌·보험 가입 특례와 그 배제 (명제 규칙)

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/교통사고처리특례법/법률/제3조/index.tsv`,
`제4조/index.tsv`와 `docs/traffic3/rules.json`에 있다. 버전표는 `docs/traffic3/versions.md`다.
각 정의 옆에 조문 번호와 개정 공포번호·부칙 적용례를 적는다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것. 사고일, 공소사실의 죄명,
   넘어간 선, 속도, 보험의 종류와 한도, 처벌불원 의사를 누가 언제 표시했는지 등.
   형사재판이므로 값 필드는 **법원이 인정한(증명된) 사실**을 뜻한다.
2. **평가적 원시 술어**(`World`의 `Prop` 필드와 `docs/traffic3/rules.json`의 `evaluative` 목록):
   신호위반, 직접 원인, 부득이한 사유처럼 원자 사실로 풀지 못한 판단. 판례 파일에서는 `Assessments`에만 쓴다.
3. **법령 규칙**(이 파일의 `def`): 조문을 옮긴 명제. 판례 법리에서 온 요건은 `[법리]`로 표시하고
   출처 판결을 `docs/traffic3/rules.json`의 `doctrines`에 적는다.

결론 술어의 구조(조문 구조 그대로):

* 본문 요건: `Art3Body`(제3조 제2항 본문: 대상 범죄 + 처벌불원 의사), `Art4Body`(제4조 제1항 본문: 대상 범죄 + 보험·공제 가입).
* 단서: `Excluded3`(제3조 제2항 단서), `Excluded4`(제4조 제1항 단서 각 호).
* `Prosecutable w` : 공소를 제기할 수 있다(각 본문 요건이 차면 그 단서에 해당한다).
* `BarredStrict w` : 공소를 제기할 수 없다(본문 요건이 차고 단서 사유가 **하나도** 없다).
* `Barred w` : 본문 요건이 차고, **공소사실·판결이 문제 삼은 단서 사유**(`raised`)가 모두 해당하지 않는다.
  단서 사유가 "없다"는 것은 판결문에 문장이 없는 한 전제할 수 없으므로, 판결이 실제로 판단한 사유만 본다.

사람 검토 전이다.
-/

namespace VJK.Crim.TrafficAccident

/-! ## 원자 사실의 어휘 -/

/-- 공소사실의 죄(쟁점 하나에 죄 하나). -/
inductive Charge
  /-- 업무상과실치상·중과실치상(형법 제268조, 특례법 제3조 제1항). -/
  | injury
  /-- 업무상과실치사·중과실치사. 제3조 제2항 본문의 대상이 아니다. -/
  | death
  /-- 도로교통법 제151조(구 제108조, 구 제74조)의 재물손괴. -/
  | property
  /-- 그 밖의 죄. -/
  | other
  deriving Repr, DecidableEq

/-- 제3조 제2항 단서 각 호를 문장 단위로 나눈 것. 호 번호는 `Clause.ho`. -/
inductive Clause
  /-- 1호 전단: 신호기 또는 교통정리를 하는 경찰공무원등의 신호 위반. -/
  | signal
  /-- 1호 후단: 통행금지·일시정지를 내용으로 하는 안전표지의 지시 위반. -/
  | sign
  /-- 2호 전단: 중앙선 침범. -/
  | centerline
  /-- 2호 후단: 고속도로등에서의 횡단·유턴(구법 '회전')·후진. -/
  | expressway
  /-- 3호: 제한속도 시속 20km 초과. -/
  | speeding
  /-- 4호: 앞지르기 방법·금지 위반(1995. 7. 1.부터 금지시기·금지장소·끼어들기 금지 포함). -/
  | overtaking
  /-- 5호: 철길건널목 통과방법 위반. -/
  | railroad
  /-- 6호: 횡단보도에서의 보행자 보호의무 위반. -/
  | crosswalk
  /-- 7호: 무면허운전(효력정지·운전금지 중 포함). -/
  | unlicensed
  /-- 8호 전단: 술에 취한 상태에서의 운전. -/
  | drunk
  /-- 8호 후단: 약물의 영향으로 정상적으로 운전하지 못할 우려가 있는 상태에서의 운전. -/
  | drug
  /-- 9호: 보도 침범·보도 횡단방법 위반(1993. 7. 1.~). -/
  | sidewalk
  /-- 10호: 승객 추락방지의무 위반(1993. 7. 1.~). -/
  | passenger
  /-- 11호: 어린이 보호구역 안전운전의무 위반으로 어린이 상해(2009. 12. 22.~). -/
  | schoolZone
  /-- 12호: 화물 낙하방지 조치 위반(2017. 12. 3.~). -/
  | cargo
  deriving Repr, DecidableEq

/-- 그 문장이 속한 호 번호(문서용). -/
def Clause.ho : Clause → Nat
  | .signal | .sign => 1
  | .centerline | .expressway => 2
  | .speeding => 3
  | .overtaking => 4
  | .railroad => 5
  | .crosswalk => 6
  | .unlicensed => 7
  | .drunk | .drug => 8
  | .sidewalk => 9
  | .passenger => 10
  | .schoolZone => 11
  | .cargo => 12

/-- 특례를 배제하는 단서 사유. -/
inductive Ground
  /-- 제3조 제2항 단서 본문: 구호조치 없이 도주하거나 피해자를 옮겨 유기하고 도주. -/
  | flight
  /-- 제3조 제2항 단서 본문: 음주측정 요구 불응(2010. 1. 25. 이후 사고). -/
  | refusedTest
  /-- 제3조 제2항 단서 본문: 음주측정방해행위(2025. 6. 4. 이후 사고). -/
  | obstructedTest
  /-- 제3조 제2항 단서 각 호. -/
  | clause (c : Clause)
  /-- 제4조 제1항 단서 제2호: 중상해. -/
  | serious
  /-- 제4조 제1항 단서 제3호(구 단서 후단): 계약 무효·해지·면책 등으로 지급의무 없음. -/
  | noPayDuty
  deriving Repr, DecidableEq

/-- 제3조 제2항 단서의 사유인가(제4조 제1항 단서 제2호·제3호는 보험 특례만 배제한다). -/
def Ground.inArt3 : Ground → Bool
  | .serious | .noPayDuty => false
  | _ => true

/-- 피고인 차가 넘어간 선. -/
inductive Line
  /-- 중앙선(황색 실선·점선, 중앙분리대 등 판결문이 '중앙선'이라고 인정한 것). -/
  | center
  /-- 유턴을 허용하는 안전표지에 따라 유턴하면서 넘은, 유턴허용구역의 흰색 점선. -/
  | uTurnZoneDotted
  /-- 권한 있는 기관이 설치했다고 인정되지 않은 선(공사업체가 임의로 그은 선 등). -/
  | unofficial
  deriving Repr, DecidableEq

/-- 피고인이 따르지 않은 안전표지(노면표시 포함)의 종류. -/
inductive SignKind
  /-- 진로변경제한선(백색실선). -/
  | laneChangeLine
  /-- 권한 있는 기관이 설치했다고 인정되지 않은 표시. -/
  | unofficial
  /-- 정지선·일시정지 표지. -/
  | stopLine
  /-- 회전교차로 표지·유도표시(화살표 방향과 반대로 진행한 경우). -/
  | roundabout
  /-- 교차로에 들어가기 직전에 표시된 백색실선·직진표지. 문제 된 운전은 교차로 안에서의 진로변경이고,
  교차로 안에는 진로변경을 금지하는 안전표지가 없다. -/
  | beforeJunction
  /-- 통행금지·진입금지 표지. -/
  | noEntry
  /-- 그 밖의 안전표지. -/
  | other
  deriving Repr, DecidableEq

/-- 차량신호등이 적색일 때의 우회전 가운데 신호위반으로 문제 된 모습. -/
inductive RedTurn
  /-- 교차로에 연접한 횡단보도의 보행등이 녹색인데 횡단보도 앞에서 정지하지 않고 횡단보도를 지나 우회전했다
  (차량용 신호기는 교차로에만 있고 횡단보도에 차량보조등은 없다). -/
  | crossedOnGreen
  /-- 우회전하다가 신호에 따라 진행하는 다른 차의 교통을 방해했다(문제 된 점이 그것뿐이다). -/
  | hinderedOther
  deriving Repr, DecidableEq

/-- 횡단보도 보행신호. -/
inductive PedLight
  /-- 보행신호기가 없다. -/
  | noSignal
  | green
  /-- 녹색 점멸. -/
  | flashingGreen
  | red
  deriving Repr, DecidableEq

/-- 횡단보도 위에 있던 사람의 상태. -/
inductive PedMode
  /-- 걸어서(뛰어서) 건너고 있었다. -/
  | walking
  /-- 손수레를 끌고 건너고 있었다. -/
  | cart
  /-- 자전거 등을 타고 있었다. -/
  | riding
  /-- 횡단보도 위에 누워 있거나 엎드려 있었다. -/
  | lying
  | other
  deriving Repr, DecidableEq

/-- 운전면허의 상태(건설기계면 건설기계조종사면허). -/
inductive LicenseState
  | valid
  /-- 면허를 받지 않았다(취소 포함), 국제운전면허증을 소지하지 않았다. -/
  | none
  /-- 면허 효력이 정지 중이다. -/
  | suspended
  /-- 운전이 금지 중이다. -/
  | prohibited
  deriving Repr, DecidableEq

/-- 피해자와 사고 차의 관계. -/
inductive VictimRole
  /-- 그 차로 운송되는 승객(타고 있거나 타고 내리는 사람). -/
  | passenger
  /-- 화물차 적재함 등에서 화물을 싣고 내리는 작업을 하던 사람. -/
  | cargoWorker
  /-- 차 밖의 사람(보행자, 다른 차의 운전자·동승자). -/
  | outside
  | other
  deriving Repr, DecidableEq

/-- 보험·공제의 종류(판결문이 적은 이름). -/
inductive PolicyKind
  /-- 자동차종합보험. -/
  | comprehensive
  /-- 공제조합 공제(택시·버스·화물 등). -/
  | mutualAid
  /-- 다른 차 보험의 '다른 자동차 운전담보' 특별약관. -/
  | otherCarRider
  /-- 일상생활 배상책임 보험 등 운전자가 따로 든 배상책임 보험. -/
  | personalLiability
  /-- 책임보험(대인배상Ⅰ)만. -/
  | liabilityOnly
  | other
  deriving Repr, DecidableEq

/-- 사고 차 또는 운전자에 관하여 가입된 보험·공제 하나. -/
structure Policy where
  kind : PolicyKind
  /-- 판결문이 적은 약관상 보상한도. 적혀 있지 않으면 `none`. -/
  limit : Option Won := none
  /-- 약관이 교통사고 손해 가운데 일부(대인배상Ⅰ로 지급될 금액 등)를 빼고 보상한다. -/
  excludesPart : Bool := false
  deriving Repr, DecidableEq

/-- 처벌불원(처벌희망 철회) 의사를 표시한 사람. -/
inductive Declarant
  /-- 피해자 본인. -/
  | victim
  /-- 다른 사람이 피해자를 대리하여(피해자 이름의 합의서를 피고인이 제출한 경우 포함). -/
  | proxy
  /-- 의사능력이 없는 성년 피해자의 부모·성년후견인이 피해자를 대리하여 또는 자기 이름으로. -/
  | guardianOfAdult
  /-- 그 밖에 피해자 아닌 사람이 자기 이름으로. -/
  | other
  deriving Repr, DecidableEq

/-- 의사표시가 수사기관·법원에 이른 시기. -/
inductive Stage
  /-- 공소제기 전(수사 단계). -/
  | beforeIndictment
  /-- 공소제기 후 제1심 판결선고 전. -/
  | beforeFirstJudgment
  /-- 제1심 판결선고 후. -/
  | afterFirstJudgment
  deriving Repr, DecidableEq

/-- 처벌불원 의사표시 하나. -/
structure Waiver where
  who : Declarant
  stage : Stage
  deriving Repr, DecidableEq

/-- 한 쟁점(피고인 한 명, 죄 하나)의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다. -/
structure World where
  -- 조문 버전을 정하는 사실
  -- 판결문이 "구 교통사고처리 특례법(… 법률 제n호로 개정되기 전의 것)"이라고 적은 n. 표기가 없으면 none.
  lawBefore : Option Nat
  -- 사고 발생일(법원이 인정했거나, 법원이 달리 인정하지 않은 공소사실의 일시). 판결문에 없으면 none.
  -- 선고일로 짐작하지 않는다.
  accidentDate : Option Date
  -- 대상 범죄(제3조 제2항 본문)
  -- 공소사실의 죄.
  charge : Charge
  -- 피고인이 사고 차를 운전한 사람이다.
  accusedDrove : Bool
  -- 사고가 그 차를 운전(운행)하던 중에 일어났다.
  whileDriving : Bool
  -- 공소사실 또는 판결이 문제 삼은 단서 사유(공소장이 든 호, 법원이 해당 여부를 판단한 사유).
  -- 판결문 전체에 단서 사유를 말하는 곳이 없으면 none.
  raised : Option (List Ground)
  -- 처벌불원 의사(제3조 제2항 본문)
  -- 수사기관·법원에 표시된 처벌불원(처벌희망 철회) 의사표시.
  waivers : List Waiver
  -- 피해자가 사고로 의식을 잃고, 처벌불원 의사를 표시할 수 있는 시기에 의식을 회복하지 못했다.
  victimUnconscious : Bool
  -- 피해자가 성년이다.
  victimAdult : Bool
  -- 보험·공제(제4조)
  policies : List Policy
  -- 단서 본문: 음주측정
  -- 경찰공무원의 음주측정 요구에 따르지 않았다.
  refusedBreathTest : Bool
  -- 운전자가 채혈 측정을 요청하거나 동의했다.
  bloodTestAgreed : Bool
  -- 1호 전단: 차량 신호가 적색인데 정지선·횡단보도·교차로 직전에 정지하지 않고 직진 또는 좌회전하여 진입했다.
  -- (적색 등화에서의 우회전은 여기에 넣지 않는다. 그 당부는 signalViolated로 받는다.)
  ranRed : Bool
  -- 1호 전단: 신호위반으로 문제 된 운전이 적색 등화에서의 우회전이면 그 모습. 그 밖에는 none.
  redRightTurn : Option RedTurn
  -- 1호 후단: 피고인이 따르지 않은(따르지 않았다고 문제 된) 안전표지.
  disobeyedSigns : List SignKind
  -- 2호 전단: 피고인 차가 넘어간(넘었다고 문제 된) 선. 아무 선도 넘지 않았으면 [].
  crossedLines : List Line
  -- 사고 도로가 차선이 설치된 도로다(1995. 7. 1. 전 2호의 요건).
  laneMarked : Bool
  -- 중앙선을 넘은 채 계속 반대차로를 운행했다(계속적인 침범운행).
  keptAcross : Bool
  -- 2호 후단
  -- 사고 도로가 고속도로 또는 자동차전용도로다.
  onExpressway : Bool
  -- 피고인이 횡단·유턴(회전)·후진을 했다.
  turnedOrReversed : Bool
  -- 3호: 제한속도와 피고인 차의 속도(km/h).
  speedLimit : Option Nat
  speed : Option Nat
  -- 6호
  -- 보행자가 횡단보도 위에 있었다.
  pedOnCrosswalk : Bool
  pedMode : PedMode
  -- 사고 당시의 보행신호.
  pedLight : PedLight
  -- 그 사람이 횡단을 시작할 때의 보행신호. 판결문에 없으면 none.
  pedStart : Option PedLight
  -- 피고인 차가 횡단보도 앞에서 일시정지하지 않은 채 그대로 횡단보도를 지나갔다(보행자보다 먼저 들어간 경우 포함).
  passedWithoutStop : Bool
  -- 피고인 차가 횡단보도를 건너던 그 보행자와 횡단보도에서 충돌했다.
  struckPed : Bool
  -- 7호
  license : LicenseState
  -- 유효한 면허가 없음을 알면서 운전했다.
  knewUnlicensed : Bool
  -- 사고 차가 건설기계다.
  machine : Bool
  -- 8호: 혈중알코올농도(0.001% 단위. 0.05% = 50).
  bac : Option Nat
  -- 10호
  victimRole : VictimRole
  -- 11호
  inSchoolZone : Bool
  victimAge : Option Nat
  -- 평가적 원시 술어
  -- [평가][법리] 사고가 차량을 운전하는 행위와 동일하게 평가할 수 있을 정도로 밀접하게 관련된 행위로 일어났다
  -- (제2조 제2호 '차의 교통', 2016도21034). 운전 중 사고가 아닌 경우에만 쓴다.
  closelyRelated : Prop
  -- [평가] 그 의사표시가 이 피고인의 처벌을 원하지 않는다는 피해자의 '명시한 의사'다(조건부·불분명하지 않다).
  explicit : Waiver → Prop
  -- [평가] 피해자가 그 사람에게 처벌불원 의사를 대신 표시할 권한을 주었다.
  authorized : Waiver → Prop
  -- [평가] 그 보험·공제가 이 운전자에 관하여 제4조 제1항 본문·제2항이 정한 보험 또는 공제다
  -- (그 운전자의 배상책임을 대상으로 하고 손해배상금 전액을 보상하는 등).
  art4Policy : Policy → Prop
  -- [평가] 보험·공제계약이 무효로 되거나 해지되거나 면책 규정 등으로 지급의무가 없어졌다
  -- (제4조 제1항 단서 제3호, 구 단서 후단).
  payDutyGone : Prop
  -- [평가] 구호조치를 하지 않고 도주했거나 피해자를 옮겨 유기하고 도주했다(제3조 제2항 단서 본문).
  fled : Prop
  -- [평가] 음주측정방해행위를 했다(도로교통법 제44조 제5항).
  testObstructed : Prop
  -- [평가] 중상해: 생명에 대한 위험, 불구, 불치·난치의 질병(제4조 제1항 단서 제2호).
  seriousInjury : Prop
  -- [평가][법리] 그 위반행위가 사고 발생의 직접적인 원인이다(단서 각 호 '행위로 인하여').
  directCause : Clause → Prop
  -- [평가] 신호기 또는 경찰공무원등의 신호를 위반하여 운전했다(1호 전단).
  signalViolated : Prop
  -- [평가][법리] ranRed의 그 신호기가 피고인 차의 진행 방향 통행에 대한 지시를 표시한다
  -- (95도1928: 교차로에서 떨어진 횡단보도 위의 차량신호기가 교차로 통과 차량에도 지시하는지가 다투어졌다).
  signalForPath : Prop
  -- [평가] 그 안전표지가 통행금지 또는 일시정지를 내용으로 한다(1호 후단).
  prohibitive : SignKind → Prop
  -- [평가][법리] 중앙선 침범에 부득이한 사유가 있다(운전자가 지배할 수 없는 외부적 여건).
  unavoidable : Prop
  -- [평가] 앞지르기의 방법·금지를 위반했다(4호).
  overtakingViolated : Prop
  -- [평가] 앞지르기 금지시기·금지장소 또는 끼어들기 금지를 위반했다(4호, 1995. 7. 1.~).
  cutInViolated : Prop
  -- [평가] 철길건널목 통과방법을 위반했다(5호).
  railroadViolated : Prop
  -- [평가] 횡단보도 앞에서 일시정지하지 않는 등 보행자의 횡단을 방해하거나 위험을 주었다(6호).
  failedToYield : Prop
  -- [평가] 걷거나 손수레를 끄는 경우가 아닌 사람이 보행자로서 횡단보도를 통행하고 있었다(6호).
  pedestrianLike : Prop
  -- [평가] 약물의 영향으로 정상적으로 운전하지 못할 우려가 있는 상태였다(8호 후단).
  drugImpaired : Prop
  -- [평가] 보도를 침범하거나 보도 횡단방법을 위반했다(9호).
  sidewalkViolated : Prop
  -- [평가] 문을 정확히 여닫는 등 승객이 떨어지지 않도록 할 조치를 하지 않았다(10호).
  fallDutyViolated : Prop
  -- [평가] 어린이 보호구역에서 조치를 준수하고 어린이의 안전에 유의하여 운전할 의무를 위반했다(11호).
  childDutyViolated : Prop
  -- [평가] 화물이 떨어지지 않도록 필요한 조치를 하지 않았다(12호).
  cargoViolated : Prop

/-! ## 조문 버전

판결문에 "법률 제n호로 개정되기 전의 것" 표기가 있으면 그 공포번호로 개정 전임을 알고,
새 사유가 적용되는지는 사고 발생일로 정한다. 선고일은 쓰지 않는다.
제9941호·제14277호·제20634호 부칙은 "시행 후(이후) 발생한 교통사고부터"라고 정한다.
제4548호·제4872호·제8718호에는 적용례가 없다. 같은 기준(사고일)을 썼다(`docs/traffic3/versions.md` §6-4). -/

/-- 판결문 표기상 법률이 개정 `amend`(공포번호)를 포함한다(표기가 없으면 날짜 조건만 본다). -/
def lawHas (w : World) (amend : Nat) : Prop :=
  match w.lawBefore with
  | some n => amend < n
  | none => True

/-- 사고가 `d` 이후에 일어났다. 사고일이 판결문에 없으면 성립하지 않는다. -/
def AccidentOnOrAfter (w : World) (d : Date) : Prop :=
  match w.accidentDate with
  | some a => d ≤ a
  | none => False

/-- 개정 `amend`(시행일·적용 기준일 `d`)가 이 사고에 적용된다. -/
def Since (w : World) (amend : Nat) (d : Date) : Prop := lawHas w amend ∧ AccidentOnOrAfter w d

/-! ## 대상 범죄: 제3조 제2항 본문, 제2조 -/

/-- 제2조 제2호 '차의 교통'. [법리 traffic] 차량을 운전하는 행위 및 그와 동일하게 평가할 수 있을 정도로
밀접하게 관련된 행위를 모두 포함한다(2016도21034).
[법리 traffic_any_purpose] 운전하는 행위이면 목적·동기·경위·장소를 묻지 않는다. 건설기계의 이동을 위한 운전이 작업수행에
수반하여 이루어졌어도 같다(2024도15542). 그래서 운전의 목적을 요건으로 두지 않았다. -/
def ByTraffic (w : World) : Prop := w.whileDriving = true ∨ w.closelyRelated

/-- 제3조 제2항 본문(제4조 제1항 본문도 같은 죄를 가리킨다): 차의 교통으로 업무상과실치상죄·중과실치상죄
또는 도로교통법 제151조의 죄를 범한 운전자.
[법리 dismiss_not_acquit] 공소사실의 죄를 기준으로 한다. 과실이 증명되지 않았어도 공소기각 사유가 있으면 공소기각이다
(2004도4693, 2025도1049, 94도1818).
[법리 driver_only] 제3조 제2항 본문은 "죄를 범한 운전자", 제4조 제1항 본문은 "차의 운전자에 대하여"라고 하므로 운전자가 아닌
사람에게는 특례가 없다(2016도21034). -/
def Covered (w : World) : Prop :=
  w.accusedDrove = true ∧ ByTraffic w ∧ (w.charge = .injury ∨ w.charge = .property)

/-! ## 처벌불원 의사: 제3조 제2항 본문, 형사소송법 제232조 -/

/-- 피해자가 의식을 잃은 성년이 아니다. 의식을 잃은 성년 피해자는 스스로 처벌불원 의사를 표시할 수도, 대신 표시할 권한을
줄 수도 없다([법리 waiver_capacity] 2012도568, 2010도2680). 미성년 피해자나 의식은 있는 피해자의 의사능력은 여기서 정하지
않고 평가(`explicit`, `authorized`)에 맡긴다. -/
def CanDecide (w : World) : Prop := ¬ (w.victimUnconscious = true ∧ w.victimAdult = true)

/-- 유효한 처벌불원 의사표시. 제3조 제2항 본문은 "피해자의 명시한 의사"라고 한다.
형사소송법 제232조 제1항·제3항: 제1심 판결선고 전까지 표시되어야 한다.
[법리 waiver_proxy] 피해자에게서 권한을 받은 사람이 대신 표시할 수 있다(2001도4283, 2017도8989).
[법리 waiver_third_party] 피해자의 권한 없이 다른 사람이 한 표시는 효력이 없다(83도1052, 2021도11126).
[법리 waiver_capacity] 피해자 본인의 표시에는 의사능력이 있어야 한다(`CanDecide`).
[법리 waiver_guardian] 의사능력이 없는 성년 피해자를 위하여 부모나 성년후견인이 대리하거나 독립하여 할 수 없다
(2012도568, 2021도11126). 그래서 `guardianOfAdult`의 표시는 어느 갈래에도 들지 않는다. -/
def WaiverOk (w : World) (v : Waiver) : Prop :=
  v.stage ≠ .afterFirstJudgment ∧ w.explicit v ∧
    ((v.who = .victim ∧ CanDecide w) ∨ (v.who = .proxy ∧ w.authorized v ∧ CanDecide w))

/-- 피해자가 처벌을 원하지 않는다는 명시한 의사가 있다(공소제기가 그 의사에 반한다). -/
def Consented (w : World) : Prop := ∃ v, v ∈ w.waivers ∧ WaiverOk w v

/-! ## 보험·공제 가입: 제4조 제1항 본문·제2항 -/

/-- 제4조 제1항 본문·제2항의 보험 또는 공제에 해당하는 계약.
제4조 제2항은 "종국적으로는 … 손해배상금 전액을 보상하는 보험 또는 공제"라고 정한다.
[법리 policy_full] 그래서 보상한도가 정해져 있거나 손해의 일부를 빼고 보상하여 손해배상금 전액을 보상하지 않는 보험은
해당하지 않는다(2011도6273, 2008도2092).
그 밖에 제2항의 내용을 갖추었는지는 평가(`art4Policy`)로 받는다.
[법리] 그 운전자의 배상책임을 대상으로 하지 않는 보험은 해당하지 않는다(2004도2551). 이 판단은 약관 해석이므로
값 필드로 두지 않고 `art4Policy`에 담는다(법원이 그렇게 판단했으면 `¬ w.art4Policy p`를 판단 전제로 받는다). -/
def PolicyOk (w : World) (p : Policy) : Prop :=
  p.limit = none ∧ p.excludesPart = false ∧ w.art4Policy p

/-- 교통사고를 일으킨 차(또는 [법리] 그 운전자, 2008도2092·2011도6273)가 제4조의 보험·공제에 가입되어 있다. -/
def Insured (w : World) : Prop := ∃ p, p ∈ w.policies ∧ PolicyOk w p

/-! ## 제3조 제2항 단서 각 호의 행위 -/

/-- 1호 후단: 그 안전표지가 통행금지 또는 일시정지를 내용으로 하는 안전표지다.
[법리 white_line] 진로변경제한선인 백색실선은 통행금지 안전표지가 아니다(2022도12175 전원합의체).
[법리 official_marking] 권한 있는 기관이 설치했다고 인정되지 않는 표시는 안전표지가 아니다(2003도1895, 91도159).
[법리 junction_sign] 교차로 진입 직전의 백색실선은 교차로 안에서의 진로변경을 금지하는 안전표지가 아니다(2015도3107).
[법리 roundabout_sign] 회전교차로 표지·유도표시는 화살표 방향과 반대로 진행하지 말 것을 지시하는, 통행금지를 내용으로
하는 안전표지다(2017도9392). -/
def SignCounts (w : World) : SignKind → Prop
  | .laneChangeLine => False
  | .unofficial => False
  | .beforeJunction => False
  | .roundabout => True
  | k => w.prohibitive k

/-- 1호 전단: 신호기 등의 신호를 위반하여 운전했다(법률 제3490호~).
[법리 red_light] 적색 등화는 정지선·횡단보도·교차로 직전 정지를 뜻한다(도로교통법 시행규칙 별표 2, 구 별표 3.
2011도17117·2009도8222). [법리] 그 신호가 피고인의 진행에 대한 지시여야 한다(95도1928).
[법리 red_turn_green] 차량신호등이 적색이고 연접한 횡단보도의 보행등이 녹색이면 횡단보도 앞에서 정지하여야 하고
우회전해서는 안 된다(2009도8222, 2024도16742, 97도1835).
[법리 red_turn_hinder] 적색 등화에 우회전하다가 신호에 따라 진행하는 다른 차의 교통을 방해한 것만으로는 신호위반이
아니다(2011도3970). 그 밖의 신호위반은 평가(`signalViolated`)로 받는다. -/
def SignalBreach (w : World) : Prop :=
  (w.signalViolated ∧ w.redRightTurn ≠ some .hinderedOther) ∨ (w.ranRed = true ∧ w.signalForPath) ∨
    w.redRightTurn = some .crossedOnGreen

/-- 6호: 횡단보도 앞에서 일시정지하지 않아 보행자의 횡단을 방해하거나 위험을 주었다(도로교통법 제27조 제1항).
[법리 yield_duty] 횡단보도에 먼저 들어갔더라도, 그대로 진행해도 보행자의 횡단을 방해하지 않고 위험을 주지 않을 상황이
아니면 일시정지하는 등의 조치를 하여야 한다(2020도8675, 2020도17724, 2016도17442). 일시정지하지 않고 지나가다가 그
보행자와 충돌했으면 그런 상황이 아니다. 그 밖의 모습은 평가(`failedToYield`)로 받는다. -/
def YieldBreach (w : World) : Prop :=
  w.failedToYield ∨ (w.passedWithoutStop = true ∧ w.struckPed = true)

/-- 6호: 보호 대상인 보행자가 횡단보도를 통행하고 있다(도로교통법 제27조 제1항, 구 제24조 제1항, 구 제48조 제3호).
[법리 ped_cart] 손수레를 끌고 건너는 사람은 보행자다(90도761).
[법리 ped_crossing] 횡단보도를 통행하고 있는 때란 도로를 횡단할 의사로 통행하는 경우에 한하므로, 횡단보도에 엎드려 있는
사람은 해당하지 않는다(93도1118).
[법리 ped_light] 녹색 점멸 중에 통행하는 사람은 횡단을 언제 시작했든 보호 대상이다(2007도9598).
[법리 ped_red] 녹색 점멸(또는 적색) 신호에 횡단을 시작했다가 적색으로 바뀐 뒤 충격된 사람은 통행 중인 보행자로 보기
어렵다(2001도2939). 녹색에 시작했다가 적색으로 바뀐 경우나 언제 시작했는지 모르는 경우는 평가(`pedestrianLike`)로 받는다. -/
def PedProtected (w : World) : Prop :=
  w.pedOnCrosswalk = true ∧
    (w.pedLight = .red →
      w.pedStart ≠ some .flashingGreen ∧ w.pedStart ≠ some .red ∧ w.pedestrianLike) ∧
    (match w.pedMode with
     | .walking => True
     | .cart => True
     | .lying => False
     | _ => w.pedestrianLike)

/-- 8호 전단의 '술에 취한 상태' 기준(도로교통법 제44조 제4항, 2011. 12. 9. 전에는 시행령).
혈중알코올농도 0.05% 이상, 법률 제16037호 시행(2019. 6. 25.) 이후 사고는 0.03% 이상.
1989. 10. 20. 전의 기준(혈액 1mL당 0.5mg 이상 또는 호흡 1L당 0.25mg 이상)은 0.05%로 옮겼다(`docs/dui44/versions.md`). -/
def OverLimit (w : World) : Prop :=
  match w.bac with
  | some b => 50 ≤ b ∨ (30 ≤ b ∧ AccidentOnOrAfter w 20190625)
  | none => False

/-- 제3조 제2항 단서 각 호가 정한 행위를 했다(인과관계는 `ClauseMet`에서 따로 본다).
[법리 centerline_unavoidable] 제2호 전단은 계속적인 침범운행을 했거나, 부득이한 사유 없이 중앙선을 침범한 경우를 뜻한다
(85도1407, 87도2171, 88도2010, 98도832).
[법리 uturn_zone] 유턴허용구역의 흰색 점선을 넘은 것은 중앙선 침범이 아니다(2016도18941).
[법리 centerline_is_sign] 중앙선은 안전표지로 표시한 선(또는 중앙분리대 등 시설물)이다(도로교통법 제2조). 그래서 권한 있는
기관이 설치했다고 인정되지 않는 선은 [법리 official_marking]에 따라 중앙선도 아니다(2003도1895).
[법리 expressway_only] 제2호 후단의 횡단·유턴·후진은 고속도로등에서만 성립한다(도로교통법 제62조·제57조, 2010도3436, 2014도3235).
[법리 passenger_duty] 제10호는 사람의 운송에 쓰는 차의 운전자가 그 승객에 대하여 지는 의무다(99도3716). -/
def ClauseAct (w : World) : Clause → Prop
  -- 1호 전단
  | .signal => SignalBreach w
  -- 1호 후단
  | .sign => ∃ k, k ∈ w.disobeyedSigns ∧ SignCounts w k
  -- 2호 전단. 법률 제4872호(1995. 7. 1.) 전에는 "차선이 설치된 도로의 중앙선".
  | .centerline => Line.center ∈ w.crossedLines ∧ (Since w 4872 19950701 ∨ w.laneMarked = true) ∧
      (w.keptAcross = true ∨ ¬ w.unavoidable)
  -- 2호 후단: 도로교통법 제62조(구 제57조, 구 제47조의7)는 고속도로등(고속도로·자동차전용도로)에서만 금지한다
  | .expressway => w.onExpressway = true ∧ w.turnedOrReversed = true
  -- 3호: 제한속도를 시속 20km 초과(1982년부터 같다).
  | .speeding => ∃ l s, w.speedLimit = some l ∧ w.speed = some s ∧ l + 20 < s
  -- 4호: 금지시기·금지장소·끼어들기 금지는 법률 제4872호(1995. 7. 1.)부터.
  | .overtaking => w.overtakingViolated ∨ (Since w 4872 19950701 ∧ w.cutInViolated)
  -- 5호
  | .railroad => w.railroadViolated
  -- 6호
  | .crosswalk => PedProtected w ∧ YieldBreach w
  -- 7호: 효력정지·운전금지 중이면 면허를 받지 않은 것으로 본다(후문).
  -- 건설기계(중기)조종사면허는 법률 제4548호(1993. 7. 1.)부터.
  -- [법리] 유효한 면허가 없음을 알면서 운전한 경우만을 뜻한다(2021도17733).
  | .unlicensed => w.license ≠ .valid ∧ w.knewUnlicensed = true ∧
      (w.machine = false ∨ Since w 4548 19930701)
  -- 8호
  | .drunk => OverLimit w
  | .drug => w.drugImpaired
  -- 9호: 법률 제4548호(1993. 7. 1.)
  | .sidewalk => Since w 4548 19930701 ∧ w.sidewalkViolated
  -- 10호: 법률 제4548호(1993. 7. 1.).
  | .passenger => Since w 4548 19930701 ∧ w.victimRole = .passenger ∧ w.fallDutyViolated
  -- 11호: 법률 제8718호(2009. 12. 22.). 어린이는 13세 미만(도로교통법 제2조).
  | .schoolZone => Since w 8718 20091222 ∧ w.inSchoolZone = true ∧
      (match w.victimAge with
       | some a => a < 13
       | none => False) ∧ w.childDutyViolated
  -- 12호: 법률 제14277호(2017. 12. 3., 부칙 제2조 시행 후 최초 발생 사고부터)
  | .cargo => Since w 14277 20171203 ∧ w.cargoViolated

/-- 제3조 제2항 단서 각 호에 해당한다: 그 행위로 인하여 업무상과실치상죄·중과실치상죄를 범했다.
그 위반행위가 사고 발생의 직접적인 원인이어야 하고, 그것으로 충분하다.
[법리 direct_cause] 제2호 중앙선 침범(85도384, 90도2420, 98도832).
[법리 direct_cause_signal] 제1호 신호위반(2011도17117, 2009도8222, 2024도16742).
[법리 direct_cause_crosswalk] 제6호 보행자 보호의무 위반(2009도12671).
[법리 direct_cause_speed] 제3호 제한속도 초과(2025도1049).
[법리 other_victim] 직접적인 원인관계가 있으면 다친 사람이 횡단보도 보행자가 아닌 제3자여도 제6호에 해당한다(2009도12671).
그래서 다친 사람이 누구인지를 요건으로 두지 않았다. -/
def ClauseMet (w : World) (c : Clause) : Prop :=
  w.charge = .injury ∧ ClauseAct w c ∧ w.directCause c

/-! ## 단서 사유 -/

/-- 단서 사유 하나에 해당한다. -/
def GroundMet (w : World) : Ground → Prop
  -- 제3조 제2항 단서 본문(법률 제3490호~): 치상죄를 범하고도 도주.
  | .flight => w.charge = .injury ∧ w.fled
  -- 법률 제9941호(2010. 1. 25., 부칙 제2항 시행 후 최초 발생 사고부터). 채혈 측정을 요청·동의한 경우는 제외.
  | .refusedTest => w.charge = .injury ∧ Since w 9941 20100125 ∧
      w.refusedBreathTest = true ∧ w.bloodTestAgreed = false
  -- 법률 제20634호(2025. 6. 4., 부칙 제2조 시행 이후 발생 사고부터)
  | .obstructedTest => w.charge = .injury ∧ Since w 20634 20250604 ∧ w.testObstructed
  | .clause c => ClauseMet w c
  -- 제4조 제1항 단서 제2호: 법률 제9941호(2010. 1. 25.). 적용례가 없어 사고일 기준으로 두었다.
  | .serious => Since w 9941 20100125 ∧ w.seriousInjury
  -- 제4조 제1항 단서 제3호(법률 제9941호 전에는 단서 후단)
  | .noPayDuty => w.payDutyGone

/-- 제3조 제2항 단서에 해당한다(반의사불벌·보험 특례가 모두 배제된다). -/
def Excluded3 (w : World) : Prop := ∃ g, g.inArt3 = true ∧ GroundMet w g

/-- 제4조 제1항 단서 각 호의 어느 하나에 해당한다(제1호가 제3조 제2항 단서다). -/
def Excluded4 (w : World) : Prop := ∃ g, GroundMet w g

/-! ## 결론 -/

/-- 제3조 제2항 본문의 요건. -/
def Art3Body (w : World) : Prop := Covered w ∧ Consented w

/-- 제4조 제1항 본문의 요건. -/
def Art4Body (w : World) : Prop := Covered w ∧ Insured w

/-- 공소를 제기할 수 있다: 제3조 제2항 본문 요건이 차면 그 단서에, 제4조 제1항 본문 요건이 차면 그 단서에 해당한다. -/
def Prosecutable (w : World) : Prop :=
  (Art3Body w → Excluded3 w) ∧ (Art4Body w → Excluded4 w)

/-- 공소를 제기할 수 없다(조문 그대로): 어느 한 본문 요건이 차고 그 단서 사유가 하나도 없다. -/
def BarredStrict (w : World) : Prop :=
  (Art3Body w ∧ ¬ Excluded3 w) ∨ (Art4Body w ∧ ¬ Excluded4 w)

/-- 공소사실·판결이 문제 삼은 사유 가운데 제3조 제2항 단서에 해당하는 것이 없다. -/
def RaisedFail3 (w : World) : Prop :=
  match w.raised with
  | none => True
  | some gs => ∀ g, g ∈ gs → g.inArt3 = true → ¬ GroundMet w g

/-- 공소사실·판결이 문제 삼은 사유 가운데 제4조 제1항 단서에 해당하는 것이 없다. -/
def RaisedFail4 (w : World) : Prop :=
  match w.raised with
  | none => True
  | some gs => ∀ g, g ∈ gs → ¬ GroundMet w g

/-- 공소를 제기할 수 없다(판결이 판단한 범위에서): 어느 한 본문 요건이 차고, 문제 된 단서 사유가 모두 해당하지 않는다.
단서 사유의 부존재는 판결문에 문장이 없으면 전제할 수 없으므로 문제 된 사유(`raised`)만 본다.
[법리 charged_scope] 법원은 공소장이 든 단서 사유의 범위에서 심판한다(91도2674, 88도632). -/
def Barred (w : World) : Prop :=
  (Art3Body w ∧ RaisedFail3 w) ∨ (Art4Body w ∧ RaisedFail4 w)

/-- (요건 하나) 문제 된 단서 사유가 있고 그 모두가 해당하지 않는다. 법원이 단서 해당 여부만 판단하고
처벌불원·보험을 말하지 않은 쟁점에 쓴다. -/
def RaisedGroundsFail (w : World) : Prop :=
  ∃ gs, w.raised = some gs ∧ gs ≠ [] ∧ ∀ g, g ∈ gs → ¬ GroundMet w g

/-- (요건 하나) 단서 각 호가 정한 행위가 있다. 법원이 어떤 행위가 그 호의 행위에 해당한다는 점만 판단하고
인과관계를 말하지 않은 쟁점에 쓴다. -/
def AnyClauseAct (w : World) : Prop := ∃ c, ClauseAct w c

/-! ## 보조 정리 -/

theorem excluded3_of_clause (w : World) (c : Clause) (h : ClauseMet w c) : Excluded3 w :=
  ⟨.clause c, rfl, h⟩

theorem excluded4_of_excluded3 (w : World) (h : Excluded3 w) : Excluded4 w :=
  let ⟨g, _, hg⟩ := h
  ⟨g, hg⟩

/-- 제3조 제2항 단서에 해당하면 공소를 제기할 수 있다. -/
theorem prosecutable_of_excluded3 (w : World) (h : Excluded3 w) : Prosecutable w :=
  ⟨fun _ => h, fun _ => excluded4_of_excluded3 w h⟩

/-- 대상 범죄가 아니면(운전자가 아니다, 치사죄다 등) 특례가 없다. -/
theorem prosecutable_of_not_covered (w : World) (h : ¬ Covered w) : Prosecutable w :=
  ⟨fun hb => absurd hb.1 h, fun hb => absurd hb.1 h⟩

/-- 처벌불원 의사도 없고 보험·공제도 없으면 공소를 제기할 수 있다. -/
theorem prosecutable_of_neither (w : World) (hc : ¬ Consented w) (hi : ¬ Insured w) : Prosecutable w :=
  ⟨fun hb => absurd hb.2 hc, fun hb => absurd hb.2 hi⟩

/-- 처벌불원 의사가 없고 제4조 제1항 단서에 해당하면 공소를 제기할 수 있다. -/
theorem prosecutable_of_no_consent_excluded4 (w : World) (hc : ¬ Consented w) (h : Excluded4 w) :
    Prosecutable w :=
  ⟨fun hb => absurd hb.2 hc, fun _ => h⟩

/-- 조문 그대로 공소를 제기할 수 없으면 판결이 판단한 범위에서도 그렇다. -/
theorem barred_of_strict (w : World) (h : BarredStrict w) : Barred w := by
  cases h with
  | inl h =>
    refine Or.inl ⟨h.1, ?_⟩
    unfold RaisedFail3
    split
    · trivial
    · intro g _ hg hm
      exact h.2 ⟨g, hg, hm⟩
  | inr h =>
    refine Or.inr ⟨h.1, ?_⟩
    unfold RaisedFail4
    split
    · trivial
    · intro g _ hm
      exact h.2 ⟨g, hm⟩

/-- 조문 그대로 공소를 제기할 수 없으면 공소를 제기할 수 있는 경우가 아니다. -/
theorem not_prosecutable_of_strict (w : World) (h : BarredStrict w) : ¬ Prosecutable w := by
  intro hp
  cases h with
  | inl h => exact h.2 (hp.1 h.1)
  | inr h => exact h.2 (hp.2 h.1)

/-- 행위가 없으면 그 호에 해당하지 않는다. -/
theorem not_clauseMet_of_not_act (w : World) (c : Clause) (h : ¬ ClauseAct w c) : ¬ ClauseMet w c :=
  fun hm => h hm.2.1

/-- 직접 원인이 아니면 그 호에 해당하지 않는다. -/
theorem not_clauseMet_of_not_cause (w : World) (c : Clause) (h : ¬ w.directCause c) : ¬ ClauseMet w c :=
  fun hm => h hm.2.2

/-- 보험·공제 가입을 보이는 꼴. -/
theorem insured_intro (w : World) (p : Policy) (hm : p ∈ w.policies) (hl : p.limit = none)
    (ha : w.art4Policy p) (he : p.excludesPart = false := by rfl) : Insured w :=
  ⟨p, hm, hl, he, ha⟩

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  lawBefore := none
  accidentDate := none
  charge := .injury
  accusedDrove := true
  whileDriving := true
  raised := none
  waivers := []
  victimUnconscious := false
  victimAdult := true
  policies := []
  refusedBreathTest := false
  bloodTestAgreed := false
  ranRed := false
  redRightTurn := none
  disobeyedSigns := []
  crossedLines := []
  laneMarked := true
  keptAcross := false
  onExpressway := false
  turnedOrReversed := false
  speedLimit := none
  speed := none
  pedOnCrosswalk := false
  pedMode := .walking
  pedLight := .noSignal
  pedStart := none
  passedWithoutStop := false
  struckPed := false
  license := .valid
  knewUnlicensed := false
  machine := false
  bac := none
  victimRole := .outside
  inSchoolZone := false
  victimAge := none
  closelyRelated := False
  explicit := fun _ => False
  authorized := fun _ => False
  art4Policy := fun _ => False
  payDutyGone := False
  fled := False
  testObstructed := False
  seriousInjury := False
  directCause := fun _ => False
  signalViolated := False
  signalForPath := False
  prohibitive := fun _ => False
  unavoidable := False
  overtakingViolated := False
  cutInViolated := False
  railroadViolated := False
  failedToYield := False
  pedestrianLike := False
  drugImpaired := False
  sidewalkViolated := False
  fallDutyViolated := False
  childDutyViolated := False
  cargoViolated := False

end VJK.Crim.TrafficAccident

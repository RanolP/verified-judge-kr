import VerifiedJudgeKr.Basic

/-!
# 가산세 면제의 정당한 사유 (국세기본법 제48조 제1항 등): 명제 규칙

조문 원문은 싣지 않는다. 참조(경로·조문·공포번호)는 `docs/nts48/rules.json`의 `statutes`,
버전표는 `docs/nts48/versions.md`, 설계 이유는 `docs/nts48/rules_notes.md`에 적는다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것.
2. **평가적 원시 술어**(`World`의 `Prop` 필드): "정당한 사유"를 이루는 판단. 판례 파일에서는 `Assessments`에만 쓴다.
3. **법령 규칙**(`def`·`inductive`): 판례 법리에서 온 것은 `[법리]`로 표시한다.

"법령의 부지·착오는 정당한 사유가 아니다"는 법리는 술어로 옮기지 않았다. 적용하려면 "이 사건은 부지·착오에 불과하다"는
판단을 전제로 받아야 하는데, 그 판단이 곧 결론이다.
-/

namespace VJK.NTS.Penalty

structure World where
  /-- 그 의무의 신고·납부기한. -/
  deadline : Option Date := none
  /-- 실제로 납부(신고납부)한 날. -/
  paidOn : Option Date := none
  /-- 신고·납부(세금계산서 교부 등)를 하지 않았거나 적게 했다. -/
  reportedShort : Bool := false
  /-- 세무공무원의 설명·조언을 듣고 그에 따랐다. -/
  advisedByOfficial : Bool := false
  /-- 일반과세자에서 과세특례자로 변경되었다. -/
  convertedToSimplified : Bool := false
  /-- 과세관청이 과세유형 전환을 통지했는가. -/
  transitionNoticed : Option Bool := none
  /-- 납세자가 과세대상이 아니라고(면제된다고) 보아 신고하지 않았다. -/
  selfReadExempt : Bool := false
  /-- 등록세 과세물건을 등기·등록한 날(등기신청서 접수일). -/
  registeredOn : Option Date := none
  /-- 상속개시일. -/
  inheritanceOpened : Option Date := none
  /-- 신고·납부기한 전에 지방세 징수유예를 신청했다(신청에 징수유예사유를 들었다). -/
  deferralRequested : Bool := false
  /-- 과세관청이 징수유예결정을 한 날. -/
  deferralDecidedOn : Option Date := none
  -- 아래는 평가적 원시 술어다.
  /-- [평가] 그 날 기준으로, 납세의무자가 의무를 알지 못한 것이 무리가 아니었다. -/
  unawarenessExcusable : Date → Prop
  /-- [평가] 그 날 기준으로, 의무의 이행을 당사자에게 기대하는 것이 무리였다. -/
  performanceUnexpectable : Date → Prop
  /-- [평가] 세법해석상 의의로 인한 견해의 대립이 있었다. -/
  viewConflict : Prop
  /-- [평가] 공무원의 설명이 관계 법령에 어긋나는 것임이 명백했다. -/
  adviceClearlyContrary : Prop
  /-- [평가] 국세기본법 제6조(지방세기본법 제26조)의 기한연장 사유가 있다. -/
  extensionGround : Prop
  /-- [평가] 국세기본법 시행령 제28조 제1항(대통령령 제29534호, 2019.2.12. 이후 감면 신청분.
  제3호는 제31452호, 2021.2.17. 이후 수정신고분)이 정한 유사 사유가 있다. -/
  decreeReason : Prop
  /-- [평가] 정당한 사유를 신고·납부기한이 아닌 때를 기준으로 판단할 특별한 사정이 있다. -/
  specialTiming : Prop

def World.base : World where
  unawarenessExcusable := fun _ => False
  performanceUnexpectable := fun _ => False
  viewConflict := False
  adviceClearlyContrary := False
  extensionGround := False
  decreeReason := False
  specialTiming := False

/-- [법리] 정당한 사유: 의무를 알지 못한 것이 무리가 아니었거나, 이행을 기대하는 것이 무리였다.
법률에는 2007.1.1.(법률 제8139호) 국세기본법 제48조 제1항에 들어왔고, 그 전에도 판례가 적용했다. -/
def JustCause (w : World) (d : Date) : Prop :=
  w.unawarenessExcusable d ∨ w.performanceUnexpectable d

/-- 가산세를 부과하지 않는 사유. 국세기본법 제48조 제1항 제1~3호(2019.1.1. 법률 제16097호부터 호 구분),
지방세기본법 제54조 제1항(2011.1.1. 법률 제10219호), 제57조 제1항(법률 제14474호). -/
def Excused (w : World) (d : Date) : Prop :=
  JustCause w d ∨ w.extensionGround ∨ w.decreeReason

/-- 등록세를 등기·등록한 날보다 뒤에 납부했다. 등록세는 등기·등록을 하기 전까지 신고납부한다:
1995.1.1. 시행 지방세법 제150조의2 제1항, 제151조(법률 제4794호). 그 전에는 명문이 없고
[법리] 92누14816이 지방세법 시행령 제90조, 제91조 등에서 끌어냈다.
[법리] 98두17685: 등기일은 등기신청서를 접수한 날이고, 그날까지 내지 않으면 보정기간에 내도 위반이다. -/
def PaidAfterRegistration (w : World) : Prop :=
  ∃ r p, w.registeredOn = some r ∧ w.paidOn = some p ∧ r < p

/-- 의무 위반: 신고·납부를 하지 않았거나 적게 했거나, 기한 뒤에 납부했다. -/
def Breach (w : World) : Prop :=
  w.reportedShort = true ∨ (∃ d p, w.deadline = some d ∧ w.paidOn = some p ∧ d < p) ∨
    PaidAfterRegistration w

/-- 가산세 부과가 적법하다: 의무를 위반했고, 기한 당시 면제 사유가 없다.
[법리] 면제 사유는 특별한 사정이 없으면 신고·납부기한을 기준으로 판단한다(2017두41108). -/
def Upheld (w : World) : Prop :=
  Breach w ∧ ¬ w.specialTiming ∧ ∃ d, w.deadline = some d ∧ ¬ Excused w d

/-- 가산세를 부과할 수 없다: 의무 위반이 없거나, 기한 당시 면제 사유가 있다([법리] 2017두41108의 기준시점). -/
def Barred (w : World) : Prop :=
  ¬ Breach w ∨ (¬ w.specialTiming ∧ ∃ d, w.deadline = some d ∧ Excused w d)

/-- 납세자가 내세운 사정의 종류. -/
inductive Ground
  | officialAdvice
  | noTransitionNotice
  | ownInterpretation
  | deferralRequest
  deriving Repr, DecidableEq

/-- [법리] 그 사정만으로는 정당한 사유가 되지 않는 경우. 다른 사정이 없다는 것까지 말하지 않으므로
이것만으로 `Upheld`가 나오지 않는다. -/
inductive NotExcusing (w : World) : Ground → Prop
  /-- 세무공무원의 잘못된 설명을 믿었어도, 관계 법령에 어긋남이 명백하면 그 사유만으로는 안 된다. -/
  | advice : w.advisedByOfficial = true → w.adviceClearlyContrary → NotExcusing w .officialAdvice
  /-- 과세특례자로 변경된 사업자가 통지를 받지 않았다는 사유만으로는 안 된다. -/
  | noNotice : w.convertedToSimplified = true → w.transitionNoticed = some false →
      NotExcusing w .noTransitionNotice
  /-- 견해의 대립이 없는데 자기 나름의 해석으로 면제된다고 본 것은 부지·착오에 불과하다. -/
  | ownReading : w.selfReadExempt = true → ¬ w.viewConflict → NotExcusing w .ownInterpretation
  /-- 지방세 징수유예사유가 있어 유예를 신청했다는 것만으로는 안 된다(95누3596 s12: 구 지방세법 제41조 제2항의
  "징수유예사유가 발생하였다고 하여 곧바로 … 정당한 사유가 있다고 볼 수 없다"). 유예가 기한까지 효력을 낸 경우는
  뺀다(90누660: 유예받은 기간의 미납에는 정당한 이유가 있다). 유예의 효력은 유예를 한 때 보내는 통지서를 발부한
  날부터 생기므로(구 지방세법 시행령 제31조 제1항·제2항, 대통령령 제13919호에서 확인) 결정일보다 앞설 수 없다.
  그래서 결정일이 기한 뒤임이 드러난 때만 이 규칙을 쓴다. 결정일을 모르면 아무것도 말하지 않는다. -/
  | deferral {d t : Date} : w.deferralRequested = true → w.deadline = some d →
      w.deferralDecidedOn = some t → d < t → NotExcusing w .deferralRequest

/-- 상속재산 평가차이를 신고불성실가산세에서 빼는 규정(구 상속세법 제26조 제1항, 법률 제4662호)은
부칙상 1994.1.1. 이후 상속개시분부터다. [법리] 조문은 legalize-kr에 없어(구 상속세법 이력 없음) 96누16308의 설시를 따랐다. -/
def ValuationExclusionApplies (w : World) : Prop :=
  ∃ d, w.inheritanceOpened = some d ∧ 19940101 ≤ d

end VJK.NTS.Penalty

import VerifiedJudgeKr.Basic

/-!
# 보증 방식·보증인 보호: 민법 제428조의2·제428조의3·제430조·제436조의2, 보증인 보호를 위한 특별법 (명제 규칙)

조문 원문은 싣지 않는다. 참조와 확인하지 못한 옛 문언은 `docs/guar428/versions.md`와 `docs/guar428/rules.json`에 있다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 계약일, 서면이 있었는지, 누가 서명·날인했는지, 연체 개월 수 등.
   모르는 값에 기본값이 없다. 판결문이 말하지 않은 필드는 `∀ w` 정리에서 정해지지 않으므로,
   말하지 않은 사실에서 긍정도 부정도 나오지 않는다.
2. **평가적 원시 술어**(`Prop` 필드, `rules.json`의 `evaluative`): `Assessments`에만 쓸 수 있다.
3. **법령 규칙**(`def`). 판례에서 온 것은 `[법리]`로 표시하고 출처를 `rules.json`의 `doctrines`에 적는다.

소멸시효 일반과 어음보증은 다루지 않는다. 사람 검토 전이다.
-/

namespace VJK.Civil.Guarantee

/-! ## 어휘 -/

/-- 서명이나 기명날인을 누가 했는지(사실). -/
inductive Mark
  /-- 없다. -/
  | absent
  /-- 보증인이 직접 했다. -/
  | self
  /-- 다른 사람이 보증인의 이름으로 했다. -/
  | other
  deriving Repr, DecidableEq

/-- 보증계약 하나와 그에 관한 청구 하나의 세계. -/
structure World where
  -- 시기
  /-- 보증계약을 체결한 날. 기간을 갱신했으면 마지막 갱신일. 부칙의 적용례가 이 날을 기준으로 한다. -/
  madeOn : Date
  /-- 보증기간을 갱신한 계약이다. -/
  renewed : Bool
  -- 방식
  /-- 보증에 관한 서면(종이 문서)이 있다. -/
  writing : Bool
  /-- 보증의 의사가 전자적 형태로 표시되었다. -/
  electronic : Bool
  /-- 서면의 보증인 이름을 누가 자필로 썼는지. -/
  signMark : Mark
  /-- 서면의 보증인 기명날인을 누가 했는지. -/
  sealMark : Mark
  /-- 청구된 부분에 관하여 보증인이 보증채무를 이미 이행했다. -/
  performed : Bool
  /-- [평가] 그 서면에 보증의 의사가 표시되어 있다. -/
  expresses : Prop
  /-- [평가] 다른 사람이 한 기명날인이 보증인에게서 받은 권한에 따른 것이다. -/
  sealAuthorized : Prop
  /-- [평가] 2016. 2. 4. 전의 특별법 제3조에서도 전자적 형태의 의사표시가 효력이 없다.
  그때의 문언을 확인하지 못해 정하지 않는다. -/
  electronicBarredBefore2016 : Prop
  -- 최고액
  /-- [평가] 불확정한 다수의 채무(계속적 거래 등에서 생기는 채무)에 대한 보증이다. -/
  openEnded : Prop
  /-- 보증하는 채무의 최고액이 보증인이 기명날인·서명한 서면에 금액으로 적혀 있다. -/
  capStated : Bool
  /-- [평가] 최고액이 금액으로 적히지 않았어도 그 서면으로 특정되었다. -/
  capFixed : Prop
  -- 특별법의 보증인
  /-- 주채무자가 사업을 하는 개인·법인이나 그 단체(신용보증기금법의 기업)다. -/
  debtorEnterprise : Bool
  /-- 보증인이 주채무자인 기업의 대표자·이사·무한책임사원이거나 국세기본법의 과점주주다. -/
  officer : Bool
  /-- [평가] 특별법 제2조 제1호 각 목의 그 밖의 제외 사유(기업이 자기 사업과 관련하여 한 보증, 사실상 지배,
  경제적 이익을 공유하는 특수관계인, 동업, 채무 인수, 법정 기금)에 해당한다. -/
  otherExcluded : Prop
  /-- 주채무가 금전채무다. -/
  moneyDebt : Bool
  -- 보증기간
  /-- 보증기간의 약정이 있다. -/
  periodAgreed : Bool
  /-- 약정한 보증기간의 말일. 약정이 있을 때만 뜻이 있다. -/
  periodEnd : Date
  /-- 갱신한 계약에서, 처음 체결할 때의 보증기간(년). -/
  firstYears : Nat
  /-- 청구된 주채무가 발생한 날. -/
  debtArose : Date
  -- 통지의무
  /-- 채권자가 특별법 제2조 제3호의 금융기관이다. -/
  bank : Bool
  /-- 주채무자가 원본·이자 등을 이행하지 않은 개월 수. -/
  arrearsMonths : Nat
  /-- 채권자가 지체 없이 그 사실을 보증인에게 알렸다. -/
  notified : Bool
  /-- 통지의무를 위반한 날. -/
  breachOn : Date
  /-- [평가] 채권자가 주채무자가 이행기에 이행할 수 없음을 미리 알았다. -/
  knewInability : Prop
  /-- 보증인이 주채무의 내용과 이행 여부를 알려 달라고 청구했다. -/
  asked : Bool
  /-- 채권자가 그 청구에 답했다. -/
  answered : Bool
  /-- [평가] 계약 체결·갱신 때 알려야 할 신용정보를 알리지 않았다(민법 제436조의2 제1항). -/
  creditInfoWithheld : Prop
  /-- [평가] 주채무자의 신용정보에 중대한 변화가 생겼음을 알고도 알리지 않았다(민법 제436조의2 제2항 제3호). -/
  creditChangeWithheld : Prop
  /-- [평가] 그 위반으로 보증인이 손해를 입었다. -/
  loss : Prop
  -- 부종성
  /-- 청구 당시 주채무의 액. -/
  principal : Won
  /-- 부종성을 따지기 전 보증계약에 따른 보증인의 부담액. -/
  burden : Won
  /-- 다른 법률이 주채무의 감면이 보증채무에 영향을 미치지 않는다고 정한 경우다. -/
  accessorinessExcluded : Bool

/-! ## 시행일과 적용례

* 특별법: 법률 제8918호(2008. 3. 21. 공포, 6개월 경과 후 시행) 부칙 제2항. 시행 후 체결하거나 갱신한 계약부터.
* 민법 제428조의2·제428조의3·제436조의2: 법률 제13125호(2015. 2. 3. 공포, 1년 경과 후 시행) 부칙 제1조·제3조.
  같은 법 부칙 제5조가 특별법 제3조를 지웠고, 제6조가 그 전의 계약에는 옛 제3조를 따르게 했다. -/

/-- 특별법 시행일. -/
def specialFrom : Date := 20080922
/-- 특별법 제5조 제4항(면책) 시행일. 법률 제10186호(2010. 3. 24. 공포, 3개월 경과 후 시행). -/
def reliefFrom : Date := 20100625
/-- 민법 제428조의2 등의 시행일. -/
def civilFrom : Date := 20160204

/-- 민법 제428조의2·제428조의3·제436조의2가 적용되는 계약이다. -/
def CivilRegime (w : World) : Prop := civilFrom ≤ w.madeOn

/-- 특별법 제2조 제1호가 보증인에서 뺀 사람이다. -/
def Excluded (w : World) : Prop :=
  (w.debtorEnterprise = true ∧ w.officer = true) ∨ w.otherExcluded

/-- 특별법이 적용되는 보증이다: 제2조 제1호·제2호와 법률 제8918호 부칙 제2항. -/
def SpecialRegime (w : World) : Prop :=
  specialFrom ≤ w.madeOn ∧ w.moneyDebt = true ∧ ¬ Excluded w

/-- 서면 방식이 효력 요건인 계약이다: 민법 제428조의2, 또는 옛 특별법 제3조(2016. 2. 4. 전 계약). -/
def FormRegime (w : World) : Prop := CivilRegime w ∨ SpecialRegime w

/-! ## 보증의 방식: 민법 제428조의2, 옛 특별법 제3조 -/

/-- 보증인의 서명이 있다. -/
def Signed (w : World) : Prop := w.signMark = .self

/-- 보증인의 기명날인이 있다. -/
def Sealed (w : World) : Prop := w.sealMark = .self ∨ (w.sealMark = .other ∧ w.sealAuthorized)

/-- 전자적 형태여서 효력이 없다(민법 제428조의2 제1항 단서). -/
def ElectronicBar (w : World) : Prop :=
  w.electronic = true ∧ (CivilRegime w ∨ w.electronicBarredBefore2016)

/-- 방식을 갖췄다(제1항). 불리한 변경(제2항)은 변경의 서면을 놓고 같은 술어로 본다. -/
def FormMet (w : World) : Prop :=
  w.writing = true ∧ w.expresses ∧ (Signed w ∨ Sealed w) ∧ ¬ ElectronicBar w

/-- 방식의 하자로 보증이 무효다. 이행한 한도에서는 무효를 주장할 수 없다(제3항). -/
def FormVoid (w : World) : Prop :=
  FormRegime w ∧ ¬ FormMet w ∧ w.performed = false

/-! ## 최고액: 민법 제428조의3, 특별법 제4조·제6조 -/

/-- 최고액이 서면으로 특정되었다. -/
def CapSpecified (w : World) : Prop := w.capStated = true ∨ w.capFixed

/-- 근보증인데 최고액을 서면으로 특정하지 않아 무효다(민법 제428조의3 제2항, 특별법 제6조 제2항). -/
def CapVoid (w : World) : Prop :=
  (CivilRegime w ∨ SpecialRegime w) ∧ w.openEnded ∧ ¬ CapSpecified w

/-! ## 보증기간: 특별법 제7조 -/

/-- 약정이 없을 때 간주되는 기간(년): 체결이면 3년(제1항), 갱신이면 처음 체결할 때의 기간(제2항).
제2항의 이 문언은 법률 제10186호(2010. 6. 25. 시행)의 것이다. -/
def presumedYears (w : World) : Nat := if w.renewed then w.firstYears else 3

/-- 보증기간의 말일. 햇수를 더한 `YYYYMMDD`가 첫날을 빼고 센 기간의 말일이다(민법 제157조·제160조). -/
def lastDay (w : World) : Date :=
  if w.periodAgreed then w.periodEnd else w.madeOn + 10000 * presumedYears w

/-- 갱신 약정이 없을 때의 기간을 이 규칙으로 정할 수 있는 계약이다. -/
def PeriodRuleApplies (w : World) : Prop :=
  SpecialRegime w ∧ (w.periodAgreed = true ∨ w.renewed = false ∨ reliefFrom ≤ w.madeOn)

/-- 청구된 주채무가 보증기간 안에 발생했다. -/
def WithinPeriod (w : World) : Prop :=
  PeriodRuleApplies w ∧ w.madeOn ≤ w.debtArose ∧ w.debtArose ≤ lastDay w

/-- 청구된 주채무가 보증기간이 끝난 뒤에 발생했다. -/
def AfterPeriod (w : World) : Prop := PeriodRuleApplies w ∧ lastDay w < w.debtArose

/-! ## 채권자의 통지의무: 특별법 제5조, 민법 제436조의2 -/

/-- 특별법 제5조 제1항부터 제3항까지의 의무를 위반했다. -/
def SpecialBreach (w : World) : Prop :=
  SpecialRegime w ∧
  (((3 ≤ w.arrearsMonths ∨ w.knewInability ∨ (w.bank = true ∧ 1 ≤ w.arrearsMonths)) ∧ w.notified = false) ∨
   (w.asked = true ∧ w.answered = false))

/-- 특별법 제5조 제4항에 따라 손해를 입은 한도에서 채무를 면한다.
법률 제10186호 부칙 제2조 제1항: 시행 전의 위반에는 적용하지 않는다. -/
def Relieved (w : World) : Prop :=
  SpecialBreach w ∧ reliefFrom ≤ w.breachOn ∧ w.loss

/-- 민법 제436조의2 제1항부터 제3항까지의 의무를 위반했다. -/
def CivilBreach (w : World) : Prop :=
  CivilRegime w ∧
  (w.creditInfoWithheld ∨ w.creditChangeWithheld ∨
   ((3 ≤ w.arrearsMonths ∨ w.knewInability) ∧ w.notified = false) ∨
   (w.asked = true ∧ w.answered = false))

/-- 법원이 보증채무를 감경하거나 면제할 수 있다(민법 제436조의2 제4항). 실제로 할지는 재량이다. -/
def MayReduce (w : World) : Prop := CivilBreach w ∧ w.loss

/-! ## 부종성: 민법 제430조 -/

/-- 보증인의 부담이 주채무보다 무거워 주채무의 한도로 줄어든다. -/
def Reduced (w : World) : Prop := w.principal < w.burden ∧ w.accessorinessExcluded = false

/-- 보증인이 지는 액. -/
def liability (w : World) : Won :=
  if w.principal < w.burden ∧ w.accessorinessExcluded = false then w.principal else w.burden

end VJK.Civil.Guarantee

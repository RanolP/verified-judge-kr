import VerifiedJudgeKr.Basic

/-!
# 국세기본법 제15조·제18조 (신의성실, 소급과세 금지, 비과세 관행)

설계 이유와 순환 판정 기준은 `docs/nts15/rules_notes.md`에 있다.

`World`는 원자 사실(날짜, 행위, 동기)과 평가적 판단(`Prop` 필드)을 나눈다.
요건은 원자 사실과 판단에서 규칙 술어로 정해진다.

**에이전트가 설계한 규칙이다. 사람 검토 전이다.**
-/

namespace VJK.NTS.GoodFaith

/-- 납세자가 신뢰의 근거로 내세운 과세관청의 행위(또는 그 비슷한 것). -/
inductive Act
  /-- 사업자등록증 교부·검열, 고유번호 부여, 면세사업자 신고의 수리 -/
  | bizRegistration
  /-- 사업활동의 일환임을 모르고 한 양도소득세 결정·부과 -/
  | unawareAssessment
  /-- 질의에 대한 회신 -/
  | reply
  /-- 예규·통칙·지침 -/
  | guidance
  /-- 공고·약속·안내 -/
  | announcement
  /-- 법령의 규정내용이나 행정규칙(서식 작성요령 등) 자체 -/
  | ruleText
  /-- 그동안 과세하지 않았다는 사실(단순 과세누락). 과세하지 않겠다는 뜻으로 볼 사정이 더 있으면 그 사정은 `other`로 적는다. -/
  | omission
  /-- 문제된 거래와 직접 관련이 없는 사례를 물은 추상적 질의에 대한 일반적인 법규해석의 회신.
      자기 거래를 구체적으로 물은 회신은 `reply`로 적는다. -/
  | generalReply
  | other
  deriving DecidableEq, Repr

/-- 그 자체로는 그 납세자에게 신뢰의 대상이 되는 공적 견해표명이 아닌 것(법리).
- 사업자등록증 교부·검열, 면세사업자 신고의 수리, 고유번호 부여: [법리 registration_not_statement]
  (98두2119, 2001두9370, 87누156, 91누6415, 고유번호는 2007두23255).
- 사업활동의 일환임을 모르고 한 양도소득세 결정: [법리 unaware_assessment] (94누4523, 99두5412).
- 법령의 규정내용과 행정규칙 자체: [법리 rule_text] (2001두403. 법령의 규정내용 부분은 88누8937).
- 단순한 과세누락: [법리 omission_not_intent]. 공적 견해의 묵시적 표시에는 단순한 과세누락과 다른 사정이 있어야 한다
  (95누10181, 97누11065).
- 추상적 질의에 대한 일반론적 회신: [법리 general_reply] (90누10384, 95누10181). -/
def Act.ministerial : Act → Bool
  | .bizRegistration => true
  | .unawareAssessment => true
  | .ruleText => true
  | .omission => true
  | .generalReply => true
  | _ => false

/-- 납세자가 그 행위를 한 동기. -/
inductive Motive
  | reliance
  /-- 견해표명과 상관없는 자기 사업상 필요 -/
  | ownNeed
  deriving DecidableEq, Repr

/-- 과세요건이 완성되는 시점을 정하는 과세 방식. -/
inductive TaxKind
  /-- 과세기간을 단위로 하는 조세 -/
  | period
  /-- 과세물건이 생길 때를 기준으로 하는 조세(양도, 증여 등) -/
  | event
  deriving DecidableEq, Repr

/-- 처분의 세목. -/
inductive Tax
  /-- 종합소득세 -/
  | income
  /-- 각 사업연도 소득에 대한 법인세 -/
  | corporate
  /-- 양도소득세 -/
  | transferGain
  /-- 토지 등 양도소득에 대한 특별부가세 -/
  | landSurtax
  /-- 증여세 -/
  | gift
  deriving DecidableEq, Repr

/-- 세목에서 과세 방식을 정한다.
- 법인세: 사업연도가 끝나는 때 과세요건이 완성되고 그때의 법에 따른다. [법리 period_end]
  (국세기본법 제21조 제1항 제1호, 95누13067, 2005두50).
- 종합소득세: 과세기간이 끝나는 때 과세요건이 완성되고 그때의 법령에 따른다. [법리 period_end_income]
  (국세기본법 제21조 제1항 제1호, 2000두8608).
- 양도소득세·특별부가세: 양도행위를 과세요건으로 하므로 양도시기를 기준으로 한다. [법리 transfer_event]
  (94누6871, 99두8268, 2001두11168). 국세기본법 제21조가 정한 납세의무 성립시기(과세기간 종료)는 이보다 늦다.
- 증여세: 증여에 의하여 재산을 취득하는 때. [법리 gift_event] (국세기본법 제21조 제1항 제3호). -/
def Tax.kind : Tax → TaxKind
  | .income => .period
  | .corporate => .period
  | .transferGain => .event
  | .landSurtax => .event
  | .gift => .event

/-- 바뀐 제척기간 규정을 부칙이 어느 것부터 적용하게 했는가. -/
inductive LimitationScope
  /-- 시행 뒤 부과할 수 있는 날(제척기간의 진행)이 시작되는 것부터 -/
  | startsAfter
  /-- 시행 때 제척기간이 진행 중인 것부터 -/
  | running
  /-- 시행 때 이미 제척기간이 지난 것에도 -/
  | expired
  deriving DecidableEq, Repr

/-- 바뀐(또는 적용이 다투어진) 규정의 성질. -/
inductive RuleKind
  /-- 과세요건·감면을 정하는 실체 규정 -/
  | substantive
  /-- 부과 제척기간 -/
  | limitationPeriod
  /-- 지가산정의 잘못을 바로잡은 개별공시지가(개별토지가격)의 경정. 경정이 적법한지는 따로 본다 -/
  | valuationCorrection
  /-- 과세관청 내부의 세법 해석기준·집행기준을 시달한 행정규칙(기본통칙) -/
  | internalGuidance
  deriving DecidableEq, Repr

/-- 비과세 관행의 근거로 내세운 사정. -/
inductive Ground
  /-- 과세하지 않았다는 사실(단순 과세누락). 불과세를 과세하지 않겠다는 뜻으로 볼 사정이 더 있으면
      그 사정은 `other`로 적는다. -/
  | nonTaxation
  | bizRegistration
  /-- 공적 견해표명(회신·예규) -/
  | statement
  | other
  deriving DecidableEq, Repr

/-- 납세자의 배신행위로 내세운 사정. -/
inductive Conduct
  /-- 자기의 종전 신고·장부·등기와 다른 주장을 쟁송에서 뒤늦게 함 -/
  | laterContest
  /-- 법령 규제를 피하려고 실질과 다른 등기를 함 -/
  | evasiveRegistration
  /-- 확정판결에 재심사유가 있어 재심의 소를 제기함 -/
  | retrialSuit
  /-- 세무조사를 받으며 종전 신고와 같은 내용(실질과 다른 내용)의 경위서를 냄 -/
  | investigationStatement
  | other
  deriving DecidableEq, Repr

structure World where
  -- 과세관청의 신의성실
  reliedActs : List Act
  /-- 그 행위가 문제된 과세에 관한 견해를 담고 있다(판단). -/
  expressesView : Act → Prop
  noFault : Prop
  actMotive : Option Motive
  statementDate : Option Date
  actDate : Option Date
  /-- 처분이 견해표명에 반하여 납세자의 이익을 해친다(판단). -/
  contraryDisposition : Prop
  /-- 견해표명 뒤 그 전제인 사정이 바뀌었고 납세자의 행위는 그 뒤다(판단). -/
  circumstancesChanged : Prop
  /-- 내세운 견해표명이 처분보다 뒤에 있었다(선후 사실). -/
  statementAfterDisposition : Bool
  -- 소급과세
  ruleKind : RuleKind
  /-- 처분의 세목 -/
  tax : Option Tax
  periodEnd : Option Date
  eventDate : Option Date
  /-- 적용한 규정이 효력을 갖기 시작한 날 -/
  effectiveFrom : Option Date
  /-- 적용한 규정이 폐지(삭제)된 날 -/
  repealedOn : Option Date := none
  /-- 바뀐 제척기간 규정의 적용 범위(부칙) -/
  limitationScope : Option LimitationScope := none
  -- 비과세 관행
  practiceGrounds : List Ground
  showsIntent : Ground → Prop
  acceptedBy : Ground → Prop
  longNonTaxation : Prop
  correctedBefore : Prop
  contraryToPractice : Prop
  -- 납세자의 신의성실
  contradictory : Prop
  betrayalGrounds : List Conduct
  severe : Conduct → Prop
  trustWorthProtecting : Prop
  -- 2027-01 규칙 추가의 필드(기본값은 모름)
  /-- 결손처분을 한 날 -/
  writeoffOn : Option Date := none
  /-- 결손처분 뒤에 새로 생긴 재산(소득)을 이유로 그 결손처분을 취소했는지 -/
  revokedForNewProperty : Option Bool := none

def World.base : World where
  reliedActs := []
  expressesView := fun _ => False
  noFault := False
  actMotive := none
  statementDate := none
  actDate := none
  contraryDisposition := False
  circumstancesChanged := False
  statementAfterDisposition := false
  ruleKind := .substantive
  tax := none
  periodEnd := none
  eventDate := none
  effectiveFrom := none
  practiceGrounds := []
  showsIntent := fun _ => False
  acceptedBy := fun _ => False
  longNonTaxation := False
  correctedBefore := False
  contraryToPractice := False
  contradictory := False
  betrayalGrounds := []
  severe := fun _ => False
  trustWorthProtecting := False

/-! ## 과세관청의 신의성실 -/

/-- 공적인 견해표명: 단순 사실행위가 아닌 행위가 문제된 견해를 담고 있다. -/
def PublicStatement (w : World) : Prop :=
  ∃ a ∈ w.reliedActs, a.ministerial = false ∧ w.expressesView a

/-- 견해표명(관행)을 신뢰하고 이에 따라 행위함.
과세관청의 신의칙: [법리 reliance_act] (98두2713, 87누156 등의 셋째 요건).
비과세 관행: [법리 reliance_practice]. 관행을 신뢰한 나머지 이로 인하여 행위나 계산을 하였어야 한다(94누3629, 97누18097). -/
def ActedInReliance (w : World) : Prop :=
  w.actMotive = some .reliance ∧
    ¬ (∃ a s : Date, w.actDate = some a ∧ w.statementDate = some s ∧ a < s)

/-- 신의성실 4요건. 사정변경이 있으면 종전 견해는 신뢰의 대상이 아니고,
    처분 뒤의 견해표명을 신뢰해 행위하고 처분이 그에 반할 수는 없다. -/
def AuthorityBreach (w : World) : Prop :=
  PublicStatement w ∧ w.noFault ∧ ActedInReliance w ∧ w.contraryDisposition ∧
    ¬ w.circumstancesChanged ∧ w.statementAfterDisposition = false

/-! ## 소급과세 금지 -/

/-- 과세요건 완성 시점. 과세 방식은 세목에서 정해진다(`Tax.kind`). -/
def completion (w : World) : Option Date :=
  match w.tax.map Tax.kind with
  | some .period => w.periodEnd
  | some .event => w.eventDate
  | none => none

/-- 규정의 효력이 생기기 전에 과세요건이 이미 완성되었다. -/
def CompletedBeforeEffect (w : World) : Prop :=
  ∃ c e : Date, completion w = some c ∧ w.effectiveFrom = some e ∧ c < e

/-- 소급과세: 실체 규정을 그 효력 발생 전에 완성한 과세요건사실에 적용.
- 효력 발생 전에 종결한 과세요건사실에 적용하는 것만 금지되고, 계속되어 온 사실이나 그 뒤에 생긴 과세요건사실에 적용하는 것은
  막지 않는다: [법리 not_retroactive] (국세기본법 제18조 제2항, 97누7493, 96누9423).
- 부과권의 제척기간 규정은 소급과세금지의 문제가 아니다: [법리 limitation_not_retro] (98두7060, 2000두406).
- 지가산정의 잘못을 바로잡아 경정된 지가를 적용하는 것은 소급과세가 아니다: [법리 correction_not_retro]
  (93누15588, 94누3582, 98두2669).
- 납세의무 성립 당시의 법규에 근거하면서 그 해석에 뒤의 기본통칙을 참작하는 것은 소급과세가 아니다: [법리 guidance_reference]
  (91누13670, 85누349). 과세관행에 어긋나는지는 `PracticeBreach`가 따로 본다. -/
def RetroBreach (w : World) : Prop :=
  w.ruleKind = .substantive ∧ CompletedBeforeEffect w

/-- 폐지된 규정의 적용: 규정이 폐지된 뒤에 완성된 과세요건사실에 그 규정을 적용함. 폐지되더라도 그 전에 이미 완성된 과세요건사실에는
별도의 규정이 없는 한 종전 법령이 계속 적용되므로 폐지 전에 완성된 것은 여기에 들지 않는다. [법리 repealed_rule]
(2012재두299, 2019두39635). 종전 사실에도 적용하지 않는다는 별도의 규정이 있는 경우는 이 술어가 다루지 않는다. -/
def RepealedRuleBreach (w : World) : Prop :=
  ∃ c r : Date, completion w = some c ∧ w.repealedOn = some r ∧ r ≤ c

/-- 제척기간 규정의 소급입법: 이미 제척기간이 지난 것에 늘어난 제척기간을 적용함. 헌법 제13조 제2항이 금하는 소급입법은 이미 과거에
완성된 사실·법률관계를 규율하는 진정소급입법만이다. [법리 expired_limitation] (98두7060, 2000두406). -/
def ExpiredLimitationBreach (w : World) : Prop :=
  w.ruleKind = .limitationPeriod ∧ w.limitationScope = some .expired

/-! ## 비과세 관행 -/

/-- 과세하지 않는다는 의사의 표시: 단순 과세누락([법리 omission_not_intent])이나 사업자등록 관련 행위
([법리 registration_not_statement])만으로는 안 된다. -/
def IntentShown (w : World) : Prop :=
  ∃ g ∈ w.practiceGrounds, g ≠ .nonTaxation ∧ g ≠ .bizRegistration ∧ w.showsIntent g

/-- 일반 납세자에게 받아들여짐: 견해표명이 있었다는 것만으로는 안 된다.
[법리 statement_not_practice] (91누13670, 2005두2858). -/
def GenerallyAccepted (w : World) : Prop :=
  ∃ g ∈ w.practiceGrounds, g ≠ .statement ∧ w.acceptedBy g

/-- 비과세 관행에 반하는 소급과세: 관행 성립, 신뢰에 따른 행위·계산, 시정 전, 관행에 반하는 처분. -/
def PracticeBreach (w : World) : Prop :=
  w.longNonTaxation ∧ IntentShown w ∧ GenerallyAccepted w ∧ ActedInReliance w ∧
    ¬ w.correctedBefore ∧ w.contraryToPractice

/-! ## 납세자의 신의성실 -/

/-- 그 자체로는 납세자의 신의칙 위반이 되지 않는 행위(법리).
- 뒤늦은 다툼: 종전 신고·장부 등과 다른 주장을 쟁송에서 뒤늦게 한다는 것만으로는 심한 배신행위가 아니다. [법리 later_contest]
  (92누12483, 97누4968, 98두17968). 등기원인을 실질과 달리한 것을 미리 알리지 않고 부과처분 뒤에 다툰 것도 같다.
  [법리 later_contest_deed] (95누18383 전원합의체 s19, 2003두3468).
- 법령상의 제한 등으로 실질과 다른 등기를 한 것: 그 뒤 소송에서 실질을 주장한다는 것만으로는 신의칙 위반이 아니다.
  [법리 mismatched_registration] (95누18383 전원합의체 다수의견 s18·s20, 2005두2087).
  농가나 자경의사를 적극적으로 가장해 관청의 증명까지 받은 경우는 신의칙 위반이라고 한 판결(89누8224)이 있고 명시적으로 폐기되지
  않았으므로 `other`로 적는다. 95누18383은 2010두23644 전원합의체가 "저촉되는 범위에서" 변경했으나, 바뀐 것은 매도인의 양도소득세
  과세대상 여부이고 신의칙 부분이 아니다.
- 재심사유가 있어 재심의 소를 제기한 것: 재판청구권의 정당한 행사다. [법리 retrial_suit] (2000두2952 s9).
- 세무조사 때 종전 신고와 같은 내용의 경위서를 낸 것: 그 사정을 보태어도 신의칙 위반이 아니다. [법리 investigation_statement]
  (2003두3468 s13. 다른 판결의 근거는 없다). -/
def Conduct.harmless : Conduct → Bool
  | .laterContest => true
  | .evasiveRegistration => true
  | .retrialSuit => true
  | .investigationStatement => true
  | .other => false

/-- 심한 배신행위: 그 자체로 해롭지 않은 행위(`Conduct.harmless`) 말고 심한 배신행위가 따로 있어야 한다. -/
def SeriousBetrayal (w : World) : Prop :=
  ∃ g ∈ w.betrayalGrounds, g.harmless = false ∧ w.severe g

/-- 납세자의 신의칙 위반: 모순 행태, 심한 배신행위, 보호가치 있는 신뢰. -/
def TaxpayerBreach (w : World) : Prop :=
  w.contradictory ∧ SeriousBetrayal w ∧ w.trustWorthProtecting

/-! ## 2027-01 규칙 추가 -/

/-- 결손처분의 위법한 취소: 국세기본법 개정(법률 제5189호, 1996. 12. 30. 시행) 뒤, 국세징수법 개정(법률 제6053호, 2000. 1. 1. 시행) 전에 한
결손처분은 구 국세징수법 제86조 제2항대로 처분 당시 다른 압류할 수 있는 재산이 있었던 것을 발견한 때에 한하여 취소할 수 있다.
그 뒤에 새로 생긴 재산을 이유로 한 취소는 이에 어긋난다. [법리 writeoff_revocation] (2003두12363, 2001두10066).
그런 취소가 불리하게 개정된 법을 소급해 적용한 것이라는 설명은 2001두10066 s11에 있다. 결손처분 사유가 없는데도 착오로 한 결손처분의
취소(94다8686)는 이유가 달라 여기에 들지 않는다. -/
def WriteoffRevocationBreach (w : World) : Prop :=
  (∃ d, w.writeoffOn = some d ∧ 19961230 ≤ d ∧ d < 20000101) ∧ w.revokedForNewProperty = some true

/-- 반례 시험: 다른 배신행위가 따로 있으면 위반이 설 수 있다. -/
example : TaxpayerBreach { World.base with
    contradictory := True, betrayalGrounds := [.evasiveRegistration, .other], severe := fun _ => True,
    trustWorthProtecting := True } :=
  ⟨trivial, ⟨.other, by simp, rfl, trivial⟩, trivial⟩
/-- 반례 시험: 개정법 시행 뒤의 결손처분에는 서지 않는다. -/
example : ¬ WriteoffRevocationBreach { World.base with writeoffOn := some 20000101, revokedForNewProperty := some true } := by
  rintro ⟨⟨d, h, _, hlt⟩, _⟩; simp at h; subst h; exact absurd hlt (by decide)
/-- 반례 시험: 새 재산이 이유라는 사실이 없으면 서지 않는다. -/
example : ¬ WriteoffRevocationBreach { World.base with writeoffOn := some 19980626 } := by
  rintro ⟨_, h⟩; simp [World.base] at h

/-! ## 법리를 정리로 -/

/-- 살핀 행위가 모두 단순 사실행위면 과세관청의 신의칙 위반이 아니다. -/
theorem no_authority_of_ministerial (w : World) (h : ∀ a ∈ w.reliedActs, a.ministerial = true) :
    ¬ AuthorityBreach w := by
  intro ⟨⟨a, ha, hm, _⟩, _⟩
  rw [h a ha] at hm
  cases hm

/-- 신뢰와 다른 동기로 한 행위면 신의칙 위반이 아니다. -/
theorem no_authority_of_ownNeed (w : World) (h : w.actMotive = some .ownNeed) :
    ¬ AuthorityBreach w := by
  intro ⟨_, _, ⟨hm, _⟩, _⟩
  rw [h] at hm
  cases hm

/-- 신뢰에 따른 행위가 아니면 비과세 관행 위반(소급과세)도 아니다. -/
theorem no_practice_of_ownNeed (w : World) (h : w.actMotive = some .ownNeed) :
    ¬ PracticeBreach w := by
  intro ⟨_, _, _, ⟨hm, _⟩, _⟩
  rw [h] at hm
  cases hm

/-- 견해표명이 처분보다 뒤면 신의칙 위반이 아니다. -/
theorem no_authority_of_later_statement (w : World) (h : w.statementAfterDisposition = true) :
    ¬ AuthorityBreach w := by
  intro ⟨_, _, _, _, _, hn⟩
  rw [h] at hn
  cases hn

/-- 살핀 사정이 과세누락·사업자등록 관련 행위뿐이면 비과세 의사가 표시된 것이 아니다. -/
theorem no_practice_of_omission (w : World)
    (h : ∀ g ∈ w.practiceGrounds, g = .nonTaxation ∨ g = .bizRegistration) :
    ¬ PracticeBreach w := by
  intro ⟨_, ⟨g, hg, h1, h2, _⟩, _⟩
  rcases h g hg with h3 | h3
  · exact h1 h3
  · exact h2 h3

/-- 살핀 사정이 견해표명뿐이면 일반 납세자에게 받아들여진 관행이 아니다. -/
theorem no_practice_of_statement_only (w : World)
    (h : ∀ g ∈ w.practiceGrounds, g = .statement) : ¬ PracticeBreach w := by
  intro ⟨_, _, ⟨g, hg, h1, _⟩, _⟩
  exact h1 (h g hg)

/-- 살핀 사정이 뒤늦게 다툰 것뿐이면 납세자의 신의칙 위반이 아니다. -/
theorem no_taxpayer_of_laterContest (w : World)
    (h : ∀ g ∈ w.betrayalGrounds, g = .laterContest) : ¬ TaxpayerBreach w := by
  intro ⟨_, ⟨g, hg, hh, _⟩, _⟩
  rw [h g hg] at hh
  cases hh

/-- 내세운 행위가 모두 그 자체로 해롭지 않은 것이면 신의칙 위반이 아니다. -/
theorem no_taxpayer_of_harmless (w : World) (h : ∀ g ∈ w.betrayalGrounds, g.harmless = true) :
    ¬ TaxpayerBreach w := by
  rintro ⟨_, ⟨g, hg, hh, _⟩, _⟩
  rw [h g hg] at hh
  cases hh

/-- 실체 규정이 아니면 소급과세 금지의 문제가 아니다. -/
theorem no_retro_of_kind (w : World) (h : w.ruleKind ≠ .substantive) : ¬ RetroBreach w :=
  fun ⟨hk, _⟩ => h hk

/-- 과세요건 완성일이 효력 발생일보다 앞서지 않으면 소급과세가 아니다. -/
theorem no_retro_of_dates (w : World) (c e : Date) (hc : completion w = some c)
    (he : w.effectiveFrom = some e) (hle : e ≤ c) : ¬ RetroBreach w := by
  intro ⟨_, c', e', hc', he', hlt⟩
  rw [hc] at hc'
  rw [he] at he'
  cases hc'
  cases he'
  exact absurd hlt (Nat.not_lt.mpr hle)

/-- 폐지되기 전에 과세요건이 완성되었으면 폐지된 규정을 적용한 것이 아니다. -/
theorem no_repealed_of_dates (w : World) (r : Date) (hr : w.repealedOn = some r)
    (h : ∀ c : Date, completion w = some c → c < r) : ¬ RepealedRuleBreach w := by
  rintro ⟨c, r', hc, hr', hle⟩
  rw [hr] at hr'
  cases hr'
  exact absurd hle (Nat.not_le.mpr (h c hc))

/-- 반례 시험: 폐지된 뒤에 양도한 것에 폐지된 규정을 적용하면 위반이 선다. -/
example : RepealedRuleBreach { World.base with
    tax := some .transferGain, eventDate := some 19900101, repealedOn := some 19890801 } :=
  ⟨19900101, 19890801, rfl, rfl, by decide⟩
/-- 반례 시험: 이미 지난 제척기간까지 늘리는 부칙이면 위반이 선다. -/
example : ExpiredLimitationBreach { World.base with ruleKind := .limitationPeriod, limitationScope := some .expired } :=
  ⟨rfl, rfl⟩

/-- 날짜를 다 몰라도 과세요건 완성이 효력 발생 뒤라는 선후가 인정되면 소급과세가 아니다. -/
theorem no_retro_of_order (w : World)
    (h : ∀ c e : Date, completion w = some c → w.effectiveFrom = some e → e ≤ c) :
    ¬ RetroBreach w :=
  fun ⟨_, c, e, hc, he, hlt⟩ => absurd hlt (Nat.not_lt.mpr (h c e hc he))

end VJK.NTS.GoodFaith

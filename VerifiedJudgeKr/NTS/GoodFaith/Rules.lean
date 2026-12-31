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
  | other
  deriving DecidableEq, Repr

/-- 그 자체로는 세법상 견해를 표명하는 행위가 아닌 것(법리). -/
def Act.ministerial : Act → Bool
  | .bizRegistration => true
  | .unawareAssessment => true
  | .ruleText => true
  | _ => false

/-- 납세자가 그 행위를 한 동기. -/
inductive Motive
  | reliance
  /-- 견해표명과 상관없는 자기 사업상 필요 -/
  | ownNeed
  deriving DecidableEq, Repr

/-- 납세의무 성립 시점을 정하는 과세 방식. -/
inductive TaxKind
  /-- 과세기간을 단위로 하는 조세 -/
  | period
  /-- 과세물건이 생길 때 성립하는 조세(양도, 증여 등) -/
  | event
  deriving DecidableEq, Repr

/-- 바뀐(또는 적용이 다투어진) 규정의 성질. -/
inductive RuleKind
  /-- 과세요건·감면을 정하는 실체 규정 -/
  | substantive
  /-- 부과 제척기간 -/
  | limitationPeriod
  /-- 개별공시지가(개별토지가격)의 경정 -/
  | valuationCorrection
  /-- 행정규칙(기본통칙 등)을 해석 자료로 참작 -/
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
  taxKind : Option TaxKind
  periodEnd : Option Date
  eventDate : Option Date
  /-- 적용한 규정이 효력을 갖기 시작한 날 -/
  effectiveFrom : Option Date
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
  taxKind := none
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

/-- 견해표명을 신뢰하고 이에 따라 행위함. -/
def ActedInReliance (w : World) : Prop :=
  w.actMotive = some .reliance ∧
    ¬ (∃ a s : Date, w.actDate = some a ∧ w.statementDate = some s ∧ a < s)

/-- 신의성실 4요건. 사정변경이 있으면 종전 견해는 신뢰의 대상이 아니고,
    처분 뒤의 견해표명을 신뢰해 행위하고 처분이 그에 반할 수는 없다. -/
def AuthorityBreach (w : World) : Prop :=
  PublicStatement w ∧ w.noFault ∧ ActedInReliance w ∧ w.contraryDisposition ∧
    ¬ w.circumstancesChanged ∧ w.statementAfterDisposition = false

/-! ## 소급과세 금지 -/

/-- 납세의무 성립(과세요건 완성) 시점. -/
def completion (w : World) : Option Date :=
  match w.taxKind with
  | some .period => w.periodEnd
  | some .event => w.eventDate
  | none => none

/-- 규정의 효력이 생기기 전에 과세요건이 이미 완성되었다. -/
def CompletedBeforeEffect (w : World) : Prop :=
  ∃ c e : Date, completion w = some c ∧ w.effectiveFrom = some e ∧ c < e

/-- 소급과세: 실체 규정을 그 효력 발생 전에 완성한 과세요건사실에 적용. -/
def RetroBreach (w : World) : Prop :=
  w.ruleKind = .substantive ∧ CompletedBeforeEffect w

/-! ## 비과세 관행 -/

/-- 과세하지 않는다는 의사의 표시: 단순 과세누락이나 사업자등록 관련 행위만으로는 안 된다. -/
def IntentShown (w : World) : Prop :=
  ∃ g ∈ w.practiceGrounds, g ≠ .nonTaxation ∧ g ≠ .bizRegistration ∧ w.showsIntent g

/-- 일반 납세자에게 받아들여짐: 견해표명이 있었다는 것만으로는 안 된다. -/
def GenerallyAccepted (w : World) : Prop :=
  ∃ g ∈ w.practiceGrounds, g ≠ .statement ∧ w.acceptedBy g

/-- 비과세 관행에 반하는 소급과세: 관행 성립, 신뢰에 따른 행위·계산, 시정 전, 관행에 반하는 처분. -/
def PracticeBreach (w : World) : Prop :=
  w.longNonTaxation ∧ IntentShown w ∧ GenerallyAccepted w ∧ ActedInReliance w ∧
    ¬ w.correctedBefore ∧ w.contraryToPractice

/-! ## 납세자의 신의성실 -/

/-- 심한 배신행위: 종전 행위와 다른 주장을 뒤늦게 한다는 것만으로는 안 된다. -/
def SeriousBetrayal (w : World) : Prop :=
  ∃ g ∈ w.betrayalGrounds, g ≠ .laterContest ∧ w.severe g

/-- 납세자의 신의칙 위반: 모순 행태, 심한 배신행위, 보호가치 있는 신뢰. -/
def TaxpayerBreach (w : World) : Prop :=
  w.contradictory ∧ SeriousBetrayal w ∧ w.trustWorthProtecting

/-! ## 2027-01 규칙 추가 -/

/-- 그 자체로는 납세자의 신의칙 위반이 되지 않는 행위(법리).
- 뒤늦은 다툼: `SeriousBetrayal`과 같다.
- 법령상의 제한 등으로 실질과 다른 등기를 한 것: 그 뒤 소송에서 실질을 주장해도 모순되는 행태라고 하기 어렵고, 등기원인만 믿은
  과세관청의 신뢰는 보호할 가치가 없다(95누18383 전원합의체 다수의견 s18·s20). 등기원인이 실질과 다른 경우만이다. 농가나 자경의사를
  적극적으로 가장해 관청의 증명까지 받은 경우는 신의칙 위반이라고 한 판결(89누8224)이 있고 명시적으로 폐기되지 않았으므로 `other`로 적는다.
- 재심사유가 있어 재심의 소를 제기한 것: 재판청구권의 정당한 행사다(2000두2952 s9). -/
def Conduct.harmless : Conduct → Bool
  | .laterContest => true
  | .evasiveRegistration => true
  | .retrialSuit => true
  | .other => false

/-- 납세자의 신의칙 위반(위 법리까지 넣은 것): 해롭지 않은 행위 말고 심한 배신행위가 따로 있어야 한다. -/
def TaxpayerBreachE (w : World) : Prop :=
  w.contradictory ∧ (∃ g ∈ w.betrayalGrounds, g.harmless = false ∧ w.severe g) ∧ w.trustWorthProtecting

/-- 결손처분의 취소와 불소급: 국세기본법 개정(법률 제5189호, 1996. 12. 30. 시행) 뒤, 국세징수법 제86조 제2항의 개정(법률 제6053호,
2000. 1. 1. 시행) 전에 한 결손처분은 구 규정대로 처분 당시 다른 압류할 수 있는 재산이 있었던 때에만 취소할 수 있다. 뒤에 새로
취득한 재산을 이유로 취소하는 것은 불리하게 개정된 법을 적용한 것이어서 조세법령 불소급의 원칙에 반한다
(2001두10066 s11. 구 규정의 사유가 있는 때에 한해 취소할 수 있다는 부분은 2003두12363도 같다). -/
def WriteoffRetroBreach (w : World) : Prop :=
  (∃ d, w.writeoffOn = some d ∧ 19961230 ≤ d ∧ d < 20000101) ∧ w.revokedForNewProperty = some true

/-- 넓힌 술어는 앞의 `TaxpayerBreach`보다 좁다(위반이 더 많이 서지 않는다). -/
theorem taxpayerBreach_of_E (w : World) (h : TaxpayerBreachE w) : TaxpayerBreach w := by
  obtain ⟨hc, ⟨g, hg, hh, hs⟩, ht⟩ := h
  refine ⟨hc, ⟨g, hg, ?_, hs⟩, ht⟩
  rintro rfl
  cases hh

/-- 내세운 행위가 모두 그 자체로 해롭지 않은 것이면 신의칙 위반이 아니다. -/
theorem no_taxpayerE_of_harmless (w : World) (h : ∀ g ∈ w.betrayalGrounds, g.harmless = true) :
    ¬ TaxpayerBreachE w := by
  rintro ⟨_, ⟨g, hg, hh, _⟩, _⟩
  rw [h g hg] at hh
  cases hh

/-- 반례 시험: 다른 배신행위가 따로 있으면 위반이 설 수 있다. -/
example : TaxpayerBreachE { World.base with
    contradictory := True, betrayalGrounds := [.evasiveRegistration, .other], severe := fun _ => True,
    trustWorthProtecting := True } :=
  ⟨trivial, ⟨.other, by simp, rfl, trivial⟩, trivial⟩
/-- 반례 시험: 개정법 시행 뒤의 결손처분에는 서지 않는다. -/
example : ¬ WriteoffRetroBreach { World.base with writeoffOn := some 20000101, revokedForNewProperty := some true } := by
  rintro ⟨⟨d, h, _, hlt⟩, _⟩; simp at h; subst h; exact absurd hlt (by decide)
/-- 반례 시험: 새 재산이 이유라는 사실이 없으면 서지 않는다. -/
example : ¬ WriteoffRetroBreach { World.base with writeoffOn := some 19980626 } := by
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
  intro ⟨_, ⟨g, hg, h1, _⟩, _⟩
  exact h1 (h g hg)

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

/-- 날짜를 다 몰라도 과세요건 완성이 효력 발생 뒤라는 선후가 인정되면 소급과세가 아니다. -/
theorem no_retro_of_order (w : World)
    (h : ∀ c e : Date, completion w = some c → w.effectiveFrom = some e → e ≤ c) :
    ¬ RetroBreach w :=
  fun ⟨_, c, e, hc, he, hlt⟩ => absurd hlt (Nat.not_lt.mpr (h c e hc he))

end VJK.NTS.GoodFaith

import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2019-06-13 선고 2016두50792 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-06-13_2016두50792.md` (sha256 `ee8716532a918488…`).
문장 대장: `docs/gift45/ledger/2016두50792.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2016Du50792

namespace I2

/-!
## 쟁점 2016두50792-2 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s24] 원문: "묵시적 명의신탁에 관한 법리를 오해한 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "2003년 증여분 증여세 부과처분에 적용되는 구 상증세법(2003. 12. 30. 법률 제7010호로 개정되기 전의 것) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 7010
  /-- [s38] 원문: "코리막스 주식의 명의개서일인 2003. 12. 31." -/
  f2 : w.regDate = some 20031231
  /-- [s12] 원문: "코리막스 주식 118,000주에 관하여" -/
  f3 : w.asset = .share
  /-- [s12] 원문: "각각 자신의 이름으로 명의개서를 마쳤다" -/
  f4 : w.record = .shareRegister
  /-- [s22] 원문: "소외 1과 원고 사이에 2000년, 2001년, 2003년, 2004년경 최소한 코리막스 주식의 명의신탁에 관한 묵시적 약정은 존재하였던 것으로 보인다" -/
  f5 : w.consent = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s38] 원문: "코리막스 주식을 명의신탁받아 명의개서를 마친 원고와 같은 경우" -/
  a1 : w.ownerDiffers
  /-- [s28] 원문: "조세회피와 상관없는 뚜렷한 목적이 있었다거나 그 명의신탁 당시나 장래에 회피할 조세가 없었다는 점에 관하여 증명이 부족하다" -/
  a2 : w.avoidance

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w ∧ ¬ Unilateral w ∧ ¬ NoAvoidance w := by
  refine ⟨?_, ?_, ?_⟩
  · have _ := hf.f2
    have _ := hf.f5
    refine Or.inl ⟨?_, ?_, ?_, ha.a1⟩
    · simp [Has, hf.f1]
    · simp [Target, hf.f3]
    · simp [Recorded, hf.f4]
  · simp [Unilateral, hf.f5]
  · intro h; rcases h with h | h
    · exact h.2 ha.a2
    · simp [Lacks, hf.f1] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7010
    regDate := some 20031231
    asset := .share
    record := .shareRegister
    ownerDiffers := True
    consent := some true
    avoidance := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2016두50792-3 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s29] 원문: "명의신탁 증여추정 또는 의제의 조세회피목적에 관한 법리를 오해한 잘못이 없다"

**미증명** (rule_gap): 법원은 조세회피 목적이 없었다는 점의 증명이 부족하다는 원심을 수긍했을 뿐(s28, s29) 목적이 있었다고 적극적으로 판단한 구절이 없어 w.avoidance를 전제로 받을 수 없다. 추정과 증명책임(제41조의2 제2항, 제45조의2 제2항)은 Rules.lean에 명제로 옮겨져 있지 않아 ¬ NoAvoidance w를 끌어낼 수 없다. 본문 요건과 단서가 있는 버전이라는 점만 부분 증명했다. (2026-12-25: 증명 부족 판단을 추정·증명책임에 따라 w.avoidance로 받기로 규칙 설명을 바꿨다. 이 쟁점은 그 방식으로 다시 옮길 후보이며 아직 옮기지 않았다.)
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "2003년 증여분 증여세 부과처분에 적용되는 구 상증세법(2003. 12. 30. 법률 제7010호로 개정되기 전의 것) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 7010
  /-- [s38] 원문: "코리막스 주식의 명의개서일인 2003. 12. 31." -/
  f2 : w.regDate = some 20031231
  /-- [s12] 원문: "코리막스 주식 118,000주에 관하여" -/
  f3 : w.asset = .share
  /-- [s12] 원문: "각각 자신의 이름으로 명의개서를 마쳤다" -/
  f4 : w.record = .shareRegister

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "각각 새로운 명의신탁에 해당하는 이 사건 각 명의신탁" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w ∧ Has w 4283 19910101 := by
  have _ := hf.f2
  refine ⟨?_, ?_⟩
  · refine Or.inl ⟨?_, ?_, ?_, ha.a1⟩
    · simp [Has, hf.f1]
    · simp [Target, hf.f3]
    · simp [Recorded, hf.f4]
  · simp [Has, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7010
    regDate := some 20031231
    asset := .share
    record := .shareRegister
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I5

/-!
## 쟁점 2016두50792-5 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s36] 원문: "이중과세에 관한 법리를 오해한 잘못이 없다"

**미증명** (rule_gap): 쟁점은 원고가 소외 13 등에게 다시 명의신탁했다는 이유로 부과된 증여세와 2003년 증여분 부과처분 사이의 이중과세 여부다(s35, s36). 서로 다른 명의수탁자에 대한 부과처분 사이의 이중과세 법리는 Rules.lean에 없다(Repeated는 같은 명의신탁재산에서 나온 재산에 관한 것이다). 2003. 12. 31. 명의개서분의 본문 요건만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "2003년 증여분 증여세 부과처분에 적용되는 구 상증세법(2003. 12. 30. 법률 제7010호로 개정되기 전의 것) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 7010
  /-- [s38] 원문: "코리막스 주식의 명의개서일인 2003. 12. 31." -/
  f2 : w.regDate = some 20031231
  /-- [s12] 원문: "코리막스 주식 118,000주에 관하여" -/
  f3 : w.asset = .share
  /-- [s12] 원문: "각각 자신의 이름으로 명의개서를 마쳤다" -/
  f4 : w.record = .shareRegister

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s38] 원문: "코리막스 주식을 명의신탁받아 명의개서를 마친 원고와 같은 경우" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : NameLent w := by
  have _ := hf.f2
  refine ⟨?_, ?_, ?_, ha.a1⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f3]
  · simp [Recorded, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7010
    regDate := some 20031231
    asset := .share
    record := .shareRegister
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I5

end VJK.Gift.NomineeTrust.Cases.C2016Du50792

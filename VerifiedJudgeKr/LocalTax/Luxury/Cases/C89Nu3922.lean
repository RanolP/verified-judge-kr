import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1990-01-25 선고 89누3922 (재산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-01-25_89누3922.md` (sha256 `998e1a095e67675c…`).
문장 대장: `docs/lux13/ledger/89누3922.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C89Nu3922

namespace I1

/-!
## 쟁점 89누3922-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s18] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 되고"

이 판결이 스스로 세운 법리로 증명함: venue_substance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "같은법시행령(1989.8.24. 대통령령 제12783호로 개정되기 전의 것) 제142조 제1항 제2호 (4)목" -/
  f1 : w.decreeBefore = some 12783
  /-- [m3] 원문: "같은법시행규칙 (1989.11.13. 내무부령 제499호로 폐지되기 전의 것) 제78조의4 제1항 제8호" -/
  f2 : w.ruleBefore = some 499
  /-- [s11] 원문: "지방세법(1986.12.31. 법률 제3878호로 개정되기 전의 것) 제188조 제1항 제2호 (2)목" -/
  f3 : w.lawBefore = some 3878
  /-- [s9] 원문: "각기 식품위생법상의 무도유흥음식점 영업허가를 받아 무도유흥음식점 영업을 하여 오다가" -/
  f4 : w.venue = .danceBar
  /-- [s16] 원문: "소정의 중과세율을 적용한 재산세를 부과하여야 한다" -/
  f5 : w.tax = .property
  /-- [s14] 원문: "소정의 고급오락장용건축물이라고 보아야 할 것이므로" -/
  f6 : w.ground = .entertainment
  /-- [s14] 원문: "위 각 무도유흥음식점 영업장소인 건축물과 그 건물에 부속된 토지에 대하여는" -/
  f7 : w.object = .building

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "그 건물의 사실상의 현황이 무도유흥음식점 영업장으로서의 실체를 구비하고 있는 것으로서" -/
  a1 : w.inSubstance

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Heavy w := by
  refine heavy_venue_intro w hf.f6 (Or.inr (Or.inl (.danceOld ⟨?_, ?_⟩ (Or.inl hf.f4)))) (Or.inr ha.a1) (Or.inl ?_) (Or.inr (Or.inl ?_))
  · simp [DecreeV, inForce, hf.f1]
  · simp [RuleV, inForce, hf.f2]
  · simp [hf.f7]
  · simp [hf.f7]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 12783
    ruleBefore := some 499
    lawBefore := some 3878
    venue := .danceBar
    tax := .property
    inSubstance := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 89누3922-2 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s23] 원문: "원심의 이와 같은 판단은 정당한 것으로 수긍이 되고, 원심판결에 세액을 잘못 산출한 위법이 있다고 볼 수 없으므로"

이 판결이 스스로 세운 법리로 증명함: venue_substance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "같은법시행령(1989.8.24. 대통령령 제12783호로 개정되기 전의 것) 제142조 제1항 제2호 (4)목" -/
  f1 : w.decreeBefore = some 12783
  /-- [m3] 원문: "같은법시행규칙 (1989.11.13. 내무부령 제499호로 폐지되기 전의 것) 제78조의4 제1항 제8호" -/
  f2 : w.ruleBefore = some 499
  /-- [s11] 원문: "지방세법(1986.12.31. 법률 제3878호로 개정되기 전의 것) 제188조 제1항 제2호 (2)목" -/
  f3 : w.lawBefore = some 3878
  /-- [s9] 원문: "각기 식품위생법상의 무도유흥음식점 영업허가를 받아 무도유흥음식점 영업을 하여 오다가" -/
  f4 : w.venue = .danceBar
  /-- [s23] 원문: "재산세의 세액을 산출하였는 바" -/
  f5 : w.tax = .property
  /-- [s23] 원문: "고급오락장용 건축물의 면적을 1327.79평방미터로 보고" -/
  f6 : w.ground = .entertainment
  /-- [s23] 원문: "그 건축물에 부속된 토지 862.8 평방미터중" -/
  f7 : w.object = .land

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "그 건물의 사실상의 현황이 무도유흥음식점 영업장으로서의 실체를 구비하고 있는 것으로서" -/
  a1 : w.inSubstance
  /-- [s23] 원문: "이것만을 고급오락장용 건축물에 부속된 토지로 보아 재산세의 세액을 산출하였는 바, 관계증거와 기록에 의하면 원심의 이와 같은 판단은 정당한 것으로 수긍이 되고" -/
  a2 : w.attachedLand

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Heavy w := by
  refine heavy_venue_intro w hf.f6 (Or.inr (Or.inl (.danceOld ⟨?_, ?_⟩ (Or.inl hf.f4)))) (Or.inr ha.a1) (Or.inr ha.a2) (Or.inr (Or.inr (Or.inl ?_)))
  · simp [DecreeV, inForce, hf.f1]
  · simp [RuleV, inForce, hf.f2]
  · simp [LawV, inForce, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 12783
    ruleBefore := some 499
    lawBefore := some 3878
    venue := .danceBar
    tax := .property
    object := .land
    inSubstance := True
    attachedLand := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Luxury.Cases.C89Nu3922

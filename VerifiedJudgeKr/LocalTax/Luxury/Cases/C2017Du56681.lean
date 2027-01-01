import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 2017-11-29 선고 2017두56681 (취득세부과처분취소등청구의소)

원문: precedent-kr `세무/대법원/대법원_2017-11-29_2017두56681.md` (sha256 `125ad804a8d25aec…`).
문장 대장: `docs/lux13/ledger/2017두56681.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C2017Du56681

namespace I1

/-!
## 쟁점 2017두56681-1 — 검증용(사후 검증)

법원의 결론: 중과하지 않는다
[s23] 원문: "이 사건 부동산의 취득에 대하여는 고급오락장 취득에 따른 취득세 중과세율을 적용할 수 없는 정당한 사유가 있다고 봄이 타당하다"

이 판결이 스스로 세운 법리로 증명함: venue_obstacle
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2016. 12. 27. 법률 제14475호로 개정되기 전의 것) 제13조 제5항 제4호" -/
  f1 : w.lawBefore = some 14475
  /-- [s20] 원문: "중과세율을 적용한 취득세와 재산세 등을 부과하는 이 사건 각 처분을 하였다" -/
  f2 : w.tax = .acquisition
  /-- [s20] 원문: "원고가 고급오락장인 이 사건 부동산을 취득한 날부터 30일 이내에 고급오락장이 아닌 다른 용도로 사용하거나 이를 위한 용도변경공사를 착공하지 않았고" -/
  f3 : w.ground = .entertainment
  /-- [s14] 원문: "2016. 4. 19. 매각대금을 완납하고 이 사건 부동산을 취득하였으며" -/
  f4 : w.date = some 20160419

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "원고가 무도유흥주점으로 사용되던 이 사건 부동산을 제2종 근린생활시설 등으로 사용할 목적으로 취득하였고, 취득 후 이 사건 부동산에 관한 용도변경공사 도급계약을 체결하고" -/
  a1 : w.promptOtherUse
  /-- [s23] 원문: "용도변경공사를 착공하지 못한 데에는 원고에게 책임지울 수 없는 장애가 있었다고 할 것이고" -/
  a2 : w.blockedByObstacle
  /-- [s23] 원문: "그러한 장애가 해소되자마자 곧바로 용도변경공사를 착공하려고 한 이상" -/
  a3 : w.startOnRemoval

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excepted w := by
  exact .venueObstacle hf.f3 hf.f2 (by simp [LawV, inForce, hf.f1]) ha.a1 ha.a2 ha.a3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 14475
    date := some 20160419
    promptOtherUse := True
    blockedByObstacle := True
    startOnRemoval := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017두56681-2 — 검증용(사후 검증)

법원의 결론: 중과하지 않는다
[s24] 원문: "고급오락장용 부동산의 보유에 따른 재산세 중과세율 역시 적용할 수 없다고 봄이 타당하다"

이 판결이 스스로 세운 법리로 증명함: venue_obstacle
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2016. 12. 27. 법률 제14475호로 개정되기 전의 것) 제13조 제5항 제4호" -/
  f1 : w.lawBefore = some 14475
  /-- [s20] 원문: "중과세율을 적용한 취득세와 재산세 등을 부과하는 이 사건 각 처분을 하였다" -/
  f2 : w.tax = .property
  /-- [s20] 원문: "원고가 고급오락장인 이 사건 부동산을 취득한 날부터 30일 이내에 고급오락장이 아닌 다른 용도로 사용하거나 이를 위한 용도변경공사를 착공하지 않았고" -/
  f3 : w.ground = .entertainment
  /-- [s20] 원문: "재산세 과세기준일인 2016. 6. 1." -/
  f4 : w.date = some 20160601
  /-- [s19] 원문: "2016. 11. 22. 이 사건 부동산에 관하여 위 부동산인도명령 결정에 따른 인도집행을 완료하였고" -/
  f5 : w.occupiedUntil = some 20161122

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "원고가 무도유흥주점으로 사용되던 이 사건 부동산을 제2종 근린생활시설 등으로 사용할 목적으로 취득하였고, 취득 후 이 사건 부동산에 관한 용도변경공사 도급계약을 체결하고" -/
  a1 : w.promptOtherUse
  /-- [s23] 원문: "용도변경공사를 착공하지 못한 데에는 원고에게 책임지울 수 없는 장애가 있었다고 할 것이고" -/
  a2 : w.blockedByObstacle
  /-- [s23] 원문: "그러한 장애가 해소되자마자 곧바로 용도변경공사를 착공하려고 한 이상" -/
  a3 : w.startOnRemoval
  /-- [s24] 원문: "그러한 장애사유가 없었다면 재산세 과세기준일에 용도변경공사가 이루어졌을 것으로 보이는 특별한 사정이 존재하므로" -/
  a4 : w.wouldHaveConverted

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excepted w := by
  exact .venueObstacleProperty hf.f3 hf.f2 (by simp [LawV, inForce, hf.f1]) ha.a1 ha.a2 ha.a3 (Or.inr ⟨_, _, hf.f4, hf.f5, by decide⟩) ha.a4

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 14475
    tax := .property
    date := some 20160601
    promptOtherUse := True
    blockedByObstacle := True
    startOnRemoval := True
    wouldHaveConverted := True
    occupiedUntil := some 20161122 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Luxury.Cases.C2017Du56681

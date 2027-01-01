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

이 판결이 스스로 세운 법리로 증명함: closed_kept
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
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
  /-- [s9] 원문: "무도장등 기본시설을 철거하지 아니하고 그대로 존치하여 둔채" -/
  f8 : w.facilitiesKept = true
  /-- [s9] 원문: "기존의 영업허가를 유지하여 재개발이 완료된 후 신축되는 건물에 영업허가를 활용할 목적으로, 무도장등 기본시설을 철거하지 아니하고 그대로 존치하여 둔채 약 6개월마다 휴업신고를 계속하여 온 사실" -/
  f9 : w.closureReported = true

theorem holding (w : World) (hf : Findings w) : Heavy w := by
  refine heavy_venue_intro w hf.f6 (Or.inr (Or.inl (.danceOld ⟨?_, ?_⟩ (Or.inl hf.f4)))) (Or.inr (Or.inl ⟨hf.f8, hf.f9⟩)) (Or.inl ?_) (Or.inr (Or.inl ?_))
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
    facilitiesKept := true
    closureReported := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 89누3922-2 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s23] 원문: "원심의 이와 같은 판단은 정당한 것으로 수긍이 되고, 원심판결에 세액을 잘못 산출한 위법이 있다고 볼 수 없으므로"

이 판결이 스스로 세운 법리로 증명함: closed_kept
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (14개) -/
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
  /-- [s9] 원문: "무도장등 기본시설을 철거하지 아니하고 그대로 존치하여 둔채" -/
  f8 : w.facilitiesKept = true
  /-- [s9] 원문: "기존의 영업허가를 유지하여 재개발이 완료된 후 신축되는 건물에 영업허가를 활용할 목적으로, 무도장등 기본시설을 철거하지 아니하고 그대로 존치하여 둔채 약 6개월마다 휴업신고를 계속하여 온 사실" -/
  f9 : w.closureReported = true
  /-- [s9] 원문: "서울 종로구 서린동 115의 1 및 112 양 지상건물" -/
  f10 : w.siteOfBuilding = true
  /-- [s23] 원문: "그 건축물에 부속된 토지 862.8 평방미터" -/
  f11 : w.siteArea = some (.m2 8628000)
  /-- [s23] 원문: "그 건축물의 연면적을 4361.39평방미터로" -/
  f12 : w.buildingTotal = some (.m2 43613900)
  /-- [s23] 원문: "고급오락장용 건축물의 면적을 1327.79평방미터로" -/
  f13 : w.venueBuilding = some (.m2 13277900)
  /-- [s23] 원문: "비율에 해당하는 토지를 262.67평방미터" -/
  f14 : w.taxedSite = some (.m2 2626700)

theorem holding (w : World) (hf : Findings w) : (Heavy w ∧ SiteShare w) := by
  refine ⟨?_, _, _, _, _, hf.f11, hf.f12, hf.f13, hf.f14, by decide, by decide⟩
  refine heavy_venue_intro w hf.f6 (Or.inr (Or.inl (.danceOld ⟨?_, ?_⟩ (Or.inl hf.f4)))) (Or.inr (Or.inl ⟨hf.f8, hf.f9⟩)) (Or.inr (Or.inl hf.f10)) (Or.inr (Or.inr (Or.inl ?_)))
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
    facilitiesKept := true
    closureReported := true
    siteOfBuilding := true
    siteArea := some (.m2 8628000)
    buildingTotal := some (.m2 43613900)
    venueBuilding := some (.m2 13277900)
    taxedSite := some (.m2 2626700) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Luxury.Cases.C89Nu3922

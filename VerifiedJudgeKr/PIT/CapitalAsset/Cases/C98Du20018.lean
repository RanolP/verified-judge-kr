import VerifiedJudgeKr.PIT.CapitalAsset.Rules

/-!
# 대법원 2000-01-21 선고 98두20018 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-01-21_98두20018.md` (sha256 `4e628fa65f5a8866…`).
문장 대장: `docs/pit94/ledger/98두20018.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.CapitalAsset.Cases.C98Du20018

namespace I3

/-!
## 쟁점 98두20018-3 — 보정용

법원의 결론: 과세대상 자산의 양도로 과세한 것이 적법하다
[s14] 원문: "모두 양도소득세 과세대상 자산가액에 포함되고"

이 판결이 스스로 세운 법리로 증명함: under_construction
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "1993. 9. 17. 이 사건 부동산에 관하여 의료법인 앞으로 소유권이전등기를 경료한 사실" -/
  f1 : w.transferDate = some 19930917
  /-- [s12] 원문: "토지와 건물의 가액은 8,075,797,908원(건물 부속설비 169,268,088원 및 건설가계정 241,543,820원 포함)" -/
  f2 : w.fixtureIncluded = true
  /-- [s14] 원문: "건설가계정은 신축중이던 건물의 가액 상당" -/
  f3 : w.constructionInProgress = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "건물 부속설비는 건물의 일부를 이루는 것" -/
  a1 : w.fixtureIsPartOfBuilding
  /-- [s14] 원문: "그 공정이 사회관념상 건물이라고 볼 수 있는 단계에 미치지 못하여" -/
  a2 : ¬ w.reachedBuildingStage

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : AccessoriesTaxable w := by
  exact ⟨Or.inl ⟨19930917, hf.f1, by decide⟩, ⟨hf.f2, ha.a1⟩, hf.f3, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19930917
    fixtureIncluded := true
    constructionInProgress := true
    fixtureIsPartOfBuilding := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.CapitalAsset.Cases.C98Du20018

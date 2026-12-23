import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2010-09-30 선고 2010두8423 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-09-30_2010두8423.md` (sha256 `01df5bdff6d340b1…`).
문장 대장: `docs/pit104/ledger/2010두8423.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2010Du8423

namespace I2

/-!
## 쟁점 2010두8423-2 — 보정용

법원의 결론: 처분이 적용한 세율 구분의 요건을 갖췄다(적법)
[s45] 원문: "원심의 위와 같은 잘못이 판결 결과에 영향을 미치지는 아니하였다"

**미증명** (no_facts): 판결문에 양도일이 없다. 비사업용 토지 규정의 시행(2006. 1. 1. 이후 양도분, Since w 20060101)은 양도일이 있어야 성립하는데, 판결문은 이 사건 농지를 언제 양도했는지 적지 않는다. 나머지 요건(토지이고, 시행령 제168조의6의 기간 동안 자경하지 않은 농지)은 부분 증명하였다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s42] 원문: "구 소득세법 제104조의3 제1항 제1호 (가)목에 따라 이 사건 중과된 양도소득세를 납부할 의무가 있다고 보았다" -/
  f1 : w.applied = .nonBusinessLand
  /-- [s45] 원문: "원고가 이 사건 농지에서" -/
  f2 : w.landUse = .farmland
  /-- [s45] 원문: "원고가 이 사건 농지에서" -/
  f3 : w.asset = .realEstate

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s45] 원문: "소득세법 시행령 제168조의6에서 규정하는 기간 동안 원고가 이 사건 농지에서 농작물 경작 또는 다년생 식물 재배에 상시 종사하거나 농작업의 1/2 이상을 자기의 노동력으로 경작 또는 재배하지 않은 사실을 알 수 있으므로" -/
  a1 : w.itemPeriod

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.asset = .realEstate ∧ (FarmAbsentee w ∨ w.itemPeriod) := by
  exact ⟨hf.f3, Or.inr ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applied := .nonBusinessLand
    landUse := .farmland
    asset := .realEstate
    itemPeriod := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Rate.Cases.C2010Du8423

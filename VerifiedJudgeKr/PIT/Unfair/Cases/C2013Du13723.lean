import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2013-12-12 선고 2013두13723 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-12-12_2013두13723.md` (sha256 `e9eb061316a05149…`).
문장 대장: `docs/pit101/ledger/2013두13723.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C2013Du13723

namespace I1

/-!
## 쟁점 2013두13723-1 — 보정용

법원의 결론: 처분이 위법하다(부인 요건 불충족 또는 시가 산정 위법)
[s16] 원문: "원심의 이러한 사실인정 및 판단은 정당"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "제101조 제1항" -/
  f1 : w.basis = .art101
  /-- [s13] 원문: "주당 7,500원에 양도" -/
  f2 : w.deal = .sale
  /-- [s13] 원문: "주당 7,500원" -/
  f3 : w.price = 7500
  /-- [s13] 원문: "비상장법인인 소외 3 회사 주식" -/
  f4 : w.asset = .unlistedShare
  /-- [s13] 원문: "피고는 상증세법의 보충적 평가방법에 따라" -/
  f5 : w.usedMethod = some .supplementary
  /-- [s14] 원문: "양도 직전 매매사례가액(소외 3 회사 주식 20,000원" -/
  f6 : w.comparables = [20000]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "객관적인 교환가치를 적정하게 반영한 시가에 해당" -/
  a1 : w.comparableFit 20000

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ValuationDefective w := by
  exact Or.inr (Or.inr ⟨hf.f5, 20000, by simp [hf.f6], ha.a1⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art101
    deal := .sale
    price := 7500
    asset := .unlistedShare
    usedMethod := some .supplementary
    comparables := [20000] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C2013Du13723

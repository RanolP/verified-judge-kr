import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2011-02-10 선고 2008두2330 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-02-10_2008두2330.md` (sha256 `66e7407958d83415…`).
문장 대장: `docs/cit41/ledger/2008두2330.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2008Du2330

namespace I1

/-!
## 쟁점 2008두2330-1 — 보정용

법원의 결론: 과세처분(처분이 쓴 취득가액·익금 산정)이 적법하다
[s16] 원문: "손금에 산입할 수 없다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: swap_not_disposal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "흡수합병됨에 따라 위 소외 1 주식회사 주식에 갈음하여 소외 2 주식회사의 주식" -/
  f1 : w.replacedByMerger = true

theorem holding (w : World) (hf : Findings w) : ¬ LossRealized w := by
  intro h
  rw [LossRealized, hf.f1] at h
  cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    replacedByMerger := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.AssetCost.Cases.C2008Du2330

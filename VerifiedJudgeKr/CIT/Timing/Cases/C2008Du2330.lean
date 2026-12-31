import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2011-02-10 선고 2008두2330 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-02-10_2008두2330.md` (sha256 `66e7407958d83415…`).
문장 대장: `docs/cit40/ledger/2008두2330.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2008Du2330

namespace I1

/-!
## 쟁점 2008두2330-1 — 보정용

법원의 결론: 처분(귀속 판단)이 적법하다
[s16] 원문: "손금에 산입할 수 없다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: mergerSwap
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1998. 12. 31. 소외 1 주식회사가 소외 2 주식회사에 흡수합병됨에 따라 위 소외 1 주식회사 주식에 갈음하여 소외 2 주식회사의 주식 301,293주" -/
  f1 : w.mergerSwapOn = some 19981231
  /-- [s9] 원문: "주식 2,850,191주를 19,748,517,600원에 취득" -/
  f2 : w.swapOldCost = some 19748517600
  /-- [s9] 원문: "소외 2 주식회사의 주식 301,293주" -/
  f3 : w.swapShares = some 301293
  /-- [s10] 원문: "소외 2 주식회사 주식의 최종시세가액은 주당 5,980원" -/
  f4 : w.swapPrice = some 5980

theorem holding (w : World) (hf : Findings w) : Outside w := by
  exact Or.inr (.mergerSwap _ _ _ _ hf.f1 (by decide) hf.f2 hf.f3 hf.f4 (by decide))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    mergerSwapOn := some 19981231
    swapOldCost := some 19748517600
    swapShares := some 301293
    swapPrice := some 5980 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C2008Du2330

import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1993-05-14 선고 92누18306 (현역병입영처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1993-05-14_92누18306.md` (sha256 `debdac0a0046f36a…`).
문장 대장: `docs/mil88/ledger/92누18306.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C92Nu18306

namespace I1

/-!
## 쟁점 92누18306-1 — 보정용

법원의 결론: 처분이 위법하다
[s10] 원문: "이 사건 특례보충역 편입취소처분과 현역병입영처분이 위법하다고 한 원심의 판단은 옳고"

이 판결이 스스로 세운 법리로 증명함: union
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "해당 전문분야에 종사하지 아니하는 자에 해당하는 것으로 보아 원고에 대하여 1992.1.20. 특례보충역 편입처분을 취소하고" -/
  f1 : w.basis = some .outOfField
  /-- [s8] 원문: "단체협약에 따라 1992.1.6.부터 선반작업을 하지 아니하고 노동조합 전임자(專任者)로 근무하고 있었는데" -/
  f2 : w.unionOfficer = some true
  /-- [s8] 원문: "원고에 대하여 1992.1.20. 특례보충역 편입처분을 취소하고" -/
  f3 : w.disposedOn = some 19920120

theorem holding (w : World) (hf : Findings w) : ¬ CancelLawful w := by
  refine not_lawful_of_basis w ?_
  simp [BasisMet, OutOfFieldGround, UnionExempt, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .outOfField
    unionOfficer := some true
    disposedOn := some 19920120 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C92Nu18306

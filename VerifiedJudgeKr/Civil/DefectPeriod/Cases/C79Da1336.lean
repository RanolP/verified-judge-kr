import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대법원 1979-11-13 선고 79다1336 (도급금)

원문: precedent-kr `민사/대법원/대법원_1979-11-13_79다1336.md` (sha256 `3904be7a0de07250…`).
문장 대장: `docs/sale573/ledger/79다1336.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C79Da1336

namespace I1

/-!
## 쟁점 79다1336-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s12] 원문: "원심이 피고법인의 원고에 대한 그 판시 이 사건 건물하자보수에 가름하는 손해배상청구권의 제척기간을 10년으로 본 조처"

이 판결이 스스로 세운 법리로 증명함: concrete
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고법인의 원고에 대한 그 판시 이 사건 건물하자보수에 가름하는 손해배상청구권" -/
  f1 : w.basis = some .work
  /-- [s12] 원문: "이 사건 학교 교사건물은" -/
  f2 : w.workKind = some .structure_
  /-- [s12] 원문: "이 사건 학교 교사건물은 철근콘크리트조등 건물로서" -/
  f3 : w.material = some .concrete

theorem holding (w : World) (hf : Findings w) : AtLeast w 120 ∧ AtMost w 120 := by
  exact ⟨atLeast120_of_durable w hf.f1 hf.f2 (Or.inl ⟨.concrete, hf.f3, by simp⟩), Or.inr (Or.inr ⟨hf.f1, Or.inr ⟨hf.f2, Or.inl (Nat.le_refl _)⟩⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .work
    workKind := some .structure_
    material := some .concrete }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C79Da1336

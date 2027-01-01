import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2020-04-09 선고 2018다238865 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2020-04-09_2018다238865.md` (sha256 `090840ba5e6aa220…`).
문장 대장: `docs/tort766/ledger/2018다238865.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2018Da238865

namespace I3

/-!
## 쟁점 2018다238865-3 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s33] 원문: "원고들의 손해배상청구권에 대해서는 민법 제766조 제2항이나 구 예산회계법 제96조 제2항이 적용되지 않는다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "국가배상청구에 해당한다" -/
  f1 : w.basis = .tort
  /-- [s32] 원문: "국가배상청구에 해당한다" -/
  f2 : w.debtor = .state

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s32] 원문: "원고들의 이 사건 손해배상청구는 과거사정리법 제2조 제1항 제4호에서 말하는 중대한 인권침해사건·조작의혹사건에서 공무원의 위법한 직무집행으로 입은 재산상 손해에 대한 국가배상청구에 해당한다" -/
  a1 : w.pastHistory34
  /-- [s33] 원문: "이 사건 위헌결정의 효력에 따라 원고들의 손해배상청구권에 대해서는" -/
  a2 : w.unconstApplies

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : LongExcluded w := by
  exact ⟨Or.inl ha.a1, Or.inr (Or.inr ha.a2)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    pastHistory34 := True
    unconstApplies := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.TortLimitation.Cases.C2018Da238865

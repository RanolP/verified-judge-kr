import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2022-09-29 선고 2018다224408 (손해배상(국))

원문: precedent-kr `민사/대법원/대법원_2022-09-29_2018다224408.md` (sha256 `04ed7bf1694dcf60…`).
문장 대장: `docs/tort766/ledger/2018다224408.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2018Da224408

namespace I4

/-!
## 쟁점 2018다224408-4 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s36] 원문: "원고들의 손해배상청구권에 대해서는 장기소멸시효가 적용되지 않으므로 피고의 장기소멸시효 항변을 배척한 결론은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "이 사건 위헌결정 선고 전에 계속된 원고들의 이 사건 소" -/
  f1 : w.pendingAtUnconst = true
  /-- [s33] 원문: "국가배상청구에 해당하고" -/
  f2 : w.basis = .tort
  /-- [s33] 원문: "국가배상청구에 해당하고" -/
  f3 : w.debtor = .state

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s33] 원문: "원고들의 이 사건 손해배상청구는 과거사정리법 제2조 제1항 제4호에서 말하는 중대한 인권침해사건·조작의혹사건에서 공무원의 위법한 직무집행으로 입은 손해에 대한 국가배상청구에 해당하고" -/
  a1 : w.pastHistory34

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : LongExcluded w := by
  exact ⟨ha.a1, Or.inl hf.f1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    pendingAtUnconst := true
    pastHistory34 := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Civil.TortLimitation.Cases.C2018Da224408

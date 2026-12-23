import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2024-01-25 선고 2019다3226 (손해배상)

원문: precedent-kr `민사/대법원/대법원_2024-01-25_2019다3226.md` (sha256 `571ed73f5d40dcc0…`).
문장 대장: `docs/tort766/ledger/2019다3226.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2019Da3226

namespace I4

/-!
## 쟁점 2019다3226-4 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s32] 원문: "피고의 소멸시효 완성 주장을 받아들이지 않는 결론은 이와 같은 이유에서 받아들일 수 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "원고들이 이 사건 소를 제기한 2013. 2. 14." -/
  f1 : w.claimDate = some 20130214

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "원고들에게는 2018년 전원합의체 판결이 선고될 때까지 피고를 상대로 객관적으로 권리를 사실상 행사할 수 없는 장애사유가 있었다고 봄이 상당하다" -/
  a1 : w.barLiftedOn 20181030

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DefenseBarred w := by
  refine Or.inr (Or.inr ⟨20181030, 20130214, Or.inl ha.a1, hf.f1, ?_⟩)
  exact .within6 (by decide) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20130214
    barLiftedOn := fun d => d = 20181030 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Civil.TortLimitation.Cases.C2019Da3226

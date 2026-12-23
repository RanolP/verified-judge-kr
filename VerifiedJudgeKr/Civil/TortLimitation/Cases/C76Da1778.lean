import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1977-09-28 선고 76다1778 (구상금)

원문: precedent-kr `민사/대법원/대법원_1977-09-28_76다1778.md` (sha256 `10b900245e1555ae…`).
문장 대장: `docs/tort766/ledger/76다1778.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C76Da1778

namespace I1

/-!
## 쟁점 76다1778-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s12] 원문: "시효와 과실상계에 관한 법리를 그릇하였다는 논지는 받아들일 수 없다"

**미증명** (no_facts): 판결문에 소 제기일(권리행사일)을 말하는 문장이 없다. 안 날이 1971.10.21이라는 판단만으로는 그로부터 3년 안에 행사했는지를 끌어낼 수 없어 ¬ ShortLapsed w를 증명할 수 없다. 원고가 국가라는 점도 당사자 표시(절차 문장)에만 있어 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원심이 인용한 원고의 청구는 위 가해자의 불법행위로 인한 손해배상청구이며" -/
  f1 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "가해자와 손해 발생을 안때를 형사사건 공소제기시인 1971.10.21로 인정한 것은 수긍못할 바가 아니며" -/
  a1 : w.knewOn 19711021
  /-- [s9] 원문: "형사사건 공소제기시인 1971.10.21 비로소 가해자와 손해발생을 안 사실이 인정된다고 판시하였는바" -/
  a2 : ∀ k, w.knewOn k → 19711021 ≤ k

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 19711021 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl⟩, ⟨rfl, ?_⟩⟩
  intro k hk
  exact Nat.le_of_eq hk.symm

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C76Da1778

import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 1990-03-23 선고 89누3311 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-03-23_89누3311.md` (sha256 `a65afc2fb57a4bb8…`).
문장 대장: `docs/inh13/ledger/89누3311.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C89Nu3311

namespace I1

/-!
## 쟁점 89누3311-1 — hold-out(사후 검증)

법원의 결론: 그 항목 때문에 처분이 (적어도 일부) 위법하다(가산·산입할 수 없거나 공제하여야 한다)
[s13] 원문: "위 소외 1이 은행대출금채무의 부담으로 조달한 자금은 그 사용용도가 객관적으로 명백히 밝혀졌으므로 상속세 과세가액에 산입할수 없다고 보아야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: unexplained_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위 소외 1이 1984.5.26.경 은행으로부터 기업운전급부금으로 금 3천만원을 차용한 사실은 이를 인정할 수 있으나" -/
  f1 : w.source = .borrowing

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "그 사용용도가 객관적으로 명백히 밝혀졌으므로" -/
  a1 : ¬ w.usageUnclear

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Presumed w := by
  exact not_presumed_of_clear w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    source := .borrowing }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.EstateBase.Cases.C89Nu3311

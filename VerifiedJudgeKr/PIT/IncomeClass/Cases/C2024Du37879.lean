import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2024-12-24 선고 2024두37879 (근로소득세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2024-12-24_2024두37879.md` (sha256 `1e9eb7e359fe2b95…`).
문장 대장: `docs/pit20/ledger/2024두37879.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2024Du37879

namespace I1

/-!
## 쟁점 2024두37879-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s15] 원문: "이 사건 복지포인트는 해당 임직원들이 제공한 근로와 대가관계에 있는 경제적 이익 내지 근로와 밀접히 관련된 급여로서 근로소득에 해당한다"

**미증명** (rule_gap): 근로와의 대가관계(상관관계·경제적 합리성)를 원자 사실에서 끌어내는 규칙이 없다. 이 판결의 그 판단은 근로소득의 정의를 그대로 말하는 다툼 대상(성격 규정)이라 전제로 받으면 순환이다. 사람이 정할 것: 이 판단을 판단 전제로 받을 수 있는지.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고들 소속 임직원들은 원고들에게 근로를 제공하고" -/
  f1 : w.laborProvided = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    laborProvided := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.IncomeClass.Cases.C2024Du37879

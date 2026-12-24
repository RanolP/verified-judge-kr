import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2024-12-24 선고 2024두34122 (근로소득세경정거부처분취소[복지포인트가 구 소득세법(2016. 12. 20. 법률 제14389호로 개정되기 전의 것)상 근로소득에 해당하는지 여부가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2024-12-24_2024두34122.md` (sha256 `1b047812d316b66d…`).
문장 대장: `docs/pit20/ledger/2024두34122.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2024Du34122

namespace I1

/-!
## 쟁점 2024두34122-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s12] 원문: "이 사건 복지포인트는 구 소득세법 제20조 제1항의 근로소득에 해당한다고 봄이 타당하다"

**미증명** (rule_gap): 근로와의 대가관계(상관관계·경제적 합리성)를 원자 사실에서 끌어내는 규칙이 없다. 이 판결의 그 판단은 근로소득의 정의를 그대로 말하는 다툼 대상(성격 규정)이라 전제로 받으면 순환이다. 사람이 정할 것: 이 판단을 판단 전제로 받을 수 있는지.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "위 임직원들이 원고에게 제공한 근로" -/
  f1 : w.laborProvided = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    laborProvided := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.IncomeClass.Cases.C2024Du34122

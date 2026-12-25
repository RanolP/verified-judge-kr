import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2017-09-12 선고 2014두7992 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-09-12_2014두7992.md` (sha256 `f68c4227d0a2a9bf…`).
문장 대장: `docs/pit20/ledger/2014두7992.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2014Du7992

namespace I1

/-!
## 쟁점 2014두7992-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s17] 원문: "구 소득세법 제20조 제1항 소정의 근로소득에 해당한다고 판단하였다"

**미증명** (rule_gap): 모회사가 지급한 성공보수가 근로의 대가인지를 원자 사실에서 끌어내는 규칙이 없다. 이 판결의 판단은 근로소득의 정의를 그대로 말하는 다툼 대상이라 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고는 2004. 5. 1. 하이마트에 입사하여 회계팀장으로 근무하면서" -/
  f1 : w.laborProvided = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    laborProvided := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.IncomeClass.Cases.C2014Du7992

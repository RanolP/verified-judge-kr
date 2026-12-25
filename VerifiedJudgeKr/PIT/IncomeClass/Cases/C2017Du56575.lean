import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2018-09-13 선고 2017두56575 (종합소득세경정청구거부처분취소청구의소)

원문: precedent-kr `세무/대법원/대법원_2018-09-13_2017두56575.md` (sha256 `265365d378e2cf81…`).
문장 대장: `docs/pit20/ledger/2017두56575.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2017Du56575

namespace I1

/-!
## 쟁점 2017두56575-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s22] 원문: "근로와 밀접히 관련된 급여에 해당한다고 봄이 상당하다"

**미증명** (rule_gap): 약정 성공보상금이 근로의 대가인지를 원자 사실(직무범위 실적과 관련해 수령)에서 끌어내는 규칙이 없다. 이 판결의 판단은 근로소득의 정의를 그대로 말하는 다툼 대상이라 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "원고가 △△△의 이사로서 직무를 수행하였고" -/
  f1 : w.laborProvided = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    laborProvided := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.IncomeClass.Cases.C2017Du56575

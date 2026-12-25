import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 1993-06-08 선고 92누19675 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-06-08_92누19675.md` (sha256 `1e5ad04d6d3b303e…`).
문장 대장: `docs/pit101/ledger/92누19675.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C92Nu19675

namespace I1

/-!
## 쟁점 92누19675-1 — hold-out(사후 검증)

법원의 결론: 처분이 위법하다(부인 요건 불충족 또는 시가 산정 위법)
[s10] 원문: "원심판단은 정당"

**미증명** (no_facts): 처분이 어떤 금액을 시가로 삼았는지 등 인정사실이 판결문에 없다. 채권최고액을 시가로 볼 수 없다는 법리만 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "소득세법 제55조 제1항" -/
  f1 : w.basis = .art55

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art55 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C92Nu19675

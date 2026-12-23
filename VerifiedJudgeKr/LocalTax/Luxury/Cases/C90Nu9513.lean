import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1991-05-10 선고 90누9513 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-05-10_90누9513.md` (sha256 `d271c1fb8698cea5…`).
문장 대장: `docs/lux13/ledger/90누9513.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C90Nu9513

namespace I1

/-!
## 쟁점 90누9513-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s10] 원문: "이 사건 건물 중 위 부속건물을 제외한 나머지 부분의 면적만에 의하여 같은 건물이 위 시행령 소정의 고급주택에 해당하는지 여부를 판단한 조처는 정당하고"

**미증명** (no_facts): 판결문에 본건물·부속건물의 면적, 대지면적, 건물 가액, 취득일이 하나도 적혀 있지 않다. 부속건물(1층 점포, 2층 사무실)을 뺀 나머지 면적이 기준에 못 미친다는 것을 옮길 숫자가 없고, 처분의 근거(ground)와 세목을 직접 말하는 문장도 없어 ¬ Heavy w를 끌어낼 수 없다. 법원도 원심의 판단 방법(부속건물을 빼고 판단)이 정당하다고만 했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "소유권을 취득할 당시 그 중 본건물은 주거용으로 사용되고 있었으나" -/
  f1 : w.dwelling = true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dwelling := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C90Nu9513

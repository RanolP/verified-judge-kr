import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2000-11-28 선고 99도317 (근로기준법위반·노동쟁의조정법위반)

원문: precedent-kr `형사/대법원/대법원_2000-11-28_99도317.md` (sha256 `ef06b641eacad068…`).
문장 대장: `docs/overt56/ledger/99도317.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C99Do317

namespace I1

/-!
## 쟁점 99도317-1 — 보정용

법원의 결론: 청구한 시기에 휴가를 주어야 한다
[s10] 원문: "비록 시기지정권을 행사하지 아니하였다고 하더라도 피고인에 대하여 구 근로기준법 제48조 제1항 위반의 책임이 인정된다고 판단하였는바, 원심의 이러한 사실인정 및 판단은 정당하고"

**미증명** (rule_conflict): 시기를 특정한 청구가 없으면 규칙(not_mustGrant_of_no_request)은 휴가를 줄 의무가 없다는 반대 결론을 낸다. 이 판결 s9는 사용자가 연차휴가 자체를 인정하지 않아 시기지정권의 행사를 사전에 방해한 경우에는 시기를 지정하지 않은 청구에도 위반이 성립한다고 했는데, 규칙에는 이 예외가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "위 운전기사들이 피고인의 연차휴가 실시 금지에도 불구하고 연차휴가를 청구하면서 비록 시기지정권을 행사하지 아니하였다고 하더라도" -/
  f1 : w.requested = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    requested := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C99Do317

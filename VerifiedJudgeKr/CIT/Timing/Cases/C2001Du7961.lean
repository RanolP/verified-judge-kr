import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2002-11-08 선고 2001두7961 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-11-08_2001두7961.md` (sha256 `c33dc9af9bac6c3a…`).
문장 대장: `docs/cit40/ledger/2001두7961.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2001Du7961

namespace I1

/-!
## 쟁점 2001두7961-1 — 보정용

법원의 결론: 처분(귀속 판단)이 위법하다
[s10] 원문: "원심의 판단은 정당하고, 거기에 익금의 귀속시기에 관한 법리오해 등의 위법이 있다고 할 수 없다"

**미증명** (no_facts): 지연손해금을 실제로 받은 날과 문제된 사업연도의 기간이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "금융기관이 금전대여와 관련하여 채무자의 이행지체로 인하여 받게 되는 지연손해금" -/
  f1 : w.item = .finInterest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .finInterest }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C2001Du7961

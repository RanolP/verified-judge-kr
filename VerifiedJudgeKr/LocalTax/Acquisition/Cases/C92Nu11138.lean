import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1994-05-24 선고 92누11138 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-05-24_92누11138.md` (sha256 `374d5d09fe248368…`).
문장 대장: `docs/acq7/ledger/92누11138.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C92Nu11138

namespace I1

/-!
## 쟁점 92누11138-1 — hold-out(사후 검증)

법원의 결론: 성립하지 않는다
[s8] 원문: "과점주주의 요건에 해당되지 아니한다 할 것이다"

**미증명** (rule_gap): 다툼은 정리절차 개시 뒤 과점주주가 된 자가 지배할 지위에 있는지이다. ¬canExercise는 그 판단이 곧 결론이고, 정리절차에서 지배 지위를 배제하는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "같은 해 9.11. 주식을 다른 주주들로부터 추가취득함으로써" -/
  f1 : w.subject = .shares
  /-- [s8] 원문: "같은 해 9.11. 주식을 다른 주주들로부터 추가취득함으로써" -/
  f2 : w.sharesAcquired

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares
    sharesAcquired := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C92Nu11138

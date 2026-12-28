import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1994-05-10 선고 94도475 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1994-05-10_94도475.md` (sha256 `b82a5e4f04356489…`).
문장 대장: `docs/badcheck2/ledger/94도475.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C94Do475

namespace I1

/-!
## 쟁점 94도475-1 — 보정용

법원의 결론: 제2조 제4항의 공소기각 사유가 없다
[s14] 원문: "그 회수는 효력이 없다 할 것인데"

**미증명** (no_facts): 회수가 제1심판결 선고 뒤라는 사실은 있으나, 소지인의 처벌불원 의사표시가 없었는지에 관한 구절이 없어 공소기각 사유 전체의 부정은 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "제1심판결 선고 이후에 회수되었음이 명백하므로" -/
  f1 : w.recoveryTiming = some .afterFirstJudgment

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ (Recovered w ∧ InTime w w.recoveryTiming w.recoveredOn) := by
  intro ⟨_, h⟩
  simp [InTime, hf.f1] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recoveryTiming := some .afterFirstJudgment }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C94Do475

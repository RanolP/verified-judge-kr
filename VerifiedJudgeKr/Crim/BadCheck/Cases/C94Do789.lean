import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1994-10-21 선고 94도789 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1994-10-21_94도789.md` (sha256 `5cb15a974326a8bf…`).
문장 대장: `docs/badcheck2/ledger/94도789.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C94Do789

namespace I1

/-!
## 쟁점 94도789-1 — 보정용

법원의 결론: 제2조 제4항의 공소기각 사유가 없다
[s7] 원문: "수표를 발행한 자가 수표를 회수한 경우, 수표소지인의 명시한 의사에 반하는 경우 중 어느 것에도 해당된다고 볼 수 없다"

**미증명** (no_facts): 회수가 아니라는 점은 보일 수 있다. 처벌불원 의사가 없었다는 인정사실은 없고, 공탁금 수령이 그 의사에 해당하지 않는다는 다툰 판단만 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "액면금액 상당의 돈을 수표소지인 앞으로 변제공탁하여 수표소지인이 이를 수령하였다는 것은" -/
  f1 : w.recovery = some .depositOnly

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ Recovered w := by
  simp [Recovered, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recovery := some .depositOnly }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C94Do789

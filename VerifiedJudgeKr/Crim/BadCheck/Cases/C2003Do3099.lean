import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2003-09-05 선고 2003도3099 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_2003-09-05_2003도3099.md` (sha256 `d463c295118feeec…`).
문장 대장: `docs/badcheck2/ledger/2003도3099.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2003Do3099

namespace I1

/-!
## 쟁점 2003도3099-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s15] 원문: "더욱 자세히 심리하여 부정수표단속법 제2조 제2항 소정의 구성요건의 충족여부를 판단하였어야 옳았다."

**미증명** (court_undetermined): 결재란의 날짜는 발행일의 정정으로 유효하지 않다고 하면서도 적법한 발행일과 제시기간 준수를 더 심리하라고 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s13] 원문: "수표는 각 발행일을 2000. 2. 14.로 기재 발행하여 공소외 2 주식회사로부터 돈을 빌리면서 견질용으로 교부하였는데" -/
  f2 : w.act = some .delivered
  /-- [s13] 원문: "무거래라는 사유로 지급거절되었던 사실" -/
  f3 : w.refusal = some .suspended

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Issued w ∧ RefusedForListedCause w := by
  exact ⟨hf.f2, Or.inr (Or.inl hf.f3)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .dishonor
    act := some .delivered
    refusal := some .suspended }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2003Do3099

import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 1999-07-23 선고 98도1914 (부동산중개업법위반)

원문: precedent-kr `형사/대법원/대법원_1999-07-23_98도1914.md` (sha256 `da48dc5ae521bbac…`).
문장 대장: `docs/broker33/ledger/98도1914.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C98Do1914

namespace I1

/-!
## 쟁점 98도1914-1 — hold-out(사후 검증)

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s8] 원문: "분양대행은 중개와는 구별되는 것이어서 피고인이 분양대행과 관련하여 교부받은 금원이 부동산중개업법 제15조 제2호에 의하여 초과 수수가 금지되는 금원이 아니라는 이유로 제1심판결을 파기하고 무죄를 선고하였는바, 위와 같은 원심의 인정 및 판단은 정당하고"

**미증명** (vocab_gap): 순환: 규칙은 중개행위의 대가가 아닌 돈을 초과 보수에서 빼지만, 이 사건의 분양대행이 중개행위가 아니라는 점이 바로 다투어진 결론이다. 이를 사실에서 끌어낼 미분양분 인수·비용 부담·차액 취득 같은 약정을 옮길 어휘가 없다. 중개행위가 아니면 위반이 아니라는 조건부 명제만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "부동산중개업법 제15조 제2호에 의하여 초과 수수가 금지되는 금원" -/
  f1 : w.charge = some .overFee
  /-- [s8] 원문: "신축 중인 상가의 분양을 의뢰받으면서" -/
  f2 : w.requested = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ LiabilityAct w → ¬ Violation w := by
  intro hn hv
  simp only [Violation, hf.f1] at hv
  exact hn hv.2.2.1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .overFee
    requested := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C98Do1914

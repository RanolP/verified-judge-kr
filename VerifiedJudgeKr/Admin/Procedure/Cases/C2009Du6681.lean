import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2010-09-30 선고 2009두6681 (폐기물처리에대한조치명령취소)

원문: precedent-kr `일반행정/대법원/대법원_2010-09-30_2009두6681.md` (sha256 `a791e0acb7f61fcb…`).
문장 대장: `docs/admproc21/ledger/2009두6681.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2009Du6681

namespace I1

/-!
## 쟁점 2009두6681-1 — 보정용

법원의 결론: 의견제출(제22조 제3항) 절차를 어기지 않았다
[s31] 원문: "나아가 기록에 의하더라도, 피고의 이 사건 처분에 위 주장과 같은 위법이 있다고 보기 어렵다"

**미증명** (no_facts): 의견제출의 기회를 주었는지, 예외 사유가 있었는지에 관한 사실이 판결문에 없다. 법원은 상고심에서 새로 한 주장이어서 적법한 상고이유가 아니라고 하면서 기록상 위법이 보이지 않는다고만 덧붙였다. 부분 증명은 원고 2에게 의무를 지우는 처분이라는 것뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "이 사건 처분시를 기준으로 할 때 원고들이 원상회복을 위하여 해야 하는 행위는 현장에서 이 사건 흙을 회수하여" -/
  f1 : w.act = .command
  /-- [s28] 원문: "원고 2는 이 사건 처분에 따르지 않는 것을 넘어" -/
  f2 : w.person = .addressee

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Adverse w ∧ Party w := by
  exact ⟨by simp [Adverse, hf.f1], Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2009Du6681

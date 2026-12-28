import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2002-02-26 선고 2000두4323 (도로점용료부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2002-02-26_2000두4323.md` (sha256 `218ed7efdacade33…`).
문장 대장: `docs/admproc21/ledger/2000두4323.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2000Du4323

namespace I1

/-!
## 쟁점 2000두4323-1 — 보정용

법원의 결론: 이유 제시(제23조) 절차를 어겼다
[s9] 원문: "이 사건 처분은 그 부과대상토지를 특정하지 아니하고 관계 법령에서 요구하는 점용료의 산출근거를 구체적으로 명시하지 아니하여 위법하다 할 것이다"

**미증명** (no_facts): 처분일이 판결문에 없다(원심 사건번호가 98누12101이어서 1998. 1. 1. 전의 처분일 수도 있다). 원고들이 산출근거를 알 수 없었다는 구절도 면제 사유가 없었다는 구절도 없다. 본문은 행정절차법 제23조를 들지 않고 관계 법령이라고만 했다(참조조문에는 있다). 처분서 기재만으로는 이유 제시가 채워지지 않는다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "도로점용료부과처분" -/
  f1 : w.act = .moneyOrder
  /-- [s9] 원문: "도로점용료부과처분" -/
  f2 : w.subject = .general
  /-- [s9] 원문: "점용료 산정기준에 관하여 아무런 기재도 없이 이 사건 처분을 하였다" -/
  f3 : w.docFacts = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ReasonOk w → w.knowable := by
  intro h
  rcases h with ⟨_, h⟩ | ⟨_, h⟩
  · simp [hf.f3] at h
  · exact h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .moneyOrder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2000Du4323

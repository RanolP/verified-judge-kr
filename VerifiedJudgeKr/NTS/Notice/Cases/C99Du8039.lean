import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 2001-03-27 선고 99두8039 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-03-27_99두8039.md` (sha256 `db1f39b690561ccb…`).
문장 대장: `docs/ntc9/ledger/99두8039.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C99Du8039

namespace I2

/-!
## 쟁점 99두8039-2 — 보정용

법원의 결론: 그 고지 하자를 이유로는 처분이 취소·무효가 되지 않는다
[s16] 원문: "이 사건 납세고지가 위법하다고 할 수는 없다"

**미증명** (rule_gap): 결정전통지서가 "납세고지서와 일체를 이룰 수 있는 사전 서면"인지가 문제다. 뒤의 법리(2005두5505)는 법령상 교부하도록 된 서면으로 한정하는데 당시 결정전통지의 근거를 확인하지 못했다. 사람이 정할 해석이라 결정전통지서를 규칙에 넣지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "결정전통지서에는 그 부족한 부분이 보완기재되어 있다" -/
  f1 : (⟨.predecision, [.statement]⟩ : Doc) ∈ w.priorDocs

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorDocs := [(⟨.predecision, [.statement]⟩ : Doc)] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Notice.Cases.C99Du8039

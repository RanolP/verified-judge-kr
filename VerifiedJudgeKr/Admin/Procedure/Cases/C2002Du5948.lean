import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2002-11-26 선고 2002두5948 (전임계약해지무효확인)

원문: precedent-kr `일반행정/대법원/대법원_2002-11-26_2002두5948.md` (sha256 `1c3e4a3da4173cbf…`).
문장 대장: `docs/admproc21/ledger/2002두5948.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2002Du5948

namespace I1

/-!
## 쟁점 2002두5948-1 — 보정용

법원의 결론: 이유 제시(제23조) 절차를 어기지 않았다
[s9] 원문: "행정처분과 같이 행정절차법에 의하여 근거와 이유를 제시하여야 하는 것은 아니다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 채용계약 해지의 의사표시" -/
  f1 : w.act = .contractual

theorem holding (w : World) (hf : Findings w) : ¬ ReasonUnlawful w := by
  exact not_reason_of_not_covered w (not_covered_of_contractual w hf.f1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .contractual }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2002Du5948

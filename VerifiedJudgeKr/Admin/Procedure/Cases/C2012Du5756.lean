import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2014-10-15 선고 2012두5756 (보직해임처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2014-10-15_2012두5756.md` (sha256 `516c37aa9f9077f5…`).
문장 대장: `docs/admproc21/ledger/2012두5756.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2012Du5756

namespace I1

/-!
## 쟁점 2012두5756-1 — 검증용(사후 검증)

법원의 결론: 행정절차법의 처분 절차가 적용되지 않는다
[s15] 원문: "처분의 근거와 이유 제시 등에 관한 구 행정절차법의 규정이 별도로 적용되지 아니한다고 봄이 상당하다"

이 판결이 스스로 세운 법리로 증명함: duty_relief
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고에 대한 이 사건 보직해임 처분은" -/
  f1 : w.act = .dutyRelief
  /-- [s9] 원문: "구 군인사법(2011. 5. 24. 법률 제10703호로 개정되기 전의 것, 이하 같다) 제17조 제2항 제3호" -/
  f2 : w.subject = .civilService

theorem holding (w : World) (hf : Findings w) : ¬ Covered w := by
  exact fun c => c.2.2.1 (by simp [ExcludedSubject, hf.f1, hf.f2])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .dutyRelief
    subject := .civilService }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2012Du5756

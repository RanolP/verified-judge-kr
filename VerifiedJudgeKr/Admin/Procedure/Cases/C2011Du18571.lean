import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2013-11-14 선고 2011두18571 (업무정지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2013-11-14_2011두18571.md` (sha256 `e0431016ecd2e325…`).
문장 대장: `docs/admproc21/ledger/2011두18571.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2011Du18571

namespace I1

/-!
## 쟁점 2011두18571-1 — 검증용(사후 검증)

법원의 결론: 이유 제시(제23조) 절차를 어기지 않았다
[s19] 원문: "이러한 원심판단 역시 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "이 사건 처분서에 행정처분의 기준이 되는 근거 법령을 분명히 제시하고 있고" -/
  f1 : w.docLaw = true
  /-- [s18] 원문: "그 처분 사유를 ‘이 사건 사업 감리 시 (시스템명 생략)의 오프라인 편집기능 등이 부실하게 개발된 것을 알면서도 적정하게 개발된 것으로 사실과 다르게 이 사건 확인보고서를 작성한 것’이라고 밝혔으며" -/
  f2 : w.docFacts = true

theorem holding (w : World) (hf : Findings w) : ¬ ReasonUnlawful w := by
  exact not_reason_of_doc w hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    docLaw := true
    docFacts := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2011Du18571

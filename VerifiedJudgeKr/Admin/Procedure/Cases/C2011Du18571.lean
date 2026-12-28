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

**미증명** (other): 순환: 원심(s18)은 처분서의 기재에 원고가 조사받은 내용 등을 종합해 근거와 이유를 충분히 알 수 있었다고 보았고 이 법원이 수긍했다(s19). 그 평가(knowable)가 바로 이 쟁점의 결론이라 전제로 받지 않는다. 처분서가 처분 사유를 "밝혔"다는 것은 문구를 옮긴 말이고, 그 문구로 여러 감리 중 어느 부분이 문제인지 특정되는지가 다툼이었으므로(s18의 ③) docFacts = true로 받지 않았다. 근거 법령을 적은 처분서라는 사실만으로, 충분히 알 수 있었다면 위법이 아니라는 데까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "이 사건 처분서에 행정처분의 기준이 되는 근거 법령을 분명히 제시하고 있고" -/
  f1 : w.docLaw = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.knowable → ReasonOk w := by
  intro h
  exact Or.inr ⟨Or.inl hf.f1, h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    docLaw := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2011Du18571

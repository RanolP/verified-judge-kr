import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2022-03-31 선고 2021두49888 (환불조치와회수조치처분등취소청구)

원문: precedent-kr `일반행정/대법원/대법원_2022-03-31_2021두49888.md` (sha256 `f24b617ae050bf42…`).
문장 대장: `docs/admproc21/ledger/2021두49888.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2021Du49888

namespace I1

/-!
## 쟁점 2021두49888-1 — hold-out(사후 검증)

법원의 결론: 이유 제시(제23조) 절차를 어기지 않았다
[s51] 원문: "행정절차법 제23조 제1항의 규정을 위반한 절차상 위법이 있다고 할 수 없다"

**미증명** (other): 순환: 처분서에 무엇이 왜 위반인지 특정되게 적혔는지가 다툼 자체다(원심 s17). 대법원은 감사와 재심의 경과, 처분서의 유형별 기재(s52-s55)를 종합해 원고들이 충분히 알 수 있었다고 했다(s51). 특정되었다는 s55를 docFacts로 받거나 knowable을 받으면 결론을 받는 것이다. 근거 법령을 적었다는 것까지만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "환불조치처분, 반환조치처분, 회수조치처분" -/
  f1 : w.act = .command
  /-- [s11] 원문: "2017. 3. 15. 원고들에게" -/
  f2 : w.dispDate = 20170315
  /-- [s55] 원문: "처분서에는 처분의 근거 법령이 기재되어 있을 뿐만 아니라" -/
  f3 : w.docLaw = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Disposition w ∧ w.docLaw = true := by
  exact ⟨by simp [Disposition, hf.f1], hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := 20170315
    docLaw := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2021Du49888

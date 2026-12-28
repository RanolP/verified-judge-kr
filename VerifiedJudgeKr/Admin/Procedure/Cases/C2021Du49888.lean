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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "환불조치처분, 반환조치처분, 회수조치처분" -/
  f1 : w.act = .command
  /-- [s11] 원문: "2017. 3. 15. 원고들에게" -/
  f2 : w.dispDate = 20170315
  /-- [s55] 원문: "처분서에는 처분의 근거 법령이 기재되어 있을 뿐만 아니라" -/
  f3 : w.docLaw = true
  /-- [s55] 원문: "처분사유와 관련하여 2014년부터 2016년까지 3년간이라는 위반일시와 그 기간의 위반행위가 유형별로 특정되어 있다" -/
  f4 : w.docFacts = true

theorem holding (w : World) (hf : Findings w) : ¬ ReasonUnlawful w := by
  exact not_reason_of_doc w hf.f3 hf.f4

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := 20170315
    docLaw := true
    docFacts := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2021Du49888

import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2019-01-31 선고 2016두64975 (가격조정명령처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2019-01-31_2016두64975.md` (sha256 `50618d428fd9f9c9…`).
문장 대장: `docs/admproc21/ledger/2016두64975.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2016Du64975

namespace I1

/-!
## 쟁점 2016두64975-1 — hold-out(사후 검증)

법원의 결론: 이유 제시(제23조) 절차를 어기지 않았다
[s41] 원문: "행정절차법 제23조 제1항 위반의 절차상 하자가 인정되지 않는다고 판단하였다"

**미증명** (other): 순환: 원고들이 산정방식과 내역을 충분히 알 수 있어 불복에 지장이 없었다는 것(w.knowable)이 다툰 결론 그 자체여서 전제로 받지 않는다. 이 처분의 날짜(별지에만 있음)도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "이 사건 교과서의 가격을 별지 1 처분목록 ‘조정가격’란 기재 가격과 같이 조정할 것을 명하였다" -/
  f1 : w.act = .command
  /-- [s24] 원문: "각 일자에 원고들에게" -/
  f2 : w.person = .addressee
  /-- [s24] 원문: "이 사건 교과서의 가격" -/
  f3 : w.subject = .general
  /-- [s24] 원문: "이 사건 처분서에는 근거 법령으로 별지 1 처분목록 ‘처분근거’란 기재와 같이 이 사건 조항 제1호 또는 제3호가 기재되어 있다" -/
  f4 : w.docLaw = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Disposition w ∧ ¬ ExcludedSubject w ∧ w.docLaw = true := by
  exact ⟨by simp [Disposition, hf.f1], by simp [ExcludedSubject, hf.f3], hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    docLaw := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2016두64975-2 — hold-out(사후 검증)

법원의 결론: 이유 제시(제23조) 절차를 어겼다
[s42] 원문: "행정절차법 제23조 제1항 위반의 절차상 하자가 인정된다고 판단하였다"

**미증명** (other): 순환: 원고들이 처분 당시 근거와 이유를 알 수 없었다는 것(¬ w.knowable)이 다툰 결론 그 자체여서 전제로 받지 않는다. 처분일(별지에만 있음)과 면제 사유를 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "이 사건 교과서의 가격을 별지 1 처분목록 ‘조정가격’란 기재 가격과 같이 조정할 것을 명하였다" -/
  f1 : w.act = .command
  /-- [s24] 원문: "각 일자에 원고들에게" -/
  f2 : w.person = .addressee
  /-- [s24] 원문: "이 사건 교과서의 가격" -/
  f3 : w.subject = .general
  /-- [s24] 원문: "이 사건 처분서에는 근거 법령으로 별지 1 처분목록 ‘처분근거’란 기재와 같이 이 사건 조항 제1호 또는 제3호가 기재되어 있다" -/
  f4 : w.docLaw = true
  /-- [s42] 원문: "그 처분서에 처분의 근거와 이유가 구체적으로 명시되어 있지 않아" -/
  f5 : w.docFacts = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Disposition w ∧ ¬ ExcludedSubject w ∧ ¬ (w.docLaw = true ∧ w.docFacts = true) := by
  exact ⟨by simp [Disposition, hf.f1], by simp [ExcludedSubject, hf.f3], by simp [hf.f5]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    docLaw := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.Procedure.Cases.C2016Du64975

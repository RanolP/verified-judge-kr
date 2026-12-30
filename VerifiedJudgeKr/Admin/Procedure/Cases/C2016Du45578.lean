import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2016-11-09 선고 2016두45578 (해임처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2016-11-09_2016두45578.md` (sha256 `eaa33459626094b6…`).
문장 대장: `docs/admproc21/ledger/2016두45578.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2016Du45578

namespace I1

/-!
## 쟁점 2016두45578-1 — 검증용(사후 검증)

법원의 결론: 이유 제시(제23조) 절차를 어기지 않았다
[s15] 원문: "이 사건 해임처분에 절차적 하자가 있다고 볼 수 없다는 원심의 판단에"

**미증명** (other): 순환: 원고가 처분의 근거와 이유를 충분히 알 수 있었다는 판단(w.knowable)이 이 판결에서 다툰 점의 결론이라 전제로 받지 않았다. 이사회 소집통지서와 회의자료를 전달했다는 사실은 있으나 그 자료에 해임사유가 적혀 있었다는 구절이 없어 w.toldBefore도 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고가 이 사건 해임처분을 하면서" -/
  f1 : w.act = .statusLoss
  /-- [s13] 원문: "원고에게 해임처분의 법적 근거와 해임사유 등의 이유를 제시하지는 않았지만" -/
  f2 : w.person = .addressee
  /-- [s13] 원문: "해임처분의 법적 근거와 해임사유 등의 이유를 제시하지는 않았지만" -/
  f3 : w.docLaw = false
  /-- [s13] 원문: "해임처분의 법적 근거와 해임사유 등의 이유를 제시하지는 않았지만" -/
  f4 : w.docFacts = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ (w.docLaw = true ∧ w.docFacts = true) := by
  intro h
  simp [hf.f3] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .statusLoss }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2016Du45578

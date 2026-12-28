import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2012-02-23 선고 2011두5001 (해임처분무효)

원문: precedent-kr `일반행정/대법원/대법원_2012-02-23_2011두5001.md` (sha256 `2a90ab5b69e79e40…`).
문장 대장: `docs/admproc21/ledger/2011두5001.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2011Du5001

namespace I1

/-!
## 쟁점 2011두5001-1 — 검증용(사후 검증)

법원의 결론: 사전통지와 의견제출 기회 부여를 모두 어겼다
[s35] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 정확한 처분일은 없으나 1998. 1. 1. 뒤의 처분이다. 남은 것은 사전통지·의견청취의 예외 사유가 들어졌는지에 관한 구절이 없다는 점이다. 행정절차법이 적용된다는 s32의 결론은 다툰 점이라 전제로 받지 않았다. 의견제출 쪽은 청문도 하지 않았다는 구절이 없어 OpinionLacking도 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "이 사건 해임처분 과정에서" -/
  f1 : w.act = .statusLoss
  /-- [s34] 원문: "원고가 그 처분의 내용을 사전에 통지받거나" -/
  f2 : w.person = .addressee
  /-- [s32] 원문: "대통령의 한국방송공사 사장의 해임" -/
  f3 : w.subject = .general
  /-- [s34] 원문: "원고가 그 처분의 내용을 사전에 통지받거나 그에 대한 의견제출의 기회 등을 받지 못했고" -/
  f4 : w.noticed = false
  /-- [s34] 원문: "원고가 그 처분의 내용을 사전에 통지받거나 그에 대한 의견제출의 기회 등을 받지 못했고" -/
  f5 : w.opinionChance = false
  /-- [s24] 원문: "원고가 한국방송공사 사장으로 재직한 2004년부터 2007년까지" -/
  f6 : 20040101 ≤ w.dispDate

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ ExcludedSubject w ∧ NoticeLacking w := by
  refine ⟨by simp [ExcludedSubject, hf.f3], by simp [Adverse, hf.f1], Or.inl hf.f2, ?_⟩
  intro h
  simp [NoticeDone, hf.f4] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .statusLoss }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011두5001-2 — 검증용(사후 검증)

법원의 결론: 이유 제시(제23조) 절차를 어겼다
[s35] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 이유 제시의 면제 사유가 들어졌는지에 관한 구절이 없다. 처분 내용을 사전에 통지받지 못했다는 구절(s34)은 있지만 감사·조사 과정까지 말한 것은 아니어서 toldBefore = false로 받지 않았고, 그래서 ReasonOk의 둘째 갈래를 부정하지 못한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "이 사건 해임처분 과정에서" -/
  f1 : w.act = .statusLoss
  /-- [s34] 원문: "원고가 그 처분의 내용을 사전에 통지받거나" -/
  f2 : w.person = .addressee
  /-- [s32] 원문: "대통령의 한국방송공사 사장의 해임" -/
  f3 : w.subject = .general
  /-- [s34] 원문: "해임처분 시 그 법적 근거 및 구체적 해임 사유를 제시받지 못해" -/
  f4 : w.docLaw = false
  /-- [s34] 원문: "해임처분 시 그 법적 근거 및 구체적 해임 사유를 제시받지 못해" -/
  f5 : w.docFacts = false
  /-- [s24] 원문: "원고가 한국방송공사 사장으로 재직한 2004년부터 2007년까지" -/
  f6 : 20040101 ≤ w.dispDate

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ ExcludedSubject w ∧ ¬ (w.docLaw = true ∧ w.docFacts = true) := by
  refine ⟨by simp [ExcludedSubject, hf.f3], ?_⟩
  intro h
  simp [hf.f4] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .statusLoss }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.Procedure.Cases.C2011Du5001

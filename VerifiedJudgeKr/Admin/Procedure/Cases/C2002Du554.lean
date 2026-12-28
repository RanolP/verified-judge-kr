import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2002-09-06 선고 2002두554 (산업기능요원편입취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2002-09-06_2002두554.md` (sha256 `7dcdd119c62e43e4…`).
문장 대장: `docs/admproc21/ledger/2002두554.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2002Du554

namespace I1

/-!
## 쟁점 2002두554-1 — 보정용

법원의 결론: 사전통지와 의견제출 기회 부여를 모두 어겼다
[s9] 원문: "위와 같은 원심의 사실인정과 판단은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 처분일을 말하는 구절이 없어 법 시행 뒤의 처분인지(InForce) 알 수 없고, 사전통지·의견청취의 예외 사유가 들어졌는지에 관한 구절도 없다. 의견제출 쪽은 청문도 하지 않았다는 구절이 없어 OpinionLacking도 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "산업기능요원 편입취소처분" -/
  f1 : w.act = .statusLoss
  /-- [s8] 원문: "원고들에 대하여 한 산업기능요원 편입취소처분" -/
  f2 : w.person = .addressee
  /-- [s8] 원문: "피고가 병역법 제41조 제1항 제1호, 제40조 제2호의 규정에 따라 원고들에 대하여 한 산업기능요원 편입취소처분" -/
  f3 : w.subject = .draftOther
  /-- [s8] 원문: "그와 같은 절차를 거쳤음을 인정할 증거가 없다" -/
  f4 : w.noticed = false
  /-- [s8] 원문: "그와 같은 절차를 거쳤음을 인정할 증거가 없다" -/
  f5 : w.opinionChance = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ ExcludedSubject w ∧ NoticeLacking w := by
  refine ⟨by simp [ExcludedSubject, hf.f3], by simp [Adverse, hf.f1], Or.inl hf.f2, ?_⟩
  intro h
  simp [NoticeDone, hf.f4] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .statusLoss
    subject := .draftOther }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2002Du554

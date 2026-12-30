import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2019-05-30 선고 2016두49808 (명예전역선발취소무효확인)

원문: precedent-kr `일반행정/대법원/대법원_2019-05-30_2016두49808.md` (sha256 `4d72174fc15c0aba…`).
문장 대장: `docs/admproc21/ledger/2016두49808.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2016Du49808

namespace I1

/-!
## 쟁점 2016두49808-1 — hold-out(사후 검증)

법원의 결론: 행정절차법의 처분 절차가 적용된다
[s15] 원문: "이 사건 처분은 문서로 해야 한다는 원심판단은 정당하다"

**미증명** (no_facts): 공무원(군인) 인사 처분이어서 제3조 제2항 제9호의 적용 제외가 아니라는 판단(¬ unfit, ¬ equivalent, 설명서와 소청 심사를 정한 법령의 유무)이 있어야 하는데 판결문은 임용에 준하는 처분이라 제24조 제1항에 따라 문서로 해야 한다고만 했다. 군인사법령의 명령 하달이 처분 방식의 특별한 규정인지도 다툼의 결론이어서 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s46] 원문: "원고에 대한 명예전역 선발을 2015. 3. 30.자로 취소한다는 내용의 이 사건 처분" -/
  f1 : w.act = .benefitWithdrawal
  /-- [s46] 원문: "원고에 대한 명예전역 선발을" -/
  f2 : w.person = .addressee
  /-- [s46] 원문: "이 사건 처분[2015 국방부 인사명령(장교) 제○○○호]" -/
  f3 : w.subject = .civilService
  /-- [s46] 원문: "피고는 2015. 3. 30." -/
  f4 : w.dispDate = 20150330

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Disposition w ∧ Adverse w ∧ Party w := by
  exact ⟨by simp [Disposition, hf.f1], by simp [Adverse, hf.f1], Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .benefitWithdrawal
    subject := .civilService
    dispDate := 20150330 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2016Du49808

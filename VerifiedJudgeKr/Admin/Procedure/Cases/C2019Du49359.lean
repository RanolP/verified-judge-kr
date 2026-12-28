import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2020-06-11 선고 2019두49359 (과징금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2020-06-11_2019두49359.md` (sha256 `4c195653fbab9869…`).
문장 대장: `docs/admproc21/ledger/2019두49359.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2019Du49359

namespace I1

/-!
## 쟁점 2019두49359-1 — hold-out(사후 검증)

법원의 결론: 이유 제시(제23조) 절차를 어기지 않았다
[s54] 원문: "원고가 그에 불복하여 방어권을 행사하는 데에 별다른 지장은 없었다고 볼 수 있다"

**미증명** (other): 순환: 처분서가 과다소각의 방법을 구체적으로 적지 않았다고 보면서도 당사자가 이유를 알아 불복에 지장이 없었다는 것(w.knowable)이 이유 제시에 관한 이 법원의 판단 그 자체여서 전제로 받지 않는다. 처분서의 ‘폐기물 과다소각’ 기재가 원인 사실의 기재로 충분한지(w.docFacts)도 법원이 불명확하다고 본 점이라 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "과징금 1억 원을 부과하는 처분을 하였다" -/
  f1 : w.act = .moneyOrder
  /-- [s14] 원문: "원고에 대하여 이 사건 위반행위를 이유로" -/
  f2 : w.person = .addressee
  /-- [s14] 원문: "폐기물관리법 위반사항(폐기물 과다소각)" -/
  f3 : w.subject = .general
  /-- [s14] 원문: "피고는 2018. 2. 22. 원고에 대하여" -/
  f4 : w.dispDate = 20180222
  /-- [s14] 원문: "처분법 조항: 폐기물관리법 제27조 제2항" -/
  f5 : w.docLaw = true
  /-- [s12] 원문: "이 사건 위반행위는 폐기물관리법 제25조 제11항을 위반하여 ‘변경허가를 받지 않고 허가사항을 변경한 경우’에 해당하여 같은 법 제27조 제2항에 따라 영업정지 6개월 처분을 할 예정이므로 이에 관한 의견이 있는 경우 제출하라는 내용의 사전통지를 하였다" -/
  f6 : w.toldBefore = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Adverse w ∧ Party w ∧ (w.docLaw = true ∧ w.toldBefore = true) := by
  exact ⟨by simp [Adverse, hf.f1], Or.inl hf.f2, hf.f5, hf.f6⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .moneyOrder
    dispDate := 20180222
    docLaw := true
    toldBefore := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2019Du49359

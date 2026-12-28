import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2022-06-30 선고 2021두62171 (의사면허취소처분취소[의료법위반죄로 금고 이상의 형의 집행유예를 선고받은 자가 유예기간이 경과한 이후에 면허취소처분이 이루어졌음을 이유로 그 처분의 취소를 구하는 사건])

원문: precedent-kr `일반행정/대법원/대법원_2022-06-30_2021두62171.md` (sha256 `c3723822f93f8aec…`).
문장 대장: `docs/admproc21/ledger/2021두62171.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2021Du62171

namespace I1

/-!
## 쟁점 2021두62171-1 — hold-out(사후 검증)

법원의 결론: 사전통지와 의견제출 기회 부여를 어기지 않았다
[s11] 원문: "행정절차법 제14조 제4항의 요건에 관한 법리를 오해하거나 심리를 다하지 아니하는 등으로 판결에 영향을 미친 잘못이 없다"

**미증명** (rule_gap): 순환: 사전통지·의견제출 안내 공문이 공시송달로 적법하게 송달되었는지가 다툼이고, w.noticed = true나 w.opinionChance = true는 그 결론이다. 규칙은 송달(제14조)을 다루지 않아 공시송달 요건에서 이를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "피고가 원고의 면허를 취소하는 이 사건 처분을 한 사실" -/
  f1 : w.act = .licenseRevocation
  /-- [s28] 원문: "피고가 원고의 면허를 취소하는 이 사건 처분을 한 사실" -/
  f2 : w.person = .addressee
  /-- [s28] 원문: "원고가 의료법 위반죄로 징역 6월에 집행유예 2년의 유죄판결을 선고받고 유예기간이 지난 다음에 피고가 원고의 면허를 취소하는 이 사건 처분" -/
  f3 : w.subject = .general

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Adverse w ∧ Party w := by
  exact ⟨by simp [Adverse, hf.f1], Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .licenseRevocation }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2021Du62171

import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2008-06-12 선고 2007두1767 (도로구역변경고시취소)

원문: precedent-kr `일반행정/대법원/대법원_2008-06-12_2007두1767.md` (sha256 `a097f00e43672b00…`).
문장 대장: `docs/admproc21/ledger/2007두1767.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2007Du1767

namespace I1

/-!
## 쟁점 2007두1767-1 — 보정용

법원의 결론: 사전통지와 의견제출 기회 부여를 어기지 않았다
[s23] 원문: "제22조 제3항의 의견청취의 대상이 되는 처분은 아니라고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: general_notice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "도로구역을 결정하거나 변경할 경우 이를 고시에 의하도록 하면서, 그 도면을 일반인이 열람할 수 있도록 한 점 등을 종합하여 보면, 도로구역을 변경한 이 사건 처분" -/
  f1 : w.act = .generalNotice

theorem holding (w : World) (hf : Findings w) : ¬ NoticeUnlawful w ∧ ¬ OpinionUnlawful w := by
  have h : ¬ Adverse w := by simp [Adverse, hf.f1]
  exact ⟨not_notice_of_not_adverse w h, not_opinion_of_not_adverse w h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .generalNotice }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2007Du1767

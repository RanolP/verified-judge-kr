import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1992-06-23 선고 92누1834 (승진임용제외처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1992-06-23_92누1834.md` (sha256 `b1e1c3c01ab5cc14…`).
문장 대장: `docs/admappeal27/ledger/92누1834.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C92Nu1834

namespace I1

/-!
## 쟁점 92누1834-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s24] 원문: "원심이 위와 같은 점에 대하여 심리해 봄이 없이 만연히 이 소를 부적법하다 하여 각하하고 말았음은"

**미증명** (court_undetermined): 피고가 소청제기절차를 원고들에게 알렸는지를 원심이 심리하지 않았다고 하여 파기환송했다. 알리지 않았다면 심판청구서가 피고에 제출된 때 소청심사청구가 제기된 것으로 본다고 조건을 달아 말했을 뿐이다(s23).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "1991.2.8. 피고를 경유하여 행정심판청구서를 국무총리 앞으로 제출한 사실이 인정되는바" -/
  f1 : w.misfiledOn = some 19910208

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.agencyTold = some false → FiledOn w 19910208 := by
  intro h
  exact Or.inr (Or.inr (Or.inl ⟨hf.f1, h⟩))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    misfiledOn := some 19910208 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C92Nu1834

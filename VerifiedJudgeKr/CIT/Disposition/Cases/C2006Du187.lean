import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2008-04-24 선고 2006두187 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-04-24_2006두187.md` (sha256 `9e4ad3854b9afcbf…`).
문장 대장: `docs/cit67/ledger/2006두187.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C2006Du187

namespace I1

/-!
## 쟁점 2006두187-1 — 보정용

법원의 결론: 처분(과세)을 적법하다고 보았다
[s15] 원문: "시행령 제106조 제1항 제1호 단서가 모법의 위임범위를 벗어난 무효의 규정이 아니라고 본 원심의 판단은 정당하고"

**미증명** (rule_gap): 귀속불분명 대표자 귀속 단서가 법 제67조의 위임범위 안인지의 문제다. 규칙은 조문을 전제로 두고 효력은 판단하지 않는다.
-/

end I1

namespace I3

/-!
## 쟁점 2006두187-3 — 보정용

법원의 결론: 처분(과세)을 적법하다고 보았다
[s26] 원문: "이러한 원심의 사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "그 대표이사로서 이 사건 매출누락액 등의 소득금액 귀속자인 원고에게" -/
  f1 : w.position = some .registeredRep
  /-- [s26] 원문: "함께 소외 회사를 실질적으로 경영하였던 것으로 추단된다" -/
  f2 : w.performed = some true

theorem holding (w : World) (hf : Findings w) : ActiveRep w := by
  exact ⟨Or.inl hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .registeredRep
    performed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT.Disposition.Cases.C2006Du187

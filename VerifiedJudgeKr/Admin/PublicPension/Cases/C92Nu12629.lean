import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 1993-03-23 선고 92누12629 (장해보상금지급청구부결처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1993-03-23_92누12629.md` (sha256 `4013010517e65405…`).
문장 대장: `docs/opens65/ledger/92누12629.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C92Nu12629

namespace I1

/-!
## 쟁점 92누12629-1 — 보정용

법원의 결론: 급여를 받을 권리가 시효로 소멸했다
[s9] 원문: "원심의 위와 같은 판단은 공무원연금법 제81조 제1항 및 제51조 제1, 2항의 각 규정에 비추어 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "장해보상금청구를 하였으므로" -/
  f1 : w.right = some (.abstract .disability)
  /-- [s8] 원문: "같은 달 14. 경 좌상완신경총 손상 및 좌상지 완전마비 상태에 이르러 더 이상 이를 회복할 수 없게 된 사실" -/
  f2 : ∃ d, w.disabledOn = some d ∧ 19851104 ≤ d ∧ d ≤ 19851130
  /-- [s8] 원문: "1991.10.2. 에 이 사건 장해보상금청구를 하였으므로" -/
  f3 : w.acts = some [.claim 19911002]
  /-- [s8] 원문: "같은 해 11. 4. 퇴직하였고" -/
  f4 : w.exit = some (.actual 19851104)

theorem holding (w : World) (hf : Findings w) : Expired w := by
  obtain ⟨a, haa, h1, h2⟩ := hf.f2
  refine ⟨a, by simp [AccruedOn, hf.f1, haa, hf.f4, Exit.date, h1], _, hf.f3, Or.inl ⟨_, List.mem_singleton.mpr rfl, _, rfl⟩, ?_⟩
  intro x hx e he
  simp at hx
  subst hx
  simp [Act.exerciseDate] at he
  subst he
  exact Nat.lt_of_le_of_lt (Nat.add_le_add_right h2 50000) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    right := some (.abstract .disability)
    exit := some (.actual 19851104)
    disabledOn := some 19851114
    acts := some [.claim 19911002] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C92Nu12629

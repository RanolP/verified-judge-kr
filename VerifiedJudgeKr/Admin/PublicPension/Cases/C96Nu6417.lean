import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 1996-12-06 선고 96누6417 (퇴직급여지급처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1996-12-06_96누6417.md` (sha256 `20ac916a2d59975f…`).
문장 대장: `docs/opens65/ledger/96누6417.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C96Nu6417

namespace I1

/-!
## 쟁점 96누6417-1 — 보정용

법원의 결론: 문제된 기간 전부를 재직기간에 합산·산입할 수는 없다
[s14] 원문: "공무원의 신분이 아닌 일반직원으로 근무한 기간은 재직기간에 포함될 수 없는 것임이 명백하고"

이 판결이 스스로 세운 법리로 증명함: no_status
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "위 원고들에 대한 급여결정을 함에 있어서 공무원이 아닌 일반직원으로 근무한 기간을 제외한 나머지 기간을 재직기간으로 계산하여" -/
  f1 : w.service = some .own
  /-- [s14] 원문: "공무원이 아닌 일반직원으로 근무한 기간" -/
  f2 : w.nonOfficial = some true

theorem holding (w : World) (hf : Findings w) : ¬ Counted w := by
  intro h
  simp only [Counted, hf.f1] at h
  exact h.1 (Or.inl hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    service := some .own
    nonOfficial := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C96Nu6417

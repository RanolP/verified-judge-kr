import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2003-05-16 선고 2001다61012 (퇴직금등)

원문: precedent-kr `민사/대법원/대법원_2003-05-16_2001다61012.md` (sha256 `7c0fabcb54cc27c7…`).
문장 대장: `docs/opens65/ledger/2001다61012.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2001Da61012

namespace I1

/-!
## 쟁점 2001다61012-1 — 보정용

법원의 결론: 문제된 기간 전부를 재직기간에 합산·산입할 수는 없다
[s11] 원문: "원고의 공무원으로서의 근무기간을 피고 공사의 재직기간에 합산할 수 없다고 한 원심의 판단은 수긍이 되고"

이 판결이 스스로 세운 법리로 증명함: no_status
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 1969. 5. 20. 체신부 소속 국가공무원으로 임용되어 근무하던 중" -/
  f1 : w.service = some .own
  /-- [s9] 원문: "원고가 사실상 공무원으로 근무한 기간" -/
  f2 : w.afterForfeiture = some true

theorem holding (w : World) (hf : Findings w) : ¬ Counted w := by
  simp only [Counted, hf.f1]
  exact fun h => h.1 (Or.inr (Or.inl hf.f2))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    service := some .own
    afterForfeiture := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2001Da61012

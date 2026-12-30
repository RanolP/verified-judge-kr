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

**미증명** (rule_gap): 결론(s11)은 당연퇴직 전 기간까지 포함한 공무원 근무기간 전부에 관한 것이다. 전제 f2는 당연퇴직 뒤의 사실상 근무기간만 말한다. 당연퇴직 전 기간은 피고의 합산 결정에 따른 시효도과 퇴직급여신청을 기한 안에 하지 않았다는 다른 이유(s10)로 배척됐고, 규칙에는 그 결정이 없다. 그래서 당연퇴직 뒤의 부분에 적법한 신분이 없었다는 것만 부분증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 1969. 5. 20. 체신부 소속 국가공무원으로 임용되어 근무하던 중" -/
  f1 : w.service = some .own
  /-- [s9] 원문: "체신부에서 근무하던 중인 1972. 11. 10. 법률사무취급단속법위반죄로 징역 10월, 집행유예 2년의 판결을 선고받아 그 판결이 확정된 바 있고, 피고의 보수규정은 '공무원연금법 제50조의 규정에 의하여 공무원을 퇴직하고 회사 직원이 된 자는 회사의 퇴직금계산에서 당해 직원의 공무원연금법 제23조의 재직기간을 회사의 재직기간으로 합산하여 계산한다.'고 규정하고 있는데, 피고는 위 형의 확정에 의하여 국가공무원법 제69조, 제33조에 따라 원고가 당연퇴직되었다는 이유로 국가공무원 재직기간을 피고 직원으로서의 근속기간에 합산하지 아니한 채 원고가 피고 직원으로 근무한 기간만을 근속기간으로 인정하고 그에 따라 산정한 퇴직금을 원고에게 지급한 사실, '임용결격공무원등에대한퇴직보상금지급등에관한특례법'(이하 '특례법'이라 한다)이 1999. 12. 1. 자로 시행됨에 따라 원고가 사실상 공무원으로 근무한 기간" -/
  f2 : w.afterForfeiture = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.service = some .own ∧ NoStatus w := by
  exact ⟨hf.f1, Or.inr (Or.inl hf.f2)⟩

#assert_no_extra_axioms partial_holding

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

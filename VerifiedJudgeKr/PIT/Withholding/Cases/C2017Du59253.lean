import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2017-12-28 선고 2017두59253 (법인세원천징수처분등취소)

원문: precedent-kr `세무/대법원/대법원_2017-12-28_2017두59253.md` (sha256 `7c5e166260d85fa2…`).
문장 대장: `docs/pit127/ledger/2017두59253.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2017Du59253

namespace I1

/-!
## 쟁점 2017두59253-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s29] 원문: "실질귀속자의 판단 요건 등에 관한 법리를 오해하여"

**미증명** (rule_gap): 쟁점은 명목회사(도관)를 부인하고 실질귀속자를 누구로 볼지다. 지배·관리 능력과 조세회피 목적의 종합 판단이 곧 다툼이어서, 그 판단을 전제로 받으면 결론을 받는 것이 된다. 규칙을 만들지 않았다.
-/

end I1

namespace I2

/-!
## 쟁점 2017두59253-2 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s38] 원문: "외국법인의 판단 기준 등에 관한 법리를 오해하여"

**미증명** (rule_gap): 쟁점은 상위투자자들이 구 법인세법상 외국법인인지와 그에 따른 조약 적용이다. 독립한 권리·의무 귀속주체성의 종합 판단이 곧 다툼이어서 규칙을 만들지 않았다.
-/

end I2

namespace I3

/-!
## 쟁점 2017두59253-3 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s48] 원문: "원천징수의무의 성립에 관한 법리 등을 오해한 잘못이 없다"

**미증명** (rule_gap): 다툼은 원고가 실질귀속자를 '알 수 없었던 경우'인지다. 원심은 알았다는 사실이 아니라 '알 수 없었다고 보기 어렵다'는 면책 요건 자체의 판단만 적었다. 전제로 받으면 결론을 받는 것이 된다. 알 수 있었음을 사정들로 풀어내는 기준이 규칙에 없다.
-/

end I3

namespace I4

/-!
## 쟁점 2017두59253-4 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s54] 원문: "조세에 따라야 하는 범위’의 해석에 관한 법리를 오해하거나"

이 판결이 스스로 세운 법리로 증명함: transparent_resident
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "유한 파트너쉽이고" -/
  f1 : w.payeeForm = some .limitedPartnership
  /-- [s13] 원문: "미국 델라웨어(Delaware)주 법률에 의하여 설립되어" -/
  f2 : w.payeeUsLaw = true
  /-- [s53] 원문: "이 사건 최종투자자들은 모두 미국 거주자인 점" -/
  f3 : w.shareMembersUsResident = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s53] 원문: "이 사건 최종투자자들은 미국 거주자로서 미국에서 납세의무를 부담한다고 봄이 타당하므로" -/
  a1 : w.membersComprehensivelyLiable

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : UsResidentToMembersExtent w := by
  exact ⟨hf.f1, hf.f2, hf.f3, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    payeeForm := some .limitedPartnership
    payeeUsLaw := true
    shareMembersUsResident := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.PIT.Withholding.Cases.C2017Du59253

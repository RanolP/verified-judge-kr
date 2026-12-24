import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2017-07-11 선고 2015두55134 (경정거부처분취소·법인세원천징수처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-07-11_2015두55134_55141.md` (sha256 `e9a5359f861d6bd0…`).
문장 대장: `docs/pit127/ledger/2015두55134.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2015Du55134

namespace I1

/-!
## 쟁점 2015두55134-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s31] 원문: "원고 에스씨에이가 도관에 불과하여 이 사건 양도소득의 실질귀속자라고 볼 수 없다고 판단한 결론은 앞에서 본 법리에 기초한 것으로서"

**미증명** (rule_gap): 쟁점은 명목회사(도관)를 부인하고 실질귀속자를 누구로 볼지다. 지배·관리 능력과 조세회피 목적의 종합 판단이 곧 다툼이어서, 그 판단을 전제로 받으면 결론을 받는 것이 된다. 규칙을 만들지 않았다.
-/

end I1

namespace I2

/-!
## 쟁점 2015두55134-2 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s40] 원문: "외국법인의 판단 기준 등에 관한 법리를 오해하여"

**미증명** (rule_gap): 쟁점은 6개 상위투자자가 구 법인세법상 외국법인인지다. 설립국 법령과 단체의 실질에 비춘 독립한 권리·의무 귀속주체성 판단이 곧 다툼이어서 규칙을 만들지 않았다.
-/

end I2

namespace I3

/-!
## 쟁점 2015두55134-3 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s57] 원문: "조세에 따라야 하는 범위’의 해석에 관한 법리를 오해하거나"

이 판결이 스스로 세운 법리로 증명함: transparent_resident
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "유한 파트너쉽이고" -/
  f1 : w.payeeForm = some .limitedPartnership
  /-- [s13] 원문: "미국 델라웨어(Delaware)주 법률에 의하여 설립되어" -/
  f2 : w.payeeUsLaw = true
  /-- [s56] 원문: "이 사건 최종투자자들은 모두 미국 거주자인 점" -/
  f3 : w.shareMembersUsResident = true
  /-- [s21] 원문: "발행주식 중 51.02%인 329,042,672주" -/
  f4 : w.asset = some .stock

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s56] 원문: "이 사건 최종투자자들은 미국 거주자로서 미국에서 납세의무를 부담한다고 봄이 타당하므로" -/
  a1 : w.membersComprehensivelyLiable

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : UsResidentToMembersExtent w ∧ ExemptCapitalGain w := by
  exact ⟨⟨hf.f1, hf.f2, hf.f3, ha.a1⟩, hf.f2, Or.inr hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    payeeForm := some .limitedPartnership
    payeeUsLaw := true
    shareMembersUsResident := true
    asset := some .stock }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Withholding.Cases.C2015Du55134

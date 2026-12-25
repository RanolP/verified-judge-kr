import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2019-07-11 선고 2016두865 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-07-11_2016두865.md` (sha256 `15a60fb71c945cf1…`).
문장 대장: `docs/pit127/ledger/2016두865.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2016Du865

namespace I1

/-!
## 쟁점 2016두865-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s10] 원문: "원심의 위와 같은 판단은 환송판결의 취지에 따른 것으로서 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "오스트리아 및 룩셈부르크 거주자 범위" -/
  f1 : w.nonGermanResidentMembers = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "그렇지 않은 오스트리아 및 룩셈부르크 거주자" -/
  a1 : ¬ w.membersComprehensivelyLiable

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NonMemberShareAtDomesticRate w := by
  exact ⟨hf.f1, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    nonGermanResidentMembers := true
    membersComprehensivelyLiable := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2016두865-2 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s27] 원문: "위 15% 제한세율의 적용을 배제할 수는 없다"

**미증명** (rule_gap): 쟁점은 한·독 조세조약 제27조 제2항(조약 남용: 주요 목적)이 TMW의 15% 세율을 배제하는지다. 법원이 여러 사정의 종합 판단이라 한 것이 곧 다툼이어서 규칙을 만들지 않았다.
-/

end I2

end VJK.PIT.Withholding.Cases.C2016Du865

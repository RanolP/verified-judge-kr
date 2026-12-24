import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2001-09-14 선고 99두3324 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-09-14_99두3324.md` (sha256 `3915697e6f923155…`).
문장 대장: `docs/pit127/ledger/99두3324.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C99Du3324

namespace I2

/-!
## 쟁점 99두3324-2 — 보정용

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s15] 원문: "원고들에게 원천징수의무가 성립한다고 할 것이고"

이 판결이 스스로 세운 법리로 증명함: embezzled_salary
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "그 판시와 같은 금원을 횡령하여 그에게 귀속시킨 사실" -/
  f1 : w.embezzled = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "원고들의 대주주이자 실질적인 경영자인 소외인" -/
  a1 : w.realManager

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : EmbezzledSalary w := by
  exact ⟨Or.inr ha.a1, hf.f1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    embezzled := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 99두3324-3 — 보정용

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s19] 원문: "위헌여부에 관한 법리오해의 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: deemed_date_law
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "그 소득금액 변동통지일인 1997. 6. 10." -/
  f1 : w.noticeReceived = some 19970610

theorem holding (w : World) (hf : Findings w) : NewActBasis w := by
  exact ⟨19970610, hf.f1, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noticeReceived := some 19970610 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Withholding.Cases.C99Du3324

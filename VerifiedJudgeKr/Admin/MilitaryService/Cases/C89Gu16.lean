import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대구고등법원 1989-07-05 선고 89구16 (특례보충역편입취소처분취소)

원문: precedent-kr `일반행정/하급심/대구고등법원_1989-07-05_89구16.md` (sha256 `788dec1fc5487b9e…`).
문장 대장: `docs/mil88/ledger/89구16.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C89Gu16

namespace I1

/-!
## 쟁점 89구16-1 — 검증용(사후 검증)

법원의 결론: 처분이 위법하다
[s22] 원문: "이 사건 병역처분은 위법하다 할 것이므로"

**미증명** (rule_gap): 근무를 계속하면서 관련 분야의 주간대학원에 다닌 것이 해당 전문분야 미종사인지가 쟁점이다. 여러 사정을 종합한 평가이고 이를 끌어내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "그의 해당전문분야에 종사하지 아니하였다고 인정하여" -/
  f1 : w.basis = some .outOfField

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .outOfField }

theorem consistent : Findings model := by
  exact ⟨by simp [model, World.base]⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C89Gu16

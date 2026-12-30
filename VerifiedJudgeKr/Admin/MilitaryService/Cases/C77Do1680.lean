import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1978-01-17 선고 77도1680 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_1978-01-17_77도1680.md` (sha256 `4a56adf4b66112d9…`).
문장 대장: `docs/mil88/ledger/77도1680.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C77Do1680

namespace I1

/-!
## 쟁점 77도1680-1 — 보정용

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s12] 원문: "이 점에서 피고인을 입영기피로 벌할 수는 없다"

**미증명** (no_facts): 법정 연기사유, 연기원 제출, 담당 직원의 말을 믿은 사정은 인정되어 있으나, 연기가 거절되었다는 통지를 받지 않았다는 인정이 판결문에 없다. 판결문은 "당국의 연기처분을 아니받은 채"라고만 말하고, 이는 거절 통지가 없었다는 말이 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "법정연기사유를 지니고 있던 피고인" -/
  f1 : w.postponeGround = some true
  /-- [s11] 원문: "피고인은 원을 냈을 뿐 아니라" -/
  f2 : w.postponeFiled = some true
  /-- [s11] 원문: "병사담당면직원의 위와 같은 말을 믿고 원을 낸것만으로 당국의 연기처분을 아니받은 채" -/
  f3 : w.toldPostponed = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    postponeGround := some true
    postponeFiled := some true
    toldPostponed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C77Do1680

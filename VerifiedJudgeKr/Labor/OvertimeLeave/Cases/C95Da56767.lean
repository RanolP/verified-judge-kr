import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1996-03-22 선고 95다56767 (임금)

원문: precedent-kr `민사/대법원/대법원_1996-03-22_95다56767.md` (sha256 `f806582dd04be56a…`).
문장 대장: `docs/overt56/ledger/95다56767.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C95Da56767

namespace I1

/-!
## 쟁점 95다56767-1 — hold-out(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s11] 원문: "위 근속수당은 통상임금의 범위에 포함시킬 수 없다고 할 것이다"

**미증명** (rule_conflict): 옛 법리: 이 판결은 출근일수 15일 미만이면 일할로 주는 근속수당도 실제 근무성적에 좌우된다고 보아 고정성을 부정했다. 규칙은 근무일수 조건을 못 채워도 일할로 주면 고정성을 깨지 않는다고 본 2012다89399(이 판결을 그 범위에서 바꿈)를 따르므로 부정 결론이 서지 않는다. 지급 주기와 소정근로 대가성을 말하는 구절이 없어 규칙이 통상임금이라는 결론까지 내지는 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "유급 출근일수가 15일 이상인 근로자에 대하여는 전액을 지급하나" -/
  f1 : w.condDays = some 15
  /-- [s11] 원문: "15일 미만인 경우에는 일할로 계산된 근속수당만을 지급하는 것" -/
  f2 : w.proRata = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    condDays := some 15
    proRata := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C95Da56767

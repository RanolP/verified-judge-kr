import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2020-06-11 선고 2017다206670 (임금)

원문: precedent-kr `민사/대법원/대법원_2020-06-11_2017다206670.md` (sha256 `d600ee45ec22c608…`).
문장 대장: `docs/overt56/ledger/2017다206670.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2017Da206670

namespace I1

/-!
## 쟁점 2017다206670-1 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당한다
[s9] 원문: "직급보조비, 월정직책급, 중식보조비, 교통보조비에 대하여 통상임금에 해당한다고 판단하였다"

**미증명** (no_facts): 지급 대상, 지급 시기, 조건, 대가성에 관한 인정사실이 판결문에 하나도 없다.
-/

end I1

namespace I2

/-!
## 쟁점 2017다206670-2 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s27] 원문: "원고들이 지급받은 내부평가급은 전년도에 대한 임금을 그 지급 시기만 당해 연도로 정한 것임을 알 수 있다"

**미증명** (rule_gap): 전년도에 대한 임금을 지급 시기만 당해 연도로 정한 것이면 당해 연도의 통상임금이 아니라는 법리가 규칙에 없고, 임금이 어느 해의 근로에 대한 것인지를 담을 필드도 없다. 최하 등급에도 66% 또는 50%의 지급률이 있어 최소 보장액이 없는 성과급이라고 할 수도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "노사협의와 이사회 의결을 거친 다음 7~8월경에 소속 근로자들에게 경영평가성과급과 내부평가급을 지급하였다" -/
  f1 : w.schedule = some .periodic
  /-- [s25] 원문: "지급 대상연도(내부평가급이 지급되는 해의 전년도를 의미한다)에 근무한 일수에 비례하여 지급하도록 되어 있었다" -/
  f2 : w.proRata = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schedule := some .periodic
    proRata := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.OvertimeLeave.Cases.C2017Da206670

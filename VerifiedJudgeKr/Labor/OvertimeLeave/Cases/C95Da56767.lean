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

**미증명** (no_facts): 종래 법리가 적용됨(OldDoctrine)을 보일 근로 기간의 날짜(workFirst, workLast)가 판결문에 없다. 고정성을 깨는 조건만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "유급 출근일수가 15일 이상인 근로자에 대하여는 전액을 지급하나 15일 미만인 경우에는 일할로 계산된 근속수당만을 지급하는 것" -/
  f1 : w.variesWithActual = some true
  /-- [s11] 원문: "유급 출근일수가 15일 이상인 근로자에 대하여는 전액을 지급하나" -/
  f2 : w.condDays = some 15
  /-- [s11] 원문: "15일 미만인 경우에는 일할로 계산된 근속수당만을 지급하는 것" -/
  f3 : w.proRata = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BreaksFixity w := by
  exact Or.inr (Or.inr (Or.inr hf.f1))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    variesWithActual := some true
    condDays := some 15
    proRata := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C95Da56767

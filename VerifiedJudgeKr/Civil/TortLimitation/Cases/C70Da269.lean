import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1971-04-06 선고 70다269 (위자료등)

원문: precedent-kr `민사/대법원/대법원_1971-04-06_70다269.md` (sha256 `f1a8c4a0c6200568…`).
문장 대장: `docs/tort766/ledger/70다269.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C70Da269

namespace I1

/-!
## 쟁점 70다269-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s13] 원문: "피고의 시효항변을 배척한 원판결의 결론은 정당하고"

**미증명** (rule_gap): 대법원은 안 날을 정하지 않았다. 원심이 안 날로 본 산재보험 심사청구 인용일은 잘못이라고 하고, 안 시기는 시효를 주장하는 쪽이 증명해야 하는데 피고의 증명이 없으며 원고가 스스로 진술한 날(1965. 11. 10.)부터 세어도 3년 안에 소가 제기되었다는 이유로 결론을 유지했다. 규칙에는 증명책임에 따라 '안 날이 증명되지 않았다'를 받는 술어가 없고, 원고의 진술일은 당사자 주장이어서 전제로 삼을 수 없다. 사망일에 알았다고 볼 수 없다는 판단만으로는 1968. 11. 9. 제소가 3년 안임이 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "1968. 11. 9.에 본소가 제기된 사실은 기록상 명백한 바" -/
  f1 : w.claimDate = some 19681109

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "그 사망한 날에 곧 원고등이 그 손해 및 가해자를 알았다고는 볼 수 없다는 취지로 판단하였음은 정당하다" -/
  a1 : ¬ w.knewOn 19650925

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19681109 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C70Da269

import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 1984-03-27 선고 84도182 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_1984-03-27_84도182.md` (sha256 `e6fe6e19a62c2984…`).
문장 대장: `docs/traffic3/ledger/84도182.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C84Do182

namespace I1

/-!
## 쟁점 84도182-1 — hold-out(사후 검증)

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s9] 원문: "이 사건 공소는 그 제기의 절차가 법률의 규정에 위반하여 무효인 때에 해당한다고 하여 공소를 기각한 제1심 판결을 유지하고 있는바 기록에 비추어 검토하여 보면 원심의 위 사실인정과 판단은 정당하고"

**미증명** (circular): 다툰 점은 이 사고가 중앙선 침범으로 야기한 사고인지 하나인데, 증명은 그 답('중앙선을 침범함으로써 야기한 사고라 할 수 없다', s9)을 전제 a1로 받아 단서 제2호에 해당하지 않는다고 되풀이했다. 이 판결은 직접적인 원인이어야 한다는 법리를 다투지도 말하지도 않았다. 중앙선이 그어져 있지 않은 교차로라는 사실(s9)은 어느 선도 넘지 않았다는 말이 아니어서 그것만으로는 끌어낼 수 없고, 결론(공소기각)은 죄명과 제4조의 공제를 말하는 구절이 없어 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 사고는 중앙선을 침범함으로써 야기한 사고라 할 수 없다 하여" -/
  f1 : w.raised = some [.clause .centerline]
  /-- [s9] 원문: "공제조합에 가입된 사고차량의 운전자인 피고인" -/
  f2 : w.accusedDrove = true
  /-- [s9] 원문: "공제조합에 가입된 사고차량의 운전자인 피고인" -/
  f3 : ({ kind := .mutualAid } : Policy) ∈ w.policies

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 사고는 중앙선을 침범함으로써 야기한 사고라 할 수 없다" -/
  a1 : ¬ w.directCause .centerline

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .centerline]
    policies := [{ kind := .mutualAid }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C84Do182

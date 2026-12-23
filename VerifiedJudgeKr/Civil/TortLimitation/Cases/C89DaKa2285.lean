import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1989-09-12 선고 89다카2285 (예금반환)

원문: precedent-kr `민사/대법원/대법원_1989-09-12_89다카2285.md` (sha256 `44b385bce3fe43a8…`).
문장 대장: `docs/tort766/ledger/89다카2285.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C89DaKa2285

namespace I3

/-!
## 쟁점 89다카2285-3 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s23] 원문: "피고의 항변을 배척하였는 바, 원심판결의 그 사실인정과 법률적 판단은 수긍할 수 있는 것이고"

**미증명** (no_facts): 법원은 환송판결이 원고에게 송달된 날에 비로소 불법행위임을 알았다는 원심 인정을 수긍하고 시효 항변을 배척했다. 그러나 판결문에 그 송달일의 날짜도, 원고가 권리를 행사한 날(소 제기일 또는 불법행위 청구를 추가한 날, claimDate)도 적혀 있지 않다. 날짜가 없어 ¬ ShortLapsed w를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "원고에 대한 불법행위가 된다고 판시하고 피고는 그 사용주로서 원고에게 그 손해를 배상할 책임이 있다고 판시하였는 바" -/
  f1 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "소외 1의 행위가 불법행위가 된다는 것을 알게 되었다고 인정하고" -/
  a1 : ∃ k, w.knewOn k

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 19880101 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl⟩, ⟨⟨19880101, rfl⟩⟩⟩

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.TortLimitation.Cases.C89DaKa2285

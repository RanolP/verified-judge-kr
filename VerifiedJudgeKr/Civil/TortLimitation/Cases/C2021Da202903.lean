import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2023-03-09 선고 2021다202903 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2023-03-09_2021다202903.md` (sha256 `8b5c35a4e723db55…`).
문장 대장: `docs/tort766/ledger/2021다202903.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2021Da202903

namespace I2

/-!
## 쟁점 2021다202903-2 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s37] 원문: "이러한 원심의 판단에는 국가배상청구권의 소멸시효에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다"

**미증명** (no_facts): LongExcluded w에는 위헌결정 당시 소가 계속 중이었다는 사실(pendingAtUnconst)이나 위헌결정의 효력이 이 사건에 미친다는 판단(unconstApplies)이 필요하다. 판결문에는 소 제기일도, 위헌결정 당시 계속 중이었다는 구절도, 효력이 미친다는 판단 구절도 없다(s29는 일반 법리 문장이다). 단기시효에 관한 인정·판단(안 날, 소 제기일)도 없다. 중대한 인권침해사건·조작의혹사건에 해당한다는 판단만 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고 소속 안기부 수사관" -/
  f1 : w.debtor = .state

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s35] 원문: "원고 1에 대한 수사발표 및 보도자료 배포, 지명수배, 불법구금은 모두 중대한 인권침해사건·조작의혹사건을 구성하는 일부분이고" -/
  a1 : w.pastHistory34

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    pastHistory34 := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2021Da202903

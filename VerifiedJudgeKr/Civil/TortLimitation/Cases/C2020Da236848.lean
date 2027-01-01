import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2023-10-26 선고 2020다236848 (손해배상(기)[업무집행지시자 등을 상대로 회사에 대한 손해배상을 구하는 사건])

원문: precedent-kr `민사/대법원/대법원_2023-10-26_2020다236848.md` (sha256 `6ddebbf179cc46aa…`).
문장 대장: `docs/tort766/ledger/2020다236848.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2020Da236848

namespace I1

/-!
## 쟁점 2020다236848-1 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s19] 원문: "피고 2, 피고 3의 단기소멸시효 항변을 배척한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "원고의 예비적 청구(상법 제399조 제1항에 의한 손해배상채권)" -/
  f1 : w.basis = .mandateBreach

theorem holding (w : World) (hf : Findings w) : ¬ ShortLapsed w := by
  exact not_short_of_basis w (by simp [hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .mandateBreach }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020다236848-2 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s26] 원문: "원심의 이러한 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: art401_2_basis
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "피고 1의 상법 제401조의2 제1항 제1호, 제3호, 제399조 제1항에 따른 손해배상채권" -/
  f1 : w.basis = .deemedDirector

theorem holding (w : World) (hf : Findings w) : ¬ ShortLapsed w := by
  exact not_short_of_basis w (by simp [hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .deemedDirector }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2020Da236848

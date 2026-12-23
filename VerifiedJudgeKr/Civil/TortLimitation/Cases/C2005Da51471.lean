import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2008-12-11 선고 2005다51471 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2008-12-11_2005다51471.md` (sha256 `06037ef0a0e7e683…`).
문장 대장: `docs/tort766/ledger/2005다51471.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2005Da51471

namespace I1

/-!
## 쟁점 2005다51471-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s57] 원문: "원심이 피고들의 단기소멸시효 주장을 배척한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: not_tort_basis
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s45] 원문: "피고들이 임무해태에 따른 책임을 면할 수 없다고 판단한 것은 수긍할 수 있고" -/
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

end VJK.Civil.TortLimitation.Cases.C2005Da51471

import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1987-05-12 선고 87므7 (친생자관계부존재확인)

원문: precedent-kr `가사/대법원/대법원_1987-05-12_87므7.md` (sha256 `f2507b7220532e71…`).
문장 대장: `docs/parent847/ledger/87므7.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C87Meu7

namespace I1

/-!
## 쟁점 87므7-1 — 보정용

법원의 결론: 그 소(청구)는 허용되지 않는다
[s15] 원문: "피청구인으로 한 청구인의 이 사건 심판청구는 그 피청구인적격이 없어서 부적법하다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: both_dead
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "친생자관계부존재확인심판을 구하면서" -/
  f1 : w.suit = some .nonParentage
  /-- [s11] 원문: "시아버지인 망" -/
  f2 : w.plaintiff = some .third
  /-- [s12] 원문: "청구외 1과 호적상 그의 부모로 등재된 망" -/
  f3 : w.parentAlive = some false
  /-- [s11] 원문: "시아버지인 망" -/
  f4 : w.childAlive = some false
  /-- [s14] 원문: "청구외 1의 아들" -/
  f5 : w.defendant = some .outsider

theorem holding (w : World) (hf : Findings w) : WrongDefendant w := by
  exact ⟨Or.inl hf.f1, hf.f2, Or.inl ⟨hf.f3, hf.f4, Or.inl hf.f5⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .nonParentage
    plaintiff := some .third
    parentAlive := some false
    childAlive := some false
    defendant := some .outsider }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C87Meu7

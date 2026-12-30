import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2023-08-18 선고 2022다291009 (손해배상(산))

원문: precedent-kr `민사/대법원/대법원_2023-08-18_2022다291009.md` (sha256 `db86501d8b792dd5…`).
문장 대장: `docs/rehab152/ledger/2022다291009.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2022Da291009

namespace I1

/-!
## 쟁점 2022다291009-1 — 검증용(사후 검증)

법원의 결론: 회생채권(정리채권)이다
[s23] 원문: "원고들의 위자료 청구권은 피고에 대한 회생절차개시 전에 그 주요한 발생원인을 갖춘 것으로서 회생채권에 해당한다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "피고의 송전선로 건설공사 현장 철탑 상부에서 작업하고 내려오던 중 지상 약 19.5m 높이에서 추락하여 뇌손상 등 상해를 입었다" -/
  f1 : w.cause = some .tort ∨ w.cause = some .default
  /-- [s19] 원문: "2014. 6. 19. 피고와 근로계약을 체결하고 피고의 송전선로 건설공사 현장 철탑 상부에서 작업하고 내려오던 중 지상 약 19.5m 높이에서 추락하여" -/
  f2 : w.causeOn = some 20140619
  /-- [s21] 원문: "피고는 2014. 8. 25. 서울중앙지방법원 2014회합146호로 회생절차개시결정을 받았고" -/
  f3 : w.commence = some 20140825

theorem holding (w : World) (hf : Findings w) : Rehab118 w := by
  have hb : CauseBefore w := by
    simp only [CauseBefore, hf.f2, hf.f3]
    exact Or.inl (by decide)
  rcases hf.f1 with h | h
  · simp only [Rehab118, h]
    exact hb
  · simp only [Rehab118, h]
    exact Or.inl hb

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := some .tort
    causeOn := some 20140619
    commence := some 20140825 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2022Da291009

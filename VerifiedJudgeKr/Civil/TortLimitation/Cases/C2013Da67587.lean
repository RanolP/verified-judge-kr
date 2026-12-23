import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2018-11-29 선고 2013다67587 (손해배상(기)등)

원문: precedent-kr `민사/대법원/대법원_2018-11-29_2013다67587.md` (sha256 `9b72c7fed0aa859a…`).
문장 대장: `docs/tort766/ledger/2013다67587.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2013Da67587

namespace I4

/-!
## 쟁점 2013다67587-4 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s20] 원문: "이러한 환송 후 원심의 판단 또한 환송판결의 취지에 따른 것으로서, 거기에 상고이유 주장과 같이 소멸시효에 관한 법리를 오해하는 등의 위법이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "일본 기업의 반인도적인 불법행위를 원인으로 하는 강제동원 피해자의 일본 기업에 대한 위자료청구권" -/
  f1 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "이 사건 소 제기 당시까지도 원고들이 피고를 상대로 대한민국에서 객관적으로 권리를 행사할 수 없는 장애사유가 있었다고 봄이 상당하므로" -/
  a1 : ∃ c, w.claimDate = some c ∧ w.barLiftedOn c

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DefenseBarred w := by
  obtain ⟨c, hc, hb⟩ := ha.a1
  have h6 : ∀ n : Nat, n ≤ (n / 10000 + (n / 100 % 100 - 1 + 6) / 12) * 10000 + ((n / 100 % 100 - 1 + 6) % 12 + 1) * 100 + n % 100 := by
    intro n
    omega
  exact Or.inr (Or.inr ⟨c, c, Or.inl hb, hc, .within6 (h6 c) (Nat.le_add_right c _)⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20000501
    barLiftedOn := fun d => d = 20000501 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨⟨20000501, ?_, ?_⟩⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Civil.TortLimitation.Cases.C2013Da67587

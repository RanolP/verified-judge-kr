import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2001-04-24 선고 99두7258 (퇴직급여환수처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2001-04-24_99두7258.md` (sha256 `79ca1f7a80edd33d…`).
문장 대장: `docs/opens65/ledger/99두7258.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C99Du7258

namespace I1

/-!
## 쟁점 99두7258-1 — 보정용

법원의 결론: 급여 전액을 지급하지 않는 사유에 해당하지 않는다(이미 지급한 급여를 환수할 근거도 없다)
[s12] 원문: "군인연금법상의 퇴역연금에 해당하는 부분은 군인연금법상 그 환수의 근거가 없고 또 공무원연금법은 그 환수 근거가 되지 아니한다는 취지의 원심 판단은 위와 같은 법리에 따른 것으로 정당하고"

이 판결이 스스로 세운 법리로 증명함: no_military_clawback, origin_scheme_governs
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고들이 수령한 퇴직연금 중 퇴역연금에 해당하는 부분에 대하여는" -/
  f1 : w.part = some (.prior .military)
  /-- [s8] 원문: "군인으로 복무하다가 전역한 후 다시 공무원으로 임용되어 일정기간 근무하다가 원고 3과 원고 4는 1982. 12. 20.에, 원고 1과 원고 2 및 원고 5는 1988. 2. 3. 및 7일에 각각 퇴직한" -/
  f2 : ∃ d, w.militaryExitOn = some d ∧ d < 19880207
  /-- [s8] 원문: "내란죄와 반란죄 등으로 금고 이상의 형을 받자" -/
  f3 : w.penalty = some .imprisonment ∧ ∃ cs, w.crimes = some cs ∧ ∃ c ∈ cs, c.treason = true
  /-- [s8] 원문: "내란죄와 반란죄 등으로 금고 이상의 형을 받자, 피고가 1997. 6. 12." -/
  f4 : w.clawbackCause = some .treasonSentence

theorem holding (w : World) (hf : Findings w) : ¬ Withheld w ∧ ¬ MilitaryClawback w := by
  obtain ⟨d, hd, hlt⟩ := hf.f2
  have hx : ¬ ∃ d', w.militaryExitOn = some d' ∧ 19940701 ≤ d' := by
    rintro ⟨d', hd', hge⟩
    rw [hd] at hd'; cases hd'
    exact absurd (Nat.lt_of_le_of_lt hge hlt) (by decide)
  constructor
  · rintro ⟨h | h | ⟨_, h⟩, _⟩
    · simp [Governs, hf.f1] at h
    · simp [Governs, hf.f1] at h
    · exact hx h
  · rintro ⟨_, h | ⟨_, h⟩⟩
    · rw [hf.f4] at h; cases h
    · exact hx h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    part := some (.prior .military)
    militaryExitOn := some 19800101
    penalty := some .imprisonment
    crimes := some [⟨.inService, .intent, true⟩]
    clawbackCause := some .treasonSentence }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C99Du7258

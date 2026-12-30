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

법원의 결론: 급여 전액을 지급하지 않는 사유에 해당하지 않는다
[s12] 원문: "군인연금법상의 퇴역연금에 해당하는 부분은 군인연금법상 그 환수의 근거가 없고 또 공무원연금법은 그 환수 근거가 되지 아니한다는 취지의 원심 판단은 위와 같은 법리에 따른 것으로 정당하고"

**미증명** (rule_gap): 결론은 군 복무기간에 대응하는 연금은 군인연금법에 따라 환수 여부가 정해지고 그 법에 환수 근거가 없다는 것이다. 규칙에는 구 군인연금법 제15조·제33조 제1항(형 확정 전에 지급한 급여의 환수)이 없어, 전액 지급제한 규정이 적용되지 않는다는 것만 부분증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고들이 수령한 퇴직연금 중 퇴역연금에 해당하는 부분에 대하여는" -/
  f1 : w.part = some (.prior .military)
  /-- [s8] 원문: "군인으로 복무하다가 전역한 후 다시 공무원으로 임용되어 일정기간 근무하다가 원고 3과 원고 4는 1982. 12. 20.에, 원고 1과 원고 2 및 원고 5는 1988. 2. 3. 및 7일에 각각 퇴직한" -/
  f2 : ∃ d, w.militaryExitOn = some d ∧ d < 19880207
  /-- [s8] 원문: "내란죄와 반란죄 등으로 금고 이상의 형을 받자" -/
  f3 : w.penalty = some .imprisonment ∧ ∃ cs, w.crimes = some cs ∧ ∃ c ∈ cs, c.treason = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ TreasonClauseApplies w := by
  obtain ⟨d, hd, hlt⟩ := hf.f2
  rintro (h | h | ⟨_, d', hd', hge⟩)
  · simp [Governs, hf.f1] at h
  · simp [Governs, hf.f1] at h
  · rw [hd] at hd'; cases hd'
    exact absurd (Nat.lt_of_le_of_lt hge hlt) (by decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    part := some (.prior .military)
    militaryExitOn := some 19800101
    penalty := some .imprisonment
    crimes := some [⟨.inService, .intent, true⟩] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C99Du7258

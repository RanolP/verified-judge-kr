import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1992-07-28 선고 92누4987 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-07-28_92누4987.md` (sha256 `4b3db67e37e715bf…`).
문장 대장: `docs/cit67/ledger/92누4987.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C92Nu4987

namespace I1

/-!
## 쟁점 92누4987-1 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 위법하다고 보았다
[s12] 원문: "피고의 과세처분을 위법하다고 본 원심판단은 그 설시이유가 다르기는 하나 결국 정당하고"

이 판결이 스스로 세운 법리로 증명함: no_dividend_under_management
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "보전관리인이 선임된 1987.2.11. 이후로는" -/
  f1 : w.managementOrder = some true
  /-- [s10] 원문: "위 소외 회사의 주주이고 임원이 아니었음이 기록상 명백하므로" -/
  f2 : w.position = some .shareholder

theorem holding (w : World) (hf : Findings w) : ∀ k, ¬ Upheld { w with disposed := some k } := by
  intro k h
  obtain ⟨hc, hb⟩ := h
  have hp := hf.f2
  have hk : k = .dividend := by
    cases k <;> first | rfl | (exfalso; simp [Chargeable, Insider, Representative, hp] at hc)
  exact hb (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨by rw [hk], by simp [DividendAllowed, hf.f1]⟩)))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    managementOrder := some true
    position := some .shareholder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C92Nu4987

import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1987-12-22 선고 87누938 (제2차납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-12-22_87누938.md` (sha256 `f77fdcd5a6e87108…`).
문장 대장: `docs/nts39/ledger/87누938.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C87Nu938

namespace I1

/-!
## 쟁점 87누938-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s15] 원문: "원고가 과점주주였음을 전제로 한 이 사건 과세처분은 위법하다고 판시하고 있는바, 기록에 비추어 보면 원심의 위와 같은 사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "주식이 동 상황명세서나 주주명부에 원고가 위 소외회사의 주식을 취득한 것으로 올라있을 뿐이고" -/
  f1 : w.role = .shareholder
  /-- [s15] 원문: "주식이 동 상황명세서나 주주명부에 원고가 위 소외회사의 주식을 취득한 것으로 올라있을 뿐이고" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → ∃ e, h.status = .entered e
  /-- [s15] 원문: "일부주식을 원고 모르게 원고의 이름으로 인수한 것으로 서류를 정리하여 법인세등에 관한 세무신고를 할 때에 원고를 주주로 신고하였는데" -/
  f3 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.byOther = some true
  /-- [s15] 원문: "위 소외회사의 주주로 되어 있는 사실도 모르고 있었고" -/
  f4 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.known = some false

theorem holding (w : World) (hf : Findings w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  refine not_obligor_of_not_majority w (by simp [hf.f1]) (not_majority_of_self_not_counted w ?_)
  intro x hx hs
  obtain ⟨e, he⟩ := hf.f2 x hx hs
  exact not_counts_of_name_only w x e he (Or.inl ⟨hf.f3 x hx hs e he, Or.inl (hf.f4 x hx hs e he)⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 0, status := .entered { byOther := some true, known := some false } }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C87Nu938

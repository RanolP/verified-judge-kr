import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1986-01-21 선고 85누813 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-01-21_85누813.md` (sha256 `5b8b875d3663bb4a…`).
문장 대장: `docs/nts39/ledger/85누813.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C85Nu813

namespace I1

/-!
## 쟁점 85누813-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s8] 원문: "원고들을 그 과점주주임을 전제로 한 이 사건 처분은 위법하다는 취지로 판단하고 있는 바, 기록에 의하여 살펴보면 원심의 위 사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "동 소외인이 원고들을 주주인양 형식적인 주주명부를 작성하는 한편" -/
  f1 : w.role = .shareholder
  /-- [s8] 원문: "동 소외인이 원고들을 주주인양 형식적인 주주명부를 작성하는 한편" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → ∃ e, h.status = .entered e
  /-- [s8] 원문: "소외인이 자기의 계산과 책임아래 소외 극동종합전공주식회사를 설립하면서" -/
  f3 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.otherFunded = some true
  /-- [s8] 원문: "원고들이 위 소외 회사에 출자하거나, 경영에 참여하거나 주주로서의 권리 또는 임원으로서의 권한을 행사도 한 일이 없어" -/
  f4 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.acquired = some false

theorem holding (w : World) (hf : Findings w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  refine not_obligor_of_not_majority w (by simp [hf.f1]) (not_majority_of_self_not_counted w ?_)
  intro x hx hs
  obtain ⟨e, he⟩ := hf.f2 x hx hs
  exact not_counts_of_name_only w x e he (Or.inr ⟨hf.f3 x hx hs e he, hf.f4 x hx hs e he⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 0, status := .entered { acquired := some false, otherFunded := some true } }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C85Nu813

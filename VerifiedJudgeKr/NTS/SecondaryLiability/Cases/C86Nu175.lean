import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1986-11-25 선고 86누175 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-11-25_86누175.md` (sha256 `19451ff1e7b81696…`).
문장 대장: `docs/nts39/ledger/86누175.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C86Nu175

namespace I1

/-!
## 쟁점 86누175-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s12] 원문: "원심의 위와 같은 사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고를 주주인 양 형식적인 주주명부를 작성하였던 것일 뿐" -/
  f1 : w.role = .shareholder
  /-- [s11] 원문: "원고를 주주인 양 형식적인 주주명부를 작성하였던 것일 뿐" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → ∃ e, h.status = .entered e
  /-- [s11] 원문: "소외 김인수가 자기의 계산과 책임아래 소외 주식회사 대웅물산을 설립하면서" -/
  f3 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.otherFunded = some true
  /-- [s11] 원문: "원고가 위 주식회사 대웅물산에 출자 혹은 경영에 참여하거나 주주로서의 권리행사도 한 일이 없어" -/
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

end VJK.NTS.SecondaryLiability.Cases.C86Nu175

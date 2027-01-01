import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1986-12-23 선고 86누300 (관세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-12-23_86누300.md` (sha256 `52354e081165028f…`).
문장 대장: `docs/nts39/ledger/86누300.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C86Nu300

namespace I1

/-!
## 쟁점 86누300-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s13] 원문: "원심의 위 사실인정과 판단은 정당하게 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고가 형식상 주주인 것처럼 등재되게 된 것이고" -/
  f1 : w.role = .shareholder
  /-- [s12] 원문: "원고가 형식상 주주인 것처럼 등재되게 된 것이고" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → ∃ e, h.status = .entered e
  /-- [s12] 원문: "위 신찬문은 당시 고등학교 교사로 어렵게 생활하고 있는 그의 매부되는 원고가 위 서동수의 주식을 인수한 양 위 회사의 주주명부 주식대장등에 함부로 기재함으로써" -/
  f3 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.byOther = some true
  /-- [s12] 원문: "원고도 이 사건 과세문제가 생기기 전에는 그 자신이 위 회사의 주주로 등재된 사실조차 몰랐을 뿐 아니라" -/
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

end VJK.NTS.SecondaryLiability.Cases.C86Nu300

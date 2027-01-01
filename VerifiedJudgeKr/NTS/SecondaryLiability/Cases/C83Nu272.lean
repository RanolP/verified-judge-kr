import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1983-09-27 선고 83누272 (제2차납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-09-27_83누272.md` (sha256 `e14ff7606b001393…`).
문장 대장: `docs/nts39/ledger/83누272.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C83Nu272

namespace I1

/-!
## 쟁점 83누272-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s11] 원문: "원고가 위 회사의 과점주주였음을 전제로 하는 이 사건처분은 위법하다고 판시하고 있는바, 기록에 의하여 살펴보면 원심의 위 인정과 판단은 정당한 것으로 수긍되고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고 이용하, 소외 박 원 등을 주주인 양 형식적인 주주명부를 작성하였던 것" -/
  f1 : w.role = .shareholder
  /-- [s11] 원문: "원고 이용하, 소외 박 원 등을 주주인 양 형식적인 주주명부를 작성하였던 것" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → ∃ e, h.status = .entered e
  /-- [s11] 원문: "소외 배진산업주식회사는 원래 소외 박창소와 김정태가 공동출자하여 설립한 회사로서" -/
  f3 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.otherFunded = some true
  /-- [s11] 원문: "소외 박창소와 김정태가 공동출자하여 설립한 회사로서 그 설립당시 상법상의 요건을 갖추기 위하여 동 소외인들 외에 원고 이용하, 소외 박 원 등을 주주인 양 형식적인 주주명부를 작성하였던 것" -/
  f4 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.acquired = some false
  /-- [s11] 원문: "원고 이선화는 위 회사의 2차 증자시인 1979.2.5에 소외 박 원의 주식을 인수하여 새로 주주가 된 양 주주명부에 등재되어 있으나" -/
  f5 : ∀ h, h ∈ w.holders → h.rel = .self → ∃ e, h.status = .entered e
  /-- [s11] 원문: "실제로 동원고가 위 박 원으로부터 주식을 인수한 바 없어" -/
  f6 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.acquired = some false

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
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C83Nu272

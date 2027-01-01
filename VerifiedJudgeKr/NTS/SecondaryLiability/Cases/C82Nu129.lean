import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1982-09-14 선고 82누129 (납세의무자지정압류처분취소·행정처분취소)

원문: precedent-kr `세무/대법원/대법원_1982-09-14_82누129.md` (sha256 `1ba23f9d1363cb04…`).
문장 대장: `docs/nts39/ledger/82누129.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C82Nu129

namespace I1

/-!
## 쟁점 82누129-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s12] 원문: "과점주주에 해당한다고 볼 수 없으므로 원고에 대한 본건 과세처분은 위법하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "소외 회사의 주주명부상에는 동 회사의 발행 총주식 20,000주 중 원고가 2.5퍼센트에 해당하는 500주를" -/
  f1 : w.role = .shareholder
  /-- [s10] 원문: "주식회사의 형식을 갖추기 위하여 원고를 주주로 등재한 것이며" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → ∃ e, h.status = .entered e
  /-- [s10] 원문: "설립 당시에도 그가 자본금 2,000만원을 혼자서 출자한 사실상 그의 1인 회사인데" -/
  f3 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.otherFunded = some true
  /-- [s10] 원문: "설립 당시에도 그가 자본금 2,000만원을 혼자서 출자한" -/
  f4 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.acquired = some false
  /-- [s9] 원문: "주주명부상에는 동 회사의 발행 총주식 20,000주 중 원고가 2.5퍼센트에 해당하는 500주를" -/
  f5 : ∀ h, h ∈ w.holders → h.rel = .self → h.bp = 250
  /-- [s10] 원문: "원고는 그가 위 회사의 주주로 된 사실도 몰랐고" -/
  f6 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.known = some false
  /-- [s9] 원문: "원고의 아들인 소외 박기수 및 박기철과 자부인 소외 서말남이 각 30퍼센트에 해당하는 6,000주씩을 소유하여" -/
  f7 : ({ rel := .blood 1, bp := 3000, status := .registered } : Holder) ∈ w.holders
  /-- [s9] 원문: "자부인 소외 서말남이 각 30퍼센트에 해당하는 6,000주씩을 소유하여" -/
  f8 : ({ rel := .affinity 1, bp := 3000, status := .registered } : Holder) ∈ w.holders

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
    holders := [{ rel := .self, bp := 250, status := .entered { acquired := some false, otherFunded := some true, known := some false } }, { rel := .blood 1, bp := 3000, status := .registered }, { rel := .blood 1, bp := 3000, status := .registered }, { rel := .affinity 1, bp := 3000, status := .registered }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C82Nu129

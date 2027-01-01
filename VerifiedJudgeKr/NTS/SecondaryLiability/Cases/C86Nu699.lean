import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1987-04-14 선고 86누699 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-04-14_86누699.md` (sha256 `f2651602a73af523…`).
문장 대장: `docs/nts39/ledger/86누699.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C86Nu699

namespace I1

/-!
## 쟁점 86누699-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s8] 원문: "원고가 위 회사의 과점주주였음을 전제로 한 이 사건 과세처분을 위법하다고 판시하고 있는 바, 기록에 비추어 보면, 원심의 위와 같은 사실인정과 법률판단은 정당한 것으로 수긍이 되고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "마치 원고등 친족이 위 소외회사의 주식을 취득 인수하여 주주가 된 것처럼 허위내용의 주주명부를 임의로 작성 세무관서에 제출" -/
  f1 : w.role = .shareholder
  /-- [s8] 원문: "마치 원고등 친족이 위 소외회사의 주식을 취득 인수하여 주주가 된 것처럼 허위내용의 주주명부를 임의로 작성 세무관서에 제출" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → ∃ e, h.status = .entered e
  /-- [s8] 원문: "원고의 동생인 소외인이 1972.6.23 자신이 전액 출자하여 소외 주식회사 콜럼비아(설립당시 회사명 성안화성주식회사)를 설립한 후 수차에 걸쳐 증자하면서 원고를 비롯한 친족들 명의로 주식을 위장 분산할 것을 기도하고" -/
  f3 : ∀ h, h ∈ w.holders → h.rel = .self → ∀ e, h.status = .entered e → e.otherFunded = some true
  /-- [s8] 원문: "원고등 친족들은 실제로 주식을 취득하여 주금을 납입하거나 회사운영에 관여하는등 주주로서의 권리를 행사한 바 전혀 없는 사실" -/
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

end VJK.NTS.SecondaryLiability.Cases.C86Nu699

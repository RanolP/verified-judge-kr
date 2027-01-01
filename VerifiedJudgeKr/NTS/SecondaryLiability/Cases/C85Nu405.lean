import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1985-12-10 선고 85누405 (납세의무자지정에의한체납국세부과처분취소등)

원문: precedent-kr `세무/대법원/대법원_1985-12-10_85누405.md` (sha256 `6ead19db5778d506…`).
문장 대장: `docs/nts39/ledger/85누405.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C85Nu405

namespace I1

/-!
## 쟁점 85누405-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s8] 원문: "원고가 그 과점주주임을 전제로 하는 피고의 이 사건 각 처분을 취소하였는바, 기록에 비추어 볼 때 원심의 위 사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 1982.1.1.자로 피고가 주장하는 원고소유의 주식 60,000주를 위 회사의 대표이사인 소외인에게 양도한 사실" -/
  f1 : w.role = .shareholder
  /-- [s8] 원문: "원고가 1982.1.1.자로 피고가 주장하는 원고소유의 주식 60,000주를 위 회사의 대표이사인 소외인에게 양도한 사실" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → h.status = .sold 19820101
  /-- [s8] 원문: "그에 대한 위 회사의 납세의무성립일이 적어도 1982.1.2. 이후인 사실" -/
  f3 : 19820102 ≤ w.accrualDate

theorem holding (w : World) (hf : Findings w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  refine not_obligor_of_not_majority w (by simp [hf.f1]) (not_majority_of_self_not_counted w ?_)
  intro x hx hs
  exact not_counts_of_sold w x _ (hf.f2 x hx hs) (Nat.lt_of_lt_of_le (by decide) hf.f3)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 0, status := .sold 19820101 }]
    accrualDate := 19820102 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C85Nu405

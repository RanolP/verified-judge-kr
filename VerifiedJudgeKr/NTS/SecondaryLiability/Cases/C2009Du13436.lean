import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 2011-01-27 선고 2009두13436 (제2차 납세의무 지정취소)

원문: precedent-kr `세무/대법원/대법원_2011-01-27_2009두13436.md` (sha256 `2a8e8bcb4e482105…`).
문장 대장: `docs/nts39/ledger/2009두13436.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C2009Du13436

namespace I2

/-!
## 쟁점 2009두13436-2 — 보정용

법원의 결론: 제2차 납세의무를 지지 않는다
[s58] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s47] 원문: "2가 그들이 보유한 위 회사 주식 전부를" -/
  f1 : w.role = .shareholder
  /-- [s49] 원문: "소외 4 등에게 위 회사 주식을 모두 양도한 사실" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → h.status = .sold 20030811
  /-- [s23] 원문: "그 중 2003. 8. 11. 후 납세의무가 성립한 부분을 ‘제1차 처분’이라 한다" -/
  f3 : 20030811 < w.accrualDate

theorem holding (w : World) (hf : Findings w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  refine not_obligor_of_not_majority w (by simp [hf.f1]) (not_majority_of_self_not_counted w ?_)
  intro x hx hs
  exact not_counts_of_sold w x _ (hf.f2 x hx hs) hf.f3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 7000, status := .sold 20030811 }]
    accrualDate := 20030812 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.SecondaryLiability.Cases.C2009Du13436

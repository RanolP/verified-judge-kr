import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1983-05-10 선고 82누123 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-05-10_82누123.md` (sha256 `ad0fd03b11777822…`).
문장 대장: `docs/nts39/ledger/82누123.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C82Nu123

namespace I2

/-!
## 쟁점 82누123-2 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s26] 원문: "피고가 부과한 그 판시 제2차 납세의무의 납부고지처분은 위법하다고 판단하고 있는 바, 이를 기록과 대조하여 살펴보면, 원심의 위 사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "원고들의 주식을 포함한 위 소외 회사의 발행주식" -/
  f1 : w.role = .shareholder
  /-- [s26] 원문: "원고들이 1976.9.6 소외 김병길에게 그 판시와 같이 원고들의 주식을 포함한 위 소외 회사의 발행주식의 85퍼센트 상당인 85,050주를 양도한 사실" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → h.status = .sold 19760906
  /-- [s26] 원문: "1976. 사업년도 귀속분 국세의 납세의무가 성립되는 그 사업년도 종료일인 같은해 12.31" -/
  f3 : w.accrualDate = 19761231

theorem holding (w : World) (hf : Findings w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  refine not_obligor_of_not_majority w (by simp [hf.f1]) (not_majority_of_self_not_counted w ?_)
  intro x hx hs
  exact not_counts_of_sold w x _ (hf.f2 x hx hs) (by rw [hf.f3]; decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 8500, status := .sold 19760906 }]
    accrualDate := 19761231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.SecondaryLiability.Cases.C82Nu123

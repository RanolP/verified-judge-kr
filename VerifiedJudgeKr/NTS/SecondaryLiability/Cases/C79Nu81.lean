import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1979-06-12 선고 79누81 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1979-06-12_79누81.md` (sha256 `d70a768060349424…`).
문장 대장: `docs/nts39/ledger/79누81.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C79Nu81

namespace I1

/-!
## 쟁점 79누81-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s17] 원문: "원고들이 이 사건 과세처분의 사업연도에 있어서의 과점주주임을 전제로 한 제2차 납세의무자라 하여 한 본건 과세처분은 부당하다 하여 이를 취소하고 있는 바, 이를 기록에 대조하여 살펴보면 원심의 위와 같은 사실인정에 의한 판단조처는 정당하다 시인되고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s14] 원문: "1975.12.31 현재 원고들 소유 주식금액의 합계액이 금 6,099,000원" -/
  f2 : w.role = .shareholder
  /-- [s14] 원문: "1975.12.31 현재 원고들 소유 주식금액의 합계액이 금 6,099,000원으로서 위 회사의 발행주식 총액 금 15,950,000원의 약 38.2퍼센트에 지나지 아니하는 사실" -/
  f3 : w.holders = [{ rel := .self, bp := 3820 }]

theorem holding (w : World) (hf : Findings w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  refine not_obligor_of_not_majority w (by simp [hf.f2]) (not_majority_of_total w ?_)
  rw [hf.f3]
  intro h
  rcases h with ⟨_, h⟩ | ⟨_, h⟩ <;> simp [bpSum] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 3820 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C79Nu81
